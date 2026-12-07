# Camera (specification)

Owner: semantic-closure worker PRES. Source of truth: src/MODULE3.ASM (`UpdateCameraFixedStep`,
`UpdateCameraFollow`, `UpdateCameraScroll`, `UpdateVerticalCamera`, `UpdateHorizontalCamera`,
`TryCaveTrigger`, `UpdateCameraShake`, `IsInCameraWindow`), src/MODULE2.ASM (`ScrollViewUp`,
`ScrollViewDown`, `ScrollViewLeft`, `ScrollViewRight`, `EnterLevelView`). C: c/level.c
(camera routines), c/render.c (scroll primitives). Names as proposed in SC-PRES
(`VScrollTargetRow` = VScrollTargetRow, `VScrollStepTable` = VScrollStepTable, `VScrollCoarseStepTable` =
ds:794A, `VScrollDirtyStepPtr` = VScrollDirtyStepPtr). An independent C-vs-ASM review found the C camera
equivalent (build/audit/review_camera_terrain.md).

## 1. State

| State | Type, units | Valid values / reset | Meaning |
|---|---|---|---|
| `CameraCol` (ds:2DE4) | word, 16-px tile columns | 0 .. 236 (`ScrollViewRight` limit); 0 at `EnterLevelView` | world X of the view's left edge = `CameraCol*16` |
| `CameraRow` (ds:2DE6) | word, 16-px tile rows | 0 .. MapRows-11; 0 at `EnterLevelView` | world Y of the view's top edge = `CameraRow*16 + FineScroll` |
| `FineScroll` (ds:6BC4) | byte, pixels | normally 0..15 (see 4.3); 0 at level setup and after `ClearStaggeredBlocks`, `TryCaveTrigger`, the bottom limit | sub-tile vertical offset; there is **no** horizontal fine scroll |
| `ShakeRows` (ds:6BF8) | word, pixels | 0 or `ShakeMagnitude` (effects.md 2) | image shifted down by this many rows |
| `HScrollDir` (ds:6BED) | byte | 0 idle, 1 scroll right, other (2) scroll left | horizontal follow state |
| `VScrollActive` (ds:6BEE) | byte counter | 0 = idle; incremented on every trigger frame (wraps 255 -> 0, quirk) | vertical follow active |
| `VScrollTargetRow` (ds:6BF1) | word, rows relative to `CameraRow` | 3, 6, 7, 8, 9 | the screen row the player should end on |
| cs:`CameraFixedStep` | byte | 1 inside `UpdateCameraFixedStep`, else 0 | 16-px vertical steps, no forced down-scroll |
| `ScrollFollowGate` (ds:6BD9) | byte | 0 at level setup; set from a cave record | nonzero: no follow at all (fixed room) |
| `LevelFlags` bits 0, 1, 2 | level data | per level | bit 0: still-player dead zone variant; bit 1: no horizontal follow (and no look-around, no entry pan); bit 2: forced down-scroll 1 px/frame |
| `CameraBandTopRow` (ds:815E) | word, rows | per level (SC-LEVEL proposes `CameraBandTopRow`) | top row of a band the camera snaps to (3.4) |
| `CameraRightLimitCol` (ds:8164) | word, columns | per level (SC-LEVEL proposes `CameraRightLimitCol`) | right scroll limit (4.4) |
| `GridDirtyFlag` (ds:2DF4) | byte | set by tile classification / edge loading | selects the step table (3.5) |

The per-level reset block cleared by `ResetLevelState` (ds:6BC4..6C0B) includes `FineScroll`,
`HScrollDir`, `VScrollActive`, `VScrollTargetRow`, `ShakeRows`, `ShakeMagnitude`,
`ScrollFollowGate`.

## 2. Sampling point and frequency

- `UpdateCameraFollow` runs once per gameplay frame at MainFrameLoop step 13 (rendering.md 2),
  after `UpdatePlayer`, `ProcessPlayerContacts`, `BuildEffectDrawList` and `TryCaveTrigger`,
  before tile animation and drawing. It samples `PlayerX`, `PlayerY`, `PlayerVelX`,
  `PlayerVelY`, `PlayerOnPlatform` as left by this frame's player update.
- The camera after step 13 is used by this frame's image (steps 14..21) and by the next
  frame's gameplay windows before step 13 (activation, despawn, effect list, collision range).
