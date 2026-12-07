# SC-LEVEL ledger: level file format and per-level static data

Outputs: `build/proposals/SC-LEVEL.txt` (validated with `tools/apply.py --dry`),
`docs/specification/level-format.md`, `tools/content.py` (new). Per-level raw output of the tool:
`build/content/` (not committed).

Method summary. Static reading of `LoadLevel` and helpers (`src/MODULE2.ASM`, `c/render.c`), then
an independent Python decoder of the SQZ LZSS/LZW codecs (`tools/content.py`), checked byte for byte against
the oracle's own `LoadSqzFile` run under Unicorn (every `*.SQZ` except the Huffman ones: SAMPLE, THEEND),
and the parsed level state compared against the state the oracle's `LoadLevel` leaves in DATA for all 16
levels (bounded harness runs of `LoadLevel` / `ResetLevelState` through `tests/render.py level_state`, throwaway
script in the scratchpad `work/LEVEL/chk.py`, `chk2.py`). Results of that comparison: state block identical
except the load-time fix-ups (secret-tile `+1`, rebased sprite words, password digit frames, trigger `+6`),
level map differs only on cell-change cells, `CollectTotalMain/Decor` equal the tool's prediction for all 16
levels, `TileClassTable` equal for all file-resident tiles, `MixedTileCount` equal.

## Resolved

1. **Level file layout.** Decoded `LEVELn.SQZ` = map (`MapRows*256` bytes, 256 columns, `LevelMapRowsTable`) |
   `TileIndexTable` (256 words) | `N` x 128-byte tile graphics (`N` = words below 100h; they are exactly `0..N-1`
   once each) | 13A5h state block, with no trailing byte (checked, all 16). Evidence: `LoadLevelTileSet`
   (`bp = 200h + 80h*N`, `rep movsw` source), `LoadLevel` copy sequence (180h w, 4 w, 1 b, 100h w, 46h w, 4Bh w,
   400h w, 2 w, 190h b, 100h b, 1EAh b, F0h b, 2 w, 4 w = 5029); `tools/content.py --check`.
2. **State block sections** (offset, size, destination, record formats): spec section 5 (side class, ground type,
   tile flags, header 5 fields, fg graphic word table, cave triggers 20x7, proximity triggers 15x10, entity list
   2048 bytes, sprite banks, cell changes 80x5, solid props, effect sources 70x7, terrain entities 16x15, boss
   block 12 bytes). Destination labels all verified against `ds:7E5E..9202`.
3. **Tilemap.** 256 columns x rows (byte cells), tile id = byte; pixel = cell*16; `TileIndexTable` word: <100h file
   graphic, >=100h UNION.SQZ graphic `w-100h`, FFFFh unused (with the `UploadSpriteTiles` stray-memory quirk).
4. **Tile classes** (`ClassifyTileCache`): opaque/transparent/masked from colour-0 pixels of the 128-byte graphic;
   mask layout; class numbering. Reproduced in Python and equal to the oracle for all levels.
5. **Animated tiles** (`BuildAnimatedTileTables`): phase tables 6688/6788/6888 exact permutations; **AnimTileFlags
   is 1 for all three tiles of a triple** (`word 0101h` at 6989 = AnimTileFlags+1). The oracle's own header
   comment ("first tile only") was wrong; the C (`c/render.c`) already behaves as stated. Proposed comment fix.
6. **Secret tile patches** (format side): record 5 bytes, camouflage written to the map, saved tile into `+1`
   (file already equal), `+3` set to FFFFh when consumed, `word_2A76` counts found, `CollectTotalMain` counts used.
7. **Per-level tables.** `byte_2D20` = music resource slot per level (all .TRK slots); `byte_2D96` has only 16
   entries, the other 4 of its "20" are the text "BACK" of the file-name template; full value list in spec 1.1
   (WarpLevelTable, LevelPaletteTable, LevelMapRowsTable, LevelScriptTable, MapNodeTable). The wind script
   table points to two scripts that both begin with FFFFh: every level has an **empty** script (the records after
   the terminator are dead data).
