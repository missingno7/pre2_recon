# SC-LOOP ledger: lifecycle, gameplay tick, global game state

Spec files: docs/specification/game-loop.md, docs/specification/game-state.md.
Proposal: build/proposals/SC-LOOP.txt (validated with `tools/apply.py --dry`).

## Resolved

1. **Tick order and classes.** MainFrameLoop runs 27 calls (game-loop.md 4.1); steps 23..27 only
   when UpdateLevelState returns CF = 0. Evidence: MainFrameLoop body (MODULE1), c/game.c
   MainFrameStep.
2. **Which drawing calls write simulation state.** DrawSpriteObjects (SnowFrameTick `inc word`,
   +5 bit 20h drawn / bit 40h flash clear, +11h countdown -1), UpdateFireflies (NextWindRandom and
   StepRandomSeed draws), UpdateWindAndFlakes (wind script -> SnowWind; 3 NextWindRandom draws per
   tick while SnowWind != 0), UpdateEffectParticles (pool lifetime; AllocDebrisRecord unbounded),
   AnimateTiles (phase advances only while AnimVisibleFlag), RedrawOverlayTiles (GridDirtyFlag ->
   UpdateVerticalCamera), UpdateHud (extra lives). Evidence: those routines; consumers of bit 20h
   listed in game-loop.md 4.3 (UpdatePlayerProjectiles, ProcessPlayerContacts both loops,
   UpdateLaunchedChild, UpdateChargerChild, UpdatePatrolChild, UpdateGroundChild, CullChildAt,
   ApplyBossPartContact, SpawnPlayerBurst).
3. **The frame counter** is SnowFrameTick (word 6BD5h), incremented only in DrawSpriteObjects,
   reset by ResetLevelState. Nested sequences (cave trigger, death bounce) advance it too.
4. **One-tick latencies.** Visibility (prev DrawSpriteObjects), collectable decor list (prev
   BuildEffectDrawList, camera-window culled), input for UpdateObjects (PollInputState runs inside
   UpdatePlayer), death detected in ProcessPlayerContacts (RespawnState 2 -> 1 next tick).
   Evidence: call order + TriggerPlayerRespawnCore + UpdatePlayer tail.
5. **LevelRestart AX.** Boolean: nonzero = new game through RunFrontEnd; 0 = enter CurrentLevel.
   Only values: ProgramEntry NextFreeSegment, UpdateLevelState 0/1, castle 1. Evidence:
   UpdateLevelState (`xor ax,ax` / `inc ax` at loc_4C99 / `mov ax,1`), LevelRestart.
6. **Resets per boundary** (game-state.md section 3), including: continuation and warp-in skip
   ResetItemTally (tallies carry into bonus rooms); score/ExtraLifeBlocks cleared only by
   GameOverPath (carry into the next game after ending or castle); RandomSeed never reset; wind
   generator reseeded only at LevelStart (not on checkpoint respawn); word_A341 per level only.
7. **ResetLevelState coverage.** 6BC4h..6C0Bh includes ShakeRows (6BF8h): the existing comment
   "ShakeRows is not reset" is wrong (corrected in the proposal). Flake fill quirk: word =
   (r2 << 8) | r2 (first draw unused).
8. **Stale-ES fill at loc_01C4.** Map path: ES = A000h, lands in the tile ring 3F40h..5D3Fh which
   EnterLevelView redraws; DATA: only slot-0 bytes +0..+3/+6..+10h end different, no reader
   (readers test +4 first). No logical effect (residual MINOR below).
9. **Start-up semantics and options** (game-loop.md 3): only the first switch counts (/V continues);
   no option changes a gameplay rule; /D is a no-op; CpuClass leaks into passwords and word_78C4.
10. **Respawn restore** (game-state.md 3.2): effect-source frames restored except 7 kinds
    (frame - 35h in {0Dh, 2Ch, 41h, A9h, AAh, B6h, E0h}); secret-cell +3 = FFFFh preserved;
    snapshot aliases ItemTallyCounts/ItemTotal (cleared afterwards).
