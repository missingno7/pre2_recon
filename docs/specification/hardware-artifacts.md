# Historical machine artifacts (PRE2.EXE, DOS / 16-bit x86 / VGA)

Scope: every mechanism of the original program that exists because of the machine it ran on,
classified so that a clean reimplementation knows what to drop, what to reproduce and what is
still a dependency. Labels are the names after the SC-HW renames (see evidence/SC-HW.md).
Sources: src/MODULE1..4.ASM (oracle), c/ (verified translation), docs/timing.md, build/audit/
(sound_dos.md, polling.md; verified against the ASM where cited).

Classes used in every table:

- **ART** pure implementation artifact: drop it; the semantic equivalent is stated.
- **PRES** observable presentation requirement: the player sees/hears it; reproduce the result.
- **RULE** genuine gameplay rule: part of the game design, reproduce exactly.
- **QUIRK** observable original limitation or quirk: reproduce only if bit-exact behaviour is a goal.
- **ALT** alternative hardware behaviour: a path used only on other hardware; not needed natively.
- **DEP** unresolved dependency: behaviour depends on the host machine or on an unproven fact.

## 1. Memory model

| Mechanism | Labels / evidence | Class | Semantic equivalent |
|---|---|---|---|
| Real-mode segments: every address is segment:offset, 16-bit offsets wrap at 64 KiB | all modules; docs/architecture.md | ART | flat memory; but every 16-bit counter, position and offset in game state wraps at 65536 and is signed or unsigned per instruction (see each subsystem spec); do not widen types |
| One DATA segment (ds) with game state; the code segment also holds variables | `cs:` stores: DosCallActive, SbDetected, SoundState, AdLibEnabled, TimerTickCount, SampleTickDivider, SlowTickDivider, OptionVByte, SoundEnabledFlag, OptionBits, CpuClass, ConventionalTopSeg, SqzFileHandle, SqzOutputSegment, XmsBytesLeft*, EmsNextLogicalPage, LzssSourceMode/ChunkBytes/RefillThreshold, FadeEntryCount/Index, sprite blitter scratch (MODULE2 SpriteSourceSkip .. PlanePassMode), WipeColumnBase/Offset, ShakeOffsetBytes, CameraFixedStep, HudDirtyCount | ART | ordinary globals/statics. `cs:X` with X >= 9DFCh aliases ds:(X-9DF0h): DATA is reachable through cs too (e.g. cs:DosCallActive = ds:2877) |
| Constant in the code segment: `PixelsToBytesShift` (cs:0000 = 03h) | read by DrawSpriteObjects (4 sites), c/sprites.c | ART | constant 3 (8 pixels per plane byte) |
| ES model: ES is never restored by many routines and later consumers use the stale value | docs/architecture.md; tools/esflow.py; build/es_census.txt. Known consumers: level-start fill at loc_01C4 (`rep stosw` of FFFFh x 40Bh at ES:4F0Ah) | ART (with one QUIRK) | At loc_01C4 ES is statically unknown (tools/esflow.py 01C4 = None): it is whatever the previous screen left. The translated cases use A000h (VRAM) after the map screen and DATA for the bonus levels (build/es_census.txt: "the slot fill goes to VRAM"), so the original may clear 2058 bytes of **video memory** at A000:4F0Ah instead of the DATA slots. The DATA render slots are cleared by LoadLevel (explicit ES = DATA) and ResetRenderSlots. Equivalent: clear the 116 render slots (empty = FFFFh at +4) at level start; the VRAM write is overwritten when the tile ring is redrawn (EnterLevelView) |
| Bump allocator: `NextFreeSegment` (ds:2875) only grows; callers reset it by storing a saved value (`SceneHeapBase` = permanent base set after LoadSpriteSheet) | LoadSqzFile, LevelRestart (`mov NextFreeSegment, SceneHeapBase`), LoadLevel push/pop, ActivateResourceSlot (+80h paragraphs while active) | ART | per-level arena freed on level change; permanent set = KEYB/ALLFONTS, FRONT, SAMPLE, SPRITES (expanded) and the sound module buffer |
| Heap limit and fatal exits: heap end >= ConventionalTopSeg -> "FATAL: Not enough memory" and halt | LoadSqzFile, DecodeLzssStream, loc_06D5 | ART | none reachable with shipped data in 640 KiB (worst level 8E9Ah of A000h, build/audit/sound_dos.md 2.2). A native port needs no limit |
| Decoder work areas use unallocated memory above the output block (LZW 4C10h bytes, Huffman 2800h block, LZSS input window up to F000h bytes) | DecodeHuffmanRle, LoadLzwStream, LoadLzssStream | ART | any decoder; but outputs may exceed the header size by a few bytes (see assets.md) |
| Overlapping regions: KEYB.SQZ is loaded, its 800h bytes are copied to the input log (ds:003Fh), then ALLFONTS.SQZ is decoded **over the same segment**; FontSheetSegment (= segment of the font block) | ProgramEntry (cs:0008..0126) | ART | separate buffers. QUIRK: ProgramEntry stores the font segment into the font block itself (DS = font segment at `mov ds:[3Dh], ax`), overwriting ALLFONTS bytes 3Dh..3Eh = glyph 1 (digit '1') plane 1 rows 1..2; the digit '1' therefore renders with a damaged top stroke in the original (assets.md section 8.1) |
| Sprite data expansion in place: raw SPRITES data is moved up size/4+1 paragraphs and expanded downward while the output stays below the input | LoadSpriteSheet, MoveSpriteDataUp, ExpandSpriteFrames | ART | decode each frame into its own buffer |
| Module buffer: ModuleSegment, 105Ch paragraphs reserved by DetectSoundBlaster; every music slot is copied there (105Bh paragraphs) after decoding | PageInResource location 0, ActivateResourceSlot | ART | one music buffer; music slot switching = decode-and-replace |
| DOS loader `LoadRawFile`: one read of up to FFFEh bytes into the heap | LoadRawFile | ALT | only used to cache raw files in EMS/XMS (unreachable natively) |

