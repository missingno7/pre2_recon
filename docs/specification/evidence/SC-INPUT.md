# SC-INPUT ledger (input, demo log, level codes, code cheat, hotkeys)

Outputs: build/proposals/SC-INPUT.txt (55 renames, 8 routine comments, data notes; `apply.py
--dry` passes), docs/specification/input.md, docs/specification/passwords.md. Scratch scripts:
work/INPUT/ (throwaway scripts, not kept) (keyb.py: KEYB
log statistics; codes.py: code model vs a copy of build/c/pre2core.dll; cheat.py: exhaustive
pre-image search; decor.py: oracle LoadLevel of levels 0..0Fh, digit tiles).

## Resolved

1. **Logical input model.** Six bytes rewritten on every live poll: InputLeft (27ED), InputRight
   (27EC), InputUp (27EA), InputDown (27EB), InputFire (27E8), InputLook (27E9). Live values
   0/FFh, playback 0/1; consumers test nonzero / bit 0. Sources: four keys each for the
   directions and fire, keypad 5 for look, joystick axes and buttons 1/2 (PollInputState
   loc_0E5B..loc_0F06; ReadJoystickTimes). Level-triggered; no latches; a press+release between
   two polls is invisible. Up = jump (InputAnimTable index bit 2 -> state 2), fire = attack.
   Evidence: PollInputState, UpdatePlayer loc_58FC, InputAnimTable, StateHandlers.
2. **When sampled.** One poll per PollInputState call: UpdatePlayer once per gameplay frame
   (after TryShowCredits and the pause, skipped on F1/F2 frames), ShowWorldMapScrollIn per map
   frame, RunGameOverScreen per frame, WaitForButtonPressRelease (busy loop), ShowCreditsTimed
   (dead). Evidence: the call sites (grep `call PollInputState`).
3. **InputLook / keypad 5 consumer (completeness section 10 open item) - closed.** Only reader:
   UpdatePlayerStateIdle (loc_5D49 and loc_5D73 tests). Effect: standing still on the ground it
   selects look-around animation 13h and pans the camera (ScrollViewRight/Left) exactly like
   holding left+right, and suppresses idle animation 10h. Gameplay-visible (camera); used for
   33 polls in the shipped demo. Joystick button 2 also sets it.
4. **KeyDownTable entries named** (ds:27F4 + scan code): full map in input.md section 3. Unusual
   codes 29h/2Bh/4Ah/4Eh (second arrow group) and 74h/79h..7Ch (no standard AT key) are exact
   sources; their intended devices are unknown (Open 1). F4 (2832) ends button waits; F2 (2830)
   gives up; F1 (282F, `RespawnRequestFlag`) loses a life.
5. **E0/E1 prefixes and status bytes.** The ISR stores every byte: E0h clears entry 60h, E1h
   61h, FAh 7Ah; E0-prefixed keys share their twin's entry (right Ctrl/Alt work in the gates;
   grey arrows = keypad arrows). Typematic repeats re-trigger F3 and LastScanCode consumers.
   Evidence: KeyboardIsr loc_19B0 (`cbw / not ah` on the byte).
