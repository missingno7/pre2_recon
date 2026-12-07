# Visual effects (specification)

Owner: semantic-closure worker PRES. Source of truth: src/MODULE2.ASM and src/MODULE3.ASM
(labels cited). C: c/level.c (`UpdateFireflies`, `UpdateEffectParticles`,
`UpdateCameraShake`), c/render.c (`UpdateWindAndFlakes`, `RunIrisClose`, wipes), c/effects.c
(`BuildEffectDrawList`). Ordering and the render-slot pass: [rendering.md](rendering.md).

## 0. Inventory

| # | Effect | Routine(s) | Simulation-relevant? |
|---|---|---|---|
| 1 | Fireflies | `UpdateFireflies`, created by `SpawnFireflyAtPlayer`, flee set by pickup loc_885F | **yes, via RNG** (both generators); positions visual only |
| 2 | Screen shake | `UpdateCameraShake`, setters, `UpdatePlayer` decay | **yes**: moves `PlayerY`, gates level-5 spawns, affects drawn flags |
| 3 | Point particles (sparks) | `SpawnDebrisLine` -> `AllocDebrisRecord`, `UpdateEffectParticles` | pool occupancy only (freed every frame); allocator overflow quirk |
| 4 | Effect-source sway (bobbing pickups) | `BuildEffectDrawList` | **yes**: moves source Y used by contacts |
| 5 | Wind and snow flakes | `UpdateWindAndFlakes`, `ResetLevelState` fill | **yes**: `SnowWind` pushes the player; RNG |
| 6 | Palette fade (dark zones) | `StepPaletteFade`, contact actions loc_876C/loc_8790, `LevelTransitionStart`, intro | no (no reader of the fade state outside the fade) |
| 7 | Transitions: iris, closing bands, column reveal | `RunIrisClose`, `ClearStaggeredBlocks`, `RevealLevelColumns` | iris: **yes** (slot clearing, 48 sprite passes); bands: **yes** (`FineScroll = 0`); reveal: no |
| 8 | Blink and flash of sprites | `DrawSpriteObjects` | **yes** (rendering.md 3) |
| 9 | Popup/trail ring | `MaybeEmitPlayerTrail`, `EmitPlayerTrail`, `UpdatePopupRing` | no (render slots 6..10 are not scanned by contacts) |
| 10 | Tile animation | `AnimateTiles` | no (display remap only; map bytes unchanged) |
| 11 | Foreground overlay | `DrawForegroundOverSprites` | no |
| 12 | HUD BONUS flash | `UpdateHud`, `BonusFlashTimer` | no (the timer itself is set by gameplay, `ApplyCollectionRewards`) |
| 13 | Tally pot flame | `AnimateTallyPotFlame` | no |
| 14 | Game-over letters | `RunGameOverScreen` | no, but 8 mixer draws |

## 1. Fireflies

Records: 20 x 8 bytes at ds:6EA9..6F48 (inside the `FlakeTable` label's extent; the flake
words end at 6EA8). Fields: +0 X and +2 Y in 1/8 pixel (word), +4 X velocity and +5 Y velocity
(signed bytes, 1/8 px per frame), +6 retarget timer (signed byte), +7 flee counter (low 3
bits). Free: +0 = 55AAh. `ResetLevelState` writes 55AAh to every word of the block.

Creation: `SpawnFireflyAtPlayer` (player hits a side tile with `TileFlagsTable` bit 10h) takes the
first free record; +4, +5, +7 = 0, +6 is stale (whatever the previous occupant left). Pickup
action loc_885F sets +7 = 7 in all 20 records (flee). Fireflies are never freed during a
level.

Per frame, for each live record in order (`UpdateFireflies`, step 20):