## 2. Resource paging, EMS and XMS

| Mechanism | Labels | Class | Notes |
|---|---|---|---|
| 18-slot resource table: names (ResourceNameAt, ds:09E0), sizes (ResourceSizeKb), flags (ResourceFlags), addresses (ResourceAddressTable, stride 4) | PageInResource, InitResourceMemory, ActivateResourceSlot | ART | assets.md section 9 gives the table. Observable consequences: a slot switch reloads and re-decodes from disk (a short load pause at level start); content is identical regardless of cache |
| EMS caching of raw files (INT 67h AH=40h..44h/45h; device name `EMMXXXX0` at INT 67h segment:000Ah) | InitResourceMemory, LoadResourceToEms, RemapEmsPair, EmsHandle/EmsFrameSegment/EmsFreeKb | ALT | needs `OptionBits & 04h` (/E default on) and an EMS manager. Native: absent (IVT[67h] zero) -> skipped |
| XMS caching (INT 2Fh AX=4300h/4310h, driver call AH=08h/09h/0Bh) | InitResourceMemory (only when the current DOS drive is A: or B:), LoadResourceToXms, RefillXmsChunk, XmsMoveLength/Source/Dest* (EMB move structure at ds:0B21: +0 length dword, +4 source handle, +6 source offset dword, +10 dest handle, +12 dest offset dword; handle 0 = segment:offset) | ALT | native: drive C:, no driver |
| Placement order and counts | ResourceSlotList (18 slot ids); condition: pinned slots (08h) always, others when SbDetected == 1 and OptionBits & 40h == 0 | ART | |
| LZSS source modes 1..3 (conventional / EMS / XMS) of DecodeLzssStream | LzssSourceMode, LzssNextBitWord, loc_1603 (XMS), loc_16A3 (EMS) | ALT | equivalent: decode from a memory buffer; same bit semantics as mode 0 |
| Resource flag `01h` (active music slot) and `ActivateResourceSlot` gating | returns at once when SbDetected = 0, slot already active, DemoPlayback (demo) = 1, or OptionBits & 40h | PRES | **Music exists only with a Sound Blaster** and never plays in demo mode; effects come from SAMPLE.SQZ. A native port that always has "SB" always has music (no content is exclusive to AdLib/speaker, audit 1.5) |

