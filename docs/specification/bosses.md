# Bosses and scripted level sequences

Owner: SC-BOSS. Source of truth: src/MODULE3.ASM (labels cited); the C rendering is c/objects.c
(UpdateBossFight, CheckBossHits/BossHit, CheckHazardHitsBoss, CheckPlayerBossContact,
ApplyBossPartContact, SetGaugeSprites, UpdateLevel5Sequence, RunLevel9Script, EmitLevel9Sparkles,
DrawLevel9Panel, SpawnDriftParticle, SpawnFallingParticle) and c/effects.c (PlaceBossParts,
ComputeBossPose, FindBossJointOffset = PlaceBossParts, ComputeBossPose, FindBossJointOffset). Names below are the names
proposed in build/proposals/SC-BOSS.txt (old placeholder in brackets on first use).

Conventions: "frame" = one gameplay frame (one MainFrameLoop pass, 3 timer ticks, 24.28 frames/s
with the Sound Blaster, docs/timing.md). Positions are world pixels; velocities are 1/16 px per
frame (`pos += vel sar 4`, arithmetic shift). "Level n" is CurrentLevel n (0-based; level 2 is
LEVEL3.SQZ, the third stage). Render slot n is record RenderSlots + 12h*n (RECORDS.INC layout:
+0 X, +2 Y bottom anchor, +4 frame word, +5 its high byte).

## 1. Which levels have what

UpdateObjects (cs:6822) runs, in this order, before the child and entity walks:

| Order | Condition | Routine | Levels in the shipped data |
|---|---|---|---|
| 1 | BossState != FFh | UpdateBossFight | 2 and 8 (all other levels load BossState FFh) |
| 2 | CurrentLevel == 5 and (LevelFlags & FEh) == 0 and Level5Phase != 3 | UpdateLevel5Sequence | 5 |
| 3 | CurrentLevel == 9 | RunLevel9Script | 9 |

The three are independent. Game terms (from cyxx/blues, which names them; not provable from the
program text): the level-2/8 boss is a five-part sprite boss ("gorilla" in blues), the level-5
sequence is a tree boss whose falling leaves are the L5 projectiles, level 9 is a boss drawn as
background tiles ("minotaur" in blues). The two sprite bosses run the same code, the same
animation scripts and the same sprite frame numbers (195h..1A3h; SPRITES.SQZ is one global sheet,
LoadSpriteSheet); they differ only in the level parameters below.

## 2. The sprite boss (levels 2 and 8)

### 2.1 State

| Name (old) | ds | Type | Meaning | Init / reset |
|---|---|---|---|---|
| BossMinX (BossMinX), BossMaxX (BossMaxX) | 91F7, 91F9 | s16 px | allowed range of BossX | level data |
| BossLevelFactor (BossLevelFactor) | 91FB | u8 | per-level factor: aimed-jump reach = 50h * factor px; contact penalty = 4 - factor | level data |
| BossEnergy | 91FC | s16 | hit points; defeat when it becomes negative | level data |
| BossState | 91FE | u8 | FFh inactive, 0..7 (section 2.4) | level data |
| BossX, BossY | 91FF, 9201 | s16 px | anchor: part P0 position, Y = feet (bottom) | level data |
| BossCounter | 6C05 | u8 | aggression counter, saturating at FFh (IncrementBossCounter) | 0 at ResetLevelState |
| BossVelX, BossVelY | 6C06, 6C08 | s16 1/16 px | velocity | 0 at ResetLevelState |
| BossAnimLatch (BossAnimLatch) | 6C0A | ptr | last BossAnimPtr the cursor was restarted from | 0 at ResetLevelState |
| BossStateTimer | A3F7 | u16 frames | per-state timer | never reset by level setup (stale) |
| BossOpByte (BossOpByte) | A3F9 | u8 | current animation op byte (bit 6 = 'lowered' variant) | stale |
| BossMirrored (BossMirrored) | A3FA | u8 0/1 | 1 when BossX < PlayerX (unsigned): parts mirrored | stale |
| BossDistX | A3FB | u16 px | abs(PlayerX - BossX) (16-bit) | stale |
| BossHitTick (BossHitTick) | A3FD | u16 | SpritePassCounter of the last damaging hit | stale; SpritePassCounter itself is zeroed by ResetLevelState |
| BossAnimCursor (BossAnimCursor) | A3FF | ptr | cursor in the animation scripts (image value A427h) | stale |
| BossAnimPtr | A401 | ptr | animation script requested by the state machine | stale |
| BossPart0..4 X/Y/Frame (BossPart0X..BossPart4Frame) | A403..A420 | 5 x {s16 X, s16 Y, u16 frame} | pose computed this frame (section 2.6) | workspace |
| BossStrikePartSlot (BossStrikePartSlot) | A421 | ptr | render slot holding P4 | set by PlaceBossParts |
| BossGuardPartSlot (BossGuardPartSlot) | A423 | ptr | render slot holding P3 | set by PlaceBossParts |
| BossWeakPartSlot (BossWeakPartSlot) | A425 | ptr | render slot holding P2 | set by PlaceBossParts |
| BossSlot103..107 X/Y/Frame/Flags (BossSlot103X..BossSlot107Flags) | 5648..5695 | render slots 103..107 | the drawn parts | ResetRenderSlots: FFFFh |

The level block BossMinX..BossY (ds:91F7..9202) lies inside the template copied by ResetLevelState
(9203h -> 815Eh, 10A5h bytes), so every level start and every checkpoint respawn restores the
boss to its level-data values (full energy, state 0, start position).

Level data (measured from the shipped levels, tests/game.py `started(n)` state):