```
timer -= 1
if timer < 0:                                        ; retarget
    timer = (seed() & 7) + 3
    wx = mixer() & 0Fh;  if PlayerX < X/8: wx = -wx;          if flee & 7: wx = -wx
    wy = mixer() & 0Fh;  if PlayerY < Y/8 + 32: wy = -wy;     if flee & 7: wy = -wy
    vx = seed() & 1Fh, negated if wx < 0
    vy = 2 if wx == 0 else min(|wy| * 8 / |wx| (unsigned div), 32);  negated if wy < 0
    if (SpritePassCounter & 0Fh) == 0 and (flee & 7) != 0: flee -= 1
X += vx; if signed overflow: undo                    ; Y += vy, no guard
plot at (X/8 - CameraCol*16, Y/8 - CameraRow*16) if both unsigned < (320, 176)
colour: timer even -> background | 0Eh (plane 0 kept); odd -> 15
```

(X/8 means `sar 3`.) A firefly is steered toward the player's X and toward a point 32 px above
the player's anchor Y (it heads down while `PlayerY >= Y/8 + 32`), and away from both while
fleeing. The plot ignores `FineScroll` and
`ShakeRows` (quirk: fireflies are offset by up to 15 px from the background when the view is
finely scrolled). `WanderStepX`/`WanderStepY` (SC-ENT: `WanderStepX`/`WanderStepY`) hold wx, wy
as scratch. GC index 1 is set to 0 at the end. RNG: random.md 4.

## 2. Screen shake

State: `ShakeMagnitude` (ds:6BEA, byte), `ShakeRows` (ds:6BF8, word, pixels). Both cleared by
`ResetLevelState` (the routine's existing comment claiming `ShakeRows` survives is wrong: ds:6BF8
lies in the cleared block 6BC4..6C0B).

Setters (all run before step 27): 8 `LandPlayerOnGround` (hard landing), 9 `UpdateObjects`
(while `EnemyTransformTimer = 7`) and `SpawnPlayerBurst`, 7 `UpdateBossFight`, `ProcessPlayerContacts`
(loc_8582, loc_864F) and `UpdateProximityTriggers` (written as ds:[6BEAh]), 4
`UpdateLevel5Sequence` and `UpdateBossFight`.

```
UpdatePlayer tail (step 8):   ShakeMagnitude = max(ShakeMagnitude - 1, 0)
UpdateCameraShake (step 27):
    m == 0: nothing
    m == 1: ShakeRows = 0
    m >= 2: if SpritePassCounter even: ShakeRows = 0
            else: if CurrentAnimId not in (5, 20h): PlayerY -= 3
                  ShakeMagnitude += 1 (byte); ShakeRows = ShakeMagnitude
```

Net decay: one per two frames. `ShakeRows` is read by the next frame's `CopyRingWindowToPage`
(image moved down, top rows black) and `DrawSpriteObjects` (sprite rel Y, which also changes
the drawn flags). Gameplay readers of `ShakeMagnitude`: `UpdateChargerChild`,
`SpawnChildOnPlayerBox` (level 5). The shake is vertical; the `PlayerY -= 3` jolt is gameplay
(gravity and collision see it next frame).

## 3. Point particles

20 records of 6 bytes at ds:7DE6 (`DebrisRecord`): +0 X, +2 Y (world pixels), +4 angle (index
into `SineTable` ds:6F90 for X and ds:7090 for Y; 256 entries, amplitude 64), +5 speed (signed
byte). X = FFFFh free. Spawned by `SpawnDebrisLine` (3 dots along a ray) through
`AllocDebrisRecord`, which has no bound: when all 20 are busy it walks on into the table at
ds:7E5E (read by `UpdateObjectTerrain`; owner ENT) (quirk).

Per frame (`UpdateEffectParticles`, step 17), for each live record:

```
X += ((sbyte(Sine[a]) sar 2) * speed) sar 4
Y += ((sbyte(Cos[a])  sar 2) * speed) sar 4
plot white (OR into all planes) at (X - CameraCol*16, Y - sbyte(FineScroll) - CameraRow*16)
     if both unsigned < (320, 176)
X = FFFFh                                            ; freed after one frame, always
```

So each spawn shows one dot, displaced by one step from its spawn point. The comment above
the routine says XOR; the instruction selects OR (1003h). No `ShakeRows`.

