# Level codes (passwords), ENTER CODE and the code cheat

Owner: SC-INPUT. ASM: `ComputePasswordCode` (MODULE3), `UpdateCodeEntryFrame` (MODULE4),
`BuildDecorList` (MODULE2, the displayed code), `RunFrontEnd` (MODULE3, the screen's entry and
exit). C: c/effects.c `ComputePasswordCode`, c/screens.c `UpdateCodeEntryFrame` and `loc_9A27`,
c/render.c `BuildDecorList`. Input terms: input.md.

## 1. The code function

```
code(index) = rol16( ((index XOR 55A3h) * BiosSeed) mod 10000h, CpuClass )
index       = stage + 10 * expert        (stage 0..9 = LEVEL1..LEVELA)
```

`BiosSeed` (u16, ds:A333) is computed once per program run, on the first call (`BiosSeedReady`
ds:A335 = 0 -> 1: the first load of a level with digit tiles, or the first complete code entry);
the ROM bytes do not change, so the moment is not observable:

```
dl = dh = 0
for b in the 16 bytes F000:FFF0..F000:FFFF:            (reset jump, BIOS date, model byte...)
    dl, c = dl + b (8-bit, carry c);  dh = dh - b - c (8-bit)
seg = C000h
while seg < F000h (high byte < F0h):
    if word [seg:0] == AA55h (option ROM signature):
        for b in the first 128 bytes of the ROM: dl = dl + b (8-bit); dh = dh XOR b
        seg += (byte [seg:2]) * 20h            (the ROM's length in 512-byte units)
    else:
        seg += 400h                            (next 16 KB)
BiosSeed = (dh:dl) if nonzero else 0020h
```

`CpuClass` (cs:0005, set by ProbeCpuClass at startup): 0 = 8086/8088 (shift count not masked),
2 = 80186/80286 (count masked; the 386 instruction raises INT 6), 3 = 80386 or later.

Quirks: an option ROM with length byte 0 never advances (endless loop at startup of the first
code computation); ROMs not on a 16 KB boundary are found only through an earlier ROM's length.
The two folds differ (borrow chain for the BIOS bytes, XOR for the ROMs).

## 2. Machine dependence

The codes are a property of the machine: the BIOS reset area (jump + BIOS date string + model
byte), the header of every option ROM (on a VGA machine always the video BIOS at C000h,
including its vendor text) and the CPU class. The same machine always gives the same codes; two
machine models almost never do. A code written down on one PC is in general rejected on another
(a deliberate code-sharing barrier or a side effect; the intent is not recorded). No real
machine's values are known to this project (no ROM dumps); the canonical values below are for a
**zero ROM area**, which is not a real PC.

| Configuration | BiosSeed | CpuClass | Source |
|---|---|---|---|
| native reconstruction (host/main.c: F000:FFF0 and C000.. read as zero; `pre2_platform_cpu(3)`) | 0020h (fold 0 -> fallback) | 3 | host/main.c, native/boot.c |
| pre2_port default ("GOG build under its VM/DOSBox", zeroed BIOS region) | 0020h | 3 | pre2_port pre2/recovered/password.py (claim) |
| blues p2 (`random_get_number3`, "to match dosbox") | B297h | 3 | blues p2/game.c (claim, not checked) |
| a real 8086/286/386 PC | fold of its ROM bytes | 0 / 2 / 3 | unknown |

pre2_port and blues disagree about DOSBox; neither claim is verifiable here. A clean
reimplementation must **choose** the machine profile (seed, class) explicitly and document it;
it cannot be derived from the game. Recommended canonical choice: seed 0020h, class 3 (identical
to this reconstruction's native build and to pre2_port's table); optionally accept a
configurable seed/class to honour codes from a real machine.

## 3. Code table (canonical native configuration: seed 0020h, CpuClass 3)

| Stage (CurrentLevel) | File | Beginner (index) | Expert (index) |
|---|---|---|---|
| 0 | LEVEL1 | A305 (0) | A905 (10) |
| 1 | LEVEL2 | A205 (1) | A805 (11) |
| 2 | LEVEL3 | A105 (2) | AF05 (12) |
| 3 | LEVEL4 | A005 (3) | AE05 (13) |
| 4 | LEVEL5 | A705 (4) | AD05 (14) |
| 5 | LEVEL6 | A605 (5) | AC05 (15) |
| 6 | LEVEL7 | A505 (6) | B305 (16) |
| 7 | LEVEL8 | A405 (7) | B205 (17) |
| 8 | LEVEL9 | AB05 (8) -> CASTLE | B105 (18) |
| 9 | LEVELA | AA05 (9) -> CASTLE | B005 (19): **not accepted** |