## 3. Video hardware

Mode 0Dh (EGA/VGA 320x200, 16 colours, planar) is the game mode. 320x200 = 40 bytes per row per
plane, 8000 bytes per page and plane; pixel x is in bit 7-(x&7) of byte x>>3.

### 3.1 Video memory map (identical in each of the four planes)

| A000h offset | Size | Content | Consumers |
|---|---|---|---|
| 0000h..1F3Fh | 8000 | page 0 | DisplayPage/DrawPage (flipped) |
| 2000h..3F3Fh | 8000 | page 1 (DrawPage = 2000h at start) | FlipDisplayPage, SetLevelVideoMode |
| 3F40h..5D3Fh | 7680 | tile ring: 20 columns x 12 rows of 16x16 tiles (`3F40h + 2*column + 640*row`) | ComputeRingTileOffset, CopyRingWindowToPage, RedrawOverlayTiles, EnterLevelView |
| 5E80h..7E7Fh | 8192 | tile cache: 256 slots x 32 bytes per plane (`5E80h + 32*t`) | LoadLevelTileSet, UploadSpriteTiles, ClassifyTileCache (read back through VGA colour compare), BlitTileToVram |
| 7E80h..9DBFh | 8000 | level backdrop (BACKn.SQZ plane k -> plane k) | RestoreBackdropToDrawPage |
| 9DC0h..FFFFh | 25152 | level stash (LevelSegment written, sprite sheet loaded over it, read back) | LoadLevel (see c/vram_store.h) |

Class: **ART**. Native equivalent: separate buffers (c/vram_store.h lists the three places where
the original reads VRAM back as data: the tile cache, ClassifyTileCache, and the level stash). The
ring is a scrolling window of the map: `CopyRingWindowToPage` copies 176 rows (0B0h) from it into
the draw page with FineScroll (vertical, 0..15 fine offset) and ShakeRows. Equivalent: render
the visible 20x12 (plus fine scroll) window straight from the map. The status bar occupies the
last rows of each page (DrawStatusBarBackground at DrawPage+1B80h, 23 rows x 40 bytes).

### 3.2 Mechanisms