## 4. Effect-source sway

70 effect sources at ds:8F1D (7 bytes: +0 X, +2 Y, +4 frame or FFFFh, +6 sway byte). Each
frame `BuildEffectDrawList` (step 10) copies the first 20 sources inside the window (tile
column - CameraCol in 0..22, tile row - CameraRow in 0..43; unsigned lower bound, signed upper
bound) into render slots 55..74 (+0 X, +2 Y, +4 frame, +9 source pointer); unused list slots
get frame FFFFh. For each copied source:

```
if SpritePassCounter even: s = sbyte(s) + 1; if s >= 4: s = -3   (stored)   ; else delta = 0
Y += s (even ticks only)
```

Sequence of s: ..., -3, -2, -1, 0, 1, 2, 3, -3, ... (sums to 0 over 7 steps: a bob of up to
6 px). Only copied sources move, so a source's Y depends on how long it was inside the window
and among the first 20. The list is the contact list for pickups (`ProcessPlayerContacts`),
so the sway and the window are gameplay.

## 5. Wind and snow flakes

State: `SnowWind` (ds:6BF6, word), `ScriptPointer` (ds:2DBC), `ScriptFrameCounter` (ds:2DBE),
`FlakeTable` (ds:6CA9, 256 words). `LevelScriptTable` (ds:2D40, 16 words) gives the script
per level: levels 0..14 point to ds:2D60 (FFFFh: no script); **level 15 (index 0Fh)** points
to ds:2D76:

| time (frames) | wind delta | wind limit |
|---|---|---|
| 01B8h (440) | +1 | 28h |
| 0370h (880) | +6 | 64h |
| 0528h (1320) | +1 | FFh |
| FFFFh | end | |

(An identical copy at ds:2D62 is unused.) `ResetLevelState` sets `ScriptPointer` and
`ScriptFrameCounter = 0`; the per-level reset clears `SnowWind`.

Per frame (`UpdateWindAndFlakes`, step 21):

```
ScriptFrameCounter += 1
if (SpritePassCounter & 3) == 0 and entry.time != FFFFh:
    if entry.time < ScriptFrameCounter (unsigned):
        SnowWind += entry.delta
        if next.time < ScriptFrameCounter: ScriptPointer += 6
    SnowWind = clamp(SnowWind, 0, entry.limit)        ; signed compares, CURRENT entry's limit
if SnowWind != 0:
    for i in 0 .. SnowWind-1:                          ; flake count = wind
        FlakeTable[i] += 4Fh                           ; 2 rows down, 8 px left per frame
        a = (FlakeTable[i] - CameraCol) & 1FFFh        ; parallax: 8 px per camera tile
        if a >= 1B58h: a -= 1B58h; FlakeTable[i] = a   ; wrap; the camera offset is baked in
        plot one white pixel (OR) in byte a, mask 02h shl ((low byte rol 1) & 3);
        the first SnowWind - SnowWind/2 flakes also plot 2 pixels on the next row
    FlakeTable[mixer()] = mixer() << 8 | mixer()       ; 3 draws, evaluated in this order
```

`SnowWind` is gameplay: `ApplyWindDrift` (from `UpdatePlayer`) does `PlayerVelX -= SnowWind
shr 3` with a floor of -60h, and `AnimateTiles` doubles its rate when `SnowWind >= 14h`
(unsigned). The wind ramps from frame 440 of level 15 (counted from level setup or respawn,
since `ResetLevelState` resets the counter) and reaches 255 at about frame 1320 plus the
ramp. Flake pixels are visual only, but the table replacement consumes 3 mixer values per
frame while the wind is nonzero. With wind, ES is left = A000h.

## 6. Palette fade (dark zones)

State: `FadeOutActive` (ds:6C01), `FadeInActive` (ds:6C02), `PaletteFadeStep` (ds:6C03),
`LightsOffFlag` (dark-zone flag; owner: contacts). All cleared by `ResetLevelState`.

