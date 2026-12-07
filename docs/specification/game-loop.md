# Program lifecycle and the gameplay tick (specification)

Owner: semantic-closure worker LOOP. Source of truth: src/MODULE1..4.ASM (labels cited). C
renderings: c/game.c (ProgramEntry, LevelRestart, `LevelStart` = LevelStart, `MainFrameStep` = one
MainFrameLoop iteration), c/level.c (UpdateLevelState and its paths, ResetLevelState,
ResetRenderSlots). State inventory and reset matrix: [game-state.md](game-state.md).

Names proposed here (build/proposals/SC-LOOP.txt): `SceneHeapBase` = SceneHeapBase, `ExpertMode` =
ExpertMode, `SpecialItemMask` = SpecialItemMask. Labels owned by other workers are cited as they are in
the source; where a sibling proposal exists the proposed name is given once:

| Label | Proposed elsewhere | Meaning used here |
|---|---|---|
| DemoPlayback | DemoPlayback (SC-INPUT) | 1 while the attract demo replays the input log |
| InputLogCursor | InputLogCursor (SC-INPUT) | byte cursor in the input log at ds:003F |
| InputFire..27ED | InputFire, InputLook, InputUp, InputDown, InputRight, InputLeft (SC-INPUT) | per-tick input bits |
| SlowTickCount | SlowTickCount (SC-TIME) | 18.2 Hz wall-clock counter |
| LastFrameTick, FrameKeptPace | LastFrameTick, FrameKeptPace (SC-TIME) | frame pacing |
| LevelMusicSlot | LevelMusicSlot (SC-INPUT/FRONT) | music resource slot per level |
| SpritePassCounter (ds:6BD5, word) | - | the gameplay frame counter (section 4.2) |
| EnemyTransformTimer | - | transform timer (660 ticks after the three special items) |
| ApplyCollectionRewards | - (PLAYER) | end-of-tick bonus check (BONUS letters, special items) |

Related specifications: [timing.md](timing.md) (pacing, clocks, pause), [frontend.md](frontend.md)
(all screens), [input.md](input.md) (PollInputState, demo log), [player.md](player.md),
[entities.md](entities.md), [bosses.md](bosses.md), [level-progression.md](level-progression.md)
(exit/warp/tally rules), [rendering.md](rendering.md), [audio.md](audio.md),
[level-format.md](level-format.md).

## 1. Summary for a reimplementation

- The game is one loop of **fixed ticks**; one tick = one presented frame (24.28 Hz with the
  default PIT set-up, timing.md). There is no separate render rate in the original.
- A tick is not "update then draw": drawing routines run in the middle of the tick and four of
  them **write simulation state** (the frame counter, per-object visibility flags, the shared
  random generators, the wind). A reimplementation that renders separately must keep these
  state effects inside the tick, at their position (section 5).
- The simulation sees the world **as it was drawn in the previous tick**: an object takes part
  in player contacts, projectile hits and several AI decisions only if the previous tick's
  sprite pass found it inside the view (section 4.3). Visibility is part of the game rules.
- Level/life boundaries are handled by one state machine (UpdateLevelState) that either lets the
  tick finish, rebuilds the level in place (checkpoint respawn), or leaves the tick and re-enters
  through LevelRestart with AX = 0 (next level, warp) or AX = 1 (new game via the front end).
  What each boundary resets is tabulated in game-state.md section 3.

## 2. Program lifecycle

```
ProgramEntry ── start-up (section 3) ──> LevelRestart(AX = SceneHeapBase, nonzero)

LevelRestart(AX):                                         (MODULE1 LevelRestart)
  NextFreeSegment = SceneHeapBase
  AX != 0: FadeOutPaletteToBlack, SetLevelVideoMode, new-game resets (section 6.1),
           music slot 3, RunFrontEnd  -> CurrentLevel, ExpertMode, maybe DemoPlayback = 1 (demo)
  8 <= CurrentLevel <= 9 and ExpertMode = 0:  CASTLE picture, button, LevelRestart(AX = 1)
  CurrentLevel < 0Ah: SetLevelVideoMode, ShowWorldMapScrollIn
  LevelStart (LevelStart, section 6.3)
  loop: tick (section 4)
        UpdateLevelState: CF = 0 -> finish the tick, next tick
                          CF = 1 -> LevelRestart(AX)   (AX = 0 or 1, section 7)
```

