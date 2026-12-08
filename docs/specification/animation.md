# Animation systems (specification)

Owner: semantic-closure worker PRES. Source of truth: src/MODULE2.ASM and src/MODULE3.ASM
(labels cited). C: c/player.c (`AdvancePlayerAnim`), c/objects.c (`UpdateObjects` script
step), c/screens.c (`StepSpriteAnimation`), c/render.c (`AnimateTiles`). Frame word layout
and the visibility pass: [rendering.md](rendering.md) 3.

## 1. Common rules

- All sprite animation advances in the **simulation** (MainFrameLoop steps 1..10 and the
  special loops), never in the drawing routine. The only per-slot state the sprite pass
  advances is the blink countdown (+11h) and the drawn/flash bits.
- Frames are held by repeating a frame word in the script: one script word is consumed per
  call, and the callers below run once per gameplay frame (unless gated as stated). There is
  no per-frame duration field.
- A script word with bit 15 set (negative) is a **relative jump in bytes**, measured from the
  jump word itself (`add bx, ax`), normally backwards to the loop start.
- Frame words in scripts carry flag bits in their high byte (bits 13..15); each format below
  says which bits are kept.

## 2. Player (`AdvancePlayerAnim`)

State: `PlayerAnimPtr` (ds word), `CurrentAnimId`, `PlayerFrameWord` (= render slot 1 +4,
ds:4F20), `FrameFlagsRaw`, `PlayerFacing`. A state selects a script with
`AnimSeqPtrTable[id]` (`SetPlayerAnim*` routines, MODULE3 ~4170; owner: player).

```
w = [p]
if w < 0: p += w; w = [p]          ; ONE jump only: the target word is used as a frame even
                                   ; if it is itself negative
FrameFlagsRaw = high byte of w     ; bit 6 = attack frame flag (read by the attack code)
PlayerFrameWord = (w & 1FFFh) | (PlayerFacing & 80h) << 8
PlayerAnimPtr = p + 2
```

- The write clears bits 13 (drawn) and 14 (flash) of the player's frame word: the player's
  drawn flag is only valid between the sprite pass and the next animation step.
- Callers: the player state handlers `UpdatePlayerStateHurt`, `...Idle`, `...Charge`, `...Crouch`,
  `...Run`, `...Jump` and `...Attack` (inside `UpdatePlayer`, step 8); the exit walk and tally
  loops (`LevelTransitionStart`, `ItemTallyPath`, `LevelExitNoTally`); the intro scene
  (`RunLevelIntroScene`, twice). Several handlers write
  `PlayerFrameWord` directly instead (fixed frames, e.g. 0Ch/0Dh in `ApplyAirMotionAnim`).
- The idle animation choice uses the 18.2 Hz slow tick (`SlowTickCount` & 1FFh against the
  table at ds:79E0; timing.md): the only wall-clock-dependent animation.

## 3. Children (script step inside `UpdateObjects`, loc_6881..loc_68D7)

Children are render slots 11..22 (+0Ch script pointer, +9 facing byte, +6 owner pointer).

```
p = child.script
while [p] < 0: p += [p]                         ; chained jumps (loop until a frame word)
w = [p]
ScriptFrameFlags = (high byte of w & E0h) | low byte of EnemyTransformTimer
f = (w & 1FFFh) + 138h                          ; children use the sprite bank from frame 312
if EnemyTransformTimer != 0:                              ; global override (owner: objects)
    if EnemyTransformTimer == 7: ShakeMagnitude = 9
    look f up in the 6-byte range table at ds:A801 (lo, hi, base): first entry with
    f <= hi; if lo <= f: f = base + 35h and the script pointer is NOT advanced (frozen)
if not frozen: child.script = p + 2
child.frame = (child.frame & 6000h) | (f & 1FFFh) | (child.facing & 80h) << 8
call ChildHandlerTable[owner kind]
```

- Bits 13/14 (drawn, flash) are **preserved** here, unlike the player and intro steps.
- The top 3 bits of the script word are event flags for the child handler
  (`ScriptFrameFlags`; e.g. the leap child waits for nonzero).
- Runs once per frame per live child at step 3 (and once more in a cave-trigger frame).
- `EnemyTransformTimer` is set by `ApplyCollectionRewards` (294h after a bonus completion) and others; its meaning is
  outside this spec (owner: entities/progression).