8. **Backdrops**: `BACKn` = 32000 bytes = 4 planes x 8000 (320x200, 16 colours) copied to VRAM 7E80h; level ->
   file map in spec section 1.
9. **Load order and totals.** `LoadLevel` step list incl. ordering requirements (spec 7). Collect totals:
   `CollectTotalMain += used cell-change records`; `CollectTotalDecor += effect sources with raw frame in
   6Eh..75h or 80h..DBh` (the collectible pick-ups; "decor" is historical naming); both doubled for levels 0..9 whose
   `WarpLevelTable` entry is not FFh (levels 1, 2, 3, 6, 9); levels above 0Ah halve (inherit) instead of zero.
10. **`ScrollEffectSources` rebases the frame word (+4), not X** (the oracle comment says X). Rebase constants A/B
    per level (35h/138h; level 5: B = 137h; level 6: B = 135h): every entity of levels 5 and 6 shifts.
11. **Password digits** (`BuildDecorList`): 4 digit glyph sources per level 0..7 (8 in level 8), ascending X sort,
    each group of four shows the same 16-bit code, MSB nibble to the leftmost record.
12. **`word_8167`** = word per tile, FRONT.SQZ graphic for the foreground overlay (bit 40h tiles). Not "foreground
    tile map".
13. **`LevelPropHeader`/`CameraLeftLimit`/`LevelFlags`** field behaviour (spec 5.1); `CameraLeftLimit` is the
    right scroll limit (default 0ECh = 236 = 256-20); not a left limit.
14. **Level segment stash through VRAM** is a net no-op (UNION is decoded over the level segment, then the level is
    restored); a native port keeps the level in memory.

## Open

1. **Proximity-trigger bank cursor (+6) is reset by `ResetLevelState`** (level 8: 4 triggers, level 0Dh: 3
   triggers). `SavePristineTriggerRows` writes the cursor after the 815E->9203 snapshot, and `LevelStart` calls
   `ResetLevelState` right after `LoadLevel`; confirmed by running both on the oracle: `+6` = 26h/68h/94h/BEh
   (level 8) after `LoadLevel`, FFFFh after `ResetLevelState`. `UpdateProximityTriggers` then reads the pristine bank
   at `NextFreeSegment:FFFF, 0, 1, ...` and steps the cursor downward by `cols`: the rows written into the map
   by a fired trap come from memory beyond the bank (the BACK LZSS input buffer region), not from the saved rows.
   What those bytes are in the real game depends on the DOS memory history (not reproducible statically; in the
   harness, zeros = tile 0). **BLOCKER** for a faithful reimplementation of those 7 traps: decide between
   "reproduce the evident intent" (restore cursors after reset) and "reproduce the shipped bug"; the shipped
   effect is not determined by the data files. Suggested closure: take a DOSBox memory dump at that moment or
   observe the first fired trap of level 8 on real hardware/emulator; no code change needed.
2. **Entity kind parameters** (`+0Dh..` bytes per kind 0..12; `+5`, `+8`) are only described structurally
   (stride per kind, common header). Owner: ENT. MINOR here.
3. **`LevelPropHeader` exact meaning** (rows 38, 93, 93, 46, 124, 113, 124, 82, 3, 180, ...): the vertical
   camera thresholds are documented, the authoring rule (some values are not `rows-11`) is not. MINOR (data is
   reproduced verbatim).
4. **Effect-source frame codes** `0xBC..0xDA`, `0xE1`, `0xE5..0xF2`, `0x15..0x26`, `0xAB`, ... not dispatched by
   `ProcessPlayerContacts` (category `other`): scenery or trigger objects handled elsewhere (E1h is the exit-gate
   family per the earlier audit). Owner: PROG/ENT. MINOR.
5. **Proximity trigger `+9`, entity `+8`, terrain entity trailing bytes**: no reader found (checked
   `UpdateProximityTriggers`, `SavePristineTriggerRows`, object update). MINOR.
6. **`UploadSpriteTiles` for FFFFh words** reads stray memory; whether the junk slot can be drawn: no map cell uses
   such tile ids (all 16 levels) so MINOR.