- Look-around (`UpdatePlayerStateIdle` loc_5D83, inside `UpdatePlayer`) and the cave trigger
  move the camera at other points of the frame (sections 5, 6).

## 3. Follow algorithm (`UpdateCameraScroll`)

```
UpdateCameraFollow: CameraFixedStep = 0, then UpdateCameraScroll
UpdateCameraScroll:
    if ScrollFollowGate != 0: return
    if not (LevelFlags & 2): UpdateHorizontalCamera
    UpdateVerticalCamera
```

### 3.1 Horizontal (`UpdateHorizontalCamera`)

```
dx = (PlayerX sar 4) - CameraCol                        ; signed tile column on screen
if unsigned(dx) < 20 and not PlayerOnPlatform and PlayerVelX == 0:
    HScrollDir = 0; return
if HScrollDir == 0:                                     ; start only, no scroll this frame
    right = PlayerVelX > 0 or (PlayerVelX == 0 and dx >= 10)
    if right:  if dx >= 16: HScrollDir = 1
    else:      if dx <= 4:  HScrollDir = 2
    return
if HScrollDir == 1:
    if dx <= 5 or not ScrollViewRight(): HScrollDir = 0
else:
    if dx >= 15 or not ScrollViewLeft(): HScrollDir = 0
```

All compares signed except the first (`jae`: a negative dx counts as >= 20). The direction is
taken from the sign of `PlayerVelX` (`PlayerVelXHigh` bit 7). The camera moves one whole tile
(16 px) per frame while active.

### 3.2 Vertical trigger (`UpdateVerticalCamera`)

```
if CameraFixedStep == 0 and (LevelFlags & 4): ScrollViewDown(1); return
if PlayerVelY == 0: VScrollActive = 0
dy = (PlayerY sar 4) - CameraRow                        ; signed
if PlayerVelY != 0:           hi, tgt_hi, lo, tgt_lo = 9, 3, 2, 8
elif not (LevelFlags & 1):    hi, tgt_hi, lo, tgt_lo = 10, 9, 3, 8
else:                         hi, tgt_hi, lo, tgt_lo = 8, 7, 5, 6
if dy >= hi:   VScrollTargetRow = tgt_hi; VScrollActive += 1
elif dy <= lo: VScrollTargetRow = tgt_lo; VScrollActive += 1
if VScrollActive == 0: return
```

Note the moving case: falling past row 9 retargets the player to row 3 (look ahead downward);
rising above row 2 retargets to row 8.

### 3.3 Vertical step

```
band = (CameraBandTopRow + 11) * 16
if PlayerY <= band (unsigned) and CameraBandTopRow < CameraRow - 1 (signed): goto UP
if VScrollTargetRow == dy: VScrollActive = 0; return              ; equality exit
if VScrollTargetRow > dy: goto UP                                 ; signed
DOWN:
    if PlayerY <= band (unsigned) and CameraRow > CameraBandTopRow (unsigned):
        VScrollActive = 0; return
    step = 16 if CameraFixedStep else table[(PlayerY - FineScroll) - (CameraRow + VScrollTargetRow)*16]
    if not ScrollViewDown(step): VScrollActive = 0
    return
UP:
    step = 16 if CameraFixedStep else table[(CameraRow + VScrollTargetRow)*16 - (PlayerY - FineScroll)]
    if not ScrollViewUp(step): VScrollActive = 0
```

- The index is the **pixel** distance between the player's Y (made relative to the scrolled
  view by subtracting `FineScroll` as an unsigned byte, with borrow) and the target row line.
  It is an unsigned 16-bit index; nothing bounds it (3.5).
- `table` is `VScrollStepTable` when `GridDirtyFlag == 0`, else the table at
  `VScrollDirtyStepPtr`.
- `dy` is the value computed before the step (stale after the scroll).
- `UpdateCameraFixedStep` (used only by `EnterLevelView`) runs the same code with
  `CameraFixedStep = 1` and restores it to 0.

### 3.4 The band (`CameraBandTopRow`)

While `PlayerY <= (CameraBandTopRow + 11) * 16` (unsigned) the camera is pulled up (with the
table step) until `CameraRow <= CameraBandTopRow + 1`, and a down-scroll is refused (and the
follow stopped) while `CameraRow > CameraBandTopRow`. Both tests only run while
`VScrollActive` != 0, i.e. after a dead-zone trigger.

### 3.5 Step tables

