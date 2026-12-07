# Level progression, transitions, death and game over

Owner: subsystem PROG (semantic-closure pass). Source of truth: src/MODULE3.ASM (UpdateLevelState
cs:4C69..509C, PlayDeathBounce, tally panel), src/MODULE1.ASM (LevelRestart, MainFrameLoop),
ProcessPlayerContacts (exit and warp contacts). C renderings: c/level.c (same names), c/game.c
(LevelRestart). Machine-readable graph: [progression.json](progression.json). Item, score and
tally rules: [items-and-scoring.md](items-and-scoring.md). Triggers: [triggers.md](triggers.md).

Names used here that are proposed by this pass (build/proposals/SC-PROG.txt): LightsOffFlag
(LightsOffFlag), CellChangeMarks (CellChangeMarks), RenderSlot2X.. RenderSlot4Frame (RenderSlot2X..RenderSlot4Frame),
SecretCellsRevealed (SecretCellsRevealed), LevelItemsCollected (LevelItemsCollected), StompPopupFrames (StompPopupFrames).

## 1. State

| State | Where | Type | Meaning, values | Reset |
|---|---|---|---|---|
| CurrentLevel | ds:2D8A | u8 | level id 0..0Fh (section 3). Transiently 0Ch/0Eh during remapped exits, FFh during ENTER CODE | set by the front end, transitions, GameOverPath (0) |
| LevelEndMode | ds:6BE6 | u8 | 0 = playing; 1 = exit touched; FFh = warp touched. UpdateLevelState tests `== 1` and unsigned `>= 2`; no other value is ever written | ResetLevelState (0) |
| RespawnState | ds:6BE4 | u8 | 0 = alive; 2 = death requested this frame; 1 = respawn due. Saturating decrement in UpdatePlayer's tail | ResetLevelState |
| EndSignal | ds:6BE5 | u8 | 0; 1 = game over requested (no lives at death, F2 give-up, demo key abort or demo log end); FFh = game completed (level 0Eh left its range) | ResetLevelState; ShowWorldMapScrollIn end |
| Lives | ds:27D8 | u8 | spare lives; 2 at a new game; HUD shows min(Lives, 9) | LevelRestart AX != 0 |
| Energy | ds:27D6 | u8 | 0..3 hit points; a hit at 0 kills | 3 at every ResetLevelState; 0 at death |
| CheckpointX/Y | ds:6BAD/6BAF | u16 px | respawn position | LoadLevel: LevelStartX/Y; checkpoint contact: PlayerX/Y |
| DemoPlayback | ds:2879 | u8 | demo playback active (nonzero) | RunFrontEnd (0), attract path (1) |
| ExpertMode | ds:B198 | u8 | expert flag latched at the front-end exit (0 = beginner) | RunFrontEnd |
| LightsOffFlag | ds:6C04 | u8 | 1 after a lights-off item, 0 after lights-on (items B5h/B4h) | ResetLevelState |

The whole block ds:6BC4..6C0B (48h bytes: FineScroll .. BossAnimLatch, which includes RespawnState,
EndSignal, LevelEndMode, ShakeMagnitude, the 16-bit frame counter SpritePassCounter, BonusFlashTimer,
PlayerAltModeFlag, the power-up timer EnemyTransformTimer, the fade flags and LightsOffFlag) is zeroed by
ResetLevelState at every level start, level change and respawn.

## 2. Per-frame decision: UpdateLevelState

MainFrameLoop runs the whole frame (objects, player, contacts, triggers, drawing) and then calls
UpdateLevelState before PresentFrame. Return contract:

- CF = 0: the frame continues (UpdateHud, PresentFrame, StepPaletteFade, ApplyCollectionRewards,
  UpdateCameraShake). A checkpoint respawn also returns CF = 0 (AX = 0): the level is rebuilt in
  place and play resumes without LevelRestart.
- CF = 1, AX = 0: jump to LevelRestart with the new CurrentLevel (normal level change).
- CF = 1, AX = 1: LevelRestart for a new game (game over, ending, demo end, CASTLE).

Priority (first match wins; the frame in which the condition arose is drawn but not presented):

1. LevelEndMode = 1: exit (section 4).
2. LevelEndMode >= 2 (FFh): warp. CurrentLevel < 0Ah: CurrentLevel = WarpLevelTable[CurrentLevel],
   ClearStaggeredBlocks, ResetLevelState, CF = 1 AX = 0 (no iris, no tally). CurrentLevel >= 0Ah:
   scan ds:2CF6 upward for the first byte equal to CurrentLevel (no bound, equality only),
   CurrentLevel = that index, then continue as LevelEndMode 1 (section 4).
