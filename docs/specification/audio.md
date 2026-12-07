# Audio: music tracker, sound effects, sample bank, alternative devices (specification)

Owner: semantic-closure worker TIME. Source of truth: src/MODULE1.ASM (labels cited; proposed
names: `InstrumentVolume`/`InstrumentLoopStart`/`InstrumentLoopLength`/
`InstrumentSampleOffset`/`InstrumentSampleSegment` = InstrumentVolume..InstrumentSampleSegment, `SfxStart`/
`SfxLength` = SfxStart/SfxLength, `SampleTickDivider` = SampleTickDivider). C renderings that already
express the algorithms exactly: c/sound.c (MixChannel, SbMixBlock, TrackerTick,
ProcessChannelCell, Effect*), c/interrupts.c (SbIrqHandler, SampleTimerIsr, SpeakerTimerIsr),
c/system.c (StartSoundEffect, ActivateResourceSlot body), c/startup.c (InitSoundDevices, SB
set-up). The detailed byte-level audit is build/audit/audio_native.md (verified here where cited).
Clock values: [timing.md](timing.md).

## 1. Device configurations (chosen once at start-up)

InitSoundDevices: returns at once with `/M` (SoundEnabledFlag = 0). Otherwise loads SAMPLE.SQZ,
builds the effect table (section 5), then: DetectSoundBlaster succeeds -> **SB**; else
DetectAdLib succeeds and CpuClass >= 2 -> **AdLib sampler**; else **PC speaker** (SAMPLE.SQZ is
freed). No switch selects a device (`/A` is an unrelated option bit).

| Config | Music | Effects | Effect source | Output |
|---|---|---|---|---|
| SB (DSP 210h..260h, DMA 1, IRQ 2/3/5/7) | 4-channel MOD (12 TRK files) | 1 voice | SAMPLE.SQZ, 6-bit | software mix, U8 mono, 8403.36 Hz |
| SB with `/B` or "not enough memory for SoundTracker Music" (OptionBits 40h) | none (tracker and channels frozen) | 1 voice | same | same |
| AdLib (OPL2 + CpuClass >= 2, i.e. 80186/80286 or later, no SB) | none | 1 voice | SAMPLE.SQZ raw | OPL2 register 40h used as a level DAC, 8402.69 Hz |
| PC speaker | none | 1 sweep | 13 records ds:1037 | PIT channel 2 square wave |
| /M | none | speaker records stepped, gate closed | - | silent until F3 |

Music exists only with a Sound Blaster: ActivateResourceSlot returns before loading when
`SbDetected = 0`, and TrackerTick is called only from SbIrqHandler.

## 2. TRK module format (as the program interprets it)

TRK files are SQZ-packed (LZSS, header B4 4Ch) ProTracker-style modules. PageInResource copies a
fixed 105B0h bytes of the decoded file into the music window `ModuleSegment` (105Ch paragraphs,
reserved by the SB set-up). ActivateResourceSlot then interprets (big-endian words):

| Offset | Content | Use |
|---|---|---|
| 0000h | title (20 bytes) | ignored |
| 0014h + 30*i | instrument i: name (22), length (words), finetune byte, volume byte, loop start (words), loop length (words) | record i (below) |
| 0438h | `M.K.` -> 31 instruments, else 15 (no other validation) | InstrumentCount |
| after the records | song length byte, restart byte (ignored), 128 order bytes | SongLength, OrderTable |
| 043Ch (31) / 0258h (15) | patterns: 64 rows x 4 channels x 4 bytes | PatternDataOffset |
| after PatternCount patterns | sample data, instruments in order | far pointers |

PatternCount = 1 + max(OrderTable[0 .. SongLength-1]) (byte arithmetic). All 12 shipped TRK
files are `M.K.` (31 instruments).

Instrument record (16 bytes at `InstrumentTable` + 16*i, i = 0..30):

