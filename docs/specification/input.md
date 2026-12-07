# Input: keyboard, joystick, logical inputs, the demo log and hotkeys

Owner: SC-INPUT. Names are the ones proposed in build/proposals/SC-INPUT.txt (old placeholder in
brackets on first use). ASM is the source of truth (src/MODULE1.ASM unless noted); the C
renderings are c/system.c (`KeyboardIsr`, `PollInputState`, `CalibrateJoystick`,
`ReadJoystickTimes`, `WaitForButtonPressRelease`), c/player.c (`WaitWhilePaused`, the F1/F2
branch of `UpdatePlayer`), c/credits.c (`TryShowCredits`, `TryShowIntroKeyed`). Level codes and the
code cheat: passwords.md. Frame timing: timing.md. Screens: frontend.md.

## 1. Layers

```
IRQ1 -> KeyboardIsr --> KeyDownTable[128] (level state per scan code), LastScanCode (last byte)
                     \-> immediate actions: F3 sound toggle, ESC quit
port 201h -> ReadJoystickTimes (inside PollInputState)
PollInputState (one "poll") --> 6 logical inputs  <--> InputLog (record when live, replay in demo)
consumers: UpdatePlayer (gameplay), map scroll-in, game over, button waits
direct KeyDownTable readers: pause P, F1, F2, F4, Ctrl+Alt+W/E gates, front-end '1'/'2'/Space/Enter
LastScanCode readers: MODE / ENTER CODE screens (typed keys), demo abort
```

## 2. Keyboard state (KeyboardIsr)

| State | Type | Meaning |
|---|---|---|
| `KeyDownTable` ds:27F4, 128 bytes | u8 each, 00h or FFh | entry `c` = FFh after the last byte `c` (bit 7 clear), 00h after the last byte `c | 80h` |
| `LastScanCode` ds:2874 | u8 | the last byte read from port 60h, make or break or prefix; 0 = cleared by a consumer |

Rules (KeyboardIsr, every IRQ1, one byte each):
- `LastScanCode = byte` first, then F3/ESC handling (section 8), then
  `KeyDownTable[byte & 7Fh] = (byte & 80h) ? 00h : FFh`.
- No filtering: prefix/status bytes also land in the table: E0h clears entry 60h, E1h entry 61h,
  FAh (keyboard ACK) entry 7Ah, FEh entry 7Eh, 00h (overrun) sets entry 0. An E0-prefixed key
  (grey arrows, grey Ins/Del/Home..., keypad Enter, right Ctrl, right Alt) is indistinguishable
  from its unprefixed twin: grey Up = keypad 8 = entry 48h; right Ctrl = entry 1Dh. Keyboards
  that send "fake shift" E0 2A / E0 AA around grey keys set/clear entry 2Ah (left Shift).
- Typematic repeats are additional make codes: harmless for the table, but each one is a new
  event for `LastScanCode` consumers and for F3.
- Both are cleared at install and at the quit (`SwapInt08Int09Vectors` clears 128 bytes);
  `LastScanCode` is cleared by the level start (loc_01C4, every level including bonus rooms), the
  end of `ShowWorldMapScrollIn`, the MODE / ENTER CODE callbacks when they consume a make code,
  and the disk-swap RETURN wait (MODULE1 ~2489).
- The game never programs the keyboard (no LED, rate or scan-set commands); set 1 as delivered
  by the AT controller is assumed.

Scan codes are set-1 codes. Letters are named by the US layout; the French AZERTY layout (the
game is French) differs for 10h (A), 11h (Z), 1Eh (Q), 27h (M), 29h (the key left of 1).

## 3. Key map