| Level | BossMinX | BossMaxX | BossLevelFactor | BossEnergy | BossState | BossX, BossY |
|---|---|---|---|---|---|---|
| 2 | 0C70h | 0FD0h | 2 | 64h (100) | 0 | 0E20h, 02E0h |
| 8 | 0680h | 08C0h | 3 | 32h (50) | 0 | 0870h, 0100h |
| all others | - | - | - | - | FFh | - |

### 2.2 Per-frame order (UpdateBossFight, cs:70D7)

1. Gauge: n = BossEnergy shr 3 (unsigned), forced to 0 when slot 103's frame word is FFFFh, or
   BossState == 6, or slot 103's drawn bit (frame bit 13, set by DrawSpriteObjects when the
   sprite was actually drawn last frame) is clear. SetGaugeSprites(n) (section 5).
2. X motion: x = BossX + (BossVelX sar 4); BossX = x only if x >= 0 (signed) and
   BossMinX <= x <= BossMaxX (signed). Otherwise BossX is unchanged and BossVelX is kept.
3. Y motion: BossY += BossVelY sar 4.
4. Ground: if BossVelY >= 0 and the map cell (row = BossY sar 4, col = BossX sar 4, each taken
   as 8 bits: 256-wide map) has GroundTypeTable[tile] != 0: BossY &= FFF0h; if BossVelY != 0
   then ShakeMagnitude = 7 (landing quake); BossVelY = BossVelX = 0. Otherwise (airborne or
   rising) gravity: if BossVelY < E0h (signed) then BossVelY += 10h. Terminal fall E0h.
   Quirk: the probe leaves ES = LevelSegment (ES model only).
5. BossMirrored = (BossX < PlayerX) unsigned; BossDistX = abs(PlayerX - BossX) (16-bit, jns/neg).
6. Activity gate: if BossDistX > 190h or abs(PlayerY - BossY) > FAh (both unsigned after abs):
   return. Steps 7-9 (state machine, animation, hit tests) do not run; motion (2-4) and the
   gauge (1) do.
7. State machine (section 2.4).
8. Animation op (section 2.5) and part placement (2.6), except on the defeat frame (state 6 exit).
9. CheckBossHits (section 2.7).

Contact damage to the player (CheckPlayerBossContact, section 2.8) is called from inside the
state machine only (states 2 up to the leap, 3 and 4), before the parts move this frame.

### 2.3 Animation scripts (ds:A427..A484, BossAnimScripts)

A script is a byte list: bytes 00h..7Fh are ops (one per frame), bytes 80h..FFh are signed
relative jumps of the cursor (applied without consuming a frame; every script ends in one).
Op index = byte & BFh (bit 6 only selects the 'lowered' variant, section 2.6).

| Script | Bytes | Used by |
|---|---|---|
| A427 | 00 x6, 40 x6, loop | state 0 (player far) |
| A434 | 00 x3, 40 x3, loop | state 1 |
| A43B | (10 50 10 11 51 11) x3, (00 00 40 40) x4, loop | state 2 before the leap |
| A45E | 03, loop | rising / leap / jump frames |
| A460 | 04, loop | falling with BossEnergy >= 64h (signed); state 7 falling |
| A462 | 07, loop | falling with BossEnergy < 64h |
| A464 | 0D 0D 0D 0E 0E 0E, loop | state 3 falling |
| A46B | 0D 0D 0C 0C, loop | state 3 mid range |
| A470 | 0D 0D 0E 0E, loop | state 3 close (BossDistX <= 19h) |
| A475 | 12 12 52 12 0E 0E 4E 0E, loop | state 4 |
| A47E | 05, loop | state 5 (hit stagger) |
| A480 | 05 05 0F 0F, loop | state 6 (defeat rise) |

Ops 01, 02, 06, 08, 09, 0A, 0B exist in the op table but no script uses them.

Cursor rule (loc_7534): if BossAnimPtr != BossAnimLatch then BossAnimLatch = BossAnimCursor =
BossAnimPtr. Then follow jump bytes, take the op byte (BossOpByte = it), advance the cursor by one.
A state that does not write BossAnimPtr this frame keeps the running script. Quirk: BossAnimPtr,
BossAnimCursor and BossStateTimer survive level changes and respawns while BossAnimLatch is zeroed;
the first animated frame after a restart restarts the cursor at the stale BossAnimPtr (on a fresh
program BossAnimPtr = 0 = latch, so the image cursor A427h is used). Visible for at most the frames
until a state writes BossAnimPtr (state 0 far, state 1).

### 2.4 State machine

Timers count frames; BossStateTimer is incremented first in the states that use it. "Toward the
player" uses signed compares of PlayerX and BossX. All distance compares are unsigned.