11. **Cave-trigger tick** updates terrain entities and objects twice and advances SnowFrameTick by
    2 (TryCaveTrigger loc_53D7 sequence).
12. **UpdateHud is gameplay**: returns at once when RespawnState != 0; otherwise converts score
    into lives (DIV 61A8h, IncrementPlayerLives per block, 1UP pop-up via SpawnDebrisElement 0E3h).
13. **Placeholders**: word_0039 = SceneHeapBase (heap mark; ProgramEntry sets; LevelRestart,
    ShowEndingPicture, intro pictures restore NextFreeSegment from it); byte_B198 = ExpertMode
    (RunFrontEnd only writer; readers LevelRestart castle test, UpdateObjects bit-7 entity kinds,
    BuildDecorList); byte_6CA8 = SpecialItemMask (ProcessPlayerContacts loc_854F sets bit frame-2Dh;
    sub_67D7 tests 38h; LevelRestart clears).

## Open

- MINOR: ES at loc_01C4 on the CurrentLevel >= 0Ah paths is not statically determined
  (tools/esflow.py: None). Known: DATA and A000h cases have no effect; a LevelSegment/loader
  segment case would write 2070 bytes of FFFFh into heap that LoadLevel then reloads or that has no
  reader found. Consequence: none expected; omit the fill. Close by tracing ES at the end of
  UpdateLevelState's warp/continuation paths (ClearStaggeredBlocks restores ES? ResetLevelState
  pushes/pops ES) - a bounded emulator run from loc_4C8F would settle it.
- MINOR: GameOverPath sets PlayerFrameWord = 0Dh; no reader found before the next LoadLevel
  rewrites slot 1 (checked RunFrontEnd path, RunLevelIntroScene reads PlayerFrameHigh). Likely a
  presentation leftover; consequence none known.
- MINOR: byte_6BFF set to 1 by sub_67D7 (bonus event), cleared per life; no reader found
  (grep of src/ for byte_6BFF and 6BFFh). Kept as placeholder (owner PLAYER/ITEMS).
- MINOR: boss workspace A3F7h..A425h and LastEffectTick are never reset (see SC-BOSS for the boss
  side). Consequence documented in game-state.md 4.3; whether it changes play after a respawn
  during a boss fight is for bosses.md.
- MINOR: demo replay fidelity also depends on RandomSeed and word_78C4 history, which the log
  does not record; the original demo can diverge from its recording. No guess needed (reproduce
  the state carry-over).

No BLOCKER.

## Terms

| Term | Canonical label(s) | Meaning |
|---|---|---|
| tick | MainFrameLoop iteration, c/game.c MainFrameStep | one simulated and presented frame (24.28 Hz) |
| frame counter | SnowFrameTick (6BD5h word) | +1 per DrawSpriteObjects call, reset per life |
| drawn flag / visibility | render slot +5 bit 20h | set by the sprite pass when inside the 320x176 window; gates next-tick collisions |
| flash flag | render slot +5 bit 40h | hit flash, cleared when next drawn |
| level start | loc_01AB (C LevelStart) | load + reset + first frame |
| new game | LevelRestart with AX != 0 | front end and new-game resets |
| per-life block | 6BC4h..6C0Bh | cleared by ResetLevelState |
| level template | 9203h..A2A7h | copy of 815Eh..9202h taken by LoadLevel, restored per life |
| checkpoint respawn | RespawnPath -> RestartFromCheckpoint | in-place rebuild, CF = 0 |
| game over | GameOverPath | AX = 1, clears score, CurrentLevel = 0 |
| wind generator | NextWindRandom, WindRandA/B/C/Word | shared RNG, reseeded per LevelStart |
| seed generator | StepRandomSeed, RandomSeed | second RNG, never reseeded |
| heap mark | SceneHeapBase (word_0039) | NextFreeSegment value restored per scene |
| expert mode | ExpertMode (byte_B198) | difficulty of the running game |
| special items | SpecialItemMask (byte_6CA8) | 6 collect bits; 3..5 trigger the transform timer |
| transform timer | word_6BE2 | 660-tick power-up after the special items |

