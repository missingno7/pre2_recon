# Triggers: cave passages, proximity reveals, secret cells

Owner: PROG. The level-file layout of the records below belongs to the LEVEL spec (they live in
the 13A5h-byte block LoadLevel copies to ds:7E5E..9202, and in the 10A5h-byte mutable part
ds:815E..9202 whose load-time copy at ds:9203 is the respawn template). This file gives their
semantics. ASM: TryCaveTrigger, UpdateProximityTriggers, GetPlayerTile, TriggerCellChangeGroup,
TickCellChangeTimer, ApplyCellChangeRecord, SetEffectOriginFromRecord, ApplySecretTilePatches,
SavePristineTriggerRows, RestoreSceneryMap, RestartFromCheckpoint. C: c/level.c, c/effects.c,
c/render.c (same names).

Coordinates: the level map is 256 columns wide; a packed cell is row * 256 + column (high byte
row, low byte column), the same value as the map byte offset. PlayerX/PlayerY are pixels; PlayerY
is the bottom edge of the player sprite.

## 1. Player cell (GetPlayerTile)

DH = low byte of (PlayerY sar 4), DL = low byte of (PlayerX sar 4); packed DX = DH * 256 + DL.
Because PlayerY is the bottom edge, this is the cell directly under the feet (the cell the player
stands on; UpdatePlayerCollision probes the same cell for the ground). Negative coordinates give
row/column FFh (arithmetic shift, low byte kept).

## 2. Cave triggers (TryCaveTrigger)

Called every frame from MainFrameLoop (after ProcessPlayerContacts and BuildEffectDrawList,
before UpdateProximityTriggers and the camera follow).

Record: 20 records of 7 bytes at ds:8367 (part of the respawn template).

