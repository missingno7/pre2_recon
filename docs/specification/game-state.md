# Global game state: ownership, lifetimes, resets (specification)

Owner: semantic-closure worker LOOP. Companion of [game-loop.md](game-loop.md) (lifecycle and
tick). Addresses are DATA offsets (ds:XXXX). Names proposed by LOOP: `SceneHeapBase` (SceneHeapBase),
`ExpertMode` (ExpertMode), `SpecialItemMask` (SpecialItemMask). Subsystem detail lives in:
[player.md](player.md), [physics-and-collision.md](physics-and-collision.md),
[items-and-scoring.md](items-and-scoring.md), [triggers.md](triggers.md), [bosses.md](bosses.md),
[level-progression.md](level-progression.md), [level-format.md](level-format.md),
[timing.md](timing.md), [input.md](input.md), [frontend.md](frontend.md), [audio.md](audio.md),
[passwords.md](passwords.md), and the entity and rendering specifications (entities.md,
rendering.md) where they exist.

## 1. Lifetime classes

Every DATA label in section 8 carries one of these classes. A reimplementation can map each class
to one structure with one reset point.

| Class | Meaning | Reset point |
|---|---|---|
| C | constant table (image data, never written) | none |
| S | session state: set at start-up or by the front end and kept, or never reset at all | program start (image value) |
| G | game state: survives levels and lives | new game (LevelRestart AX != 0) and/or GameOverPath (per variable, section 3) |
| L | level state: built when a level is loaded | LoadLevel / LevelStart |
| F | life state: rebuilt at every level entry and checkpoint respawn | ResetLevelState (+ ResetRenderSlots) |
| T | scratch: written before read within one call or one tick | none needed |
| X | screen-local: front end, map, iris, game-over, picture screens | the screen itself |
| P | platform: memory manager, sound driver, video pages, joystick calibration | none (not game semantics) |
| U | unused / unknown | - |

Suffixes: `*` = exceptions noted in section 3 or 7; `L5` = level-5 sequence state (section 7).

## 2. Reset routines (exact coverage)

| Routine | Writes | Evidence |
|---|---|---|
| ProgramEntry (start-up part) | SceneHeapBase, ForegroundTileSegment, FontSheetSegment, NextFreeSegment, input log 003Fh..083Eh from KEYB.SQZ; everything else keeps its image value until the routines below run | MODULE1 ProgramEntry |
| LevelRestart, AX != 0 (new game) | Lives = 2, BonusLetterMask = 0, PlayerAttackPower = 14h, PlayerWeaponType = 0, SpecialItemMask = 0 | LevelRestart |
| RunFrontEnd | DemoPlayback = 0, InputLogCursor = 0, DemoInputValue/287D = 0; game start: input log 003Fh..083Dh = 55AAh words, then 083Eh = CurrentLevel, 083Dh = ExpertMode = ExpertFlag, VScrollDirtyStepPtr = 78C6h if CpuClass >= 3; demo start: DemoPlayback = 1, CurrentLevel = [083Eh], ExpertMode = [083Dh]; SlowTickCount (idle timer) | RunFrontEnd, loc_8EFD, loc_8F29 |
| ShowWorldMapScrollIn | EndSignal = 0, LastScanCode = 0 (levels < 0Ah only) | frontend.md |
| LoadLevel(AL) | CurrentLevel = AL; levels <= 0Ah: LevelItemTotal = SecretCellTotal = SecretCellsRevealed = LevelItemsCollected = 0, above 0Ah: the two totals halved; 7E5Eh..9202h = FFh then loaded (tile tables, entity/trigger/effect/secret/terrain/boss blocks); render slots 1..115 = FFFFh words; LevelSegment, TileSheetSegment, MapRows, tile cache, backdrop, sprite tiles, AnimTileFlags and the animated-tile tables, TileClassTable; ScriptPointer, ScriptFrameCounter = 0; CheckpointX/Y = LevelStartX/Y; the per-life template 815Eh..9202h copied to 9203h; collect totals computed | LoadLevel (header steps 1-9) |
| ResetLevelState | 6BC4h..6C0Bh (48h bytes) = 0 (section 4.2 lists the block); template 9203h -> 815Eh (10A5h bytes); SubAnimKey = 0; PrevCameraCol = 55AAh; PopupRingHead = 4F76h; ResetRenderSlots; SetLevelPalette; FlakeTable (256 words, 512 wind-generator draws); 6EA9h..6F48h fireflies = 55AAh words (50h words); RestoreSceneryMap (map patches from NextFreeSegment); 7DE6h..7E5Dh = FFh (20 debris particles); 7DAFh..7DE5h = FFh (5 level-5 projectiles); Energy = 3; Level9ScriptPtr = FFFFh; ScriptPointer = LevelScriptTable[CurrentLevel]; ScriptFrameCounter = 0 | ResetLevelState |
| ResetRenderSlots | words 4F1Ch..5731h = 0 (slots 1..115); then all 116 slots +4 = FFFFh, +11h = 0; PlayerX/Y = LevelStartX/Y | ResetRenderSlots |
| LevelStart tail (LevelStart) | PlayerBoxSpawnIndex = 0, SpawnSideToggle = 0, WindRandA/B/C = 05h/22h/86h, WindRandWord = E58Dh, LastScanCode = 0; HUD caches via DrawStatusBarBackground | LevelStart, DrawStatusBarBackground |
| ResetItemTally | 6C12h..6C82h (71h bytes, ItemTallyCounts) = 0, ItemTotal = 0 | ResetItemTally |
| RestartFromCheckpoint | snapshot -> ResetLevelState -> PlayerX/Y = CheckpointX/Y -> EnterLevelView -> restore (section 3.2) -> ResetItemTally | RestartFromCheckpoint |
| GameOverPath | PlayerFrameWord = 0Dh, CurrentLevel = 0, ScoreLow = ScoreHigh = ExtraLifeBlocks = 0, ResetItemTally | GameOverPath |
| RunLevel9Script | when Level9ScriptPtr = FFFFh: re-initialises Level9ScheduleCursor, Level9BossEnergy (18h), Level9RepeatsLeft/A516 (sentinel-driven per-life reset) | RunLevel9Script |
| TryCaveTrigger (level 5) | Level5HitRecoil..Level5StepsLeft (level-5 sequence) initialised, 5570h..55D8h (69h bytes) = FFh, LevelFlags &= 1 | TryCaveTrigger |

## 3. Reset matrix per boundary

`x` = reset/rebuilt, `-` = kept, `*` = see note.

| State | Program start | New game (front end) | Level start (any LevelStart) | Exit to next level (< 0Ah) | Continuation / warp in / warp out | Checkpoint respawn | Game over | Ending | Demo start / end |
|---|---|---|---|---|---|---|---|---|---|
| Lives | image 0 | x (2) | - | - | - | -1 at death | - (next new game sets 2) | - | as new game |
| Energy | image 0 | - | x (3) | x | x | x (3) | - | - | - |
| ScoreLow/High, ExtraLifeBlocks | 0 | **-** (quirk) | - | - | - | - | x (0) | **-** | start: -; end: x (GameOverPath) |
| BonusLetterMask, SpecialItemMask | 0 | x | - | - | - | - | - | - | start: x |
| PlayerAttackPower, PlayerWeaponType | image | x (14h, 0) | - | - | - | - | - | - | start: x |
| CurrentLevel | image 0 | x (front end) | (input) | +1 | table / +1 | - | x (0) | - (front end overwrites) | log byte 083Eh |
| ExpertMode | 0 | x | - | - | - | - | - | - | log byte 083Dh |
| ItemTallyCounts, ItemTotal | 0 | - | - | x | continuation and warp in: **-** (the tally carries into and through bonus rooms); warp out: x (it runs the stage exit sequence, which ends with ResetItemTally) | x | x | - | - |
| SecretCellTotal/Decor, SecretCellsRevealed/2A7A | 0 | - | x (LoadLevel; halved above 0Ah) | x | x / halved | - | - | - | - |
| CheckpointX/Y | 0 | - | x (LevelStartX/Y) | x | x | - (the respawn target) | - | - | - |
| Level tables 7E5Eh..815Dh, tile cache, map | - | - | x | x | x | - (map patches only: RestoreSceneryMap) | - | - | - |
| Mutable level block 815Eh..9202h (entities, triggers, effect sources, secret cells, terrain entities, boss) | - | - | x (template) | x | x | x, then partial restore (3.2) | - | - | - |
| Per-life block 6BC4h..6C0Bh | 0 | - | x | x | x | x | - | - | - |
| Render slots, flakes, fireflies, particles, L5 projectiles | 0 | - | x | x | x | x | - | - | - |
| Wind generator (WindRand*) | 05h/22h/86h/E58Dh | - | x (after ResetLevelState) | x | x | **-** | - | - | - |
| RandomSeed | 1234h | - | - | - | - | - | - | - | **never** |
| Camera (CameraCol/Row, rings) | 0 | - | x (EnterLevelView) | x | x | x (EnterLevelView) | - | - | - |
| PlayerBoxSpawnIndex (spawn table index) | 0 | - | x | x | x | **-** | - | - | - |
| AnimRemapPtr, BridgeDipTile, AltMomentumStep, LastEffectTick, boss workspace A3F7h..A425h | image | - | **-** | - | - | - | - | - | - |
| Input log 003Fh..083Eh | KEYB.SQZ | x (cleared to 55AAh, recording) | - | - | - | - | - | - | replayed, kept |
| VScrollDirtyStepPtr | 794Ah | x if CpuClass >= 3 (78C6h) | - | - | - | - | - | - | not on the demo path |

Notes:
1. "Level start" is the common part of every AX path (LoadLevel + ResetLevelState +
   ResetRenderSlots + LevelStart tail). Exit/warp paths additionally ran ResetLevelState (and
   ResetItemTally for the exit to a level < 0Ah) inside UpdateLevelState before LevelRestart; the
   second ResetLevelState in LevelStart makes the first one redundant except for its order with
   respect to the wind generator (the extra 512 draws shift the flake pattern).
2. Continuation (LevelEndMode = 1 at CurrentLevel >= 0Ah) and warp-in (LevelEndMode >= 2 at
   CurrentLevel < 0Ah) do not call ResetItemTally: the tally of the origin level continues in the
   bonus room. Warp-out runs the origin level's exit sequence (tally shown, then ResetItemTally).
3. The previous game's score survives the ending (ShowEndingPicture) and the castle picture
   (LevelRestart AX = 1 from the castle branch): only GameOverPath clears it.

