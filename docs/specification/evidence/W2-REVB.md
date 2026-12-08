# W2-REVB: adversarial review of player / physics / entities / enemies / bosses / level / progression / triggers / items / assets / hardware specs

Method: static reading of src/MODULE1..4.ASM against each claim; ds/cs bytes read from the original image
(tools/image.py); level data from `tools/content.py --out` (scratch only, no asset bytes copied). At least 8
implementation-critical claims checked per document. Severity: WRONG / CONTRADICTION / GAP / UNSUPPORTED / NIT.
"FIXED" = edited directly in the doc (minimal, evidence-based). Line endings of edited files kept as in HEAD.

Counts: WRONG 14, CONTRADICTION 6, GAP 5, UNSUPPORTED 1, NIT 17 (43 items). Fixed in docs: 40 (not edited:
38, 43; 16 is covered by the level-format 5.8 edit).

## Findings

### player.md
1. WRONG, 8 (ApplyCollectionRewards): "While it is nonzero, enemy child scripts do not advance and their frames are
   replaced through the range table". Truth (UpdateObjects loc_688F..loc_68D7, ChildFrameRemapTable ds:A801 =
   138-13C, 13E-149, ..., 192-194, FFFF): only a child whose frame (command+138h) lies in a range is shown as
   replacement+35h and holds its script pointer; frames outside (13Dh, >194h) advance; movement and handlers run;
   low byte ORed into ScriptFrameFlags (kinds 10/11 fire). FIXED (text replaced; "the burst and the freeze" ->
   "the reward item and the transform").
2. NIT, 10 JSON: key "freeze_timer" -> "transform_timer" (no consumer found by grep). FIXED.
3. NIT, 4.1: crouch-attack dust is MaybeEmitPlayerTrail (every 4th frame) called before and independent of the
   PlayerOnPlatform test; only the hop is skipped on platforms (UpdatePlayerStateAttack loc_5FEB..loc_600F). FIXED.
4. NIT, 9: anims 6 and 7 loop (FFEEh back-jump) like 3. FIXED "(loop)".
5. NIT: rename residue "ApplyCollectionRewards, was ApplyCollectionRewards" and seven "X (X)" table cells. FIXED.
Verified OK: weapon table/overlays (79F0/7A32/7A74/7ABC), InputAnimTable, idle table 79E0, state handlers, hurt
timer, alt flight block, DrainPlayerEnergy, hazards 1CA/1CB and A7/A8, lives trap, ApplyCollectionRewards order.

### entities.md
6. WRONG, 9 TestHitboxOverlap: "depth <= height/2 and the upper record is not the player". After the swap SI is the
   LOWER record; the test is `cmp si,4F1Ch` on it, i.e. the lower record is not the player (player above). Also
   VelY >= 80h flags landing regardless of order. FIXED.
7. WRONG, 3: expert-only records "36" -> 41 (L0 3, L1 12, L2 6, L4 9, L5 5, L6 4, L7 2; matches entity-kinds.json). FIXED.
8. WRONG, 10 chain dots: "One XOR pixel" -> one white pixel with GC function OR (1003h), all planes; GAP: exact
   formula X += ((s8 Sine[a] sar 2) * s8 dist) sar 4, cosine table ds:7090, clip Y-cbw(FineScroll)-CameraRow*16 < B0h,
   X-CameraCol*16 < 140h unsigned (UpdateEffectParticles). FIXED.
9. GAP, 5 step 6: frames outside every remap range advance normally; shipped table gap at 13Dh. FIXED.
10. NIT, 5 step 4: ScriptFrameFlags is zero-ORed on frames where the timer low byte is 0 (200h, 100h); kinds 10/11
    are the only readers (confirmed). FIXED.
11. GAP, 5 scripts: the child's script pointer is set to the key word itself (UpdateObjects loc_697D), so the key is
    the first frame command. FIXED.
12. GAP, 11 falling platform: +7 is cleared on every state-0 frame with displacement-8 < 0 and at fall start, so
    "+7 != 0 falls at once" means "ridden while still rising back". FIXED.
13. CONTRADICTION (labels), 9 stomp cases: "PlayerAirFlags != 0 (airborne attack)" -> alt-mode flight (or the
    boss-hit glide quirk); "== 0 (pogo)" -> ordinary stomp (player.md defines PlayerAirFlags as alt flight). FIXED.
14. NIT, 8: "LevelRestart level-start path" -> LevelStart (renamed loc_01AB). FIXED.
15. NIT, 10 UpdateBurstParticles "Else, a side class..." means "not moving down onto ground". FIXED.
16. NIT, 11 directional: the reversal is `neg word ptr [si+7]` (word +7..+8). Recorded in level-format 5.8.