| State | Meaning (from behaviour) | Each in-range frame |
|---|---|---|
| 0 | dormant | if BossDistX < FAh: timer = 0, state 1. Else BossCounter = 0, anim A427. |
| 1 | watch | if BossDistX >= FAh: state 0. Else timer++; if BossEnergy < 3Ch: state 2 (timer kept, see quirk). Else anim A434 and the first true of: timer >= 6Eh: state 2, BossCounter++, timer 0; AttackAnimLock != 0 and SpritePassCounter & 7 == 0: BossCounter++; BossCounter >= 0Ah: state 3, timer 0; BossCounter > 3: state 2, timer 0. |
| 2 | leap and aimed jump | timer++. timer < 2Ch: contact; if BossDistX < 4Bh: state 3, timer 0, else anim A43B. timer == 2Ch: contact; BossVelY = FF20h (straight leap); if BossEnergy < 28h and BossDistX < 50h: state 4, timer 0; anim A45E. timer > 2Ch: if BossVelY > 0: anim A460 (BossEnergy >= 64h signed) else A462; then if BossDistX <= 50h: timer 0, state 3, BossCounter = 0Bh; else if timer == 58h: aimed jump (below), anim A45E; else if timer > 58h and BossVelY == 0: BossCounter = 3, timer 0, state 1. |
| 3 | attack | contact; timer++; limit = 9Ah if abs(BossEnergy - 32h) <= 19h else 42h; if timer > limit: timer 0, state 2. Else if BossVelY < 0: anim A45E; > 0: anim A464; == 0 (grounded): BossDistX >= 64h: hop toward the player BossVelY = FFAFh, BossVelX = +50h if PlayerX > BossX else -50h; <= 19h: anim A470; <= 23h: state 4, timer 0; else (24h..63h): if BossCounter == 0: state 7, timer 0; anim A46B. |
| 4 | pound | contact; timer++; timer > 42h: state 3, timer 0. Else anim A475 and, while BossVelY == 0, ShakeMagnitude = 4 every frame. |
| 5 | hit stagger | timer++; timer > 13h: timer 0, state 1. Else anim A47E. |
| 6 | defeated | anim A480 while BossVelY < 0; first frame with BossVelY >= 0: defeat (2.9), return. |
| 7 | retreat | timer++; timer > 2Ch: state 1 (timer not reset). Else anim A45E; grounded: BossVelY = FF9Fh, BossVelX = -30h if PlayerX > BossX else +30h (away from the player); falling (BossVelY > 0): anim A460. |
| other | - | animation only |

Aimed jump (state 2, timer == 58h, loc_72FF): reach = BossLevelFactor * 50h (8-bit mul);
d = BossX - PlayerX; a = abs(d). If a > reach: BossVelY = FFA0h, speed = 30h. Else q = a / 0Eh
(8-bit `div`; a <= F0h so no divide fault), BossVelY = -(q shl 4), speed = (q shl 4) shr 1.
BossVelX = -speed if d >= 0 (signed) else +speed, i.e. always toward the player.

Quirks (all kept by the C):
- State 1 with BossEnergy < 3Ch goes to state 2 without resetting the timer; coming from state 7
  (which leaves the timer at 2Dh) the next state 2 starts past 2Ch and skips the pre-leap phase
  and the straight leap.
- The state-2 `cmp timer, 2Ch / je / ja` is unsigned; state 7 does not reset the timer.
- BossCounter's thresholds: state 1 escalates to 3 (>= 0Ah) or 2 (> 3); state 3 retreats (7) when
  it is 0. Writers: +1 per damaging hit, +1 on the state-1 timeout, +1 every 8th SpritePassCounter of
  state 1 while the player's attack animation lock is set; -(4 - BossLevelFactor) per player
  contact (2.8); 0 in state 0; 0Bh and 3 in state 2.

### 2.5 Animation op table (ds:A571, BossOpTable; 13h entries of 14h bytes)

Entry = five frame words F0..F4 then five pointers. F0 is P0's frame, F1 P1's, F2..F4 P2..P4's.
The pointers name the pose triples (A403 = P0, A409 = P1, A40F = P2, A415 = P3, A41B = P4) in
render-slot order 103..107. Ops 00h..11h use the order P4, P2, P1, P0, P3; op 12h uses
P4, P2, P1, P3, P0 (P0 and P3 swap slots 106/107).

| Op | F0 | F1 | F2 | F3 | F4 | | Op | F0 | F1 | F2 | F3 | F4 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 00 | 1A2 | 19A | 195 | 19F | 1A0 | | 0A | 1A2 | 199 | 195 | 19E | 1A0 |
| 01 | 1A2 | 19A | 196 | 19D | 1A0 | | 0B | 1A3 | 199 | 195 | 19D | 1A0 |
| 02 | 1A2 | 19A | 196 | 19C | 1A0 | | 0C | 1A3 | 19B | 195 | 19E | 819D |
| 03 | 1A1 | 199 | 196 | 19D | 819D | | 0D | 1A3 | 19B | 195 | 19D | 819D |
| 04 | 1A2 | 19B | 196 | 19D | 819D | | 0E | 1A3 | 19B | 195 | 19D | 1A0 |
| 05 | 1A2 | 199 | 8198 | 19E | 819E | | 0F | 1A2 | 19A | 198 | 19C | 819D |
| 06 | 1A2 | 19A | 198 | 19C | 819D | | 10 | 1A2 | 19A | 197 | 19E | 819D |
| 07 | 1A2 | 19A | 195 | 19E | 819E | | 11 | 1A2 | 19A | 197 | 19D | 819E |
| 08 | 1A2 | 199 | 195 | 19E | 819D | | 12 | 1A3 | 19A | 195 | 81A0 | 819D |
| 09 | 1A3 | 199 | 195 | 19E | 819D | | | | | | | |

(Values hex; 8000h = mirror bit already set in the table.)

### 2.6 Part placement (PlaceBossParts PlaceBossParts, ComputeBossPose ComputeBossPose, FindBossJointOffset FindBossJointOffset)

The boss is a skeleton of five parts: P0 at the anchor, P1 attached to P0, P2, P3, P4 attached to P1.
1. P0 = (BossX, BossY, F0) (UpdateBossFight copies BossX/BossY to BossPart0X/Y).
2. Joint lookup J(a, b): search BossJointTable (ds:A6ED, 46 entries of {u16 a, u16 b, s8 dx,
   s8 dy}) for the exact pair of table frame words (mirror bit included; not yet toggled). No bound:
   a missing pair would scan past the table; every pair the 19 ops use is present (checked).
3. P1 = P0 + J(F0, F1); Pk = P1 + J(F1, Fk) for k = 2, 3, 4, where the dx term is negated when
   BossMirrored. Computed in 16 bits.
