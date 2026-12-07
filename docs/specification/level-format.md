# Level file format and per-level static data

Scope: everything a clean reimplementation needs to read the original level data: the file
inventory per level, the layout of a decoded `LEVELn.SQZ`, every section of its state block with
element format and destination, the load pipeline (`LoadLevel`) with its ordering requirements, the
tile tables and the per-level tables embedded in `PRE2.EXE`. Field *semantics* of entities, triggers
and pick-ups belong to the entity / program specifications; this file defines the byte formats and
cites the consumers. All numbers are little endian. `ds:XXXX` is a DATA offset; `(Label)` is the
label of the destination array in the oracle (`src/MODULE1.ASM`). Names are the ones proposed in
`build/proposals/SC-LEVEL.txt` (placeholders: `TileForegroundGraphic` = `TileForegroundGraphic`,
`LevelMusicSlot` = `LevelMusicSlot`, `BackFileCharTable` = `BackFileCharTable`, `AnimPhase0Table..` =
`AnimPhase*`).

Evidence level: the layout was derived from `LoadLevel`, `LoadLevelTileSet` (`src/MODULE2.ASM`,
`c/render.c`) and then verified against the oracle itself: `tools/content.py` reproduces, for all 16
levels, the decoded file (compared byte for byte with the oracle's own `LoadSqzFile` on every
`LEVEL*.SQZ`, `BACK*.SQZ`, `UNION.SQZ`), the 13A5h state block that `LoadLevel` leaves in DATA
(differences are exactly the load-time fix-ups listed in 7), the level map after the secret-tile
patches, `SecretCellTotal` / `LevelItemTotal`, `TileClassTable` and `MixedTileCount`.

## 0. Running the extractor

```
python tools/content.py                       # summary JSON (tables, backdrops, per-level counts) to stdout
python tools/content.py --level 4 --full      # one level with every record, as JSON
python tools/content.py --out build/content   # + levelNN.json (full), levelNN.decoded.bin, .block.bin, .map.bin
python tools/content.py --check               # layout invariants (exit status != 0 on violation)
```

Standard library only; reads `assets/` and the original image `assets/PRE2.EXE`; writes only under the
directory given (use `build/content`, which is not committed). It contains an independent Python port of
the SQZ LZSS and LZW decoders (the Huffman codec of `LoadSqzFile` is not used by any level or backdrop
file). It rejects a decode whose length differs from the size in the file header. Output is
deterministic (sorted keys). The supervisor builds `docs/specification/content-manifest.json` from the
summary. Per-level counts are tabulated in section 10.

## 1. Files per level

`CurrentLevel` 0..0Fh. 16 levels exist; `LEVELH.SQZ` / `LEVELI.SQZ` are halves of one 640x415 picture (assets.md 5.4), not levels.

* Level file name: `LEVEL` + `LevelFileChar` + `.SQZ`; the character is `'1'+level`, and `+7` when above
  `'9'` (so 0..8 = `1`..`9`, 9 = `A`, ..., 0Fh = `G`). Template at ds:2D8B, patched in place by
  `LoadLevel`.
* Backdrop file name: `BACK` + `BackFileChar` + `.SQZ`, template at ds:2DA6, character `BackFileCharTable[level]`
  (ASCII digit, table below).
* Music module: slot `LevelMusicSlot[level]` of the resource table (`ActivateResourceSlot` in
  `LevelRestart`, before `LoadLevel`). All values are `.TRK` slots.
* Sprite / tile bank shared by every level: slot 7 = `UNION.SQZ` (decoded over the level segment during
  load, section 7 step 6). Foreground overlay graphics: `FRONT.SQZ` (loaded once at start, segment in
  `ForegroundTileSegment`).

| level | file | back | music slot (file) | palette (ds) | map rows | CollectTotals x2 (WarpLevelTable) |
|---|---|---|---|---|---|---|
| 00 | LEVEL1 | BACK0 | 09 MINES | 2BFC | 31h | no (FFh) |
| 01 | LEVEL2 | BACK0 | 09 MINES | 2C5C | 68h | yes (0Ch) |
| 02 | LEVEL3 | BACK0 | 00 PRES | 2BCC | 31h | yes (0Bh) |
| 03 | LEVEL4 | BACK1 | 00 PRES | 2B9C | 2Dh | yes (0Ah) |
| 04 | LEVEL5 | BACK1 | 00 PRES | 2B0C | 80h | no |
| 05 | LEVEL6 | BACK1 | 0D MONSTER | 2B6C | 80h | no |
| 06 | LEVEL7 | BACK2 | 04 GLACE | 2AAC | 80h | yes (00h) |
| 07 | LEVEL8 | BACK3 | 04 GLACE | 2B3C | 56h | no |
| 08 | LEVEL9 | BACK3 | 0A MYSTERY | 2ADC | 6Eh | no |
| 09 | LEVELA | BACK0 | 0D MONSTER | 2ADC | 0Ch | yes (0Eh) |
| 0A | LEVELB | BACK4 | 10 KOOL | 2C8C | 18h | - (index >= 0Ah) |
| 0B | LEVELC | BACK4 | 10 KOOL | 2C8C | 33h | - |
| 0C | LEVELD | BACK4 | 10 KOOL | 2C8C | 33h | - |
| 0D | LEVELE | BACK5 | 09 MINES | 2CBC | 26h | - |
| 0E | LEVELF | BACK0 | 0E FINAL | 2ADC | ADh | - |
| 0F | LEVELG | BACK2 | 04 GLACE | 2AAC | 54h | - |

