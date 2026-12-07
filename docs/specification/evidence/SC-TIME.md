# SC-TIME ledger: timing domains, asynchronous behaviour, audio

Specs: docs/specification/timing.md, docs/specification/audio.md. Proposal:
build/proposals/SC-TIME.txt (validated with `apply.py --dry`). Names below are the proposed ones.

## Resolved

| Question | Answer | Evidence |
|---|---|---|
| Gameplay tick rate | 1 frame = 3 PIT ticks at divisor 4000h: 49152/1193182 s = 41.194 ms, 24.2754 Hz (SB, speaker, /M); AdLib: tick = 128 sampler IRQs at divisor 142 -> 21.8820 Hz | ProgramEntry `mov ax,4000h; out 40h` (MODULE1 ~585); loc_07AD; WaitSoundTicks; SampleTimerIsr / InitAdlibSampler `8Eh` |
| Who drives the tracker; music without SB? | TrackerTick only from SbIrqHandler, once per 168-byte block at 1e6/119 Hz = 50.020 Hz. No music in AdLib, speaker or /M configurations (ActivateResourceSlot returns when SbDetected = 0) | SbIrqHandler `call TrackerTick`; ActivateResourceSlot `cmp SbDetected,0` |
| Audio sample production | SB: 8403.36 Hz (TC 89h), mixed per block in the IRQ; AdLib: one byte per SampleTimerIsr (8402.69 Hz, 127 of 128 IRQs); speaker: one PIT ch2 divisor per tick | DetectSoundBlaster loc_1F65 `mov al,89h`; SampleTimerIsr; SpeakerTimerIsr |
| Input polling | KeyboardIsr asynchronously updates KeyDownTable/LastScanCode; gameplay samples once per frame (PollInputState in UpdatePlayer, after WaitFrameSyncFlag); other callers: map scroll (per R), game over (per iteration), button waits (busy loop) | grep `call PollInputState` |
| Animation advancement | per frame (AdvancePlayerAnim, SnowFrameTick via DrawSpriteObjects); per R inside R-paced loops | MainFrameLoop, ItemTallyPath loc_4E3A |
| word_27F0 = SlowTickCount: who increments / resets / reads | +1 every 4th tick in loc_17C0 (also during DOS calls); reset by RunFrontEnd (both words), RunGameOverScreen (low), ShowCreditsTimed (unused; 0 then 870h); read by front-end attract timeout (10Eh = 14.83 s), game over (276h = 34.60 s), ShowCreditsTimed (168h), and UpdatePlayerStateIdle loc_5DC9 | grep word_27F0 (MODULE1/2/3/4) |
| Does gameplay depend on a wall-clock counter? | Yes, only via the idle animation: `SlowTickCount & 1FFh` against pairs (10h,60h),(80h,B0h),(100h,200h) at ds:79E0 selects anim 11h (frames 9,0Ah,9,8) 75 % of the time; frame heights are equal (35), but CeilingTileHeadBump skips its push-out on frame 0Ah, so a squeeze-out under a class-1 ceiling can be delayed by up to 4 frames. UpdatePlayerStateCharge reaches it only through its tail jump to Idle | loc_5DC9..loc_5DED; image bytes at ds:79E0; AnimSeqPtrTable[11h]; FrameHeights; CeilingTileHeadBump loc_668B |
| Late frames | WaitSoundTicks counts tick edges: d = 3 keeps the 3-tick grid (implicit sub-tick catch-up), d >= 4 slips it permanently; no frame skip, no extra steps. byte_6BE7 (FrameKeptPace) = grid kept; only consumer is PresentFrame's dead test | WaitSoundTicks; PresentFrame `cmp/je` to the next instruction |
| Do loads/retrace waits/interrupt interleavings change results? | Simulation: no (fixed step; no rule reads time except SlowTickCount; RNGs are not time-seeded; no gameplay reader of audio state). They change: SlowTickCount phase (idle anim, timeouts), input sample instants, SFX-to-block mapping, grid slips | grep TimerTickCount / `in al,40h` / int 1Ah; StepRandomSeed; audio_native.md section 4 rechecked for SbIrqCount |
| Original vs pre2_port vs blues rate | Original 24.2754 Hz (PIT). pre2_port 70/3 = 23.33 Hz assumes PIT tick = VGA retrace (70 Hz): 3.9 % slow. blues 30 Hz (level_wait 1000/30 ms): 23.6 % fast | scripts/play_native.py:51; blues p2/level.c level_wait |
| Retrace-paced loops | R = 25175000/(800*449) = 70.0863 Hz; iris (48 R), column reveal (20 R), staggered blank (18 R), tally count-up, picture fades, TITUS hold (70 R), map scroll and map screens | RunIrisClose loc_32C5 (FlipDisplayPage + WaitVerticalRetrace), RevealLevelColumns, ClearStaggeredBlocks, ShowTitusScreen, ShowWorldMapScrollIn |
| Death/respawn duration | 60 frames (PresentFrame) = 2.472 s, then ClearStaggeredBlocks 18 R | PlayDeathBounce `mov cx,3Ch` |
| TRK format, effects, mixing | ProTracker M.K. layout, A/B/C/D/F only, others no-op; 6-bit samples, floor(v*s/64) LUT, 8-bit wrap sum, stride 1 + StepTable/256, inclusive end, one-shot fade, raw-loop-start wrap + stray store | audio.md sections 2-4; c/sound.c |
| Effect vs music | one effect voice copied under the music; suppresses music channel 3 while bytes remain after the block's copy; last trigger wins | SbMixBlock; StartSoundEffect |
| Event -> effect id | 27 constant sites, ids 0..5, 7..10 (6 never) | grep `call StartSoundEffect` with preceding `mov dx/dl` |
| Music per context | slot table in audio.md 7; level table byte_2D20 (LEVEL owns) | grep `call ActivateResourceSlot` |
| Shipped-content quirks | Cxx > 40h used in 11 songs (clamp matters); PRES F24h then F06 on the same row; ignored effects 0/1/2/4/8/E present; looped instruments in GLACE, MYSTERY, PRES, PRESENTA hit the stray store: MYSTERY sets ChannelVolumeSlide[0]; PRES/PRESENTA overwrite instrument lengths | decoded census (scratch script work/TIME/trk.py), record layout |
| UNKNOWN cvar runs near SbReadPort and cvar_1D69..SoundState | classified (proposal `class` lines) | DetectSoundBlaster, SbIrqHandler, loc_07AD, SampleTimerIsr, InitSoundDevices |
| word_2381 | INT 03h vector segment copied by SwapInt08Int09Vectors; no reader | MODULE1 SwapInt08Int09Vectors |

