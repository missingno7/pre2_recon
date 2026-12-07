# Frontend and non-gameplay screens (specification)

Scope: everything between program start and the first gameplay frame, and every screen that
interrupts or ends gameplay (late-year credits, TITUS, PRESENT, front-end menu, MODE and ENTER
CODE, attract scene and demo, world map, CASTLE, game over, THEEND, intro picture, in-game credits).
Code entry hashing, input decoding, the demo log and the level-exit tally belong to other specs
(INPUT, PROG); they are referenced where the lifecycle depends on them.

Names are the proposed names of build/proposals/SC-FRONT.txt (the supervisor applies the renames;
`MapNodeTable`, `MapMarkerFrame*`, `GameOverAnimFrame`, `CosineTable` are new). C functions are in
c/screens.c, c/credits.c, c/startup.c, c/game.c, c/level.c.

## 0. Conventions

- Tick = one increment of `SlowTickCount` (the "BIOS tick" body of the timer ISR, every 4th hardware
  timer tick). Rate: PIT 72.83 Hz / 4 = **18.21 Hz (54.9 ms)** with Sound Blaster or no sound;
  65.65 / 4 = **16.41 Hz (60.9 ms)** in the AdLib-sample configuration (docs/timing.md). All tick
  thresholds below are given as ticks and as seconds at 18.21 Hz.
- Frame = one `PresentFrame` = 3 hardware timer ticks: 24.28 frames/s (21.88 AdLib). One frame
  therefore advances `SlowTickCount` by 3/4, not by 3 (pre2_port assumes 3, see ledger).
- Retrace waits (`WaitVerticalRetrace`, `WaitNextVerticalRetrace`) are VGA vertical retraces (70.09 Hz
  in modes 13h and 0Dh; mode 12h would be 59.94 Hz, but the 12h intro picture has no retrace-paced
  loop). They are screen-timed, independent of SlowTickCount.
- Video modes: 13h (320x200x256 chunky) for TITUS, PRESENT, MENU, CASTLE, THEEND; 0Dh (320x200x16
  planar) for credits, the map, MODE/ENTER CODE, the attract scene, game over and gameplay; 12h
  (640x480x16 planar) for the LEVELH/LEVELI picture. `SetLevelVideoMode` = mode 0Dh + the 16-entry
  DAC block `LevelPaletteTable[CurrentLevel]` + page setup (DisplayPage = 0, DrawPage = 2000h).
- Key flags are `KeyDownTable[scancode]` (ds:27F4 + scancode), set by the keyboard ISR while the key
  is held ("level", not edge). Named by scancode: `KeyDown1` = '1' (02h), `KeyDown2` = '2' (03h),
  `KeyDownW` = W (11h), `KeyDownE` = E (12h), `KeyDownEnter` = Enter (1Ch), `KeyDownCtrl` = Ctrl (1Dh),
  `KeyDownAlt` = Alt (38h), `KeyDownSpace` = Space (39h), `KeyDownF4` = F4 (3Eh), `KeyDownF2` = F2 (3Ch).
- "Button" (`InputFire`, set by `PollInputState`) = Enter | Space | KeyDownTable[74h] | KeyDownTable[57h]
  (live sampling, ds:2810/282D/2868/284B); in demo playback it comes from the recorded log instead.
- `WaitForButtonPressRelease`: poll until (`KeyDownF4` | `InputFire`) is nonzero (press), then until
  both are zero (release). Every poll goes through `PollInputState`, which in live mode also
  *records* into the demo log (section 9).
- Resource slots (ResourceNameAt order): 0 PRES.TRK, 1 CODE.TRK, 2 CARTE.TRK, 3 PRESENTA.TRK,
  4 GLACE.TRK, 5 MAP.SQZ, 6 MOTIF.SQZ, 7 UNION.SQZ, 8 MENU.SQZ, 9 MINES.TRK, 0Ah MYSTERY.TRK,
  0Bh GAMEOVER.SQZ, 0Ch MENU2.SQZ, 0Dh MONSTER.TRK, 0Eh FINAL.TRK, 0Fh BRAVO.TRK, 10h KOOL.TRK,
  11h BOULA.TRK. `.TRK` slots are music (`ActivateResourceSlot`: requires a detected Sound Blaster;
  returns at once when the slot is already active, when `DemoPlayback == 1` (demo), or in low-memory
  mode); `.SQZ` slots are pictures loaded with `PageInResource` at `NextFreeSegment`.
  Files loaded directly with `LoadSqzFile`: TITUS.SQZ, PRESENT.SQZ, CASTLE.SQZ, THEEND.SQZ,
  LEVELH.SQZ, LEVELI.SQZ, SPRITES.SQZ, KEYB.SQZ, ALLFONTS.SQZ, FRONT.SQZ.

## 1. Lifecycle state machine