| Scan code | Entry (new name) | Use |
|---|---|---|
| 01h ESC | 27F5 (in table, no name) | quit to DOS (ISR, section 8) |
| 02h '1' | `KeyDown1` [KeyDown1] | front end: MODE request |
| 03h '2' | `KeyDown2` [KeyDown2] | front end: ENTER CODE request |
| 02h..0Bh, 10h, 12h, 1Eh, 20h, 21h, 2Eh, 30h | via `LastScanCode` | ENTER CODE digits (passwords.md) |
| 10h Q (AZERTY A) | `KeyDownQ` [KeyDownQ] | up |
| 11h W (AZERTY Z) | `KeyDownW` [KeyDownW] | credits gate (with Ctrl+Alt) |
| 12h E | `KeyDownE` [KeyDownE] | intro-picture gate (with Ctrl+Alt) |
| 19h P | `KeyDownP` [KeyDownP] | pause |
| 1Ch Enter, keypad Enter | `KeyDownEnter` [KeyDownEnter] | fire; front end MODE request; MODE confirm; ENTER CODE cancel |
| 1Dh Ctrl (left/right) | `KeyDownCtrl` [KeyDownCtrl] | credits / intro gates |
| 1Eh A (AZERTY Q) | `KeyDownA` [KeyDownA] | down |
| 26h L | `KeyDownL` [KeyDownL] | left |
| 27h ; (AZERTY M) | `KeyDownSemicolon` [KeyDownSemicolon] | right |
| 29h ` | `KeyDownSc29` [KeyDownSc29] | up |
| 2Bh \ | `KeyDownSc2B` [KeyDownSc2B] | left |
| 38h Alt (left/right) | `KeyDownAlt` [KeyDownAlt] | credits / intro gates |
| 39h Space | `KeyDownSpace` [KeyDownSpace] | fire; front end MODE request; MODE confirm; ENTER CODE cancel |
| 3Bh F1 | `KeyDownF1` (owner PLAYER; proposed `KeyDownF1`) | lose a life, restart (section 8) |
| 3Ch F2 | `KeyDownF2` [KeyDownF2] | give up: game over |
| 3Dh F3 | (ISR) | sound on/off toggle |
| 3Eh F4 | `KeyDownF4` [KeyDownF4] | ends `WaitForButtonPressRelease` like fire |
| 48h Up / keypad 8 | `KeyDownUp` [KeyDownUp] | up; MODE toggle (via LastScanCode) |
| 4Ah keypad - | `KeyDownPadMinus` [KeyDownPadMinus] | down |
| 4Bh Left / keypad 4 | `KeyDownLeft` [KeyDownLeft] | left; MODE toggle |
| 4Ch keypad 5 | `KeyDownPad5` [KeyDownPad5] | look |
| 4Dh Right / keypad 6 | `KeyDownRight` [KeyDownRight] | right; MODE toggle |
| 4Eh keypad + | `KeyDownPadPlus` [KeyDownPadPlus] | right |
| 50h Down / keypad 2 | `KeyDownDown` [KeyDownDown] | down; MODE toggle |
| 57h F11 | `KeyDownF11` [KeyDownF11] | fire |
| 74h | `KeyDownSc74` [KeyDownSc74] | fire |
| 79h | `KeyDownSc79` [KeyDownSc79] | right |
| 7Ah | `KeyDownSc7A` [KeyDownSc7A] | left |
| 7Bh | `KeyDownSc7B` [KeyDownSc7B] | down |
| 7Ch | `KeyDownSc7C` [KeyDownSc7C] | up |

Every other entry is written by the ISR but read only by the "no other key" scans of the
Ctrl+Alt gates (section 8). 74h and 79h..7Ch are produced by no standard AT key; 29h/2Bh/4Ah/4Eh
as a second set of arrows form a consistent group. Which keyboard or adapter they were meant for
is not established (open, MINOR: the mapping itself is exact). A reimplementation reproduces the
logical result: any of the four sources sets the input.

Machine-readable form:

```json
{"left": [75, 38, 43, 122], "right": [77, 39, 78, 121], "up": [72, 16, 41, 124],
 "down": [80, 30, 74, 123], "fire": [28, 57, 87, 116], "look": [76],
 "pause": 25, "give_up": 60, "lose_life": 59, "sound_toggle": 61, "quit": 1,
 "wait_alt_button": 62, "credits_gate": [29, 56, 17], "intro_gate": [29, 56, 18],
 "frontend_mode": [2, 57, 28], "frontend_code": [3]}