## Open

- MINOR: Slow-tick phase at a given gameplay frame. Known: increments every 4 T including loads,
  menus and pauses; reset at front end / game over. Open because load durations and menu time are
  machine dependent (no unique original value). Consequence: idle-animation phase and the rare
  ceiling push-out delay differ between runs. Close by declaring a load-time model in the native
  logical clock (timing.md section 9).
- MINOR: native/audio.c comment "BOULA's B80 jumps beyond the 128-byte order table". The static
  census of decoded BOULA (pre2_port codec, size = SQZ header) found no Bxx cell in its 10 patterns.
  Either the comment is wrong or the transformed module differs (e.g. a decoder difference).
  Close by dumping ModuleSegment after the original ActivateResourceSlot (bounded emu run) and
  scanning cells.
- MINOR: Shipped-content census used the pre2_port SQZ codec, not the original LoadSqzFile. Sizes
  match the headers; confirm by running the original decoder (tests/sound.py already does it for
  BOULA).
- MINOR: R-paced loop durations are minima (one R per iteration if the work fits in 14.27 ms);
  per-iteration work time on the original machine is not specified.
- MINOR: Fade pass counts per entry count (FadeOutPaletteToBlack, ShowMode13PictureFadeIn,
  ShowPresentTitle) not tabulated here; unit = R. SCREENS owner.
- MINOR: DSP behaviour when a new DSP 14h is issued while a single-cycle block plays
  (ActivateResourceSlot under /B on every call, rapid F3) is device dependent.
- MINOR: Authored sample rate of SAMPLE.SQZ is not stated by the program; the original plays at
  the device rate (8403.36 Hz SB). Not needed for faithfulness.
- MINOR: StartSoundEffect store race (IRQ between position and length stores): reference policy
  = atomic (as native/audio.md).

No BLOCKER remains in this subsystem.

## Terms

| Term | Canonical label(s) | Meaning |
|---|---|---|
| tick (T) | TimerTickCount, loc_07AD | one timer interrupt that takes the tick path: 16384 PIT clocks (AdLib 142*128) |
| frame (F) | MainFrameLoop, PresentFrame, WaitSoundTicks | one simulation step, 3 ticks on the tick grid |
| frame grid / slip | LastFrameTick, FrameKeptPace | the 3-tick schedule; slip = advance >= 4 ticks, not recovered |
| slow tick (S) | SlowTickCount, SlowTickDivider, loc_17C0 | every 4th tick (18.2065 Hz SB) |
| retrace (R) | WaitVerticalRetrace, WaitNextVerticalRetrace, WaitVerticalRetraceStart | display refresh, 70.0863 Hz |
| block (B) / tracker tick | SbIrqHandler, TrackerTick | 168 samples at 1e6/119 Hz = 19.992 ms |
| row | SongRow, SongSpeed | SongSpeed tracker ticks |
| effect voice | SfxPlayPos, SfxBytesLeft, StartSoundEffect | the single sound-effect stream |
| speaker record | SpeakerSequencePtr, ds:1037 | 10-byte linear divisor sweep |
| sound on / module ready | SoundState bits 0 / 1 | F3 user switch / song loaded and chain started |
| slot | ActivateResourceSlot, ResourceFlags | resource-name-table index; music slots are TRK files |