AX is a boolean: **nonzero = go through the front end (new game)**, zero = enter CurrentLevel
directly. Values used: ProgramEntry passes NextFreeSegment (always nonzero); UpdateLevelState
returns AX = 0 (exit to the next level, warp, warp return) or AX = 1 (game over, demo end, ending);
the castle path re-enters with AX = 1. No other value is produced (UpdateLevelState: `xor ax, ax`
at entry, one `inc ax` at loc_4C99 before the three AX = 1 paths).

The program never returns to DOS on its own: the only exit is ESC in KeyboardIsr (platform).

## 3. Start-up (ProgramEntry) reduced to its semantics

| Step (ASM order) | Semantic content | Class |
|---|---|---|
| Command tail parse | options, section 3.1 | configuration |
| NextFreeSegment = first paragraph after DATA; INT 24h vector; SwapInt08Int09Vectors; INT 12h -> ConventionalTopSeg | heap and interrupt installation | platform |
| ReadClockYear -> ClockYear | the year decides two screens: late-year credits (>= 1996) and the ending's intro picture (>= 1994) (frontend.md S1, S16) | observable configuration |
| ProbeCpuClass -> CpuClass | observable: passwords depend on it (ComputePasswordCode rotates by CpuClass), and the vertical-camera step table (VScrollDirtyStepPtr, section 8.4); also OPL use (>= 2) | platform with gameplay leaks |
| CalibrateJoystick, CheckVgaAdapter, SetLevelVideoMode | device set-up | platform |
| KEYB.SQZ, first 800h bytes -> DATA:003F | the initial attract-demo recording (level byte 083Eh, mode byte 083Dh; input.md) | content |
| PIT ch0 = 4000h | 72.83 Hz tick, so 24.28 ticks/s (timing.md) | timing |
| ALLFONTS.SQZ -> FontSheetSegment | font and HUD glyph sheet (quirk at FontSheetSegment: the store lands in the font data) | assets |
| ShowLateYearCredits, InitSoundDevices, ShowTitusScreen, music slot 3, ShowPresentTitle | screens S1-S3 (frontend.md), sound set-up (audio.md) | presentation / platform |
| InitResourceMemory | resource cache placement (EMS/XMS/disk) | platform |
| FRONT.SQZ -> ForegroundTileSegment unless /A | foreground-over-sprite tiles | assets |
| LoadSpriteSheet | sprite frames and frame tables (FrameWidths..FrameHotY) | assets |
| SceneHeapBase = NextFreeSegment; LevelRestart(AX = NextFreeSegment) | start the front end | lifecycle |

### 3.1 Options

Parse rule (quirk, ProgramEntry loc_0016..loc_0072): the scan looks for '/', upper-cases the next
character and tests every letter in sequence; every letter falls through to the /V test, and
anything but V ends the scan. So **only the first switch takes effect**, except that /V lets
the scan continue. Defaults: OptionBits = 001Fh, SoundEnabledFlag = FFh, OptionVByte = FFh.

| Switch | Effect in the program | Observable meaning |
|---|---|---|
| /F | OptionBits &= ~01h | no palette fades: ShowMode13PictureFadeIn writes 160 entries at once; FadeOutPaletteToBlack returns at once |
| /M | SoundEnabledFlag = 0 | InitSoundDevices returns at once: no SAMPLE.SQZ, no sound device, no music, no effects |
| /A | OptionBits &= ~02h | FRONT.SQZ not loaded; DrawForegroundOverSprites is gated off: sprites are never covered by foreground tiles |
| /E | OptionBits &= ~04h | InitResourceMemory skips EMS (platform) |
| /X | OptionBits &= ~08h | skips XMS (platform) |
| /L | OptionBits &= ~10h | no resource cache: every resource is loaded from disk on use (platform) |
| /D | OptionBits &= ~20h | no effect: bit 20h is clear by default and nothing sets it |
| /B | OptionBits \|= 40h | low-memory mode: ActivateResourceSlot does not page in music (no music), no module window; also set by the memory check near cs:1F23 |
| /V | OptionVByte = 1 | skips the VGA probe; with OptionVByte != 5 no DAC fades and no start-up DAC block (SetDacBlock0To15IfFlag, FadeOutPaletteToBlack); RedrawTileIfVisible uses its OptionVByte < 3 layout (an adapter-compatibility path, rendering.md) |

None of the switches changes a gameplay rule. A reimplementation needs at most /F (fades) and
/A (foreground over sprites) as presentation preferences, and /M as "sound off".

## 4. The gameplay tick (MainFrameLoop)

### 4.1 Sequence

Classes: **SIM** simulation (writes state the rules read), **ANIM** advances presentation-only
state once per tick, **DRAW** draws into the off-screen page, **VIS** computes state the
simulation reads, **RNG** consumes a generator shared with the simulation, **ONE-SHOT** a
presentation event triggered by simulation state, **TIME** pacing, **FB** framebuffer
management. "prev" = written in the previous tick.