`VScrollStepTable` (ds:78C6, 132 bytes) and `VScrollCoarseStepTable` (ds:794A, 132 bytes)
map distance (px) to step (px) (verified from the image):

Fine: 0-5:1, 6-23:2, 24-50:3, 51-63:4, 64-72:5, 73-79:6, 80-85:7, 86-88:8,
89-91:9, 92-93:10, 94-95:11, 96:12, 97:13, 98:14, 99-131:16 (no 15). Coarse: 0-3:1, 4-7:2,
8-9:3, 10-11:4, 12:5, 13:6, 14:7, 15:8, 16-19:9, 20-26:10, 27-35:11, 36-48:12, 49-65:13,
66-89:14, 90-99:15, 100-131:16.

`VScrollDirtyStepPtr` is initialised to 794Ah (coarse). `RunFrontEnd` sets it to 78C6h (fine)
when `CpuClass >= 3`, only on the path that starts a real game (MODULE3 loc_8EFD); the
attract-demo path (loc_8F29) does not. So: with a clean grid the fine table is always used;
with a dirty grid (overlay tiles in view) a slow CPU, or any CPU during the attract demos run
before the first real game, uses the coarse table (bigger steps: fewer expensive overlay
redraws). This is gameplay-observable: the camera position decides activation, despawn,
contacts with the effect list and the collision range check.

Quirks (reads past the tables):

- Index 132..263 reads past the table it started in: from the fine table into the coarse
  table, from the coarse table into `JumpArcVelTable` (bytes BFh, FFh, CDh, ...). Down
  distances of up to 143 occur when dy = 11 with target 3 while moving; up distances grow
  without bound while the player is far above the view.
- A step larger than 16 (e.g. BFh) makes `ScrollViewDown` leave `FineScroll` >= 16 (only one
  row is carried) and `ScrollViewUp` produce a byte result that may stay positive with no row
  change (4.3). Whether shipped levels reach index >= 132 was not checked (ledger, MINOR).

## 4. Scroll primitives

### 4.1 `ScrollViewDown(step)` (CF = 1 on failure)

```
limit = MapRows - 11
if CameraRow >= limit: fail
ScrollAnimCounter += 1
FineScroll = (FineScroll + step) & 0FFh
if FineScroll >= 16:
    FineScroll -= 16; CameraRow += 1
    if CameraRow >= limit: FineScroll = 0
    RowRing = (RowRing + 1) mod 12; draw map row CameraRow + 11 into the ring
```

### 4.2 `ScrollViewUp(step)` (CF = 1 on failure)

```
if CameraRow == 0: fail                         ; FineScroll may stay > 0 at row 0 (quirk)
ScrollAnimCounter += 1
FineScroll = (FineScroll - step) & 0FFh
if FineScroll as signed byte < 0:
    FineScroll += 16; CameraRow -= 1; RowRing = (RowRing - 1) mod 12; draw map row CameraRow
```

### 4.3 Fine scroll range

With table steps <= 16 `FineScroll` stays in 0..15 (one row per step at most). Larger steps
from the read-past quirk can leave it at any byte value >= 16 (down: the 8-bit sum minus 16,
e.g. a BFh step from 0..15 leaves AFh..BEh; a step that wraps the byte, e.g. FFh, leaves it
below 16 with no row change) or as a positive byte after an over-large subtraction (up); consumers treat it as an unsigned byte (`DrawSpriteObjects`,
`UpdateVerticalCamera`) or a signed byte (`UpdateEffectParticles`, `CopyRingWindowToPage`).

### 4.4 Horizontal

- `ScrollViewLeft`: fail at `CameraCol == 0`; else `CameraCol -= 1`, ring column, draw.
- `ScrollViewRight`: `limit = CameraRightLimitCol if CameraRightLimitCol >= (PlayerX sar 4) - 20
  (signed) else 236`; fail if `CameraCol >= limit` (unsigned); else `CameraCol += 1`, draw
  map column `CameraCol + 19`.
- Neither touches `ScrollAnimCounter`.

## 5. Look-around (`UpdatePlayerStateIdle`, loc_5D83)

Unless `LevelFlags & 2` or `ScrollFollowGate`: facing right and screen column
`(PlayerX sar 4) - CameraCol > 2` (unsigned) -> `ScrollViewRight`; facing left and column
`< 17` -> `ScrollViewLeft`. Runs inside `UpdatePlayer` (step 8), before the follow.