## Discrepancies

| Source | Claim | Original truth | Evidence |
|---|---|---|---|
| pre2_port scripts/play_native.py:51 | TICK_HZ = 70/3; limiter waits 3 "PIT/retrace periods" | PIT ticks at 72.826 Hz (divisor 4000h), frames 24.275 Hz; retrace not involved | ProgramEntry PIT write, loc_07AD, WaitSoundTicks |
| pre2_port pre2/enhanced/snow.py:18 | `_TICK_HZ = 70/3` for snow velocity | 24.275 Hz | same |
| pre2_port pre2/bridge/timing_fastforward.py:44 | ds:27EE written only by the PIT ISR | written only by WaitSoundTicks | MODULE1 WaitSoundTicks |
| pre2_port play_native.py:45-50 | iris 1.0 s, reveal 0.45 s, 30 Hz curtain cap | iris 48 R >= 0.685 s, reveal 20 R = 0.285 s (R-paced) | RunIrisClose, RevealLevelColumns |
| blues p2/level.c level_wait | 30 Hz gameplay | 24.275 Hz | as above |
| blues p2/game.c timer_get_counter | idle key = PIT ticks (72.8 Hz) since game start | slow ticks (18.2 Hz) since the last front end / game over: 4x slower, different phase | loc_17C0, loc_5DC9 |
| blues p2/game.c front end | 15 s attract timeout | 270 S = 14.830 s | RunFrontEnd |
| blues p2/sound.c | effects at 8000 Hz | 8403.36 Hz (SB) | DetectSoundBlaster TC 89h |
| blues mixer.c (libmodplug) | standard MOD playback | A/B/C/D/F only, Fxx always speed (PRES F24h), instrument-only cells restart, effect suppresses channel 3, 6-bit mono with quirks | audio.md 3-4, 11 |
| docs/timing.md | word_27F0 used by credits and game over | also front-end attract and the player idle animation | grep word_27F0 |
| build/audit/sound_dos.md 1.6 | pause hangs natively | stale (c/player.c polls) | audio_native.md section 3 |

## For other owners

- PLAYER (UpdatePlayerStateIdle, loc_5DC9): proposed note text:
  `; Wall clock: the key is SlowTickCount & 1FFh (18.2 Hz timer, not frames). Anim 11h for keys`
  `; 10h..5Fh, 80h..AFh, 100h..1FFh. Its frame 0Ah suppresses CeilingTileHeadBump's push-out.`
  Also replace "word 27F0h" by SlowTickCount in the routine comment after the rename.
- SCREENS/TRANSITIONS: RunIrisClose's comment says "PresentFrame, sub_6772"; the code calls
  DrawSpriteObjects, FlipDisplayPage, WaitVerticalRetrace, StepPaletteFade (R-paced, 48
  iterations). ItemTallyPath's count-up loop (loc_4E3A) is R-paced, spawning one flight per 8
  iterations (SnowFrameTick & 7); its walk loops are F-paced.
- INPUT/DEMO: PollInputState appends to the input log once per call in live mode (cursor <
  7FCh): per frame in play, per R in ShowWorldMapScrollIn and RunGameOverScreen, per busy-loop
  turn in WaitForButtonPressRelease (CPU-speed dependent run lengths). Demo playback consumes one
  entry per call. Worth stating in the input/demo spec.
- DATA/AUDIO data: ds:0F05..1003 is classified as "text" + "purpose unknown: 224 bytes"; it is the
  AdLib attenuation table read by SampleTimerIsr (`mov bx,0F05h; xlat`, index 0..127); bytes
  0F85h..0FEEh continue the curve (7 -> 1) and are unreachable; 21 zero bytes follow (see source edits below).
- DATA: PeriodTable comment "written at run time by loc_0425" is wrong (loc_0425 rewrites the
  module's pattern words; PeriodTable is constant).
- MainFrameLoop comment lists stale placeholder names (sub_581E ...); routine owner.
- WaitFrameSyncFlag is the pause key (comment already says so); a rename such as WaitPauseKey
  would be clearer (not a placeholder; owner's choice).
- SbIrqHandler comment says "cs:[3] bit 40h": that is OptionBits 40h.

## Source edits proposed outside the proposal format

In src/MODULE1.ASM after StepTable's last row (`db 0C9h, 02h`), replace the two classification
comment lines (bytes unchanged):
```
; DATA: text
```
by
```
AdlibLevelTable label byte
; DATA: AdLib attenuation table (OPL register 40h levels): SampleTimerIsr xlat with index
; (sample xor 80h) >> 1, 0..127; values 63 -> 7
```
and
```
; DATA: purpose unknown: 224 bytes of descending values 23h..01h; no direct reference found
```
by
```
; DATA: AdlibLevelTable continued; bytes 0F85h..0FEEh (values 7 -> 1) are unreachable
```
(`python tools/define.py ds:0F05 AdlibLevelTable byte` produces the label; the name is free:
`grep -i AdlibLevelTable` finds nothing.)