| # | Call | One line | Class |
|---|---|---|---|
| 0 | `sti` | interrupts on (platform) | - |
| 1 | UpdatePopupRing | ages the 5 dust/trail records (slots 6..10): frame +1, Y -1, freed at frame 3Ah | ANIM |
| 2 | UpdateFollowerSlots | player attack records (projectile slots 2..5; slot 0 when not in alt mode) vs. the 12 child objects (damage, kill, score) and vs. secret cells (reveal, score); a slot-0 hit (object or secret cell) bounces the player (PlayerVelY = FFB0h, only when PlayerVelY != 0) | SIM, RNG |
| 3 | UpdateObjects | boss, level-5 and level-9 sequences, the 12 child objects, the entity list (spawns); may kill the player (DrainPlayerEnergy) | SIM, RNG |
| 4 | UpdatePlayerProjectiles | moves projectile slots 2..5; frees a slot not drawn last tick (+5 bit 20h clear) | SIM (reads prev VIS) |
| 5 | UpdateBurstParticles | physics of the 32 burst/bonus records at 50A8h (collectable items) | SIM |
| 6 | TickDebrisSlots | score/1UP pop-ups at 5450h: Y -1, lifetime -1, freed at exactly 0 | ANIM |
| 7 | UpdateTerrainEntities | moving platforms/terrain entities; visible ones copied to slots at 5570h; riding deltas; PlayerOnPlatform | SIM |
| 8 | UpdatePlayer | pause (WaitWhilePaused), in-game credits (TryShowCredits), F1/F2, **input sample (PollInputState)**, state machine, motion, collision, saturating timers (incl. RespawnState, EnemyTransformTimer, ShakeMagnitude) | SIM (input) |
| 9 | ProcessPlayerContacts | player vs. child objects and vs. the 52 pool/list records (stomp, hurt, pickups, checkpoint, exit, warp, letters, special items) | SIM (reads prev VIS) |
| 10 | BuildEffectDrawList | copies the effect sources inside the camera window (max 20) into the list at 52E8h (the collectable decor items); steps their sway | SIM (camera-dependent) |
| 11 | TryCaveTrigger | hidden passage: teleport player and camera, then a mini-tick (section 4.5) | SIM, FB, DRAW, VIS |
| 12 | UpdateProximityTriggers | trigger blocks: map edits, ShakeMagnitude = 7 | SIM |
| 13 | UpdateCameraFollow | CameraCol/CameraRow/FineScroll from the player; scrolls the tile ring | SIM (camera), FB |
| 14 | AnimateTiles | only while AnimVisibleFlag (an animated tile in view): AnimTickCounter +1, phase step every 4 ticks (every 2 when SnowWind >= 14h, unsigned), redraw of animated tiles in the ring | ANIM, FB |
| 15 | RedrawOverlayTiles | redraws class >= 1 tiles of the 20x12 window when the camera cell changed; sets GridDirtyFlag | FB (writes a camera input, 8.4) |
| 16 | CopyRingWindowToPage | play field from the ring into DrawPage, offset by ShakeRows | DRAW |
| 17 | UpdateEffectParticles | moves each live point particle of the 20 at 7DE6h, OR-plots it when inside the view, then frees it unconditionally (one-tick lifetime) | ANIM, DRAW (pool coupling, 8.3) |
| 18 | DrawSpriteObjects | **frame counter += 1**; for every record: drawn flag recomputed, flash flag cleared when drawn, blink countdown -1; draws | VIS, DRAW |
| 19 | DrawForegroundOverSprites | foreground tiles over drawn sprites (not with /A) | DRAW |
| 20 | UpdateFireflies | moves and OR-plots the 20 firefly/wall-impact records at 6EA9h | ANIM, DRAW, RNG |
| 21 | UpdateWindAndFlakes | every 4th tick steps the wind script (SnowWind); while SnowWind != 0 moves/plots the flakes and re-seeds one flake | SIM (wind), DRAW, RNG |
| 22 | UpdateLevelState | level/life state machine (section 7); CF = 1 leaves the tick here | SIM |
| 23 | UpdateHud | extra life per 25000 points (Lives, 1UP pop-up) unless RespawnState != 0; HUD redraw from caches | SIM, DRAW |
| 24 | PresentFrame | FlipDisplayPage (show DrawPage), WaitSoundTicks (3 timer ticks since the last frame) | FB, TIME |
| 25 | StepPaletteFade | one step of the 16-colour fade (FadeOutActive/FadeInActive, PaletteFadeStep) | ANIM (DAC) |
| 26 | ApplyCollectionRewards | BONUS letters complete: bonus burst at the player, BonusFlashTimer; or special items 3..5 complete: EnemyTransformTimer = 294h | SIM, ONE-SHOT |
| 27 | UpdateCameraShake | while ShakeMagnitude >= 2: on odd frame counter PlayerY -= 3 (unless anim 5 or 20h), magnitude +1, ShakeRows = magnitude; even: ShakeRows = 0 | SIM, VIS input |