### 3.1 What a death changes (before the respawn)

TriggerPlayerRespawnCore (RespawnState = 0 only): Lives = 0 -> EndSignal = 1 (game over); else
Lives -1, Energy = 0, RespawnState = 2. The UpdatePlayer tail decrements RespawnState
(saturating at 0) each tick; UpdateLevelState acts when it equals 1 (game-loop.md 4.4 item 6).

### 3.2 Checkpoint respawn restore (RestartFromCheckpoint)

1. Snapshot: the frame word (+4) of each of the 70 effect sources at 8F1Dh (stride 7) into
   6C12h.. (8Ch bytes), then 55AAh into 6C9Eh (ItemTotal) - the snapshot is stored over
   ItemTallyCounts/ItemTotal (aliasing, cleared by ResetItemTally at the end); for each of the 80
   secret cells at 8C8Dh (stride 5) a byte at A2A8h: 1 if +3 != FFFFh, else 0.
2. ResetLevelState (template restore of the whole block 815Eh..9202h, per-life block, etc.).
3. PlayerX/Y = CheckpointX/Y; EnterLevelView.
4. Restore effect-source frame words, except where the template's frame - 35h (low byte) is one
   of 0Dh, 2Ch, 41h, A9h, AAh, B6h, E0h: those 7 kinds come back as in the template (they
   reappear). Every other effect source keeps its state at death (collected items stay collected).
5. Secret cells: a cell whose +3 was FFFFh at death gets +3 = FFFFh again (cell state preserved).
6. ResetItemTally.

Not restored (template state after the respawn): entities and their spawn state, triggers,
terrain entities, boss state in 91F7h..9202h, the level-5/level-9 sequence fields reset by their
sentinels. Kept from before the death: Lives, score, masks, weapon, CheckpointX/Y, wind generator
state, PlayerBoxSpawnIndex, the map patches already applied (RestoreSceneryMap re-applies patches from the
heap; triggers.md for which map edits survive).

## 4. Gameplay variables

### 4.1 Game and level variables

| Variable | Type | Values / units | Init | Reset | Readers -> spec |
|---|---|---|---|---|---|
| Lives (27D8h) | u8 | extra lives left; death at 0 ends the game; HUD shows min(Lives, 9) | 0 | 2 at new game | player.md, items-and-scoring.md |
| Energy (27D6h) | u8 | hit points; 3 at each life start (range: player.md) | 0 | 3 per life | player.md |
| ScoreLow/ScoreHigh (6C0Eh/6C10h) | u32 (lo, hi words) | points | 0 | GameOverPath | items-and-scoring.md |
| ExtraLifeBlocks (6C0Ch) | u16 | number of 25000-point blocks already converted into lives | 0 | GameOverPath | UpdateHud |
| BonusLetterMask (6CA7h) | u8 bits 0..4 | BONUS letters collected; 1Fh complete -> bonus event (ApplyCollectionRewards) | 0 | new game, and by ApplyCollectionRewards when complete | items-and-scoring.md |
| SpecialItemMask (6CA8h) | u8 bits 0..5 | pool item frame 2Dh + i collected; bits 3..5 complete -> EnemyTransformTimer = 294h | 0 | new game, and bits 3..5 by ApplyCollectionRewards | items-and-scoring.md |
| PlayerAttackPower (7B19h), PlayerWeaponType (7B18h) | u8 | weapon (player.md) | image | new game (14h, 0) | player.md |
| CurrentLevel (2D8Ah) | u8 | 0..9 main levels, 0Ah..0Fh bonus/continuation ids | 0 | front end, exits, GameOverPath | level-progression.md |
| ExpertMode (B198h) | u8 | 0 beginner, 1 expert | 0 | front end | game-loop.md 6.2 |
| ItemTallyCounts (6C12h, 71h bytes), ItemTotal (6C9Eh) | u8[113], u16 | items collected this level per tally index | 0 | ResetItemTally | items-and-scoring.md |
| SecretCellTotal/Decor, SecretCellsRevealed, LevelItemsCollected | u16 | collectable totals of the level (percentages) | 0 | LoadLevel | items-and-scoring.md |
| CheckpointX/Y (6BADh/6BAFh) | u16 pixels | respawn position | 0 | LoadLevel; checkpoint pickups | player.md |
| DemoPlayback (DemoPlayback) | u8 | 1 while the attract demo replays the log | 0 | RunFrontEnd | input.md |
| RandomSeed (28C1h) | u16 | StepRandomSeed state | 1234h | never | entities.md |
| WindRandA/B/C, WindRandWord (2CECh..2CF0h) | u8 x 3, u16 | NextWindRandom state | 05h, 22h, 86h, E58Dh | LevelStart | game-loop.md 4.4 |

### 4.2 The per-life block 6BC4h..6C0Bh (all 0 after ResetLevelState)

FineScroll, PlayerAltModeFlag, MomentumCounter, PlayerAirFlags, StrokeCounter, EnergyPieces,
LastLandY, SpawnSideToggle, AttackRecoveryTimer, ChargeLevel, FrameFlagsRaw, AttackAnimLock,
JumpFrame, FallCounter, PlayerActionTicks, AnimTickCounter, SpritePassCounter (word), ScrollFollowGate,
HorizontalInputHeld, VerticalInputHeld, JumpCooldown, LandingBlockTimer, EnemyTransformTimer (transform
timer, ticks), RespawnState, EndSignal, LevelEndMode, FrameKeptPace, UnusedCountdown, ShakeMagnitude,
StateFrameCounter, HScrollDir, VScrollActive, VScrollTargetRow, AirborneFlag, SnowWind (signed word),
ShakeRows, PlatformDeltaX/Y, PlayerOnPlatform, BonusCompleteFlag, BonusFlashTimer, FadeOutActive,
FadeInActive, PaletteFadeStep, LightsOffFlag, BossCounter, BossVelX/Y, BossAnimLatch (plus unlabelled
bytes in between). Player fields: player.md; camera fields: the camera owner; boss fields:
bosses.md. ShakeRows (6BF8h) lies inside the block and is cleared (the current ResetLevelState
comment says so; an earlier comment claimed it was not reset).

Lifecycle signals inside the block:

| Variable | Values | Written by | Consumed by |
|---|---|---|---|
| RespawnState (6BE4h) | 0 alive; 2 just died; 1 act now; FFh only through the F1 quirk | TriggerPlayerRespawnCore (2), UpdatePlayer tail (saturating -1), UpdatePlayer F1 path (`dec`, quirk) | UpdateLevelState (= 1), UpdateHud (!= 0 skips), TriggerPlayerRespawnCore (!= 0 ignores) |
| EndSignal (6BE5h) | 0; 1 game over / demo end; FFh ending | TriggerPlayerRespawnCore (no lives), UpdatePlayer (F2), PollInputState (demo key or log end), UpdatePlayerCollision inside UpdatePlayer (player out of range in level 0Eh: FFh), ShowWorldMapScrollIn (0) | UpdateLevelState |
| LevelEndMode (6BE6h) | 0; 1 exit; FFh warp (>= 2 tested) | ProcessPlayerContacts | UpdateLevelState |
| SpritePassCounter (6BD5h, word) | frame counter | DrawSpriteObjects (+1) | game-loop.md 4.2 |
| EnemyTransformTimer | transform timer in ticks, 294h at start | ApplyCollectionRewards (set), UpdatePlayer tail (-1 saturating) | UpdateObjects (frame remap, script flags, shake 9 at 7), ProcessPlayerContacts (contact destroys) |

### 4.3 Variables outside every reset (session carry-over)

| Variable | Consequence |
|---|---|
| RandomSeed | the StepRandomSeed stream continues across levels, lives, games and demos (demo replays are not bit-identical to their recording unless this state matches) |
| AnimRemapPtr (6BC2h, image 6688h) | tile-animation phase carries over between levels (AnimTickCounter is reset) |
| BridgeDipTile (6BABh, image 55AAh), AltMomentumStep (7B1Ah, image 03h) | player.md decides whether the carry is observable |
| LastEffectTick (A33Ch) | compared as abs(SpritePassCounter - LastEffectTick) >= 6 in TickCellChangeTimer; after SpritePassCounter is reset a stale value can delay the next cell-change effect by a few ticks |
| PlayerBoxSpawnIndex | spawn-position table index (SpawnChildOnPlayerBox); reset at LevelStart only, kept across respawns |
| boss workspace A3F7h..A425h | not reset by any routine (bosses.md establishes whether UpdateBossFight initialises it per state) |
| VScrollDirtyStepPtr | camera table pointer (game-loop.md 8.4) |

## 5. Records and pools

| Region | Records | Lifetime | Owner spec |
|---|---|---|---|
| RenderSlots 4F0Ah | 116 x 18 bytes; +4 = FFFFh free; +5 bit 20h drawn, bit 40h flash; +11h blink countdown | F | rendering, entities |
| L5Projectile 7DAFh | 5 x 11 bytes, mirrored into slots 55EEh.. | F | bosses.md / entities |
| DebrisRecord 7DE6h | 20 x 6 bytes (chain dots / point particles; X = FFFFh free) | F (freed when off view) | entities / rendering |
| FlakeTable 6CA9h | 256 words (snow flakes; presentation) | F | rendering |
| Fireflies 6EA9h | 20 x 8 bytes (+0 = 55AAh free) | F | rendering |
| Level tables 7E5Eh..815Dh | tile class/ground/flag tables, fg tile index table | L | level-format.md |
| Mutable level block 815Eh..9202h | header (LevelStartX/Y, CameraRightLimitCol, LevelFlags), cave triggers 8367h, proximity triggers 83F3h, entities 8489h, sprite banks 8C89h, secret cells 8C8Dh (80 x 5), TileSolidProps 8E1Dh, effect sources 8F1Dh (70 x 7), terrain entities 9107h, boss 91F7h..9202h | F (template at 9203h) | level-format.md, triggers.md, entities, bosses.md |
| Template 9203h..A2A7h | copy of 815Eh..9202h taken by LoadLevel | L | - |

Render slot map (who owns which slots during play):

