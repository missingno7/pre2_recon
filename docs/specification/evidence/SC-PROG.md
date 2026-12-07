# SC-PROG ledger: level progression, triggers, items and scoring

Spec files: docs/specification/level-progression.md, triggers.md, items-and-scoring.md,
progression.json. Proposal: build/proposals/SC-PROG.txt (18 renames, notes, comments;
`apply.py --dry` clean, every target label resolves once in src/).

## Resolved

1. **UpdateLevelState modes, durations, AX contract.**
   LevelEndMode takes only 0, 1 (exit, loc_882A) and FFh (warp, loc_8859). Priority: mode 1,
   mode >= 2, then RespawnState = 1, EndSignal = 1, EndSignal = FFh, else continue.
   Out: CF = 0 continue (including the in-place checkpoint respawn, AX ignored); CF = 1 with
   AX = 0 (next level or warp, ResetLevelState done) or AX = 1 (new game through the front end:
   game over, ending, CASTLE, demo end). Durations: iris 48 retrace frames (radius 0E6h, speed 4,
   +1 per 20 frames); walk to (3Ch, 0AFh) 2 px per axis per PresentFrame; props 69 frames
   (168h -> 99h, 3 px); tally until no count is left and no flight moved (flight lands in
   27 retrace frames, one starts per 8); walk-off 103 frames; death bounce 60 PresentFrames
   (180 PIT ticks). Evidence: UpdateLevelState, LevelTransitionStart, ItemTallyPath,
   LevelExitNoTally, RunIrisClose, PlayDeathBounce in MODULE1/2.
2. **Progression graph.** Normal 0..9 chain with exit sequence and tally; remaps in loc_882A
   (2 -> 0Ch, 0Dh -> 2, 6 -> 0Eh, 0Fh -> 6, all tests read the pre-write level) so level 2
   continues in 0Dh, level 6 in 0Fh, and 0Dh/0Fh exits run stage 2/6's exit sequence. Warps
   1 -> 0Ch, 2 -> 0Bh, 3 -> 0Ah, 9 -> 0Eh; bonus-room warps return via the unbounded reverse scan
   of WarpLevelTable (0Bh -> 2 -> exit -> 3, skipping 0Dh). Level 0Eh ends via EndSignal FFh.
   Beginner gate in LevelRestart: CurrentLevel 8/9 with byte_B198 = 0 -> CASTLE.
   Evidence: progression.json, the 16 level files decoded through the oracle's LoadLevel
   (scratch scan.py; matches build/audit/content.md).
3. **WarpLevelTable[6] = 0.** Never a warp destination with shipped data: type-102h sources
   occur only in levels 1, 2, 3, 0Ah (3), 0Bh (1), 0Ch (2); the only frame-137h/2137h writer
   outside level data is EmitLevel9Sparkles (level 9). Its real consumer is LoadLevel: entry
   != FFh doubles CollectTotalMain/CollectTotalDecor (stage 6 is a two-part stage; level 0Fh
   halves). Latent edge 6 -> 0 kept in progression.json as warp_latent.
4. **Checkpoints, respawn, lives, game over, demo.** Checkpoint (type 0E4h) stores PlayerX/Y,
   one active checkpoint frame at a time. Respawn (RestartFromCheckpoint) rebuilds the level in
   place from the 815Eh template, restores 70 source frames except pickups whose template frame
   type low byte is 0Dh, 2Ch, 41h, 0A9h, 0AAh, 0B6h, 0E0h (these reappear), re-clears revealed
   cell records, loses the pending tally. Kept: score, lives, letters, keys, weapon, percent
   counters, opened exits. Game over clears CurrentLevel, score, ExtraLifeBlocks; lives reset by
   LevelRestart (AX = 1). Demo: any exit or death -> GameOverPath (RunGameOverScreen returns at
   once). Evidence: level-progression.md sections "Death" and "Game over".
5. **Triggers.** Cave triggers (8367h, 20 x 7), proximity rising blocks (83F3h, 15 x 0Ah) with
   the pristine bank, secret cell-change records (8C8Dh, 80 x 5) with modes 00..3Fh / 40h /
   41..7Fh / 80..FFh, rate limit 6 ticks, flood fill. Contracts in triggers.md and the
   proposal comments.
6. **Items and scoring.** Full pickup dispatch by type = (frame & 1FFFh) - 35h, eligibility
   (lifetime <= 0BCh, drawn last frame, five excluded frames), points table, letters, keys,
   power-ups, tally flights and percent formula. items-and-scoring.md.
7. **"No free tally slot" fall-through (loc_4EE0 -> loc_4E3A) is unreachable**: <= 4 flights of
   20 exist at once (27-frame flight, 1 start per 8 frames, RunIrisClose empties the slots).
8. **Armed secret cells are isolated in all shipped levels**, so the flood-reveal-without-bonus
   path is unreachable with shipped data (still specified).
9. **ES quirk on the exit-path ResetItemTally** (ES = A000h) is harmless: counts are already 0;
   on the respawn and game-over paths ES = DATA (RunGameOverScreen leaves ES = DATA).
10. **Existing ASM comments corrected (in proposal)**: PlayDeathBounce moves toward the view
    centre, not away; TryCaveTrigger requires LandingBlockTimer != 0 and PlayerAltModeFlag = 0;
    cell-burst particles are thrown toward the attacker.

Further facts recorded in the specs: RespawnRequestFlag with Lives = 0 makes the non-saturating
`dec RespawnState` in UpdatePlayer produce FFh for one frame (game over follows anyway);
`inc word ptr SnowFrameTick` carries into ds:6BD6 (16-bit counter); the 0Fh reverse scan result
depends on run-time state (initial image gives 81h, not a stage).