4. If BossOpByte & 40h ('lowered'): P1.Y += 2, P2.Y += 1, P3.Y += 1, P4.Y += 1 (P2..P4 were placed
   from the unlowered P1, so they end 1 px lower, P1 2 px).
5. If BossMirrored: every frame word's bit 15 is toggled (xor, so pre-mirrored table frames such
   as 819Dh become unmirrored). The labels BossPart0FrameHi..BossPart4FrameHi (A408, A40E, A414,
   A41A, A420; old BossPart0FrameHi...) are the high bytes of the five frame words, not separate words.
6. Copy (X, Y, frame) of the triples to render slots 103..107 in the op's pointer order (other slot
   fields untouched), and remember the slots holding P4, P3, P2 in BossStrikePartSlot,
   BossGuardPartSlot, BossWeakPartSlot.

Joint table (dx, dy signed px; X sign before mirroring):

| a | b | dx | dy | | a | b | dx | dy | | a | b | dx | dy |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1A2 | 199 | -8 | -23 | | 19A | 197 | -5 | -22 | | 19A | 19F | -22 | 15 |
| 1A2 | 19A | -5 | -21 | | 19B | 197 | -8 | -9 | | 19B | 19C | -34 | -8 |
| 1A2 | 19B | -10 | -24 | | 199 | 198 | -1 | -24 | | 19B | 19D | -36 | 2 |
| 1A1 | 199 | -10 | -37 | | 19A | 198 | -5 | -22 | | 19B | 19E | -50 | -5 |
| 1A1 | 19A | 1 | -35 | | 19B | 198 | -8 | -9 | | 19B | 19F | -26 | 29 |
| 1A1 | 19B | -13 | -38 | | 199 | 8198 | -1 | -24 | | 199 | 819D | 33 | -21 |
| 1A3 | 199 | -19 | -16 | | 19A | 8198 | -5 | -22 | | 199 | 819E | 44 | -28 |
| 1A3 | 19A | -16 | -14 | | 19B | 8198 | -8 | -9 | | 199 | 1A0 | 18 | 16 |
| 1A3 | 19B | -21 | -16 | | 199 | 19C | -30 | -20 | | 19A | 819D | 24 | -18 |
| 199 | 195 | -1 | -24 | | 199 | 19D | -35 | -15 | | 19A | 819E | 41 | -22 |
| 19A | 195 | -5 | -22 | | 199 | 19E | -42 | -23 | | 19A | 1A0 | 9 | 19 |
| 19B | 195 | -8 | -9 | | 199 | 19F | -24 | 12 | | 19B | 819D | 26 | -7 |
| 199 | 196 | -1 | -24 | | 19A | 19C | -30 | -20 | | 19B | 819E | 41 | -13 |
| 19A | 196 | -5 | -22 | | 19A | 19D | -32 | -15 | | 19B | 1A0 | 12 | 30 |
| 19B | 196 | -8 | -9 | | 19A | 19E | -44 | -22 | | 19A | 81A0 | -20 | 22 |
| 199 | 197 | -1 | -24 | | | | | | | | | | |

Hit boxes are the sprite frames' own boxes (TestHitboxOverlap: FrameWidths/FrameHeights/FrameHotX
of frame & 1FFFh; the mirror bit does not change the box). The frame metrics of 195h..1A3h are
therefore game data a reimplementation needs.

### 2.7 Damage to the boss (CheckBossHits, loc_80F7)

Attackers are the player's weapon records: render slot 0 (4F0Ah: the attack sprite written by
UpdatePlayerStateAttack; in alt mode UpdatePlayerRenderSlot's pose sprite) then slots 2..5
(4F2Eh.., thrown weapons). For each live (+4 != FFFFh)
record in that order (CheckHazardHitsBoss):
- if P3's frame & 1FFFh is 19Ch or 19Dh (guard pose: ops 01-04, 06, 0B, 0D, 0E, 0F, 11) and the
  record overlaps P3: the record is freed (+4 = FFFFh), no damage, test the next record;
- else if it overlaps P2 (BossWeakPartSlot): hit, stop scanning.
At most one hit per frame. Hit handling:
- Invulnerability: ignored when abs16(SpritePassCounter - BossHitTick) <= 16h (22 frames); the
  attacking record is then NOT freed (it can hit again later).
- BossHitTick = SpritePassCounter; SFX 8; flash bit 4000h on the five boss slots (visual only, lasts
  one drawn frame: the next op rewrites the frames); PlayerAltModeFlag = 0; BossCounter++.
- BossEnergy -= PlayerAttackPower (16-bit). PlayerAttackPower is the value latched by the player's
  latest attack (weapon table byte +3 at ds:7B07 + 5*weapon: 19h, 1Eh, 14h, 1Eh for weapons 0..3;
  x4 in 8 bits while ChargeLevel != 0; 14h at program start). A thrown weapon uses the value current
  at the moment it hits.
- Result negative (sign bit): BossState = 6, BossVelY = FF80h, return (record not freed, timer not
  reset). Result exactly 0 is not a defeat (quirk; the gauge already shows 0 below 8).
- Else, damage > 14h: BossVelX = +30h if BossX >= PlayerX else -30h (away), BossVelY = FFC0h, or
  FF80h when BossVelY > 0; BossState = 5. Then (any damage) BossStateTimer = 0 and the record is
  freed.

Hits to defeat: level 2 (100): power 14h: 6, 19h: 5, 1Eh: 4, 50h/64h: 2, 78h: 1. Level 8 (50):
14h: 3, 19h: 3, 1Eh: 2, charged: 1.

### 2.8 Contact with the player (CheckPlayerBossContact, ApplyBossPartContact)