| Offset | Type | Meaning |
|---|---|---|
| +0 | u16 packed cell | trigger cell; compared for equality with GetPlayerTile. Unused records are FFFFh (LoadLevel's FFh fill) |
| +2 | u16 | camera target: low byte = CameraCol, high byte = CameraRow (16-px cells) |
| +4 | u16 | destination: low byte = column, high byte = row; PlayerX = column * 16, PlayerY = row * 16 |
| +6 | u8 | new ScrollFollowGate value (0 = camera follows the player, nonzero = camera stays where placed) |

Condition (all): LandingBlockTimer != 0 (the crouch states 4 and 5 set it to 4 every frame Down
is held; UpdatePlayer's tail counts it down, so it means "crouched within the last 3 frames"),
PlayerAltModeFlag = 0 (not flying), and the packed player cell equals a record's +0. The first
matching record in table order wins.

Effect, in order: PlayerVelX = PlayerVelY = 0; ClearStaggeredBlocks; FineScroll = 0;
CameraRightLimitCol temporarily 0ECh; player placed at the destination; the camera scrolls row by row
(ScrollViewUp/Down, 16 px) then column by column (ScrollViewLeft/Right) until it equals the
target (no frame is presented during the scroll: a cut); CameraRightLimitCol restored;
ScrollFollowGate = +6; LandingBlockTimer = 0. Level 5 only (CurrentLevel = 5): LevelFlags &= 1
(releases the fixed arena view), the level-5 sequence bytes Level5HitRecoil = 0, Level5HitsLeft = 5,
Level5Phase = 0, Level5PartCFrame = 0, Level5PartAPose = 1, Level5PartBPose = 0, Level5StepTimer = 6Eh, Level5StepsLeft = 8, and
ds:5570..55D8 (69h bytes: render slots 92..97 region) filled with FFh (OBJECTS spec). Then a
redraw: RedrawOverlayTiles, CopyRingWindowToPage, UpdateTerrainEntities, BuildEffectDrawList,
UpdateObjects, DrawSpriteObjects, DrawForegroundOverSprites, UpdateFireflies,
UpdateWindAndFlakes, RevealLevelColumns (the remainder of the frame then continues normally).
Note that this second UpdateObjects/UpdateTerrainEntities call advances the world one extra step
in that frame.

Repeatable: records are never consumed; crouching on the cell again teleports again. A pair of
records usually forms a two-way passage (e.g. level 0 records 13/14). Respawn restores the table
from the template (it never changes anyway).

Shipped counts (records occupy the end of the table): level 0: 8, 1: 7, 2: 2, 4: 3, 5: 1,
6: 8 (byte-identical to level 0's records), 7: 4, 8: 4, 0Dh: 7; others none.

Quirk: an unused record (FFFFh) matches a player cell of row FFh and column FFh (PlayerX sar 4
and PlayerY sar 4 both with low byte FFh, e.g. PlayerX in -16..-1 or 0FF0h..0FFFh and PlayerY in
-16..-1 or 0FF0h..0FFFh); not reachable in the shipped maps as far as
static evidence goes (no map is 256 rows).

## 3. Proximity triggers (UpdateProximityTriggers) - rising blocks

Called every frame after TryCaveTrigger. Record: 15 records of 0Ah bytes at ds:83F3 (template).

| Offset | Type | Meaning |
|---|---|---|
| +0 | u16 packed cell | top-left cell of the moving block; FFFFh = unused record. Moves up one row (-100h) per step |
| +2 | u8 | block width in cells |
| +3 | u8 | block height in rows |
| +4 | u16 | state: a packed trigger cell = armed; FFFEh = rising; FFFFh = idle/done |
| +6 | u16 | offset into the pristine bank of the next fill row; moves back one row (width bytes) per step. Quirk: the live value is the file value FFFFh, not the cursor SavePristineTriggerRows writes (see below) |
| +8 | u8 | remaining steps (rows to rise) |

Arming test (armed records only): let d = (packed player cell - trigger cell) as an unsigned
16-bit value; the trigger fires when d <= 8, i.e. the player stands on the trigger row, 0..8
columns right of the trigger column (the packed subtraction carries into the next row past column
FFh). Firing: +4 = FFFEh, ShakeMagnitude = 7.

Rising (state FFFEh), every frame: ShakeMagnitude = 7 (the screen shakes while any block rises);
on frames with SpritePassCounter & 3 = 0 one step: every row of the block is copied one row up (each
changed map cell is redrawn through RedrawTileIfVisible), +0 -= 100h, then the vacated bottom row
is filled from the bank row at +6 (redrawn), +6 -= width, +8 - 1; at 0 the record goes idle
(+4 = FFFFh). Steps take 4 frames each: a block of n steps rises in 4n frames.

Quirk (stale cursor): LoadLevel takes the 815E->9203 template snapshot BEFORE
SavePristineTriggerRows writes the +6 cursors, and ResetLevelState (run right after LoadLevel at
every level start, and at every respawn) copies the template back, so +6 is always the file value
FFFFh when a block rises (level-format.md 5.3, checked in the oracle). The first refill row is
therefore read from bank offsets FFFFh, 0000h, 0001h, ... (the byte at FFFFh, then the bank's own
first patch header and cells), and later rows from FFFFh - width*k upward, i.e. memory 64 KB above
the bank segment that is not pristine map data. The intended design (each vacated cell gets back
its own original tile from the saved rows) is not what runs. What is read: level 0Dh gets
deterministic UNION.SQZ input-buffer residue; level 8 gets memory the program never writes (the C
and the native runtime see zeros, apart from the first bank header bytes). Exact bytes, the
memory map that proves it: proximity-trap-residue.md. A reimplementation follows its section 7, the
decided normative rule (explicit fill tables per level, width and step; unresolved.md D1).

Pristine bank (SavePristineTriggerRows, at level load, after ApplySecretTilePatches): for each used
record the rectangle of width +2 and height (+3 + +8) starting +8 rows above +0 is saved as a
patch record (word map offset, byte rows, byte width, then the bytes row by row), the list ending
with FFFFh, at the segment NextFreeSegment points to after LoadLevel; +6 = offset of the last saved
row (lost: see the stale-cursor quirk above). RestoreSceneryMap (from ResetLevelState: every level start and every respawn) writes these
rectangles back, so after a respawn all rising blocks are back in place and their records are
re-armed from the template.

One-shot per life: a record fires once, rises, and stays idle until the next respawn.

Shipped data: level 8 (LEVEL9): 4 records; level 0Dh (LEVELE, the "quake" continuation of level 2,
i.e. stage 3 / LEVEL3): 3 records (blocks at 133Ah/132Ch, 4 wide, 6 high, 4 steps, triggers 1340h/1332h; block 13B0h,
4 wide, 8 high, 6 steps, trigger 0FB9h). The level 0Dh "earthquake" is exactly this: the shake
while blocks rise. No other level has records.

## 4. Secret cells: cell-change records

80 records of 5 bytes at ds:8C8D (template):

| Offset | Type | Meaning |
|---|---|---|
| +0 | u8 tile | camouflage tile written into the map at load |
| +1 | u8 tile | the map's original tile, saved at load; written back when revealed |
| +2 | u8 | hit counter and mode (below) |
| +3 | u16 packed cell | map cell; FFFFh = unused or already revealed |

Load (ApplySecretTilePatches): every record with +3 != FFFFh swaps +0 into the map and keeps the
old tile in +1; SecretCellTotal += number of such records.

### Hits
UpdateFollowerSlots (MainFrameLoop, second call) tests the four player projectile slots (render
slots 2..5) and, when not flying, render slot 0 (the player's attack sprite; PLAYER spec). A slot
that hits no object (ApplyFollowerHitToObjects CF = 0) runs TriggerCellChangeGroup with its X, Y.
A record is in range when |cell column - (X sar 4)| <= 1 (8-bit difference: columns 0 and FFh are
adjacent, quirk) and |row * 16 - (Y - 16)| < 16. For every record in range, in table order: the
projectile is removed (+4 = FFFFh) and TickCellChangeTimer runs; the scan continues while it
reports "not due"; the first "due" record starts the reveal and ends the scan (CF = 1, which for
slot 0 bounces the player: PlayerVelY = FFB0h when it was moving vertically).

TickCellChangeTimer first emits a hit spark (EmitPlayerTrailAt at column*16+8, row*16+0Ch), then
by +2:

| +2 | Mode | Per hit | Due when |
|---|---|---|---|
| 80h..FFh | armed (treasure) | +2 - 1; no rate limit | the decrement gives 7Fh: one bonus item (random frame 6Fh..75h, types 3Ah..40h, worth 6000..1000 points) appears at (column*16, row*16 - 70h), no velocity, then the cell is revealed. While the value stays >= 80h the hit still reports due WITHOUT revealing the cell itself: only its neighbours are revealed (below) |
| 40h | breakable, last hit | 2 rock particles (frame 132h level 3, 12Ch levels 6/7, 134h otherwise; X vel 20h, Y vel FFD0h), then particles thrown toward the attacker: 4 of frame 0E5h, but on level 8 only 2 of frame 136h (quirk: the level-8 branch skips the count reload, so CX is still 2 from the rock burst; SpawnEffectBurst preserves CX); +2 = 0 then reveal | this hit |
| 41h..7Fh | breakable | 4 rock particles (X vel 30h, Y vel FFA0h); +2 - 1 | when it reaches 40h and is hit again |
| 00h..3Fh | plain | one random item particle (frame 2080h + r, r uniform 0..5Eh by rejection from 0..7Fh: types 4Bh..A9h, i.e. tally items and, for r = 5Ch..5Eh, the energy-scatter hazards A7h/A8h or the smart bomb A9h), thrown toward the attacker; +2 - 1 | the hit at which +2 was 0 (n + 1 hits, n + 1 items) |

Rate limit (non-armed modes): a hit is ignored (reports not due, no decrement, the projectile is
still consumed) unless |frame counter - LastEffectTick| >= 6, where the frame counter is the 16-bit
word SpritePassCounter (incremented by DrawSpriteObjects) and LastEffectTick is one global for all
records; a counted hit stores the counter. "Toward the attacker": the first particle of such a
burst gets X velocity -30h when the attacker faces/moves right (PlayerFacing for slot 0, the
slot's +6 velocity for projectiles, signed >= 0), else +30h; SpawnEffectBurst alternates the sign
for further particles. Y velocity FF90h.

### Reveal (ApplyCellChangeRecord and the flood fill)
Revealing a record: SecretCellsRevealed + 1; +3 = FFFFh; the map cell gets +1; if the
cell is inside the 20 x 12 visible window it is redrawn at once (BlitTileToRing, AnimVisibleFlag,
GridDirtyFlag, PrevCameraCol = 55AAh to force a refresh).

When a hit is due, CellChangeMarks (ds:A2A8, 80 bytes) is cleared and a flood fill runs from
the hit cell: every pending record whose cell differs from the current cell and lies within one
row and one column of it (8-bit differences, wrapping) is marked, revealed, and becomes a further
centre (explicit stack). The fill ignores the neighbours' counters and modes. So a connected
(8-neighbourhood) group of secret cells is revealed completely by completing any member.
Consequence of the armed rule above: an armed cell's own cell is never a fill centre of itself,
but a neighbour's fill would reveal it without its bonus; all armed cells in the shipped levels
are isolated (checked), so this does not occur.

One-shot: a revealed record stays revealed for the rest of the level, including across respawns
(RestartFromCheckpoint re-clears +3 of every record that was revealed before the death, and the
map cell is not restored). Counters of unrevealed records are reset to the template on respawn.

Shipped data (records, by +2): level 0: 48 (7 armed, 34 breakable, 7 plain), 1: 9 (4 armed, 4
breakable, 1 plain), 2: 45 (3, 38, 4), 3: 46 (1, 44, 1), 4: 6 (3, 0, 3), 6: 45 (0, 45, 0), 7: 65
(3, 54, 8), 8: 77 (0, 76, 1; one breakable record has 7Fh = 64 hits), 0Dh: 2 (1, 0, 1); others 0.

## 5. Summary: repeatability and respawn

| Mechanism | Fires | After respawn |
|---|---|---|
| Cave trigger | every time the condition holds | unchanged (static table) |
| Proximity trigger | once | re-armed, block back in place |
| Secret cell | once (revealed for the level) | stays revealed; unrevealed counters reset |
| Light switch, items | see items spec | see items spec |

## 6. Open points

- The meaning of the camera-target/gate pairs for each cave record is data; their visual purpose
  (hidden caves, fixed-camera rooms) is inferred, not needed for reimplementation.
- Level 6's cave records duplicate level 0's byte for byte; whether those cells exist as intended
  passages in LEVEL7's map was not checked (behaviour is defined either way).