```
(Decimal set-1 scan codes; E0-prefixed twins map to the same codes.)

## 4. Joystick (port 201h)

Calibration happens once at startup (`CalibrateJoystick`, from ProgramEntry before the VGA check).

| State | Meaning |
|---|---|
| `JoystickShift` [JoystickShift] | port bit shift of the joystick used: 0 = A (axis bits 0-1, buttons 4-5), 2 = B (bits 2-3, 6-7), FFh = none |
| `JoyShiftA` / `JoyShiftB` [27E6/27E7] | the two candidates, initially 0 / 2, swapped after each failed attempt |
| `JoyCalibrateTries` [27E5] | 3 attempts |
| `JoyLeftLimit`, `JoyRightLimit`, `JoyUpLimit`, `JoyDownLimit` [27DC, 27E2, 27DE, 27E0] | u16 count thresholds |
| `JoystickTimeout` [27DA] | u16 timing-loop limit (320h during calibration) |
| `JoystickInhibit` [27D9] | ReadJoystickTimes fails when nonzero; only ever written 0 |

Calibration attempt: with interrupts off, read the port 0C80h times without triggering; a pair
whose axis bits are ever 1 counts as absent (a present joystick reads 0 between triggers; an
absent one or a missing port reads 1). Candidate = `JoyShiftA` if pair A is quiet, else
`JoyShiftB` if pair B is quiet, else FFh. One `ReadJoystickTimes` must then give centre counts
X0, Y0 with 0 < X0, Y0 < 320h. Limits (integer, unsigned): left = X0 - X0/4, right = X0 + X0/2,
up = Y0 - Y0/4, down = Y0 + Y0/4, timeout = 2 * max(right, down). Quirk: the right limit is
1.5 X0 but the down limit only 1.25 Y0 (shift 1 vs shift 2). Failure swaps the candidates and
retries (so A, B, A); after three failures `JoystickShift` = FFh.

`ReadJoystickTimes`: fails (CF = 1, nothing changed) when `JoystickShift` bit 7 is set,
`JoystickInhibit` != 0, or the selected axis bits are not both 0 before the trigger. Otherwise
buttons (active low) are read first: button 1 -> `InputFire`, button 2 -> `InputLook`
(`sbb byte, 0`: FFh when pressed if the byte was 0). Then it triggers the one-shots and counts
loop iterations while each axis bit is 1, until both are 0 or `JoystickTimeout` iterations; the
counts are CPU-speed units, made relative by the calibration.

In `PollInputState` (live): X <= left -> `InputLeft`; else X >= right -> `InputRight`;
Y <= up -> `InputUp`; else Y >= down -> `InputDown` (unsigned compares, value FFh).

Native configuration: no joystick (calibration fails; keyboard only). A reimplementation may map
any controller to the logical inputs; the original's analog thresholds matter only for fidelity
to joystick play.

## 5. Logical inputs

Six bytes, rewritten on every live poll (no latches, no edge detection in `PollInputState`):

| Input | Name [old] | Value | Sources (live) | Log bit |
|---|---|---|---|---|
| left | `InputLeft` [InputLeft] | 0 / FFh (playback 0 / 1) | joystick X low; Left/KP4, L, 2Bh, 7Ah | 0 |
| right | `InputRight` [InputRight] | same | joystick X high; Right/KP6, ;, KP+, 79h | 1 |
| up | `InputUp` [InputUp] | same | joystick Y low; Up/KP8, Q, 29h, 7Ch | 2 |
| down | `InputDown` [InputDown] | same | joystick Y high; Down/KP2, A, KP-, 7Bh | 3 |
| fire | `InputFire` [InputFire] | same | joystick button 1; Enter, Space, F11, 74h | 4 |
| look | `InputLook` [InputLook] | same | joystick button 2; keypad 5 | 5 |

Opposite directions are not exclusive from the keyboard (left and right can both be set;
joystick axes give at most one per axis). Consumers test "nonzero" or bit 0, so FFh and 1 are
equivalent everywhere (checked: all readers listed below).

**When sampled.** One poll per call of `PollInputState`. Call sites:
- `UpdatePlayer` (MODULE3), once per gameplay frame, after `TryShowCredits` and the pause
  (`WaitWhilePaused`), before the state selection; not on frames where the F1 or F2 branch is
  taken (they return before it). MainFrameLoop calls `UpdatePlayer` after the followers, objects,
  projectiles, particles, debris and terrain entities of the frame (timing.md section 5).
- `ShowWorldMapScrollIn` (MODULE4), once per map frame (retrace-paced, 70 Hz) in the scroll and
  the 70-frame hold.
- `RunGameOverScreen` (MODULE4), once per frame.
- `WaitForButtonPressRelease`, a busy loop (rate = CPU speed).
- `ShowCreditsTimed` (no caller).

**Consumers** (every reader found):

| Input | Readers |
|---|---|
| left/right/up/down/fire | `UpdatePlayer`: state index `(R<<4)|(L<<3)|(U<<2)|(D<<1)|F` from bit 0 (forced 0 while AttackRecoveryTimer != 0), facing (R sets +1, L sets -1, neither when both), HorizontalInputHeld = L|R, VerticalInputHeld = U|D |
| up | jump state; held at a bounce: PlayerVelY FF80h instead of FFC0h (`CheckPlayerBossContact`), FF20h instead of FFC0h (`ProcessPlayerContacts` loc_836D), FF80h instead of FFC0h (`UpdateLevel5Sequence`); alt mode (`UpdatePlayer` loc_5977, `UpdatePlayerRenderSlot`) |
| down | alt mode (`UpdatePlayer` loc_59B1, `UpdatePlayerRenderSlot`) |
| left & right both | `UpdatePlayerStateIdle`: like look |
| fire | `ShowWorldMapScrollIn` (ends scroll/hold), `RunGameOverScreen` (ends), `WaitForButtonPressRelease` |
| look | `UpdatePlayerStateIdle` only (two sites) |

State index -> state (InputAnimTable, first 32 bytes; 0 idle, 1 run, 2 jump, 3/6/7 attack,
4 UpdatePlayerStateCharge, 5 crouch; hurt 8 overrides when PlayerHurtTimer >= 16h):

| index | 0 | F | D | DF | U | UF | UD | UDF |
|---|---|---|---|---|---|---|---|---|
| none | 0 | 3 | 5 | 7 | 2 | 6 | 0 | 0 |
| L | 1 | 3 | 4 | 7 | 2 | 6 | 1 | 0 |
| R | 1 | 3 | 4 | 7 | 2 | 6 | 0 | 0 |
| L+R | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

Quirk (asymmetry): L+U+D gives run, R+U+D gives idle. L+R with anything gives idle.

**Look (keypad 5, joystick button 2) - closed.** Its only consumer is `UpdatePlayerStateIdle`
(MODULE3, the two `cmp InputLook, 0` sites; the "UpdatePlayerStateCharge" in the old data
comment is the charge state tail-jumping into Idle). With the player standing still on the
ground (AttackAnimLock = 0, PlayerVelX = 0, PlayerVelY = 0, PlayerOnPlatform = 0) and look held
(or left and right both held): animation 13h (look-around) and the camera pans: `ScrollViewRight` while
`(PlayerX >> 4) - CameraCol > 2` (unsigned) facing right, `ScrollViewLeft` while it is `< 11h`
facing left, unless LevelFlags bit 1 or ScrollFollowGate. It also suppresses animation 10h
(after PlayerActionTicks >= 1Eh). So it is a gameplay control (look ahead), used in the shipped
attract demo (33 polls). blues ignores it; pre2_port calls it `in_aux`.

## 6. The input log (attract demo record and playback)

### State

| Name [old] | ds | Type | Meaning |
|---|---|---|---|
| `InputLog` [InputLog] | 003F..083A | 1022 x (u8 value, u8 count) | entry k at 003F + 2k; value bits as in section 5 (bits 6-7 unused), held for count + 1 polls |
| (end) | 083B..083C | word | always 55AAh in a complete log (see below) |
| `DemoExpertFlag` [DemoExpertFlag] | 083D | u8 0/1 | mode of the logged game |
| `DemoStartLevel` [DemoStartLevel] | 083E | u8 | stage of the logged game |
| `InputLogCursor` [InputLogCursor] | 287A | u16 | byte offset of the next entry, 0..7FCh |
| `DemoPlayback` [DemoPlayback] | 2879 | u8 | 0 live (record), 1 playback; only RunFrontEnd writes it |
| `DemoInputValue` [DemoInputValue] | 287C | u8 | playback: current value |
| `DemoRepeatCount` [DemoRepeatCount] | 287D | u8 | playback: polls left for the current value |
| `InputLogCounts` [InputLogCounts] | 0040 | - | label of the count bytes ([si+InputLogCounts] = count of entry at si) |

Lifetime: one log in memory for the whole run. KEYB.SQZ seeds it: ProgramEntry copies the first
800h decoded bytes to 003F..083E (KEYB.SQZ is not a keyboard layout).

### Recording (DemoPlayback = 0; every live poll)

```
if cursor >= 7FCh: stop (nothing written, counts not increased)
v = L | R<<1 | U<<2 | D<<3 | F<<4 | K<<5          (bit 0 of each input)
if cursor == 0:            DemoStartLevel = CurrentLevel; new entry
elif log[cursor-2] == v and log[cursor-1] != FFh:  log[cursor-1] += 1; done
else:                      new entry
new entry: log[cursor] = v, log[cursor+1] = 0, cursor += 2
```
So equal runs are run-length coded up to 256 polls per entry; a longer run continues in a new
entry with the same value.

### Session reset (RunFrontEnd)

On every entry RunFrontEnd sets DemoPlayback = 0, cursor = 0, DemoInputValue =
DemoRepeatCount = 0. When a live game starts (MODE or accepted code) its exit path fills
003F..083E with the word 55AAh, then writes DemoStartLevel = CurrentLevel and DemoExpertFlag =
ExpertFlag (also ExpertMode = ExpertFlag). The first live poll after that is the world-map
scroll-in of the starting stage: cursor 0, so DemoStartLevel is written again (same value) and
recording runs through the whole session (map, gameplay of every level, credits waits, game
over screen) until the cursor reaches 7FCh. The front end screens themselves (MODE, ENTER CODE)
do not poll. 083B..083C are never written by recording, so they keep the fill's 55AAh: every
log made by a session ends with the marker even when full.

### Playback (DemoPlayback = 1)

Started by RunFrontEnd's attract path (menu idle >= 270 slow ticks, frontend.md): intro scene,
then DemoPlayback = 1, CurrentLevel = DemoStartLevel, ExpertMode = DemoExpertFlag, and the
normal level start (world map scroll-in for stages < 0Ah, level load, MainFrameLoop). Each poll:

```
if LastScanCode != 0: EndSignal = 1                   (any keyboard byte since the last clear)
if cursor == 0 or DemoRepeatCount == 0:
    w = word at log[cursor]; cursor += 2
    if w == 55AAh: EndSignal = 1                      (the value AAh is still applied)
    DemoInputValue = low(w); DemoRepeatCount = high(w)