Skipped while RespawnState != 0. Uses the slots of the previous placement (the current frame's op
has not run yet) and the drawn bit from the last draw.
- P4 then P3 (BossStrikePartSlot, BossGuardPartSlot), each when live, drawn (bit 13) and
  overlapping: BossCounter -= 4 - BossLevelFactor (8-bit, result with the sign bit set becomes 0:
  so a counter >= 80h behaves oddly; not reachable in normal play), DrainPlayerEnergy (one drain
  step), SFX 1, PlayerHurtTimer = 2Ch, AttackAnimLock = 0, PlayerVelY = FF80h, MotionShift = 3,
  PlayerVelX = +80h if PlayerX >= BossX else -80h, PlayerAirFlags = 0. No PlayerHurtTimer test:
  each overlapping part drains every frame it overlaps.
- P2 (BossWeakPartSlot): when overlapping and TestHitboxOverlap reported a landing (LandingFlag):
  PlayerVelY = FFC0h, or FF80h with SFX 3 when InputUp (blues: up key) is set. A bounce, no damage.

### 2.9 Defeat (state 6 exit, loc_7491) and what it unlocks

On the first in-range frame of state 6 with BossVelY >= 0 (8 frames after the killing hit, at the
top of a 36 px rise; the rise itself only advances while the activity gate holds):
1. BossState = FFh (UpdateBossFight is no longer called; the gauge stays as last written: empty,
   since state 6 forces 0); frames of slots 103..107 = FFFFh.
2. Origin O = (BossSlot103X, BossSlot103Y) = P4's last placed position (slot 103 always holds P4).
3. SpawnFourDebrisParticles at O, O+(20h,20h), O+(-20h,20h), O+(-40h,-20h): 16 pool particles,
   each with a random frame 2080h + r (RandomDebrisFrame) and velocities (20h,FF60h),
   (-20h,FF60h), (10h,FF50h), (-10h,FF50h) per group. These are pickups (frame - 35h = types
   4Bh..A9h; see the contacts specification), not decoration.
4. One pool particle, frame 0063h, velocity 0, at O + (-40h, -20h) (EffectOrigin after step 3),
   lifetime C6h: the key (type 2Eh). The pool (render slots 23..54, ds:50A8h) is filled lowest
   free record first, debris first: with 16 or more live records before the defeat the key never
   spawns (quirk; observable: the exit stays dormant).
5. Picking the key up (ProcessPlayerContacts loc_854F: SFX 8, SpecialItemMask |= 2) turns every exit
   record with frame 116h into 117h (dormant exit -> active). Level 2's active exit sends the player
   to level 0Dh (remap 2 -> 0Ch, then +1); level 8's exit is a normal level exit.

Respawn: the template restore brings the boss back at full energy; exit records are kept, so an
opened exit stays open (docs/completeness.md, build/audit/review_boss.md).

## 3. Level 5 sequence (UpdateLevel5Sequence, cs:6D34)

### 3.1 Trigger and lifetime

Level 5 loads LevelFlags = 06h, which keeps the sequence off. TryCaveTrigger (level 5's one cave
record: source tile row 7Eh col 0Fh, destination tile col 25h row 79h) on a hit does, after its
camera scroll: LevelFlags &= 1 (sequence on), Level5HitRecoil = 0, Level5HitsLeft = 5,
Level5Phase low byte = 0 (byte write to the word), Level5PartCFrame = 0, Level5PartAPose = 1,
Level5PartBPose = 0, Level5StepTimer = 6Eh, Level5StepsLeft = 8, and fills ds:5570h..55D8h
(render slots 91..95 and bytes 0..0Eh of slot 96) with FFh. It runs every frame until
Level5Phase == 3. Level5Phase and the A324..A32C bytes are outside the respawn template; LevelFlags
is inside, so a respawn turns the sequence off again and re-entering through the cave trigger
restarts it from phase 0. Level 5's two SpawnChildOnPlayerBox entities (tile boxes cols 27h-39h and 2Dh-35h, rows 7Ah-7Fh,
next to the trigger destination) spawn only while ShakeMagnitude == 0 and Level5Phase != 3.

### 3.2 State

| Name (old) | ds | Meaning |
|---|---|---|
| Level5Phase | A326 (word) | 0, 1, 2 = fight phase; 3 = defeated |
| Level5HitsLeft (Level5HitsLeft) | A325 | hits left in the phase: 5 in phase 0, 7 after each phase change (5 + 7 + 7 = 19 hits) |
| Level5HitRecoil (Level5HitRecoil) | A324 | frames of hit recoil left (6 on a hit); pose stepping pauses while nonzero |
| Level5PartAPose (Level5PartAPose) | A32A | pose of part A (slots 106/107): 0..2 cycle, 3 = hit pose |
| Level5PartBPose (Level5PartBPose) | A329 | pose of part B (slots 104/105): 0..2 cycle, 3 = hit pose |
| Level5PartCFrame (Level5PartCFrame) | A328 | frame of part C (slot 103): 0..2, +1 every frame with SpritePassCounter & 3 == 0 |
| Level5StepTimer (Level5StepTimer) | A32B | frames until the next pose step; saturating -1 every frame |
| Level5StepsLeft (Level5StepsLeft) | A32C | steps until the next rest |
| L5Projectile | 7DAF | 5 leaf records (RECORDS.INC L5P_*), frame FFFFh = free; ResetLevelState fills FFh |

Pose tables (X, Y, frame per slot; hex):