| Slots | ds | Use during play | Other uses (aliasing) |
|---|---|---|---|
| 0 | 4F0Ah | player attack / alternative sprite (UpdatePlayerRenderSlot), follower hits | outside ResetRenderSlots' zero fill |
| 1 | 4F1Ch | the player (PlayerX, PlayerY, PlayerFrameWord, velocities, anim) | game-over letters 4F1Ch.. (8 records) |
| 2..5 | 4F2Eh | player projectiles | intro scene sprites; exit-sequence tally pot/flame (RenderSlot2X..RenderSlot4Frame) |
| 6..10 | 4F76h | trail/dust ring (PopupRingHead) | - |
| 11..22 | 4FD0h | 12 child objects | game-over screen archive 4FD0h/4FE2h |
| 23..54 | 50A8h | 32 burst/bonus records (collectable) | game-over items 5138h/514Ah/515Ch |
| 55..74 | 52E8h | effect draw list (collectable decor, BuildEffectDrawList) | exit-sequence tally flight records |
| 75..90 | 5450h | score / 1UP pop-ups (TickDebrisSlots) | - |
| 91..102 | 5570h | terrain entity sprites (UpdateTerrainEntities, terminator); 55EEh.. (slot 98..) level-5 projectile mirrors | level 5: 5570h..55D8h set to FFh by TryCaveTrigger |
| 103..107 | 5648h..5690h | boss parts / level-5 objects (BossSlot103Frame = slot 103 +4) | - |
| 108..115 | 56A2h..5731h | gauge sprites (SetGaugeSprites) | - |

The draw order is slot 115 down to slot 0 (DrawSpriteObjects), so higher slots are drawn first
(underneath). A reimplementation that keeps per-kind lists must keep this layering and the
per-group capacities; what happens when a group is full is specified per spawner (entities,
items-and-scoring.md).

## 6. Memory reuse and aliasing that affects semantics

| Alias | Effect |
|---|---|
| 6C12h..6C9Fh: ItemTallyCounts/ItemTotal = respawn snapshot buffer | harmless: ResetItemTally runs after the restore |
| A2A8h: secret-cell snapshot (80 bytes) | written and consumed inside RestartFromCheckpoint; starts right after the template (9203h + 10A5h = A2A8h) |
| Input log 003Fh..083Eh: KEYB.SQZ seed, recording of live play, demo source | a live game overwrites the attract demo with the player's own session (input.md) |
| FontSheetSegment: KEYB.SQZ and ALLFONTS.SQZ loaded at the same segment | quirk recorded at FontSheetSegment |
| Render slots reused by exit sequence, intro, game-over screen (section 5) | these screens run outside the tick; the next LevelStart resets the slots |
| 7DE6h chain-dot pool overflow into 7E5Eh SideTileClassTable | AllocDebrisRecord has no bound (game-loop.md 8.3) |
| Fireflies 6EA9h also hold wall-impact markers (SpawnFireflyAtPlayer) | one pool for both |
| WanderStepX/6BC1: scratch shared by UpdateFireflies and UpdateWanderingChild | written before read in both (no coupling) |
| VRAM: tile ring 3F40h, tile cache 5E80h, level stash 9DC0h, backdrop 7E80h | platform layout (rendering.md); the loc_01C4 fill lands in the ring on map paths (game-loop.md 6.4) |
| Heap: SceneHeapBase .. (level file, pictures); NextFreeSegment reset to it per scene | RestoreSceneryMap reads its patch records from NextFreeSegment; the life-lost path sets NextFreeSegment = LevelSegment first |

## 7. Level-specific sequence state

- Level 5 (UpdateLevel5Sequence): Level5HitRecoil, Level5HitsLeft, Level5Phase, Level5PartCFrame..Level5StepsLeft,
  initialised by TryCaveTrigger when CurrentLevel = 5 (class L5): not reset by ResetLevelState,
  re-initialised by the trigger (bosses.md).
- Level 9 (RunLevel9Script): Level9ScriptPtr = FFFFh per life is the sentinel that makes the
  script re-initialise Level9ScheduleCursor, Level9BossEnergy, Level9RepeatsLeft, Level9HitCycle on its next call.
- Boss (UpdateBossFight): BossEnergy, BossState, BossX/Y, BossMinX.. come from the template per
  life; the workspace A3F7h..A425h does not (section 4.3).

## 8. Inventory of all DATA labels

Generated from the DATA blocks of src/MODULE1.ASM (495 labels) with tools/graph.py-style
cross-reference text abridged; classes per section 1 assigned by LOOP. Runs of placeholder labels
with the same cross-reference are merged. Names in parentheses with `?` are proposals of other
workers (SC-INPUT, SC-FRONT, SC-TIME, SC-HW), shown for orientation only. Bold = LOOP renames.

#### Session configuration and heap marks (ds:0037..003E; default class S)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 0037 | ClockYear | S | initialized state: year word, set by ReadClockYear; image 07BCh (1980) |
| 0039 | **SceneHeapBase** | S | workspace: set by ProgramEntry at run time; zero initially; read by ShowIntroPicture, TryShowIn... |
| 003B | ForegroundTileSegment | S | workspace: set by ProgramEntry at run time; zero initially; read by DrawForegroundTile |
| 003D | FontSheetSegment (FontSheetSegment?) | S | quirk: ProgramEntry stores the KEYB.SQZ segment here, then resets NextFreeSegment to that segment, ... |

