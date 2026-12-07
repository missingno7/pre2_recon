# Rendering, presentation and their separation from simulation (specification)

Owner: semantic-closure worker PRES. Source of truth: src/MODULE1..4.ASM (labels cited).
C renderings: c/game.c (main loop), c/sprites.c (`DrawSpriteObjects`, `draw_object`),
c/render.c (ring, tiles, scroll, foreground, flakes, flip), c/level.c (HUD, particles,
shake, fireflies, camera). Names are the ones proposed in build/proposals/SC-PRES.txt.
Related specs: [camera.md](camera.md), [effects.md](effects.md), [animation.md](animation.md),
[random.md](random.md), [timing.md](timing.md), [hardware-artifacts.md](hardware-artifacts.md).

## 1. Central answer

**Can a native engine render the same simulation state repeatedly, at any frequency, without
advancing gameplay or consuming RNG?** Yes, but only after the following work, which the
original performs inside drawing routines, is moved into the fixed-step simulation and run
exactly once per original call:

1. The **sprite visibility pass** of `DrawSpriteObjects`: `SpritePassCounter += 1` (the global
   gameplay frame counter), the blink/hurt countdown decrement of every non-empty render slot,
   the drawn flag (bit 13 of the frame word, read by contacts, despawn and boss logic in the
   next frame) and the consumption of the flash flag. This is gameplay state.
2. `UpdateEffectParticles`: one-frame movement and freeing of the point particles.
3. `UpdateFireflies` and `UpdateWindAndFlakes`: RNG consumption (both generators), firefly
   state, the wind script and `SnowWind`, which the player physics reads next frame.
4. `AnimateTiles` and `RedrawOverlayTiles` state: animation phase and tick (visual only), and
   `GridDirtyFlag`, which can select the vertical camera step table (gameplay).
5. `UpdateHud`'s extra-life award (`IncrementPlayerLives` and a debris popup).
6. `UpdateCameraShake` (moves `PlayerY` and sets `ShakeRows`, which feeds the next visibility
   pass), `BuildEffectDrawList` (moves effect sources; builds the contact list),
   `ClearStaggeredBlocks`' `FineScroll = 0`, `RunIrisClose`'s slot clearing and its 48 extra
   visibility passes, and the palette-fade controller step.

After that, the image of a gameplay frame is a pure function of an immutable snapshot
(section 7). Rendering it zero, one or many times changes nothing. A presenter that wants
smooth motion may interpolate between two snapshots, but must not re-run any routine above.

## 2. Per-frame pipeline and effect classification (question 1)

Classes: (1) pure presentation; (2) simulation-relevant state mutation; (3) animation state
advancement; (4) one-shot presentation event; (5) RNG consumption; (6) timing or
synchronisation; (7) historical framebuffer/VRAM management.

`MainFrameLoop` (MODULE1, label after the LevelRestart sequence; c/game.c) runs, per frame:

| # | Routine | Classes | Effects of class 2, 3, 5: state, when, consumer |
|---|---|---|---|
| 1 | `UpdatePopupRing` | 3 | trail/popup slots 6..10: frame +1, Y -1, free at frame 3Ah. Consumer: only the sprite pass (popup slots are not scanned by any contact loop) |
| 2 | `UpdateFollowerSlots` | 2 | weapon hits on objects and cell-change records (not owned here) |
| 3 | `UpdateObjects` | 2, 3, 5 | child scripts (animation.md 3), `ScriptFrameFlags`, `EnemyTransformTimer` remap, shake 9; wandering child RNG |
| 4 | `UpdatePlayerProjectiles` | 2, 3 | frees projectiles whose drawn flag was clear **in the previous sprite pass** |
| 5 | `UpdateBurstParticles` | 2, 3 | burst timers; blink 0Fh at timer 0; free when blink (decremented by the sprite pass) reaches 0 |
| 6 | `TickDebrisSlots` | 2, 3 | debris Y -1, lifetime |
| 7 | `UpdateTerrainEntities` | 2 | platforms (render slots 91..97) |
| 8 | `UpdatePlayer` | 2, 3 | reads `SnowWind` (ApplyWindDrift) and decrements `ShakeMagnitude` |
| 9 | `ProcessPlayerContacts` | 2, 5 | reads drawn flags of children, bursts and the effect draw list built **last frame** |
| 10 | `BuildEffectDrawList` | 2, 3 | rebuilds slots 55..74 from the 70 effect sources inside the camera window **of last frame's camera**; sway moves source Y (effects.md 4) |
| 11 | `TryCaveTrigger` | 2, 4, 6, 7 | may teleport the player and run an extra simulation + sprite pass inside this frame (camera.md 6) |
| 12 | `UpdateProximityTriggers` | 2 | map reveals; shake 7 |
| 13 | `UpdateCameraFollow` | 2 | camera for this frame's image and next frame's gameplay windows (camera.md) |
| 14 | `AnimateTiles` | 3, 1, 7 | `AnimTickCounter`, `AnimRemapPtr` phase, `AnimVisibleFlag`, `VisibleTileFlags`: visual only (no collision or AI reads) |
| 15 | `RedrawOverlayTiles` | 2, 1, 7 | `GridDirtyFlag`, `ScrollAnimCounter`, `PrevCameraCol/Row`; `GridDirtyFlag` is read by `UpdateVerticalCamera` next frame |
| 16 | `CopyRingWindowToPage` | 1, 7 | none (writes cs:`ShakeOffsetBytes` scratch) |
| 17 | `UpdateEffectParticles` | 2, 1 | move each live particle, plot, then free it (one-frame lifetime). Consumer of the pool: `AllocDebrisRecord` (free slot search), and through its overflow the 7E5E table (effects.md 3) |
| 18 | `DrawSpriteObjects` | 2, 3, 1, 7 | `SpritePassCounter += 1`; per slot: blink -1 (saturating), drawn flag, flash consumed (section 3). Consumers: every gameplay `SpritePassCounter` test in the next frame and in steps 20..23 and 27 of this frame; drawn-flag consumers in section 3.5 |
| 19 | `DrawForegroundOverSprites` | 1, 7 | none (leaves ES = LevelSegment) |
| 20 | `UpdateFireflies` | 3, 5, 1 | firefly records, `RandomSeed`, mixer; flee countdown on `SpritePassCounter & 0Fh = 0` |
| 21 | `UpdateWindAndFlakes` | 2, 3, 5, 1 | `ScriptFrameCounter += 1`, wind script, `SnowWind` (read by steps 8 and 14 next frame), 3 mixer draws while wind blows, flake table |
| 22 | `UpdateLevelState` | 2, 4 | level end/respawn/game over; CF = 1 leaves the loop (`LevelRestart`); may run the iris, tally, death bounce |
| 23 | `UpdateHud` (CF = 0 only) | 2, 1, 7 | extra life per 25000 points (`ExtraLifeBlocks`, `Lives`, debris popup E3h); HUD caches (presentation) |
| 24 | `PresentFrame` | 6, 7 | `FlipDisplayPage` (swap pages), `WaitSoundTicks` (frame pacing, input/audio service; timing.md) |
| 25 | `StepPaletteFade` | 3, 1 | fade step counter and flags (effects.md 6); DAC written after the flip |
| 26 | `ApplyCollectionRewards` | 2 | bonus completion (BONUS letters): effect burst, `BonusFlashTimer`, `EnemyTransformTimer` |
| 27 | `UpdateCameraShake` | 2 | `PlayerY -= 3` on odd ticks, `ShakeMagnitude += 1`, `ShakeRows` for **next** frame's steps 16 and 18 (effects.md 2) |

Ordering facts a reimplementation must keep:

- Gameplay in frame N reads the drawn flags, the blink countdowns and `SpritePassCounter` as left
  by the sprite pass of frame N-1 (one-pass lag), and the camera of frame N-1 for
  `BuildEffectDrawList` and `IsInCameraWindow` activation; the camera moves at step 13.
