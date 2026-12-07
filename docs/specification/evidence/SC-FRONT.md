# SC-FRONT ledger (frontend and non-gameplay screens)

Spec: docs/specification/frontend.md. Proposal: build/proposals/SC-FRONT.txt (validated with --dry).

## Resolved

| Question | Answer | Evidence |
|---|---|---|
| Whole lifecycle program start to exit | State machine and per-screen table in spec sections 1-8. Start: S1 late credits (year >= 1996) -> S2 TITUS -> S3 PRESENT -> LevelRestart(AX != 0) -> front end -> (map -> level)* -> game over / castle / ending -> LevelRestart(AX = 1) -> front end. The only exit is Esc in the keyboard ISR. | MODULE1 ProgramEntry/LevelRestart 0020..0261; MODULE3 9456 RunFrontEnd; UpdateLevelState 4C69..; c/startup.c, c/game.c |
| Timer unit of word_27F0 and the thresholds | word_27F0 is incremented in the BIOS-tick body (loc_17C0), reached on every 4th timer interrupt: 18.21 Hz (SB/no sound), 16.41 Hz (AdLib samples). Menu idle 10Eh = 270 ticks = 14.8 s; game over 276h = 630 ticks = 34.6 s (about 840 frames at 24.28 fps); dead ShowCreditsTimed 168h = 360 ticks = 19.8 s. | MODULE1 loc_07AD (tick path, `cvar_1D6B & 3`), loc_17C0 `add word_27F0,1`; docs/timing.md |
| Reachability of ShowCreditsTimed and other dead screens | ShowCreditsTimed has no caller and no table reference (grep of src/: only its definition and comments). It is the only dead screen. TryShowCredits (Ctrl+Alt+W) and TryShowIntroKeyed (Ctrl+Alt+E, game-over path) are reachable easter eggs; ShowIntroPicture only from the ending. | grep ShowCreditsTimed src/*.ASM; MODULE3 2765, 1717, 1726 |
| What leaves each screen | S1/S10/S15/S16/S17/S18: press then release of (byte_27E8 \| byte_2832). S2, S3: nothing (timed). Menu: keys '1', '2', Space/Enter (flag levels, no PollInputState) or the 270-tick timer. MODE: Space/Enter. Map: byte_27E8 or the scroll+hold. Game over: byte_27E8 or 630 ticks. Demo: any key, 55AAh marker, death. | spec sections 1-8 |
| Music per screen | S1, S2 none (before InitSoundDevices); S3 and menu PRESENTA.TRK (slot 3); MODE/CODE CODE.TRK (slot 1); map CARTE.TRK (slot 2); game over BOULA.TRK (11h); castle and ending leave the previous music; attract scene and demo: every ActivateResourceSlot returns at once while byte_2879 == 1, so PRESENTA.TRK keeps playing under the demo. Level music = byte_2D20[level]. | MODULE1 ActivateResourceSlot (`cmp byte_2879, 1`), byte_2D20 table |
| Map node table | `MapNodeTable` ds:B148, 10 x (x, y) words: (5,85) (81,95) (120,127) (152,147) (233,138) (329,113) (425,106) (532,178) (606,108) (606,80), indexed `[bx-4EB8h]/[bx-4EB6h]` with bx = 4 * CurrentLevel. Marker top-left = (x & ~7, y - 20h). | MODULE4 9543..95C0; bytes read from the image |
| Marker sprite | word_62DA / word_667A / word_7522 are the entries of FrameDataOffsets, FrameDataSegments and the width/height words for **frame 457** ((62DAh-5F48h)/2 = (667Ah-62E8h)/2 = (7522h-7190h)/2 = 457); size 28h x 22h = 40 x 34 px; layout mask block + 4 colour blocks. Frames 458, 459 are particle sprites 1CAh/1CBh (MODULE3 5459, 5492). | c/pre2_sym.h DS_FrameDataOffsets 5F48h, DS_FrameDataSegments 62E8h, DS_FrameWidths 7190h; LoadSpriteSheet |
| Map for levels >= 0Ah | No map and no SetLevelVideoMode for 0Ah..0Fh; map for every stage 0..9 entry, incl. the demo. Beginner levels 8/9 are diverted to CASTLE before the map. | LevelRestart 0163..01C4 |
| Scroll-in algorithm | spec 5.3: MapScrollX 8 -> 640 at 1 px per retrace, a byte column copied each 8 px into a 40-byte-pitch 1FFFh ring, 70-retrace hold, fade, LastScanCode and EndSignal cleared. | MODULE4 9520..96D4 |
| Game-over records, word_5088, sort quirk | Slots 1..8 letters, 11/12 archive, 19..22 decor (slot 21 = word_5088 = GameOverAnimFrame), 31..33 orbiting creatures. The sort requires strictly decreasing Y and loops forever on equal Y, but with phases 0/55h/0AAh (+2 per frame) over all 128 steps no two Y values are equal (script simulation with the shipped SineTable/byte_7090 bytes read from the image). Duration 630 ticks or button. | MODULE4 9B1F..9DF5; simulation in this pass |
| Texts | Credits strings ds:28CAh..291Bh (late year), 2930h..29E4h (credits), map-screen strings B170h `[[[[`, B175h `ENTER CODE`, B180h `MODE`, B185h `BEGINNER`, B18Eh ` EXPERT `, B018h `GAMEOVER`; file names at 2A0Ch.. (LEVELI/LEVELH/LEVELI), 6BA0h THEEND, A2F8h PRESENT, A304h TITUS. Two fonts: ALLFONTS 48-byte 8x12 glyphs (DrawFontChar, index char-30h, -2 above '9') and the map font (16x16 2-plane glyphs built into phase tables, index char-30h-7). | spec 2.2, 4 |
| Demo seed and recording lifecycle | log reset at every RunFrontEnd entry, 55AAh fill on a real start, attract path replays; startup S1 wait records into the log head. | MODULE3 8EFD..; PollInputState 0DD0..0F73 |

## Open

| ID | Question | What is known | Why open / consequence | Suggested closure | Class |
|---|---|---|---|---|---|
| O1 | Pixel semantics of the world-map scroll (which map column ends up where, the one-scanline displacement, last 8 columns hidden) | Derived by reasoning over the ring arithmetic (spec 5.3); pre2_port's byte-exact build_carte_page and docs/native-render-rscreens.md agree on the 312-px aperture and the column copy. | Not re-simulated in this pass. A clean implementation can just scroll a 640-px image at 1 px/frame revealing from the right and ending on map px 320..631; the one-row offset is cosmetic. | Run the C dll over MAP.SQZ for one level and compare to the formula. | MINOR |
| O2 | Identity of sprite frames used by the game-over scene (decor 64h, 1C4h, 68h-6Dh, 62h; creatures 139h-13Bh, 15Dh-15Fh, 1B9h-1BBh) and of the map marker (457) | Frame numbers and animation lists are exact. | Names would need sprite viewing; a reimplementation uses the numbers. | Render with the sprite tools (HW). | MINOR |
| O3 | Glyph layout of the map font (16 x 16, 2 planes, rows 2..13 drawn) | Arithmetic of the phase-table builder and of DrawFontString fits exactly (43 glyphs x 60h + blank = 1080h). | Inferred, asset format belongs to HW. | HW confirms from ALLFONTS offset 1FE0h. | MINOR |
| O4 | Startup recording over the demo seed (spec 9, consequence A) | Static: S1's WaitForButtonPressRelease polls with byte_2879 = 0 and word_287A = 0 at that time, so PollInputState appends entries at log offset 0. | Not run. The first attract demo of a real machine differs from the shipped seed; its length depends on S1's wait time, so it is not reproducible. A reimplementation should replay the unmodified seed. | INPUT owner to confirm the cursor/append rule, optionally one bounded run. | MINOR |
| O5 | Demo replay past the end of a full log | If the live recording reaches word_287A = 7FCh no 55AAh exists; replay reads DATA[083Bh..] (expert and level meta bytes, then following DATA) as run-length pairs until it meets 55AAh or the player dies. | Only after a very long session; undefined content afterwards. | Cap replay at the log end in a reimplementation. | MINOR |
| O6 | Exact content of the MENU.SQZ / CASTLE / THEEND / TITUS / PRESENT pictures and the labels on the menu ("1", "2" meaning) | Keys are '1' (MODE), '2' (ENTER CODE), Space/Enter (MODE); the picture text itself is data in MENU.SQZ. | Not needed for logic. | View the pictures. | MINOR |
| O7 | Menu idle timer counts from the picture's fade-in end, but word_27F2/word_27F0 are only zeroed after the fade | Spec 3.1. Fade length (about 2 s) is therefore not included in the 14.8 s. | None. | - | MINOR |

No BLOCKER remains for the frontend logic.

## Terms

| Term | Canonical label(s) | Meaning |
|---|---|---|
| tick | word_27F0 | one BIOS-tick body, 18.21 Hz (SB/none) or 16.41 Hz (AdLib) |
| frame | PresentFrame | 3 timer interrupts, 24.28 / 21.88 per second |
| button | byte_27E8 | Enter, Space, scancode 74h or 57h (live), or the recorded bit |
| press-release wait | WaitForButtonPressRelease | wait for (byte_27E8 or F4) then for both to clear |
| fresh start | LevelRestart with AX != 0 | lives 2, masks cleared, music slot 3, front end |
| demo | byte_2879 = 1 | PollInputState decodes the log; all ActivateResourceSlot no-ops; RunGameOverScreen returns |
| attract | RunFrontEnd idle path, RunLevelIntroScene | MENU2 picture + chase scene, then the demo level |
| map node | MapNodeTable[level] | stage position on the world map, pixels |
| map marker | sprite frame 457, MapMarkerFrame* | 40 x 34 px stamp |
| map pattern screen | RunCallbackMapScreen | MODE / ENTER CODE screen with a scrolling pattern |
| creatures | game-over slots 31..33 | three orbiting animated sprites around the decor |
| archive slots | game-over slots 11, 12 | front-half copies of the creatures |
| ExpertFlag / byte_B198 | ds:B197 / ds:B198 | menu choice / the copy the game reads |

## Discrepancies

| Source | Claim | Original truth | Evidence |
|---|---|---|---|
| pre2_port gameover_scene.py (lines 15, 33, 156-181) | word_27F0 is bumped by the 70 Hz timer ISR; the scene runs 276h/3 = 210 iterations | word_27F0 advances once per 4 timer interrupts (18.2 Hz); one frame = 3 interrupts, so 630 ticks is about 840 frames (34.6 s), not 210 frames (8.6 s) | MODULE1 loc_07AD/loc_17C0, docs/timing.md |
| pre2_port native front_end.py (level_select_dispatch `wait` per scene frame, "70 Hz retrace scenes") | idle timeout 10Eh counted in scene frames | 270 ticks of 18.2 Hz = 14.8 s; if its menu frames run at 70 Hz the timeout is 3.9 s (unverified there) | MODULE3 8E7B..; spec 3.2 |
| pre2_port attract_title.py | "NOT the demo path, [2879] stays 0 throughout" | correct for the scene itself; byte_2879 = 1 is set right after it, then the demo level plays (first demo = KEYB seed, level 0 expert) | MODULE3 8F29 area |
| pre2_port carte.py / front_end.py | marker = "the player's caveman" | marker is sprite frame 457 (40 x 34); identity of the picture not verified | LoadSpriteSheet |
| blues game.c / screen.c | MODE and ENTER CODE screens absent; '1' or Space goes straight to the level; castle screen disabled (`&& 0`); menu timer 15 s | original: Space/Enter/'1' open the MODE screen (choose BEGINNER/EXPERT), '2' opens ENTER CODE; beginner stops after level 7 with CASTLE; timer is 270 ticks = 14.8 s; the demo replays recorded input, not an invented animation | RunFrontEnd, LevelRestart |
| blues game.c do_titus_screen | Space skips (wait_input) | TITUS and PRESENT are not skippable in the original (no input read); S1 waits for a button | ShowTitusScreen, ShowPresentTitle |
| blues game.c do_programmed_in_1992_screen | draws "YEAAA > > >" etc. | text identical; the year thresholds (1996, and 1994 for the photo) match | ds:28CAh strings, 7CCh, 7CAh |
| MODULE4 comments (stale, fixed in the proposal) | AdvanceMapFrame "wave table values 0..23"; CopyBackdropStrip destination "word_2DD8"; ShowWorldMapScrollIn "Exact ring semantics not verified"; RunGameOverScreen "sub_xxxx" names | the table is the signed sine (-4..+4 after sar 4); the destination is DrawPage; see spec | MODULE4 |
| MODULE1 DATA comments | TextCursorOffset/TextFontBank "padding/unused: no reference"; ExpertFlag "purpose unknown" | used by raw address in DrawFontString / UpdateModeSelectFrame | MODULE4 98xx, 993x |

## For other owners

| Label | Proposed meaning | Evidence |
|---|---|---|
| word_78C4 (ds:78C4, initial 794Ah) | camera-related pointer read by UpdateVerticalCamera; set to 78C6h by RunFrontEnd's exit tail only when CpuClass >= 3 and only on a real (non-attract) start | MODULE3 8F1C..8F27 |
| word_27F0 | idle-animation selector input: the player idle fidget is chosen from `word_27F0 & 1FFh` (MODULE3 loc_5DC9..5DE0); never reset at level start, so gameplay behaviour depends on time since the front end appeared | MODULE3 5DC9 |
| byte_27F6, 27F7, 2805, 2806, 2810, 2811, 282C, 282D, 2830, 2832, 2868, 284B | KeyDownTable aliases by scancode (27F4h + sc): '1', '2', W, E, Enter, Ctrl, Alt, Space, F2, F4, 74h, 57h; 27E8 = Enter\|Space\|2868\|284B | PollInputState 0EA4..0F40; KeyboardIsr |
| ds:083D / ds:083E | demo meta: expert flag / level, stored after the log (RunFrontEnd tail; PollInputState writes 083E at log offset 0) | MODULE3 8EFD..8F1A, MODULE1 0F54 |
| byte_2D8A | CurrentLevel (SetLevelPalette and the ENTER CODE acceptance write/read it as `CurrentLevel`) | MODULE4 9AA6 |
| NextWindRandom state | game-over letter velocities consume 8 draws; the state at that time comes from gameplay (WindRand* reset only at level start), so the letters' starting phases are not reproducible | MODULE4 9BAC..9BE0 |
| word_5088 etc. | render slot 21 = 4F0Ah + 12h * 21 + 4 | RECORDS.INC |
| quirk | CASTLE and ENDING paths do not clear the score; only GameOverPath does | LevelRestart, ShowEndingPicture |

## Source edits proposed outside the proposal format

All keep the original bytes (verify with tools/verify.py):

1. MODULE4 ShowWorldMapScrollIn: replace
   `mov dx, word ptr [bx-4EB8h]` with `mov dx, word ptr [bx+MapNodeTable]` and
   `mov ax, word ptr [bx-4EB6h]` with `mov ax, word ptr [bx+MapNodeTable+2]` (add `extrn MapNodeTable:word`;
   `MapNodeTableY` then has no consumer and can be dropped, or kept as the +2 alias).
2. MODULE4 RunCallbackMapScreen: replace `lea di, [si+word_1F18]` with `lea di, [si+1F18h]` (it is the immediate
   199 * 40 = 7960, the offset of the row below the 200-row window; the label word_1F18 is a coincidental DATA
   address in the padding). Then remove `extrn word_1F18` / `public word_1F18`, and keep the padding label out of the
   map-screen text. word_1F18 stays unrenamed in the proposal for that reason.
3. MODULE4 raw ds offsets that have labels: `[0B1A6h]` TextCursorOffset, `[0B1ABh]` TextAdvance, `[0B1ACh]`
   TextFontBank, `[0B197h]` ExpertFlag, `[0B1B2h]` ScreenExitRequested, `[0B1AAh]` CodeEntryState, `[0B1A8h]`
   CodeInputCount, `[0B199h..0B1A5h]` PrevMapScrollX..WavePhase, `[2875h]` NextFreeSegment, `[2874h]` LastScanCode,
   `[2D8Ah]` CurrentLevel, `[282Dh]`/`[2810h]` byte_282D/byte_2810. Optional readability edit.
4. RECORDS.INC: no change needed (slot arithmetic above uses RS_*).