| Field | Label | Value |
|---|---|---|
| +0 | InstrumentTable | length in bytes (word*2, 16-bit wrap) |
| +2 | InstrumentVolume | word = finetune*256 + volume (finetune kept in the high byte!) |
| +4 | InstrumentLoopStart | bytes, relative to the sample start |
| +6 | InstrumentLoopLength | bytes; <= 2 means one-shot |
| +8 | InstrumentSampleOffset | far pointer offset, normalised to 0..15 |
| +0Ah | InstrumentSampleSegment | far pointer segment |
| +0Ch..+0Fh | - | never written |

Destructive load transformations (must be reproduced on a pristine copy, never twice):
1. Every sample byte of every nonempty instrument: `b = ((b + 80h) mod 256) >> 2` (signed
   8-bit -> unsigned 6-bit 0..63).
2. Every pattern cell's first word (PatternCount*256 cells): if nonzero, period =
   `((byte0 & 0Fh) << 8) | byte1` is searched in 36 words from `PeriodTable` (35 periods
   856..120, then StepTable[0] = 113, which happens to be the next MOD period); the word becomes
   the 1-based match index, or 36 when not found. This erases the instrument's high nibble in
   byte 0, so instruments 16..31 are unreachable (ProcessChannelCell's high bit reads byte 1 of
   the rewritten word, always 0) and an instrument >= 16 without a period becomes note 36.
3. Song state reset: order 0, row 0, SongTickCount 1, SongSpeed 6; ChannelPos[0..3] = FFFFh;
   the following 64 bytes (ChannelEnd .. ChannelPhase) = 0.

Shipped-content census (static scan of the 12 decoded modules; decoded with the pre2_port
codec, sizes equal the SQZ headers): all periods are in the table; no instrument >= 16; no
nonzero finetune; all volumes <= 64.

## 3. Sequencer (TrackerTick, one call per SB block)

Exact algorithm: c/sound.c TrackerTick / ProcessChannelCell / Effect*. Semantics:

1. Volume slides first, every tick, all 4 channels: `v = ChannelVolume + ChannelVolumeSlide`
   (16-bit); negative (bit 15) -> 0; > 40h -> 40h.
2. `SongTickCount--` (8-bit); nonzero -> return. Else reload from `SongSpeed` and process a row.
3. Row: pattern = OrderTable[SongOrderPos] (unchecked index), cells of channels 0..3 in order
   (addresses latched before the cells: B/D effects affect only the next row).
4. Cell (ProcessChannelCell): clear ChannelVolumeSlide (even for an empty cell); empty cell
   (both words 0) -> nothing else. Else ChannelEffect = command/param. Instrument n != 0:
   restart the sample (pos 0, end = length, volume = InstrumentVolume word, phase 0) even
   without a note. Note n != 0: step = StepTable[n]. Then the effect handler runs.
5. `SongRow++`; when it equals 40h: `SongOrderPos++`, wrap to 0 only if its low byte is greater
   than SongLength (so OrderTable[SongLength] is also played: an extra pattern per loop in songs
   without a Bxx jump, i.e. CARTE and BOULA), row = 0.

Effects (EffectJumpTable, 16 entries; every other command runs IgnoreEffect = no-op):

| Cmd | Original semantics | Standard MOD difference |
|---|---|---|
| Axy | slide = +x if x != 0 else -y, applied at the start of each later tick | not per-tick-after-first; never used by shipped songs |
| Bxx | order = xx (unchecked), row = FFFFh -> next row 0 | same intent |
| Cxx | volume = min(sign-extended xx, 40h) unsigned (80h..FFh -> 40h) | shipped songs use C41..C64 heavily (decimal-looking values): all clamp to 40h |
| Dxx | row = (xx - 1) sign-extended, order++; binary, not BCD; D40 adds a second order step | shipped songs use only D00 (same result) |
| Fxx | speed = xx at the next reload; F00 = 256 ticks per row; never a tempo (BPM) | PRES.TRK pattern 1 row 0 has F24h (ch0) then F06 (ch3): original speed 6 |
| 0,1,2,3,4..9,E | ignored | shipped songs contain arpeggio (FINAL), portamento 1xx/2xx (FINAL, MYSTERY, PRES), vibrato 4xx (FINAL), 8xx (MYSTERY, 220 cells), Exx (BOULA, PRES, FINAL, GLACE, MINES, MYSTERY): all silent no-ops |