- `SpritePassCounter` is incremented at step 18, so steps 19..27 of frame N see the new
  value (readers: 20, 21, 22's exit loops, 23, 27), and steps 1..17 of frame N+1 see the same
  value.
- `ShakeRows` and `PlayerY` change at step 27, after the image of frame N was presented; the
  image of frame N+1 uses them.
- The wind written at step 21 is consumed by `UpdatePlayer` (step 8) and `AnimateTiles`
  (step 14) of frame N+1.

## 3. Render slots and the sprite visibility pass

### 3.1 Record

116 render slots of 18 (12h) bytes at ds:4F0Ah..5731h (`RECORDS.INC`). Fields used by the
pass: +0 X (word, world pixels, anchor), +2 Y (word, world pixels, **bottom** anchor), +4 frame
word, +11h blink countdown (byte). Frame word: bit 15 mirror, bit 14 flash request, bit 13
drawn flag, bits 0..12 frame number; FFFFh = empty slot.

Slot map (index: address, user): 0: 4F0A alternate-mode display / club follower; 1: 4F1C
player (`PlayerHurtTimer` = its +11h, so the player's hurt timer **is** its blink countdown);
2..5: player projectiles (thrown weapons: `UpdatePlayerProjectiles` moves them,
`UpdateFollowerSlots` hit-tests them); 6..10: popup/trail ring; 11..22: children (12); 23..54: bursts (32);
55..74: effect draw list (20); 75..90: debris (16); 91..97: terrain entities (7); 98..102:
level-5 projectile mirrors; 103..107: boss parts; 108..115: boss gauge (8).

### 3.2 Order

Slots are visited from 115 down to 0; slot 0 is drawn last (on top), the player (slot 1) is
above every other slot. Overlap order is observable only in pixels.

### 3.3 Per-slot algorithm (`DrawSpriteObjects`, `SpriteObjectLoop`, `loc_28B6`)

For each slot whose frame word is not FFFFh:

```
frame.drawn = 0                                   ; bit 13
mirror = frame bit 15
blink = max(blink - 1, 0)                         ; saturating byte decrement, every slot
if blink != 0 and (SpritePassCounter & 3) != 0: pass = BLACK      ; PlanePassMode 0
elif frame bit 14 (flash):                    pass = WHITE      ; PlanePassMode 10h
else:                                         pass = NORMAL     ; PlanePassMode 1
f = frame & 1FFFh;  w, h = FrameWidths[f];  hx = sbyte(FrameHotX[f]); hy = sbyte(FrameHotY[f])
if mirror: hx = sbyte(w - hx)                     ; byte arithmetic, then sign-extended
left = X - hx
if f == 309:  rel = Y + hy                        ; screen-space frame: no camera, no shake,
                                                  ; no left/right/rel>0 culling
else:
    left -= CameraCol * 16
    if left >= 320 (signed): culled
    if left + w < 0 (signed 16-bit; w unsigned byte): culled   ; left + w = 0 is kept
    rel = Y + hy + ShakeRows - (CameraRow * 16 + FineScroll)
    if rel <= 0 (signed): culled
top = rel - h; if top >= 176 (signed): culled
clip rows above 0 and below 176, bytes left of 0 and right of 320
blit (pass); frame.drawn = 1; frame.flash = 0     ; loc_28B6
```

- `SpritePassCounter` was incremented **once before** the loop, so the blink test uses the new
  value.
- "Culled" slots keep the drawn flag clear and keep their flash request (a flash requested
  while off-screen is shown the first time the slot is drawn).
- BLACK pass: only the mask-clear pass runs (pixels under the sprite mask become colour 0).
  A blinking sprite therefore alternates between its normal image (1 frame in 4) and a black
  silhouette (3 frames in 4), not between visible and invisible (the current source comment,
  "0 = clear pass only: black silhouette", agrees). The drawn flag is set in the BLACK pass too.
- WHITE pass: mask ORed into all four planes: colour 15 silhouette (on clipped paths the
  clear pass also runs first; same pixels, c/sprites.c header).
- Units: X, Y, hot spots in pixels; camera in 16-pixel tiles plus `FineScroll` pixels
  (0..15 normally, see camera.md 4 for larger values).
- Frame 309 (bx = 26Ah) is the boss gauge segment frame placed in screen coordinates
  (`SetGaugeSprites`: X = 13 + 5i, Y = 170).
- Registers: all preserved. Hardware state left: SEQ map mask, GC write mode (see the routine
  comment). DS = DATA.

### 3.4 Meaning of the drawn flag

Bit 13 means "this slot reached the blitter in the last sprite pass" (on screen, including
black blink frames), not "pixels are visible". It is gameplay state. `RandomDebrisFrame`
returns frames with 2000h preset and the burst spawn presets it too; that preset only matters
before the first pass and is harmless for bursts because the contact scan also requires
timer `+0Ch` <= 188 (signed), which blocks them for their first 10 frames.

### 3.5 Consumers of the drawn flag (all read the value from the previous pass)

| Consumer | Use |
|---|---|
| `CullChildAt` / `CullChildFarFromPlayer` | a drawn child is never culled by distance |
| `UpdatePatrolChild`, `UpdateLaunchedChild`, `loc_7CDA`, `loc_771F` | despawn / timer reset for undrawn children |
| `UpdatePlayerProjectiles` | an undrawn projectile is freed before it moves |
| `ProcessPlayerContacts` (children loop, burst + effect-list scan from 50A8h, 52 records) | only drawn records touch the player |
| pickup actions `loc_86B7`, `loc_870A` | only drawn children are hit |
| `ApplyBossPartContact`, `UpdateBossFight` gauge count | boss part must be drawn |
| intro walk-in loop (`loc_8F96`/`loc_8FBB`) | continues while the player's drawn bit is set |
| `DrawForegroundOverSprites` | pixels only |

(Census and line references: build/audit/view_geometry.md F01..F08, D01..D06; spot-checked.)

Animation steps that write the frame word directly (`AdvancePlayerAnim`,
`StepSpriteAnimation`) clear bits 13 and 14; the child script in `UpdateObjects` preserves
them (animation.md).

### 3.6 Other callers of the sprite pass

Every call increments `SpritePassCounter` and decrements every blink countdown, including the
player's hurt timer:

| Caller | Passes |
|---|---|
| `MainFrameLoop` | 1 per frame |
| `TryCaveTrigger` extra pass | 1 extra in the trigger frame (so `SpritePassCounter` advances by 2 that frame) |
| `RunIrisClose` | 48 (radius 230, speed 4 then +1 every 20 passes) |
| `PlayDeathBounce` | 60 |
| tally loops (MODULE3 `ItemTallyPath` and neighbours, 5 sites) | 1 per tally frame |
| intro scene (MODULE3 2 sites), game over (MODULE4) | 1 per screen frame |

## 4. Play-field composition (pure presentation)

Screen: 320 x 200, 16 colours. Play field rows 0..175; HUD rows 176..198 (strip at page offset
1B80h, 40 x 23 bytes per plane).

Draw order of a gameplay frame (each later layer overwrites/ORs onto the earlier):

1. Background tiles from the tile ring (`CopyRingWindowToPage`): world rows from
   `CameraRow*16 + FineScroll`, shifted down by `ShakeRows`; the top `ShakeRows` rows are
   colour 0. Tile animation substitutes tile ids through the current `AnimRemapPtr` phase.
2. Point particles (white, OR; effects.md 3).
3. Sprites (section 3).
4. Foreground tiles over drawn sprites (`DrawForegroundOverSprites`): only when OptionBits
   bit 1 (FRONT.SQZ loaded, segment `ForegroundTileSegment`) and `VisibleTileFlags & 40h`;
   for each slot with the drawn flag, nearby map cells whose `TileFlagsTable` has 40h are
   redrawn from FRONT.SQZ graphics (`TileForegroundGraphic`). Ignores `ShakeRows` (quirk: the
   overlay is not shifted during a shake).
5. Fireflies (effects.md 1), then snow flakes (effects.md 5).
6. HUD (`UpdateHud`): lives (shown capped at 9), score, energy, BONUS letters (all or none,
   flashing on `SpritePassCounter` parity while `BonusFlashTimer` != 0). Glyphs are redrawn only
   when a cached value changed; the strip is then copied to the other page (`HudDirtyCount`).
7. Iris, wipes, reveals: effects.md 7.

Palette: 16 entries; `SetLevelPalette` loads `LevelPaletteTable[CurrentLevel]`; the fade
controller blends it with the dark palette at ds:ACB7 (effects.md 6).

Page flipping: two pages (`DrawPage`, `DisplayPage`); `FlipDisplayPage` writes the CRTC start
high byte and swaps the two words. The page a frame is drawn into is never displayed while it
is drawn. Images persist in pages: transitions edit the previous image (iris, wipe) instead of
redrawing the world. A native presenter must keep the previous composed image for them.

## 5. Behaviour that complicates the separation (question 6)

1. **The gameplay clock lives in the renderer.** `SpritePassCounter` is incremented only by
   `DrawSpriteObjects`; it is read as parity/modulo by `UpdateBurstParticles`,
   `UpdateLevel5Sequence`, `UpdateBossFight`, `UpdateChargerChild`, `CheckBossHits`,
   `TickCellChangeTimer`, `MaybeEmitPlayerTrail`, `BuildEffectDrawList`, `UpdateCameraShake`,
   `UpdateProximityTriggers` (as ds:[6BD5h]: reveal step every 4th frame),
   and as a 16-bit time stamp (`|tick - last| <= 16h`, `< 6`) by boss/effect cool-downs
   (MODULE3 loc_80F7, loc_8AB1). Extra sprite passes (cave trigger, iris, death, tally) shift
   all of them.
2. **Visibility is gameplay** (3.4, 3.5), including the exact culling arithmetic, `ShakeRows`,
   `FineScroll`, the exact signed 16-bit `left + w` test (section 8) and frame 309. A wider native view changes gameplay
   unless the visibility pass keeps the original 320 x 176 window (c/sprites.c has a
   `pre2_view.variant` path that culls against the wide window: that is a deliberate
   gameplay change, not a presentation option).
3. **Blink and hurt timers tick in the renderer** (+11h decrement), including the player's.
4. **Particles are freed by the renderer** (`UpdateEffectParticles`).
5. **Decoration consumes RNG** (fireflies, flakes, flake fill, game-over letters) from the same
   streams as gameplay.
6. **Weather is gameplay**: `SnowWind` pushes the player (`ApplyWindDrift`) and speeds up tile
   animation.
7. **Shake is gameplay**: `UpdateCameraShake` moves the player up 3 px on odd ticks;
   `ShakeMagnitude` gates level-5 spawns (`UpdateChargerChild`, `SpawnChildOnPlayerBox`).
8. **Tile drawing feeds the camera**: edge tiles loaded by scrolling OR `TileClassTable` into
   `GridDirtyFlag`, which selects the step table (camera.md 3).
9. **The effect draw list is a contact list** whose contents depend on the camera window and on
   the 20-entry limit; its sway moves the sources (effects.md 4).
10. **Transitions mutate state**: `ClearStaggeredBlocks` zeroes `FineScroll`; `RunIrisClose`
    clears slots 2..116 (one word past the array, ds:5736) and runs 48 sprite passes;
    `PlayDeathBounce` runs 60 simulation-and-draw passes.
11. **The HUD awards lives** (`UpdateHud`), only on frames where `UpdateLevelState` returned
    CF = 0 and `RespawnState` = 0.
12. **VRAM as data**: `ClassifyTileCache` reads tile pixels back to classify tiles
    (`TileClassTable`, `GridDirtyFlag`); the loader stashes data in VRAM (render_effects.md
    audit, hardware-artifacts.md). A native engine computes the classes from decoded tiles.
13. **Stale hardware state**: routines leave ES = A000h (`UpdateWindAndFlakes` with wind,
    `RunIrisClose`) or LevelSegment (`AnimateTiles`, `DrawForegroundOverSprites`); GC registers
    are left as set. These matter only to code that inherits them (hardware-artifacts.md).

## 6. Pure presentation

`CopyRingWindowToPage`, `DrawTileRow`/`DrawTileColumn` pixel work, `BlitTile*`,
`DrawForegroundTile`, `DrawForegroundOverSprites`, the sprite blit itself (the cs:26E0..26F9
blitter scratch: `SpriteSourceSkip` .. `PlanePassMode`), `BlitHud*`, `DrawHudText`,
`BlackoutSpan`, `CopyColumnStrip`, `ClearBlock16x10`, `FlipDisplayPage` pixels, flake and
firefly plots, `RestoreTileBackdrop`. None of them writes state that gameplay reads, apart from
the hazards in section 5.

## 7. Snapshot for a native presenter

Capture, after step 21 and before `UpdateLevelState` (a transition may then overwrite the
pages; build/audit/render_effects.md "capture points"):

- camera: `CameraCol`, `CameraRow`, `FineScroll`, and the `ShakeRows` used by steps 16/18
  (the value written at step 27 belongs to the next image);
- map and tile animation phase (`AnimRemapPtr`), overlay tiles;
- every slot that reached the blitter in this pass, with its pass kind (NORMAL, BLACK,
  WHITE), frame, mirror and screen position;
- the particle dots plotted at step 17 (they are freed at once, so they must be captured as
  they are plotted), firefly dots and colours, flake dots;
- HUD values and BONUS flash phase (after `UpdateHud`), the palette after `StepPaletteFade`
  (applied after the flip in the original; one frame of palette lag is invisible in practice
  but is the original order).

The presenter may then draw this snapshot any number of times. Interpolation between two
snapshots is presentation-only as long as it never feeds back into the visibility pass
(docs/native-presenter.md describes the existing native presenter).

## 8. Uncertainty

- `UpdateEffectParticles`: the ASM writes GC index 1 (enable set/reset) = 0 before the loop;
  the C (`c/level.c UpdateEffectParticles`) writes it only after. Pixel-only; it matters only if
  a caller leaves enable set/reset nonzero on entry. Not traced (MINOR, ledger).
- The right-edge test `add cl,dl / adc ch,0 / jns` is an exact 16-bit test (the carry
  propagates into CH; the current source comment says so, an earlier one called it an 8-bit
  test); c/sprites.c `draw_object` computes it the same way. A slot with
  `left + w = 0` (right edge exactly at column 0) is not culled and is marked drawn; what the
  blitter does with its zero visible bytes was not traced (pixels only). MINOR.