### enemies.md
17. WRONG, kind 9: "Shipped max 20h..70h (2..7 px)" -> E+12h 10h..70h (1..7 px) (87 records). FIXED.
Verified OK: kinds 0..12 handler logic and shipped ranges, spawner flags 07/17/05/37/05/05/17/37/8F,
PlayerBoxSpawnOffsets ds:A343.

### level-format.md
18. CONTRADICTION (with physics/source), 4.1: GroundTypeTable "2..4 slopes" -> land with reduced traction
    (GroundTileLandTraction1..3 set MotionShift 1..3); slope height comes from TileSolidProps. FIXED.
19. WRONG, 5.4 +5 "not verified" -> hit points copied to child +0Fh (spawners `mov al,[si+5]`). FIXED.
20. WRONG, 5.4 +8 "not read" -> DestroyObjectWithDebris popup frame cbw(+8)+4Ah (score class). FIXED.
21. WRONG, 5.4 flags file values "00/01/03/80.." -> 00/01/03/08 (08 only kind 9, levels 6 and 8). FIXED.
22. CONTRADICTION, 5.4 terminator: UpdateObjects stops at stride >= 32h, RebaseEntitySpriteRefs at > 32h. FIXED.
23. WRONG, 5.6 sway "-1..3; file value 0 or 1" -> runtime -3..3 (cbw+1, 4 wraps to -3), file value 0 in all 771
    sources; every source in the window bobs. FIXED.
24. WRONG/CONTRADICTION (with entities.md 11), 5.8 falling kind "+7 byte, +0Bh word velocity" -> +7 fall speed,
    +0Bh displacement below rest, +0Dh ride/landed countdown, +9 reload; directional reversal negates word +7..+8. FIXED.
25. GAP, 5.1 LevelFlags: bit 0 also suppresses the hard-landing bounce (LandPlayerOnGround); bit 1 disables the
    horizontal follow (UpdateCameraScroll), look-around pan (UpdatePlayerStateIdle) and entry pan (EnterLevelView);
    bit 2 makes PlayerY < CameraRow*16 out of range (UpdatePlayerCollision). FIXED.
26. NIT: "TileForegroundGraphic (was TileForegroundGraphic)". FIXED.
Verified OK: block layout and copy order, header values, palette/music/rows/BackFileChar/WarpLevelTable tables,
LevelScriptTable (2D60 x15, 2D76 for 0Fh), boss block, tile flag values, cave/proximity/cell-change counts.

### physics-and-collision.md
27. WRONG (minor), 7: ground type 2 levels "0, 1, 2, 4, 6, 0Fh" miss level 7 (7 cells). FIXED. Rest verified
    (integration, accel/friction/gravity, landing, tile contact, side scan, ceiling).
28. NIT: four "X (X)" rename residues. FIXED.

### triggers.md
29. CONTRADICTION (with level-format 5.3 and LoadLevel order), 3: "+6 set by SavePristineTriggerRows ... the block
    extrudes". LoadLevel snapshots 815E->9203 BEFORE SavePristineTriggerRows (MODULE2 LoadLevel tail) and
    ResetLevelState restores the template, so +6 is the file value FFFFh (all 7 shipped records). FIXED (stale-cursor
    quirk paragraph; the supervisor has since extended it with proximity-trap-residue.md).
30. WRONG, 4 mode 40h: level 8 throws only 2 particles of frame 136h, not 4: the level-8 branch jumps to loc_8B43
    before `mov cx,4` and SpawnEffectBurst preserves CX (=2). c/effects.c already has cx = 2. FIXED.
31. NIT, 2 quirk: PlayerX range "0FF0h..0FF7h" -> any X with (X sar 4) low byte FFh (0FF0h..0FFFh, -16..-1). FIXED.
32. NIT: "continuation of stage 3" made explicit (level 2 = stage 3 / LEVEL3); two rename residues. FIXED.
Verified OK: cave trigger condition/effects/level-5 bytes, proximity arming (player-trigger <= 8 unsigned), hit
range, armed/breakable/plain modes, rate limit, flood fill, shipped counts and mode breakdowns per level.

### items-and-scoring.md
33. GAP/WRONG, 5: shipped power-up pieces omit level 0 (one 32h). Now: levels 1, 2, 8 all three; 0 one (32h); 4 one
    (30h); 0Eh two (30h, 31h). FIXED.
34. CONTRADICTION (numbering), 7: "Stage 1/2/3/6" are CurrentLevel indices while progression.json uses 1-based
    stages. Replaced by "Level N" with an explicit note. FIXED.