Steps 23..27 run only when UpdateLevelState returns CF = 0 (including the in-place checkpoint
respawn, which returns CF = 0 after its own 60-frame death bounce).

### 4.2 The frame counter (SpritePassCounter, word at ds:6BD5)

- Incremented (16-bit, wraps) only by DrawSpriteObjects, i.e. at step 18 of the tick, and also
  by every DrawSpriteObjects call inside nested sequences (death bounce, exit sequence, cave
  trigger, game-over screen). Reset to 0 by ResetLevelState (it lies in 6BC4h..6C0Bh).
- Steps 1..17 of tick n see value N; steps 19..27 see N + 1; the next tick's steps 1..17 see
  N + 1. Readers (all test low bits unless noted): UpdateBurstParticles (&1), MaybeEmitPlayerTrail
  (&3), BuildEffectDrawList (&1), UpdateProximityTriggers (&3), child handlers (&3, &7),
  CheckBossHits (word difference, 22-tick damage cool-down), TickCellChangeTimer (word),
  UpdateChargerChild (&3), UpdateLevel5Sequence (&3), UpdateBossFight (&7),
  DrawSpriteObjects blink (&3), UpdateFireflies (&0Fh), UpdateWindAndFlakes (&3), UpdateHud
  (&1), UpdateCameraShake (&1), exit-sequence loops (AnimateTallyPotFlame &3, ItemTallyPath &7).
- Consequence: a reimplementation keeps one integer frame counter, increments it between the
  "simulation" and "late" halves of the tick exactly as above, and resets it per life.

### 4.3 Visibility pass (DrawSpriteObjects)

DrawSpriteObjects walks the 116 render records from slot 115 down to slot 0. For each record
with +4 != FFFFh it clears +5 bit 20h ("drawn"), decrements +11h (saturating at 0), and, if the
sprite passes the window tests (camera, FineScroll, ShakeRows, frame size, rows 0..175, columns
0..319; the left + width test is an exact signed 16-bit test, rendering.md 3.3), sets bit 20h
and clears bit 40h (flash request). A record whose blink countdown is nonzero after the
decrement is drawn as a black (colour 0) silhouette when SpritePassCounter & 3 != 0 and
normally on the 4th tick; it counts as drawn either way.

Bit 20h is read by the simulation of the **next** tick: UpdatePlayerProjectiles (undrawn
projectile freed), ProcessPlayerContacts (both loops: undrawn records are not touched),
UpdateLaunchedChild, UpdateChargerChild, UpdatePatrolChild, UpdateGroundChild, CullChildAt,
ApplyBossPartContact, SpawnPlayerBurst. The +11h countdown is the only thing that ever
decrements a record's blink/countdown byte (UpdateBurstParticles sets it to 0Fh and frees the
record when the timer is negative and +11h has reached 0), so burst-item expiry also depends on
this pass. The flash bit 40h is set by hits (ProcessPlayerContacts, ApplyFollowerHitToObjects,
UpdateLevel5Sequence, CheckBossHits on the boss parts) and lasts until the record is next drawn.