| Mechanism | Labels | Class | Equivalent |
|---|---|---|---|
| Planar pixels (4 bit planes, plane k = colour bit k) | everywhere; sprite/tile/picture data are stored planar | ART | convert to 8 bpp (assets.md) |
| Sequencer map mask (3C4h index 2), write mode registers (GC 03h function/rotate, GC 05h mode, GC 08h bit mask, GC 04h read map), data rotate for X sub-byte shifts, read mode 1 colour compare | SetCpuWriteMode (mode 0, replace), SetLatchCopyMode (mode 1: latch copy, map mask 0Fh), DrawSpriteObjects, DrawForegroundTile, ClassifyTileCache, ProbeVideoMemory | ART | per-pixel compositing: sprites = clear (mask AND NOT) then OR planes; mirrored = reverse bits (BitReverseTable); X sub-byte shift = rotate; foreground tiles drawn over sprites using the same mask. VGA latches: block copies page-to-page with write mode 1 (CopyRingWindowToPage, DrawStatusBarBackground): plain copy |
| Latch copy requires the GC to be in write mode 1 and `SetCpuWriteMode` undoes it | SetLatchCopyMode comment | ART | Callers must pair them (an original ordering requirement only) |
| Double buffering and page flipping by CRTC start address (3D4h index 0Ch, high byte only), `FlipDisplayPage`; `PresentFrame` = flip + wait for frame timer | FlipDisplayPage, PresentFrame, DisplayPage/DrawPage | PRES | present a complete frame every simulation step; there is no tearing in the original because the start address latches at vertical retrace |
| Pel panning (attribute 13h) and CRTC start for the world-map and MODE/CODE scrollers | ShowWorldMapScrollIn, RunCallbackMapScreen, ScreenFirstFrame | PRES | smooth horizontal scroll, 1 px per frame (map 640 px wide) |
| Vertical retrace polling (3DAh bit 3; 3BAh bit 0 branch is dead because OptionVByte is never 0) | WaitVerticalRetrace, WaitVerticalRetraceStart, WaitNextVerticalRetrace (MODULE4) | PRES | frame pacing in fades, wipes, title waits (e.g. 70 retraces = 1 s at 70 Hz for TITUS and PRESENT) |
| CRTC register 11h = 24h (unprotect, vertical interrupt off) written at mode set and by RunCallbackMapScreen | SetLevelVideoMode | ART | |
| Display disable/enable via attribute controller (3C0h index 0 PAS bit) around loads and palette writes | DisableVideoOutput, EnableVideoOutput | ART | present blank frames only if the original blanks (it hides redraw artefacts) |
| DAC (3C7h/3C8h/3C9h, INT 10h AX=1012h block set, 1002h palette table): 6-bit components 0..63 | SetStartupPalette, SetLevelPalette, SetDacBlock0To15IfFlag, ShowMode13PictureFadeIn, FadeOutPaletteToBlack, StepPaletteFade, ShowPresentTitle morph | PRES | convert 6-bit to 8-bit; fade rules in assets.md section 6 are observable |
| `SetDacBlock0To15IfFlag` writes only when OptionVByte == 5 (VGA probe passed) | OptionVByte | ART | native always passes the probe |
| VGA detection: `CheckVgaAdapter` (mode 0Dh, DAC 40h..49h readback of ds:2A7Ch, ProbeVideoMemory writes 01h/A0h at A000:2000h and expects 01h and 51h with GC rotate 1, function OR). On failure: erases 2000 bytes of code from cs:26FAh and halts | CheckVgaAdapter, ProbeVideoMemory | ART/ALT | drop; `/V` skips |
| Mode 12h (640x480x16) for two intro pictures | ShowIntroBody (LEVELH/LEVELI planes at A000:0000, map mask 1,2,4,8; 33200 bytes per plane = 80 bytes x 415 rows; DAC 16 greys 0,4,..,60) | PRES | assets.md section 5.4 |
| Mode 13h (320x200x256 chunky) for title pictures | ShowMode13PictureFadeIn | PRES | assets.md section 5.2 |
| Video memory used as scratch/storage | section 3.1 | ART | |
| Adapter state left behind: ProbeVideoMemory leaves GC data rotate/function at 11h and page 1 byte at 2000h = A0h|01h; callers always follow with SetLevelVideoMode | | ART | |

## 4. Interrupts, timers, ports

