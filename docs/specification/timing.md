# Timing and asynchronous behaviour (specification)

Owner: semantic-closure worker TIME. Source of truth: src/MODULE1..4.ASM (labels cited; names
are the ones proposed in build/proposals/SC-TIME.txt: `LastFrameTick` = LastFrameTick,
`FrameKeptPace` = FrameKeptPace, `SlowTickCount`/`SlowTickCountHigh` = SlowTickCount/SlowTickCountHigh,
`SampleTickDivider` = SampleTickDivider, `SlowTickDivider` = SlowTickDivider). C renderings: c/interrupts.c,
c/sound.c (WaitSoundTicks), c/render.c (PresentFrame), c/player.c (WaitWhilePaused, idle
table search). Audio-specific timing is in [audio.md](audio.md).

## 1. Summary for a reimplementation

The game is a **fixed-step simulation**: every rule advances once per gameplay frame and no rule
uses elapsed time, with exactly one exception: the **slow tick counter** (`SlowTickCount`, an
18.2 Hz wall-clock counter driven by the timer interrupt) selects the player's idle animation
and ends three timed screens. Frames are paced by the PIT timer (3 ticks per frame), never by
the display. Late frames are not caught up and nothing is skipped: under load the game simply
runs slower. Music runs on its own clock (the Sound Blaster block rate) and never synchronises
with gameplay.

A native engine reproduces the original with these clocks (exact rationals, nominal crystal):

| Clock | Symbol | Period (exact) | Rate | Drives |
|---|---|---|---|---|
| PIT timer tick | T | 16384 / 1193182 s = 13.7313 ms | 72.8261 Hz | `TimerTickCount`, speaker sweeps |
| Gameplay frame | F | 3 T = 49152 / 1193182 s = 41.1937 ms | 24.2754 Hz | the whole simulation |
| Slow tick | S | 4 T = 65536 / 1193182 s = 54.9255 ms | 18.2065 Hz | `SlowTickCount` (idle anim, screen timeouts) |
| Display retrace | R | 800*449 / 25175000 s = 14.2682 ms | 70.0863 Hz | transition/screen loops that wait for retrace |
| SB audio block | B | 168 * 119 us = 19.992 ms | 50.0200 Hz | tracker tick + one 168-byte mix |
| SB sample | - | 119 us (1e6 / (256 - 89h)) | 8403.361 Hz | PCM output |

PIT input clock: 1193182 Hz is the conventional value; the exact crystal value is
13125000/11 Hz = 1193181.818 Hz (0.15 ppm, negligible). The SB rate is the DSP's nominal
1 MHz / (256 - TC) with TC = 89h; real cards deviate slightly. R comes from the VGA 25.175 MHz
dot clock, 800 dots per line and 449 lines; the modes of every retrace-paced loop (0Dh-derived
320x200 planar and 13h) have this geometry (native/machine.c crt_geom documents the derivation).
The one other mode, 12h (640x480, 525 lines, 59.94 Hz) for the LEVELH/LEVELI intro picture, runs
no retrace-paced loop (its only wait is WaitForButtonPressRelease).

These are the values of the **Sound Blaster, PC-speaker and no-sound (/M)** configurations. The
**AdLib** configuration has different T and therefore different F and S (section 3).

## 2. The PIT tick path (all configurations)

- ProgramEntry writes divisor 4000h to PIT channel 0 (low/high byte; the access mode left by the
  BIOS) before installing its handlers. INT 08h is `SpeakerTimerIsr` (installed by
  SwapInt08Int09Vectors from `Int08SwapSlot`) except in the AdLib configuration
  (`SampleTimerIsr`, installed directly into the IVT by InitAdlibSampler).
- Every timer interrupt that represents a tick ends in `loc_07AD`:
  `TimerTickCount++` (16-bit, wraps), `SlowTickDivider = (SlowTickDivider + 1) & 3`; when that
  becomes 0 it continues in `loc_17C0`, else EOI + IRET.