So the visibility rule is part of the game: the sprite window (320 x 176 pixels at the camera
position, shifted by ShakeRows) decides who can be hit or touched. A reimplementation must
compute exactly this window in the tick, independent of the actual display size (a wider
display must not widen it; pre2_port's widescreen pickup projection does, see the ledger).

### 4.4 Observable data dependencies inside and across ticks

Each line: writer -> reader, variable, consequence. Numbers refer to 4.1.

1. **Frame counter**: 18 -> 19..27 and next tick 1..17 (4.2).
2. **Visibility**: 18 -> next tick 4, 9, 3 (4.3). Uses the camera of 13 and ShakeRows of the
   previous tick's 27.
3. **Camera** (CameraCol, CameraRow, FineScroll): 13 -> 14..21 this tick; 3 (IsInCameraWindow,
   CullChild*), 7 (visible terrain slots), 10 (collectable window) only next tick. TryCaveTrigger
   (11) moves the camera before 13.
4. **Collectable decor list** (52E8h, 20 records): 10 builds it after 9 tested it, so contacts are
   tested against the list built in the previous tick (prev camera, prev sway); list records point
   back at their source (+9) and pickups retire the source.
5. **Input** (InputFire..27ED): sampled inside 8. Step 3 (CheckPlayerBossContact reads 27EA)
   uses the previous tick's sample; 9 uses this tick's.
6. **Death timing** (RespawnState): TriggerPlayerRespawnCore sets 2; the UpdatePlayer tail
   decrements (saturating); 22 acts at exactly 1. A death caused in 3 (DrainPlayerEnergy) or in
   8 is handled in the same tick; a death caused in 9 is handled one tick later, and that extra
   tick runs with RespawnState = 2 (no HUD, no extra-life check: 23 returns at once).
7. **Level-end requests**: LevelEndMode (9: exit 1, warp FFh), EndSignal (8: F2 key = 1, leaving
   level 0Eh = FFh; PollInputState in demo = 1; TriggerPlayerRespawnCore with no lives = 1) are
   consumed by 22 in the same tick. The exit object rewrites CurrentLevel in 9 (2 -> 0Ch,
   0Dh -> 2, 6 -> 0Eh, 0Fh -> 6) before 22 reads it (level-progression.md); 11 (level-5 test)
   would see the new id in that tick.
8. **Score -> extra life**: score is added in 2, 9 (SpawnDebrisElement codes 4Ah..5Ah) and in the
   exit tally (22); 23 converts it into lives in the same tick, but only when 22 returns CF = 0
   and RespawnState = 0. Score added by the tally is converted in the first tick of the next
   level (ExtraLifeBlocks persists).
9. **Bonus events**: BonusLetterMask / SpecialItemMask written in 9 are acted on by 26 in the same
   tick; if 22 leaves the tick (CF = 1), 26 is skipped and the full mask is acted on at the end
   of the first tick that completes (next level or after a respawn: the masks are not reset).
   EnemyTransformTimer set by 26 is decremented by the next tick's 8 and read by 3 and 9.
10. **Shake**: ShakeMagnitude set by impacts (3, 8 landings, 9, 12) and decremented in 8; 27
    turns it into ShakeRows and lifts PlayerY by 3 on odd frames. ShakeRows is read by the next
    tick's 16 and 18 (visibility). PlayerY is shifted before the next tick's physics.
11. **Wind**: 21 steps SnowWind every 4th tick; the next tick's 8 (ApplyWindDrift) and 14
    (animation rate: every 2 ticks when SnowWind >= 14h) read it.
12. **Wind generator** (NextWindRandom; WindRandA/B/C/Word): consumed in tick order by 2, 3, 9, 20,
    21 (3 values per tick while SnowWind != 0; 2 per firefly whose timer expires). 20 and 21
    are drawing routines, but removing or reordering them changes every later random value of
    the simulation.
13. **Pseudo-random seed** (StepRandomSeed, RandomSeed): consumed by 20 (2 per expiring firefly)
    and by UpdateWanderingChild inside 3. Firefly activity therefore changes the wandering
    children's paths.
14. **Fireflies are written by the simulation**: SpawnFireflyAtPlayer (player wall impacts) creates
    records, ProcessPlayerContacts (one pickup) scatters all 20; 20 moves them.
15. **GridDirtyFlag**: 15 -> next tick 13 (UpdateVerticalCamera chooses the step table by it; only
    observable when VScrollDirtyStepPtr != 78C6h, 8.4).
16. **Effect-particle pool** (7DE6h): 17 frees every record after plotting it, so the pool is
    empty at each tick start; spawns in 3 (rope children, 3 dots each via SpawnDebrisLine) use
    AllocDebrisRecord, which has no bound and runs past the pool into SideTileClassTable when
    more than 20 dots are spawned in one tick (a 7th rope child; entities.md). Only the per-tick
    spawn count matters, not the view.
17. **Terrain riding**: 7 -> 8 (PlayerOnPlatform, PlatformDeltaX/Y, landing) and -> 13.
18. **Projectile hit order**: 2 tests the attack records at their previous-tick positions
    against objects before 3 moves the objects and 4 moves the projectiles.
19. **Fade**: FadeOutActive/FadeInActive set by 9 (light pickups) or the exit sequence; 25
    steps the DAC after the flip, so the change appears in the next presented frame.

Pairs not listed have no shared written state found by the static read/write sets of the
routines (tools/graph.py bodies, transitively) plus the record-pointer accesses checked by hand.

### 4.5 Irregular ticks

- **Cave trigger tick** (TryCaveTrigger hit): after moving player and camera it runs
  RedrawOverlayTiles, CopyRingWindowToPage, UpdateTerrainEntities, BuildEffectDrawList,
  UpdateObjects, DrawSpriteObjects, DrawForegroundOverSprites, UpdateFireflies,
  UpdateWindAndFlakes and RevealLevelColumns (a 10-step column wipe with retrace waits), then the
  tick continues at step 12. In that tick terrain entities and objects are updated **twice**, the
  frame counter advances by 2 and the generators are consumed twice.
- **Death bounce** (PlayDeathBounce, inside 22): 60 frames of UpdatePopupRing, UpdateObjects,
  UpdatePlayerProjectiles, UpdateBurstParticles, TickDebrisSlots, AnimateTiles,
  RedrawOverlayTiles, CopyRingWindowToPage, UpdateEffectParticles, DrawSpriteObjects,
  DrawForegroundOverSprites, UpdateFireflies, UpdateWindAndFlakes, PresentFrame, then the player
  hop (PlayerX += PlayerVelX, PlayerVelY -1 down to -16, PlayerY -= PlayerVelY). No
  UpdateFollowerSlots, UpdatePlayer (no input), contacts, triggers, camera follow, HUD or level
  state: the world keeps running around a dead, hidden player.
- **Exit sequence** (LevelTransitionStart, inside 22): its own frames (iris, walk, pot, tally);
  no simulation of the level (level-progression.md).
- **Pause and in-game credits** (inside 8): modal waits in the middle of the tick, after steps
  1..7 (timing.md).

## 5. Separating rendering from simulation

What may be moved out of the tick into a renderer that can be called any number of times per
tick (given a snapshot), and what must stay:

| Routine | Can move to the renderer | Must stay in the tick (exactly once, at its position) |
|---|---|---|
| UpdatePopupRing, TickDebrisSlots | drawing of the records | their aging (presentation-only records, but tick-paced and sharing the slot pool) |
| AnimateTiles | tile redraw | phase advance (AnimTickCounter, AnimRemapPtr); it depends on SnowWind and on the camera (no advance while no animated tile is in view), so the phase is camera-history dependent |
| RedrawOverlayTiles | everything | GridDirtyFlag only if the original <386 camera table is reproduced (8.4) |
| CopyRingWindowToPage, DrawForegroundOverSprites | everything | nothing |
| UpdateEffectParticles | plotting | motion and freeing (pool occupancy, 4.4 item 16) |
| DrawSpriteObjects | pixels | frame counter +1; drawn flag, flash clear, blink countdown for every record (4.3) |
| UpdateFireflies | plotting | motion and both generator draws |
| UpdateWindAndFlakes | flake plotting | wind script step, flake motion and the 3 generator draws (flake positions themselves are presentation-only) |
| UpdateHud | glyph drawing and caches | the 25000-point extra-life check (Lives, ExtraLifeBlocks, 1UP pop-up), gated by RespawnState |
| PresentFrame | flip | pacing (one tick per 3 timer ticks); FrameKeptPace has no consumer |
| StepPaletteFade | DAC application | PaletteFadeStep and the flag clear (tick-paced, no simulation reader) |
| ApplyCollectionRewards, UpdateCameraShake | - | all (simulation; ShakeRows is also the visibility offset) |

Everything else in the tick is simulation. An interpolating renderer must also treat the
camera, ShakeRows and the visibility window as simulation outputs, not as free view parameters.

## 6. LevelRestart and LevelStart in detail

### 6.1 New game (AX != 0)

FadeOutPaletteToBlack; SetLevelVideoMode; Lives = 2; BonusLetterMask = 0; PlayerAttackPower =
14h; PlayerWeaponType = 0; SpecialItemMask = 0; ActivateResourceSlot(3); RunFrontEnd.
RunFrontEnd (frontend.md section 3) sets DemoPlayback = 0 and resets the log cursor, then either
starts a game (CurrentLevel from MODE (0) or ENTER CODE (0..9), ExpertMode = ExpertFlag,
VScrollDirtyStepPtr = 78C6h when CpuClass >= 3, the input log cleared to 55AAh for a new recording) or
starts the attract demo (DemoPlayback = 1, CurrentLevel = ds:083E, ExpertMode = ds:083D).

Not reset by a new game (quirk): ScoreLow/ScoreHigh and ExtraLifeBlocks (cleared only by
GameOverPath), so after the ending or the castle picture the next game starts with the previous
score; CurrentLevel-independent session state (RandomSeed, AnimRemapPtr, ...; game-state.md).

### 6.2 Castle

CurrentLevel 8 or 9 with ExpertMode = 0 (a beginner game reaching level 8, or a beginner code
for 8/9): NextFreeSegment = LevelSegment = CASTLE.SQZ, ShowMode13PictureFadeIn (255 entries),
WaitForButtonPressRelease, LevelRestart(AX = 1). In demo playback this also happens if the
recorded session started on such a level.

### 6.3 Level start (LevelStart, C: LevelStart)

1. ActivateResourceSlot(LevelMusicSlot[CurrentLevel]) (level music; no-op in demo or without SB).
2. SetLevelVideoMode unless CurrentLevel >= 0Ah (bonus rooms and continuation levels keep the
   mode of the previous level; the map path already set it).
3. The stale-ES fill at loc_01C4 (6.4).
4. LoadLevel(CurrentLevel): level file, tables 7E5Eh..9202h, template snapshot at 9203h,
   collect totals, CheckpointX/Y = LevelStartX/Y, wind script pointer (level-format.md,
   level-progression.md).
5. SetLevelPalette; ResetLevelState (game-state.md 2.2); ResetRenderSlots (again: player at
   LevelStartX/Y).
6. EnterLevelView (camera, ring), DrawStatusBarBackground (HUD caches), CopyRingWindowToPage,
   PresentFrame: the first frame is shown and the frame timer is re-based.
7. PlayerBoxSpawnIndex = 0; SpawnSideToggle = 0; WindRandA/B/C/Word = 05h, 22h, 86h, E58Dh (wind generator
   reseed); LastScanCode = 0 (so a key pressed during loading does not abort a demo).
8. First tick.

Order quirk: step 5 (ResetLevelState) fills the 256 flake words from the generator before the
reseed in step 7, so the initial flake pattern depends on the generator history; the
simulation's random stream from the first tick on does not. The checkpoint respawn path does not
reseed at all.

### 6.4 The render-slot fill at loc_01C4 (stale ES)

`rep stosw` of 40Bh words FFFFh at ES:4F0Ah, with ES left by the preceding code:

| Path | ES at the fill | Effect |
|---|---|---|
| CurrentLevel < 0Ah (after ShowWorldMapScrollIn) | A000h (c/game.c, verified by the differential tests) | words written into video memory 4F0Ah..571Fh, inside the tile ring (3F40h..5D3Fh); EnterLevelView redraws the whole ring: no effect |
| CurrentLevel >= 0Ah (warp into a bonus room, mode-1 continuation, warp-return target >= 0Ah is impossible) | whatever the last tick or the front end left (A000h, DATA, LevelSegment or a loader segment; tools/esflow.py cannot fix it statically) | DATA: slots 0..114 to FFh, then LoadLevel/ResetRenderSlots rewrite slots 1..115 and slot 0 +4/+11h; slot 0 bytes +0..+3 and +6..+10h stay FFh instead of stale, and no reader uses them while +4 = FFFFh (readers test +4 first: UpdateFollowerSlots, CheckBossHits/CheckHazardHitsBoss, DrawSpriteObjects, DrawForegroundOverSprites, UpdateLevel5Sequence; TestHitboxOverlap reads only +0/+2/+4). Other segments: heap memory below or above the next level file, overwritten by LoadLevel or never read (no reader found) |

Logical effect for a reimplementation: **none**; omit the fill (residual uncertainty in the
ledger, MINOR).

## 7. Exits of UpdateLevelState (as they pass through LevelRestart)

Priority: LevelEndMode != 0 first; with LevelEndMode = 0: RespawnState = 1, then EndSignal = 1,
then EndSignal = FFh. The internals of each path (exit sequence, tally, warp table, respawn
restore) belong to level-progression.md and player.md; this table gives the lifecycle effect.

| Path | Trigger | Steps | Result |
|---|---|---|---|
| Continue | none of the below | - | CF = 0 |
| Checkpoint respawn | RespawnState = 1, not demo, EndSignal = 0 | PlayDeathBounce (60 frames); snapshot of the effect-source frames and revealed secret cells; ResetLevelState; player at CheckpointX/Y; EnterLevelView; restore the snapshot (except 7 item kinds, which return); ResetItemTally | CF = 0: the tick continues with UpdateHud .. UpdateCameraShake |
| Level exit | LevelEndMode = 1, CurrentLevel < 0Ah after the exit remap | exit sequence (iris, walk, pot, tally adding score) on music slot 0Fh; demo: GameOverPath; else CurrentLevel += 1, ResetItemTally, ResetLevelState | AX = 0: world map (< 0Ah), LevelStart |
| Continuation step | LevelEndMode = 1, CurrentLevel >= 0Ah | ClearStaggeredBlocks; CurrentLevel += 1; ResetLevelState (no tally, item tallies kept) | AX = 0: LevelStart without map |
| Warp | LevelEndMode >= 2 (only FFh is written), CurrentLevel < 0Ah | CurrentLevel = WarpLevelTable[CurrentLevel]; ClearStaggeredBlocks; ResetLevelState (item tallies kept) | AX = 0: LevelStart (map only if the target is < 0Ah: level 6 -> 0) |
| Warp return | LevelEndMode >= 2, CurrentLevel >= 0Ah | CurrentLevel = index of the id in WarpLevelTable (unbounded scan, quirk); then the full exit sequence of that level and CurrentLevel += 1 | AX = 0: map, LevelStart of the next level |
| Game over (life lost) | EndSignal = 1 (no lives at death, F2, demo key or log end) | NextFreeSegment = LevelSegment; PlayDeathBounce; GameOverPath | AX = 1 |
| Game over (other) | RespawnState = 1 with demo or EndSignal != 0; exit sequence finished in demo | [PlayDeathBounce]; GameOverPath | AX = 1 |
| GameOverPath | - | TryShowIntroKeyed (Ctrl+Alt+E picture); music 11h; RunGameOverScreen (skipped in demo); PlayerFrameWord = 0Dh; CurrentLevel = 0; ScoreLow = ScoreHigh = ExtraLifeBlocks = 0; ResetItemTally | AX = 1 |
| Ending | EndSignal = FFh (player leaves level 0Eh) | SetLevelVideoMode; NextFreeSegment = SceneHeapBase; THEEND picture; button; fade; ShowIntroPicture (year >= 1994) | AX = 1; score, ExtraLifeBlocks and CurrentLevel kept (the front end overwrites CurrentLevel) |

Attract demo: started by the front end idle timeout (DemoPlayback = 1); its gameplay ticks are
ordinary ticks except that PollInputState replays the log and any key sets EndSignal = 1. It
ends through one of the game-over rows (screens and music skipped while DemoPlayback = 1), so
**a demo always ends by clearing the score** (GameOverPath), and returns to the front end. A
warp during a demo is followed normally (no demo test on the warp path).

## 8. Quirks and couplings a reimplementation must decide on

1. Visibility (4.3) is a rule, computed in the tick from the original 320 x 176 window.
2. Two shared generators are consumed by drawing routines (4.4 items 12-13); RandomSeed is
   never reseeded in a session (initial 1234h), the wind generator only at LevelStart.
3. The effect-particle pool overflow (4.4 item 16) is reachable only when more than 20 dots
   (7 or more 3-dot rope children) are spawned within one tick.
4. VScrollDirtyStepPtr (vertical-camera step table pointer for GridDirtyFlag = 1) is 794Ah in the image and
   becomes 78C6h (the same table as GridDirtyFlag = 0) only when RunFrontEnd's MODE/CODE exit runs
   on a CpuClass >= 3 machine. On a 286, and in an attract demo before any game was started from
   the menu, the vertical camera uses the alternative table whenever an overlay tile is visible.
   The 386 behaviour (both tables identical) is the reference; the camera owner documents the
   tables (rendering/camera specification).
5. The score carries over into the next game after the ending or the castle picture (6.1).
6. RespawnState can become FFh: F1 (KeyDownF1 = KeyDownTable[3Bh]) with no lives left
   makes TriggerPlayerRespawnCore set EndSignal = 1 and leaves RespawnState 0, which UpdatePlayer
   then decrements without saturation (player.md). The game ends through LifeLostPath anyway.
7. UpdateHud's extra-life loop counts with AL and `jns`: more than 128 new 25000-point blocks in
   one tick would award none (not reachable in play).
8. A death detected in ProcessPlayerContacts costs one extra simulated tick before the death
   bounce (4.4 item 6).
9. The cave-trigger tick updates objects twice (4.5).
10. Lives above 99 cannot arise from the game's own increments; if they did, IncrementPlayerLives
    writes IRET over the first byte of DrawSpriteObjects (anti-tamper; player.md).

## 9. Remaining uncertainty

See evidence/SC-LOOP.md, section Open. In short: the exact ES at loc_01C4 on the bonus-room
paths is not proven statically (no observable effect found); the purpose of PlayerFrameWord =
0Dh in GameOverPath (render slot 1 frame word) is not traced to a reader before ResetRenderSlots.
