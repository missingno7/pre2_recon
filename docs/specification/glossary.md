# Glossary (canonical terminology)

Terms used across docs/specification. A term in the Term column has exactly one meaning; where the
historical sources used one word for several things (tick, glyph), the entries are split.
Labels are the ASM labels in src/ (identical names in c/).
Level indices are 0-based (CurrentLevel 0..0Fh); stage numbers shown to the player are 1-based.

| Term | Label(s) | Meaning | Spec |
|---|---|---|---|
| activity gate | BossDistX <= 190h, dY <= FAh | outside it only motion and gauge run | bosses.md |
| aggression counter | BossCounter | drives state 1 -> 2/3 and state 3 -> 7 | bosses.md |
| alt mode | PlayerAltModeFlag, AltStateHandlers | vehicle mode (pickups 41h..4Ah) | player.md |
| animated triple | tile ids t, t+1, t+2 with bit 80h on t | three frame cycle (AnimPhase*Table) | animation.md |
| archive slots | game-over slots 11, 12 | front-half copies of the creatures | frontend.md |
| attack lock | AttackAnimLock | 40h until the release frame of an attack | player.md |
| attract | RunFrontEnd idle path, RunLevelIntroScene | MENU2 picture + chase scene, then the demo level | frontend.md |
| band | CameraBandTopRow | top row of the camera snap band | camera.md |
| blink | RS_BLINK (+11h); PlayerHurtTimer is slot 1's | saturating countdown decremented by every DrawSpriteObjects pass; while nonzero the sprite is drawn normally only when SpritePassCounter & 3 == 0 and as a black silhouette (PlanePassMode 0) in the other 3 passes of 4; it is still marked drawn | rendering.md |
| block (B) / tracker tick | SbIrqHandler, TrackerTick | 168 samples at 1e6/119 Hz = 19.992 ms | audio.md |
| boss part P0..P4 | BossPart0X..BossPart4Frame (A403..A420) | pose triples; P0 = anchor (BossX, BossY) | bosses.md |
| boss slots | BossSlot103X..BossSlot107Flags (render slots 103..107) | drawn parts; slot 103 = P4 | bosses.md |
| burst particle | slots 23..54, SpawnEffectBurst | debris/sparks with gravity and bounce | effects.md |
| busy | entity flag 04h | child alive; spawner not run | entities.md |
| button | InputFire | Enter, Space, scancode 74h or 57h (live), or the recorded bit | input.md |
| camera | CameraCol, CameraRow, FineScroll | top-left of the view: whole tiles + vertical pixel offset | camera.md |
| cave trigger | TryCaveTrigger, ds:8367 (20 x 7) | crouch-activated tile trigger: camera/player teleport (hidden passage) | triggers.md |
| chain dot | DebrisRecord (ds:7DE6), AllocDebrisRecord, SpawnDebrisLine | one-frame rope pixel | entities.md |
| checkpoint respawn | RespawnPath -> RestartFromCheckpoint | in-place rebuild, CF = 0 | game-state.md |
| checkpoint | CheckpointX/Y, type 0E4h | respawn position | level-progression.md |
| child | render slots 11..22 (4FD0h), RS_* | live enemy instance owned by one entity | enemies.md |
| ChildDeath | loc_7CFF | free the child, clear busy, timer 0, retire unless keep | entities.md |
| closing bands / column reveal | ClearStaggeredBlocks, RevealLevelColumns | entry/cave blank and reveal | effects.md |
| code cheat | loc_9A27 hash | history DEAD/ADDE C0DE F00D unlocks code 00NN -> index NN-1 | passwords.md |
| code history | CodeHistory0..2 | the last three rejected codes, oldest first | passwords.md |
| collectible | raw frame 6Eh..75h, 80h..DBh | effect source counted by LevelItemTotal | items-and-scoring.md |
| creatures | game-over slots 31..33 | three orbiting animated sprites around the decor | frontend.md |
| dark-zone fade | StepPaletteFade, FadeOutActive, FadeInActive, PaletteFadeStep, ds:ACB7 | palette blend toward/away from the dark palette | effects.md |
| dead zone / target row | VScrollTargetRow, VScrollActive, HScrollDir | follow state machines | camera.md |
| demo playback | DemoPlayback = 1 | attract-mode replay of the input log | input.md |
| demo start level / mode | DemoStartLevel, DemoExpertFlag | the logged game's stage and mode | input.md |
| demo | DemoPlayback = 1 | PollInputState decodes the log; all ActivateResourceSlot no-ops; RunGameOverScreen returns | input.md |
| drawn flag | render slot +5 bit 20h (frame word bit 13, 2000h) | set by the sprite pass when the slot reached the blitter (inside the 320x176 window); gates next-tick collisions; also drawn bit in SC-ENT | rendering.md |
| drop-through | GroundTileReleaseLand, LandingBlockTimer | type 5 floor, Down within 4 frames | physics-and-collision.md |
| dying state | child state FFh, loc_7CDA (child state dispatch) | burst or knockback fall, then ChildDeath | entities.md |
| effect draw list | render slots 55..74, sources ds:8F1D | camera-windowed copy of effect sources, also the pickup contact list | rendering.md |
| effect source | ds:8F1D, 70 x 7 | static object placed by the level (pick-ups, checkpoints, warps, scenery); frame word +4 | level-format.md |
| effect voice | SfxPlayPos, SfxBytesLeft, StartSoundEffect | the single sound-effect stream | audio.md |
| end marker | word 55AAh in the log | ends playback (EndSignal 1) | input.md |
| end signal | EndSignal | 1 game over request, FFh ending (level 0Eh only) | level-progression.md |
| energy | Energy, EnergyPieces | hearts 0..3, pieces 0..5 (6 per heart) | player.md |
| entity | EntityArena (ds:8489), ENT_* | static spawn point from the level file; spawns at most one child | entities.md |
| exit sequence | LevelTransitionStart, ItemTallyPath, LevelExitNoTally | iris, walk, props, tally, walk-off | level-progression.md |
| expert mode | ExpertMode | difficulty of the running game | game-state.md |
| expert-only | ENT_KIND bit 7, ExpertMode | entity skipped unless ExpertMode == 1 | entities.md |
| ExpertFlag / ExpertMode | ds:B197 / ds:B198 | menu choice / the copy the game reads | frontend.md |
| fade entry count | FadeEntryCount (cs) | palette entries faded (16/160/255) | hardware-artifacts.md |
| file graphic / UNION graphic | (none) | 128-byte planar 16x16 tile, 4 planes x 32 bytes | assets.md |
| fireflies | ds:6EA9 records | 20 decorative points that follow the player | effects.md |
| flakes | FlakeTable | 256 snow flake screen addresses | effects.md |
| flash | render slot +5 bit 40h (frame word bit 14, 4000h) | one-frame white all-planes silhouette at the next pass that reaches the blitter (hit feedback); cleared when next drawn | effects.md |
| flight / glide | PlayerAirFlags | bit 0 flying; ==1 glide gravity; bit 1 dive | player.md |
| font glyph | ALLFONTS record | 48 bytes: 4 planes x 12 rows | assets.md |
| foot / ground / head cell | UpdatePlayerTileContact | map cell of the feet, below, above | physics-and-collision.md |
| frame counter | SpritePassCounter (6BD5h word) | global gameplay frame counter, +1 per DrawSpriteObjects call, reset per life | rendering.md |
| frame grid / slip | LastFrameTick, FrameKeptPace | the 3-tick schedule; slip = advance >= 4 ticks, not recovered | timing.md |
| frame table | FrameWidths, FrameHeights, FrameHotX, FrameHotY | EXE data, stride 2 | hardware-artifacts.md |
| frame | PresentFrame, MainFrameLoop, WaitSoundTicks | one simulation step: 3 timer ticks on the tick grid (24.28 Hz SB, 21.88 Hz AdLib) | timing.md |
| game over | GameOverPath | AX = 1, clears score, CurrentLevel = 0 | game-state.md |
| gauge | SetGaugeSprites, render slots 108..115 | HUD sprites, frame 135h, screen space | bosses.md |
| grid dirty | GridDirtyFlag | an overlay-class tile is (or was recently) in view | rendering.md |
| ground type | GroundTypeTable, GroundTileHandlers | 0..6 per tile id | physics-and-collision.md |
| guard part | BossGuardPartSlot (P3) | hurts the player; frames 19Ch/19Dh block weapons | bosses.md |
| head class | CeilingTileHandlers | TileFlagsTable & 0Fh: 0, 1 bump, 2 deadly | physics-and-collision.md |
| heap mark | SceneHeapBase | NextFreeSegment value restored per scene | game-state.md |
| hit invulnerability | BossHitTick, SpritePassCounter | 22-frame window between damaging hits | bosses.md |
| hurt timer | PlayerHurtTimer | blink countdown; >= 16h forces the hurt state | player.md |
| input log | InputLog, InputLogCursor | the (value, count) demo log at 003F | input.md |
| iris | RunIrisClose, Iris* | level-exit circular close | effects.md |
| item total | ItemTotal | count of tally items collected this level (0 skips the tally) | items-and-scoring.md |
| joint table | BossJointTable (A6ED), FindBossJointOffset | child offset per (parent frame, child frame) | bosses.md |
| keep | entity flag 02h | entity survives its child's death (generator) | entities.md |
| key table | KeyDownTable, KeyDown* (e.g. KeyDownF1) | per scan code FFh down / 00h up, written by KeyboardIsr | input.md |
| key | pool particle frame 63h (type 2Eh) | opens exits 116h -> 117h | bosses.md |
| KillPopupCounts | KillPopupCounts | popups per kill by pogo count | enemies.md |
| kind | ENT_KIND & 7Fh | 0..12; indexes EntityHandlerTable and ChildHandlerTable | entities.md |
| last byte | LastScanCode | last byte from port 60h (make, break or prefix); 0 = consumed | input.md |
| leaf | L5Projectile, mirror slots 98..102 | falling level 5 hazard | bosses.md |
| level 5 tree | UpdateLevel5Sequence, Level5Phase | three-phase scripted boss of level 5 | bosses.md |
| level 9 boss | RunLevel9Script, Level9BossEnergy | tile-picture boss, 24 hits | bosses.md |
| level code | ComputePasswordCode | rol16(((i^55A3h)*BiosSeed), CpuClass), i = stage + 10*expert | passwords.md |
| level end mode | LevelEndMode | 0 playing, 1 exit touched, FFh warp touched | level-progression.md |
| level items collected | LevelItemsCollected | percent numerator part 2 (placed items) | items-and-scoring.md |
| level start | LevelStart | load + reset + first frame | game-loop.md |
| lights off | LightsOffFlag | darkened palette active, restored at exit | effects.md |
| logical inputs | InputLeft/Right/Up/Down/Fire/Look | the six per-poll inputs | input.md |
| look | InputLook | keypad 5 / joystick button 2: look-around in the idle state | input.md |
| lowered op | BossOpByte bit 6 | P1 + 2 px, P2..P4 + 1 px | bosses.md |
| machine profile | BiosSeed, CpuClass | the two machine inputs of the level codes | passwords.md |
| map marker | sprite frame 457, MapMarkerFrame* | 40 x 34 px stamp | frontend.md |
| map node | MapNodeTable[level] | stage position on the world map, pixels | frontend.md |
| map pattern screen | RunCallbackMapScreen | MODE / ENTER CODE screen with a scrolling pattern | frontend.md |
| new game | LevelRestart with AX != 0 | front end and new-game resets: lives 2, masks cleared, music slot 3 (also fresh start in SC-FRONT) | game-state.md |
| op / animation script | BossOpTable (A571), BossAnimScripts (A427), BossAnimPtr, BossAnimCursor | 20-byte pose op; byte script of ops and jumps | bosses.md |
| overlay sprite | RenderSlots slot 0, PlayerOverlayBlink | weapon/vehicle sprite and melee hitbox | player.md |
| panel glyph | script byte 00h..7Fh, DrawLevel9Panel | level 9 boss panel picture index (2 = defeated) | bosses.md |
| part A / B / C | Level5PartAPose (107/106), Level5PartBPose (105/104), Level5PartCFrame (103) | tree components; targets of phases 2 / 1 / 0 | bosses.md |
| password digit sources | frames 11Bh..12Ah | sixteen hex-digit glyph sprites set by BuildDecorList | level-format.md |
| pause | WaitWhilePaused, KeyDownP | P press/release/press/release wait inside UpdatePlayer | input.md |
| per-life block | 6BC4h..6C0Bh | cleared by ResetLevelState | game-state.md |
| percent totals | SecretCellTotal, LevelItemTotal | denominators; zero/halve/double rules in LoadLevel | items-and-scoring.md |
| period / timer | ENT_PERIOD, ENT_TIMER, TickEntityTimer | elapsed when (timer >> 2) >= period | entities.md |
| pitch step | AltMomentumStep, AltPitchFrames | 0..6, 3 = level | player.md |
| player record | RenderSlots slot 1, PlayerX.. | 18-byte record at ds:4F1C, drawn as a sprite | player.md |
| PlayerBoxSpawnIndex / Offsets | PlayerBoxSpawnIndex / PlayerBoxSpawnOffsets | kind 10 X offset ring | entities.md |
| point particles | DebrisRecord (ds:7DE6) | one-frame white dots | effects.md |
| poll | PollInputState | one sampling (live) or one log step (playback) | input.md |
| pose step / rest | Level5StepTimer, Level5StepsLeft | tree animation cadence | bosses.md |
| press-release wait | WaitForButtonPressRelease | wait for fire/F4 press, then for release (also button wait in SC-INPUT) | input.md |
| pristine bank | NextFreeSegment:0, SavePristineTriggerRows, RestoreSceneryMap | original map rows of the proximity triggers, saved after load and restored every reset | triggers.md |
| proximity trigger | UpdateProximityTriggers, ds:83F3 (15 x 10) | sliding tile block that rises once when the player approaches (also rising block in SC-PROG) | triggers.md |
| recovery | AttackRecoveryTimer, WeaponRecoveryTime | input lockout after a release | player.md |
| render slot | ds:4F0A + 12h*i | 18-byte record drawn by the sprite pass (RECORDS.INC) | rendering.md |
| reset template | 9203h..A2A7h (snapshot of 815Eh..9202h); also level template in SC-LOOP | 10A5h bytes copied by LoadLevel, restored per life by ResetLevelState | game-state.md |
| resource slot | ResourceSlotList, ResourceSizeKb, ResourceFlags, PageInResource, ActivateResourceSlot | one of 18 cached files, indexed by resource-name-table index; music slots are TRK files | assets.md |
| respawn state | RespawnState | 2 dying (counts down), 1 run respawn path, 0 alive | level-progression.md |
| retired | ENT_SPRITE = FFFFh | entity ignored until ResetLevelState | entities.md |
| retrace (R) | WaitVerticalRetrace, WaitNextVerticalRetrace, WaitVerticalRetraceStart | display refresh, 70.0863 Hz | timing.md |
| row | SongRow, SongSpeed | SongSpeed tracker ticks | audio.md |
| schedule | Level9Schedule (A4F9), Level9ScheduleCursor, Level9RepeatsLeft | sequence of {script, loop count} | bosses.md |
| score popup | slots 75..90, SpawnDebrisElement, TickDebrisSlots | rising score/bonus sprite; score added at spawn | items-and-scoring.md |
| debris (label word only) | DebrisRecord, AllocDebrisRecord, SpawnDebrisLine; SpawnDebrisElement, TickDebrisSlots, LastDebrisSlot; SpawnFourDebrisParticles, RandomDebrisFrame | historical label word with three unrelated meanings: the chain-dot pool (ds:7DE6), the score pop-up slots (75..90), and burst particles with rock or item frames. The documents use those three terms, never "debris" alone. | this glossary |
| script | ChildScriptTable (ds:A871) | per-kind, per-sprite frame/event word lists | entities.md |
| ScriptFrameFlags | ScriptFrameFlags | event bits 13..15 of this frame's script command, OR the low byte of EnemyTransformTimer | entities.md |
| secret cell | cell-change record (ds:8C8D, 80 x 5), CellChangeMarks | camouflaged map cell revealed by a shot or hit | triggers.md |
| secret cells revealed | SecretCellsRevealed | percent numerator part 1 | items-and-scoring.md |
| seed generator | StepRandomSeed, RandomSeed | second RNG: ror3(x + 9248h), never reseeded | random.md |
| shake | ShakeMagnitude, ShakeRows | decaying vertical jolt; image shift of the next frame | effects.md |
| shared tile sheet | UNION.SQZ, TileSheetSegment | 544 x 128-byte tiles | hardware-artifacts.md |
| side class | SideTileHandlers | 0 free (fireflies), 1 wall, 2 deadly | physics-and-collision.md |
| slow tick (S) | SlowTickCount, SlowTickDivider, loc_17C0 | every 4th tick (18.2065 Hz SB) | timing.md |
| sound on / module ready | SoundState bits 0 / 1 | F3 user switch / song loaded and chain started | audio.md |
| sparkle | EmitLevel9Sparkles, frame 2137h (type 102h) | finale warp items | bosses.md |
| speaker record | SpeakerSequencePtr, ds:1037 | 10-byte linear divisor sweep | audio.md |
| special items | SpecialItemMask | 6 collect bits; 3..5 trigger the transform timer | items-and-scoring.md |
| sprite boss | UpdateBossFight, BossState | the five-part boss of levels 2 and 8 | bosses.md |
| sprite pass / visibility pass | DrawSpriteObjects | per-call walk of the 116 render slots that sets drawn flags, ticks blink, increments the frame counter | rendering.md |
| sprite sheet | SPRITES.SQZ, SpriteDataSegment | 460 planar frames | assets.md |
| SQZ file | LoadSqzFile | any compressed asset (3 codecs) | assets.md |
| state block | ds:7E5E..9202, 13A5h bytes | the part of the level file copied into DATA by LoadLevel | level-format.md |
| step tables | VScrollStepTable, VScrollCoarseStepTable, VScrollDirtyStepPtr | distance -> vertical scroll step | camera.md |
| stomp / pogo count | child +10h bits 0..1 / 2..5 | contact counters; pogo count picks KillPopupCounts | enemies.md |
| strike part | BossStrikePartSlot (P4) | hurts the player | bosses.md |
| sub-pixel velocity | PlayerVelX, PlayerVelY | 1/16 px per frame; integrated with sar 4 | physics-and-collision.md |
| tally flight | 52E8h draw list, ItemTallyCounts | collected item falling into the pot, scored on landing | items-and-scoring.md |
| tally render slots | RenderSlot2X.., RenderSlot3*, RenderSlot4* (slots 2..4) | the three props of the tally screen | items-and-scoring.md |
| terrain entity | ds:9107 (16 x 15), UpdateTerrainEntities | moving or falling platform record | entities.md |
| terrain response | UpdateObjectTerrain, flag 08h | gravity, ground snap and slope, bounce, wall turn or climb | physics-and-collision.md |
| tile index table | TileIndexTable (ds:25CE) | 256 words: file graphic / UNION graphic / unused per tile id; first 512 bytes of the level's post-map block | level-format.md |
| timer tick (T) | TimerTickCount, loc_07AD | one timer interrupt: 16384 PIT clocks = 72.826 Hz (AdLib sample player: 142*128 clocks); 3 T = one frame, 4 T = one slow tick | timing.md |
| traction | MotionShift | 0..3; divides acceleration and friction by 2^n | physics-and-collision.md |
| trail ring | slots 6..10, UpdatePopupRing, PopupRingHead | player afterimage ring | effects.md |
| transform remap | ChildFrameRemapTable (ds:A801), EnemyTransformTimer | enemy-child frame substitution (script held) while EnemyTransformTimer runs; shipped ranges cover 138h..194h except 13Dh | entities.md |
| transform timer | EnemyTransformTimer | 660-frame utensil reward: remapped enemies, contact kills them (not a freeze) | items-and-scoring.md |
| variant block | NextFreeSegment after LoadLevelTileSet | the memory following the map: tile index table, tile graphics, state block | level-format.md |
| wanderer scratch | WanderStepX, WanderStepY, WanderDistSqLow, WanderDistSqHigh | wanderer scratch | enemies.md |
| warp table | WarpLevelTable (2CF6h) | warp destinations and two-part-stage marker | level-progression.md |
| weak part | BossWeakPartSlot (P2) | the only damageable part; the player bounces on it | bosses.md |
| wind generator | NextWindRandom, WindRandA, WindRandB, WindRandC, WindRandWord | shared 4-byte mixing RNG (mixer in SC-PRES), reseeded per LevelStart | random.md |
| wind | SnowWind, ScriptPointer, ScriptFrameCounter, LevelScriptTable | level-0Fh wind script; pushes the player | effects.md |