## Discrepancies

- pre2_port native_respawn_gate treats UpdateHud (cs:45AF) as pure rendering. Original: it awards
  extra lives and is skipped while RespawnState != 0 (UpdateHud).
- pre2_port treats RedrawOverlayTiles (cs:35A1) as pure render; it sets GridDirtyFlag, which
  selects the vertical camera step table (UpdateVerticalCamera, word_78C4).
- pre2_port widescreen widens the pickup/visibility projection; the original visibility window is
  a game rule (DrawSpriteObjects bit 20h -> ProcessPlayerContacts).
- pre2_port TICK_HZ = 70/3 and loop comment "3-retrace wait at 70 Hz"; original: 3 PIT ticks at
  72.83 Hz = 24.28 Hz (WaitSoundTicks, PIT 4000h in ProgramEntry).
- pre2_port Player.x "12.4 fixed"; original PlayerX/PlayerY are pixels (velocities are 1/16 px,
  `sar 4` in the integrators).
- pre2_port Progress.score_mid "role not evidenced" = ExtraLifeBlocks (UpdateHud).
- pre2_port names byte_6CA8 "utensils_mask" and word_6BE2 a scale/zoom value; original: special
  item bits (only 3..5 read) and the transform timer (sub_67D7, UpdateObjects remap).
- blues p2: frame period 1000/30 ms (30 fps) vs 24.28 Hz; shake moves y by 12 vs PlayerY -= 3
  (UpdateCameraShake); castle check disabled (`&& 0`) vs LevelRestart's beginner castle at 8/9;
  new game does not clear the special-item mask (original LevelRestart does); level_update_panel
  has no RespawnState gate and adds lives directly (original: IncrementPlayerLives, cap 99);
  LevelEndMode tested with `& 0x80` vs original `>= 2` (equivalent for the values 1/FFh written).
  Otherwise blues' per-frame order matches MainFrameLoop.

## For other owners

- PRES / RENDER: SnowFrameTick is the gameplay frame counter (word; label kind says byte).
  UpdateBurstParticles' comment "countdown +11h never decremented (not traced)": DrawSpriteObjects
  decrements +11h for every live record each pass, so the burst items do expire.
- CAMERA / TIME: word_78C4 initial 794Ah, set to 78C6h only on a real start with CpuClass >= 3:
  vertical camera behaviour depends on CPU and history (also in SC-FRONT).
- PLAYER: RespawnRequestFlag (282Fh) = KeyDownTable[3Bh] (F1); with Lives = 0 the F1 path's
  `dec RespawnState` wraps it to FFh. byte_2830 = F2 (EndSignal = 1).
- PLAYER / ITEMS: byte_6BFF has no reader found; BonusFlashTimer = 2Ch on the BONUS event.
- PROG / LEVEL: loc_01AB is the level-start entry (C LevelStart); propose renaming it
  `LevelStart` (not owned by LOOP).
- ENTITIES: AllocDebrisRecord overflow into SideTileClassTable makes UpdateEffectParticles'
  view-culled lifetime gameplay-relevant.
- TIME: word_27F0 (SlowTickCount) drives the idle animation in UpdatePlayerStateIdle (wall-clock
  coupling), already noted by SC-TIME.
- TILES: AnimateTiles advances the phase only while AnimVisibleFlag is set; the SnowWind >= 14h
  test is unsigned.
- PROG: UpdateLevelState's header still says "sub_5237" for ResetItemTally.

## Source edits proposed outside the proposal format

None.