3. LevelEndMode = 0 and RespawnState = 1: RespawnPath (section 6).
4. EndSignal = 1: LifeLostPath (section 7).
5. EndSignal = FFh: ShowEndingPicture (section 8).
6. Otherwise CF = 0 (AX = 1, ignored).

So an exit or warp touched in the same frame as a death wins over the death; RespawnState wins
over EndSignal.

### Reverse-scan quirk
The scan for CurrentLevel >= 0Ah finds 0Ah, 0Bh, 0Ch at indices 3, 2, 1 and 0Eh at 9. Ids not in
the table run past it: in the initial image 0Dh first matches at ds:2D25 (index 2Fh, CurrentLevel
becomes 2Fh, then 30h) and 0Fh at ds:6F76 (run-time data region; result depends on state). Both
are unreachable with the shipped data: levels 0Dh, 0Eh and 0Fh contain no warp (type 102h) object
(checked by decoding all 16 level files, section 10). A reimplementation may reject them.

## 3. Levels and the progression graph

| id | file | role | entered from | left by |
|---|---|---|---|---|
| 0 | LEVEL1 | stage 1 | new game (MODE), code, game over, demo | exit -> 1 |
| 1 | LEVEL2 | stage 2 | exit of 0; return from 0Ch | exit -> 2; warp -> 0Ch |
| 2 | LEVEL3 | stage 3 (boss) | exit of 1; return from 0Bh | exit -> 0Dh (remapped, no tally); warp -> 0Bh |
| 3 | LEVEL4 | stage 4 | exit of 0Dh (as 2); return from 0Bh (as 2) | exit -> 4; warp -> 0Ah |
| 4 | LEVEL5 | stage 5 | exit of 3; return from 0Ah | exit -> 5 |
| 5 | LEVEL6 | stage 6 (level-5 sequence) | exit of 4 | exit -> 6 |
| 6 | LEVEL7 | stage 7 part 1 | exit of 5 | exit -> 0Fh (remapped, no tally) |
| 7 | LEVEL8 | stage 8 | exit of 0Fh (as 6) | exit -> 8 (beginner: CASTLE) |
| 8 | LEVEL9 | stage 9 (boss), expert | exit of 7 | exit -> 9 |
| 9 | LEVELA | stage 10 (scripted panel), expert | exit of 8 | sparkle warp -> 0Eh |
| 0Ah | LEVELB | bonus room | warp from 3 | warp -> tally of 3 -> 4 |
| 0Bh | LEVELC | bonus room | warp from 2 | warp -> tally of 2 -> 3 (0Dh skipped) |
| 0Ch | LEVELD | bonus room | warp from 1 | warp -> tally of 1 -> 2 |
| 0Dh | LEVELE | stage 3 part 2 | exit of 2 | exit -> tally of 2 -> 3 |
| 0Eh | LEVELF | final run | warp from 9 | leaving range -> ending |
| 0Fh | LEVELG | stage 7 part 2 | exit of 6 | exit -> tally of 6 -> 7 |

Exit remaps (ProcessPlayerContacts loc_882A, type E2h contact, all compare the level read before
any write): 2 -> 0Ch, 0Dh -> 2, 6 -> 0Eh, 0Fh -> 6; then LevelEndMode = 1. A remapped value >= 0Ah
takes the "CurrentLevel + 1 at once" path, so 2 continues in 0Dh and 6 in 0Fh without an exit
sequence; 0Dh and 0Fh finish with the full exit sequence and tally of stages 2 and 6.

WarpLevelTable (ds:2CF6, 10 bytes) = FF 0C 0B 0A FF FF 00 FF FF 0E. Consumers: UpdateLevelState
(above) and LoadLevel, which doubles SecretCellTotal/LevelItemTotal for a level < 0Ah whose
entry is not FFh (levels 1, 2, 3, 6, 9: the stages that have a second part). Entry 6 = 0 is never
used as a destination with the shipped data: level 6 has no type-102h source, the only code that
creates frame 137h is EmitLevel9Sparkles (frame 2137h; RunLevel9Script runs only with
CurrentLevel = 9), and no routine rewrites a source frame to 137h (source frame writers: the
116h->117h key increment, the 118h/119h checkpoint swap, BuildDecorList 11Bh..12Ah, the respawn
snapshot restore). Its effect is the doubling, undone by level 0Fh's halving (items spec).
If it were ever used, stage 6 would warp to level 0 with the world map.