- `loc_17C0` (one slow tick): `SlowTickCount:SlowTickCountHigh += 1` (32-bit add/adc). Then, if
  `DosCallActive` (ds:2877) is 0, it performs the BIOS timer duties itself (0040:0040 floppy
  motor countdown, 0040:006C/006E day counter with midnight wrap at 1800B0h, EOI); if a DOS call
  is active it chains to the BIOS INT 08h vector kept in `Int08SwapSlot`, which does them.
  The game never reads the BIOS day counter (no `int 1Ah` time read; the RTC date read at
  MODULE2:184 is a date), so only `SlowTickCount` matters.
- `SlowTickDivider` is never reset after boot, so the phase of slow ticks relative to frames is
  arbitrary but fixed for a session. `SlowTickCountHigh` is written (adc, RunFrontEnd reset) and
  never read.
- `TimerTickCount` has exactly one reader: `WaitSoundTicks`. Nothing else in the program reads
  the PIT (no `in al, 40h`), the BIOS clock, or any audio counter for gameplay. The pseudo-random
  generator (`StepRandomSeed`, seed 1234h at load) and the wind generator (reseeded with constants
  at each LevelStart) are not time-seeded.

## 3. Original configurations (alternatives, not to be merged)

Chosen once by InitSoundDevices (SB probe first, then AdLib, then speaker; `/M` skips all).

| Configuration | INT 08h handler | PIT ch0 | T | F | S | Music |
|---|---|---|---|---|---|---|
| Sound Blaster (SB detected) | SpeakerTimerIsr (sweeps disabled) | 4000h | 13.731 ms | 24.2754 Hz | 18.2065 Hz | yes (SB block clock) |
| AdLib sample output | SampleTimerIsr | 008Eh | 128 sampler IRQs = 18176/1193182 s = 15.2333 ms | 21.8820 Hz | 16.4115 Hz | no |
| PC speaker | SpeakerTimerIsr | 4000h | 13.731 ms | 24.2754 Hz | 18.2065 Hz | no |
| No sound (/M) | SpeakerTimerIsr | 4000h | 13.731 ms | 24.2754 Hz | 18.2065 Hz | no |

AdLib details (`SampleTimerIsr`): each interrupt (8402.690 Hz) first reprograms divisor 8Eh;
`SampleTickDivider = (SampleTickDivider + 1) & 7Fh`; when it becomes 0 the interrupt is a tick
(tick path, no sample output on that interrupt), otherwise it outputs one effect sample. While
`DosCallActive != 0` every interrupt reprograms divisor 4000h and takes the tick path, so during
file loads T is 13.731 ms; the first interrupt after the DOS call restores 8Eh. Consequences of
the AdLib configuration: the whole game (simulation, slow-tick timeouts, idle-anim period) runs
**9.86 % slower** (21.882 vs 24.275 frames/s), effects play at 127/128 of 8402.69 Hz, no music.
A reimplementation that targets the SB experience should not adopt the AdLib clock; one that
offers "original AdLib timing" must change T as above.

## 4. Gameplay frame pacing: PresentFrame / WaitSoundTicks

`PresentFrame` = `FlipDisplayPage` (immediate CRTC start-address write; the hardware latches it
at the next vertical retrace) then `WaitSoundTicks`. There is no retrace wait in the gameplay
frame. PresentFrame's leading `cmp FrameKeptPace, 0 / je next` has identical branches: dead.