35. NIT: "(X (X)" residue in the header. FIXED.
Verified OK: pickup dispatch order and every row (sounds, freeing, ret paths), BonusPointTable (A353) and all 112
BonusItemClass points, tally flights (27 iterations, round robin, bp exit), RenderTallyPercent, LoadLevel
zero/halve/double rules, UpdateHud extra-life loop and BONUS flash, IncrementPlayerLives cap.

### level-progression.md / progression.json
36. CONTRADICTION (numbering): "stage 6 would warp to level 0" (level-progression 3) and "'stage 6 has a second
    part'" (progression.json entry_6_note) use the level index while the tables call LEVEL7 "stage 7". FIXED to
    "level 6 (LEVEL7, stage 7)".
37. NIT: four "X (X)" residues. FIXED.
Verified OK: exit remap 2->0Ch, 0Dh->2, 6->0Eh, 0Fh->6; warp/reverse scan; exit/warp/checkpoint counts per level
(content.py); RestartFromCheckpoint snapshot/exception list/marks; death bounce; GameOverPath; ending gate
(UpdatePlayerCollision, level 0Eh); beginner CASTLE gate. Respawn restore lists agree with game-state.md 3.

### bosses.md, entity-kinds.json
38. NIT, bosses 3.3 step 6: on step frames without a part-6a overlap the 6b bounce test also runs (not edited).
39. NIT: 22 "X (X)" residues in state tables. FIXED. Everything else verified (UpdateBossFight, aimed jump,
    hits-to-defeat, defeat 8 frames/36 px, level-5 constants, level-9 window); entity-kinds.json counts match.

### assets.md
40. WRONG, 5.2 and 6.3: THEEND fades only 16 entries (ShowEndingPicture `mov cl,10h`), not 255. FIXED.
41. WRONG, 6.1: startup DAC table ds:287E is black, black, green x3, then ramp 3C3C1C, 3C3C0C, 3C3800, 383000,
    342C00, 342400, 2C2400, 241C00, 201800, 181400, 141000 (not "red, green, blue ... 3C0C3C, 380038"). FIXED.
Verified OK: SQZ size formulas (BACK0/SPRITES/UNION/THEEND/SAMPLE/TITUS headers), frame table (460 frames, 104x70,
156984 / 196230 bytes), LevelPaletteTable, attribute table 28B0, DrawFontChar mapping, ClockYear gates.

### hardware-artifacts.md
42. NIT, 6: terrain entities address blank -> ds:9107. FIXED. Verified OK: PIT/step arithmetic, SlowTickCount
    timeouts, IncrementPlayerLives trap, ShowLateYearCredits/ShowIntroPicture year gates, pool sizes.

### Outside my set (report only)
43. UNSUPPORTED/WRONG, glossary.md line 68 "freeze timer | EnemyTransformTimer | enemies frozen": same error as
    item 1 (not edited: not my document).

## Source-comment fixes for the supervisor (src/ not edited)
- MODULE3 ApplyCollectionRewards header: "the burst and the freeze act from the next frame." ->
  "the reward item and the transform act from the next frame."
- MODULE3 TickCellChangeTimer header: "40h: rock burst (2) and debris (4, frame 136h on level 8 else 0E5h), revealed." ->
  "40h: rock burst (2) and debris toward the attacker (0E5h x4; level 8: 136h x2, quirk: CX is not reloaded on that
  branch), revealed."
- MODULE3 UpdateHopChild header: "state 0Bh waits for YVel > 0 (landed)" -> "state 0Bh waits while YVel > 0
  (until the terrain response zeroes it on landing)".
- MODULE2 LoadLevel header: "SecretCellTotal/Decor" -> "SecretCellTotal/LevelItemTotal"; "LevelItemTotal/Main" (twice)
  -> "LevelItemTotal/SecretCellTotal" (stale CollectTotalMain/Decor rename residue).
- MODULE1 DemoRepeatCount DATA row: ds:287E..28AD is the unlabelled 16-entry startup DAC table read by
  SetStartupPalette (`mov dx, 287Eh`); a label (e.g. StartupDacTable via tools/define.py) would remove the literal.
- Optional: ChildFrameRemapTable comment could note the 13Dh gap.

## Closure (finalization pass)

- Item 38 is fixed in bosses.md 3.3: 6a falls through to the 6b test on step frames without an
  overlap (UpdateLevel5Sequence, `jae loc_6F8F`).
- Item 43 was fixed in the glossary earlier.
- Item 16 is covered by level-format 5.8.
- All 43 items are resolved.