7. **Level 6 `WarpLevelTable` entry 00h** with no warp object in the data (audit already lists it): doubles the
   level's totals only. MINOR.

## Terms

| Term | canonical label(s) | meaning |
|---|---|---|
| state block | ds:7E5E..9202, 13A5h bytes | the part of the level file copied into DATA by `LoadLevel` |
| reset template | 815E..9202 snapshot at 9203..A2A7 | 10A5h bytes restored by `ResetLevelState` |
| variant block | `NextFreeSegment` after `LoadLevelTileSet` | the memory following the map: tile index table, tile graphics, state block |
| tile index table | ds:25CE (no label) | 256 words: file graphic / UNION graphic / unused per tile id |
| file graphic / UNION graphic | | 128-byte planar 16x16 tile, 4 planes x 32 bytes |
| effect source | ds:8F1D, 70 x 7 | static object placed by the level (pick-ups, checkpoints, warps, scenery); frame word +4 |
| terrain entity | ds:9107, 16 x 15 | moving/falling platform record |
| cave trigger | ds:8367, 20 x 7 | tile-triggered camera/player jump (hidden passage) |
| proximity trigger | ds:83F3, 15 x 10 | sliding tile block that fires when the player gets near |
| cell-change record / secret tile | ds:8C8D, 80 x 5 | camouflaged map cell revealed by a shot |
| pristine bank | `NextFreeSegment:0` after load | original map rows of the proximity triggers |
| password digit sources | frames 11Bh..12Ah | sixteen hex-digit glyph sprites set by `BuildDecorList` |
| collectible | raw frame 6Eh..75h, 80h..DBh | effect source counted by `CollectTotalDecor` |
| animated triple | tile ids t, t+1, t+2 with bit 80h on t | three frame cycle (`AnimPhase*Table`) |

## Discrepancies

pre2_port (`pre2/native/level_load.py`, `level_init.py`) vs the original:

* `PROP_LEN = 0x300 + 11 + ...` = 0x13A7. The original copies 9 bytes (8 header + 1 flag byte, spec 5) there: total
  13A5h. pre2_port reads 2 bytes beyond the block (harmless when the tail is zero).
* `LEVEL_HEADER_TABLE` "level header size (paragraphs) / bottom limit" and the "(bh<<4)-paragraph header skip": it
  is the **map** row count (`LevelMapRowsTable`); there is no header, the skipped paragraphs are the tile map.
* `GFX_GROUP_TABLE` "per-level graphics-group id" = `BackFileCharTable` (the backdrop digit), applied to `BACKn`
  only; no graphics group of tiles.
* `if level <= 0x0A ... collected_linked = collected_counter = 0`: matches (`word_2A7A`, `word_2A76`), but "parallax/
  scroll seeds" is wrong; they are the secret/items found counters.
* `_assign_random_decor` comment "pseudo-random sprite": the digits are the level password code (deterministic given
  the machine seed); sort ascending X: matches the ASM.
* `native_level_load_anim_tables`: tables match; its docstring "table 3 ... 1 for animated" matches the real
  `AnimTileFlags` (all three tiles flagged); the oracle's own header comment is the one in error.
* `_build_trigger_bank` / the "[+6]=0xFFFF at gameplay mystery": agrees with this ledger (open item 1).

blues p2 (`level.c`, `resource.c`):

* Same file layout (tilemap `rows*256`, 512 index bytes, `N*128`, then the block with the same field order): confirmed
  field by field (gates = cave triggers, columns = proximity triggers, monsters = entity list, bonuses = cell
  changes, items = effect sources, platforms = terrain entities, boss xmin/xmax/speed/energy/state/x/y).
* `level_height_tbl`, back-file table, level file character, collectible count rule (110..219 and `>=128 or <=117`) and
  doubling rule agree with the original. The blues field names for `+2` of a cell change ("count") and
  `byte_91FB` ("speed") are unverified: the original treats `+2` as a timer/flags byte and `byte_91FB` as a reach
  factor (contact damage `4-v`, attack distance `50h*v`).