```
ProgramEntry
  option parse, ReadClockYear, CPU/joystick/VGA probes, SetLevelVideoMode,
  KEYB.SQZ -> demo-log seed, ALLFONTS.SQZ -> font segment (FontSheetSegment)
  S1 LateYearCredits   (only if ClockYear >= 1996)
  InitSoundDevices
  S2 Titus
  ActivateResourceSlot(3)  [PRESENTA.TRK starts]
  S3 PresentTitle
  InitResourceMemory, FRONT.SQZ (unless /A), LoadSpriteSheet, SceneHeapBase = NextFreeSegment
  -> LevelRestart with AX = nonzero  ("fresh start")

LevelRestart(AX):
  NextFreeSegment = SceneHeapBase
  if AX != 0:                                  fresh start / return to menu
      FadeOutPaletteToBlack; SetLevelVideoMode
      Lives = 2; BonusLetterMask = 0; PlayerAttackPower = 14h; PlayerWeaponType = 0; SpecialItemMask = 0
      ActivateResourceSlot(3)                  [PRESENTA.TRK unless already active]
      S4 RunFrontEnd                           (sets CurrentLevel, ExpertFlag/ExpertMode, or demo)
  if 8 <= CurrentLevel < 0Ah and ExpertMode == 0:
      S10 Castle  (CASTLE.SQZ, button, then LevelRestart(AX = 1))        [no map, no level]
  if CurrentLevel < 0Ah: SetLevelVideoMode; S9 WorldMapScrollIn
  ActivateResourceSlot(LevelMusicSlot[CurrentLevel])   [level music; no-op in demo]
  if CurrentLevel < 0Ah: SetLevelVideoMode
  clear render slots, LoadLevel, SetLevelPalette, ... -> MainFrameLoop (gameplay)

MainFrameLoop -> UpdateLevelState returns CF=1:
  AX = 0  new level / warp          -> LevelRestart (no front end)
  AX = 1  game over, ending, demo end -> LevelRestart (front end)
     game over / demo end:  [PlayDeathBounce]  TryShowIntroKeyed  ActivateResourceSlot(11h)
                            S14 GameOver  CurrentLevel = 0, score = 0, ExtraLifeBlocks = 0
     ending (EndSignal = FFh): S15 Ending (THEEND + dated intro picture)
```

### 1.1 Screen table

Ticks: seconds at 18.21 Hz. "Input" = what ends the screen. "Next" = control transfer.

| # | Screen | Condition | Assets | Music | Palette/fade | Exits on | Next |
|---|---|---|---|---|---|---|---|
| S1 | Late-year credits | `ClockYear >= 1996` (07CCh); else returns at once | no file; text ds:28CAh..291Bh; font ALLFONTS (`FontSheetSegment`) | none (before sound init) | 16-entry DAC block ds:287Eh set only when `OptionVByte == 5`; no fade | button press then release (`WaitForButtonPressRelease`); no timer | `ClearDisplayPage`, return to ProgramEntry |
| S2 | TITUS | always | TITUS.SQZ (mode 13h) | none | fade-in of 16 entries (<= 32 passes x 1 retrace), hold 70 retraces (~1.0 s), `FadeOutPaletteToBlack` (only if fades on and `OptionVByte == 5`) | timer only (not skippable) | S3 |
| S3 | PRESENT | always | PRESENT.SQZ (palette 0..2FFh, background, 320x93 logo strip at 10300h) | PRESENTA.TRK (slot 3) activated just before | fade-in of 255 entries, logo strip copied over the top 93 rows, then palette morph (section 3.2) | not skippable; ends when the morph ends | `InitResourceMemory`, LevelRestart (fresh) |
| S4 | Front end (menu) | LevelRestart with AX != 0 | slot 8 MENU.SQZ (mode 13h, shown with a 160-entry fade) | PRESENTA.TRK | fade-in 160 entries; `FadeOutPaletteToBlack` before leaving | see 3.3 | S5 / S6 / S7 |
| S5 | MODE select | '1' held, or Space/Enter held, at the menu | slot 6 MOTIF.SQZ (scrolling pattern), ALLFONTS map font; strings MODE, BEGINNER, " EXPERT " | CODE.TRK (slot 1) | DAC block ds:B118h; fade-out at exit | Space or Enter held (checked once per frame, no release wait) | level start with CurrentLevel = 0 |
| S6 | ENTER CODE | '2' held at the menu | same as S5; strings ENTER CODE, `[[[[` boxes | CODE.TRK | same | accepted code, or cancel (Space/Enter) | level start with the code's level, or back to S4 (cancel) |
| S7 | Attract scene + demo | menu idle: `SlowTickCount >= 10Eh` (270 ticks = 14.8 s) since the menu appeared | slot 0Ch MENU2.SQZ (planar picture + 16-colour palette), sprites | PRESENTA.TRK continues; every `ActivateResourceSlot` is a no-op while `DemoPlayback == 1` | fade-out of the menu, fade-in of MENU2 (entries >= 16 black), fade-out after the scene | scene: runs to completion (about 120 frames); demo: any key (LastScanCode != 0), log end marker 55AAh, or death | scene then demo level, then S14 path (silent) then S4 again |
| S9 | World map scroll-in | `CurrentLevel < 0Ah` (after the castle test); also in demo | slot 5 MAP.SQZ (640x200, 4 planes x 16000 B), marker sprite frame 457, DAC ds:B0E8h | CARTE.TRK (slot 2) (no-op in demo) | video blanked during setup; scroll; `FadeOutPaletteToBlack` | button (`InputFire`) during the scroll or the hold; otherwise 632 frames of scroll + 70 retraces hold | level load |
| S10 | CASTLE | `8 <= CurrentLevel < 0Ah` and `ExpertMode == 0` (beginner) | CASTLE.SQZ (mode 13h) | unchanged | fade-in 256 entries (fades on) | button press then release | `LevelRestart(AX=1)` -> fade-out, S4 |
| S14 | Game over | life lost with Lives = 0, F2, demo end/abort | slot 0Bh GAMEOVER.SQZ (4 x 8000 B planes), sprites, DAC ds:AFE8h | BOULA.TRK (slot 11h) | `FadeOutPaletteToBlack` at the end | button, or `SlowTickCount >= 276h` (630 ticks = 34.6 s) | `LevelRestart(AX=1)` -> S4 |
| S15 | Ending | `EndSignal == FFh` (player leaves level 0Eh) | THEEND.SQZ (mode 13h); then dated intro picture | unchanged (FINAL.TRK) | fade-in 16 entries, fade-out | button (THEEND), then button (intro picture) | `LevelRestart(AX=1)` -> S4 |
| S16 | Intro picture (dated) | in S15 only, if `ClockYear >= 1994` (07CAh) | LEVELH.SQZ planes 0,1 + LEVELI.SQZ planes 2,3 (640x415) | unchanged | grey ramp DAC 0..15 | button press then release | `SetLevelVideoMode` |
| S17 | Intro picture (keyed) | game-over path, Ctrl+Alt+E held and no other key held; no year test | same as S16 | unchanged | same | same | same |
| S18 | In-game credits | Ctrl+Alt+W held, no other key held (checked each frame by `UpdatePlayer`) | text ds:2930h..29E4h; font ALLFONTS | unchanged | DAC ds:287Eh | button press then release | `ClearDisplayPage`, `SetLevelPalette`, gameplay resumes |
| - | Timed credits (`ShowCreditsTimed`) | **dead code**: no caller in the binary | - | - | - | button or 360 ticks (19.8 s), then sets `SlowTickCount = 870h` | - |