| Table | Row | first slot | second slot |
|---|---|---|---|
| Level5PartAPoses (A485): slots 107, 106 | 0 | 3A9,7D4,1A4 | 3D1,7B9,1A5 |
| | 1 | 3A2,7A6,1A6 | 3B4,79F,1A7 |
| | 2 | 396,78A,1A8 | 3B6,79C,1A9 |
| | 3 (hit) | 3E0,795,1B6 | 0,0,FFFF |
| Level5PartBPoses (A4B5): slots 105, 104 | 0 | 3D5,7C1,1AA | 3FA,7B6,1AB |
| | 1 | 3E8,7A8,1AC | 3FF,788,1AD |
| | 2 | 3D9,79B,1AE | 3FF,7A8,1AF |
| | 3 (hit) | 405,7A9,1B7 | 0,0,FFFF |
| Level5PartCFrames (A4E5): slot 103 | 0..2 | 3E3,773,1B0 / 3E4,771,1B1 / 3E4,773,1B2 | - |

### 3.3 Per-frame algorithm

1. SetGaugeSprites((2 - Level5Phase) shl 1): 4, 2, 0 sprites in phases 0, 1, 2.
2. Leaves, records 0..4 with mirror render slots 98..102 (55EEh..): skip a free record. If
   RespawnState == 0 and the player overlaps the mirror slot (its position and frame from the
   previous frame): PlayerHurtTimer = 2Ch, AttackAnimLock = 0, PlayerVelY = FF80h, MotionShift = 3,
   PlayerVelX = FF80h (always to the left), DrainPlayerEnergy; the leaf is freed. Otherwise:
   Y += YVel sar 4; drift += (s8)step; if drift >= 20h or drift < -20h: step = -step;
   dx = drift sar 4; displayed frame = frame + (dx > 0 ? 1 : dx < 0 ? 2 : 0); X += dx; mirror X, Y
   = record X, Y; if Y > 7D8h (signed) the leaf is freed. Mirror frame = displayed frame or FFFFh.
   Quirk: a new leaf's first test uses the mirror slot's stale position and frame (FFFFh when the
   previous leaf was freed; TestHitboxOverlap then indexes the frame tables with 1FFFh, reading
   past them), so a leaf re-using the slot of a leaf that just hit the player can hit at once.
3. Parts: slots 104/105 frames = FFFFh; if Level5Phase < 2: slots 105, 104 = PartBPoses[PartBPose].
   Slots 107, 106 = PartAPoses[PartAPose]. Slot 103 X, Y = PartCFrames[PartCFrame], frame =
   that frame in phase 0, else FFFFh. Index products are 8-bit `mul` (row * 0Ch, row * 6).
4. If SpritePassCounter & 3 == 0: PartCFrame = (PartCFrame + 1), 3 -> 0.
5. Recoil/step (exactly one branch):
   - HitRecoil != 0: if it is 1: PartBPose = 2, PartAPose -= 1, StepTimer += 5. HitRecoil -= 1.
     Go to 6b.
   - else StepTimer != 0: go to 6b.
   - else a step: PartBPose = (PartBPose + 1) mod 3, PartAPose = (PartAPose + 1) mod 3 (values
     above 2 wrap to 0). If the new PartAPose == 1: StepTimer = 1. Else StepTimer = 3,
     ShakeMagnitude = 4, PlayerX += 2, and the first free leaf (if any) is spawned: frame 1B3h,
     Y = PlayerY - 96h, r = NextWindRandom, o = r & 7Ch, X = PlayerX + (r & 4 ? -o : o),
     YVel = ((r & 3) + 1) shl 4, drift 0, step 4. Then StepsLeft -= 1; at 0 a rest:
     StepsLeft = (NextWindRandom & 0Fh) shl 3, StepTimer = ((NextWindRandom & 0Fh) shl 3) + 40h
     (64..184 frames), PartBPose = 0. Quirk: a StepsLeft draw of 0 wraps to 255 steps before the
     next rest. Go to 6a.
6. Player contact (skipped, with 7 and 8, while RespawnState != 0):
   - 6a (step frames): if the player overlaps slot 107 or slot 106: PlayerVelY = FF60h, and when
     PlayerY > 7BBh (signed) also PlayerHurtTimer = 2Ch, AttackAnimLock = 0, MotionShift = 3,
     PlayerVelX = FF80h and three DrainPlayerEnergy steps.
   - 6b (other frames): if the player overlaps slot 107 and LandingFlag: PlayerVelY = FFC0h, or
     FF80h when InputUp is set (a bounce).
7. Weapon hits: target = slot 103 + 2*Level5Phase (phase 0: 103 = part C, 1: 105 = part B, 2:
   107 = part A). Attackers slot 0 then slots 2..5, live ones only, with FollowerOverlapMode = 1
   (full-width boxes, no landing). First overlap: target flags ^= 40h (flash) and, in phases 1-2,
   the slot before it too; the attacking record is freed; HitRecoil = 6; in phases 0-1
   PartBPose = PartAPose = 3 (hit pose); HitsLeft -= 1. At 0: HitsLeft = 7, Level5Phase += 1;
   on reaching 3: the defeat (3.4). No invulnerability window and no damage amount: every weapon
   overlap is one hit.
8. Right wall: if PlayerX > 3D8h (signed): PlayerHurtTimer = 2Ch, AttackAnimLock = 0,
   PlayerVelY = FF70h, MotionShift = 3, PlayerVelX = FF60h, DrainPlayerEnergy.
9. StepTimer = saturating StepTimer - 1 (always, also while respawning).

Quirk (phase 2, observable): the hit sets HitRecoil but not the hit pose, and 6 frames later
PartAPose -= 1 runs anyway: from pose 0 it becomes FFh, and step 3 then reads PartAPoses row FFh
(8-bit mul: offset 0BF4h, ds:B079h, inside the scan-code text) = X 452Dh/2D2Dh, frame 2D2Dh: slots
106/107 move far off the map (not drawn, no contact, and the phase-2 target cannot be hit) until
the next step wraps the pose to 0, i.e. StepTimer + 5 frames later (up to about 190 frames when the
hit fell in a rest).