* Password digit order: blues sorts items with `qsort` and a comparator `a.x < b.x` (descending X, and an inconsistent
  0/1 comparator). The original bubble sort is **ascending** X (`loc_40F6`: swap when `X[j+1] < X[j]`), and the
  most significant nibble goes to the leftmost record.
* Blues `load_level_data_init_transparent_tiles` derives classes from the whole `rest` after the index table
  (`(levellen - tiles_offset)/128`), counting the state block as tile graphics (its tile count is only used for
  redraw flags); the original classifies the 256 cache slots including UNION graphics.
* Blues snapshots `g_res.restart` before `init_columns`, i.e. it keeps trigger cursors fresh (not reproducing open
  item 1) if it restores that way; not verified.
* The original keeps the wind script table empty (FFFFh) for every level; blues selects `snow_pattern1/2` by
  `level == 15`. The oracle keeps two script addresses (2D60 for 0..0Eh, 2D76 for 0Fh) but both start with the
  terminator.

## For other owners

* `word_91F7` = boss minimum X, `word_91F9` = boss maximum X (signed compares in `UpdateBossFight`), `byte_91FB` = boss
  reach/difficulty factor (`4-v` damage in `ApplyBossPartContact`, `50h*v` attack distance); proposed names
  `BossMinX`, `BossMaxX`, `BossReach` (owner of the boss block). Boss levels: 2 (v=2) and 8 (v=3); other levels hold
  editor residue with `BossState` = FFh.
* `CameraLeftLimit` (ds:8164) is the right scroll limit in tile columns (`ScrollViewRight`, `UpdatePlayer` X clamp);
  proposed name `CameraRightLimitCol`. `LevelPropHeader` (ds:815E): proposed `CameraBandTopRow`.
* `CollectTotalDecor` counts collectible pick-ups (effect sources with raw frame 6Eh..75h / 80h..DBh), `CollectTotalMain`
  the secret-tile records, `word_2A76` secrets found, `word_2A7A` pick-ups found by effect source in `loc_85B6`
  (checked via `ProcessPlayerContacts`).
* `ScriptPointer`/`LevelScriptTable`: the wind script is empty for every level (spec 1.2); `SnowWind` written elsewhere.
* `RestoreSceneryMap` re-applies the pristine bank written by `SavePristineTriggerRows` (map-level restore of the
  proximity trigger blocks only).
* `FRONT.SQZ` graphics (`word_003B`) are indexed by `TileForegroundGraphic`.

## Source edits proposed outside the proposal format

* `include/RECORDS.INC`: add the file-resident record layouts (names suggested; byte offsets verified here):

```
; Level state block records (loaded from LEVELn.SQZ into DS:7E5E..9202)
CAVE_SIZE       equ 07h     ; cave trigger: word source tile, word camera (col,row), word dest (col,row), byte gate
CAVE_COUNT      equ 20
PROX_SIZE       equ 0Ah     ; proximity trigger: +0 word map offset, +2 cols, +3 rows, +4 word state,
                            ; +6 word bank cursor, +8 byte steps, +9 unused
PROX_COUNT      equ 15
CELL_SIZE       equ 05h     ; cell change: +0 camouflage tile, +1 saved tile, +2 timer/flags, +3 word cell
CELL_COUNT      equ 80
SRC_SIZE        equ 07h     ; effect source: +0 word X, +2 word Y, +4 word frame (FFFFh unused), +6 byte sway
SRC_COUNT       equ 70
TERR_SIZE       equ 0Fh     ; terrain entity: +0 word X, +2 word Y, +4 word frame, +6 byte flags, +7.. per kind
TERR_COUNT      equ 16
```

* `src/MODULE2.ASM`: the header comment of `BuildAnimatedTileTables` ("the middle and last members ... keep
  AnimTileFlags 0") is wrong (proposal replaces it); the header of `ScrollEffectSources` says X where the word is the
  frame (proposal replaces it).
* `src/MODULE1.ASM` DATA comments: `byte_2D96` "20 x byte" should read 16 entries + the text "BACK"; `word_8167`
  comment "652 bytes" covers 8167h..83F2 including the cave-trigger table (140 bytes at 8367h).