## 4. Intro and screen sprites (`StepSpriteAnimation`)

```
w = [p]; if w < 0: p += w; w = [p]               ; one jump
slot.frame = ((w & 1FFFh) + 138h) | (slot.facing & 80h) << 8    ; clears bits 13, 14
slot.script = p + 2
```

The instruction masks the high byte with 1Fh, i.e. `& 1FFFh` (the current source comment
agrees; an earlier one said `& 1Fh`). Callers: intro scene loops (RunLevelIntroScene).

## 5. Player projectiles (`UpdatePlayerProjectiles`, step 4)

Slots 2..5. A slot whose drawn bit is clear (not drawn in the last pass) is freed first.
Otherwise it moves, then:

```
w = [p]; if w < 0: p += w; w = [p]               ; one jump
slot.frame = w | (slot[+7] & 80h) << 8           ; whole word kept, facing ORed into bit 15
slot.script = p + 2
```

The frame word is replaced, so bits 13/14 come from the script word (normally 0): a
projectile's drawn flag is rebuilt by each sprite pass.

## 6. Simple cyclers

| Animation | Routine (step) | Rule |
|---|---|---|
| Burst particles (slots 23..54) | `UpdateBurstParticles` (5) | frames 46h..49h cycle by one on even `SpritePassCounter` while VelX != 0; at lifetime 0 the blink countdown is set to 0Fh, the sprite pass then shows it 1 frame in 4 (black silhouette otherwise) and the slot is freed once the countdown is 0 (SC-ENT spec) |
| Score pop-ups (slots 75..90) | `TickDebrisSlots` (6) | Y -= 1 and lifetime -= 1 per frame; freed when lifetime reaches exactly 0 |
| Popup/trail ring (slots 6..10) | `UpdatePopupRing` (1), `MaybeEmitPlayerTrail` | frame (low 13 bits, high byte masked with 1Fh) +1 and Y -1 per frame; freed at frame >= 3Ah. Trail records start at frame 35h, emitted every 4th `SpritePassCounter` |
| Effect sources (slots 55..74) | `BuildEffectDrawList` (10) | no frame change; Y sway (effects.md 4) |
| Tally pot flame (slot 4 +4, `RenderSlot4Frame`) | `AnimateTallyPotFlame` (tally loops) | 68h..6Dh, +1 every 4th `SpritePassCounter` |
| Boss parts, gauge | boss code (SC-BOSS) | |

## 7. Tile animation (`AnimateTiles`, step 14)

- Tables: `BuildAnimatedTileTables` builds three 256-byte remap phases (`AnimPhase0Table`
  ds:6688, `AnimPhase1Table` 6788, `AnimPhase2Table` 6888) and `AnimTileFlags`
  (SC-LEVEL spec).
- State: `AnimRemapPtr` (6688h/6788h/6888h), `AnimTickCounter` (byte, per-level reset),
  `AnimVisibleFlag` (an animated tile is in view; set when rows/columns are drawn),
  `VisibleTileFlags`.
- Per frame: if `AnimVisibleFlag == 0` nothing happens (the tick counter does not run either).
  Else `AnimTickCounter += 1`; when `(AnimTickCounter & 3) == 0` (or `& 1` while `SnowWind >=
  14h`, unsigned) the phase advances (`AnimRemapPtr += 100h`, wrapping after 6888h) and the
  20 x 11 visible cells are rescanned and redrawn through the new phase, rebuilding
  `AnimVisibleFlag` and `VisibleTileFlags`.
- The map bytes never change: collision and every gameplay reader see the base tile ids.
  Tile animation is visual only; its cadence depends on visibility and wind.
- Note the rescan covers 11 rows, while the ring holds 12 (the 12th row shows the phase it had
  when it was drawn).

## 8. Where frames advance, by phase of the frame

| Phase | Advances |
|---|---|
| Steps 1..10 (simulation) | popup ring, children, projectiles, bursts, score pop-ups, player, effect-source sway |
| Step 14 | tile animation phase |
| Step 18 (sprite pass) | blink countdowns (all slots), drawn/flash bits, `SpritePassCounter` |
| Steps 20, 21 | firefly motion, flake motion (effects.md) |
| Special loops | tally flame and player walk, intro sprites, game-over letters (`UpdateGameOverSprites`) |

A native renderer may interpolate positions between frames but must take frames, blink and
visibility from the simulation snapshot.
