# Proximity traps: what the shipped game writes into the map (residue)

Scope: the 7 proximity triggers ("rising blocks") of level 8 (LEVEL9.SQZ, slots 11..14) and level 0Dh
(LEVELE.SQZ, slots 12..14), the only levels with such records. Record layout and the intended mechanism:
triggers.md section 3, level-format.md 5.3. This file settles what the original actually writes into the
vacated rows. "Rel X" = linear address relative to `LevelSegment * 16`. Reference configuration = the
native one (no EMS/XMS, 640 KiB, Sound Blaster); see section 6 for others.

## 1. Answer

- The bank cursor `+6` is always FFFFh when a trap fires, so the vacated rows are not filled from the
  saved rows. Step 1 reads bank offsets FFFFh, 0, 1, ... The bytes at offset 0 onwards are the header of
  the first bank record. Later steps read FFFFh - k*width onwards, which is memory 64 KiB above the bank.
- **Level 0Dh: deterministic.** The memory read is the UNION.SQZ compressed input buffer that
  `LoadLevel` itself left behind: file bytes 92FCh..9310h, plus the first bank header bytes 3Ah 0Fh 0Ah.
  The same bytes appear on every path into the level.
- **Level 8: not determined by the program or the data files.** The read region (rel 1EAF7h..1EB0Fh) is
  above everything the game ever writes on the normal paths. It holds whatever was in DOS memory before
  PRE2 ran. The C translation and the native runtime read zeros there (tile 0). Only the first-bank-header
  bytes (5Bh 07h 12h) are deterministic.
- **Reimplementation:** section 7 is the decided, normative rule: explicit fill tables, no memory model.
- The effect is visible in both levels: the cells under the risen block show garbage or tile 0 instead of
  their own original tiles, and their collision changes. A respawn restores the map correctly and
  re-arms the trap, which then produces the same residue again.

## 2. Mechanism (instruction level)

1. `LoadLevel`: `LoadLevelTileSet` sets `NextFreeSegment = LevelSegment + 16*MapRows`, just after the
   map. The backdrop load is bracketed by `push word ptr ds:[2875h]` / `pop word ptr ds:[2875h]`, but DS
   is wrong at both ends (**wrong segment**):
   - At the push, DS = A000h, so it saves the VRAM word A000:2875h.
   - At the pop, DS = the BACK segment, so it stores that word into the decoded backdrop at offset 2875h.

   `NextFreeSegment` therefore keeps the BACK allocation (7D1h paragraphs). The bank is at
   `B = LevelSegment + 16*MapRows + 7D1h`, which is the start of the BACK.SQZ LZSS input buffer.
   c/render.c says the same. Oracle run: level 8 B = LevelSegment + EB1h; level 0Dh
   B = LevelSegment + A31h.
2. `LoadLevel` copies the 10A5h-byte template (815Eh -> 9203h). After that, `SavePristineTriggerRows` writes
   the bank at B:0000 and writes each live record's `+6` cursor (oracle level 8: 26h/68h/94h/BEh;
   level 0Dh: 28h/54h/90h).
3. `LevelStart` runs `ResetLevelState` right after `LoadLevel` (9203h -> 815Eh), so `+6` goes back to the
   file value FFFFh. Every checkpoint respawn does the same (`RestartFromCheckpoint`). The template never
   holds the real cursor.
4. `UpdateProximityTriggers`:
   - Firing: an armed record fires when `(player cell - trigger) mod 10000h <= 8` (unsigned).
   - Shake: while rising, `ShakeMagnitude = 7` every frame.
   - Step timing: one step when `SpritePassCounter & 3 == 0`.
   - Shift: the w x h block is copied one row up, with `RedrawTileIfVisible` per cell, and `+0 -= 100h`.
   - Fill: the vacated row (the old bottom row) gets `w` bytes read at `ds = [2875h]`, `bx = +6, +6+1, ...`.
     `inc bx` is 16-bit, so the offset **wraps** inside the segment.
   - Cursor: `+6 -= w`, `+8 -= 1`, and the record goes idle (+4 = FFFFh) at 0.

   Step k (1-based) writes original row `top + h - k` from offsets `(FFFFh - (k-1)*w + j) mod 10000h`,
   for j = 0..w-1.