### 3.4 End condition

Level5Phase 3 (19th hit): debris origin O = (BossSlot103X - C8h, BossSlot103Y) (part C's position
written this frame), the same four SpawnFourDebrisParticles groups and the key particle (frame 63h at
O + (-40h, -20h)) as the sprite boss (2.9, same pool rule), then frames of slots 98..102 and
103..107 = FFFFh. The L5Projectile records keep their frames (never updated again). The routine is
no longer called. The key opens level 5's exit as in 2.9.

## 4. Level 9 script and finale

### 4.1 State

| Name (old) | ds | Meaning |
|---|---|---|
| Level9ScriptPtr | A517 | script cursor; FFFFh = not started (ResetLevelState writes FFFFh on every level setup) |
| Level9ScheduleCursor (Level9ScheduleCursor) | A4F7 | next entry of Level9Schedule |
| Level9RepeatsLeft (Level9RepeatsLeft) | A515 | loop jumps left before the next schedule entry |
| Level9HitCycle (Level9HitCycle) | A516 | hit counter mod 4 (start 3) |
| Level9BossEnergy (Level9BossEnergy) | A519 | hits left, start 18h (24); decremented as a byte, saturating at 0 |

Schedule (Level9Schedule, ds:A4F9): entries {u16 script, u16 count}: (A51B, 5), (A55A, 1),
(A51B, 3), (A55A, 2), (A51B, 2), (A540, 1), then {FFFFh, FFE8h} = relative wrap to the first entry.

### 4.2 Script format (Level9Scripts, ds:A51B..A570)