Tick = one SB block (19.992 ms). Row duration = SongSpeed blocks (speed 6: 119.95 ms). The
order table/rows are never range-checked; there is no song-end state.

## 4. Mixer (SbMixBlock + MixChannel, once per block)

Per block (168 output bytes, `MixBuffer`), exact code: c/sound.c SbMixBlock/MixChannel.

1. Effect layer: if `SfxBytesLeft = 0`: 168 zero bytes. Else n = min(SfxBytesLeft, 168);
   SfxBytesLeft -= n; copy `2*floor(n/2)` bytes from SAMPLE at SfxPlayPos (already 6-bit, no
   volume), then zero `2*floor((168-n)/2)` bytes; SfxPlayPos advances by the copied count (odd
   n: last byte dropped, bytes A6h..A7h stale). Shipped lengths are all even.
2. Unless OptionBits 40h: MixChannel for channels 0, 1, 2; channel 3 only if SfxBytesLeft is 0
   **after** this block's copy. So an effect replaces music channel 3 while it plays (channel 3's
   position does not advance; the sequencer still updates its fields), and on the effect's last
   block all four channels mix over it.
3. MixChannel per output byte: `out = (out + VolumeTable[vol*64 + s]) mod 256`, where
   `VolumeTable[v*64 + s] = floor(v*s/64)` (v 0..64, s 0..63, ds:12C1, 4160 bytes). The index is
   16-bit and unclamped: a sample byte >= 64 or a volume word > 40h (finetune high byte) reads
   other rows or neighbouring memory. Then `phase += step` (16-bit), `pos += 1 +
   signed(high byte)`, phase keeps its low byte. Effective stride = 1 + StepTable[note]/256
   samples per output sample at 8403.36 Hz (note 13 = period 428 -> stride 1.0; playback rate
   ~ 8403 * 428 / period, about 1.4 % above the Amiga PAL rate). No interpolation, no clipping,
   no stereo, no finetune.
4. End handling (mid-block, `pos > end`, inclusive end: the byte at index `length` is read):
   - loop length <= 2 (one-shot; every shipped one-shot sample): fade: the previous total output
     byte P is added to the next bytes as P, P-1, ..., 1 (stops at block end), channel silent;
   - looped: pos = raw loop start **without** the sample offset (reads up to 15 bytes early),
     the wrap iteration does not consume an output byte (one extra byte past MixBuffer+167, into
     the neighbouring buffer), and the new end is stored at **ds:(ChannelEnd + 16*instrument
     index)** instead of the channel's end (stray store).
   - at block end: if ChannelEnd <= relative pos: looped -> pos = loop start, end = loop start +
     loop length; one-shot -> pos = FFFFh (silent).

**Stray-store effects in shipped songs** (looped instruments; static, from the record layout):

| Song | Looped instrument (index) | Store address | Effect when it wraps mid-block |
|---|---|---|---|
| GLACE | 3 (2) | ChannelNote[ch0] (0BB2h) | none (no reader) |
| MYSTERY | 4 (3) | ChannelVolumeSlide[ch0] (0BC2h) := 9460 | next tick channel 0 volume -> 40h (stays until an instrument or Cxx cell on ch0) |
| PRES | 6 (5) | record 1 length (0BE2h) := 9460 | instrument 2 later plays 9460 bytes (past its 1516-byte sample into the following data) |
| PRESENTA | 10 (9) | record 5 length (0C22h) := 10016 | instrument 6 plays past its end |
| PRESENTA | 14 (13) | record 9 length (0C62h) := 8446 | instrument 10's length changes |

These persist until the module is reloaded (ActivateResourceSlot rebuilds all records). A
faithful engine needs this aliasing (native/audio.c keeps a compatibility arena for it).

Output format: unsigned 8-bit mono, silence = 00h (not 80h), no normalisation. Sum of the effect
(0..63) and three channels (0..63 each) fits in a byte; on an effect's last block four channels
plus the effect, and the one-shot fade, can wrap mod 256.

## 5. Sound effects: SAMPLE.SQZ and the effect table