Other machine profiles (same zero ROM area, other CPU classes; the seed-0020h codes of class 2
and 0 are the class-3 codes rotated):

| Stage | class 2 beginner | class 2 expert | class 0 beginner | class 0 expert |
|---|---|---|---|---|
| 0 | D182 | D482 | B460 | B520 |
| 1 | D102 | D402 | B440 | B500 |
| 2 | D082 | D782 | B420 | B5E0 |
| 3 | D002 | D702 | B400 | B5C0 |
| 4 | D382 | D682 | B4E0 | B5A0 |
| 5 | D302 | D602 | B4C0 | B580 |
| 6 | D282 | D982 | B4A0 | B660 |
| 7 | D202 | D902 | B480 | B640 |
| 8 | D582 | D882 | B560 | B620 |
| 9 | D502 | D802 | B540 | B600 |

blues' seed B297h, class 3, index 0..19: C92E 3471 9FBB 0B06 1C0D 8757 F299 5DE4 6EEB DA35 /
4578 B0C2 C1C9 2D14 985E 03A1 14A8 7FF2 EB3C 5687.

Evidence: a Python model of the formula equals the translated C (`c_ComputePasswordCode` in a
copy of build/c/pre2core.dll) for seeds computed from a zero ROM area (-> 0020h) and fixed seeds
0020h, B297h, 1234h, FFFFh, 1 with classes 0, 2, 3 and indices 0..19h; script
work/INPUT/codes.py. (throwaway, not kept) The
C itself is differential-tested against the ASM (effects suite: 19 ComputePasswordCode cases
incl. ROM folds). pre2_port's stated A305/A905 for stage 0 agree.

Uniqueness: for seed 0020h the 19 accepted codes are distinct for every class. Over all 65535
nonzero seeds, 15 give a collision among indices 0..12h (rotation does not change this); on
such a machine the lower index wins (the check loop runs upward).

## 4. Where codes are shown

`BuildDecorList` (at every level load) collects the effect-source records whose frame
(word +4 & 1FFFh) is 11Bh..12Ah (the digit tiles 0..F), sorts them by X ascending, and when their
count is a nonzero multiple of 4 rewrites each group of 4 with the nibbles of
`code(CurrentLevel + 0Ah * ExpertMode)`, most significant first. So a level shows **its own**
code (enter it to restart at that stage in that mode). Shipped data (oracle LoadLevel of every
level, scratch decor.py): stages 0..7 have one group, stage 8 two groups (both the same code),
stage 9 (LEVELA) and the levels 0Ah..0Fh none. Hence the expert stage 9 code (index 13h) is
neither shown nor accepted, and the bonus rooms would show indices 0Ah..0Fh only if they had
digit tiles (they do not).

## 5. ENTER CODE screen

Entry: at the front end menu, '2' (KeyDown2, scan 03h) held -> SetLevelVideoMode,
CurrentLevel = FFh, `RunCallbackMapScreen` with `UpdateCodeEntryFrame` as the per-frame callback
(the map background scrolls; music CODE.TRK). Per frame (callback, interrupts off while it
runs):

```
state 1 (rejected):  CodeErrorTimer += 1; at 8Ch (140 map frames, one per retrace: 2 s) boxes = "[[[[", state 0, count 0
state 2 (accepted):  ScreenExitRequested += 1, boxes reset, state 0    (exit next frame)
state 0:
  b = LastScanCode
  if b & 80h: nothing (break codes and prefixes ignored, b stays)
  elif KeyDownSpace or KeyDownEnter: cancel: ScreenExitRequested += 1, boxes reset
  else:
    LastScanCode = 0
    ch = ScanTable[b]                     (ds:B068, 128 bytes)
    if ch == '-': nothing
    else: CodeValue = (CodeValue << 4) | hexvalue(ch)    (16-bit)
          box[CodeInputCount] = ch; CodeInputCount += 1
          if CodeInputCount reaches 4: check (below)
```

ScanTable: '1'..'9','0' for 02h..0Bh; 'A' for 10h and 1Eh (the A key of AZERTY and of QWERTY),
'E' 12h, 'D' 20h, 'F' 21h, 'C' 2Eh, 'B' 30h; '-' everywhere else, including index 0 (no key)
and the keypad. An identical unreferenced copy of the table exists at ds:2301 (pre2_port names
that copy as the one used; the code reads ds:B068).