`WaitSoundTicks` (the only frame limiter):
```
FrameKeptPace = 0
repeat d = |LastFrameTick - TimerTickCount|      (16-bit subtract, sign folded by neg)
until d >= 3                                    (unsigned)
if d == 3: FrameKeptPace = 1
LastFrameTick = TimerTickCount                  (a second read of the counter)
```
Precise behaviour (static, from the instructions):
- The deadline is counted in **tick edges**, not elapsed time. If the frame's work ends before
  the 3rd tick edge after `LastFrameTick`, the wait releases at that edge. If it ends after the
  3rd but before the 4th edge, d = 3: it releases at once, `LastFrameTick` advances by exactly 3
  and the **tick grid is kept** (the next frame has less wall time: implicit catch-up of the
  sub-tick lateness). If it ends after the 4th edge (d >= 4), `LastFrameTick` jumps to the current
  count: the grid **slips** by d - 3 ticks, which are never recovered (no catch-up, no frame
  skip, no second simulation step).
- `FrameKeptPace` = 1 means "the grid was kept", 0 means "slipped". It is read only by the dead
  test in PresentFrame. It has **no behavioural consumer**. Side effect of that dead test: in
  RunLevelIntroScene PresentFrame is entered with DS = A000h (left by RestoreBackdropToDrawPage),
  so the `cmp` reads VRAM A000:6BE7 and loads the VGA latches (c/screens.c header; render owner).
- Quirk (race): the second read of `TimerTickCount` can see one more tick than the compared value
  (interrupt between the two reads), slipping the grid by one tick while `FrameKeptPace` = 1.
- Quirk (wrap): the 16-bit fold means that after a gap within +-2 ticks of a multiple of 65536
  ticks (15.0 min) the wait spins up to 2 more ticks; any other long gap releases at once.
- The first PresentFrame after a load or a screen (LevelRestart, transition loops) releases at
  once because d is large.

**Effect of late frames on results**: none on the simulation. Each frame consumes one input
sample and advances every rule once, regardless of wall time. Only the following depend on
wall time (all through clocks that keep running while a frame is late):
1. `SlowTickCount` phase (section 6): idle-animation choice and screen timeouts.
2. Which wall-clock instant each input sample sees (inherent to any real-time game).
3. Audio interleaving: which SB block mixes an effect trigger, and music/gameplay alignment
   (audio.md section 7). No gameplay rule reads audio state.
4. Demo-log recording granularity in busy loops (section 8).

## 5. Per-frame order and input sampling

MainFrameLoop: `sti`, the update/draw chain (UpdatePopupRing ... UpdateLevelState), UpdateHud,
**PresentFrame (flip + wait)**, StepPaletteFade, ApplyCollectionRewards, UpdateCameraShake, loop. Input is
sampled once per frame by `PollInputState` inside UpdatePlayer (after `WaitWhilePaused`), i.e.
after the followers, objects, projectiles, particles, debris and terrain entities of the same
frame were updated. Keys arrive asynchronously via KeyboardIsr into `KeyDownTable`
(level state, FFh down / 00h up) and `LastScanCode`; there is no event queue, so a press and
release that both fall between two samples is invisible to gameplay (screens that read
`LastScanCode` see only the last event). The game never programs the keyboard: BIOS typematic
repeats arrive as extra make codes (they matter only for `LastScanCode` consumers and the F3
toggle, not for `KeyDownTable`).

Animation, entity timers, particle lifetimes, palette fade steps (`StepPaletteFade`), the
`SpritePassCounter` periodic gates (`& 1`, `& 3`, `& 7`, `& 0Fh`; incremented per DrawSpriteObjects
call) all count frames F (or R inside retrace-paced loops, section 7).

### Pause (P key)

`WaitWhilePaused` (proposed comment: the pause key) runs inside UpdatePlayer before the input
sample: if `KeyDownTable[19h]` (P) is down, it spins until P is released, pressed and released
again. Interrupts stay enabled: ticks, slow ticks, SB blocks, music and any in-flight effect
continue; only the frame is frozen mid-update (objects already updated for that frame). On
resume the frame completes and its WaitSoundTicks releases at once (grid slip; no catch-up).
`SlowTickCount` advances during the pause (idle-animation phase shifts).

## 6. The slow tick counter (SlowTickCount = SlowTickCount)