#### Input log (attract demo recording / live recording) (ds:003F..083E; default class G*)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 003F | InputLog | G* | input log: (value,count) byte pairs from 003Fh, seeded by 800h bytes of KEYB.SQZ; PollInputStat... |
| 0040 | InputLogCounts | G* | input log bytes 0040h..00FFh of the (value,count) array from 003Fh; PollInputState (seeded from... |
| 0100 | (InputLog, continued) | G* | input log bytes 0100h..083Ch of the (value,count) array from 003Fh; PollInputState (seeded from... |
| 083D | DemoExpertFlag | G* | workspace: expert-mode flag saved with the log; RunFrontEnd stores ExpertFlag here |
| 083E | DemoStartLevel | G* | workspace: level id saved with the log; PollInputState stores CurrentLevel at log start |

#### Resource cache manager (EMS/XMS/conventional) (ds:0A98..0B57; default class P)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 0A98 | ResourceSlotList | P | table: resource slot order, 18 x byte (image = load order); read by InitResourceMemory |
| 0AAA | ResourceSizeKb | P | table: resource size in KB per slot, 18 x byte; read by PageInResource and loaders |
| 0ABC | ResourceFlags | P | initialized state: resource location code per slot, 18 x byte (bits 02h and 04h) |
| 0ACE | ResourceAddressTable | P | workspace: 18 x word per slot: resource address (segment, EMS page or XMS KB offset) |
| 0B16 | ResourcePinnedFlag | P | workspace: set by PageInResource at run time; zero initially |
| 0B17 | XmsDriverEntry | P | offset word of the XMS driver far pointer (INT 2Fh AX=4310h) |
| 0B19 | XmsDriverEntrySegment | P | segment word of XmsDriverEntry (INT 2Fh AX=4310h), set by InitResourceMemory |
| 0B1B | XmsNextOffsetKb | P | workspace: set by InitResourceMemory at run time; zero initially; read by LoadResourceToXms |
| 0B1D | XmsFreeKb | P | workspace: set by InitResourceMemory at run time; zero initially |
| 0B1F | XmsHandle | P | workspace: set by InitResourceMemory at run time; initial bytes AA 55; read by KeyboardIsr, Loa... |
| 0B21 | XmsMoveLength | P | workspace: set by LoadResourceToXms, LzssNextBitWord +2 at run time; zero initially |
| 0B23 | XmsMoveLengthHigh | P | workspace: set by LoadResourceToXms, PageInResource at run time; zero initially |
| 0B25 | XmsSourceHandle | P | workspace: set by LoadResourceToXms, PageInResource at run time; zero initially |
| 0B27 | XmsSourceOffsetLow | P | workspace: set by LoadResourceToXms, LzssNextBitWord +2 at run time; zero initially |
| 0B29 | XmsSourceOffsetHigh | P | workspace: set by LoadResourceToXms, LzssNextBitWord +2 at run time; zero initially |
| 0B2B..0B2F | XmsDestHandle .. XmsDestOffsetHigh (3 labels) | P | workspace: set by LoadResourceToXms, PageInResource at run time; zero initially |
| 0B3F | LzssHeaderSizeHigh | P | byte 0Eh of the SQZ header at 0B31h, written by the XMS move or DOS read that fills it; read by PageInResource; zero initially |
| 0B40 | LzssHeaderSizeLow | P | string field: EMS device name EMMXXXX0 at 0B49h, compared by the EMS check (loc_08F7) |
| 0B51 | EmsFrameSegment | P | workspace: set by InitResourceMemory at run time; zero initially; read by LoadResourceToEms, Pa... |
| 0B53 | EmsFreeKb | P | workspace: set by InitResourceMemory at run time; zero initially |
| 0B55 | EmsHandle | P | workspace: set by InitResourceMemory at run time; initial bytes AA 55; read by KeyboardIsr, Loa... |
| 0B57 | EmsNextOffsetKb | P | workspace: set by LoadResourceToEms at run time; zero initially |

#### Sound: sample effects, tracker, mixer, SB/PC speaker (ds:0B59..12C1; default class P)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 0B59 | SfxBankSegment | P | workspace: set by InitSoundDevices at run time; zero initially; read by DetectSoundBlaster, Sam... |
| 0B5B | SfxBankParagraphs | P | workspace: set by InitSoundDevices at run time; zero initially; read by DetectSoundBlaster |
| 0B5D | SbIrqCount | P | workspace: set by SbIrqHandler at run time; zero initially; read by KeyboardIsr |
| 0B5E | ModuleSegment | P | Set at cs:1F23 (outside R1) to NextFreeSegment, then NextFreeSegment += 105Ch: a window of 105C... |
| 0B60 | MixSavedSp | P | workspace: set by MixChannel at run time; zero initially |
| 0B62 | MixChannelOffset | P | workspace: set by MixChannel at run time; zero initially |
| 0B64 | EffectJumpTable | P | Sixteen word entries, index = effect command: 0-9 and 0Eh IgnoreEffect, 0Ah EffectVolumeSlide, ... |
| 0B84 | SongSpeed | P | workspace: set by ActivateResourceSlot, EffectSetSpeed at run time; initial bytes 01; read by T... |
| 0B85 | SongTickCount | P | workspace: set by ActivateResourceSlot, TrackerTick at run time; initial bytes 01 |
| 0B86 | SongOrderPos | P | workspace: set by ActivateResourceSlot, EffectPatternBreak +2 at run time; zero initially |
| 0B88 | SongRow | P | workspace: set by ActivateResourceSlot, EffectPatternBreak +2 at run time; zero initially |
| 0B8A | ChannelPos | P | 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by MixChannel, ProcessCha... |
| 0B92 | ChannelEnd | P | 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by MixChannel, ProcessCha... |
| 0B9A | ChannelInstrument | P | 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by ProcessChannelCell at ... |
| 0BA2 | ChannelEffect | P | 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by ProcessChannelCell at ... |
| 0BAA | ChannelStep | P | 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by ProcessChannelCell at ... |
| 0BB2 | ChannelNote | P | 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by ProcessChannelCell at ... |
| 0BBA | ChannelVolume | P | 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by EffectSetVolume, Proce... |
| 0BC2 | ChannelVolumeSlide | P | 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by EffectVolumeSlide, Pro... |
| 0BCA | ChannelPhase | P | 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by MixChannel, ProcessCha... |
| 0BD2 | InstrumentTable | P | instrument records: 31 x 16 bytes (see InstrumentTable comment in R3 header) |
| 0BD4 | InstrumentVolume | P | workspace: set by ActivateResourceSlot at run time; zero initially; read by ProcessChannelCell |
| 0BD6..0BDA | InstrumentLoopStart .. InstrumentSampleOffset (3 labels) | P | workspace: set by ActivateResourceSlot at run time; zero initially; read by MixChannel |
| 0BDC | InstrumentSampleSegment | P | InstrumentTable records 0BD2h..0DC1h (31 x 16 bytes), tail from record 0 +0Ah |
| 0DC2 | SongLength | P | workspace: set by ActivateResourceSlot at run time; zero initially; read by TrackerTick |
| 0DC3 | PatternCount | P | workspace: set by ActivateResourceSlot at run time; zero initially |
| 0DC4 | InstrumentCount | P | workspace: set by ActivateResourceSlot at run time; zero initially |
| 0DC5 | PatternDataOffset | P | workspace: set by ActivateResourceSlot at run time; zero initially; read by TrackerTick |
| 0DC7 | OrderTable | P | song order table: OrderTable[pos] = pattern number (SongLength entries used) |
| 0E47 | IrqVectorTable | P | dword per IRQ 0..3: FFFFFFFFh, FFFFFFFFh, CountSbIrq2, CountSbIrq3 (LEN also covers dw/dd rows) |
| 0E67 | IrqProbeCounts | P | byte per IRQ 0..7; incremented by the probe ISRs (IRQ 2, 3, 5, 7) |
| 0E6F | PicMaskSaved | P | workspace: set by InitSoundDevices at run time; zero initially; read by DetectSoundBlaster, Dsp... |
| 0E70 | SbIrqLine | P | workspace: set by DetectSoundBlaster at run time; zero initially; read by KeyboardIsr |
| 0E71 | SbSavedIrqOffset | P | workspace: set by DetectSoundBlaster at run time; zero initially; read by KeyboardIsr |
| 0E73 | SbSavedIrqSegment | P | workspace: set by DetectSoundBlaster at run time; zero initially; read by KeyboardIsr |
| 0E75 | PeriodTable | P | 35 x word MOD period values (0358h..0078h); written at run time by loc_0425 |
| 0EBB | StepTable | P | note step table: 37 signed words, StepTable[n] for note n = 1..36 (index 0 unused) |
| 1004 | SfxPlayPos | P | workspace: set by SampleTimerIsr, SbIrqHandler +1 at run time; initial bytes FF FF |
| 1006 | SfxBytesLeft | P | workspace: set by SampleTimerIsr, SbIrqHandler +1 at run time; initial bytes 00 00 FF |
| 1009 | SfxStart | P | SfxTable: 11 x 4 bytes {src word, len word} at 1009h+4*k; record 0 src word |
| 100B | SfxLength | P | SfxTable: record fields of records 0..10 (src/len words); read by StartSoundEffect |
| 1035 | SpeakerSequencePtr | P | word, FFFFh = idle; written by SpeakerTimerIsr, StartSoundEffect |
| 10B9 | MixSavedVolumeRow | P | workspace: set by MixChannel at run time; zero initially |
| 10BB | DmaPageA | P | workspace: set by DetectSoundBlaster at run time; zero initially |
| 10BC | DmaOffsetA | P | workspace: set by DetectSoundBlaster at run time; zero initially |
| 10BE | DmaPageB | P | workspace: set by DetectSoundBlaster at run time; zero initially |
| 10BF | DmaOffsetB | P | workspace: set by DetectSoundBlaster at run time; zero initially |
| 10C1 | PlayBuffer | P | word pointer, initial 10C9h (sample buffer A); set by SbIrqHandler |
| 10C3 | PlayDmaRecord | P | workspace: set by SbIrqHandler at run time; initial bytes BB 10; read by StartSbBlock |
| 10C5 | MixBuffer | P | word pointer, initial 1171h (sample buffer B); read by MixChannel |
| 10C7 | MixDmaRecord | P | workspace: set by SbIrqHandler at run time; initial bytes BE 10 |
| 12C1 | VolumeTable | P | volume table: VolumeTable[v*64+s] = (v*s)>>6, v = 0..64, s = 0..63 |

#### Text output, unused protection, padding (ds:1F18..27D5; default class P/U)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 1F18 | (no label) | P/U | padding after VolumeTable; 1F18h appears only as an immediate (199*40) in RunCallbackMapScreen |
| 2381 | SavedInt03Segment | P/U | Written by SwapInt08Int09Vectors (INT 03h segment) and never read. DATA: workspace: written by ... |
| 2383 | TextByteColumn | P/U | workspace: set by DrawFontChar, ShowCreditsScreen +1 at run time; zero initially |
| 2385 | TextRowOffset | P/U | workspace: set by ShowCreditsScreen, ShowLateYearCredits at run time; zero initially; read by D... |
| 23CB..23CC | ProtectionHead .. ProtectionCylinder (2 labels) | P/U | workspace: set by UnusedProtectionDiskProbe at run time; zero initially |
| 23CD | ProtectionDrive | P/U | workspace: set by UnusedProtectionCheck at run time; zero initially; read by UnusedProtectionDi... |
| 23CE..23D0 | ProtectionSigWord0 .. ProtectionSigWord1 (2 labels) | P/U | sector-buffer word of the unreachable UnusedProtectionDiskProbe; read by UnusedProtectionDiskProbe; zero initially |
| 27CE..27CF | ProtectionProbeStage .. ProtectionProbeDetail (2 labels) | P/U | workspace: set by UnusedProtectionDiskProbe at run time; zero initially |
| 27D1..27D2 | ProtectionBestStage .. ProtectionBestDetail (2 labels) | P/U | workspace: set by UnusedProtectionDiskProbe at run time; zero initially; read by UnusedProtecti... |
| 27D4 | ProtectionMediaFlag | P/U | workspace: set by UnusedProtectionCheck, UnusedProtectionDiskProbe at run time; zero initially |
| 27D5 | DecimalLeadingZeroFlag | P/U | workspace: set by PrintDecimalWord at run time; zero initially |

#### Player lives and energy (ds:27D6..27D8; default class G/F)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 27D6 | Energy | F | workspace: set by DrainPlayerEnergy, ProcessPlayerContacts +3 at run time; zero initially; read... |
| 27D8 | Lives | G | workspace: set by ProgramEntry, TriggerPlayerRespawnCore at run time; zero initially; read by U... |

#### Joystick calibration (ds:27D9..27E7; default class S)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 27D9..27DA | JoystickInhibit .. JoystickTimeout (2 labels) | S | workspace: set by CalibrateJoystick at run time; zero initially; read by ReadJoystickTimes |
| 27DC..27E2 | JoyLeftLimit .. JoyRightLimit (4 labels) | S | workspace: set by CalibrateJoystick at run time; zero initially; read by PollInputState |
| 27E4 | JoystickShift | S | workspace: set by CalibrateJoystick at run time; zero initially; read by ReadJoystickTimes |
| 27E5..27E6 | JoyCalibrateTries .. JoyShiftA (2 labels) | S | workspace: set by CalibrateJoystick at run time; zero initially |
| 27E7 | JoyShiftB | S | workspace: set by CalibrateJoystick at run time; initial bytes 02 |

#### Per-tick input bits (ds:27E8..27ED; default class T)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 27E8 | InputFire (InputFire?) | T | workspace: set by PollInputState, ReadJoystickTimes at run time; zero initially; read by RunGam... |
| 27E9 | InputLook (InputLook?) | T | workspace: set by PollInputState, ReadJoystickTimes at run time; zero initially; read by Update... |
| 27EA | InputUp (InputUp?) | T | workspace: set by PollInputState at run time; zero initially; read by CheckPlayerBossContact, P... |
| 27EB | InputDown (InputDown?) | T | workspace: set by PollInputState at run time; zero initially; read by UpdatePlayer, UpdatePlaye... |
| 27EC | InputRight (InputRight?) | T | workspace: set by PollInputState at run time; zero initially; read by UpdatePlayer, UpdatePlaye... |
| 27ED | InputLeft (InputLeft?) | T | workspace: set by PollInputState at run time; zero initially; read by UpdatePlayer, UpdatePlaye... |

#### Frame pacing and wall clock (ds:27EE..27F2; default class S)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 27EE | LastFrameTick (LastFrameTick?) | S | workspace: set by WaitSoundTicks at run time; zero initially |
| 27F0 | SlowTickCount (SlowTickCount?) | S | workspace: set by RunFrontEnd, RunGameOverScreen +3 at run time; zero initially; read by Update... |
| 27F2 | SlowTickCountHigh (SlowTickCountHigh?) | S | workspace: set by RunFrontEnd, SampleTimerIsr +1 at run time; zero initially |

#### Keyboard key-down table entries (ds:27F4..2870; default class T)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 27F4 | KeyDownTable | T | workspace: set by KeyboardIsr at run time; zero initially; read by TryShowCredits, TryShowIntro... |
| 27F6..27F7 | KeyDown1 .. KeyDown2 (2 labels) | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by RunFrontEnd; zero initially |
| 2804 | KeyDownQ | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially |
| 2805 | KeyDownW | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by TryShowCredits; zero initially |
| 2806 | KeyDownE | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by TryShowIntroKeyed; zero initially |
| 280D | KeyDownP | T | KeyDownTable[19h], the P key (KeyboardIsr): the pause in WaitWhilePaused |
| 2810 | KeyDownEnter | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState, RunFrontEnd; zero initially |
| 2811 | KeyDownCtrl | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by TryShowCredits, TryShowIntroKeyed; zero initia... |
| 2812..281F | KeyDownA .. KeyDownSc2B (5 labels) | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially |
| 282C | KeyDownAlt | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by TryShowCredits, TryShowIntroKeyed; zero initia... |
| 282D | KeyDownSpace | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState, RunFrontEnd; zero initially |
| 282F | KeyDownF1 | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by UpdatePlayer; zero initially |
| 2830 | KeyDownF2 (KeyDownF2?) | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by UpdatePlayer; zero initially |
| 2832 | KeyDownF4 | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by WaitForButtonPressRelease; zero initially |
| 283C..2870 | KeyDownUp .. KeyDownSc7C (13 labels) | T | key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially |

#### Keyboard, heap, loader and demo control (ds:2874..287D; default class S)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 2874 | LastScanCode | T | workspace: set by KeyboardIsr, ProgramEntry +2 at run time; zero initially; read by PollInputSt... |
| 2875 | NextFreeSegment | S | workspace: set by ActivateResourceSlot, CheckVgaAdapter +17 at run time; zero initially; read b... |
| 2877 | DosCallActive | P | workspace: set by KeyboardIsr at run time; zero initially; read by SampleTimerIsr, SpeakerTimer... |
| 2878 | RawLoadInProgress | P | workspace: set by LoadRawFile, LoadSqzFile at run time; zero initially |
| 2879 | DemoPlayback (DemoPlayback?) | G | workspace: set by RunFrontEnd at run time; zero initially; read by ActivateResourceSlot, PollIn... |
| 287A | InputLogCursor (InputLogCursor?) | G | workspace: set by PollInputState, RunFrontEnd at run time; zero initially |
| 287C | DemoInputValue | G | workspace: set by PollInputState, RunFrontEnd at run time; zero initially |
| 287D | DemoRepeatCount | G | workspace: set by PollInputState, RunFrontEnd at run time; initial non-zero bytes |

#### Picture segment and the pseudo-random seed (ds:28AE..28C1; default class S)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 28AE | PictureSegment | X | workspace: set by ShowIntroPicture, TryShowIntroKeyed at run time; initial non-zero bytes |
| 28C1 | RandomSeed | S (never reset) | workspace: set by StepRandomSeed at run time; initial non-zero bytes |

#### Collect totals (tally percentages) (ds:2A74..2A7A; default class L)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 2A74 | SecretCellTotal | L | workspace: set by ApplySecretTilePatches, LoadLevel at run time; zero initially; read by Render... |
| 2A76 | SecretCellsRevealed | L | workspace: set by ApplyCellChangeRecord, LoadLevel +1 at run time; zero initially; read by Rend... |
| 2A78 | LevelItemTotal | L | workspace: set by LoadLevel at run time; zero initially; read by RenderTallyPercent |
| 2A7A | LevelItemsCollected | L | workspace: set by LoadLevel, ProcessPlayerContacts at run time; initial non-zero bytes; read by... |

#### Wind generator (ds:2CEC..2CEF; default class L*)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 2CEC | WindRandA | L* | workspace: set by NextWindRandom, ProgramEntry at run time; initial bytes 05 |
| 2CED | WindRandB | L* | workspace: set by NextWindRandom, ProgramEntry at run time; initial bytes 22 |
| 2CEE | WindRandC | L* | workspace: set by NextWindRandom, ProgramEntry at run time; initial bytes 86 |
| 2CEF | WindRandWord | L* | workspace: set by NextWindRandom, ProgramEntry at run time; initial bytes 8D E5 |

#### Level tables, loader, wind script cursor, iris, display pages (ds:2CF1..2DDC; default class C/L/X)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 2CF1 | ExpandDstSegment | S | workspace: set by LoadSpriteSheet at run time; zero initially |
| 2CF3 | ExpandSrcSegment | S | workspace: set by LoadSpriteSheet at run time; zero initially |
| 2CF5 | MapRows | L | workspace: set by LoadLevelTileSet at run time; zero initially; read by ScrollViewDown, SpawnCh... |
| 2CF6 | WarpLevelTable | C | level slot 0..9 -> level/map id (0Ah..0Eh); 0FFh = none |
| 2D00 | LevelPaletteTable | C | initialized state: read by CheckVgaAdapter, SetLevelPalette +3; no direct writer found; initial... |
| 2D20 | LevelMusicSlot (LevelMusicSlot?) | C | table: resource slot per level, LevelMusicSlot[level] (16 x byte); read by LevelRestart |
| 2D30 | LevelMapRowsTable | C | initialized state: read by LoadLevelTileSet; no direct writer found; initial non-zero bytes |
| 2D40 | LevelScriptTable | C | initialized state: read by LoadLevel, ResetLevelState; no direct writer found; initial non-zero... |
| 2D8A | CurrentLevel | G | workspace: set by LoadLevel, ProcessPlayerContacts +2 at run time; initial non-zero bytes; read... |
| 2D90 | LevelFileChar | L | text |
| 2D96 | BackFileCharTable | C | table: back-file character per level (BackFileCharTable[level], 20 x byte); read by LoadLevel |
| 2DAA | BackFileChar | L | text |
| 2DB0 | ScreenRowBytes | P | workspace: set by DrawSpriteObjects at run time; initial bytes 28 00 00 00 |
| 2DB4 | SpriteDataSegment | S | workspace: set by LoadSpriteSheet at run time; zero initially |
| 2DBA | RingTileOffset | T | workspace: set by ComputeRingTileOffset at run time; zero initially; read by AnimateTiles, Copy... |
| 2DBC | ScriptPointer | F | workspace: set by LoadLevel, ResetLevelState +1 at run time; zero initially |
| 2DBE | ScriptFrameCounter | F | workspace: set by LoadLevel, ResetLevelState +1 at run time; zero initially |
| 2DC0 | IrisSpeed | C/L/X | workspace: set by RunIrisClose at run time; zero initially |
| 2DC2 | IrisSpeedCounter | C/L/X | workspace: set by RunIrisClose at run time; zero initially |
| 2DC4 | IrisBottomRow | C/L/X | workspace: set by RunIrisClose at run time; zero initially |
| 2DC6 | IrisCenterY | C/L/X | workspace: set by RunIrisClose at run time; zero initially |
| 2DC8 | IrisCenterX | C/L/X | workspace: set by RunIrisClose at run time; zero initially |
| 2DCA..2DCC | IrisSpanX .. IrisPrevPointY (2 labels) | C/L/X | workspace: set by RunIrisClose at run time; zero initially |
| 2DCE | IrisAngleIndex | C/L/X | workspace: set by RunIrisClose at run time; zero initially |
| 2DD0 | IrisRadius | C/L/X | workspace: set by RunIrisClose at run time; zero initially |
| 2DD2 | IrisScanRow | C/L/X | workspace: set by RunIrisClose at run time; zero initially |
| 2DD6 | DisplayPage | P | workspace: set by CheckVgaAdapter, FlipDisplayPage +2 at run time; zero initially; read by Clea... |
| 2DD8 | DrawPage | P | workspace: set by CheckVgaAdapter, FlipDisplayPage +2 at run time; zero initially; read by Blac... |
| 2DDA | LevelSegment | L | workspace: set by LoadLevel, ProgramEntry +4 at run time; zero initially; read by AnimateTiles,... |
| 2DDC | TileSheetSegment | L | workspace: set by LoadLevel at run time; zero initially; read by UploadSpriteTiles |

#### Camera, tile ring, tile classes (ds:2DE0..4DF8; default class F/L)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 2DE0 | PrevCameraCol | F | workspace: set by ApplyCellChangeRecord, ClassifyTileCache +5 at run time; zero initially |
| 2DE2 | PrevCameraRow | F/L | workspace: set by RedrawOverlayTiles at run time; zero initially |
| 2DE4 | CameraCol | F/L | workspace: set by EnterLevelView, RunGameOverScreen +4 at run time; zero initially; read by Ani... |
| 2DE6 | CameraRow | F/L | workspace: set by EnterLevelView, RunGameOverScreen +4 at run time; zero initially; read by Ani... |
| 2DE8 | ColumnRing | F/L | workspace: set by EnterLevelView, ScrollViewLeft +1 at run time; zero initially; read by Animat... |
| 2DEA | RowRing | F/L | workspace: set by EnterLevelView, ScrollViewDown +1 at run time; zero initially; read by Comput... |
| 2DEC | SpriteRelY | F/L | workspace: set by DrawSpriteObjects at run time; zero initially |
| 2DEE | CurrentObject | F/L | workspace: set by DrawSpriteObjects at run time; zero initially |
| 2DF2 | VisibleTileFlags | F/L | workspace: set by AnimateTiles, RedrawOverlayTiles at run time; zero initially; read by DrawFor... |
| 2DF3 | MixedTileCount | F/L | workspace: set by ClassifyTileCache at run time; zero initially |
| 2DF4 | GridDirtyFlag | T (tick-to-tick) | workspace: set by ApplyCellChangeRecord, ClassifyTileCache +4 at run time; zero initially; read... |
| 2DF5 | ScrollAnimCounter | F/L | workspace: set by RedrawOverlayTiles, ScrollViewDown +1 at run time; zero initially |
| 2DF6 | BackdropCursor | L | word (backdrop restore pointer); zero initially |
| 4DF8 | TileClassTable | L | workspace: set by ClassifyTileCache at run time; zero initially; read by BlitTileCell, RedrawOv... |

#### Render slots (116 x 18 bytes) (ds:4F0A..5731; default class F)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 4F0A | RenderSlots | F | render slot records, 116 x 18 bytes (slot 1 = player; +4 word, FFFFh = empty) |
| 4F0C | PlayerRenderY | F | PlayerRenderY (render slot 0 +2): workspace: set by UpdatePlayerRenderSlot, UpdatePlayerStateAt... |
| 4F0E | PlayerSprite | F | PlayerSprite (render slot 0 +4): workspace: set by PlayDeathBounce, UpdateLevelState +8 at run ... |
| 4F1B | PlayerOverlayBlink | F | render slot 0 +17: workspace: set by UpdatePlayer at run time; zero initially |
| 4F1C | PlayerX | F | PlayerX (render slot 1 +0): workspace: set by BlockPlayerHorizontal, PlayDeathBounce +8 at run ... |
| 4F1E | PlayerY | F | PlayerY (render slot 1 +2): workspace: set by CeilingTileHeadBump, GroundTileReleaseLand +11 at... |
| 4F20 | PlayerFrameWord | F | PlayerFrameWord (render slot 1 +4): workspace: set by AdvancePlayerAnim, ApplyAirMotionAnim +8 ... |
| 4F21 | PlayerFrameHigh | F | high byte of PlayerFrameWord (render slot 1 +5), written through it; read by RunLevelIntroScene, UpdatePlayerStateCharge |
| 4F22 | PlayerVelX | F | PlayerVelX (render slot 1 +6): workspace: set by ApplyBossPartContact, ApplyPlayerAcceleration ... |
| 4F23 | PlayerVelXHigh | F | high byte of PlayerVelX (render slot 1 +7), written through it; read by UpdateHorizontalCamera, UpdatePlayerStateCharge |
| 4F24 | MotionShift | F | MotionShift (render slot 1 +8): workspace: set by ApplyBossPartContact, GroundTileLandTraction1 +7... |
| 4F25 | PlayerFacing | F | PlayerFacing (render slot 1 +9): workspace: set by RunLevelIntroScene, UpdateLevelState +1 at r... |
| 4F27 | CurrentAnimId | F | CurrentAnimId (render slot 1 +11): workspace: set by ProcessPlayerContacts, SetPlayerAnim +3 at... |
| 4F28 | PlayerAnimPtr | F | PlayerAnimPtr (render slot 1 +12): workspace: set by AdvancePlayerAnim, RunLevelIntroScene +6 a... |
| 4F2A | PlayerVelY | F | PlayerVelY (render slot 1 +14): workspace: set by ApplyBossPartContact, ApplyPlayerGravity +17 ... |
| 4F2B | PlayerVelYHigh | F | render slot 1 +15: written through word stores to the field it belongs to; read by ProcessPlayerContacts; zero... |
| 4F2C | SubAnimKey | F | SubAnimKey (render slot 1 +16): workspace: set by ProcessPlayerContacts, ResetLevelState +5 at ... |
| 4F2D | PlayerHurtTimer | F | PlayerHurtTimer (render slot 1 +17): workspace: set by ApplyBossPartContact, PlayDeathBounce +2... |
| 4F2E | RenderSlot2X | F | render slot 2 +0: workspace: set by RunLevelIntroScene, UpdateLevelState at run time; zero init... |
| 4F30 | RenderSlot2Y | F | render slot 2 +2: workspace: set by RunLevelIntroScene, UpdateLevelState at run time; zero init... |
| 4F32 | RenderSlot2Frame | F | render slot 2 +4: workspace: set by UpdateLevelState at run time; zero initially |
| 4F34 | RenderSlot2Owner | F | render slot 2 +6: workspace: set by RunLevelIntroScene at run time; zero initially |
| 4F37 | RenderSlot2Facing | F | render slot 2 +9: workspace: set by RunLevelIntroScene at run time; zero initially |
| 4F3A | RenderSlot2Script | F | render slot 2 +12: workspace: set by RunLevelIntroScene at run time; zero initially |
| 4F3C | RenderSlot2State | F | render slot 2 +14: workspace: set by RunLevelIntroScene at run time; zero initially |
| 4F40 | RenderSlot3X | F | render slot 3 +0: workspace: set by UpdateLevelState at run time; zero initially |
| 4F42 | RenderSlot3Y | F | render slot 3 +2: workspace: set by UpdateLevelState at run time; zero initially |
| 4F44 | RenderSlot3Frame | F | render slot 3 +4: workspace: set by UpdateLevelState at run time; zero initially |
| 4F52 | RenderSlot4X | F | render slot 4 +0: workspace: set by UpdateLevelState at run time; zero initially |
| 4F54 | RenderSlot4Y | F | render slot 4 +2: workspace: set by UpdateLevelState at run time; zero initially |
| 4F56 | RenderSlot4Frame | F | render slots 4..21 (18-byte records): workspace: set by AnimateTallyPotFlame, UpdateLevelState ... |
| 5088 | GameOverAnimFrame | F | render slots 21..102 (18-byte records): workspace: set by UpdateGameOverSprites at run time; ze... |
| 5648 | BossSlot103X | F | render slot 103 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially; read by... |
| 564A | BossSlot103Y | F | render slot 103 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially; read by... |
| 564C | BossSlot103Frame | F | render slot 103 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero i... |
| 564D | BossSlot103Flags | F | render slot 103 +5: workspace: set by CheckBossHits at run time; zero initially |
| 565A | BossSlot104X | F | render slot 104 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially |
| 565C | BossSlot104Y | F | render slot 104 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially |
| 565E | BossSlot104Frame | F | render slot 104 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero i... |
| 565F | BossSlot104Flags | F | render slot 104 +5: workspace: set by CheckBossHits at run time; zero initially |
| 566C | BossSlot105X | F | render slot 105 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially |
| 566E | BossSlot105Y | F | render slot 105 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially |
| 5670 | BossSlot105Frame | F | render slot 105 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero i... |
| 5671 | BossSlot105Flags | F | render slot 105 +5: workspace: set by CheckBossHits at run time; zero initially |
| 567E | BossSlot106X | F | render slot 106 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially |
| 5680 | BossSlot106Y | F | render slot 106 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially |
| 5682 | BossSlot106Frame | F | render slot 106 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero i... |
| 5683 | BossSlot106Flags | F | render slot 106 +5: workspace: set by CheckBossHits at run time; zero initially |
| 5690 | BossSlot107X | F | render slot 107 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially |
| 5692 | BossSlot107Y | F | render slot 107 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially |
| 5694 | BossSlot107Frame | F | render slot 107 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero i... |
| 5695 | BossSlot107Flags | F | render slots 107..115 (18-byte records): workspace: set by CheckBossHits at run time; zero init... |

#### Sprite frame tables, animated-tile tables, iris scratch (ds:5F48..6B14; default class S/L/X)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 5F48 | FrameDataOffsets | S | workspace: set by LoadSpriteSheet at run time; zero initially; read by BlitHudSpriteGlyph, Draw... |
| 62DA | MapMarkerFrameOffset | C | written by LoadSpriteSheet (BuildFrameOffsets, indexed); read by ShowWorldMapScrollIn; zero initially |
| 62E8 | FrameDataSegments | S | workspace: set by LoadSpriteSheet at run time; zero initially; read by BlitHudSpriteGlyph, Draw... |
| 667A | MapMarkerFrameSegment | C | written by LoadSpriteSheet (BuildFrameOffsets, indexed); read by ShowWorldMapScrollIn; zero initially |
| 6688..688A | AnimPhase0Table .. AnimPhase2At2 (9 labels) | S/L/X | workspace: set by BuildAnimatedTileTables at run time; zero initially |
| 6988 | AnimTileFlags | L | workspace: set by BuildAnimatedTileTables at run time; zero initially; read by AnimateTiles |
| 6989 | AnimTileFlagsTail | S/L/X | workspace: set by BuildAnimatedTileTables at run time; zero initially |
| 6A88..6B14 | IrisPointX .. IrisPointY (2 labels) | X | workspace: set by RunIrisClose at run time; zero initially |

#### Per-level and session odds (outside the reset block) (ds:6BAB..6BC2; default class mixed)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 6BAB | BridgeDipTile | S (never reset) | workspace: set by UpdatePlayerTileContact at run time; initial bytes AA 55 |
| 6BAD | CheckpointX | L | workspace: set by LoadLevel, ProcessPlayerContacts at run time; zero initially; read by UpdateL... |
| 6BAF | CheckpointY | L | workspace: set by LoadLevel, ProcessPlayerContacts at run time; zero initially; read by UpdateL... |
| 6BB1 | CeilingPushPtr | U | never written (always 0): CeilingTileHeadBump's push branch reads it as a record pointer, so it reads ds:0000; a no-op with shipped data (physics-and-collision.md, push branch quirk) |
| 6BBD | AnimVisibleFlag | T | workspace: set by AnimateTiles, ApplyCellChangeRecord +2 at run time; zero initially |
| 6BBE | PopupRingHead | F | workspace: set by EmitPlayerTrail, EmitPlayerTrailAt +2 at run time; zero initially; read by Up... |
| 6BC0..6BC1 | WanderStepX .. WanderStepY (2 labels) | T | workspace: set by UpdateFireflies, UpdateWanderingChild at run time; zero initially |
| 6BC2 | AnimRemapPtr | S (never reset) | workspace: set by AnimateTiles at run time; initial bytes 88 66 |

#### Per-life block (cleared by ResetLevelState) (ds:6BC4..6C0B; default class F)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 6BC4 | FineScroll | F | workspace: set by ClearStaggeredBlocks, CopyBackdropStrip +9 at run time; zero initially; read ... |
| 6BC5 | PlayerAltModeFlag | F | workspace: set by CheckBossHits, ProcessPlayerContacts +2 at run time; zero initially; read by ... |
| 6BC6 | MomentumCounter | F | workspace: set by UpdatePlayer at run time; zero initially |
| 6BC7 | PlayerAirFlags | F | workspace: set by ApplyBossPartContact, GroundTileReleaseLand +3 at run time; zero initially; r... |
| 6BC8 | StrokeCounter | F | workspace: set by UpdatePlayerStateCharge, UpdatePlayerStateCrouch +3 at run time; zero initial... |
| 6BC9 | EnergyPieces | F | workspace: set by DrainPlayerEnergy, ProcessPlayerContacts +1 at run time; zero initially |
| 6BCA | LastLandY | F | workspace: set by FinishPlayerLanding, GroundTileReleaseLand +1 at run time; zero initially |
| 6BCC | SpawnSideToggle | F | workspace: set by ProgramEntry, SpawnDropOverPlayer at run time; zero initially |
| 6BCD | AttackRecoveryTimer | F | workspace: set by UpdatePlayer, UpdatePlayerStateAttack +5 at run time; zero initially |
| 6BCE | ChargeLevel | F | workspace: set by IncrementChargeLevel, UpdatePlayer at run time; zero initially; read by Updat... |
| 6BCF | FrameFlagsRaw | F | workspace: set by AdvancePlayerAnim at run time; zero initially; read by UpdatePlayerStateAttac... |
| 6BD0 | AttackAnimLock | F | workspace: set by ApplyBossPartContact, ProcessPlayerContacts +7 at run time; zero initially; r... |
| 6BD1 | JumpFrame | F | workspace: set by FinishPlayerLanding, GroundTileReleaseLand +2 at run time; zero initially; re... |
| 6BD2 | FallCounter | F | workspace: set by GroundTileReleaseLand, LandPlayerOnGround +2 at run time; zero initially; rea... |
| 6BD3 | PlayerActionTicks | F | workspace: set by UpdatePlayerStateAttack, UpdatePlayerStateCharge +4 at run time; zero initial... |
| 6BD4 | AnimTickCounter | F | workspace: set by AnimateTiles at run time; zero initially |
| 6BD5 | SpritePassCounter | F | workspace: set by DrawSpriteObjects at run time; zero initially; read by AnimateTallyPotFlame, ... |
| 6BD9 | ScrollFollowGate | F | workspace: set by TryCaveTrigger at run time; zero initially; read by UpdateCameraFollow, Updat... |
| 6BDB | HorizontalInputHeld | F | workspace: set by UpdatePlayer at run time; zero initially; read by ApplyPlayerAcceleration |
| 6BDC | VerticalInputHeld | F | workspace: set by UpdatePlayer at run time; zero initially |
| 6BE0 | JumpCooldown | F | workspace: set by ApplyAirMotionAnim, FinishPlayerLanding +2 at run time; zero initially; read ... |
| 6BE1 | LandingBlockTimer | F | workspace: set by TryCaveTrigger, UpdatePlayer +2 at run time; zero initially; read by GroundTi... |
| 6BE2 | EnemyTransformTimer | F | workspace: set by UpdatePlayer, ApplyCollectionRewards at run time; zero initially; read by ProcessPlayerCont... |
| 6BE4 | RespawnState | F | workspace: set by TriggerPlayerRespawnCore, UpdatePlayer at run time; zero initially; read by C... |
| 6BE5 | EndSignal | F | workspace: set by PollInputState, ShowWorldMapScrollIn +3 at run time; zero initially; read by ... |
| 6BE6 | LevelEndMode | F | workspace: set by ProcessPlayerContacts at run time; zero initially; read by UpdateLevelState |
| 6BE7 | FrameKeptPace (FrameKeptPace?) | F | workspace: set by WaitSoundTicks at run time; zero initially; read by PresentFrame |
| 6BE8 | UnusedCountdown | F | workspace: set by UpdatePlayer at run time; zero initially |
| 6BEA | ShakeMagnitude | F | Screen-shake amount written by the object code (values 4, 7 and 9 in this region). DATA: ShakeM... |
| 6BEB | StateFrameCounter | F | workspace: set by UpdatePlayer at run time; zero initially |
| 6BED | HScrollDir | F | workspace: set by UpdateHorizontalCamera at run time; zero initially; read by EnterLevelView |
| 6BEE | VScrollActive | F | workspace: set by UpdateVerticalCamera at run time; zero initially; read by EnterLevelView |
| 6BF1 | VScrollTargetRow | F | workspace: set by UpdateVerticalCamera at run time; zero initially |
| 6BF3 | AirborneFlag | F | workspace: set by FinishPlayerLanding, GroundTileReleaseLand +4 at run time; zero initially |
| 6BF6 | SnowWind | F | workspace: set by UpdateWindAndFlakes at run time; zero initially; read by AnimateTiles, ApplyW... |
| 6BF8 | ShakeRows | F | workspace: set by CopyRingWindowToPage, RunGameOverScreen +1 at run time; zero initially; read ... |
| 6BFA | PlatformDeltaX | F | workspace: set by UpdateTerrainEntities at run time; zero initially; read by TryLandOnTerrainEn... |
| 6BFC | PlatformDeltaY | F | workspace: set by UpdateTerrainEntities at run time; zero initially; read by TryLandOnTerrainEn... |
| 6BFE | PlayerOnPlatform | F | workspace: set by TryLandOnTerrainEntity, UpdatePlayerStateJump +1 at run time; zero initially;... |
| 6BFF | BonusCompleteFlag | F | workspace: set by ApplyCollectionRewards at run time; zero initially |
| 6C00 | BonusFlashTimer | F | workspace: set by UpdatePlayer, ApplyCollectionRewards at run time; zero initially; read by UpdateHud |
| 6C01 | FadeOutActive | F | workspace: set by ProcessPlayerContacts, RunLevelIntroScene +2 at run time; zero initially |
| 6C02 | FadeInActive | F | workspace: set by ProcessPlayerContacts, RunLevelIntroScene +2 at run time; zero initially |
| 6C03 | PaletteFadeStep | F | workspace: set by ProcessPlayerContacts, RunLevelIntroScene +2 at run time; zero initially |
| 6C04 | LightsOffFlag | F | workspace: set by ProcessPlayerContacts at run time; zero initially; read by UpdateLevelState |
| 6C05 | BossCounter | F | workspace: set by ApplyBossPartContact, IncrementBossCounter +1 at run time; zero initially |
| 6C06 | BossVelX | F | workspace: set by CheckBossHits, UpdateBossFight at run time; zero initially |
| 6C08 | BossVelY | F | workspace: set by CheckBossHits, UpdateBossFight at run time; zero initially |
| 6C0A | BossAnimLatch | F | workspace: set by UpdateBossFight at run time; zero initially |

#### Game progress: score, tallies, HUD caches, collect masks (ds:6C0C..6CA8; default class G)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 6C0C | ExtraLifeBlocks | G | workspace: set by UpdateHud, UpdateLevelState at run time; zero initially |
| 6C0E | ScoreLow | G | workspace: set by SpawnDebrisElement, UpdateLevelState at run time; zero initially; read by Ren... |
| 6C10 | ScoreHigh | G | workspace: set by SpawnDebrisElement, UpdateLevelState at run time; zero initially; read by Ren... |
| 6C12 | ItemTallyCounts | G (per level) | workspace: set by ProcessPlayerContacts, UpdateLevelState at run time; zero initially |
| 6C9E | ItemTotal | G (per level) | workspace: set by ProcessPlayerContacts, ResetItemTally at run time; zero initially; read by Up... |
| 6CA0 | HudCacheScoreLow | X | workspace: set by UpdateHud at run time; zero initially |
| 6CA2 | HudCacheScoreHigh | X | workspace: set by DrawStatusBarBackground, UpdateHud at run time; zero initially |
| 6CA4 | HudCacheLives | X | workspace: set by DrawStatusBarBackground, UpdateHud at run time; zero initially |
| 6CA5 | HudCacheEnergy | X | workspace: set by DrawStatusBarBackground, UpdateHud at run time; zero initially |
| 6CA6 | HudCacheBonus | X | workspace: set by DrawStatusBarBackground, UpdateHud at run time; zero initially |
| 6CA7 | BonusLetterMask | G | workspace: set by ProcessPlayerContacts, ProgramEntry +1 at run time; zero initially; read by U... |
| 6CA8 | **SpecialItemMask** (was SpecialItemMask) | G | workspace: set by ProcessPlayerContacts, ProgramEntry +1 at run time; zero initially |

#### Flakes (and fireflies at 6EA9h, unlabelled) (ds:6CA9..6CA9; default class F)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 6CA9 | FlakeTable | F | workspace: set by UpdateWindAndFlakes at run time; zero initially |

#### Constant tables, player weapon state (ds:6F90..7B1B; default class C/G)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 6F90 | SineTable | C | initialized state: read by RunIrisClose, SetChildOrbitPosition; no direct writer found; initial... |
| 7090 | CosineTable | C | text |
| 7190 | FrameWidths | C | initialized state: read by DrawSpriteObjects, TestHitboxOverlap; no direct writer found; initia... |
| 7191 | FrameHeights | C | initialized state: read by LoadSpriteSheet, TestHitboxOverlap +2; no direct writer found; initi... |
| 7522 | MapMarkerFrameSize | C | initialized state: read by ShowWorldMapScrollIn; no direct writer found; initial non-zero bytes |
| 752A | FrameHotX | C | initialized state: read by DrawSpriteObjects, TestHitboxOverlap; no direct writer found; initia... |
| 752B | FrameHotY | C | workspace: set by LoadSpriteSheet at run time; initial non-zero bytes; read by DrawSpriteObject... |
| 78C4 | VScrollDirtyStepPtr | S (front end) | workspace: set by RunFrontEnd at run time; initial bytes 4A 79; read by UpdateVerticalCamera |
| 78C6 | VScrollStepTable | C | initialized state: read by UpdateVerticalCamera; no direct writer found; initial non-zero bytes |
| 79CE | JumpArcVelTable | C | initialized state: read by UpdatePlayerStateJump; no direct writer found; initial non-zero byte... |
| 79EC | ProjectileKindHandlers | C |  |
| 7B04..7B08 | WeaponOverlayTable .. WeaponFlags (4 labels) | C | initialized state: read by UpdatePlayerStateAttack, UpdatePlayerStateCharge +4; no direct write... |
| 7B18 | PlayerWeaponType | G | workspace: set by ProcessPlayerContacts, ProgramEntry +6 at run time; initial bytes 03 |
| 7B19 | PlayerAttackPower | G | workspace: set by ProgramEntry, UpdatePlayerStateAttack +5 at run time; zero initially; read by... |
| 7B1A | AltMomentumStep | S (never reset) | workspace: set by UpdatePlayer, UpdatePlayerRenderSlot at run time; initial bytes 03 |
| 7B1B | AltPitchFrames | C | initialized state: read by UpdatePlayerRenderSlot; no direct writer found; initial non-zero byt... |

#### Player animation and dispatch tables (ds:7B7F..7DA9; default class C)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 7B7F | InputAnimTable | C | initialized state: read by UpdatePlayer; no direct writer found; initial non-zero bytes |
| 7CDF | AnimSeqPtrTable | C | initialized state: read by SetPlayerAnim, SetPlayerAnimLocked +3; no direct writer found; initi... |
| 7D2F | StateHandlers | C |  |
| 7D6F | AltStateHandlers | C |  |
| 7D95 | SideTileHandlers | C |  |
| 7D9B | GroundTileHandlers | C |  |
| 7DA9 | CeilingTileHandlers | C |  |

#### Particle pools (ds:7DAF..7DE6; default class F)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 7DAF | L5Projectile | F | Level-5 projectile records at 7DAFh, 5 records of 11 bytes: +0 word X, +2 word Y, +4 word frame... |
| 7DE6 | DebrisRecord | F | Chain-dot pool at 7DE6h, 20 records of 6 bytes: +0 word X (FFFFh = free), +2 word Y, +4 byte kind ... |

#### Level tables (LoadLevel) and the per-life mutable block 815Eh..9202h (ds:7E5E..9202; default class L/F)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| 7E5E | SideTileClassTable | L | side tile class table (xlat index = tile id; filled by LoadLevel) |
| 7F5E | GroundTypeTable | L | ground type table (xlat index = tile id; filled by LoadLevel) |
| 805E | TileFlagsTable | L | table: tile flags, 256 x byte (&0Fh handler, 40h foreground, 10h side-solid); filled by LoadLev... |
| 815E | CameraBandTopRow | L (template copy) | level data: written by LoadLevel (block copy) and ResetLevelState (template); read by UpdateVerticalCamera; zero initially |
| 8160 | LevelStartX | L (template copy) | level data: written by LoadLevel (block copy) and ResetLevelState (template); read by LoadLevel, ResetRenderSlots; zero initially |
| 8162 | LevelStartY | L (template copy) | level data: written by LoadLevel (block copy) and ResetLevelState (template); read by LoadLevel, ResetRenderSlots; zero initially |
| 8164 | CameraRightLimitCol | F (template) | workspace: set by TryCaveTrigger at run time; zero initially; read by ScrollViewRight, UpdatePl... |
| 8166 | LevelFlags | F (template) | workspace: set by TryCaveTrigger at run time; zero initially; read by EnterLevelView, GroundTil... |
| 8167 | TileForegroundGraphic | L (template copy) | table: word per tile (fg tile graphics index; 652 bytes here); filled by LoadLevel from the lev... |
| 8C89 | SpriteBankA | F | workspace: set by RebaseEntitySpriteRefs at run time; initial bytes 35 00; read by ScrollEffect... |
| 8C8B | SpriteBankB | F | workspace: set by RebaseEntitySpriteRefs at run time; initial bytes 38 01 |
| 8E1D | TileSolidProps | L (template copy) | tile solid/slope property table (xlat index = tile id; filled by LoadLevel) |
| 91F7..91F9 | BossMinX .. BossMaxX (2 labels) | F (template) | level data: written by LoadLevel (block copy) and ResetLevelState (template); read by UpdateBossFight; zero initially |
| 91FB | BossLevelFactor | F (template) | level data: written by LoadLevel (block copy) and ResetLevelState (template); read by ApplyBossPartContact, UpdateBossFight; zero in... |
| 91FC | BossEnergy | F (template) | workspace: set by CheckBossHits at run time; zero initially; read by UpdateBossFight |
| 91FE | BossState | F (template) | 0FFh = inactive; 0..5 and 7 are active states (not individually named); 6 = defeated (set when ... |
| 91FF | BossX | F (template) | workspace: set by UpdateBossFight at run time; zero initially; read by ApplyBossPartContact, Ch... |
| 9201 | BossY | F (template) | word; written by UpdateBossFight; zero initially |

#### Simulation scratch and sequences (ds:A2A8..A343; default class mixed)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| A2A8 | CellChangeMarks | T (respawn scratch) | workspace: set by TriggerCellChangeGroup at run time; zero initially |
| A30E..A310 | WanderDistSqLow .. WanderDistSqHigh (2 labels) | T | workspace: set by UpdateWanderingChild at run time; zero initially |
| A312 | FollowerOverlapMode | T | workspace: set by UpdateFollowerSlots, UpdateLevel5Sequence at run time; initial non-zero bytes... |
| A324..A325 | Level5HitRecoil .. Level5HitsLeft (2 labels) | L5 | workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially |
| A326 | Level5Phase | L5 | workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially; read by Spa... |
| A328..A32C | Level5PartCFrame .. Level5StepsLeft (5 labels) | L5 | workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially |
| A32E | LastSpawnedChild | T | Pointer to the child made by the latest successful spawn (set in SpawnChildAtOwner, SpawnDropOv... |
| A330 | LandingFlag | T | workspace: set by TestHitboxOverlap at run time; zero initially; read by CheckPlayerBossContact... |
| A331 | LandingDepth | T | workspace: set by TestHitboxOverlap at run time; zero initially; read by ProcessPlayerContacts |
| A333 | BiosSeed | S | workspace: set by ComputePasswordCode at run time; zero initially |
| A335 | BiosSeedReady | S | workspace: set by ComputePasswordCode at run time; zero initially |
| A336 | EffectOriginX | T | workspace: set by DestroyObjectWithDebris, DrainPlayerEnergy +7 at run time; zero initially; re... |
| A338 | EffectOriginY | T | workspace: set by DestroyObjectWithDebris, DrainPlayerEnergy +8 at run time; zero initially; re... |
| A33A | EffectFrame | T | workspace: set by DestroyObjectWithDebris, DrainPlayerEnergy +8 at run time; zero initially; re... |
| A33C | LastEffectTick | S (never reset) | workspace: set by TickCellChangeTimer at run time; zero initially |
| A33E | LastDebrisSlot | T | workspace: set by SpawnDebrisElement at run time; zero initially; read by DestroyObjectWithDebr... |
| A340 | ScriptFrameFlags | F* | Bits 13..15 of the last script frame command (copied by UpdateObjects). Read by child handlers ... |
| A341 | PlayerBoxSpawnIndex | L | workspace: set by ProgramEntry, SpawnChildOnPlayerBox at run time; zero initially |
| A343 | PlayerBoxSpawnOffsets | C | initialized state: read by SpawnChildOnPlayerBox; no direct writer found; initial non-zero byte... |

#### Score and pop-up tables (ds:A353..A3F1; default class C)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| A353 | BonusPointTable | C | word points per item class 0..10h (10 .. 10000) DATA: score table: word per pop-up code 4Ah..5A... |
| A375 | BonusItemClass | C | byte class per tally item index 0..6Fh (StompPopupFrames follows) |
| A3E5 | StompPopupFrames | C | initialized state: read by ProcessPlayerContacts; no direct writer found; initial non-zero byte... |
| A3F1 | KillPopupCounts | C | score pop-up count table: byte i = pieces for (object phase >> 3) & 7 (6 bytes + 2 zero) |

#### Boss fight workspace (ds:A3F7..A425; default class L*)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| A3F7 | BossStateTimer | L* | workspace: set by CheckBossHits, UpdateBossFight at run time; zero initially |
| A3F9..A3FA | BossOpByte .. BossMirrored (2 labels) | L* | workspace: set by UpdateBossFight at run time; zero initially; read by ComputeBossPose |
| A3FB | BossDistX | L* | workspace: set by UpdateBossFight at run time; zero initially |
| A3FD | BossHitTick | L* | workspace: set by CheckBossHits at run time; zero initially |
| A3FF | BossAnimCursor | L* | workspace: set by UpdateBossFight at run time; initial bytes 27 A4 |
| A401 | BossAnimPtr | L* | workspace: set by UpdateBossFight at run time; zero initially |
| A403..A405 | BossPart0X .. BossPart0Y (2 labels) | L* | workspace: set by UpdateBossFight at run time; zero initially; read by ComputeBossPose |
| A407..A420 | BossPart0Frame .. BossPart4FrameHi (18 labels) | L* | workspace: set by ComputeBossPose at run time; zero initially |
| A421 | BossStrikePartSlot | L* | workspace: set by PlaceBossParts at run time; zero initially; read by CheckPlayerBossContact |
| A423 | BossGuardPartSlot | L* | workspace: set by PlaceBossParts at run time; zero initially; read by CheckHazardHitsBoss, CheckPlaye... |
| A425 | BossWeakPartSlot | L* | workspace: set by PlaceBossParts at run time; initial non-zero bytes; read by CheckHazardHitsBoss, Ch... |

#### Level-9 script workspace (ds:A4F7..A519; default class F*)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| A4F7 | Level9ScheduleCursor | F* | workspace: set by RunLevel9Script at run time; initial non-zero bytes |
| A515..A516 | Level9RepeatsLeft .. Level9HitCycle (2 labels) | F* | workspace: set by RunLevel9Script at run time; zero initially |
| A517 | Level9ScriptPtr | F* | Level-9 bytecode cursor (RunLevel9Script). pre2_port conflict M lists this address as the boss ... |
| A519 | Level9BossEnergy | F* | workspace: set by RunLevel9Script at run time; initial non-zero bytes |

#### World map, front end, code entry (ds:B148..B1BB; default class C/S/X)

| ds | Label | Class | Generated cross-reference (abridged) |
|---|---|---|---|
| B148 | MapNodeTable | C | map stage node table: 10 word pairs (x in pixels, y) for stages 0..9 |
| B14A | MapNodeTableY | C | map stage node table continued from B148h: word pairs (x in pixels, y), stages 0..9 |
| B197 | ExpertFlag | X | written by UpdateModeSelectFrame and UpdateCodeEntryFrame through ds:[0B197h]; read by RunFrontEnd; zero initially |
| B198 | **ExpertMode** (was ExpertMode) | G | workspace: set by RunFrontEnd at run time; zero initially; read by BuildDecorList, ProgramEntry... |
| B199 | PrevMapScrollX | C/S/X | workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially |
| B19B | PrevMapScrollY | C/S/X | workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially |
| B19D | MapScrollX | C/S/X | workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially |
| B19F | MapScrollY | C/S/X | workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially |
| B1A1 | ScreenStartOffset | C/S/X | workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially |
| B1A3 | PrevScreenStartOffset | C/S/X | workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially |
| B1A5 | WavePhase | C/S/X | workspace: set by RunCallbackMapScreen at run time; zero initially |
| B1A6 | TextCursorOffset | C/S/X | padding/unused: no reference found (searched routine accessors) |
| B1A8 | CodeInputCount | C/S/X | workspace: set by RunCallbackMapScreen at run time; zero initially |
| B1AA | CodeEntryState | C/S/X | workspace: set by RunCallbackMapScreen at run time; zero initially |
| B1AB | TextAdvance | C/S/X | workspace: set by RunCallbackMapScreen at run time; zero initially |
| B1AC | TextFontBank | C/S/X | padding/unused: no reference found (searched routine accessors) (LEN also covers FrameCallback) |
| B1AE | FrameCallback | C/S/X |  |
| B1B0 | CodeErrorTimer | C/S/X | padding/unused: no reference found (searched routine accessors) (LEN also covers ScreenExitRequ... |
| B1B2 | ScreenExitRequested | C/S/X |  |
| B1B3 | CodeHistory0 | C/S/X | padding/unused: no reference found (searched routine accessors) |
| B1B5 | CodeHistory1 | C/S/X | padding/unused: no reference found (searched routine accessors) |
| B1B7 | CodeHistory2 | C/S/X | padding/unused: no reference found (searched routine accessors) |
| B1B9 | CodeValue | C/S/X | padding/unused: no reference found (searched routine accessors) |
| B1BB | ScreenFirstFrame | C/S/X | UNKNOWN: not yet classified as code or data |