| Mechanism | Labels | Class | Equivalent |
|---|---|---|---|
| PIT channel 0 divisor 4000h (16384) -> 72.83 Hz (`ProgramEntry`); 008Eh (142, 8402.7 Hz) in the AdLib sampler | SpeakerTimerIsr, SampleTimerIsr | PRES | the simulation step = 3 PIT ticks = 41.19 ms = **24.28 steps/s**. RULE-grade: all velocities, timers and cooldowns are counted in steps. A late step is not caught up |
| `WaitSoundTicks`: busy-waits until \|TimerTickCount - LastFrameTick\| >= 3 (absolute difference; the 16-bit counter wrap is handled by `neg`), stores the new count; FrameKeptPace = 1 when exactly 3 | WaitSoundTicks | PRES | fixed timestep of 3 ticks. A native loop must keep the step count per second identical |
| INT 08h chain: every 4th tick runs the BIOS tick body (day counter at 0040:006C, floppy motor timeout, midnight wrap) and SlowTickCount/27F2 (a 32-bit counter, 18.2 Hz) | loc_17C0 | PRES | SlowTickCount is a wall-clock-like counter (18.2 Hz) used for: attract-mode timeout (`>= 10Eh` = 14.8 s at the front end), game-over screen timeout (`>= 276h` = 34.6 s), timed credits (`>= 168h`), and the idle-animation variant (`SlowTickCount & 1FFh` indexes the table at ds:79E0h in UpdatePlayer idle: **the idle animation depends on the time since the counter was last cleared**). Reproduce as a counter at 72.83/4 Hz of simulated ticks |
| INT 09h keyboard ISR: port 60h scan code, ack via 61h bit 7, KeyDownTable[code & 7Fh] = FFh (make) / 00h (break), LastScanCode; F3 toggles sound, ESC quits when DosCallActive == 0 | KeyboardIsr | PRES | key-state array of 128 entries; extended (E0) codes alias non-extended ones (PC set 1) |
| ESC: the only exit from the program (restores vectors, frees EMS/XMS, prints a credit line (DATA:094Ah), waits on PIT ch0, **zeroes cs:0000..1937h and ~350 KB above**, `INT 21h AH=4Ch`) | KeyboardIsr (loc_18B3..) | ART | clean exit. The wipe is an anti-dump measure; unobservable. The unreachable code after INT 21h resets the machine through port 64h |
| PIC: EOI (`out 20h,20h`), IMR (21h) writes to unmask the Sound Blaster IRQ, IRQ probe | KeyboardIsr, SbIrqHandler, DetectSoundBlaster | ART | |
| DOS-call guard: `DosCallActive` (ds:2877, a counter) is raised around every DOS/EMS/XMS call; the timer ISR chains to the BIOS handler while it is raised and ESC is ignored while it is raised | LoadSqzFile, LoadRawFile, KeyboardIsr, SpeakerTimerIsr (loc_181A) | ART | ESC pressed during a file load only sets the key flag |
| `RawLoadInProgress` (ds:2878): selects which loader the swap-disk prompt retries | ReportOpenError | ART | |
| Sound Blaster: port detection 210h..260h, IRQ in {2,3,5,7} found by probe ISRs, DMA channel 1, DSP commands D1h (speaker on), 40h (time constant 89h = 8403 Hz), 14h (8-bit single-cycle DMA), D3h (speaker off); 168-byte blocks in two buffers (PlayBuffer/MixBuffer, DMA records via LinearDmaAddress); one IRQ per block = 50.02 Hz; **music tempo and software mixing run in that IRQ** | DetectSoundBlaster, SbIrqHandler, StartSbBlock, SbMixBlock, TrackerTick, LinearDmaAddress | PRES | audio engine with its own clock: 8403 Hz mono 8-bit, 168-sample blocks, tracker tick per block (SOUND spec). LinearDmaAddress has a 64 KiB-boundary fallback (block at DATA:1219h) that desynchronises DMA and mixer; dormant unless DATA*16 + 10C9h/1171h crosses a 64 KiB boundary |
| AdLib/OPL2 sample player (port 388h/389h, effects only, 8.4 kHz timer ISR) | InitAdlibSampler, SampleTimerIsr | ALT | not needed. Runs the game at 21.88 steps/s (a different pace; 24.28 is the reference) |
| PC speaker (PIT ch2 port 42h/43h, port 61h gate) | SpeakerTimerIsr, StartSoundEffect (ds:1037h 13 records x 10 bytes) | ALT | not needed |
| Joystick on game port 201h with time-measured calibration; thresholds JoyLeftLimit..27E2 | CalibrateJoystick, ReadJoystickTimes, PollInputState | ALT | the host has none. If an analog stick is added, map it to the four direction bits and two buttons PollInputState produces (InputFire..27ED) |
| Critical-error handler INT 24h (vector set in ProgramEntry at ds:90h/92h): prints "FATAL: Disk missing !" and halts | CriticalErrorHandler | ART | |
| Error and swap-disk messages through INT 21h AH=09h: "SWAP MESSAGE: Insert the disk with <file>", "Press RETURN to continue or ESC to cancel." (only RETURN is tested), "FATAL: read error !", "FATAL: squeezed file error.", "FATAL: XMS error ...", "FATAL: Not enough memory", "FATAL! : Video not 100% compatible VGA !" | ReportOpenError, WaitRetryPrompt, ReportReadError, ReportSqzError, ReportXmsError, HaltWithMessage | ART | file-open failure: report and exit; no retry is needed |
| BIOS clock read (INT 1Ah AH=04h): ClockYear, only if the clock is OK and the year < 2067 | ReadClockYear | DEP | gameplay-neutral but **content depends on the date**: "MY GAME IS STILL WORKING IN <year>" credits when ClockYear >= 1996 (07CCh) and the ending picture when ClockYear >= 1994 (07CAh); BCD years 2048/2049 decode as 1792/1793 |
| CPU probe (INT 06h temporary vector, shift-count test, 386 opcode) | ProbeCpuClass, CpuProbeInt06Handler | DEP | CpuClass 0/2/3 gates the AdLib path and feeds the password code (below). Native: 3 |
| Password code depends on the machine: `ComputePasswordCode(i) = rol16(((i xor 55A3h) * BiosSeed) & FFFFh, CpuClass)`; BiosSeed folds the BIOS ROM bytes F000:FFF0..FFFF and option ROMs from C000h upward | ComputePasswordCode, BiosSeed/BiosSeedReady, BuildDecorList, UpdateCodeEntryFrame | DEP | codes shown to and accepted from the player are self-consistent only on one machine; the codes printed in any manual match only the author's machine. Native: ROM area zero -> BiosSeed = 0020h, CpuClass 3. A reimplementation may use any fixed pair as long as display and validation share it (open: whether to also accept the published codes, needs an external source; docs/next-work.md item 1) |