SAMPLE.SQZ (Huffman/RLE SQZ) decodes to ED60h bytes of raw signed 8-bit PCM, no header; the
allocation is ED7h paragraphs. The SB set-up converts the whole allocation in place with the
6-bit rule of section 2 (AdLib keeps it raw). The effect table (11 x 4 bytes, ds:1009) holds
lengths in the image; InitSoundDevices fills the starts cumulatively:

```json
{"sfx_table_ds": "1009h", "record": {"SfxStart": "+0 word", "SfxLength": "+2 word"},
 "effects": [
  {"id": 0, "start": "0000h", "length": "188Eh"}, {"id": 1, "start": "188Eh", "length": "1C80h"},
  {"id": 2, "start": "350Eh", "length": "235Eh"}, {"id": 3, "start": "586Ch", "length": "19E6h"},
  {"id": 4, "start": "7252h", "length": "0AB2h"}, {"id": 5, "start": "7D04h", "length": "0912h"},
  {"id": 6, "start": "8616h", "length": "0000h"}, {"id": 7, "start": "8616h", "length": "35D2h"},
  {"id": 8, "start": "BBE8h", "length": "06C4h"}, {"id": 9, "start": "C2ACh", "length": "1C86h"},
  {"id": 10, "start": "DF32h", "length": "0E2Eh"}]}
```
Durations at 8403.36 Hz: id 0 0.75 s, 1 0.87 s, 2 1.08 s, 3 0.79 s, 4 0.33 s, 5 0.28 s, 7 1.64 s,
8 0.21 s, 9 0.87 s, 10 0.43 s. The bank's authored sample rate is not stated anywhere; the
original plays it at the device rate (SB 8403.36 Hz; AdLib 8337 effective).

`StartSoundEffect(DX)`: sample devices (AdLib or SB flag = 1): SfxPlayPos = SfxStart[DX],
SfxBytesLeft = SfxLength[DX] (index = whole DX * 4, unchecked; all callers pass DH = 0); speaker:
SpeakerSequencePtr = 1037h + 10*DL. **One voice, no priority, no queue**: the last trigger before
a mix wins, an identical trigger restarts from the start, an in-flight effect is cut. The two
stores are not interrupt-protected (an SB IRQ between them can mix with the new position and the
old count; a faithful reference treats the pair as atomic). Triggers are not suppressed when
sound is off (F3), in demo mode or with music disabled.

Trigger sites (27, all constant ids; ASM label of the call):

| Id | Event | Sites |
|---|---|---|
| 0 | destroy-all pickup (class A9h), debris-all pickup (AAh); attack with weapon 1 | loc_86B7, loc_870A; loc_5FEB (UpdatePlayerStateAttack) |
| 1 | player hurt by hazard sprites 1CAh/1CBh or classes A7h/A8h; boss part hits player; entering darkness class B5h | loc_8624, loc_864F, loc_8217, loc_876C |
| 2 | follower kills an object; level-9 script opcode FDh | loc_8C27, loc_6BAB |
| 3 | player bounces on a child; boosted bounce on the boss body | loc_8348, CheckPlayerBossContact |
| 4 | extra life (AEh); energy item (ADh, Energy < 3); bouncing item 33h..40h | loc_87E6, loc_84F6, loc_8582 |
| 5 | attack with weapon 0 | loc_5FEB |
| 6 | never triggered (length 0) | - |
| 7 | death bounce starts | PlayDeathBounce |
| 8 | weapon pickups (4 sites), alt-mode item, bonus letter, key item, general item, food, tally flight lands, boss takes a hit | loc_87AE/BC/CA/D8, loc_850A, loc_8524, loc_854F, loc_85B0, loc_85DA, loc_4E6F, loc_8104 |
| 9 | child hurts player | loc_838A |
| 10 | attack with weapon >= 2 | loc_5FEB |

Timing: SB: the mix at the next block completion picks the trigger up; that buffer is heard one
block later (latency 1-2 blocks, 20-40 ms; the very first output after a chain start is two
zero blocks). AdLib: the next sampler interrupt.

## 6. Sound Blaster pipeline (SbIrqHandler, StartSbBlock)