6. **Demo log format and modes.** InputLog 003F..083A: up to 1022 (value, count) pairs, value held
   count+1 polls, bits 0 L 1 R 2 U 3 D 4 F 5 K; 083B-083C = 55AAh end marker (never written by
   recording; RunFrontEnd's exit fill guarantees it), 083D DemoExpertFlag, 083E DemoStartLevel
   (written at cursor 0 and by RunFrontEnd). DemoPlayback (2879): 0 = live+record, 1 = replay;
   only RunFrontEnd writes it (0 at every entry, 1 on the attract path). Cursor reset only by
   RunFrontEnd. Recording stops at cursor 7FCh (no further count increments). 255-per-entry rule:
   a count stops at FFh, the next equal poll opens a new entry. Playback reads a new entry at
   cursor 0 or when the repeat count is 0; 55AAh -> EndSignal 1 but its value AAh (right, down,
   look) is applied for that poll; any LastScanCode != 0 -> EndSignal 1. Evidence:
   PollInputState, RunFrontEnd (entry, attract path, loc_8EFD), ProgramEntry KEYB copy.
7. **Shipped demo** (KEYB.SQZ decoded): 276 entries, 3311 polls, stage 0 expert; polls 1..334 idle
   + poll 335 fire are the recorded world-map scroll-in (fire ends it), 2976 gameplay frames
   (~122.5 s), then the marker. Demo ends on key, marker, first death (RespawnPath -> game over),
   first normal exit; warps continue. Map-time keys do not abort (the map clears EndSignal and
   LastScanCode). Evidence: keyb.py; ShowWorldMapScrollIn loc_96C1; the demo tests before loc_4F5E and in RespawnPath (MODULE3).
8. **Late-year bug interaction.** At startup ShowLateYearCredits' button wait records over the
   shipped log from cursor 0 (DemoStartLevel = 0, DemoExpertFlag stays 1): a full overwrite
   gives 1022 x (0,FFh) (player standing for ~3 h of demo, unless ended by key), a short wait
   leaves the tail of the shipped log misaligned behind the new head. input.md section 6.
9. **Password algorithm and machine dependence.** code(i) = rol16(((i^55A3h)*BiosSeed) & FFFFh,
   CpuClass); seed fold of F000:FFF0..FFFF (add/sbb) plus 128 bytes of each AA55h option ROM
   (add/xor), 0 -> 0020h; class 0/2/3. Native: seed 0020h, class 3; table in passwords.md
   (stage 0 A305/A905 .. stage 9 AA05/B005), alternatives for class 2/0 and blues' B297h.
   Python model == translated C for 5 seeds x 3 classes x 26 indices and the zero-ROM fold.
10. **Displayed codes.** Stages 0..7 show one 4-digit group, stage 8 two, stage 9 and 0Ah..0Fh none
    (oracle LoadLevel of all 16 levels). A level shows its own code. Expert stage 9 (index 13h) is
    neither shown nor accepted (check loop 0..12h).
11. **ENTER CODE.** Full state machine, scan table (A on both 10h and 1Eh), cancel, 140-frame
    error, history shift only on rejection, uninitialised history (ds:B1B3.. beyond the file),
    '2' auto-typed quirk: passwords.md section 5.
12. **Hash cheat pre-image (completeness section 10 open item) - closed.** Exhaustive inversion:
    exactly DEAD C0DE F00D and ADDE C0DE F00D (oldest..latest rejected codes). Then code 00NN
    (NN = 01..14h) starts index NN-1; 0014 = expert stage 9, otherwise unreachable by code.
    Evidence: loc_9A27, cheat.py (all divisors of 8E7136C8h enumerated).
13. **Hotkeys** (input.md section 8): ESC quit (ISR, not during DOS calls, interrupt-context exit),
    F3 sound toggle per make code (ISR), P pause (WaitFrameSyncFlag; interrupts, music and slow
    ticks continue; no redraw; late frame after), F2 give up (game over regardless of lives; the
    two-instruction spin quirk), F1 lose a life / checkpoint restart (new to the docs' hotkey
    list), Ctrl+Alt+W credits (each UpdatePlayer frame, "no other key down" scan 01h..7Eh),
    Ctrl+Alt+E intro picture (once at GameOverPath), F4 ends button waits.
14. **Joystick.** Calibration and reading fully specified (input.md section 4) incl. the
    1.5x / 1.25x threshold asymmetry and the A/B/A attempt order. JoystickInhibit (27D9) is
    only ever written 0.
15. **Displacement-base aliases.** `[si+word_003D]` / `[si+byte_003E]` in PollInputState are
    log[cursor-2] / log[cursor-1]; `[bx+word_0100]` in UpdatePlayerTileContact is bx+100h (the
    next map row); `[si+byte_0666]` with SI = 2172h in IncrementPlayerLives is Lives (27D8).
    None of these is a use of the log. Kept as placeholders: byte_003E, word_0100, byte_0666.

## Open

1. MINOR - Scan codes 74h, 79h..7Ch (and the 29h/2Bh/4Ah/4Eh arrow group): which keyboard or
   adapter they serve. Known: exact mapping; no standard AT key sends 74h/79h..7Ch. Open because
   no documentation in the program. Consequence: none for logic (map them or not). Close with
   period hardware documentation (e.g. non-IBM keyboards / keyboard joystick adapters).
2. MINOR - Real-machine code tables. Known: the exact algorithm. Open: no ROM dumps. Consequence:
   a reimplementation must pick a machine profile (recommended seed 0020h, class 3 = the
   reconstruction's native codes and pre2_port's). Close with dumps of F000:FFF0..FFFF and option
   ROM headers of period machines (and DOSBox's, to check blues' B297h).
3. MINOR - Joystick on real hardware: algorithm specified, never executed in tests (no joystick
   in any configuration). Close with a scripted port-201h model in a differential case.

No BLOCKER remains in this subsystem.

## Terms

| Term | Canonical label(s) | Meaning |
|---|---|---|
| key table | KeyDownTable, KeyDownXxx | per scan code FFh down / 00h up, written by KeyboardIsr |
| last byte | LastScanCode | last byte from port 60h (make, break or prefix); 0 = consumed |
| poll | PollInputState | one sampling (live) or one log step (playback) |
| logical inputs | InputLeft/Right/Up/Down/Fire/Look | the six per-poll inputs |
| look | InputLook | keypad 5 / joystick button 2: look-around in the idle state |
| input log | InputLog, InputLogCursor | the (value, count) demo log at 003F |
| demo playback | DemoPlayback = 1 | attract-mode replay of the input log |
| demo start level / mode | DemoStartLevel, DemoExpertFlag | the logged game's stage and mode |
| end marker | word 55AAh in the log | ends playback (EndSignal 1) |
| button wait | WaitForButtonPressRelease | fire/F4 press then release |
| level code | ComputePasswordCode | rol16(((i^55A3h)*BiosSeed), CpuClass), i = stage + 10*expert |
| machine profile | BiosSeed, CpuClass | the two machine inputs of the level codes |
| code history | CodeHistory0..2 | the last three rejected codes, oldest first |
| code cheat | loc_9A27 hash | history DEAD/ADDE C0DE F00D unlocks code 00NN -> index NN-1 |
| pause | WaitFrameSyncFlag, KeyDownP | P press/release/press/release wait inside UpdatePlayer |

## Discrepancies

- blues p2 demo (level.c level_update_player, disabled by `_demo_inputs = false`): skips entry 0
  when its count is FFh (the original always starts at entry 0 and the first entries are the
  map scroll-in's polls: (00,FF) (00,4D) (10,00) ... in KEYB), so blues would feed 78 idle polls
  and a fire to gameplay; ignores bit 5 (look) and the 55AAh marker (ends at the buffer length);
  does not consume polls in the map. Original: input.md section 6.
- blues p2: no InputLook at all; offers a separate jump button option (`jump_button`); the
  original has none (jump = up). Ctrl+Alt+W / Ctrl+Alt+E are stubbed out (`if (0)`). No ENTER
  CODE screen, no cheat. Codes with seed B297h class 3 ("to match dosbox", unverified). Digit
  sort uses an invalid qsort comparator (`a < b`), original sorts by X ascending.
- pre2_port pre2/recovered/input_decode.py: `[0x2879]` "0 live, 1 playback, 2 record" - there is
  no mode 2; mode 0 records (only 0 and 1 are ever written, RunFrontEnd). `0x2874` called a
  "pending make-code latch": it is LastScanCode, the last byte of any kind.
- pre2_port password.py: correct formula and DEAD C0DE F00D; misses ADDE C0DE F00D. Its
  boot_manifest names ds:2301 as the code-entry scan table: the code reads ds:B068
  (`[bx-4F98h]`); 2301 is an identical, unreferenced copy.
- pre2_port gaps.py: the credits gate as "Left Ctrl + Left Alt + W": right Ctrl/Alt work too
  (E0 prefix byte is dropped into entry 60h; the key byte sets 1Dh/38h).
- docs/completeness.md section 10 and docs/next-work.md item 4 list the byte_27E9 consumer and
  the cheat pre-image as unresolved: both closed here. build/audit/content.md 3.1 "keypad 5 ...
  consumer not traced": closed.
- Old ASM comment of UpdateCodeEntryFrame said the hash includes CodeValue-1 and named sub_932F;
  corrected in the proposal (hash of the three rejected codes only).

## For other owners

- PLAYER: `RespawnRequestFlag` (ds:282F) is KeyDownTable[3Bh], the F1 key (no other writer than
  KeyboardIsr): propose rename `KeyDownF1`; its effect is input.md section 8 (lose a life).
- PLAYER: `WaitFrameSyncFlag` is the pause; propose rename `WaitWhilePaused` (the proposal gives
  it a correct comment but keeps the name, not a placeholder of mine).
- PLAYER: UpdatePlayerStateIdle's comment calls byte 6BFEh "ScriptedHoldFlag"; the label there is
  PlayerOnPlatform (same byte) - harmonise.
- PLAYER: IncrementPlayerLives addresses Lives as SI = 2172h + 0666h (obfuscated address); the
  >99 IRET over DrawSpriteObjects is reachable only if Lives was raised by something other than
  the game (memory editing): an anti-tamper trap by its effect (intent not recorded).
- SCREENS / HW: ds:287E..28AD (48 bytes after DemoRepeatCount) is the 16-entry DAC block of
  SetStartupPalette (dx = 287Eh); the generated data comment under byte_287D ("initial non-zero
  bytes") describes that table, not the byte.
- SCREENS: ds:2301 (128 bytes) is an unreferenced duplicate of the ENTER CODE scan table ds:B068.
- SCREENS: frontend.md "Button = Enter | Space | 74h | 57h" should add joystick button 1 and
  note F4 in button waits; the MODE screen also sees the opening key (Space/Enter held) as a
  confirm, and ENTER CODE types a held '2' (both original, timing-dependent).
- C comments: c/effects.c ComputePasswordCode says option ROMs are "folded in 16-byte steps" -
  the code folds the first 128 bytes and advances by the ROM length (the C code is right);
  c/screens.c's note about the stale ASM scan-table comment becomes obsolete once the proposal's
  UpdateCodeEntryFrame comment is applied.
- docs/completeness.md section 10 row "WarpLevelTable[6] = 0, byte_27E9 (keypad 5) consumer, the
  code hash cheat pre-image": the last two are resolved (this ledger, items 3 and 12).

## Source edits proposed outside the proposal format

All keep the bytes (16-bit displacements); confirm with tools/verify.py.

1. PollInputState (MODULE1 loc_0F54..): replace the displacement-base aliases
   ```
   cmp byte ptr [si+word_003D], al      ->  cmp byte ptr [si+InputLog-2], al
   cmp byte ptr [si+byte_003E], 0FFh    ->  cmp byte ptr [si+InputLogCounts-2], 0FFh
   inc byte ptr [si+byte_003E]          ->  inc byte ptr [si+InputLogCounts-2]
   ```
   then delete the `byte_003E label byte` line (merge its `db 00h` into FontSheetSegment's
   `db 00h, 00h`). Check: the label-relative expression must still assemble as disp16
   (original bytes 38 84 3D 00, 80 BC 3E 00 FF, FE 84 3E 00); a plain number 3Dh would not.
2. UpdatePlayerTileContact (MODULE3): `lea di, [bx+word_0100]` -> `lea di, [bx+100h]` (8D BF 00 01,
   disp16 either way); delete `word_0100 label word` (merge the db rows; symtab drops the
   public/extrn).
3. IncrementPlayerLives (MODULE3, both sites): `[si+byte_0666]` -> `[si+Lives-2172h]` with a
   comment "SI = 2172h: Lives addressed as 2172h + 0666h"; delete `byte_0666 label byte`.
4. Optional, after 1-3: `[si+InputLogCounts]` -> `[si+InputLog+1]` and drop InputLogCounts, so
   InputLog 003F..083C is one `db 2046 dup(0)` array followed by DemoExpertFlag/DemoStartLevel.