(S8 is the demo's gameplay; S11-S13 are level start, exit and death handled by the gameplay specs.)

## 2. Start-up screens

### 2.1 Clock year (ReadClockYear)
`INT 1Ah AH=4` (BIOS RTC date); `CH:CL` = century:year in BCD. The four BCD digits are decoded to
a binary number with an 8-bit accumulate (`AL += digit`), so a carry out of AL is lost. The result
replaces `ClockYear` only when the clock answered and the decoded value is `< 2067` (813h). Default
`ClockYear = 1980`. Quirk: years 2048 and 2049 decode to 1792 and 1793 (below every gate). Consumers:
`ShowLateYearCredits` (`>= 1996`), `ShowIntroPicture` (`>= 1994`). A reimplementation takes the host
year and applies the same two thresholds (the thresholds are year numbers, not ages).

### 2.2 Late-year credits (ShowLateYearCredits; c/credits.c)
Runs after ALLFONTS is loaded and before `InitSoundDevices`. If `ClockYear < 1996` it returns without
drawing. Otherwise: clear the display page, set the 16-entry DAC block ds:287Eh (if `OptionVByte == 5`),
print six lines with `PrintAsciiz` (cell = 8x12 px, cursor = `TextRowOffset + TextByteColumn` bytes, 40
bytes per row), then `WaitForButtonPressRelease`, then clear again.

| Row offset (bytes) | Column | Text |
|---|---|---|
| 960h | 5 | `YEAAA > > >` |
| 960h + 1E0h | 0 | `MY GAME IS STILL WORKING IN ` + year (`PrintDecimalWord`, 5 digit positions, leading zeros as spaces) + ` <<` |
| 1680h | 1 | `PROGRAMMED IN 1992 ON AT >286 12MHZ>` |
| 1680h + 1E0h | 3 | `> > > ENJOY OLDIES<<` |

Row offset 1E0h = 12 pixel rows (12 x 40 bytes). Font: ALLFONTS glyphs, 48 bytes each (12 rows x 4 planes,
8 px wide), index `char - 30h`, minus 2 when above 9. So `<`,`=`,`>`,`?`,`@` map to glyph 10..14
(punctuation glyphs; ':' and ';' alias '8' and '9'), 'A'..'Z' = 15..40; a space clears the cell.
Not gated by any option. The wait polls `PollInputState` (see section 9).

### 2.3 TITUS (ShowTitusScreen; c/screens.c)
`LoadSqzFile(TITUS.SQZ)`; `ShowMode13PictureFadeIn(16)`; wait 70 vertical retraces; `FadeOutPaletteToBlack`.
No input is read. With `/F` (fades off) the picture is written without a fade and the fade-out is skipped
(the next mode set clears it).

### 2.4 PRESENT (ShowPresentTitle)
Asset layout after decompression: `0..2FFh` 256 x RGB (6-bit), `300h..FA00h+300h` 320x200 background,
`10300h..` 320x93 logo strip (29760 bytes). Steps: (1) `ShowMode13PictureFadeIn(255)`; (2) copy the
logo strip over the top 93 rows of VRAM (the visible image switches to the logo with the already-faded
palette); (3) read the 768 DAC bytes back into a work buffer; (4) morph toward the 768-byte target
palette at ds:ACE7h: every pass, each component moves 2 toward the target, or snaps when the difference is
exactly 1 (counted); a vertical-retrace wait occurs after every 82 component writes (counter continuous
across passes). The loop repeats while the pass snapped at least one component. **Quirk**: it ends after
the first pass without a snap, not when the palette equals the target; components whose difference was even
may not have arrived. The DAC is left in whatever state the last pass produced. No input is read.

### 2.5 Fade routines (ShowMode13PictureFadeIn, ShowPlanarPicture, FadeOutPaletteToBlack)
- `ShowMode13PictureFadeIn(count)`: stores `FadeEntryCount = count`; mode 13h; black DAC; copy 64000 bytes of
  the picture at `LevelSegment + 30h` paragraphs; enable video. If `OptionBits` bit 0 (fades) is set: passes over
  entries `0..count-1`; each component with value <= 3Dh and below its target moves +2 (`count = 0FFh` leaves
  entry 255 untouched); a retrace wait at the start of every 32 entries (including entry 0); passes repeat
  until none moved. A component at 3Eh whose target is 3Fh never moves. With fades off the first 160 entries
  (480 bytes) are written at once and `count` is ignored (quirk: PRESENT/CASTLE then have only 160 entries).
- `ShowPlanarPicture`: mode 0Dh; DAC cleared; four planes (map masks 1,2,4,8) of 8000 bytes copied from the
  segment; the 16-colour palette sits at offset 7D00h; offsets 7D30h..7FFFh are zeroed; then the same fade
  code runs with the **stale** `FadeEntryCount` (A0h from the menu), so entries 16..159 fade toward zero.
- `FadeOutPaletteToBlack`: returns at once unless `OptionBits & 1` and `OptionVByte == 5`. Else passes over
  entries `0..FadeEntryCount-1` (the count left by the last picture fade: 10h after TITUS/THEEND, 0A0h
  after MENU, 0FFh after PRESENT/CASTLE), each component -4 saturating at 0, retrace wait every 32 entries;
  repeat while (red read at the start of an entry | new red/green/blue) is nonzero, so one extra pass runs
  after the last nonzero value. The count is *not* the number of colours of the screen being faded.

## 3. Front end (RunFrontEnd; c/screens.c RunFrontEnd, front_end_loop)

### 3.1 State
`DemoPlayback` (demo flag) = 0, `InputLogCursor` (log cursor) = 0, `DemoInputValue/287D` (run-length decode state) = 0 are
reset on **every** entry. Then: `PageInResource(8)` into `LevelSegment`, `ShowMode13PictureFadeIn(0A0h)`,
`SlowTickCount = SlowTickCountHigh = 0`.

### 3.2 Wait loop (loc_8E7B)
No `PollInputState`; the loop busy-reads key flags and `SlowTickCount`:

1. `KeyDown['1']` or (Space | Enter) -> **MODE request**: `CurrentLevel = 0`, `SetLevelVideoMode`,
   `RunCallbackMapScreen(UpdateModeSelectFrame)`, `CurrentLevel = 0`, then the exit tail.
2. else `KeyDown['2']` -> **ENTER CODE**: `CurrentLevel = 0`, `SetLevelVideoMode`, `CurrentLevel = 0FFh`,
   `RunCallbackMapScreen(UpdateCodeEntryFrame)`; if `CurrentLevel` is negative afterwards (cancelled) the
   whole routine restarts from the top (picture reloaded, timer zeroed); else the exit tail.
3. else if `SlowTickCount >= 10Eh` (270 ticks, 14.8 s; 16.4 s AdLib): **attract** (3.4).
Joystick buttons do **not** leave the menu (only keyboard flags are read). Keys held from the previous
screen are honoured immediately (levels, not edges). Esc quits the process (keyboard ISR).

### 3.3 Exit tail (loc_8EFD) - normal start
1. `DATA[003Fh..083Eh]` (the 2048-byte demo log) is filled with 55AAh words; then `DATA[083Eh] =
   CurrentLevel`, `DATA[083Dh] = ExpertFlag`; `ExpertMode = ExpertFlag` (the flag the game reads).
2. if `CpuClass >= 3`: `VScrollDirtyStepPtr = 78C6h` (camera table pointer, **only on this path**, never on the
   attract path; ledger "For other owners").
3. `FadeOutPaletteToBlack`; return into `LevelRestart`.
The 55AAh fill erases the previous demo recording: live play then re-records from the start of the log
(section 9), so the next attract demo replays the player's own last session.

### 3.4 Attract path (idle timeout)
`FadeOutPaletteToBlack`; `PageInResource(0Ch)` -> `ShowPlanarPicture` (MENU2.SQZ, the "PREHISTORIK 2" jungle
title, 16 colours); `RunLevelIntroScene` (3.5); `FadeOutPaletteToBlack`; `DemoPlayback = 1` (demo playback);
`CurrentLevel = DATA[083Eh]`; `ExpertMode = DATA[083Dh]`; return to `LevelRestart`, which runs the normal
level start (map scroll-in, LoadLevel...) except that every `ActivateResourceSlot` returns at once, so the demo
plays with PRESENTA.TRK. The shipped seed (KEYB.SQZ) has level 0, expert = 1. The demo ends when
`PollInputState` raises `EndSignal = 1` (any `LastScanCode != 0`, or the 55AAh marker) or the player dies;
`UpdateLevelState` then plays `PlayDeathBounce` (60 frames, sound 7), `TryShowIntroKeyed`, resets
`CurrentLevel = 0`, score = 0, `ExtraLifeBlocks = 0`, and returns `AX = 1` to `LevelRestart` (front end;
`RunGameOverScreen` returns at once while `DemoPlayback != 0`).

### 3.5 Intro scene (RunLevelIntroScene) - only used by the attract path
There is no per-level intro scene. Sequence (all frames: restore backdrop, `DrawSpriteObjects`, `PresentFrame`):
- Save the whole 320x200 picture (1F40h bytes of each plane, latch copy) from VRAM page 0 to offset 3F40h;
  `FadeOutActive = 0, FadeInActive = 1, PaletteFadeStep = 0, FineScroll = 0, CameraCol/Row = 0`;
  player: `PlayerX = 0, PlayerY = 0A9h`, anim script 7BA7h; chaser record (render slot 2): X = 30h, Y = 0A9h,
  script 0AB4Bh, `facing = 0`.
- Phase 1 (loop while the player's frame word has bit 2000h "drawn" set, i.e. until the player is culled off the
  right edge): `AdvancePlayerAnim`, `StepSpriteAnimation(slot 2)`; `PlayerX += 5`; chaser X += 5, or += 4 on
  every 4th frame.
- Phase 2: chaser `facing = FFFFh`; slot 2 copied over slots 3..9 (overlapping forward `movsw`, so the same
  record repeated); slots 2, 3, 4 get X = PlayerX + 1Eh*k, Y = PlayerY - 3k (k = 1..3). Loop: `AdvancePlayerAnim`;
  each of the three: X -= 5, animation step, bounce (`vy += 8`, `y += vy >> 4`; `vy = -vy` when `y > 0A9h`);
  `PlayerX -= 7` until `PlayerX` is negative. About 120 frames in total (about 5 s).
Frames drawn are sprite id `(script & 1Fh) + 138h` (bit 80h of the facing byte -> mirror).

## 4. MODE and ENTER CODE screens (RunCallbackMapScreen)

`RunCallbackMapScreen(callback)`: `FrameCallback = callback`; `ActivateResourceSlot(1)` (CODE.TRK); video blanked;
`PageInResource(6)` (MOTIF.SQZ). The first two 8000-byte planes are copied to VRAM planes 0 and 1 (the
background pattern uses colour bits 0..1 only; text uses bits 2..3). The font tables are then built into the
same segment: for each of 8 pixel phases, `0560h` words of ALLFONTS from offset 1FE0h are byte-swapped, shifted
right by the phase, and written as 3 bytes (word + spilled bits); `30h` zero words (a blank glyph, index 2Bh)
follow. A phase block is `1080h` bytes, a glyph record `60h` bytes (43 glyphs + blank). Scroll variables zero,
`TextAdvance = 4`, `WavePhase = 2`, `ScreenFirstFrame = 1`, DAC block ds:B118h, CRTC regs 11h/17h/01h =
24h/E2h/26h (visible width 39 byte columns = 312 px).

Per frame (retrace paced, about 70 Hz; until `ScreenExitRequested != 0`): CRTC start = `(MapScrollY*40 + MapScrollX/8) & 1FFFh`; wait for
retrace start; pel pan = `MapScrollX & 7` (skipped on the first frame); **callback**; then copy one new
byte column when bit 3 of `MapScrollX` changed and `(MapScrollY - PrevMapScrollY)` rows (41 bytes per row)
inside VRAM so the pattern keeps scrolling. Exit: `FadeOutPaletteToBlack` (FadeEntryCount of the menu).

`AdvanceMapFrame` (called first by both callbacks): `PrevMapScrollX = MapScrollX; MapScrollX -= 4` (pattern moves
left 4 px per retrace frame; the pan alternates 4, 0); `WavePhase += 1`; if `CpuClass != 0`: `PrevMapScrollY = MapScrollY;
MapScrollY += SineTable[WavePhase] >> 4` (arithmetic shift, signed byte table, so -4..+4 rows per frame,
period 256 frames = 3.7 s; the old comment "values 0..23" is wrong); `TextFontBank = (old MapScrollX & 7) * 1080h`.
Returns `BP = 1FFFh`, which the loop relies on (quirk).

`UpdateModeSelectFrame`: draws `MODE` (`TextAdvance` 4, origin 0C38h) and the current choice
(`BEGINNER` at B185h / ` EXPERT ` at B18Eh, advance 3, origin 1185h) with `DrawFontString`. Input: if a
make code is present (bit 7 clear): Space/Enter held -> `ScreenExitRequested++` (scan code left in place);
else `LastScanCode = 0` and codes 48h/4Bh/4Dh/50h (arrows up/left/right/down) toggle `ExpertFlag`.
`ExpertFlag` persists across visits (initial 0 = beginner) and is copied to `ExpertMode` at the exit tail. The
MODE screen always starts level 0 (`CurrentLevel = 0`). Because Space/Enter are levels, a key still held when
the screen opens ends it after one frame with the previous `ExpertFlag`.

`UpdateCodeEntryFrame` (INPUT/PROG owns the hash): draws `ENTER CODE` (advance 3, origin 0AF2h) and the four
boxes `[[[[` / digits (advance 4, origin 12C9h). Accepted: `CurrentLevel = index mod 10`, `ExpertFlag =
index >= 10` (index 0..12h, or the cheat path); wrong code: red hold of 8Ch frames (140), boxes reset; cancel:
Space/Enter while typing (`CurrentLevel` stays 0FFh -> menu restarts).

`DrawFontString(BX)`: string until the first byte below `'0'` other than space (NUL, `-`...). Glyph index:
space = 2Bh (blank), `'0'..'9'` = 0..9, other characters = `char - '0' - 7` (so `'A'` = 10 ... `'Z'` = 35,
`'['` = 36 = the empty input box; characters between `'9'` and `'A'` alias). Per glyph: `cursor += TextAdvance`
first (so the first glyph is drawn one advance right of the stored origin); erase 3 bytes x 12 rows in map
planes 2,3 at the previous frame's origin; draw 3 bytes x 12 rows in plane 2 then plane 3 from the shifted glyph
bank `phase*1080h + index*60h + 6` (plane 3 data at +36 + 12 bytes). Row pitch 40, addresses masked with 1FFFh
per row. The glyph is 16x16 px, 2 bitplanes in the source (rows 2..13 are drawn); inferred from the table
construction, consistent arithmetic, not independently confirmed (assets: HW).

## 5. World map scroll-in (ShowWorldMapScrollIn; c/screens.c)

Called at LevelRestart for `CurrentLevel < 0Ah` (0..9) only, after the castle test; **not** for 0Ah..0Fh (bonus
rooms 0Ah..0Ch, continuations 0Dh/0Fh, final level 0Eh: no map, and the two `SetLevelVideoMode` calls around the
level music are skipped too, so the previous video state persists). It appears on every entry into a stage 0..9
through LevelRestart: game start (MODE or code), the level after an exit (including the stage reached after a
bonus room or a continuation level), and the demo. A checkpoint respawn does not pass through LevelRestart, so
there is no map then. Warping *into* a bonus room (0Ah..0Ch) shows no map.

### 5.1 Node table `MapNodeTable` (ds:B148, 10 x (x, y) words, indexed by `CurrentLevel`, pixels)

| Level | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|---|---|---|
| x | 5 | 81 | 120 | 152 | 233 | 329 | 425 | 532 | 606 | 606 |
| y | 85 | 95 | 127 | 147 | 138 | 113 | 106 | 178 | 108 | 80 |

Machine-readable: `[[5,85],[81,95],[120,127],[152,147],[233,138],[329,113],[425,106],[532,178],[606,108],[606,80]]`.
There is no bounds check; the caller guarantees `CurrentLevel < 10`.

### 5.2 Marker
The marker is sprite frame **457** of the sprite sheet (the three words `MapMarkerFrameOffset`/`MapMarkerFrameSegment`/`MapMarkerFrameSize`
are the entries of `FrameDataOffsets`, `FrameDataSegments` and `FrameWidths/Heights` for frame 457): 40 x 34 px
(5 bytes x 34 rows). Layout: block 0 = mask plane (1 = opaque), blocks 1..4 = colour planes 0..3, each 5x34
bytes. Stamp position: byte column `x / 8` (x truncated to a multiple of 8), row `(y - 20h) & FFh`, so the
sprite's top-left is `(x & ~7, y - 32)`; the bottom edge is at most 178 - 32 + 34 = 180 and the right edge
`606/8 + 5 = 80` fits exactly. For each byte: all four map planes `&= ~mask`, then `|= colour plane`. Frames 458
and 459 are particle sprites (1CAh and 1CBh, MODULE3 particle emitters), not map markers.

### 5.3 Algorithm
1. Blank video; `ActivateResourceSlot(2)` (CARTE.TRK); `PageInResource(5)`: MAP.SQZ = 4 planes x 16000 bytes
   (80 bytes x 200 rows per plane, plane stride 3E80h) at `NextFreeSegment`.
2. Stamp the marker into the map buffer (5.2).
3. `MapScrollX = 8`, `MapScrollY = 0`; DAC 0..15 from ds:B0E8h; enable video; CRTC regs as section 4.
4. Per frame (paced by `WaitNextVerticalRetrace`, about 70 Hz; the scroll takes about 9 s): CRTC start = `MapScrollX / 8`
   (masked 1FFFh, `MapScrollY` = 0), after retrace set pel pan = `MapScrollX & 7`; then, **if the old
   `MapScrollX` is a multiple of 8**, copy byte column `MapScrollX/8 - 1` (200 rows, source stride 50h, dest
   stride 28h, dest address masked with 1FFFh at every row) of all four planes into VRAM; `MapScrollX += 1`.
   Loop while `MapScrollX < 280h` (640) and `InputFire == 0`. That is 632 frames.
5. Hold: 70 iterations of (retrace wait, `PollInputState`) unless `InputFire` is set (about 1 s).
6. `FadeOutPaletteToBlack`; `LastScanCode = 0`; `EndSignal = 0` (swallows a key pressed during the map, also
   in demo playback; the scroll itself is only skipped by `InputFire`).
Semantics of the picture: the 640-px map slides left at 1 px/frame through a 312-px window; the newest column
enters at the right edge each 8 px. The map is written into a 40-byte-pitch ring, so column `c >= 40` of row `r`
lands on linear address `r*40 + c`, which the window reads as column `c - 40` of row `r + 1` once the start
address passes it. Result (ring and column copy simulated, 0 mismatches at X = 200, 400, 639; evidence/W2-MAP.md):
at `MapScrollX = X` window pixel (p, r) shows map pixel (X - 320 + p, r + 1), i.e. map columns `[X - 320, X - 9]`
displaced up by one scanline (map row 0 never shown, window row 199 unwritten); the last displayed frame is
X = 639 (X is shown, then incremented, then tested against 640), showing map columns 319..630; columns 631..639
are never visible, and the left half of the map is visible only while scrolling. Image layout and palette:
assets.md "World map (MAP.SQZ)". pre2_port's `build_carte_page` (byte-exact against the VM per its docs) agrees with the 312-px
aperture note.
Input recorded: because `PollInputState` runs here in live mode, the scroll-in is part of the demo log (a button
pressed during it is recorded and skips the rest of the scroll on replay).

## 6. CASTLE (LevelRestart)

Condition: `8 <= CurrentLevel < 0Ah` and `ExpertMode == 0` (beginner). Reached when a beginner exits level 7
(`CurrentLevel++` -> 8), or enters a beginner code for stage 8/9. Sequence: `LoadSqzFile(CASTLE.SQZ)` ->
`LevelSegment`; `ShowMode13PictureFadeIn(0FFh)`; `WaitForButtonPressRelease`; `AX = 1`; jump to `LevelRestart`:
fade-out (entries `FFh`), `SetLevelVideoMode`, `Lives = 2`, `BonusLetterMask = 0`, `PlayerAttackPower = 14h`,
`PlayerWeaponType = 0`, `SpecialItemMask = 0`, slot 3, `RunFrontEnd`. **Quirk**: the score (`ScoreLow/High`,
`ExtraLifeBlocks`) is *not* cleared on this path nor on the ending path (only `GameOverPath` clears them), and
`CurrentLevel` stays 8/9 until the menu sets it. The beginner game therefore has 8 levels (0..7) and expert 10.
No music change (the level's music keeps playing under the picture).

## 7. Game over (RunGameOverScreen, UpdateGameOverSprites, CopyBackdropStrip)

Entry: `GameOverPath`: `TryShowIntroKeyed` (Ctrl+Alt+E easter egg, section 8), `ActivateResourceSlot(11h)` (BOULA.TRK),
`RunGameOverScreen`. Returns at once (no fade) while `DemoPlayback != 0` (demo). Afterwards (GameOverPath):
`PlayerFrameWord = 0Dh`, `CurrentLevel = 0`, score = 0, `ExtraLifeBlocks = 0`, `ResetItemTally`, `AX = 1, CF = 1` -> front end.

### 7.1 Setup
`CameraCol = CameraRow = ShakeRows = FineScroll = 0`. `PageInResource(0Bh)`: GAMEOVER.SQZ = 4 planes x 8000 bytes
(320x200). VRAM (planar offsets, all four planes in parallel): 8000 bytes of zeros are written at 3F40h..5E7Fh,
then each plane is copied to **5E80h**..7DBFh (the destination register is not reset after the clear - quirk; the
picture therefore sits 200 rows below the black block, not at 3F40h). DAC 0..15 from ds:AFE8h (hex
`000000 382820 281810 201008 04001C 280008 000410 383008 001400 002000 083008 342014 001024 142024 20282C
383838`, 6-bit). All 116 render slots get `frame = FFFFh` (inactive). `SlowTickCount = 0`.

### 7.2 Records (render slots, 18 bytes, RS_* in RECORDS.INC; slot n at 4F0Ah + 12h*n)
| Slots | Role | Init |
|---|---|---|
| 1..8 | the letters G A M E O V E R (string at ds:B018h) | X = 2Ch + 18h*i, plus 30h after the 4th (G 44, A 68, M 92, E 116, O 188, V 212, E 236, R 260); Y = 0E0h; frame = `ASCII + 0B0h`; velocity (+0Eh) = `NextWindRandom & 7`, first four forced to 1 if 0, last four may be 0 |
| 11, 12 (4FD0h, 4FE2h) | "front" copies of the orbiting creatures | cleared each frame, filled by the depth rule below |
| 19..22 (5060h..) | four static decor records: (X, Y, frame) = (150, 309, 64h), (151, 264, 1C4h), (150, 289, 68h), (150, 281, 62h) | slot 21's frame is `GameOverAnimFrame` (GameOverAnimFrame) |
| 31..33 (5138h, 514Ah, 515Ch) | three orbiting creatures | phase (+8) = 0, 55h, 0AAh; path pointer (+0Ch) = B020h, B032h, B054h |

Y is the bottom edge of the sprite in picture coordinates; `FineScroll` is subtracted by `DrawSpriteObjects`
(it adds `FineScroll` to the camera row), so everything scrolls up with the picture.

### 7.3 Per-frame update (UpdateGameOverSprites)
1. `FineScroll += 1` until it reaches 0B9h (185): 185 frames (7.6 s) bring the picture up.
2. If `SpritePassCounter & 3 == 0` (every 4th rendered frame): `GameOverAnimFrame = ((f & 1FFFh) + 1)`, wrapping to
   68h at 6Eh: frames 68h..6Dh (6 frames, 24 render frames per cycle).
3. Letters (8 records, in slot order): `v = v + 1; if (signed low byte) v >= 8: v = 1 - v` (so 8 becomes -7);
   `Y += v` (the new v). The velocity cycles through -7..+7 (period 15), a hop of 28 px; only the starting phase differs.
4. Creatures (3 records): `slot[n - 164h].frame = FFFFh` (the archive slots 11, 12, 13 are cleared);
   `X = 150 + ((SineTable[phase] * 41h) >> 6)` (signed, arithmetic: range 85..215);
   `dy = (CosineTable[phase] * 0Ah) >> 6` (range -10..+9); `Y = 309 + dy`; record +6 = dy;
   `phase += 2` (period 128 frames); frame = path script word + 138h (script: `>= 0` frame number; negative =
   relative byte jump back; one script word consumed per frame) with bit 15 (mirror) = sign of dy.
   Paths (script word lists, frame = word + 138h): B020h `1,1,2,2,3,3,2,2` then back 16 bytes (frames 139h..13Bh);
   B032h `26h x4, 25h x4, 27h x4, 25h x4` then back 32 bytes (frames 15Eh, 15Dh, 15Fh, 15Dh);
   B054h `81h x3, 82h x3, 83h x3` then back 18 bytes (frames 1B9h..1BBh).
5. Depth sort: the three records are bubble-sorted into **strictly decreasing Y** (slot 31 has the largest Y).
   Loop: for pairs (31,32), (32,33): if `next.Y >= current.Y` (signed, `jl` fails) swap the 18-byte records and
   restart. Equal Y would loop forever; with the shipped tables it cannot occur: simulated over all 128 phases of
   the three creatures (offsets 0, 85, 170) the three Y values are never equal.
6. Archive rule: for the first two records of the sorted list, if `Y >= 135h` (309; i.e. `dy >= 0`, the creature is
   in the front half of its orbit; at most two of three can be) the record is copied to 4FD0h (first) / 4FE2h
   (second) and the original is hidden (`frame = FFFFh`). Because `DrawSpriteObjects` draws from the highest
   address down, back creatures (slots 31..33) are drawn **before** the decor (19..22), front copies (11, 12)
   **after** it, letters (1..8) last. Result: creatures orbit around the decor, passing behind and in front.

### 7.4 Frame loop and exit
Each frame: `UpdateGameOverSprites`, `CopyBackdropStrip` (copy 1B80h = 7040 bytes (176 rows x 40) inside VRAM, all
planes, latch copy, from `3F40h + 40*FineScroll` to `DrawPage`), `DrawSpriteObjects`, `PresentFrame`
(3 ticks), `PollInputState`, `WaitNextVerticalRetrace`. Exit after the frame when `SlowTickCount >= 276h` (630
ticks = 34.6 s, about 840 frames) **or** `InputFire != 0`. There is no release wait: a button held from play ends
the screen after the first frame. Then `FadeOutPaletteToBlack`. Backdrop at the end of the scroll (`FineScroll` =
185): the strip shows 15 black rows then picture rows 0..160 (the visible 176 rows; the remaining 24 display rows
belong to the status bar area and keep their old content).

## 8. Ending and intro pictures

`ShowEndingPicture` (called by `UpdateLevelState` when `EndSignal == 0FFh`, only when the player leaves level 0Eh):
`SetLevelVideoMode`; `NextFreeSegment = SceneHeapBase`; `LoadSqzFile(THEEND.SQZ)`; `ShowMode13PictureFadeIn(10h)`;
`WaitForButtonPressRelease`; `FadeOutPaletteToBlack`; `ShowIntroPicture` (returns CF = 1 and does nothing when
`ClockYear < 1994`); returns `AX = 1, CF = 1`. `CurrentLevel` and the score are not reset.

`ShowIntroBody` (also called by `TryShowIntroKeyed`): `NextFreeSegment = SceneHeapBase`; load LEVELI.SQZ (result
discarded: `NextFreeSegment` is reset to the load segment, so the next load overwrites it); mode 12h; attribute
palette = identity 0..15, overscan 0; DAC 0..15 = grey ramp `v = 0, 4, ..., 60` (R = G = B); load LEVELH.SQZ ->
planes 0 (map mask 1) and 1 (mask 2); load LEVELI.SQZ -> planes 2 (mask 4) and 3 (mask 8); each plane 33200 bytes
(80 x 415) at A000:0 (consecutive 81Bh-paragraph blocks); `WaitForButtonPressRelease`; `SetLevelVideoMode`. The
image is a 640x415, 16-level grey picture (credits "photo"). `TryShowIntroKeyed`: shown when Ctrl, Alt and E are
held and every other key in 01h..7Eh is up (E exempted together with Ctrl and Alt); called on the game-over path
before the game-over screen.

`TryShowCredits` (S18): per frame in `UpdatePlayer`; gate = Ctrl & Alt & W held and no other key in 01h..7Eh
(W, Ctrl, Alt exempted). It saves all registers, draws `ShowCreditsScreen` (no DAC fade; the screen is drawn on the
cleared display page with the startup palette), waits for button press+release, clears the page, restores the
level palette and returns CF = 0. Works in gameplay frames only (and in demo playback, where any key already
aborts the demo). Credits text (rows in bytes, `column`): `CODER> DESIGNER AND ARTIST DIRECTOR>` (140h, 1), `ERIC ZMIRO`
(+230h, 0Eh), `>MAIN GRAPHICS AND BACKGROUND>` (+460h, 4), `FRANCIS FOURNIER` (+230h, 0Bh), `>MONSTERS AND HEROS>` (+460h, 9),
`LYES  BELAIDOUNI` (+230h, 0Bh), `THANKS TO` (1770h, 0Fh), `CRISTELLE> GIL ESPECHE AND CORINNE>` (1A40h, 2),
`SEBASTIEN BECHET AND OLIVIER AKA DELTA>` (+1E0h, 0). `ShowCreditsTimed` (dead) = `SetLevelVideoMode` +
`ShowCreditsScreen` + wait for button or `SlowTickCount >= 168h`, then `SlowTickCount = 870h`; unreachable.

## 9. Demo log interaction (reference; owner INPUT)

- Log: bytes `DATA[003Fh..083Ch]` as (value, count) run-length pairs, cursor `InputLogCursor` (cap 7FCh),
  meta `DATA[083Dh]` = expert, `DATA[083Eh]` = level. Seeded at start by the first 800h bytes of KEYB.SQZ.
- Live mode (`DemoPlayback == 0`): every `PollInputState` call appends/extends an entry. Calls happen during the
  map scroll-in, the CASTLE wait, the game over screen, every gameplay frame, the credits waits and *the
  start-up wait of S1*. `RunFrontEnd` resets the cursor, and the non-demo exit tail fills the log with 55AAh.
- Consequence A (derived statically, MINOR): on a machine with `ClockYear >= 1996` (any modern clock) S1's wait
  polls (thousands, one per loop turn) record idle entries over the head of the KEYB seed before the first menu;
  the first attract demo is then the seed with its first entries replaced, the number depending on how long S1
  waited. A reimplementation should replay the unmodified seed (or its own recording).
- Consequence B: `SlowTickCount` is never reset at level start, and the player idle-animation selector (MODULE3
  loc_5DC9) picks the fidget from `SlowTickCount & 1FFh`: the idle animation depends on the real time since the front end appeared (the demo
  starts with it >= 10Eh). Wall-clock dependence belongs to PLAYER's spec.
- Consequence C: a recording that reaches the cap (1022 entries, cursor 7FCh) still ends with the 55AAh marker:
  recording never writes 083Bh..083Ch, which keep the 55AAh of the exit-tail fill (and of the shipped seed), so
  replay stops at cursor 7FCh (input.md section 6). Reading past the marker needs a 55AAh consumed by the map
  scroll-in, which no shipped or session-made log produces.