Beginner gate (LevelRestart, before the world map): CurrentLevel 8 or 9 with ExpertMode = 0 shows
CASTLE.SQZ, waits for a button press and release, then LevelRestart AX = 1 (new game; the score
is not cleared). Codes select 0..9 only, so a beginner code for 8 or 9 also lands here.

Demo playback (DemoPlayback != 0): any death goes to GameOverPath after the bounce; an exit runs the
whole exit sequence and then GameOverPath; warps and remapped exits (no exit sequence) do not
test the demo flag and continue the demo in the next level. RunGameOverScreen and
ActivateResourceSlot return at once in demo mode, LevelRestart AX = 1 returns to RunFrontEnd,
which clears the flag.

LevelRestart AX = 0: CurrentLevel < 0Ah gets SetLevelVideoMode and ShowWorldMapScrollIn (which
ends with EndSignal = 0 and LastScanCode = 0); levels >= 0Ah start without the map. Then music
LevelMusicSlot[level], LoadLevel, ResetLevelState, EnterLevelView, first frame.
LevelRestart AX != 0 (new game): fade out, Lives = 2, BonusLetterMask = 0, PlayerAttackPower =
14h, PlayerWeaponType = 0, KeyItemMask SpecialItemMask = 0, music slot 3, RunFrontEnd. Score and
ExtraLifeBlocks are cleared only by GameOverPath: after the ending or the CASTLE picture the next
game starts with the previous score (quirk).

## 4. Exit sequence (LevelTransitionStart, ItemTallyPath, LevelExitNoTally)

Entered with CurrentLevel < 0Ah (after a remap or reverse scan). Steps, in order:

| # | Step | Pacing | Duration |
|---|---|---|---|
| 1 | if LightsOffFlag: FadeOutActive = 0, FadeInActive = 1, PaletteFadeStep = 0 (the dark palette fades back in during the iris) | - | - |
| 2 | RunIrisClose: copies the last drawn frame to the display, empties render slots 2..116, closes an ellipse centred on the player (RENDER spec) | vertical retrace | 48 frames (radius 0E6h, speed 4 +1 every 20 frames) |
| 3 | music slot 0Fh (BRAVO.TRK); player converted to screen coordinates (PlayerX -= CameraCol*16, PlayerY -= CameraRow*16, camera 0,0, FineScroll ignored); PlayerFacing = 0, PlayerVelX = 0; PlayerAltModeFlag = 0; display sprite hidden (PlayerSprite = FFFFh); PlayerAnimPtr = 7BA7h | - | - |
| 4 | walk: each axis moves 2 px toward (3Ch, 0AFh); a difference d = pos - target with 0 <= d < 2 (unsigned test of the signed difference) snaps to the target | PresentFrame (3 ticks) | until both axes snapped |
| 5 | props slide in from X = 168h: RenderSlot2 frame 64h at Y 0AFh, RenderSlot3 frame 62h at Y 94h, RenderSlot4 frame 68h..6Dh at Y 9Bh (AnimateTallyPotFlame: +1 every 4th frame, wraps 6Eh -> 68h); X -= 3 per frame while X > 9Bh | PresentFrame | 69 frames (X ends 99h) |
| 6 | if ItemTotal != 0 (ItemTallyPath): anim 7C6Bh, PlayerVelX = 40h, MotionShift = 2; each frame ApplyPlayerFriction then PlayerX += PlayerVelX sar 4 until that step is 0 | PresentFrame | friction dependent |
| 7 | if ItemTotal != 0: tally flights, anim 7CAFh (items spec section 6) | vertical retrace | until no counts and no flight |
| 8 | LevelExitNoTally: two WaitVerticalRetrace; anim 7BA7h; each frame the three props move X -= 2 and the player X += 2 (3 once RenderSlot2X is negative) until RenderSlot2X <= -34h (signed) | PresentFrame | 103 frames from X 99h |
| 9 | demo playback: GameOverPath. Otherwise CurrentLevel + 1, ResetItemTally, ResetLevelState, CF = 1 AX = 0 | - | - |