Resource slot -> file (resource name list order): 0 PRES.TRK, 1 CODE.TRK, 2 CARTE.TRK, 3 PRESENTA.TRK,
4 GLACE.TRK, 5 MAP.SQZ, 6 MOTIF.SQZ, 7 UNION.SQZ, 8 MENU.SQZ, 9 MINES.TRK, 0Ah MYSTERY.TRK,
0Bh GAMEOVER.SQZ, 0Ch MENU2.SQZ, 0Dh MONSTER.TRK, 0Eh FINAL.TRK, 0Fh BRAVO.TRK, 10h KOOL.TRK,
11h BOULA.TRK.

### 1.1 Per-level tables in DATA (all values)

Read from the original image by `tools/content.py` (`exe_tables`). Index = `CurrentLevel` unless noted.

| table (label, ds) | element | values |
|---|---|---|
| `LevelMusicSlot` (`LevelMusicSlot`, 2D20) | byte x16 | 09 09 00 00 00 0D 04 04 0A 0D 10 10 10 09 0E 04 |
| `LevelMapRowsTable` (2D30) | byte x16 | 31 68 31 2D 80 80 80 56 6E 0C 18 33 33 26 AD 54 (rows; the map is always 256 columns wide) |
| `LevelPaletteTable` (2D00) | word x16 | ds pointers to 16x3 six-bit RGB DAC blocks: 2BFC 2C5C 2BCC 2B9C 2B0C 2B6C 2AAC 2B3C 2ADC 2ADC 2C8C 2C8C 2C8C 2CBC 2ADC 2AAC (11 distinct palettes; levels 8/9/0Eh, 6/0Fh and 0Ah..0Ch share) |
| `LevelScriptTable` (2D40) | word x16 | 2D60 for levels 0..0Eh (empty), 2D76 for 0Fh (three wind records; see 1.2) |
| `BackFileCharTable` (`BackFileCharTable`, 2D96) | byte x16 (+4 text bytes, see below) | `'0' '0' '0' '1' '1' '1' '2' '3' '3' '0' '4' '4' '4' '5' '0' '2'` |
| `WarpLevelTable` (2CF6) | byte x10 (levels 0..9 only) | FF 0C 0B 0A FF FF 00 FF FF 0E; FFh = none. Doubles the collectible totals (see 7.10); also the warp destination map (see exit/warp spec) |
| `MapNodeTable` (`MapNodeTable`, B148) | (x,y) word pair x10 (levels 0..9) | (5,85) (81,95) (120,127) (152,147) (233,138) (329,113) (425,106) (532,178) (606,108) (606,80): world-map marker pixel position |

`BackFileCharTable` is declared 20 bytes long in the oracle but only 16 are table entries: the last four
(`42 41 43 4B` = "BACK") are the first characters of the file-name template `BACK?.SQZ` that follows
(`LoadLevel` passes ds:2DA6 = `BackFileCharTable + 16` as the file name). Nothing indexes beyond 15; a level
index >= 16 would read the text and the `BackFileChar` slot (no such level exists).

`LevelPaletteTable[level]` is read by `SetLevelPalette` / `SetLevelVideoMode` / `StepPaletteFade`.
The palettes are static EXE data (`tools/content.py` prints the 16 colours of each level).

### 1.2 Wind script table