Double buffer A = ds:10C9, B = ds:1171 (168 bytes each; a third 168-byte buffer ds:1219 is a
DMA-page fallback). `SoundState` bit 0 = user sound on (F3), bit 1 = module ready/started.

- StartSbBlock: plays the current PlayBuffer (no swap, no tick, no mix): DMA ch1 + DSP 14h,
  168 bytes, single cycle. Called by ActivateResourceSlot's tail (if bit 0) and by F3 (on).
- At each block completion (SbIrqHandler): ack, `SbIrqCount++`; only if `(SoundState & 3) = 3`:
  swap Play/Mix, start the new PlayBuffer (mixed at the previous completion), TrackerTick
  (unless OptionBits 40h), mix the new MixBuffer. Otherwise the chain stops (no restart).
- Song change: bit 1 cleared before the load, so the in-flight block ends and the chain stops for
  the load's duration; the tail restarts it with the stale PlayBuffer, then the new song's first
  tick/mix happens at the next completion (zero/stale blocks first).
- F3 off: SoundState bit 0 cleared; the block in flight completes, no further block: **music and
  effect playback pause** (positions frozen), effect triggers still overwrite the voice. F3 on:
  StartSbBlock (stale buffer), then resume where paused. Each typematic make code toggles.
- Rates: 1e6/119 Hz, 168-byte blocks: 19.992 ms per block / tracker tick.

## 7. Music selection (ActivateResourceSlot, music part)

`ActivateResourceSlot(AX = slot)` (slot = index in the resource name table): reserves 80h
paragraphs for its duration; returns without effect if no SB, if the slot is already active
(ResourceFlags bit 01h), or in demo playback (`DemoPlayback = 1`); with OptionBits 40h it only runs
the restart tail (StartSbBlock if bit 0, set bit 1; no load, the active bit is never set, so every
call restarts the DMA block: device-dependent). Otherwise: mark the slot active (clear bit 01h on
every other unpinned slot), clear SoundState bit 1, page in the TRK, rebuild (section 2), reset
the song, restart output. A re-request of the playing song does nothing (music continues across
respawns of the same level).

| Slot | File | Requested by |
|---|---|---|
| 0 | PRES.TRK | levels 2, 3, 4 (level table) |
| 1 | CODE.TRK | RunCallbackMapScreen (MODE / ENTER CODE) |
| 2 | CARTE.TRK | ShowWorldMapScrollIn (world map) |
| 3 | PRESENTA.TRK | after the TITUS screen at start-up; LevelRestart with AX != 0 (front end) |
| 4 | GLACE.TRK | levels 6, 7, 15 |
| 9 | MINES.TRK | levels 0, 1, 13 |
| 10 | MYSTERY.TRK | level 8 |
| 13 | MONSTER.TRK | levels 5, 9; SetGaugeSprites when CX != 0 (boss / level-5 / level-9 gauges) |
| 14 | FINAL.TRK | level 14 |
| 15 | BRAVO.TRK | LevelTransitionStart after the iris (level completed) |
| 16 | KOOL.TRK | levels 10, 11, 12 |
| 17 | BOULA.TRK | GameOverPath |

The per-level table is `LevelMusicSlot[CurrentLevel]` = 09 09 00 00 00 0D 04 04 0A 0D 10 10 10 09
0E 04 (owned by LEVEL; read in LevelRestart `LevelStart`). A MONSTER activation inside a gameplay
frame loads from disk mid-frame (late frame, timing.md section 4); after a respawn the level's
own slot is requested again and the song reloads from order 0.

## 8. PC speaker path

`SpeakerTimerIsr` runs every PIT tick (72.83 Hz) when neither SB nor AdLib is active. Record
(10 bytes, 13 records at ds:1037, record = effect id; 11 and 12 never selected):
+0 current divisor, +2 start divisor, +4 count, +6 step (signed), +8 count reload. Each tick:
output divisor to PIT ch2, divisor -= step, count--; at 0: restore +0/+4 from +2/+8, pointer =
FFFFh, divisor 000Ah (119 kHz, inaudible). So `count - 1` tones of one tick each are audible
(the last one is overwritten in the same interrupt).