Bytes executed from Level9ScriptPtr each frame until a glyph:
- FFh: SpawnDriftParticle; FEh: SpawnFallingParticle; FDh: StartSoundEffect 2. Continue.
- 00h..7Fh: glyph: Level9ScriptPtr += 1, DrawLevel9Panel(glyph), end of frame.
- 80h..FCh: Level9RepeatsLeft = saturating -1, cursor += (s8)byte, Level9ScriptPtr = cursor,
  continue. Quirk: the code tests `cmp al, 3` to skip the decrement, which a byte >= 80h never
  equals: every jump decrements (the old comment's "unless 83h" is wrong).
- Quirk: the FFh/FEh/FDh bytes move only a local cursor; Level9ScriptPtr is still at the opcode,
  so `+1` leaves it on the glyph after the opcode, which is shown again next frame (each opcode
  costs one extra frame of the following glyph). Jumps write the cursor, so this does not apply
  after a jump.

Scripts (frames per pass with the quirk applied; D drift, F falling, S sound):

| Script | Bytes | Pass |
|---|---|---|
| S1 A51B | 01 x12, 04 x12, jump -24 | 12 frames glyph 1, 12 frames glyph 4 |
| H1 A534 (hit) | 03 03 03 FD 03 x7, jump -15 (into S1's last three 04 and its jump) | 11 frames glyph 3 (S on the 4th), 3 frames glyph 4, then S1; two jumps |
| S3 A540 (every 4th hit; schedule) | 00 00 FF 03 03 FE 03 00 00 00 03 03 03 03 00 FE 00 03 03 03 00 00 03 03 03, jump -25 | 25 frames; D on frame 3, F on frames 6 and 16 |
| S2 A55A | 04 x7, 01 x7, 00 x3, FF, 00 x4, jump -22 | 22 frames: 7 x glyph 4, 7 x glyph 1, 8 x glyph 0; D on frame 18 |

Glyph 2 appears in no script: it is the defeated picture (4.4).

### 4.3 Per-frame algorithm (RunLevel9Script, cs:6ADD)

1. ES = A000h (left set; ES model only). If Level9ScriptPtr == FFFFh: ScheduleCursor = A4F9h,
   BossEnergy = 18h, RepeatsLeft = 0, HitCycle = 3.
2. SetGaugeSprites(BossEnergy sar 2): 6 sprites at 24 hits, 0 below 4.
3. If BossEnergy == 0: DrawLevel9Panel(2), return (nothing else runs: no script, no hits).
4. If RepeatsLeft == 0: load the next schedule entry (an FFFFh entry first applies its relative
   wrap): Level9ScriptPtr = script, RepeatsLeft = count.
5. Hit scan, thrown-weapon slots 2..5 only (the melee slot 0 is not tested): the first live record
   with (X - B9h) < 32h and (Y - 1Eh) < 32h (unsigned: X in B9h..EAh, Y in 1Eh..4Fh; record point,
   not a box): Level9ScriptPtr = A534h; BossEnergy = saturating -1, and at 0 EmitLevel9Sparkles;
   HitCycle = (HitCycle + 1) & 3, 0 -> Level9ScriptPtr = A540h. The record is NOT freed and there is
   no invulnerability: a weapon inside the window counts once per frame (whether something else
   removes it there depends on the player weapon and tile code; see the ledger).
6. Run the script (4.2).

Hazards: the drift particle (frame 1CAh at (C8h, 58h), X velocity -8*(NextWindRandom & 0Fh),
lifetime 84h) and the falling particle (frame 1CBh at X = (NextWindRandom & 7Fh) - 10h, Y 0,
lifetime 42h) go into the effect pool (first free record; nothing and no random draw when full).
ProcessPlayerContacts treats frames 1CAh/1CBh as fatal contacts (one Energy point, death at 0;
loc_8618), so the player can die on level 9 and the respawn restarts the fight (ResetLevelState ->
Level9ScriptPtr = FFFFh).

### 4.4 Finale chain

The 24th hit calls EmitLevel9Sparkles: four pool particles, frame 2137h (drawn bit already set),
at (B9h, 1Eh), velocities (20h,FF60h), (-20h,FF60h), (10h,FF50h), (-10h,FF50h), lifetime C6h.
From the next frame on the routine only draws glyph 2. A sparkle touched by the player once its
lifetime is <= BCh (10 frames after spawn) is consumed by ProcessPlayerContacts as type 102h
(2137h & 1FFFh - 35h): LevelEndMode = FFh (loc_8859); UpdateLevelState (mode >= 2, level < 0Ah)
sets CurrentLevel = WarpLevelTable[9] = 0Eh (the final run). Quirks: sparkles are lost when the
pool is full at emission; they expire after their lifetime and are never re-emitted, so the
finale then needs a respawn (the script's hazards stop once the energy is 0; F2 gives up).

### 4.5 DrawLevel9Panel (presentation only)

Copies a 6 x 7 block of tiles: tile index = level map byte at row r, column 14h + 6*glyph + c
(r 0..6, c 0..5; 8-bit `mul`), each tile = the 32-byte tile-cache entry at A000:5E80h + 32*index,
copied with the latch copy mode into the tile ring at 3F58h (ring column 12, ring row 0) onward
(2 bytes per tile row, 28h bytes per ring row). It writes VRAM only: the level map, collisions and
game state are unchanged. Level 9's view is fixed (LevelFlags 06h), so nothing else redraws that
part of the ring. A reimplementation draws map block (14h + 6g .. 19h + 6g, rows 0..6) at tile
columns 12..17, rows 0..6 of the fixed view.

## 5. Shared: SetGaugeSprites (cs:7585)

n = min(CX, 8) (unsigned). If n != 0: ActivateResourceSlot(0Dh) (MONSTER.TRK; this is how levels 2
and 8 switch to the boss music, the first frame the gauge shows), then slots 108..108+n-1 get frame
135h at screen position (0Dh + 5*i, 0AAh) (frame 135h is drawn without the camera). The other
slots of 108..115 get FFFFh. Quirk: `mov ax, 8` at the top is dead (AX = 0Dh is loaded before the
loop; when n = 0 AX is not used); cyxx/blues draws from X = 8.

## 6. Random numbers

All random draws in this subsystem use NextWindRandom (MODULE2, the WindRandA/B/C/WindRandWord
mixer; owner PRES, random.md).

| Where | When | Draws |
|---|---|---|
| sprite boss | the defeat frame only | 16 RandomDebrisFrame calls, each 1 + rejections (reject when (r & 7Fh) >= 5Fh); drawn even when the pool is full |
| level 5 | a step with PartAPose != 1 and a free leaf record | 1 (leaf X offset and speed share it) |
| level 5 | StepsLeft reaching 0 | 2, after the leaf draw: first StepsLeft, then StepTimer |
| level 5 | defeat frame | 16 RandomDebrisFrame calls as above |
| level 9 | each FFh / FEh opcode that finds a free pool record | 1 |
| level 9 | sparkles | none |

No draw in the fight logic itself (states, hits, contacts, gauge).

## 7. Presentation vs simulation

| Item | Class | Why |
|---|---|---|
| Boss slots 103..107 (X, Y, frame) | simulation | hit boxes come from the frame metrics; contact needs the drawn bit |
| Drawn bit (frame bit 13) of slots 103..107 | simulation input | gauge and part contact require that the sprite was drawn last frame (on-screen test of DrawSpriteObjects) |
| Flash bit 4000h on hits | visual | nothing reads it (overlap tests mask 1FFFh) |
| Mirror bit (BossMirrored) | visual for boxes, simulation for poses | the joint dx sign changes positions; boxes ignore the bit |
| Gauge slots 108..115 | visual (+ music switch) | not read by any contact code |
| Level 5 mirror slots 98..102 | simulation | the player-leaf tests use them |
| DrawLevel9Panel | visual | VRAM only |
| Level 9 sparkles, drift/falling particles, debris, keys | simulation | pool pickups / hazards |
| ShakeMagnitude writes (7, 4) | simulation | the shake moves PlayerY (UpdateCameraShake) and blocks level 5 spawners |
| Slot order 103..107 | visual layering | DrawSpriteObjects walks slots 115 down to 0, so slot 103 (P4) is drawn last (front) |

## 8. Evidence index

UpdateObjects cs:6822; UpdateBossFight cs:70D7 (loc_71AB state 0 .. loc_74EA state 7, loc_7534
animation, loc_7579 exit); CheckBossHits cs:80DE (loc_80F7 hit); CheckHazardHitsBoss cs:8182;
CheckPlayerBossContact cs:81B4; ApplyBossPartContact cs:81F3; SetGaugeSprites cs:7585;
IncrementBossCounter cs:757A; PlaceBossParts cs:93B2; ComputeBossPose cs:93F6;
FindBossJointOffset cs:94DC; SpawnFourDebrisParticles cs:94F3; RandomDebrisFrame;
UpdateLevel5Sequence cs:6D34 (loc_6E8B step, loc_6F3C/loc_6F8F contacts, loc_6FBB hits,
loc_70A5 wall, loc_70CB tail); TryCaveTrigger loc_5389; RunLevel9Script cs:6ADD;
EmitLevel9Sparkles cs:6BDB; DrawLevel9Panel cs:6C0D; SpawnDriftParticle cs:6CA7;
SpawnFallingParticle cs:6CF1; ResetLevelState (template copy, Level9ScriptPtr, 7DAFh fill);
ProcessPlayerContacts loc_854F, loc_8618, loc_8859. Level values: tests/game.py `started(n)`
state (dumped by a scratch script, not kept). Composed defeat runs: build/audit/review_boss.md.