## 5. Self-modifying code and code wipes (complete list)

grep of every store whose destination is the code segment (`cs:` operands, `push cs; pop es` string
stores, indirect `cs:[bp]`):

| Site | Effect | Class | Equivalent |
|---|---|---|---|
| IncrementPlayerLives: `mov byte ptr cs:[26FAh], 0CFh` when Lives is **above 99 on entry** (cmp byte [Lives], 63h; jb/je skip) | writes IRET into the first byte of DrawSpriteObjects, making the sprite drawer return through a bogus frame (a hang/crash) | QUIRK (anti-trainer) | never reached by play: Lives starts at 2 and increments stop at 63h. **RULE: lives are capped at 99; the pickup at 99 lives gives no extra life** (the debris/sound still happen at loc_87E6). A port: clamp, do not emulate the patch |
| CheckVgaAdapter failure path: `rep stosw` 3E8h words from cs:26FAh | wipes DrawSpriteObjects onward before halting | ART | none |
| KeyboardIsr ESC path: zero cs:0000..1937h and about 350 KB (15Eh x 400h bytes) above the code segment | anti-dump on exit | ART | none |
| UnusedProtectionCheck failure: 800h bytes from cs:26FAh, then UnusedWipeProtectionCode zeroes cs:19C7h up to its caller (self-erase) | never called | ART | none |
| UnusedProtectionCheck stores the INT 03h vector into cs:1AFBh/1AFDh = the operand of the far call in UnusedProtectionDiskIo | self-patching far-call target | ART | none (dead code) |
| `db 9Ah 00 00 00 00` (lcall 0:0) at cs:1AFAh in UnusedProtectionDiskIo and `db 0EAh F0 FF 00 F0` (ljmp F000:FFF0, reset) in KeyboardIsr/UnusedProtectionCheck | spelled with `db` (`; ENCODED:`); the encodings TASM cannot spell | ART | none |

There is no other runtime code modification: the other cs: stores are data (section 1).

## 6. Fixed-size arrays and slot reuse

"Observable" means that slot count, order or reuse changes what the player sees or how the game
plays. Entries owned by other subsystems are listed so nothing is assumed irrelevant (sizes from
include/RECORDS.INC, DATA comments and c/pools.c).