| Id | Start divisor (Hz) | Step | Ticks | Sweep |
|---|---|---|---|---|
| 0 | 1770h (199 Hz) | -100 | 8 | falling |
| 1, 9 | 1F40h (149 Hz) | +300 | 10 | rising |
| 2 | 03E8h (1193 Hz) | -300 | 18 | falling |
| 3 | 1F40h (149 Hz) | +100 | 8 | rising |
| 4 | 03E8h | +20 | 6 | rising |
| 5, 6 | 000Ah | +8 / -8 | 3 | ultrasonic (inaudible) |
| 7, 8, 10, 12 | 03E8h | +40 | 10 | rising |
| 11 | 03E8h | +20 | 10 | rising |

Quirk: a new trigger only moves the pointer: the interrupted record keeps its mutated divisor
and count, so it resumes mid-sweep the next time it is triggered; re-triggering a running effect
does not restart it. Gate: InitSoundDevices opens port 61h bits 0-1 with SoundState = 0; F3 then
sets/clears the gate from SoundState bit 0 (the first F3 sets bit 0 and leaves sound on). With
`/M` the gate starts closed and the first F3 opens it.

## 9. AdLib sample path

InitAdlibSampler programs OPL2 channel 0 so that register 40h (operator total level) acts as an
output level, sets PIT ch0 to 142 (8402.69 Hz) and installs SampleTimerIsr. Per interrupt (not
the 1-in-128 tick interrupts, not while a DOS call is active): if SoundState bit 0 and
SfxBytesLeft != 0: take the next raw SAMPLE byte, `(b xor 80h) >> 1` (0..127), translate through
the 128-byte attenuation table at ds:0F05 (63, 55, 50 ... 7: quieter for low values) and write it
to port 389h (register 40h). Effective rate 8402.69*127/128 = 8337 Hz. No music. The table
region ds:0F05..0FEE is a 234-byte descending curve (63 -> 1) of which only the first 128 bytes
are reachable (21 zero bytes follow up to SfxPlayPos).

## 10. Native model (no SB/DMA/PIC/OPL emulation)

- Audio state is private to the audio engine: no gameplay, render or screen rule reads tracker,
  mixer, effect progress or block counts (audit section 4, rechecked: the only non-audio reader
  of `SbIrqCount` is the original ESC shutdown wait).
- Inputs from the game: `sfx(id)` at the 27 sites, `song(slot)` with its load interval, F3
  on/off, configuration (/B). Each takes effect at the first block mix after it.
- Block clock: 19.992 ms (exactly 168 samples at 1e6/119 Hz) while the chain runs; per block:
  publish the previously mixed buffer, TrackerTick, mix the other buffer (section 6). The chain
  stops during song loads and while F3 is off.
- Reproduce the integer arithmetic of sections 3-4 exactly, including the aliasing of section 4,
  for byte-exact PCM. Resample from 8403.36 Hz (or a declared 8403 Hz) only after mixing.

## 11. Discrepancies

| Source | Claim / behaviour | Original |
|---|---|---|
| blues p2/sound.c | effects played at 8000 Hz | device rate 8403.36 Hz (SB): blues is 4.8 % lower in pitch and longer |
| blues mixer.c | music through libmodplug (standard MOD: tempo for Fxx >= 20h, arpeggio, portamento, vibrato, E commands, instrument-only cells keep position, stereo, interpolation) | only A/B/C/D/F; Fxx always speed (PRES F24h is overwritten by F06); instrument-only cells restart; mono 6-bit sum with the quirks of section 4 |
| blues | music and effects mixed as independent voices | an effect suppresses music channel 3 |
| pre2_port pre2/audio | "live backend's standard MOD sequencer" (pre2_port_survey) | same differences as blues |
| native/audio.c comment "BOULA's B80 jumps beyond the 128-byte order table" | static census of the decoded BOULA patterns found no Bxx cell (only D00, Cxx, Exx, F05/F06) | unresolved: see the ledger |
| build/audit/sound_dos.md 1.6 "pause hangs" | stale | c/player.c now polls (audio_native.md 3) |
| MODULE1 comment above PeriodTable "written at run time by loc_0425" | loc_0425 writes the module's pattern words, not the table | PeriodTable is constant |
