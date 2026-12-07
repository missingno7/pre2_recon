# W2-TRAP ledger: proximity-trap residue (levels 8 and 0Dh)

Spec: docs/specification/proximity-trap-residue.md. Method:
- Static reading of `LoadLevel`, `LoadLevelTileSet`, `SavePristineTriggerRows`, `ResetLevelState`,
  `RestoreSceneryMap`, `UpdateProximityTriggers`, `ActivateResourceSlot`, `PageInResource`,
  `SetGaugeSprites` and the death paths.
- Oracle runs (Unicorn, original code, constructed state): `SetLevelVideoMode`, `LoadLevel(8/0Dh)`,
  `ResetLevelState`, then `UpdateProximityTriggers` driven to idle per trap, with and without the cursor
  patched back; `PageInResource(0Dh)` at bank+80h for level 8.

## Resolved

1. **Which segment the fill reads.** `ds:[2875h]` = `NextFreeSegment`; `ds:[2DDAh]` = `LevelSegment`.
   `NextFreeSegment` is constant from `LoadLevel` to the trap, because `ActivateResourceSlot`'s +80h is
   undone and nothing else writes it during play.
2. **Where the bank is.** `NextFreeSegment = LevelSegment + 16*MapRows + 7D1h`, not +16*MapRows.
   - `LoadLevel`'s `push/pop word ptr ds:[2875h]` around BACKn.SQZ runs with DS = A000h at the push and
     DS = BACK segment at the pop (**wrong segment**). The push saves VRAM word A000:2875h and the pop
     stores it at BACK:2875h, so the BACK allocation is kept.
   - The bank therefore starts at the BACK.SQZ LZSS input buffer.
   - Oracle (LevelSegment 2530h): level 8 bank 33E1h, level 0Dh bank 2F61h. c/render.c documents the
     same.
3. **Cursor at fire time.** Always FFFFh: `ResetLevelState` at `LevelStart` and at every respawn copies the
   template taken before `SavePristineTriggerRows`. Oracle: 26h/68h/94h/BEh (level 8) and 28h/54h/90h
   (level 0Dh) after `LoadLevel`; FFFFh after the reset. All 7 file records hold FFFFh.
4. **Bytes read.** Step k reads `w` bytes at `(FFFFh - (k-1)*w + j) mod 10000h` (`inc bx` wraps).
   - Step 1 = [B:FFFF, B:0000, ...]. B:0000.. is the first bank record header: level 8 5Bh 07h 12h,
     level 0Dh 3Ah 0Fh 0Ah.
   - Steps 2+ read B:FFFB..FFFE and lower.
   - Oracle runs match these offsets for every trap.
5. **Level 0Dh content: deterministic.** B:FF00..FFFF = UNION.SQZ[9211h..9310h] (oracle byte match). This
   is the UNION.SQZ compressed input that `LoadLevel` read at LevelSegment+1101h (pinned slot 7, disk,
   LZSS) and that the VRAM stash/restore (64 KiB only), BACK and the bank do not overwrite.
   - Fill rows, bottom-up: B8 3A 0F 0A / D3 92 6F 70 / 66 34 36 64 / DC BC 33 74 / D3 1F A6 9C /
     DF E3 0D 9E.
   - Path-independent, because only `LoadLevel`'s own writes matter and nothing in level 0Dh writes there
     later.
6. **Level 8 content: not determined by PRE2.** Rel LevelSegment 1EAF7h..1EB0Fh lies above the reach of
   every writer on the normal paths:
   - any `LoadLevel` (1C0D7h), MAP (18718h), front-end and level TRKs (1BF46h), pictures (1B1B0h or less);
   - BRAVO at any exit (1E220h), GAMEOVER (1D048h);
   - level-8 boss MONSTER.TRK, which ends at B:FEADh (oracle; marker bytes at B:FFE0..FFFF untouched).

   Only BOULA.TRK reaches it (1FDF9h), after a level-0Eh game over taken through `RespawnPath` with
   EndSignal != 0 (rare). So it is pre-existing DOS memory; the native runtime and C translation read 0.
7. **Visible effect.** In both levels the vacated cells under each risen block get residue instead of
   their original tiles, so the effect is visible.
   - Level 0Dh: garbage tiles, mostly ground 0 / side 0 where the pillar was solid; ledges at BCh, 0Ah,
     DFh, 9Ch; foreground overlays B8h and A6h; junk-slot tiles 64h, 66h, 6Fh, 70h, 74h, D3h.
   - Level 8 (native): tile 0, which removes the 38h/09h hazard (ground 6) cells, plus 5Bh/07h/12h in the
     bottom row.
   - Respawn restores the map from the intact bank and re-arms, so the residue repeats identically.
8. **Intended semantics (cursor kept).** Each vacated cell receives its own original tile: the block is
   copied `steps` rows up and the map below is unchanged. The oracle shows 20/36/20/20 (level 8) and
   21/21/29 (level 0Dh) changed cells, all in the rows the block moves into.

## Open

1. **BLOCKER (decision, not research): which fill a reimplementation uses.**
   - Options: (a) reference-faithful, which is what c/ and native/ do: level 0Dh UNION bytes, level 8
     zeros plus header bytes; (b) intended, vacated cells unchanged; (c) zeros.
   - Exact data for each: proximity-trap-residue.md section 7. Nothing further can be learned statically.
   - What the original shows on real DOS is unknowable for level 8, and for level 0Dh when EMS is present
     (section 6). Closing that needs a memory capture from a real run, which this project's policy rules
     out.
2. **MINOR: EMS configuration not run.** Static reasoning only: with EMS, UNION/MAP/TRK are decoded from
   EMS without conventional input buffers, so level 0Dh's region is not written on the normal paths.
   DOSBox's default `ems=true` makes this the configuration most players actually run.