Unit: S = 4 PIT ticks (18.2065 Hz SB/speaker/none; 16.4115 Hz AdLib; T during DOS calls in
AdLib). Width: 16-bit low word read (wraps at 65536); high word never read.

| Writer | Value | Evidence |
|---|---|---|
| loc_17C0 (timer interrupt) | +1 per slow tick, always (also during DOS calls) | MODULE1 loc_17C0 |
| RunFrontEnd, after the start picture fade-in | 0 (both words) | MODULE3 RunFrontEnd |
| RunGameOverScreen, before its loop | 0 (low word) | MODULE4 |
| ShowCreditsTimed (no caller in the binary) | 0, then 870h after its loop | MODULE2 |

| Reader | Rule | Duration |
|---|---|---|
| RunFrontEnd menu loop (`loc_8E7B`, a pure busy loop) | no MODE/CODE request and `SlowTickCount >= 10Eh` -> attract demo starts | 270 S = 14.830 s (AdLib 16.452 s) |
| RunGameOverScreen | ends when `>= 276h` or action button | 630 S = 34.603 s (AdLib 38.388 s) |
| ShowCreditsTimed (unused) | ends when `>= 168h` or action | 360 S = 19.773 s |
| UpdatePlayerStateIdle `loc_5DC9` (UpdatePlayerStateCharge tail-jumps into Idle only with \|PlayerVelX\| > 20h, so it reaches the search only if wind drift + friction bring PlayerVelX to 0 first) | idle-animation choice, below | period 512 S = 28.121 s |

**Gameplay dependence on the wall clock (idle animation).** When the player stands still
(PlayerVelX = 0, grounded, no look-around/wait animation selected), the key
`k = SlowTickCount & 1FFh` is searched in the word pairs at ds:79E0 (they overlap the tail of
JumpArcVelTable): (10h,60h), (80h,B0h), (100h,200h), then ProjectileKindHandlers' code offsets
act as an end marker. `k` in [10h,60h) or [80h,B0h) or [100h,200h) selects animation 11h
(SetPlayerAnimLocked key 11h, frames 9,9,9,9,0Ah x4,9 x4,8 x4 looping); `k` in [0,10h),
[60h,80h), [B0h,100h) selects the dispatcher's standing animation (frame 9; `SubAnimKey` = 0).
Over one 512-S cycle: standing 16 S (0.879 s), anim 11h 80 S (4.394 s), standing 32 S
(1.758 s), anim 11h 48 S (2.636 s), standing 80 S (4.394 s), anim 11h 256 S (14.061 s): anim 11h
75 % of the time, in windows fixed to the slow-tick counter, not to frames. The standing
selection (loc_5DED) re-sets the first frame of the dispatcher's animation every frame (frame 9
for state 0; 15h for the charge state's BX = 8) and clears `SubAnimKey`; anim
11h restarts when `SubAnimKey` was not 11h and otherwise advances one script word per frame.

Observable consequences (checked):
- Visual frame choice while idle: yes.
- Collision height: none: FrameHeights for frames 8, 9, 0Ah are all 35 (UpdatePlayerCollision
  reads FrameHeights[frame]).
- **CeilingTileHeadBump** (MODULE3) skips its sideways push-out when the current frame is 0Ah
  (or 15h). With the head inside a class-1 ceiling tile and PlayerVelY = 0, the 16-px push-out
  is therefore suppressed on the frames where anim 11h shows frame 0Ah (4 of its 16 frames). The
  push-out happens a few frames later instead; this is the only gameplay-state effect found.
- Demo playback (attract mode) inherits the same dependence.

To reproduce it, a reimplementation must keep `SlowTickCount` as a counter of logical slow ticks
that also advances during loads, screens, pauses and late frames, reset at the points above. The
exact phase at a given gameplay frame depends on load durations and menu time on the original
machine; no unique original value exists. Recommended: derive it from the logical clock (one
increment every 4 T, with the boot phase of `SlowTickDivider`), with a declared load-time model.