`ScriptPointer` = `LevelScriptTable[level]`, stepped by `UpdateWindAndFlakes`: 6-byte records of
three words (time threshold in `ScriptFrameCounter` ticks, wind increment, wind limit), terminated by
`FFFFh`; the pointer advances after the record whose successor time has passed. Levels 0..0Eh use
ds:2D60, which is just the terminator `FFFFh` (no wind). Level index 0Fh uses ds:2D76 =
(1B8h = 440, +1, limit 28h), (370h = 880, +6, limit 64h), (528h = 1320, +1, limit FFh), `FFFFh`:
the only level with scripted wind (`SnowWind` grows over time; it pushes the player, see
physics-and-collision.md, and speeds up tile animation, see rendering.md). The bytes between the
two scripts (after 2D60's terminator) are an unreferenced copy of the 0Fh records. Corrected by the
supervisor from the table bytes (an earlier draft read 2D76 as starting with the terminator).

## 2. Containers

All level and backdrop files are SQZ: LZSS (header `B4 4C CD 21 ...`, 17-byte header, decoded size
`((b[0Eh] >> 2) << 16) | word[0Fh]`) for every level except `LEVEL8.SQZ`, which is the LZW container (4-byte
header `00 10 lo hi`, size = `b0<<16 | word[2]`, 9..12-bit MSB-first codes, 100h = clear, 101h = end).
`tools/content.py` decodes both and checks the declared size. Decoded sizes are exactly
`rows*256 + 512 + 128*N + 13A5h` (section 3) for all 16 levels (no trailing bytes) and exactly 32000 for
every `BACK?.SQZ`.

## 3. Layout of a decoded `LEVELn.SQZ`

Loaded at `LevelSegment:0` (offset 0 of a paragraph-aligned allocation). Offsets are file offsets.

| offset | size | content | destination |
|---|---|---|---|
| 0 | `rows*256` | tile map, 1 byte per cell, row-major, 256 columns (cell offset = `row*256 + col`) | `LevelSegment:0` (kept; modified at run time) |
| `M = rows*256` | 512 | `TileIndexTable`: 256 words, one per tile id | copied to ds:25CE (no label; read by `UploadSpriteTiles`) |
| `M+512` | `128*N` | `N` tile graphics, each 128 bytes = 4 planes x 32 bytes (plane 0..3; one plane = 16 rows x 2 bytes, 16x16 px, bit 7 = leftmost pixel) | tile cache slot of every tile whose index < 100h (section 4) |
| `B = M+512+128*N` | 13A5h (5029) | the state block (section 5) | copied to ds:7E5E..9202 |

`N` = number of `TileIndexTable` words below 100h. In all shipped files those words are exactly `0..N-1`, each
once, so file graphic `i` belongs to exactly one tile; graphic `i` lives at `M+512+128*i`. `LoadLevelTileSet`
uses `si = M+512 + 128*index` per tile, so the indices need not be ordered, but the block that follows is
located by `N*128` only (a duplicate index would still consume graphic space in the cursor `bp`).

## 4. Tilemap and tile graphics

* Map: 256 columns x `LevelMapRowsTable[level]` rows (12..173). A map cell is a *tile id* 0..255. Pixel
  coordinates of the game are `col*16`, `row*16`. Map rows/`MapRows` is the only height; there is no width
  field. Map offsets in all tables are `row<<8 | col`.
* Tile id -> graphic: `TileIndexTable[tile]` (word):
  * `< 0100h`: file graphic number (section 3).
  * `0100h .. FFFEh`: graphic `w-0100h` of the sprite bank `UNION.SQZ` (128 bytes each, same plane layout,
    graphic `g` at byte `128*g` of the decoded file). Several tile ids may share one graphic.
  * `FFFFh`: tile not used. **Quirk:** `UploadSpriteTiles` only skips `w < 100h` (`sub ax,100h; jb`), so FFFFh
    is treated as graphic FEFFh and the cache slot is filled from arbitrary memory (segment
    `TileSheetSegment + 0F7F8h` wrapping). No map cell uses such a tile (checked for all levels), so it is
    not observable, except that `ClassifyTileCache` classifies that junk (cannot overflow the mask buffer:
    264 masks fit before ds:4F0A, at most 256 are possible).
* Tile cache (VRAM, planar): slot `k` at VRAM `5E80h + 32*k` in each of the 4 planes (256 slots, 2000h bytes
  per plane, below the backdrop at 7E80h). `LoadLevelTileSet` fills the slots of file graphics, then
  `UploadSpriteTiles` the slots of UNION graphics.
* Transparency classes (`ClassifyTileCache`, run after both uploads): for each of the 256 slots the pixels equal
  to colour 0 are found (VGA colour compare, compare colour 0); `TileClassTable[tile]` =
  * `0` opaque: no pixel is colour 0;
  * `1` fully transparent: every pixel is colour 0;
  * `k >= 2` masked: otherwise; classes are numbered in tile-id order starting at 2 (`MixedTileCount` starts at
    1 and is pre-incremented); the 32-byte colour-0 mask (1 bit per pixel, 16 rows x 2 bytes, bit 7 =
    leftmost) is stored at ds:`2DF8 + 32*(k-2)`.
  `GridDirtyFlag` = 1 when any class 1 or masked tile exists; `PrevCameraCol` = AA55h (forces a redraw).
  The class depends only on the tile graphics, so a clean implementation computes it per graphic.
  `tools/content.py` reproduces the class of every file/UNION tile (`tile_class_counts_used`,
  `mixed_tiles_all`; verified equal to the oracle's `TileClassTable` for all file-resident tiles of all
  levels).
* Animated tiles (`BuildAnimatedTileTables`): tile ids whose `TileFlagsTable` bit 80h is set start a *triple*
  `(t, t+1, t+2)` of consecutive tile ids (the loop then skips both followers, so a follower's own 80h bit
  is never examined). Three 256-byte phase tables map a tile id to the id drawn in that phase:
  phase 0 (`AnimPhase0Table`, ds:6688) identity; phase 1 (`AnimPhase1Table`, ds:6788) `t->t+1, t+1->t+2,
  t+2->t`; phase 2 (`AnimPhase2Table`, ds:6888) `t->t+2, t+1->t, t+2->t+1`; all other tile ids map to
  themselves. `AnimTileFlags` (ds:6988) = 1 for **all three members** of a triple (the `word 0101h` store
  at `AnimTileFlagsTail` ds:6989 sets `t+1` and `t+2`; the oracle header comment saying only the first
  member is flagged is wrong), 0 elsewhere. `AnimVisibleFlag` = 1 when any triple exists. `AnimateTiles`
  advances `AnimRemapPtr` through 6688 -> 6788 -> 6888 -> (6988, wrapped back to 6688). A triple starting
  at tile id FEh writes its entries past the end of the table (the loop ends when `bx` reaches 100h; the
  table at +100h is the next phase table). Shipped files: levels with 80h-flagged tiles are listed in the
  `animated_tile_starts` field (levels 0,1,2,5).
* Foreground overlay tiles: tile ids with `TileFlagsTable` bit 40h are redrawn *over* sprites
  (`DrawForegroundOverSprites`) with graphic `TileForegroundGraphic[tile]` (word, 128-byte graphic number in
  `FRONT.SQZ`, drawn with colour 0 transparent). Only meaningful when bit 40h is set; for other tiles the word
  is whatever the editor left (values up to FFFDh occur). Levels with such tiles: 1, 2, 3, 8, 0Dh (14, 40, 14,
  29/30, 26 tile ids).

### 4.1 The three class tables and the property table

Indexed by tile id (xlat); copied from the state block (section 5). Values observed across all 16 files; the
handlers that consume them belong to the terrain/player specification.

| table (label, ds) | values | consumer |
|---|---|---|
| `SideTileClassTable` (7E5E) | 0, 1, 2 | `SideTileHandlers[class]` (0 = `SideTileWallImpactHandler`, 1 = `SideTileBlockStop`, 2 = `TriggerPlayerRespawn`); also bit 0 as "solid" in object code |
| `GroundTypeTable` (7F5E) | 0..6 | `GroundTileHandlers[type]`: 0 snap-or-fall (empty), 1 land, 2..4 land with reduced traction (`GroundTileLandTraction1..3`: MotionShift 1..3, slippery ground; not slopes: surface height comes from `TileSolidProps`), 5 release-land (drop-through), 6 `TriggerPlayerRespawn`; terrain entities treat 0 and 6 as non-solid |
| `TileFlagsTable` (805E) | bits: 0Fh ceiling handler index (`CeilingTileHandlers`; 0 none, 1 head bump, 2 respawn), 10h wall-impact solid, 20h dipping (bridge) tile, 40h foreground overlay, 80h animated-triple start. Values present: 00 01 02 20 40 41 50 80 | player, render |
| `TileSolidProps` (8E1D) | signed byte per tile (slope/height profile index used by player contact); 34 distinct values | player (`TileSolidProps + tile`, `cbw`) |

## 5. The state block (13A5h bytes)

`LoadLevel` copies it with a fixed sequence of `movs` from the file offset `B` to ds:7E5E (after first filling
7E5E..9202 with FFh, so every byte is overwritten). Offsets below are block offsets (`ds - 7E5E`).

| block off | ds | size | element | label (destination) |
|---|---|---|---|---|
| 0000 | 7E5E | 256 | byte per tile | `SideTileClassTable` |
| 0100 | 7F5E | 256 | byte per tile | `GroundTypeTable` |
| 0200 | 805E | 256 | byte per tile | `TileFlagsTable` |
| 0300 | 815E | 2 | word | `CameraBandTopRow` (5.1) |
| 0302 | 8160 | 2 | word | `LevelStartX` (pixels) |
| 0304 | 8162 | 2 | word | `LevelStartY` (pixels, bottom anchor) |
| 0306 | 8164 | 2 | word | `CameraRightLimitCol` (5.1) |
| 0308 | 8166 | 1 | byte | `LevelFlags` (5.1) |
| 0309 | 8167 | 512 | word per tile | `TileForegroundGraphic` |
| 0509 | 8367 | 20 x 7 | cave-trigger records (5.2) | no label (literal 8367h) |
| 0595 | 83F3 | 15 x 10 | proximity-trigger records (5.3) | no label (83F3h) |
| 062B | 8489 | 2048 | entity list, variable stride (5.4) | no label (8489h; `ENTITY_LIST`) |
| 0E2B | 8C89 | 2+2 | words | `SpriteBankA`, `SpriteBankB` (5.7) |
| 0E2F | 8C8D | 80 x 5 | cell-change (secret tile) records (5.5) | no label (8C8Dh) |
| 0FBF | 8E1D | 256 | byte per tile | `TileSolidProps` |
| 10BF | 8F1D | 70 x 7 | effect-source records (5.6) | no label (8F1Dh) |
| 12A9 | 9107 | 16 x 15 | terrain-entity records (5.8) | no label (9107h) |
| 1399 | 91F7 | 12 | boss block (5.9) | `BossMinX`, `BossMaxX`, `BossLevelFactor`, `BossEnergy`, `BossState`, `BossX`, `BossY` |

The copy order (words/bytes) in `LoadLevel` is 180h words, 4 words, 1 byte, 100h words, 46h words, 4Bh words,
400h words, 2 words, 190h bytes, 100h bytes, 1EAh bytes, F0h bytes, 2 words, 4 words (= 5029 bytes); the
pre2_port copy length 13A7h is two bytes too long (see ledger).

Everything from 815E (offset 0300) to 9202 (10A5h bytes) is also the *reset template*: `LoadLevel` copies
815E..9202 to 9203..A2A7 after the load-time fix-ups (section 7) and `ResetLevelState` copies it back
(level start, checkpoint restart, level exit). The three tile tables at 7E5E..815D are never reset.

### 5.1 Header words and flags

* `CameraBandTopRow` (815E): a map row index. The vertical camera follow (`UpdateVerticalCamera`) scrolls up
  when the player is above row `CameraBandTopRow+0Bh` and the camera row is more than `CameraBandTopRow+1`,
  and refuses to scroll down while the camera row is at/above it: it is the *upper rest/limit row of the
  camera band*. Values 38, 93, 93, 46, 124, 113, 124, 82, 3, 180, 93, 93, 93, 9, 180, 124 (levels 0..0Fh).
  Levels 2 and 4's values do not follow `rows-11` (copied/unchanged editor values); levels 9 and 0Eh (180)
  exceed their row count, which disables the up branch. Treat as plain data.
* `LevelStartX/Y`: pixel position of the player at level start (`ResetRenderSlots`, and initial
  `CheckpointX/Y`; `LoadLevel` copies them to `CheckpointX/CheckpointY`). Values per level in section 10.
* `CameraRightLimitCol` (815E+6): in practice the *right* scroll limit in tile columns: `ScrollViewRight` stops the
  camera at column `CameraRightLimitCol` when the player's column minus 20 does not exceed it, otherwise at EC
  (236); the player's X is also clamped below `(CameraRightLimitCol+20)*16`. Default EC (= 256-20); values:
  236 for most levels; 108 (level 1), 46 (level 5), 0 (levels 9 and 0Eh), 140 (levels 0Ah, 0Bh).
  `TryCaveTrigger` temporarily sets it to EC while it scrolls.
* `LevelFlags` (8166): bit 0 selects the vertical dead zone variant (levels 1, 2, 4, 6, 0Ah..0Ch, 0Fh) and
  also suppresses the hard-landing bounce (`LandPlayerOnGround`: no PlayerVelY = -20h); bit 1 and bit 2 are set
  on level 5 and 9 (value 6): bit 1 disables the horizontal camera follow (`UpdateCameraScroll`), the
  look-around camera pan (`UpdatePlayerStateIdle`) and the level-entry pan (`EnterLevelView`); bit 2 forces a
  downward scroll while `CameraFixedStep` = 0 and makes the player out of range (death) when
  PlayerY < CameraRow*16 (`UpdatePlayerCollision`); bits 1|2 are cleared by the level-5 cave trigger; `UpdateObjects` runs the level-5 sequence only while
  `LevelFlags & FEh` is 0. Values: 00 or 01 (levels 0..4, 6..8, 0Ah..0Fh) and 06 (levels 5, 9).

### 5.2 Cave triggers (20 x 7 bytes at 8367)

Record: `+0` word source tile (`GetPlayerTile` packing: low byte = column, high byte = row, tile = pixel>>4),
`+2` word camera target (low byte = column, high byte = row of the camera top-left), `+4` word destination
(low byte = column, high byte = row; player X/Y = `byte*16`), `+6` byte value stored into `ScrollFollowGate`.
A record is unused when the source word is FFFFh. `TryCaveTrigger` scans slot 0..19 and takes the *first*
match; shipped files fill the table from the high slots (the unused FFFFh records are slots 0..n). Counts per
level: 0:8, 1:7, 2:2, 4:3, 5:1, 6:8 (identical to level 0's eight records, copied), 7:4, 8:4, 0Dh:7; 3 and
the bonus levels have none. Quirk: the trigger only fires when `LandingBlockTimer` != 0 and
`PlayerAltModeFlag` == 0.

### 5.3 Proximity triggers (15 x 10 bytes at 83F3)

Record: `+0` word map offset of the block's reference cell (FFFFh = unused record), `+2` byte columns,
`+3` byte rows, `+4` word state/trigger tile (file value = packed trigger tile `row<<8|col`; runtime FFFFh
idle, FFFEh fired), `+6` word pristine-bank cursor (file FFFFh; see below), `+8` byte step count, `+9` byte
(0 in all files; not read). `UpdateProximityTriggers` fires a trigger when `(player_tile - trigger) mod 65536`
is within 0..8 (packed 16-bit arithmetic: the player column is 0..8 tiles to the right of the trigger column in
the same row, wrapping rows when columns overflow); on every 4th frame (`SpritePassCounter & 3 == 0`) a fired trigger
slides its `rows` x `cols` block up by one row (rows copied from the cell below), writes the next pristine row
from the bank into the vacated bottom row, moves the origin up a row, decrements the step count and goes idle at
0. Shipped: level 8 has 4 triggers (slots 11..14), level 0Dh 3 (slots 12..14).
`SavePristineTriggerRows` saves, for each used record, the rectangle starting `+8` rows above `+0` with
`cols` columns and `rows+steps` rows into the *pristine bank* at `NextFreeSegment:0` (record = word map
offset, byte rows, byte columns, then the cells row-major; the list ends with a word FFFFh) and writes the
offset of the *last saved row* into `+6`. `RestoreSceneryMap` re-applies the whole bank to the map.
**Quirk (observed in the oracle):** the snapshot 815E->9203 is taken *before* `SavePristineTriggerRows`
and `LevelStart` runs `ResetLevelState` right after `LoadLevel`, so the live `+6` cursor is reset to FFFFh at
level start (checked by running `LoadLevel` then `ResetLevelState` on levels 8 and 0Dh: `+6` = 26h/68h/94h/BEh
after `LoadLevel`, FFFFh after the reset). `UpdateProximityTriggers` then reads the bank at `NextFreeSegment:FFFF`
(wrapping to offset 0, 1, ...) and steps backwards from there: see proximity-trap-residue.md. The bank itself is
at `LevelSegment + 16*MapRows + 7D1h`: `LoadLevel`'s wrong-segment push/pop around the BACK load keeps the
BACK allocation.

### 5.4 Entity list (8489, up to 2048 bytes)

Variable-stride records, terminated by a large stride byte (the file uses FFh; stride 0 would loop
forever): `UpdateObjects` stops at a stride >= 32h, `RebaseEntitySpriteRefs` only at a stride > 32h (no shipped
record has stride 32h). Walked by `RebaseEntitySpriteRefs` (load) and `UpdateObjects` (runtime). Common header (offsets
within the record; layout names in `include/RECORDS.INC`):

| off | size | field | note |
|---|---|---|---|
| 0 | 1 | stride (record length) | determined by the kind in every shipped record, table below |
| 1 | 1 | kind | bits 0..6 handler index; bit 7 = expert-only (`UpdateObjects` skips it in beginner mode) |
| 2 | 2 | sprite word (`ENT_SPRITE`) | child frame; FFFFh = retired; rebased at load (5.7) |
| 4 | 1 | flags (`ENT_FLAGS`) | runtime bit set (01 fall, 02 keep, 04 busy, 08 terrain); file values 00/01/03/08 (08 only on kind 9 records of levels 6 and 8); the spawners OR in the per-kind runtime flags |
| 5 | 1 | hit points: copied by the spawners to the child's +0Fh (`RS_AUX`); weapon damage subtracts from it (entities.md 9) | |
| 6 | 1 | timer period (`ENT_PERIOD`) | |
| 7 | 1 | timer (`ENT_TIMER`) | file value 0 or FFh |
| 8 | 1 | score class of a kill: `DestroyObjectWithDebris` shows popup frame cbw(+8) + 4Ah, which adds BonusPointTable[+8] (entities.md 9) | |
| 9 | 2 | X pixel (`ENT_BOX`) | |
| 0Bh | 2 | Y pixel | |
| 0Dh.. | stride-0Dh | per-kind parameters (`ENT_PARAM`) | kinds in the table below |

Kind -> stride in the shipped data (all records of a kind have the same stride): 0:13, 1:13, 2:15, 3:14, 4:17,
5:16, 6:21, 7:15, 8:17, 9:19, 10:14, 11:16, 12:15. Entity counts and kinds per level: section 10. Byte-level
interpretation of kinds is in the entity specification; `tools/content.py --full` prints every record (raw bytes
and the parsed header).

### 5.5 Cell-change (secret tile) records (80 x 5 bytes at 8C8D)

Record: `+0` byte camouflage tile, `+1` byte saved tile, `+2` byte timer/flags (80h armed countdown, 40h burst
class; consumed by `TickCellChangeTimer`), `+3` word map offset (`row<<8|col`; FFFFh = unused record). The
shipped files hold the *true* tile in the map and in `+1`. `ApplySecretTilePatches` (load, after the sprite
rebase, before the snapshot) writes `+0` into the map cell and stores the previous cell into `+1`, and adds the
number of used records to `SecretCellTotal`; a shot on the cell (`TriggerCellChangeGroup`) later restores `+1` into the map, sets the record's `+3` to FFFFh
(consumed), increments `SecretCellsRevealed` (secrets found; denominator `SecretCellTotal`) and cascades to records within
one column and one row. Unused records may carry junk in `+0..+2` (levels 0 and 6 do). Used-record counts: level
0:48, 1:9, 2:45, 3:46, 4:6, 6:45, 7:65, 8:77, 0Dh:2, all others 0. Across a checkpoint restart the map is not
rolled back: `RestartFromCheckpoint` notes which records were already consumed (`+3` = FFFFh) before
`ResetLevelState` restores the template and sets those `+3` back to FFFFh, so revealed secrets stay revealed.

### 5.6 Effect sources (70 x 7 bytes at 8F1D)

Record: `+0` word X pixel, `+2` word Y pixel (the level's pick-ups, checkpoints, warps/exits, hazards and scenery
sprites), `+4` word frame (`FFFFh` = unused; bits 0..12 sprite number, 2000h/4000h/8000h drawn/flash/mirror flags
of the render-slot frame word), `+6` byte vertical sway phase (runtime: -3..3: `BuildEffectDrawList` sets it to cbw(+6) + 1 on even
`SpritePassCounter` frames, wrapping 4 -> -3, and adds it to `+2`, so every source inside the window bobs; file
value 0 in all 771 shipped sources). A source with
a frame inside the camera window is copied each frame into the ambient draw list by `BuildEffectDrawList`.
The "type/code" used by `ProcessPlayerContacts` is `(frame & 1FFFh) - 35h`; `tools/content.py` prints it
(`code`) with a category derived from the dispatch chain of `ProcessPlayerContacts` (`effect_category`:
energy_bit 00..14h, bonus_letter 27h..2Bh (via the 15h..2Ch range), key_item 2Dh..32h, bounce_item 39h..40h
(frames 6Eh..75h), alt_mode 41h..4Ah, item 4Bh..A6h (frames 80h..DBh), checkpoint E4h, warp 102h, exit E2h,
and so on; names are neutral labels of the dispatch ranges, not proved gameplay names).
Counts per level: section 10; there are up to 70, level 4 uses all 70.

### 5.7 Sprite banks (8C89, 2 words)

`SpriteBankA`, `SpriteBankB`: the sprite numbering of the file versus the engine's. `RebaseEntitySpriteRefs`
(skipped entirely when A = FFFFh) rewrites each entity's sprite word: `ref >= B -> ref - B + 138h`;
`A <= ref < B -> ref - A + 35h`; `ref < A` unchanged; FFFFh skipped; then A := 35h, B := 138h.
`ScrollEffectSources` applies only the A part, `frame - A + 35h`, to the effect-source frame words (`+4`) and
terrain-entity frame words (`+4`) (the oracle comment calls the word "X"; it is the frame). Shipped files: A = 35h in
all levels; B = 138h except level 5 (B = 137h) and level 6 (B = 135h). In levels 5 and 6 every entity sprite
word (32 and 53 records) is therefore shifted up by 1 and 3 respectively; no effect-source frame in any level
is at or above B, so effect sources are never shifted. The values are normal data to reproduce exactly (they
change which sprite a kind uses).

### 5.8 Terrain entities (16 x 15 bytes at 9107)

Record: `+0` word X, `+2` word Y (pixels), `+4` word frame (FFFFh = unused), `+6` byte flags (low 3 bits direction
0..7 for non-falling kinds; low nibble 8 = falling kind; bit 40h set/cleared at run time), then kind-specific
bytes (raw dump from the tool): directional kind: `+7` byte target speed, `+0Ah` word path length, `+0Ch`
word path counter, `+0Eh` byte current speed (the reversal negates the word at `+7..+8`); falling kind: `+7`
byte fall speed (1/16 px), `+9` byte ride-delay reload, `+0Ah` byte state (0 rest/rise, 1 fall, 2 landed),
`+0Bh` word displacement below the rest Y (pixels), `+0Dh` byte ride/landed countdown (entities.md 11). Consumer: `UpdateTerrainEntities`, `TryLandOnTerrainEntity`
(`c/level.c`). Counts: section 10. Note `ScrollEffectSources` shifts these frame words too.

### 5.9 Boss block (91F7, 12 bytes)

`BossMinX` (min X of the boss, signed), `BossMaxX` (max X), `BossLevelFactor` (boss reach/difficulty: contact
damage `4 - v`, attack distance `50h*v`), `BossEnergy` word, `BossState` byte (FFh = no boss), `BossX`, `BossY`
words (pixels). Only levels 2 (energy 100, X 3184..4048, start 3616,736, `BossLevelFactor` 2) and 8 (energy 50, X
1664..2240, start 2160,256, `BossLevelFactor` 3) have state 0 (active); every other level has state FFh and
editor residue in the other fields (level 3 has `BossLevelFactor` = 128, energy 16406; levels 1, 0Ah..0Ch have
energy FFFFh).

## 6. Backdrops

`BACKn.SQZ` decodes to 32000 bytes = 4 planes x 8000 bytes (plane order 0..3 = map mask 1, 2, 4, 8; each
plane = 200 rows x 40 bytes, 320 px wide, 16 colours, bit 7 = leftmost). `LoadLevel` copies plane `p` to VRAM
7E80h in plane `p`. The backdrop is static; `ScrollViewX` and `RestoreTileBackdrop` composite it behind
transparent / masked tiles with the screen-fixed alignment. Mapping level -> file in section 1; the file used
by several levels is identical (6 files for 16 levels: BACK0 for 0, 1, 2, 9, 0Eh; BACK1 for 3, 4, 5; BACK2 for
6, 0Fh; BACK3 for 7, 8; BACK4 for 0Ah..0Ch; BACK5 for 0Dh).

## 7. The load pipeline (`LoadLevel`, in order)

Input `AL` = level. Ordering constraints are marked **(order)**.

1. `CurrentLevel := AL`. Totals: for `AL <= 0Ah` set `LevelItemTotal`, `SecretCellTotal`, `LevelItemsCollected`,
   `SecretCellsRevealed` to 0; for `AL > 0Ah` only *halve* `LevelItemTotal` and `SecretCellTotal` (they carry the
   parent level's doubled totals; the progress counters 2A76/2A7A are kept). Quirk (equality): level 0Ah
   itself falls in the "zero" branch (`ja 0Ah`), while 0Bh and 0Ch inherit.
2. `LevelFileChar := '1'+level (+7 above '9')`; `BackFileChar := BackFileCharTable[level]`.
3. Fill 7E5E..9202 with FFh and 40Bh render-slot words from 4F1Ch (`stosw` of AX: AL=FFh, AH = the caller's AH).
4. `LoadSqzFile("LEVELn.SQZ")` -> `LevelSegment`; `LoadLevelTileSet`: `MapRows`, `NextFreeSegment = LevelSegment +
   rows*16` (the segment of the tile index table, the "variant block"), `TileIndexTable` (25CE), cache slots of
   file graphics; returns the offset after the used graphics.
5. Copy the state block (section 5) to 7E5E.. **(order)** before anything reads the tile tables.
6. Memory trick (not game-visible): the first 64 KB of the level segment is stashed through VRAM 9DC0h (4 map
   masks), `UNION.SQZ` (resource slot 7) is decoded *over the level segment* (`NextFreeSegment` temporarily =
   `LevelSegment`), `UploadSpriteTiles` fills the cache slots of UNION graphics, then the stash is copied back
   (net effect: the level segment is unchanged). The stash and copy-back index one running pointer through the
   four planes (wrapping at 64 KB): a native port should simply keep the level data.
7. `LoadSqzFile("BACKn.SQZ")` -> VRAM 7E80h four planes (section 6). `NextFreeSegment` keeps the BACK allocation
   (the saved word is restored through the wrong segment: harmless).
8. `BuildAnimatedTileTables`, `ClassifyTileCache` **(order: after both tile uploads and step 5, which supplies the
   80h flags)**; `ScriptPointer := LevelScriptTable[level]`, `ScriptFrameCounter := 0`; `CheckpointX/Y :=
   LevelStartX/Y`.
9. `ScrollEffectSources`, `RebaseEntitySpriteRefs` (5.7), `ApplySecretTilePatches` (5.5), `BuildDecorList`
   (7.1). **(order)** The snapshot 815E..9202 -> 9203 follows, so it contains the rebased sprite words, the
   saved secret tiles (`+1` already written) and the password digits.
10. `SavePristineTriggerRows` (5.3), after the snapshot **(order, see quirk in 5.3)**. Then
    `LevelItemTotal += number of effect sources whose raw frame word is in 6Eh..75h or 80h..DBh` (the
    collectible pick-ups: categories item and bounce_item; the name "decor" is historical). Levels 0..9 whose
    `WarpLevelTable` entry is not FFh double `LevelItemTotal` and `SecretCellTotal`. `SecretCellTotal` has
    already received the used cell-change count (`ApplySecretTilePatches`).

The caller (`LevelStart`, `c/game.c`) then runs `SetLevelPalette`, `ResetLevelState` (restores the 10A5h template,
so the live trigger cursors become FFFFh again), `ResetRenderSlots`, `EnterLevelView`.

### 7.1 Password digit sprites (`BuildDecorList`)

Effect sources whose frame (`& 1FFFh`) is 11Bh..12Ah are the 16 hex-digit glyph sprites that display the level
password. They must come in groups of four (anything else, including zero sources, disables the routine). The
sources are ordered by ascending X (bubble sort on the X word of the pointed records, equal X keep order); each
group of four is assigned the digits of `ComputePasswordCode(level (+0Ah when `ExpertMode` = expert))`: the
leftmost source of every group gets the top nibble. Written as frame `11Bh + nibble`. The 4 (levels 0..7) or 8
(level 8) sources per level are in `password_digit_sources`; bonus levels have none. The code depends on a
machine-dependent seed (see the password specification).

## 8. Order / lifetime summary

| data | written | lifetime |
|---|---|---|
| map (`LevelSegment`) | load; patched by secret tiles; trigger blocks | per level; not rolled back except the trigger rows (bank) |
| tile tables 7E5E..815D, `TileForegroundGraphic`, `TileSolidProps`... | block copy | per level; `TileSolidProps` is inside the reset template range, the three tile tables are not |
| 815E..9202 | block copy; `ResetLevelState` rewrites it from 9203 | reset template = after steps 7..9 |
| `TileIndexTable`, cache, `TileClassTable`, masks, anim phase tables | steps 4..8 | per level |

## 9. Uncertainty

See `evidence/SC-LEVEL.md` (Open section). The entity kinds' parameter bytes, effect-source code names,
`TileSolidProps` values and flag bit meanings are cross-referenced, not defined here.

## 10. Per-level inventory (from `tools/content.py`)

Counts of used records (entities = stride records; collectibles = `LevelItemTotal` rule; cell = secret-tile
records; eff = effect sources; terr = terrain entities).

| L | file | back | rows | file gfx | UNION refs | ent | cave | prox | cell | eff | coll | terr | exit/warp/chk | boss |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 00 | LEVEL1 | BACK0 | 49 | 29 | 182 | 16 | 8 | 0 | 48 | 65 | 37 | 3 | 0/0/2 | - |
| 01 | LEVEL2 | BACK0 | 104 | 88 | 150 | 41 | 7 | 0 | 9 | 68 | 29 | 9 | 0/1/2 | - |
| 02 | LEVEL3 | BACK0 | 49 | 108 | 124 | 36 | 2 | 0 | 45 | 68 | 41 | 5 | 0/1/2 | E 100 |
| 03 | LEVEL4 | BACK1 | 45 | 192 | 24 | 16 | 0 | 0 | 46 | 58 | 29 | 7 | 0/1/1 | - |
| 04 | LEVEL5 | BACK1 | 128 | 183 | 22 | 49 | 3 | 0 | 6 | 70 | 32 | 1 | 0/0/6 | - |
| 05 | LEVEL6 | BACK1 | 128 | 173 | 13 | 32 | 1 | 0 | 0 | 8 | 0 | 2 | 0/0/1 | - |
| 06 | LEVEL7 | BACK2 | 128 | 34 | 214 | 53 | 8 | 0 | 45 | 64 | 30 | 14 | 2/0/4 | - |
| 07 | LEVEL8 | BACK3 | 86 | 244 | 2 | 37 | 4 | 0 | 65 | 51 | 37 | 4 | 0/0/2 | - |
| 08 | LEVEL9 | BACK3 | 110 | 175 | 54 | 58 | 4 | 4 | 77 | 66 | 23 | 13 | 0/0/5 | E 50 |
| 09 | LEVELA | BACK0 | 12 | 197 | 24 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0/0/0 | - |
| 0A | LEVELB | BACK4 | 24 | 6 | 72 | 0 | 0 | 0 | 0 | 55 | 52 | 0 | 0/3/0 | - |
| 0B | LEVELC | BACK4 | 51 | 3 | 53 | 0 | 0 | 0 | 0 | 41 | 39 | 0 | 0/1/0 | - |
| 0C | LEVELD | BACK4 | 51 | 0 | 52 | 0 | 0 | 0 | 0 | 28 | 24 | 0 | 0/2/0 | - |
| 0D | LEVELE | BACK5 | 38 | 176 | 8 | 10 | 7 | 3 | 2 | 46 | 40 | 0 | 1/0/0 | - |
| 0E | LEVELF | BACK0 | 173 | 37 | 51 | 0 | 0 | 0 | 0 | 32 | 26 | 1 | 0/0/0 | - |
| 0F | LEVELG | BACK2 | 84 | 0 | 220 | 0 | 0 | 0 | 0 | 50 | 31 | 1 | 2/0/0 | - |

Level start (X, Y px): 00 (42,672), 01 (52,144), 02 (28,672), 03 (27,224), 04 (42,1712), 05 (158,83),
06 (34,668), 07 (1860,134), 08 (35,880), 09 (24,176), 0A (53,192), 0B (533,144), 0C (31,481), 0D (27,292),
0E (49,48), 0F (26,656). The `exit` column counts effect sources of code E2h only; many levels end through
other objects (E1h pairs, the key, the boss drop; see the exit/warp specification).