Requests: contact action loc_876C (if not dark: sound 1, fade out, `LightsOffFlag = 1`), loc_8790
(if dark: fade in, `LightsOffFlag = 0`), `LevelTransitionStart` (if dark: fade in, run during the
iris), intro setup (MODULE3 9559). Each request sets the step to 0.

`StepPaletteFade` (after `PresentFrame`, and inside the iris loop):

```
if not (FadeOutActive or FadeInActive): return
PaletteFadeStep += 1
src = LevelPaletteTable[CurrentLevel] (48 bytes, 16 RGB 6-bit), dst = ds:ACB7 (dark palette)
if FadeInActive: swap src, dst
for each of 48 components:
    d = src - dst (byte); if |d| <= PaletteFadeStep: out = dst; else out = src -/+ PaletteFadeStep
    write out to DAC entries 0..15
if every component reached dst: FadeOutActive = FadeInActive = 0
```

Each step is computed from the original endpoints (linear, 1 per frame, at most 63 frames).
No routine besides the fade reads the flags or the step, so the fade is a presentation
controller; it must still advance once per gameplay frame (and once per iris frame).
`ResetLevelState` calls `SetLevelPalette`, so a respawn in a dark zone restores the level
palette.

## 7. Transitions

- **Iris** (`RunIrisClose`, from `LevelTransitionStart` at level exit): copy `DrawPage` to
  `DisplayPage`; empty slots 2..116 (two loops of 113 and 115 slots; the second writes
  FFFFh at ds:5736, one record past the array, in padding); centre `IrisCenterX = PlayerX -
  CameraCol*16`, `IrisCenterY = PlayerY - CameraRow*16 - 16 - FineScroll`; `IrisBottomRow =
  max(2 * IrisCenterY, 240)` (unsigned). Radius 230, speed 4, speed + 1 every 20 frames; 48
  frames. Each frame: 65 quarter-circle points `(cx + sin(a)*r/64, cy + cos(a)*r/64)` for a =
  0..64 (sine tables, `r` = low byte of the radius), kept only when y decreases strictly and
  is below `IrisBottomRow` (`IrisPointX`/`IrisPointY`, `IrisPrevPointY`); then rows from
  `IrisBottomRow` down to 1 (`IrisScanRow`) black out everything outside
  `[2cx - spanX, spanX]` on the row and its mirror `2cy - row` (`IrisSpanX`, updated at each
  point row). Then `DrawSpriteObjects` (only slots 0 and 1 remain: the player stays visible
  over the black), `FlipDisplayPage`, `WaitVerticalRetrace` (not `PresentFrame`: retrace
  paced, about 70 Hz), `StepPaletteFade`, radius -= speed. The blackout accumulates in the
  pages from frame to frame. After the last point the loop reads stale entries of the point
  arrays (from the previous frame or from `BuildDecorList`, which uses the same 140 bytes as
  its pointer list) until a row matches or row 0; the extra spans lie outside the circle, so
  only the run time differs (quirk).
- **Closing bands** (`ClearStaggeredBlocks`, level entry, respawn, cave): `FineScroll = 0`
  (gameplay), then 9 steps on the displayed page: rows 10k..10k+9 and 166-10k..175-10k turn
  black (20 blocks of 16 x 10 each), two vertical retraces per step: two black bands close
  from the top and bottom edges of the 176-row field to the middle.
- **Column reveal** (`RevealLevelColumns`, level entry, cave): 10 steps; step k copies the
  16-px columns at x = 160 - 16k and x = 160 + 16k (176 rows) from `DrawPage` to
  `DisplayPage`, two retraces per step: a centre-out reveal.
- Death bounce, tally, game over, intro: rendering.md 3.6 and SC-FRONT/SC-LOOP specs.

## 8. Uncertainty

- Firefly +6 is stale on allocation, so the first retarget time of a new firefly depends on
  the previous occupant (deterministic, but the implementer must keep the old byte). MINOR.
- `AllocDebrisRecord` overflow into ds:7E5E: consequences belong to the owner of that table
  (ledger, For other owners).