| Array | Count x size | Address | Observable | Owner / note |
|---|---|---|---|---|
| Render slots (draw list) | 116 x 18 B; slot 0 player display, 1 player, 12 child slots at 4FD0h, 32 burst at 50A8h, 20 projection at 52E8h, 16 at 5450h, terrain 7 at 5570h; walked from 5720h down | ds:4F0Ah | **yes**: when all slots in a class are in use a spawn is dropped or reuses a slot; draw order = slot order (lowest address drawn last, on top) | ENT/RENDER. The wide-screen port grows these pools (c/pools.c) which is a deliberate deviation |
| Entity arena | 2048 B, variable stride, ends at stride >= 32h | ds:8489 | yes (per-level entities) | ENT |
| Chain-dot pool | 20 x 6 B | ds:7DE6 | yes (dropped when full) | ENT |
| Level-5 projectiles | 5 x 11 B | ds:7DAF | yes | ENT |
| Effect sources | 70 x 7 B | ds:8F1D | yes | LEVEL |
| Terrain entities | 16 x 15 B | ds:9107 | yes | ENT |
| Secret-tile patches | 80 x 5 B | ds:8C8D | yes (level-end percentage) | LEVEL |
| Cave triggers | 20 x 7 B | ds:8367 | yes | LEVEL |
| Proximity triggers | 15 x 10 B | ds:83F3 | yes | LEVEL |
| Tile cache | 256 slots x 128 B (4 planes x 32) | A000:5E80 | yes: at most 256 distinct tile graphics per level (TileIndexTable has 256 words); indexes < 100h select level tiles, >= 100h shared tiles (UNION.SQZ, 544 graphics) | assets.md section 7 |
| Mixed-tile masks | 32 B per masked class | ds:2DF8h | yes | RENDER |
| Level map | MapRows x 256 bytes (map width is fixed at 256) | LevelSegment | yes | LEVEL |
| Level state block copied from the level file | 13A5h bytes at ds:7E5Eh..9202h (restored from the 10A5h snapshot at 9203h on checkpoint restart) | | yes | LEVEL |
| Input log (demo record/replay) | 800h bytes of (value,count) pairs at ds:003Fh; cursor InputLogCursor < 7FCh; seeded from KEYB.SQZ | | yes: recording stops at the end; 55AAh marks the end of a replay | INPUT |
| KeyDownTable | 128 x 1 B | ds:27F4h | yes | INPUT |
| Resource slots | 18 | ds:09E0.., 0ABCh.. | no (cache only) | assets.md |
| Sprite frame tables | 460 frames + terminator; FrameDataOffsets/Segments 457+ words (914 B each) | ds:7190, 752A, 5F48, 62E8 | frame word in an object has 13 bits, so a frame index >= 461 reads the tables past their terminator (unpredictable) | assets.md section 4 |
| Instruments / channels | 31 x 16 B instruments; 4 channels; PeriodTable 35 words; SfxTable 11 records; speaker records 13 x 10 B | | yes (audio) | SOUND |
| Sound buffers | PlayBuffer/MixBuffer/third 168 B each | ds:10C9h, 1171h, 1219h | no | SOUND |
| Per-level tables | 16 entries each (level ids 0..0Fh): LevelMusicSlot slot, LevelMapRowsTable, LevelPaletteTable (words), LevelScriptTable, WarpLevelTable[0..9], BACK char table (20 B, 16 used) | ds:2D00.. | yes (a level id >= 10h reads past the tables; none exists) | LEVEL |
| Level files | LEVEL1..9, LEVELA..G = ids 0..0Fh; LEVELH/LEVELI are pictures | | | LEVEL |
| ClockYear/BiosSeed | single words | | | |

## 7. Busy waits and polling (original timing dependence)