Every frame of steps 4..8 clears the draw page (ClearDrawPage), draws the panel ("SCORE" + score,
"LEVEL COMPLETED" + percent: RenderTallyPanel) and the sprite list. Nothing else runs (no objects,
no input). Pacing differs by step: PresentFrame frames are 3 PIT ticks (24.28 frames/s), the iris
and the flight loop advance once per vertical retrace (about 70 Hz).

Quirk (ES): step 9's ResetItemTally runs with ES = A000h left by the earlier drawing, so its
71h-byte clear goes to video memory and ItemTallyCounts in DATA is not cleared; ItemTotal (DS) is.
Unobservable in game state: the counts are always zero here (the flight loop drains them, and a
zero ItemTotal implies zero counts).

## 5. Death detection

TriggerPlayerRespawnCore (called on energy below 0, spikes, out-of-range, hazards): ignored while
RespawnState != 0; with Lives = 0 sets EndSignal = 1; else Lives - 1, Energy = 0, RespawnState = 2.
UpdatePlayer's tail decrements RespawnState (saturating). A death inside UpdatePlayer therefore
reaches RespawnState = 1 in the same frame; a death from ProcessPlayerContacts (after UpdatePlayer)
leaves 2, plays one more normal frame (UpdateHud skipped: it returns while RespawnState != 0), and
becomes 1 at the next UpdatePlayer. A KeyDownF1 death sets 2 and decrements at once.
Out of range in CurrentLevel 0Eh sets EndSignal = FFh instead (the ending). F2 (KeyDownF2) sets
EndSignal = 1 regardless of lives.

## 6. Death bounce and respawn (RespawnPath, PlayDeathBounce, RestartFromCheckpoint)

PlayDeathBounce (60 frames, PresentFrame paced = 180 ticks): sound 7; PlayerHurtTimer = 0;
PlayerFrameWord = 21h (death pose); PlayerVelX = +5 if PlayerX < (CameraCol + 10) * 16
(unsigned), else -5, i.e. toward the view centre column; PlayerVelY = 0Fh. Each frame: hide the
display sprite, UpdatePopupRing, UpdateObjects, UpdatePlayerProjectiles, UpdateBurstParticles,
TickDebrisSlots, AnimateTiles, RedrawOverlayTiles, CopyRingWindowToPage, UpdateEffectParticles,
DrawSpriteObjects, DrawForegroundOverSprites, UpdateFireflies, UpdateWindAndFlakes, PresentFrame;
then PlayerX += VelX; VelY = max(VelY - 1, -10h) (signed); PlayerY -= VelY. The world keeps
moving; there is no input, no contact pass, no camera follow, no HUD. Ends with
ClearStaggeredBlocks.

RespawnPath: PlayDeathBounce; demo playback or EndSignal != 0 -> GameOverPath (so an EndSignal
FFh set in the same frame as a death loses the ending); else RestartFromCheckpoint:

1. Snapshot: the frame word of each of the 70 effect sources (ds:8F1D, stride 7, +4) into
   ds:6C12.. (overwrites ItemTallyCounts and, with the 55AAh end marker, ItemTotal); and for each
   of the 80 cell-change records (ds:8C8D, stride 5) CellChangeMarks[i] = 1 if still pending
   (+3 != FFFFh).
2. ResetLevelState: zero ds:6BC4..6C0B, copy the load template ds:9203 -> 815E (10A5h bytes:
   effect sources, cell-change records, cave and proximity triggers, entity list, terrain
   entities, boss data, LevelFlags), ResetRenderSlots (all render slots empty, fields zeroed),
   level palette, wind/flake/firefly tables, RestoreSceneryMap (proximity-trigger areas of the map
   back to pristine), particles and level-5 projectiles empty, Energy = 3, ScriptPointer.
3. PlayerX/Y = CheckpointX/Y; EnterLevelView (camera and reveal; RENDER).
4. Restore each source's frame word from the snapshot, except when the template frame's
   (frame - 35h) LOW BYTE is 0Dh, 2Ch, 41h, A9h, AAh, B6h or E0h: those keep the template value,
   so weapon pickups (0Dh, B6h, 2Ch, E0h), smart bombs (A9h, AAh) and the flying pickup 41h
   reappear even if collected. (Low-byte compare: any template frame congruent mod 100h would
   match; none exists in the shipped levels.)
5. Records whose mark is 0 (applied before death) get +3 = FFFFh again: revealed secret cells
   stay revealed (the map was never restored there).
6. ResetItemTally (ES = DATA here): ItemTallyCounts[0..70h] and ItemTotal zeroed. Bytes
   ds:6C83..6C9D keep snapshot words (never read).
