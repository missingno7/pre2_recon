# Player physics and tile collision

Scope: how the player moves and touches the level map. Player state, the state machine,
weapons, energy and alt mode are in player.md. Names are the reconstruction's labels
(src/MODULE3.ASM, C translation c/player.c, same function names); placeholders renamed by
build/proposals/SC-PLAYER.txt are given with their new name.

Time unit: one gameplay frame (MainFrameLoop iteration; 24.28 frames/s nominal, docs/timing.md).
Distance unit: pixel. Map cell: 16 x 16 px; a map is 256 columns wide, MapRows rows; cell index
= row * 256 + column (row in the high byte).

## 1. Units and integration (settles the 12.4 question)

| Quantity | Type | Unit |
|---|---|---|
| PlayerX, PlayerY | signed 16-bit | whole pixels. Y is the bottom (feet) of the body |
| PlayerVelX, PlayerVelY | signed 16-bit | 1/16 px per frame (12.4 fixed point) |
| integrate step | `pos += vel sar 4` | arithmetic shift: floor(vel / 16) |

Evidence: UpdatePlayer `mov ax, PlayerVelX / sar ax, 4 / add ax, PlayerX` and
`sar PlayerVelY, 4 / add PlayerY`; UpdatePlayerCollision takes the cell column as `PlayerX sar 4`
(16-px cells), not `PlayerX sar 8`; the X bound 0FF8h = 256 * 16 - 8 is in pixels;
TestHitboxOverlap compares X/Y directly with pixel frame widths and heights. RECORDS.INC is right;
pre2_port model.py ("x/y 12.4 fixed") is wrong.

Consequences a reimplementation must keep:
- There is no sub-pixel position. The fraction of the velocity is discarded every frame.
- Floor rounding is asymmetric: VelX = +1..+15 moves 0 px/frame, VelX = -1..-15 moves -1 px/frame.
  Every other `sar 4` in the player code (attack overlay prediction, BlockPlayerHorizontal,
  projectile motion, landing cap) uses the same floor.

## 2. Per-frame order (UpdatePlayer, MODULE3 `UpdatePlayer`)

1. PlayerSprite (overlay slot 0 frame) = FFFFh (hidden).
2. Respawn request (F1, KeyDownF1) with RespawnState = 0: TriggerPlayerRespawn,
   RespawnState-- (2 -> 1), return (nothing below runs; UpdateLevelState then restarts this frame).
3. F2 held (KeyDownF2): EndSignal = 1, return (game abandoned: LifeLostPath). The wait loop after
   it is dead (it spins only while the key is up, and it was just seen down).
4. TryShowCredits gate / DrawStatusBarBackground (not player semantics).
5. Pause wait (WaitWhilePaused), PollInputState.
6. Input decode, facing, state selection, handler (player.md section 2) - or, in alt-mode flight,
   the flight block instead of the handler (player.md section 6).
7. X integrate with commit test (section 3), Y integrate (unconditional).
8. UpdatePlayerCollision (sections 5-9).
9. UpdatePlayerRenderSlot (alt-mode overlay; player.md section 6).
10. Saturating decrements (sub 1 / adc 0, never below 0), in this order: ChargeLevel,
    AttackRecoveryTimer, ShakeMagnitude, UnusedCountdown (UnusedCountdown), RespawnState,
    LandingBlockTimer, BonusFlashTimer, EnemyTransformTimer (EnemyTransformTimer, 16-bit).