## Open

- MINOR: Debris-pool-full duplicate collection. If all 16 debris records are live when a tally
  item is touched, SpawnDebrisElement fails, the source frame is not freed and the item is
  collected again next frame (counts, points, popup repeat). Known: the code path; unknown:
  whether 16 concurrent debris (lifetime 2Ch) occur in normal play. Consequence: reproduce the
  quirk as written; no guess needed. Close by a bounded differential test filling the pool.
- MINOR: Level 6 (LEVEL7) cave-trigger records are byte-identical to level 0's. Probably stale
  data in the file; they only matter if the player's cell matches. Spec lists them as data.
  Close by checking the 20 cells against the LEVEL7 map (static).
- MINOR: Visual identity (which sprite) of some item frames is named from pre2_port/blues only;
  behaviour is fully specified by type. Close with a sprite dump.
- MINOR: Types 33h..38h on the big-bonus path would index before ItemTallyCounts; no level or
  code produces them (documented as unreachable).

No BLOCKERs.

## Terms

Term | canonical label(s) | meaning
--- | --- | ---
level end mode | LevelEndMode | 0 playing, 1 exit touched, FFh warp touched
end signal | EndSignal | 1 game over request, FFh ending (level 0Eh only)
respawn state | RespawnState | 2 dying (counts down), 1 run respawn path, 0 alive
exit sequence | LevelTransitionStart, ItemTallyPath, LevelExitNoTally | iris, walk, props, tally, walk-off
tally flight | 52E8h draw list, ItemTallyCounts | collected item falling into the pot, scored on landing
item total | ItemTotal | count of tally items collected this level (0 skips the tally)
secret cell | cell-change record, CellChangeMarks | camouflaged map cell revealed by hits
secret cells revealed | SecretCellsRevealed (word_2A76) | percent numerator part 1
level items collected | LevelItemsCollected (word_2A7A) | percent numerator part 2 (placed items)
percent totals | CollectTotalMain, CollectTotalDecor | denominators; zero/halve/double rules in LoadLevel
cave trigger | TryCaveTrigger, 8367h | crouch-activated teleport cell
rising block | UpdateProximityTriggers, 83F3h | map block that rises once when approached
pristine bank | SavePristineTriggerRows, RestoreSceneryMap | saved map rows restored every reset
checkpoint | CheckpointX/Y, type 0E4h | respawn position
warp table | WarpLevelTable (2CF6h) | warp destinations and two-part-stage marker
lights off | LightsOffFlag (byte_6C04) | darkened palette active, restored at exit
tally render slots | RenderSlot2..4 (4F2Eh..4F56h) | the three props of the tally screen

## Discrepancies

blues (cyxx p2):
- Percent: no low-byte wrap of the collected sum and all leading zeros stripped; original uses
  `(sum & 0FFh) * 100 / total` and drops only one leading zero ("005" -> "05"). RenderTallyPercent.
- Totals assigned at load; original zeroes, halves, doubles or keeps them by level (LoadLevel).
- level.c increments level_complete_bonuses_count (a total) at pickup; original increments the
  collected word 2A7A (loc_85B6).
- Respawn skip list tests the death-time 16-bit frame; original tests the template frame's low
  byte, so collected weapons/power-ups reappear in the original but stay gone in blues.
- Secret flood fill not transitive and neighbours not tile-applied; revealed counter not
  incremented per applied record (original: ApplyCellChangeRecord increments every reveal).
- Tests level_completed_flag & 0x80; original tests unsigned >= 2 (equivalent for 0/1/FFh).
pre2_port:
- compute_percent returns 0 for total 0; original shows 100.
- naming_reference maps level_current_bonuses_count -> 2A76 and secrets -> 2A7A; original:
  2A76 = secret cells revealed (ApplyCellChangeRecord), 2A7A = placed items collected (loc_85B6).
- "_TRANSIENT_TYPES" described as transient sprites re-initialised; they are pickups that
  reappear after a respawn (RestartFromCheckpoint skip list).
- Claims level 0Fh reverse scan -> 94h; actual result depends on run-time memory after 2CF6h.
- Beginner gate reads [0xB197]; original tests byte_B198.
- Claims tally cleanup clears counts on the tally path; original clears them through ES = A000h
  there (counts already zero), only ItemTotal through DS.
c/ (our translation):
- c UpdateLevelState comment says checkpoint restart returns CF = 1; it is CF = 0.

## For other owners

- CollectTotalMain -> suggest SecretCellTotal (ApplySecretTilePatches adds the record count).
- CollectTotalDecor -> suggest LevelItemTotal (placed tally items counted at load).
- byte_6CA8 -> KeyItemMask (bits type - 2Dh, set by loc_854F, bits 3..5 consumed by sub_67D7,
  cleared by LevelRestart AX != 0).
- word_6BE2 -> PowerUpTimer (set by the power-up pickup, counted down per frame).
- byte_6BFF: write-only (no reader found).
- byte_6BC9: food counter, shared with DrainPlayerEnergy.
- SnowFrameTick is used as a 16-bit counter (`inc word ptr`, compared as a word against
  LastEffectTick); its DATA class should say word.
- Front end: the attract demo can reach CASTLE if the log header level is 8/9 with B198 = 0
  (shipped header: level 0, expert, so not reached).
- c/level.c UpdateLevelState comment: checkpoint respawn is CF = 0 (see Discrepancies).

## Source edits proposed outside the proposal format

None.