Check of a complete code (`loc_9A27`; CodeErrorTimer = 0 first):
1. **Cheat**: if `hash(CodeHistory0, CodeHistory1, CodeHistory2) == (36C8h, 8BD1h, 8E71h)` and
   `CodeValue - 1 <= 13h` (unsigned): index = CodeValue - 1.
2. Else the first `i` in 0..12h with `code(i) == CodeValue`: index = i.
3. Else rejected: CodeHistory0 = CodeHistory1, CodeHistory1 = CodeHistory2, CodeHistory2 =
   CodeValue, state 1.
Accepted: CurrentLevel = index mod 10 (index - 10 when >= 10), ExpertFlag = (index >= 10),
state 2. RunFrontEnd then sees CurrentLevel >= 0 (signed) and runs its exit path (ExpertMode =
ExpertFlag, the input-log reset); LevelRestart continues with that stage. Beginner stages 8 and 9
show the CASTLE picture and return to the front end (LevelRestart's beginner gate). Cancel
leaves CurrentLevel = FFh (negative) and RunFrontEnd restarts from its beginning (menu picture).
Lives are 2 (set by LevelRestart's AX != 0 branch before it calls RunFrontEnd).

Quirks:
- `CodeValue` is not cleared between codes; after 4 digits the old bits are shifted out, so
  this is invisible.
- Keys typed during the 140 rejected frames are not consumed; when typing resumes, a make code
  still in LastScanCode is entered as the first digit.
- If the '2' that opened the screen is still the last byte received when the first frame runs
  (key held through the screen set-up), it is typed as a '2'. Timing-dependent; original.
- Space/Enter held cancels at once (checked every frame before the typed key).
- `CodeHistory0..2` and `CodeValue` lie in the 16 bytes beyond the program file (ds:B1AC..B1BB,
  MZ extra paragraphs): never initialised, never reset; before three rejections the history
  holds whatever memory held at load (the native build: zero).

## 6. The hash cheat (closed)

```
r  = rol16(H0, 2);  p = low8(r) * high8(r)          (H0 = CodeHistory0, the oldest rejection)
a  = p XOR H1                                        (H1 = CodeHistory1)
(DX:AX) = a * H2                                     (H2 = CodeHistory2, the latest rejection)
bx = ror16(AX + H1, 1); bl = rol8(bl, 1) XOR bh; bx = bx XOR H2
cheat iff AX = 36C8h, BX = 8BD1h, DX = 8E71h
```
(DX is the high word of the 32-bit product, not CodeValue: the MUL overwrites it.)

Exhaustive inversion (scratch cheat.py): DX:AX = 8E7136C8h fixes `a * H2`; for each divisor H2
of that constant the BX equation gives H1, and `p = a XOR H1` must be a product of two bytes.
Exactly **two** histories satisfy it, both verified forward:

| H0 (oldest) | H1 | H2 (latest) |
|---|---|---|
| DEAD | C0DE | F00D |
| ADDE | C0DE | F00D |

(ADDE works because rol16(ADDE,2) has the byte-swapped factors of rol16(DEAD,2).)

Activation: on the ENTER CODE screen enter DEAD, then C0DE, then F00D (each must be rejected,
i.e. not a valid code on that machine - true for every profile in section 3), waiting out each
140-frame error display; no accepted code may intervene (accepted codes and cancels do not
shift the history; leaving and re-entering the screen does not reset it). Then enter
`00NN` with NN = 01h..14h (hex digits): index NN - 1, i.e. 0001..000A = beginner stages 0..9,
000B..0014 = expert stages 0..9. A cheat code outside 0001..0014 falls through to the normal
table check and, if rejected, shifts DEAD out of the history.

What it unlocks: direct start at any stage in either mode independent of the machine's codes,
and the only way to start at **expert stage 9** (index 13h: code 0014) other than playing there.
It changes nothing else (no lives, no invulnerability).

## 7. Discrepancies in the other projects

- blues p2: no ENTER CODE screen and no cheat; codes only for the in-level digits with a fixed
  seed B297h, class 3; its qsort comparator returns `a < b` (0/1), not a valid three-way
  comparator, so the digit order is not guaranteed to be ascending X as in the original.
- pre2_port: formula and DEAD C0DE F00D correct; misses the second pre-image ADDE C0DE F00D;
  names ds:2301 as the table the code entry uses (it is ds:B068; 2301 is an unreferenced copy).
  Its seed 0020h matches this reconstruction's native profile.

## 8. Open

- Real-machine code tables: need ROM dumps (F000:FFF0..FFFF and option ROM headers) of period
  machines; no consequence for a reimplementation beyond the profile choice (MINOR).