else: DemoRepeatCount -= 1
inputs = bits 0..5 of DemoInputValue as 0/1; no live sampling, no recording
```
The playback consumes polls at the same call sites as recording, so a replay stays aligned
with the recorded session as long as the same polls happen in the same order.

End of the demo (UpdateLevelState): EndSignal = 1 (key or marker) -> LifeLostPath (death
bounce) -> GameOverPath; a death -> RespawnPath -> GameOverPath (no checkpoint restart in
demo); a level exit (LevelEndMode 1) -> GameOverPath; a warp (mode >= 2) continues the demo in
the warp target. GameOverPath in demo: RunGameOverScreen returns at once, CurrentLevel = 0,
score cleared, LevelRestart(1) -> RunFrontEnd (DemoPlayback = 0). `ActivateResourceSlot` does
nothing while DemoPlayback = 1 (the music does not change).

Quirks:
- The marker poll applies value AAh: right + down + look for that one frame.
- Keys during the demo's map scroll-in do not end the demo: the map loop has no EndSignal test
  and clears both EndSignal and LastScanCode at its end; the level start clears LastScanCode
  again. Only bytes arriving after the level start abort.
- A 55AAh read during the map scroll-in is likewise forgotten and playback reads past it
  (083D.., then the text after 083E as input). Reachable only by a log whose end falls inside
  the map polls; no shipped or session-made log does (believed unreachable).
- The log stores only the six inputs per poll. A replay diverges from the live session when
  the session used anything else: F1/F2 frames (no poll there), Ctrl+Alt+W credits (its wait
  polls were recorded; in playback the gate is closed unless keys are held, which aborts),
  a button wait ended with F4, and anything depending on the slow tick counter (the idle
  animation, timing.md section 6). The demo need not re-enact the session exactly.
- A beginner session started by a stage 8/9 code logs only the CASTLE wait; the attract demo
  then shows the CASTLE picture (playback of the wait) and returns to the front end.

### The shipped log (KEYB.SQZ)

Decoded (tools/content.py `sqz_decode`, 2048 bytes): 276 entries (552 bytes) then 55AAh fill;
DemoExpertFlag = 1, DemoStartLevel = 0: **stage 0, expert**. 3311 polls in total. The first
334 polls are no input and poll 335 is fire: these are the world-map scroll-in of the recorded
session (fire ends the scroll at MapScrollX 8 + 334 < 280h); the remaining 2976 polls are
gameplay frames (about 122.5 s at 24.28 frames/s) and the marker ends it. Polls per input:
left 395, right 1292, up 205, down 101, fire 369, look 33.

### Late-year date bug (docs/completeness.md section 9)

From ClockYear >= 1996 ShowLateYearCredits waits with `WaitForButtonPressRelease` at startup,
before any front end: DemoPlayback = 0 and cursor = 0, so the busy loop records over the shipped
log from its head (DemoStartLevel = CurrentLevel = 0; DemoExpertFlag stays 1). Each entry holds
256 no-input polls; a busy loop fills all 1022 entries within seconds on any period machine
(then recording stops at 7FCh; the marker at 083B stays). If the key comes earlier, the head is
(0,FFh) entries, the key's fire entries and the release, followed by the rest of the shipped log
from that cursor on (misaligned with its own session). The first attract demo then plays stage
0 expert with the player standing (full overwrite) or a misaligned replay. On the original's
own dates (1993-95) the screen does not appear. Original behaviour; a reimplementation must
reproduce it if it reproduces the date-dependent screens (or choose the year deliberately).

## 7. Button waits

`WaitForButtonPressRelease`: poll until `InputFire | KeyDownF4` != 0, then until both are 0.
No timeout; busy loop (no frame pacing; the screen is static). F4 is read from KeyDownTable
directly (not logged). Callers: late-year credits (startup), in-game credits, the intro picture
(keyed and dated), the ending picture, the CASTLE picture.

## 8. Hotkeys

| Key | Where / when tested | Effect | Timing and quirks |
|---|---|---|---|
| ESC (01h make) | KeyboardIsr, any time | quit to DOS | Only when DosCallActive = 0 (otherwise only the table entry is set; not queued, so ESC during a load is lost). The quit runs in interrupt context: stops SB DMA (waits for the current block), restores the SB IRQ vector, frees EMS/XMS, text mode, prints "100% MACHINE LANGUAGE by ERIC ZMIRO 1992", waits briefly on PIT ch0, sets text mode again (clearing it), restores INT 08h/09h, speaker off, zeroes the program and 350 KB above it, unmasks all IRQs, exits with code 0. It also works from the fatal-error halt ("PRESS ESC TO RESET & DEBUG"). |
| F3 (3Dh make) | KeyboardIsr, any time | toggle sound on/off (SoundState bit 0) | Each make code toggles, so typematic repeat while held toggles repeatedly. Turning on with a Sound Blaster restarts output (StartSbBlock); with neither SB nor AdLib the speaker gate bits of port 61h follow the bit; with AdLib nothing else. Works during pause, screens and waits. Semantics of the bit: SOUND spec. |
| P (19h) | `WaitWhilePaused` in `UpdatePlayer`, once per gameplay frame | pause | If P is down at the test: wait release, press, release. Interrupts continue (timer, slow ticks, music and effects, F3, ESC); no redraw; the frame then completes. The next frame wait finds > 3 ticks: no catch-up (timing.md). Not tested outside gameplay frames. In demo the P bytes end the demo after the pause. |
| F2 (3Ch) | `UpdatePlayer` start, when the F1 branch is not taken | give up | EndSignal = 1 and the rest of `UpdatePlayer` is skipped (no poll); UpdateLevelState -> LifeLostPath (death bounce) -> GameOverPath regardless of lives. Quirk: after setting EndSignal the code spins while F2 is *up*; it is entered only with F2 down, so it spins only if the release arrives between the test and the loop (then until F2 is pressed again). |
| F1 (3Bh) | `UpdatePlayer` start, when RespawnState = 0 | lose a life | TriggerPlayerRespawn: with lives, Lives - 1, Energy = 0, RespawnState = 2, then decremented to 1 in the same frame; UpdateLevelState runs the death bounce and RestartFromCheckpoint. With 0 lives EndSignal = 1 (game over). The rest of `UpdatePlayer` is skipped (no poll, no pause test). Held, it repeats once per completed respawn. (pre2_port: "debug kill-self key".) |
| Ctrl+Alt+W | `TryShowCredits` at the start of every `UpdatePlayer` (after F1/F2) | in-game credits | Gate: KeyDownCtrl & KeyDownAlt & KeyDownW nonzero and every other entry 01h..7Eh zero (entry 00h and 7Fh not checked; stale entries from prefix bytes such as 2Ah can block). Shows the credits text, waits (button press+release), clears the page, reloads the level DAC block, redraws the status bar; then the frame continues normally (pause test, poll). Polls of the wait are recorded. On AZERTY the key is Z. |
| Ctrl+Alt+E | `TryShowIntroKeyed` at the start of GameOverPath (after the death bounce) | the intro picture (LEVELI/LEVELH, ShowIntroBody) before the game-over screen | Same gate with E (12h); no year test; sampled once at that instant. Also reached in demo (any key there already ended the demo). |
| F4 (3Eh) | `WaitForButtonPressRelease` | ends the wait like fire | live only |
| '1', Space, Enter / '2' | RunFrontEnd menu loop (level state) | MODE / ENTER CODE | Held at the menu. The screen's first frame may see the same key: Space/Enter still held confirms MODE at once; '2' still the last make code is typed as a digit (passwords.md). |
| any key | PollInputState in playback | ends the attract demo | see section 6 |

Lives above 99 (IncrementPlayerLives writes IRET over DrawSpriteObjects) is not input-related
(PLAYER spec).

## 9. Reimplementation notes

- Keep a per-scan-code down table updated asynchronously (or from an event queue applied before
  each poll) and a "last byte" register for the screens and the demo abort; only these two are
  observable. Prefix bytes matter only for the gates and the demo abort (any byte aborts).
- Sample the six inputs exactly at the call sites listed in section 5; a press and release
  between two polls is invisible (no latches). The pause, F1, F2 and the gates read the table at
  their own points in the frame.
- The demo log is part of the game state: 2048 bytes plus cursor, DemoPlayback, current value
  and repeat count, with the recording rules above; replay is exact only for the same poll
  sequence.

## 10. Evidence index

KeyboardIsr (MODULE1, c/system.c KeyboardIsr), SwapInt08Int09Vectors, PollInputState (MODULE1
loc_0DE2..loc_0F75; c/system.c PollInputState), ReadJoystickTimes, CalibrateJoystick,
WaitForButtonPressRelease, ProgramEntry (KEYB.SQZ copy), RunFrontEnd (MODULE3: reset, attract
path, loc_8EFD exit fill), ShowWorldMapScrollIn (MODULE4: polls, loc_96C1 clears), loc_01C4
(LastScanCode clear), UpdatePlayer (MODULE3 loc_587C/loc_5888/loc_5892/loc_58FC),
UpdatePlayerStateIdle (loc_5D49, loc_5D73, loc_5D83), WaitWhilePaused, TryShowCredits,
TryShowIntroKeyed (MODULE2), GameOverPath/RespawnPath/LifeLostPath (MODULE3), InputAnimTable
(ds:7B7F, 32 bytes; read in UpdatePlayer). Scratch evidence (decoded KEYB log statistics):
work/INPUT/keyb.py. (throwaway, not kept)
Differential coverage: system suite (KeyboardIsr 14, PollInputState 18), tests/demo.py (shipped
demo, late-year overwrite, host recordings). Joystick paths: translated, never executed.

## 11. Open

- The intended devices for scan codes 74h, 79h..7Ch (and the 29h/2Bh/4Ah/4Eh arrow group):
  unknown; mapping exact (MINOR).
- Real-joystick behaviour is untested (port timing depends on the hardware); the algorithm is
  fully specified above (MINOR).