5. Intended behaviour (cursor kept): step k reads the saved copy of the same original row. Every vacated
   cell keeps its original tile, and the block appears copied `steps` rows up over its own lower rows.
   The oracle confirms this with `+6` patched back: the only changed cells are the rows the block moves
   into (triggers.md's "in reverse order" wording is imprecise; see the ledger).

`NextFreeSegment` does not change between `LoadLevel` and the trap. `ActivateResourceSlot` adds 80h and
subtracts it again, and no other routine writes it during play. The respawn path loads nothing.

## 3. Memory read, per level (reference configuration)

`LevelSegment = SceneHeapBase` on every path into both levels: `LevelRestart` resets `NextFreeSegment`,
the world map and music loads restore it, and `LoadSqzFile(LEVELn)` takes it. The writes are listed in
order, relative to LevelSegment (decoded paragraphs and compressed sizes from the file headers; the LZSS
input buffer starts right after the decoded allocation and holds the file from offset 11h):

| Write (last writer wins) | Rel range |
|---|---|
| LEVEL file decoded, then its input | 0 .. at most 16BCCh (LEVEL5) |
| UNION.SQZ decoded over the level (slot 7, pinned, disk) | 0 .. 11010h |
| UNION.SQZ input buffer (file 11h..B0D7h) | **11010h .. 1C0D7h** |
| level map restored from the VRAM stash | 0 .. FFFFh only |
| BACK decoded at 16*MapRows; BACK input from B | B input end: level 8 13620h, level 0Dh D843h |
| bank at B:0 | 0C2h bytes (level 8), 96h bytes (level 0Dh) |

| | Level 8 | Level 0Dh |
|---|---|---|
| MapRows, backdrop | 6Eh, BACK3 | 26h, BACK5 |
| B - LevelSegment | EB1h | A31h |
| Bytes read by the traps (B:FFE7..FFFF / B:FFEB..FFFF) | rel 1EAF7h..1EB0Fh | rel 1A2FBh..1A30Fh |
| Covered by | nothing on the normal paths | UNION.SQZ input: file offset = B-offset - 6CEFh, so B:FFFF = file 9310h |
| B:0000..0002 (first bank record header) | 5Bh 07h 12h (slot 11: word 075Bh, rows 12h) | 3Ah 0Fh 0Ah (slot 12: word 0F3Ah, rows 0Ah) |
| Linear address in the native runtime (S = 7BF4h, derived) | 9AA37h..9AA4Fh | 9623Bh..9624Fh |

The oracle confirms this: original `LoadLevel` plus `ResetLevelState`, then `UpdateProximityTriggers` driven
to the end. B:FF00..FFFF equals UNION.SQZ[9211h..9310h] for level 0Dh, and is untouched for level 8.

**Writers checked for level 8's region** (furthest reach, rel LevelSegment):

| Writer | Furthest reach | Reaches 1EAF7h? |
|---|---|---|
| any `LoadLevel` | 1C0D7h | no |
| MAP.SQZ (world map) | 18718h | no |
| TRKs paged at SceneHeapBase+80h before `LoadLevel` (front-end PRESENTA is the largest) | 1BF46h | no |
| front-end, castle, ending and intro pictures (MENU, CASTLE/PRE2 LZW work areas, LEVELH) | 1B1B0h or less | no |
| GAMEOVER.SQZ at the bank (worst: level 0Eh) | 1D048h | no |
| level-8 boss music (`SetGaugeSprites` -> MONSTER.TRK at B+80h) | ends at B:FEADh (oracle-checked) | no |
| BRAVO.TRK at any level exit | 1E220h | no |
| bonus-room returns | below 19520h | no |
| **BOULA.TRK from a level-0Eh game over entered through `RespawnPath` with EndSignal != 0** (NextFreeSegment still the bank) | 1FDF9h | yes |

The last row is a rare path; after it, level 8 would read BOULA.TRK compressed bytes. On all other paths
the region is never written by PRE2.

## 4. What the traps write

Each step's row is listed bottom-up: step 1 is the old bottom row of the block's rectangle. `M` = byte
of the level-8 region (0 in the native runtime, unknown in DOS).

**Level 0Dh** (all three traps: width 4, cursor FFFFh). Slots 12 and 13 use steps 1..4; slot 14 uses 1..6:

| Step | Bytes (tiles) | Source |
|---|---|---|
| 1 | B8 3A 0F 0A | UNION.SQZ[9310h], bank header |
| 2 | D3 92 6F 70 | UNION.SQZ[930Ch..930Fh] |
| 3 | 66 34 36 64 | [9308h..930Bh] |
| 4 | DC BC 33 74 | [9304h..9307h] |
| 5 | D3 1F A6 9C | [9300h..9303h] |
| 6 | DF E3 0D 9E | [92FCh..92FFh] |

Where each trap writes (map row, col in hex) and what should be there:

| Slot | Block -> after | Garbage rows | Intended rows (original, bottom-up) |
|---|---|---|---|
| 12 | 133Ah -> 0F3Ah | rows 18h..15h, cols 3Ah..3Dh | 2C 05 06 07 / DB 19 1A C4 / 04 05 06 07 / 18 19 1A 1B |
| 13 | 132Ch -> 0F2Ch | rows 18h..15h, cols 2Ch..2Fh | same as slot 12 |
| 14 | 13B0h -> 0DB0h | rows 1Ah..15h, cols B0h..B3h | 2C 05 06 07 / DB 19 1A C4 / 2C 05 06 07 / 18 19 1A 1B / 04 05 06 07 / 18 19 1A 1B |

Consequences in level 0Dh:

- **Collision.** The intended cells form a solid pillar body: 18h, 04h are SideTileClass 1; 19h..1Bh,
  07h, DBh, C4h are ground 1 and side 1. Most of the garbage is empty space (ground 0, side 0). The
  exceptions are BCh, 0Ah, 9Ch (ground 1 = land; BCh and 9Ch also TileFlags 01h ceiling bump) and DFh
  (ground 1, side 1). The lower part of each pillar therefore becomes a passable patchwork with stray
  ledges.
- **Drawing.** B8h and A6h are foreground-overlay tiles (TileFlags 40h).
- **Junk-slot tiles.** 64h, 66h, 6Fh, 70h, 74h and D3h have TileIndexTable FFFFh. Their cache graphic
  is the stray one `UploadSpriteTiles` builds: 128 bytes read at segment `(LevelSegment + F7F8h) mod
  10000h`, 808h paragraphs below SceneHeapBase, in the sprite-sheet allocation. These tiles are drawn
  only because of this residue.

**Level 8** (cursor FFFFh). Slots 11, 13 and 14 are 2 wide; slot 12 is 4 wide:

| Slot | Block -> after | Garbage cells |
|---|---|---|
| 11 | 0F5Bh -> 075Bh | rows 18h..11h, cols 5Bh..5Ch. Step 1 = [M, 5Bh], steps 2..8 = 2 bytes of M each |
| 12 | 124Ah -> 0B4Ah | rows 1Ah..14h, cols 4Ah..4Dh. Step 1 = [M, 5Bh, 07h, 12h], steps 2..7 = M |
| 13 | 0F2Dh -> 062Dh | rows 18h..10h, cols 2Dh..2Eh. Step 1 = [M, 5Bh], steps 2..9 = M |
| 14 | 0F25h -> 0625h | rows 18h..10h, cols 25h..26h; same bytes as slot 13 (slots 13 and 14 share the trigger cell 0929h) |

In the native runtime, M = 0, which is tile 00h: opaque UNION graphic 1, ground 0, side 0, flags 0.
- Garbage vs intended: the intended rows include 38h/09h (ground 6, side 2, `TriggerPlayerRespawn`
  hazards). The zero residue replaces them with empty tile 0.
- 5Bh is an opaque, passable file tile. 07h is passable with TileFlags 01h (ceiling bump).
- 12h has no graphic, so it shows the stray junk-slot graphic (as above).

## 5. Paths

| Path into the trap | Level 0Dh | Level 8 (reference configuration) |
|---|---|---|
| New game by password / front end | same bytes | M = memory before PRE2 |
| Continuing (level 2 exit -> 0Ch -> 0Dh; level 7 -> map -> 8) | same | same M (BRAVO.TRK of the previous exit does not reach) |
| After a checkpoint respawn | same (the map is restored, the trap re-arms) | same |
| After the boss music started (level 8) | - | same (MONSTER.TRK ends at B:FEADh) |
| After a bonus-room return | - | same |
| Attract demo (no music loads) | same | same |
| A previous game that ended in level 0Eh through RespawnPath -> GameOverPath | same | M = BOULA.TRK input bytes |

## 6. Other configurations (not the reference)

- **EMS present** (an EMM driver; DOSBox's default `ems=true`). `InitResourceMemory` puts the resources
  in EMS. UNION, MAP and the TRKs are then decoded from EMS pages with no conventional input buffer.
  Static reasoning: level 0Dh's region is then also not written on the normal paths, so it falls back to
  pre-existing memory, like level 8. Not run.
- **XMS.** Needs the game to start from drive A: or B:, so in practice it is the same as the native
  configuration.
- **Load address and memory.** In DOS the absolute address depends on the load segment. If SceneHeapBase
  is above about 814Fh, level 8's read crosses A0000h into the VGA window. In the native runtime it does
  not.

## 7. Normative rule for a reimplementation (decided)

**Decision:** policy (a). A reimplementation reproduces the C reference runtime's trap fill exactly,
using the explicit rule and tables of this section. It does not model DOS memory, segments, the
wrong-segment push/pop, the LZSS input buffers, EMS or the load address. Everything below is stated
in map cells and tile ids only.

### 7.1 Four kinds of behaviour

| Kind | What belongs to it | Status for a reimplementation |
|---|---|---|
| **A. Determined by the original program and its data** (any machine) | the arming test; the shake; the step timing; the block shift and its cell order; which cells are filled and in which order; the cursor being FFFFh at every firing; the bank offsets each step reads; the three bank-header bytes at offsets 0..2; one firing per life; the restore and re-arm on respawn; how a filled tile id collides and draws, including the stray graphic of tile ids without a tile word (7.4) | reproduce exactly |
| **B. Determined only in the reference configuration** (no EMS/XMS, conventional memory, Sound Blaster) | level 0Dh's 21 residue bytes at offsets FFxxh, which are UNION.SQZ compressed bytes that `LoadLevel` leaves in memory | reproduce exactly, as constants (7.3) |
| **C. Dependent on the original machine's initial memory** | level 8's residue bytes at offsets FFxxh (whatever DOS left there); level 0Dh's residue when EMS is present (section 6); level 8 after the rare BOULA.TRK path (section 3); a load address high enough for the read to cross A0000h | not reproducible and not reproduced; the reference value (zero) replaces them |
| **D. Optional enhanced-mode bug fix** | the intended behaviour: vacated cells keep their own tiles (7.5) | off by default; a labelled option only |

The selected reference behaviour is A + B + zero for C. It is what the verified C translation and
the native runtime produce, because their memory starts zeroed and they place the UNION.SQZ input
buffer as the original does.

### 7.2 The fill rule

A trap record gives the block's top-left cell (row R0, column C0) at the moment it fires, the width
`w` (+2), the height `h` (+3) and the step count `n` (+8). Step k (k = 1..n) happens on the k-th
frame with `SpritePassCounter & 3 == 0` after the firing (triggers.md section 3 has the timing). In
order, step k does this:

1. It moves the block up one row: for each block row from top to bottom, and each column from left
   to right, the cell takes the value of the cell below it, and the cell is redrawn if visible.
2. It writes `Fill(level, w, k)[j]` into cell (R0 + h - k, C0 + j) for j = 0..w-1, left to right,
   and redraws each cell if visible.

The filled row is the row the block just vacated. After n steps the block stands n rows higher and
the n rows below it hold the fill.

### 7.3 Fill tables (all shipped traps)

Only levels 8 (LEVEL9) and 0Dh (LEVELE) have proximity traps, and these tables cover every trap
shape and step they contain.

**Level 8** (slots 11, 13 and 14: w = 2; slot 12: w = 4; at most 9 steps):

| Step k | w = 2 | w = 4 |
|---|---|---|
| 1 | 00 5B | 00 5B 07 12 |
| 2 and later | 00 00 | 00 00 00 00 |

5Bh 07h 12h are the bank header (kind A). Every 00h stands for a byte of kind C, given its reference
value.

**Level 0Dh** (slots 12, 13 and 14: w = 4; slots 12 and 13 use steps 1..4, slot 14 uses 1..6):

| Step k | Fill |
|---|---|
| 1 | B8 3A 0F 0A |
| 2 | D3 92 6F 70 |
| 3 | 66 34 36 64 |
| 4 | DC BC 33 74 |
| 5 | D3 1F A6 9C |
| 6 | DF E3 0D 9E |

3Ah 0Fh 0Ah are the bank header (kind A). The other 21 bytes are kind B (UNION.SQZ file bytes 92FCh..9310h, section 4).

**Data outside the shipped levels** (for example modified level files) is not part of the
specification. The tables follow from this general reading. Byte j of step k comes from bank offset
`o = (FFFFh - (k-1)*w + j) mod 10000h`, where:
- o = 0..2 gives the first live record's bank header: the low and high byte of its final top-left
  cell (`+0 - n*100h`), then `h + n`;
- the offsets the shipped traps read past that give level 0Dh's UNION.SQZ file byte `o - 6CEFh`
  (o = FFEBh..FFFFh) and level 8's 0 (o = FFE7h..FFFFh).

At any other offset the reference memory holds other loaded data, and which data depends on the
path: the bank, the BACK and UNION input buffers, the restored map, or level 8's boss music. A
modified level whose trap reads there needs its own decision.

### 7.4 What the filled tiles do

A filled tile id is an ordinary map cell from then on:
- its collision, flags and overlay class come from the level's SideTileClassTable,
  GroundTypeTable, TileFlagsTable and tile cache, like any other cell;
- section 4 lists the consequences, for example the lost hazard cells in level 8.

**Ids without a tile graphic.** Some ids have TileIndexTable word FFFFh: 12h in level 8, and 64h,
66h, 6Fh, 70h, 74h and D3h in level 0Dh. `UploadSpriteTiles` gives all of them one stray
graphic. It treats FFFFh like any word of 100h or more, so it reads sheet graphic FEFFh at paragraph
`(FEFFh * 8) mod 10000h = F7F8h` past `TileSheetSegment`. The sum wraps to
`SceneHeapBase - 808h`.

That address lies inside the expanded sprite sheet:
- `LoadSpriteSheet` allocates `SceneHeapBase - SpriteDataSegment = 2654h + 996h = 2FEAh` paragraphs:
  SPRITES.SQZ decodes to 156984 bytes = 2654h paragraphs, plus a quarter plus one.
- The graphic is therefore the 128 bytes at **byte offset 27E20h (163360) of the expanded sheet**.
- The expanded sheet is the frames in table order, each frame a mask block followed by its four
  plane blocks (assets.md).
- This slice starts at byte 43 of frame 19Fh's plane-1 block, so the picture is a misaligned piece
  of sprite data.
- Bytes 32p..32p+31 of the slice are plane p, two bytes per row over 16 rows, with bit 7 the
  leftmost pixel. `ClassifyTileCache` classifies the result like any other cached tile.

The slice depends only on SPRITES.SQZ and the frame table, not on the load address, so it belongs to kind A. It was derived statically: the expansion arithmetic was recomputed from SPRITES.SQZ
with a throwaway script. Expansion never overtakes its input, because the input starts 996h
paragraphs above the output and the output grows by only a quarter. The C translation reads the
same address through its translated `LoadSpriteSheet` and `UploadSpriteTiles`.

### 7.5 Optional enhanced mode (bug fix, off by default)

The intended behaviour skips step 2 of 7.2: each vacated cell keeps its own tile, so the pillars
extend upward with their solid body and hazards intact. This equals running the original with the
bank cursor that `SavePristineTriggerRows` computed (section 2, item 5). It differs observably from
every configuration of the shipped game. A reimplementation may offer it only as a labelled,
non-default option, and lockstep comparison with the C reference must run without it.

In every mode, keep the arming test, the shake, the step timing, the block shift, the one firing
per life, and the restore and re-arm on respawn.

**Rejected alternative:** zero fill for both levels. It matches no reference for level 0Dh.

## 8. Remaining uncertainty (historical only)

None of the following affects the rule of section 7.
- **Level 8 on real machines.** What its region held is unknowable statically: COMMAND.COM
  transient code, a launcher's buffers, an earlier program, or zeros. The same holds for level
  0Dh's region under EMS. No capture of the real game has been made, and project policy rules
  one out.
- **The native SceneHeapBase (7BF4h).** It is derived, not measured. All conclusions above are
  relative to LevelSegment or SceneHeapBase and do not depend on it.

Evidence: `LoadLevel`, `LoadLevelTileSet`, `SavePristineTriggerRows`, `ResetLevelState`,
`RestoreSceneryMap`, `UpdateProximityTriggers`, `ActivateResourceSlot`, `PageInResource`,
`SetGaugeSprites`, `RestartFromCheckpoint`, `LifeLostPath`/`RespawnPath`; c/render.c (LoadLevel), c/sqz.c
(LZSS input placement). The oracle runs (Unicorn, original code, constructed state; throwaway scripts in
the W2-TRAP scratch directory) were:
- `LoadLevel(8/0Dh)` then `ResetLevelState`, then the trap fired to completion, with and without the
  cursor patched back.
- `PageInResource(0Dh)` at B+80h after `LoadLevel(8)`.