## 7. Other loops and their clock domains

| Activity | Routine | Unit | Count / exit | Seconds (SB config) |
|---|---|---|---|---|
| Gameplay | MainFrameLoop | F | - | 41.19 ms each |
| Death bounce (respawn, life lost, demo end) | PlayDeathBounce | F (PresentFrame) | 60 frames, objects keep updating | 2.472 s |
| Staggered blank after the bounce | ClearStaggeredBlocks | R (2 per band) | 9 bands = 18 R | 0.257 s |
| Level-entry column reveal | RevealLevelColumns | R (2 per step) | 10 steps = 20 R | 0.285 s |
| Iris close (level exit) | RunIrisClose | R (FlipDisplayPage + WaitVerticalRetrace) | radius E6h minus speed 4, +1 every 20 iterations: 48 iterations | >= 0.685 s |
| Exit walk-in / slide / walk-off | LevelTransitionStart, LevelExitNoTally | F | data-driven (positions) | - |
| Item tally count-up | ItemTallyPath `loc_4E3A` | R (FlipDisplayPage + WaitVerticalRetrace) | one flight spawned per 8 iterations (`SpritePassCounter & 7`) | - |
| Level intro walk (attract start) | RunLevelIntroScene | F | data-driven | - |
| Palette fade during gameplay | StepPaletteFade | F (R inside RunIrisClose) | until targets reached | - |
| Picture fade in / out | ShowMode13PictureFadeIn, FadeOutPaletteToBlack, ShowPresentTitle | R: one retrace wait per 32 DAC entries (82 component writes in ShowPresentTitle) | until no component changes; gated by OptionBits bit 0 and OptionVByte = 5 | depends on entry count |
| TITUS hold | ShowTitusScreen | R | 70 R | 0.999 s |
| World-map scroll-in | ShowWorldMapScrollIn | R (WaitNextVerticalRetrace) | MapScrollX 8 -> 640, +1 per R, then 70 R hold; fire ends early | about 9.0 s + 1.0 s |
| MODE / ENTER CODE map | RunCallbackMapScreen | R (WaitVerticalRetraceStart) | until ScreenExitRequested | - |
| Game over | RunGameOverScreen | F (PresentFrame) followed by WaitNextVerticalRetrace; timeout in S | 630 S or action | 34.603 s |
| Front-end menu | RunFrontEnd `loc_8E7B` | unpaced busy loop; timeout in S | 270 S or a request | 14.830 s |
| Button waits (late-year credits, credits, intro, ending picture, castle picture) | WaitForButtonPressRelease | unpaced busy loop | press then release; no timeout | - |
| SB probe delays (startup only) | DetectSoundBlaster | R (WaitCrtRetrace) | 10 R + 2 R | - |

R-paced loops wait for the **next** retrace start, so one iteration lasts at least one R and
as many whole R as its work needs. Retrace-paced and frame-paced loops therefore have different
speeds (70.09 vs 24.28 iterations/s). A reimplementation must keep each loop in its own domain.
The retrace counts above are minima (work longer than 14.27 ms per iteration adds whole R).

## 8. CPU-speed-dependent behaviour

- Unpaced busy loops (front-end menu, WaitForButtonPressRelease) have no duration of their
  own; they end on keys or on `SlowTickCount`.
- `PollInputState` appends to the input log (ds:003F, cursor InputLogCursor) **once per call** in live
  mode while the cursor is below 7FCh. It is called once per gameplay frame, once per R in
  ShowWorldMapScrollIn, once per game-over frame (PresentFrame then WaitNextVerticalRetrace) in
  RunGameOverScreen, and once per busy-loop turn in
  WaitForButtonPressRelease and ShowCreditsTimed. The run lengths it records in the busy loops
  therefore depend on CPU speed (owner of input/demo: see the ledger).