3. **MINOR: junk-slot graphic** (SC-LEVEL Open 6). It is now gameplay-visible: tile 12h in level 8 and 64h,
   66h, 6Fh, 70h, 74h, D3h in level 0Dh enter the map through the residue.
   - `UploadSpriteTiles` reads it at segment `(LevelSegment + F7F8h) mod 10000h` = SceneHeapBase - 808h,
     inside the sprite-sheet allocation.
   - Whether `LoadSpriteSheet` writes those 128 bytes deterministically is not checked here.

## Terms

| Term | canonical label(s) | meaning |
|---|---|---|
| pristine bank | NextFreeSegment:0 after LoadLevel | patch records written by SavePristineTriggerRows, read by RestoreSceneryMap |
| bank cursor | proximity record +6 | bank offset of the next fill row; FFFFh at run time (quirk) |
| trap residue | - | bytes the fill reads at NextFreeSegment:FFxx and 0..2 instead of the saved rows |
| reference configuration | - | no EMS/XMS, 640 KiB, SB; what c/ and native/ model |

## Discrepancies

1. **blues (p2/level.c `load_level_data_init_columns`, `level_update_columns`).**
   - Cursor: it keeps the live cursor. Its `g_res.restart` snapshot is taken before
     `init_columns` but is never copied back, so the vacated rows get the saved rows (intended). The
     original reads residue.
   - Trigger test: signed (`const int x = -(pos - player_pos); if (x <= 8)` with int promotion). It fires
     whenever the player's packed cell is at most trigger+8, for example at once on level 0Dh start for
     slots 12/13 (player 1201h < 1340h, 1332h). The original is unsigned 0..8.
   - Respawn: it restores the map (`level_reset_columns_tiles`) but not the column records, so fired
     traps never re-arm and `tilemap_pos` stays moved. The original re-arms via the template. (Read from
     code only.)
2. **pre2_port (pre2/native/level_load.py, loop.py, level_init.py).**
   - What it gets right: the wrap (SegmentBackend masks offsets) and the +6 reset.
   - Bank position: `load_sqz` writes only the decoded bytes (no LZSS input buffer) and the backdrop is
     decoded straight into the planes without an allocation. Its `[2875h]` and bank position therefore
     differ: LevelSegment + decoded paragraphs of LEVELn, vs the original LevelSegment + 16*MapRows + 7D1h.
   - Result: its trap residue is not the original's (no UNION input bytes for level 0Dh).
3. **triggers.md section 3** says the vacated rows receive "the original block's bottom rows in reverse
   order". In fact each vacated cell would receive its own original tile (intended), and in the shipped
   game receives residue. Owner LEVEL/triggers: replace that sentence with a pointer to
   proximity-trap-residue.md.
4. **SC-LEVEL Open 1** says the traps read "memory beyond the bank (the BACK LZSS input buffer region)".
   - Correction: the bank itself sits at the start of the BACK input buffer (wrong-segment pop).
   - The traps read B:0..2 (the bank header) and B:FFxx, 64 KiB above.
   - At B:FFxx: UNION input bytes in level 0Dh; unwritten memory in level 8.

## For other owners

- SC-LEVEL Open 6 (junk slot) is no longer "never in a map"; see Open 3.
- level-format.md 5.3 quirk paragraph: append "what is read: proximity-trap-residue.md".

## Source edits proposed outside the proposal format

Comment texts for the supervisor (each line under 100 chars).

`comment UpdateProximityTriggers` (replace the block):
```
; Rising blocks: 15 records at 83F3h (stride 0Ah: +0 block top-left cell, +2 width, +3 height,
; +4 trigger cell / FFFEh rising / FFFFh idle, +6 bank cursor, +8 steps). An armed record
; fires when (player cell - trigger cell), unsigned, is 0..8 (same row, 0..8 columns right).
; While rising, ShakeMagnitude = 7 every frame; every 4th frame the block moves up one row and
; its vacated bottom row is filled with +2 bytes read at NextFreeSegment:[+6] (the offset wraps
; at 64 KiB), +6 -= width; after +8 steps the record is idle. One-shot per life (ResetLevelState
; re-arms it, RestoreSceneryMap restores the map).
; quirk: +6 is always the file value FFFFh here (ResetLevelState restores the template taken
; before SavePristineTriggerRows), so the fill is not the saved rows: step 1 reads bank offsets
; FFFFh, 0, 1.. (the first bank record's header), step k reads FFFFh-(k-1)*width.., i.e. memory
; 64 KiB above the bank: UNION.SQZ input-buffer residue in level 0Dh, memory the program never
; writes in level 8 (see docs/specification/proximity-trap-residue.md).
```

`note SavePristineTriggerRows` (append):
```
; Notes: the bank is at LevelSegment + 16*MapRows + 7D1h: LoadLevel's wrong-segment pop keeps the
;   BACK allocation, so the bank overwrites the start of BACK.SQZ's input buffer.
```

`note ResetLevelState` (append):
```
; Notes: quirk: the template restores the proximity-trigger cursors (+6) to the file value FFFFh,
;   discarding SavePristineTriggerRows' offsets (see UpdateProximityTriggers).
```

LoadLevel, a comment line placed directly above `push word ptr ds:[2875h]` (before the BACKn.SQZ load;
owner LEVEL):
```
; quirk: wrong segment: DS = A000h at this push and the BACK segment at the pop below, so the
;   push saves VRAM word A000:2875h, the pop stores it at BACK:2875h, and NextFreeSegment keeps
;   the BACK allocation (7D1h paragraphs): the pristine bank lands after the decoded backdrop.
```