7. CF = 0, AX = 0: play continues in the same frame (UpdateHud etc.).

Kept across a respawn: score, ExtraLifeBlocks, Lives (already decremented), BonusLetterMask,
KeyItemMask (SpecialItemMask), PlayerWeaponType, PlayerAttackPower, CheckpointX/Y, collected-percent
counters and totals, CurrentLevel, opened exits (117h restored from the snapshot), checkpoint
states, collected items (FFFFh restored), revealed secret cells, the level-5 setup bytes
Level5HitRecoil..A32C. Reset: Energy 3, all enemies/entities, terrain entities, boss (state and
energy from the template), cave and proximity triggers (re-armed, map areas restored),
LevelFlags, alt (flying) mode, the power-up timer, lights (LightsOffFlag 0, level palette),
particles, debris, dropped items in the effect pool (a boss key not yet picked up is lost; the
boss is restored and can drop it again), item tally (lost: dying forfeits the end-of-level
tally bonus of everything collected so far, including the first part of a two-part stage).

## 7. Life lost and game over (LifeLostPath, GameOverPath)

LifeLostPath (EndSignal = 1): NextFreeSegment = LevelSegment (memory reuse for the game-over
screen), PlayDeathBounce, then GameOverPath. GameOverPath: TryShowIntroKeyed (Ctrl+Alt+E gate;
result ignored), music slot 11h, RunGameOverScreen (returns at once in demo), PlayerFrameWord =
0Dh, CurrentLevel = 0, ScoreLow = ScoreHigh = 0, ExtraLifeBlocks = 0, ResetItemTally (ES = DATA:
effective), CF = 1 AX = 1. Lives are reset by LevelRestart AX = 1, not here. F2 and demo aborts
take this path even with lives left. There is no special case for bonus rooms or continuation
levels: a death there respawns at that level's start or checkpoint like anywhere else.

## 8. Ending (ShowEndingPicture)

EndSignal = FFh (only from UpdatePlayerCollision in CurrentLevel 0Eh): SetLevelVideoMode,
NextFreeSegment = SceneHeapBase, load THEEND.SQZ (ds:6BA0), fade it in (16 entries), wait for a
button press and release, fade out, ShowIntroPicture, CF = 1 AX = 1. CurrentLevel, score and
ExtraLifeBlocks are not reset (the front end sets CurrentLevel; the score carries into the next
game).

## 9. Ordering requirements a reimplementation must keep

- The decision is taken after the frame's drawing but before PresentFrame; the exit iris starts
  from that undisplayed frame.
- Exit/warp beat death; respawn beats game over; LevelEndMode is only cleared by ResetLevelState,
  so it acts exactly once.
- The checkpoint snapshot is taken after the death bounce (60 frames of object updates).
- LoadLevel's percent totals depend on the previous level (items spec section 5): the order
  stage -> second part -> back is observable.
- The tally hands out at most one item per 8 frames (SpritePassCounter & 7 = 0) and flights land in
  27 frames: at most 4 flights exist at once.

## 10. Evidence and method

ASM: UpdateLevelState, LevelTransitionStart, ItemTallyPath, LevelExitNoTally, RespawnPath,
RestartFromCheckpoint, LifeLostPath, GameOverPath, ShowEndingPicture, PlayDeathBounce
(MODULE3); LevelRestart, MainFrameLoop (MODULE1); ProcessPlayerContacts loc_882A/loc_8859;
TriggerPlayerRespawnCore; UpdatePlayer tail; UpdatePlayerCollision loc_5B18; RunFrontEnd;
RunIrisClose (loop at loc_32C5). Level contents: every LEVELn file was loaded with the oracle's
own LoadLevel in tools/emu.py (tests/render.py level_state, the same method as
build/audit/content.md) and the effect sources (types = (frame & 1FFFh) - 35h), cave, proximity
and cell-change records were listed. Warp objects (type 102h): levels 1, 2, 3 (one each), 0Ah
(3), 0Bh (1), 0Ch (2); none elsewhere. Open exits (E2h) present at load: levels 6 (2), 0Dh (1),
0Fh (2); dormant exits (E1h): 0, 1, 2, 3, 4 (2), 5, 7, 8, 0Dh. Exit keys (type 2Eh) placed: 0,
1, 3, 4 (2), 7, 0Dh; dropped by code: boss levels 2 and 8, the level-5 sequence.