- Interrupt latency: handlers run with IF = 0 and do not nest; the SB mixer runs with interrupts
  disabled. A PIT tick arriving during a long handler is delayed (the PIC latches it), never
  counted twice; a tick could only be lost if a handler ran longer than one T (not plausible).

## 9. Native scheduling model (no PIT/PIC/DMA/VGA/SB emulation)

1. Keep one logical time line `t` (rational seconds or integer PIT clocks at 1193182 Hz).
2. PIT ticks at `t0 + k*16384` clocks (AdLib: `142*128` clocks per tick outside DOS calls).
   Each tick: `TimerTickCount++`; every 4th tick (by the free-running divider):
   `SlowTickCount++`.
3. Simulation: one gameplay frame per 3 ticks. With zero-cost simulation this is a fixed 3-tick
   grid; to model slow original hardware, apply the WaitSoundTicks rule (grid kept when the
   work ends before the 4th edge, slip otherwise). Never run extra simulation steps to catch up.
4. Retrace-paced loops: one iteration per R = 359200/25175000 s, aligned to a free-running
   retrace grid (an iteration waits for the next retrace start).
5. Audio: a separate block clock of 168*119 us started by the first StartSbBlock after a song
   activation or F3; tracker tick then mix at each block completion (audio.md section 6/7).
   Its phase relative to frames is free (independent oscillators); ~2.0605 blocks per frame.
6. Loads (LoadSqzFile/PageInResource/ActivateResourceSlot) consume a declared logical duration;
   ticks, slow ticks and (when running) audio blocks continue during them. This only changes
   the slow-tick phase, audio gaps and grid slips, never simulation results.
7. Input: sample the logical key state at each PollInputState point (once per frame in play).

## 10. Discrepancies in other projects

| Project | Claim | Original | Observable consequence of the error |
|---|---|---|---|
| pre2_port scripts/play_native.py:51 | `TICK_HZ = 70/3` (23.33 Hz): "frame limiter waits 3 PIT/retrace periods", assuming PIT tick = 70 Hz VGA retrace | PIT divisor 4000h: 72.826 Hz ticks, 24.275 Hz frames; retrace is not involved in gameplay pacing | gameplay 3.9 % too slow; all F-based durations 4.1 % too long |
| pre2_port pre2/bridge/timing_fastforward.py:44 | "[DS:0x27EE] is written ONLY by the PIT ISR" | written only by WaitSoundTicks (`LastFrameTick`); the ISR writes `TimerTickCount` (cs:1D67) | wrong model of the limiter |
| pre2_port transition constants (`_IRIS_S = 1.0`, `_REVEAL_S = 0.45`, 30 Hz curtain cap) | authored durations | iris 48 R >= 0.685 s; reveal 20 R = 0.285 s; retrace-paced | presentation policy only |
| blues p2/level.c level_wait | gameplay loop at 1000/30 ms (30 Hz) | 24.275 Hz | gameplay 23.6 % too fast |
| blues p2/game.c timer_get_counter | `ms * 1193182 / 0x4000 / 1000` = PIT ticks (72.8 Hz), reset once at game start, used for the idle table (`& 511`) | the idle key is the slow tick (every 4th PIT tick, 18.2 Hz), reset at each front end and game over | idle-animation windows 4x too short (7.0 s period instead of 28.1 s), different phase |
| blues p2/game.c front end | 15 s timeout via timestamps | 270 S = 14.830 s | +1.1 % |
| docs/timing.md (this repo) | "SlowTickCount ... used by screens that wait for a duration (credits, game over)" | also the front-end attract timeout and the player idle animation (gameplay) | incomplete |

## 11. Remaining uncertainty

- Exact original slow-tick phase / load durations: hardware dependent (no unique value).
- RunIrisClose's existing ASM comment says it calls PresentFrame; it calls FlipDisplayPage +
  WaitVerticalRetrace (R-paced). Reported to the owner.
- Fade pass counts per entry count were not tabulated here (SCREENS owner); the unit (R) is.