Frame-level order around it (MainFrameLoop): UpdateFollowerSlots (weapon hits from the previous
frame's overlay and projectiles) -> UpdateObjects -> UpdatePlayerProjectiles -> ... ->
UpdateTerrainEntities (platform riding, PlayerOnPlatform) -> **UpdatePlayer** ->
ProcessPlayerContacts -> ... -> DrawSpriteObjects (decrements the blink bytes) -> ... ->
UpdateLevelState (respawn/game over) -> UpdateHud -> PresentFrame -> StepPaletteFade ->
ApplyCollectionRewards (ApplyCollectionRewards) -> UpdateCameraShake (can lift PlayerY by 3, section 12).

## 3. Horizontal motion

ApplyPlayerAcceleration(limit L):
```
step = HorizontalInputHeld ? (PlayerFacing * 16) sar MotionShift : 0   ; facing = +1 / -1 / 0
v = PlayerVelX + step
PlayerVelX = (v >= L) ? L : (v <= -L) ? -L : v                          ; signed compares
```
The clamp runs even without input: a speed above the limit is cut to the limit at once.
PlayerFacing is 0 after ResetRenderSlots until a direction key is pressed (no acceleration).

ApplyPlayerFriction: `|v| = max(|v| - (0Ch shr MotionShift), 0)`, sign kept.

ApplyWindDrift: `PlayerVelX -= SnowWind shr 3` (logical shift; SnowWind is kept >= 0 by
UpdateWindAndFlakes), then `PlayerVelX = max(PlayerVelX, -60h)`. Wind only pushes left; there
is no upper clamp.

MotionShift (traction, player record +8) by surface:

| MotionShift | set by | accel step | friction step |
|---|---|---|---|
| 0 | LandPlayerOnGround (every landing), ground type 1/5, platform landing | 16 | 12 |
| 1 | ground type 2 (GroundTileLandTraction1) | 8 | 6 |
| 2 | ground type 3 (GroundTileLandTraction2); the level-exit walk (ItemTallyPath) | 4 | 3 |
| 3 | ground type 4 (GroundTileLandTraction3); every hurt knockback | 2 | 1 |

MotionShift keeps its value in the air. The labels "Slope1..3" are misleading: these ground types
lower traction (slippery ground); slope geometry comes from TileSolidProps (section 7).

X commit (after the handler): `X' = PlayerX + (PlayerVelX sar 4)`; PlayerX = X' only if
`8 <= X' < 0FF8h` and `X' < (CameraRightLimitCol + 20) * 16` (all signed). Otherwise PlayerX is kept
and PlayerVelX is NOT cleared. CameraRightLimitCol is the largest camera column, so the last bound is
the right edge of the furthest view.

Speeds (from the handlers, player.md): run +-50h (5 px/frame), crawl +-20h, air +-50h, jump body
+-30h, wind floor -60h, hurt knockback +-80h or -4 * VelX (unclamped until the next accelerating
handler).

## 4. Vertical motion

ApplyPlayerGravity(cap C): `g = 10h; if PlayerAirFlags == 1 { g = 4; C = C sar 3 }`;
`PlayerVelY = min(PlayerVelY + g, C)` (signed). A larger VelY is cut to the cap. Every caller
passes C = 0C0h (12 px/frame terminal speed; alt-mode glide: 18h).

Who applies gravity:
- ApplyAirMotionAnim, from UpdatePlayerCollision's airborne tail (every airborne frame) and from
  UpdatePlayerTileContact when PlayerY <= -1. It first runs ApplyPlayerAcceleration(50h) (air
  control), then gravity.
- The jump body from JumpFrame 9 on (a second gravity in the same frame while Up is held).

Jump (UpdatePlayerStateJump, state 2 = Up held; refused while JumpCooldown != 0):
JumpFrame (byte, +1 per jump-body frame, reset by FinishPlayerLanding) indexes JumpArcVelTable
`-65, -51, -35, -20, -10, -5, -2, -1, 0` (decimal), added to PlayerVelY for JumpFrame 0..8
(halved with `sar 1` in alt mode: -33, -26, -18, -10, -5, -3, -1, -1, 0). From JumpFrame 9:
gravity. Horizontal in the jump body: `if (unsigned)PlayerVelX >= 30h friction else
accelerate(30h)` - an UNSIGNED compare, so every leftward velocity takes the friction branch
(quirk: from standstill a leftward jump gains speed slower than a rightward one; at +-50h both
are symmetric because the air acceleration of the collision tail re-adds 16). Then two
ApplyWindDrift calls.

JumpCooldown: set to 6 by ApplyAirMotionAnim on every falling frame (VelY > 0, normal mode only),
decremented (saturating) by FinishPlayerLanding (each soft-landing frame). Effect: Up held past
the apex switches to the idle handler, and after landing a new jump starts only after 6 frames on
the ground (auto-repeat while Up stays held).

Jump heights (oracle runs of UpdatePlayer on a flat floor of level 0, no wind; Up held for the
first N frames; px above the floor at the end of each frame):

| Up frames | peak px | airborne frames |
|---|---|---|
| 1 | 15 | 11 |
| 2 | 33 | 17 |
| 4 | 56 | 23 |
| 9 | 64 (maximum) | 24 |
| 10 | 61 | 22 |
| held | 60 | 21, then 6 frames on the ground, then the next jump |

Holding Up beyond the 9th frame lowers the jump (double gravity until the apex): original quirk.

Attack hop: the release frame of an attack adds 0 (jump attack), -20h (standing attack) or -30h
(crouch attack) to PlayerVelY unless PlayerOnPlatform (player.md section 4).

## 5. Collision pass (UpdatePlayerCollision)

Cells: `foot = ((PlayerY sar 4) - 1) * 256 + (PlayerX sar 4)` (the cell that holds the feet),
`ground = foot + 100h` (the cell below the feet), `head = foot - 100h`.

1. Out-of-range test (death trigger). Any of:
   `|(PlayerY sar 4) - CameraRow| > 11`, `|(PlayerX sar 4) - CameraCol| > 20` (absolute values,
   unsigned compares), LevelFlags bit 2 and `PlayerY < CameraRow * 16`, or
   `PlayerY >= 0 and PlayerY > (MapRows + 1) * 16`. Result: CurrentLevel 0Eh -> EndSignal = FFh
   (the ending); otherwise TriggerPlayerRespawn (a life is lost). The pass continues either way.
2. AirborneFlag = 0; UpdatePlayerTileContact(foot) (section 6).
3. Airborne tail: if AirborneFlag == 1 (exactly): on a platform -> FinishPlayerLanding and
   FallCounter = 0; else ApplyAirMotionAnim and FallCounter++ while PlayerVelY > 0. Any other
   AirborneFlag (0, 2, 3, FFh) -> FallCounter = 0.
4. If PlayerY > 0: side scan (section 8).

AirborneFlag values: 0 none, bit 0 set by SetPlayerAirborne (|= 1), 2 = landed
(FinishPlayerLanding), FFh = above the map (PlayerY <= -1).

## 6. Tile contact (UpdatePlayerTileContact)

- PlayerY <= -1: ApplyAirMotionAnim, AirborneFlag = FFh, return (no tile is read above the map;
  FallCounter stays 0 there).
- Ground tile = map[ground], or tile 0 when `ground row >= MapRows` (unsigned byte compare).
- Bridge dip (before the ground handler, only when `ground != BridgeDipTile`): the previously
  dipped cell (BridgeDipTile, 55AAh = none) is walked back one tile id at a time while the next
  lower id has TileFlagsTable bit 20h, then BridgeDipTile = 55AAh; then, if the new ground tile
  has bit 20h, BridgeDipTile = ground and its id is incremented by one. Each changed cell goes to
  RefreshChangedTile (redraw; PRES). The dip happens whenever that cell is directly below the
  foot row, also in the air. Shipped dip tiles: level 0 ids DEh, E0h; level 1 BCh, BEh, D9h, EAh.
- Ground handler: GroundTileHandlers[GroundTypeTable[tile]] with DI = ground (section 7).
- Head contact, only if `foot >= 100h` and PlayerVelY <= 0: CeilingTileHandlers[TileFlagsTable
  [map[head]] & 0Fh]. Then the corner push-out: if SideTileClassTable[map[foot]] bit 0 is set
  and PlayerY > 0: d = -1 when PlayerVelX > 0, else +1; if the foot-row cell at column + d has
  side class 0, PlayerX += 2d; else if the cell at column - d has side class 0, PlayerX -= 2d;
  else nothing. (A player whose feet are inside a wall cell is pushed 2 px per frame toward a free
  neighbour, preferring the side opposite to the motion.)
- Register result consumed by the caller: DX is not preserved. The push-out leaves DH = 00h or
  FFh (high byte of +-1 or +-2); CeilingTileHeadBump's push branch leaves DH = 00h or FFh
  (high byte of +-10h). Otherwise DH is unchanged (the frame height). See section 8.

## 7. Ground handlers (GroundTypeTable value, per tile id, loaded with the level)

| type | handler | rule |
|---|---|---|
| 0 | GroundTileSnapOrFall | air. If PlayerVelY == 0 and the tile below the ground cell has TileSolidProps != 0 and offset < 10h: PlayerY += 16 and land on that cell (walking down steps/slopes). Else SetPlayerAirborne |
| 1 | GroundTileLand | land, MotionShift 0 |
| 2, 3, 4 | GroundTileLandTraction1/2/3 | land, then MotionShift 1/2/3 (section 3) |
| 5 | GroundTileReleaseLand | drop-through: MotionShift 0; if LandingBlockTimer != 0 (Down held within the last 4 frames) airborne, else land |
| 6 | TriggerPlayerRespawn | deadly ground (a life is lost) |
| 7.. | (CeilingTileHandlers aliases) | not in shipped data |

Types found in the shipped maps (cells): 0, 1, 2 (levels 0, 1, 2, 4, 6, 0Fh), 3 (6, 7, 8, 0Ah,
0Bh, 0Ch, 0Fh), 4 (6, 0Fh), 5 (level 1 only, 14 cells), 6 (0, 1, 2, 3, 5, 6, 7, 8, 0Fh).

Landing (LandPlayerOnGround, DI = cell landed on):
1. MotionShift = 0. PlayerVelY < 0 -> SetPlayerAirborne, return (rising through).
2. PlayerAirFlags = 0; PlayerY &= FFF0h (top of the ground row).
3. Surface offset: p = TileSolidProps[map[DI]] (sign-extended). If p != 0: o = SlopeHeight(p);
   if `s = PlayerVelY sar 4` is > 0 and o >= s then o = s (sink at most one fall step this frame);
   PlayerY += o. Else, with q = TileSolidProps[map[DI - 100h]] != 0: o = SlopeHeight(q); if
   o < 10h, PlayerY += o - 16 (surface inside the foot row).
4. Impact (only when FallCounter > 4): EmitPlayerTrail (dust). If `PlayerY - LastLandY < 20h`
   (signed: less than 2 cells below LastLandY, which every soft landing and every hard-landing
   check updates) or PlayerVelY < 50h -> soft.
   Else LastLandY = PlayerY; FallCounter >= 14h and PlayerVelY > 0A0h -> ShakeMagnitude = 8;
   FallCounter <= 0Ah -> soft; else hard: PlayerVelY = -20h unless LevelFlags bit 0, frame 0Ch
   (flag bits E000h kept), FallCounter = 0, return (no FinishPlayerLanding: the player bounces).
5. Soft: PlayerVelY = 0, FinishPlayerLanding: JumpCooldown-- (saturating), JumpFrame = 0,
   AirborneFlag = 2, LastLandY = PlayerY.
There is no fall damage.

SlopeHeight(p) (SlopeHeightOffset): `q = (PlayerX & 15) / 3` (0..5). Bit 4 set: `(p & 0Fh) + q`
(surface descends to the right); else bit 5 set: `(p & 0Fh) - q` (ascends; may be negative =
above the cell top); neither bit: p unchanged (a flat surface p px below the cell top; shipped
flat values 1..0Eh). Both bits set behaves as bit 4 (not in shipped data).

## 8. Side scan (walls, spikes, fireflies)

Only when PlayerY > 0. Edge = +9 (PlayerVelX > 0), -9 (< 0), 0. Cell c0 = foot row,
column `(PlayerX + edge) sar 4`.
- c0: DispatchSideTileHandler: SideTileHandlers[SideTileClassTable[map[c0]]]:
  class 0 -> SideTileWallImpactHandler: if TileFlagsTable bit 10h, SpawnFireflyAtPlayer (actually
  spawns a firefly at the player: first free of 20 records at 6EA9h gets X << 3, Y << 3; UpdateFireflies);
  class 1 -> wall: BlockPlayerHorizontal (`PlayerX -= PlayerVelX sar 4; PlayerVelX = 0`; the step
  is undone even when the X commit had refused it, which moves the player back);
  class 2 -> TriggerPlayerRespawn (deadly wall).
  Classes 3..8 would alias GroundTileHandlers (table overlap); shipped maps use 0, 1, 2 only.
- Then upward: `for (c = c0 - 100h, h = DH; c >= 0 && (h -= 16) > 0 (unsigned byte); c -= 100h)`
  DispatchSideTileClass24(c): class 2 -> death, class 4 -> GroundTileLand (alias; unused).
  Walls (class 1) are therefore only checked at the foot row.
- DH quirk (must be reproduced): DH starts as FrameHeights[player frame] (cells above the foot =
  ceil(h / 16) - 1, e.g. 2 for the 35-px standing frames), but the tile contact may replace it
  (section 6): DH = 00h -> no upper cell is checked; DH = FFh -> 15 cells are checked. In the
  shipped data this changes deaths next to class-2 cells in levels 3, 7, 8 (docs/completeness.md
  section 9; build/audit/review_camera_terrain.md #1).

## 9. Head contact (CeilingTileHandlers, index = TileFlagsTable[map[head]] & 0Fh)

| index | handler | rule |
|---|---|---|
| 0 | CeilingTileNone | nothing |
| 1 | CeilingTileHeadBump | PlayerVelY != 0: PlayerVelY = 0, PlayerY = (PlayerY & FFF0h) + 16 (feet one row below the head cell's row; i.e. pushed down). PlayerVelY == 0 and frame not 0Ah/15h: push branch below |
| 2 | TriggerPlayerRespawn | deadly ceiling (levels 5, 8) |

Push branch quirk: it treats CeilingPushPtr (CeilingPushPtr) as a pointer to an X/Y record. That word
is never written (0), so it reads ds:0000 ('KE' = 454Bh as X, 'YB' = 4259h as Y -> cell 2554h)
and, when that cell has side class bit 0, moves the word at ds:0000 by +-16 (the 'KEYB.SQZ' name
text) and leaves DH = 00h/FFh. With the shipped data cell 2554h has side class 0 in every level
that has class-1 head tiles (0, 1, 2, 3, 7, 8, 0Dh), so the branch only reads; level 0Bh has a
solid 2554h but no class-1 head tiles. A reimplementation may treat the branch as a no-op unless
it supports modified maps. blues models the record as a zeroed static (cell 0): different data,
same no-op in practice.

## 10. Platforms (terrain entities; ENT owns their motion)

UpdateTerrainEntities runs before UpdatePlayer, clears PlayerOnPlatform, moves the entities and
calls TryLandOnTerrainEntity(entity) for each: only if not yet on a platform and entity Y >
PlayerY. The probe uses the player record with frame 7 (fixed box) and PlayerY + PlatformDeltaY
when that delta is >= 0. On overlap: PlayerOnPlatform = 1, MotionShift = 0, PlayerX +=
PlatformDeltaX (carried), FinishPlayerLanding; top = entity Y - FrameHeights[entity frame]; if
PlayerY > top: PlayerY = top + 1, PlayerVelY = 1; else PlayerVelY = PlatformDeltaY * 16 (the Y
integrate then follows the platform exactly).
While PlayerOnPlatform: the airborne tail lands instead of falling, the idle handler does not take
the airborne branch and never shows the look-around, the attack hop is suppressed; the jump body
clears PlayerOnPlatform.

## 11. Out-of-map and death triggers (summary)

TriggerPlayerRespawn is reached from: out-of-range (section 5), ground type 6, side class 2
(foot row and upper cells), head class 2, F1. All are idempotent within a frame (RespawnState
guard). Contact damage and energy are in player.md section 5.

## 12. Screen-shake lift

UpdateCameraShake (end of frame): while ShakeMagnitude >= 2, on odd SpritePassCounter, PlayerY -= 3
unless CurrentAnimId is 5 (crouch) or 20h. 20h is not a state id: it is the value CurrentAnimId
takes in the crawl state at full crawl speed (the crawl handler passes the low byte of |VelX| as
the anim key, player.md section 3), so crouching and crawling at speed keep the player grounded
during quakes. Landing impacts set ShakeMagnitude = 8; other owners set 7/9.

## 13. Remaining uncertainty

- None that forces a guess in the player's own rules. The alias entries (side classes 3..8,
  ground types 7+, ceiling 3+) are unreachable with shipped data; their table targets are
  documented above should modified data reach them.