| Loop | Label | Depends on | Notes |
|---|---|---|---|
| Frame sync | WaitSoundTicks (called by PresentFrame) | TimerTickCount (ISR) | fixed timestep, section 4 |
| Vertical retrace | WaitVerticalRetrace, WaitVerticalRetraceStart, WaitNextVerticalRetrace | 3DAh bit 3 | pacing of fades/wipes; frame-count based in the original at ~70 Hz |
| Button waits | WaitForButtonPressRelease (press then release of KeyDownF4 F4 or InputFire fire) | KeyDownTable/PollInputState | |
| Pause | WaitWhilePaused: P key (KeyDownTable[19h] = KeyDownP): returns when clear, else waits for release, press, release (tap P to pause, tap again to resume); music keeps playing | KeyboardIsr | **gameplay feature, not an external sync flag**; native C loops need service points (build/audit/polling.md Fix 1) |
| F2 abort | UpdatePlayer: `loc_587C`/`loc_5888` spin while F2 is up, only entered right after F2 was seen down | | exits at once except on a 2-instruction race; EndSignal := 1 (abort level -> game over) |
| SB handshake | DspWriteWait (no timeout), DspWriteChecked (10 x 65535 polls), KeyboardIsr's SbIrqCount wait (exit), DetectSoundBlaster retrace-counting loops | device status | ALT/ART |
| Swap-disk prompt | WaitRetryPrompt waits for LastScanCode == 1Ch | | ART |
| Fatal halt | HaltWithMessage `jmp $` with interrupts on | | ART (only ESC works) |
| Joystick sampling | CalibrateJoystick (0C80h samples per attempt, 3 attempts), ReadJoystickTimes | CPU speed (loop counts) | ALT: results depend on CPU speed; keyboard-only natively |
| PIT exit delay | KeyboardIsr loc_190C/loc_1917 (counts PIT ch0 down through F000h then 6000h) | | ART |

## 8. Start-up sequence (what a reimplementation replaces)

ProgramEntry (cs:0008..0126) in order: parse command tail (only the first switch letter takes effect; /V
continues the scan); NextFreeSegment = DATA + 0B1Ch; vector INT 24h; SwapInt08Int09Vectors (install
SpeakerTimerIsr/KeyboardIsr, clear KeyDownTable); INT 12h -> ConventionalTopSeg; ReadClockYear;
ProbeCpuClass; CalibrateJoystick; CheckVgaAdapter; SetLevelVideoMode; load KEYB.SQZ -> input-log seed;
PIT ch0 = 4000h; load ALLFONTS.SQZ -> FontSheetSegment; ShowLateYearCredits (date-dependent); InitSoundDevices;
ShowTitusScreen; ActivateResourceSlot(3) (music PRESENTA); ShowPresentTitle; InitResourceMemory;
FRONT.SQZ (unless /A); LoadSpriteSheet; SceneHeapBase = NextFreeSegment; LevelRestart. Switches (first
letter after '/', case-insensitive): F fades off (OptionBits bit 0), M sound off, A skip FRONT.SQZ
(DrawForegroundTile then reads segment 0), E no EMS, X no XMS, L no resource cache, D (no effect), B
low-memory mode (music off), V skip VGA probe. Native defaults (no switches) are the reference.

## 9. What a clean reimplementation may drop, must keep, and still lacks

Drop (ART/ALT): segments, ES, code-segment data, bump heap and its limits, EMS/XMS, the decoders'
work areas, VGA register programming, page flipping, the ring buffer and VRAM stores, the
interrupt plumbing, DOS error reporting, the SB DMA protocol, AdLib and speaker paths, copy
protection, code wipes, VGA/CPU probes.

Keep (PRES/RULE): 24.28 steps per second with 3-tick pacing; the 18.2 Hz counter semantics for
screen timeouts and the idle-animation selector; 99-lives cap; fade/morph algorithms (assets.md);
8403 Hz block-clocked audio and tracker tick (SOUND); keyboard-state model including the P pause
and F2/F3 keys; level-start ordering (assets loaded before state); the date-dependent credits and
ending picture; pool sizes and slot reuse where ENT/LEVEL specs say they are observable.

Still dependent (DEP): the password codes (machine hash; section 4), any behaviour keyed to
SlowTickCount at its initial value (not zeroed at program start; it starts at 0 from the zero-filled
DATA image), and the 384 bytes read past the ALLFONTS block by RunCallbackMapScreen's shift-table
builder (assets.md section 8.3).