## 6. Level entry and cave rooms

`EnterLevelView` (level start and checkpoint respawn): `ClearStaggeredBlocks` (FineScroll =
0), camera and rings = 0, fill the 20 x 12 ring from map rows 0..11, then loop
`UpdateCameraFixedStep` while `VScrollActive | HScrollDir` (16-px vertical steps, 1 tile
horizontal steps; no frame is shown meanwhile); then, if not `LevelFlags & 2` and
`(PlayerX sar 4) - CameraCol >= 12` (unsigned), `ScrollViewRight` ten times (failures
ignored); `GridDirtyFlag = 1`, `PrevCameraCol = 55AAh`, overlay redraw, ring copy, column
reveal.

`TryCaveTrigger` (step 11). Gate: `LandingBlockTimer != 0` and `PlayerAltModeFlag == 0` and
the packed player tile (`GetPlayerTile`, DX) equals the +0 word of one of 20 records at
ds:8367 (7 bytes: +0 source tile, +2 camera target lo = column hi = row, +4 destination tile
lo = column hi = row, +6 follow-gate byte). Then: velocities 0, `ClearStaggeredBlocks`,
`FineScroll = 0`, `CameraRightLimitCol` temporarily 236, player = destination tile * 16, pan
vertically with 16-px steps then horizontally one tile per call until the **low bytes** of
`CameraRow`/`CameraCol` equal the target (no failure check: an unreachable target loops
forever), restore the limit, `ScrollFollowGate = +6`, `LandingBlockTimer = 0`, level-5 boss
setup, then an extra pass: `RedrawOverlayTiles`, `CopyRingWindowToPage`,
`UpdateTerrainEntities`, `BuildEffectDrawList`, `UpdateObjects`, `DrawSpriteObjects`,
`DrawForegroundOverSprites`, `UpdateFireflies`, `UpdateWindAndFlakes`, `RevealLevelColumns`.
That pass advances gameplay (objects, terrain entities, `SpritePassCounter`, RNG, wind script)
once more inside the trigger frame; the main loop then continues with step 12.

Death bounce (`PlayDeathBounce`): horizontal velocity +5 if `PlayerX < (CameraCol + 10) * 16`,
else -5 (toward the view centre column).

## 7. Consumers of the camera

Gameplay (window tests use the camera of the previous frame unless noted):

| Consumer | Test |
|---|---|
| `IsInCameraWindow` (object activation) | tile column - CameraCol in [-2, 22], tile row - CameraRow in [-2, 13] (signed) |
| `BuildEffectDrawList` | source tile - camera in [0, 22] x [0, 43] (unsigned lower bound) |
| `DrawSpriteObjects` (drawn flag, this frame's camera) | rendering.md 3.3 |
| `UpdatePlayerCollision` | |player tile row - CameraRow| > 11 or |column - CameraCol| > 20, or (LevelFlags bit 2, forced down-scroll) PlayerY < CameraRow*16 (signed) -> out of range (respawn; in level 0Eh EndSignal = FFh instead). Camera-independent: PlayerY > (MapRows + 1)*16 is also out of range, PlayerY < 0 is not |
| `UpdateTerrainEntities` | platform culling |
| `ApplyCellChangeRecord` (loc_8B77) | ring refresh only if the cell is in the 20 x 12 view; sets `GridDirtyFlag` |
| `UpdatePlayerStateIdle` look-around, `PlayDeathBounce`, `LevelTransitionStart` (rebases the player by the camera origin without `FineScroll`), `RunIrisClose` (iris centre) | as described |
| `ScrollViewRight` | uses `PlayerX` for its limit |

Presentation only: `CopyRingWindowToPage`, `RedrawOverlayTiles`, `AnimateTiles`,
`DrawForegroundOverSprites`/`DrawForegroundTile`, `UpdateEffectParticles` plots,
`UpdateFireflies` plots (no `FineScroll`), `UpdateWindAndFlakes` (flake parallax: `CameraCol`
subtracted as bytes, i.e. 8 px per tile, half speed).

## 8. Uncertainty

- Reachability of step-table indices >= 132 in shipped levels: not checked (MINOR).
- `VScrollActive` wrap after 256 consecutive trigger frames: drops one step; documented, not
  observed (MINOR).
- Cave targets: whether every shipped record's camera target is reachable (else the original
  hangs) was not checked here (MINOR; view_geometry.md C08 notes the 236 limit).
