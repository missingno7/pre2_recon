# Unresolved questions and policies (semantic debt ledger)

Each entry says what is known, why the rest is open, what depends on it, and the policy a native
reimplementation should follow. **BLOCKER** means a faithful implementation cannot be written
without a decision that the program and its data do not settle (none remains). **Decided** records
such a decision once taken, with the evidence behind it. **MINOR** means the behaviour is
fully specified for every shipped case and the question concerns only reachability, naming, unused
data or machine-dependent detail. Evidence: `evidence/*.md` (ledger ID in brackets).

## Resolved during the closure

These were listed as open in docs/completeness.md or by an earlier pass. They are now settled in
the specification and are kept here so that nobody reopens them.

| Question | Resolution | Where |
|---|---|---|
| `WarpLevelTable[6] = 0` | Never a warp target. It marks level 6 as the first part of a two-part stage: its percentage totals are doubled and later halved. | level-progression.md, items-and-scoring.md |
| `byte_27E9` consumer | `InputLook` (keypad 5): look-around animation 13h plus a camera pan. | input.md, player.md |
| Hash cheat | Two rejected-code histories (`DEAD C0DE F00D` or `ADDE C0DE F00D`), then code `00NN` starts game index NN-1. The pre-image was checked against the hash routine. | passwords.md |
| Machine-dependent passwords | `code(i) = rol16(((i xor 55A3h) * seed) & FFFFh, CpuClass)`, with `i = stage + 10*expert`. The seed comes from the BIOS and the class from the CPU test. Display and validation share the pair. | passwords.md (policy below) |
| Timer-driven frontend | Every frontend wait is classified: PIT frame, slow tick, or retrace. The menu idle timer counts the slow tick. | timing.md, frontend.md |
| Frame rate | PIT 72.826 Hz. A gameplay frame is 3 PIT ticks = 24.2754 Hz, or 21.882 Hz when the AdLib sample player reprograms the PIT. There is no catch-up after a late frame. pre2_port's 70/3 Hz and blues' 30 Hz are wrong. | timing.md |
| Player units | Positions are whole pixels; velocities are 1/16 px. pre2_port's "12.4 fixed point" is wrong. | player.md, physics-and-collision.md |
| `word_6BE2` (once read as a freeze timer) | `EnemyTransformTimer`, 660 frames from the utensil reward. While it runs, children on frames inside the remap ranges are shown remapped with their script held, other children animate normally, its low byte is ORed into ScriptFrameFlags, touching an enemy destroys it, and the value 7 sets a shake of 9. Enemies are not frozen. | items-and-scoring.md, entities.md |
| No free tally slot | Unreachable: at most 4 of the 20 slots are used. | items-and-scoring.md |
| Wind | Only level 0Fh has a wind script, at ds:2D76. | level-format.md 1.2, effects.md |
| MAP.SQZ layout | A 640x200 EGA planar picture with palette ds:B0E8h. The scroll window formula is proven, and the last shown frame is X = 639. | assets.md "World map", frontend.md S9 [W2-MAP] |
| 60 UNKNOWN DATA bytes | All classified. The largest was AdlibLevelTable, whose tail 0F85h..0FEEh is unreachable. | src/MODULE1.ASM |
| Asset count | 53 data files, not 61. | assets.md 10 |
| Stray graphic of tile ids without a tile word (was R12) | Deterministic: the 128 bytes at offset 27E20h of the expanded sprite sheet (`SceneHeapBase - 808h`). Only the trap fill (D1) puts such ids in a map. | proximity-trap-residue.md 7.4 |

## BLOCKER

None. The one former blocker (B1) is decided below.

## Decided

### D1 (was B1). Proximity-trap fill in levels 8 and 0Dh (7 traps) [SC-LEVEL 1, W2-TRAP]

**Decision: reproduce the C reference runtime with explicit fill tables** (policy (a),
proximity-trap-residue.md section 7, normative).

- **Determined by the original program and data.** `ResetLevelState` restores the trigger template
  at every level start and respawn, so a trap always fires with its bank cursor (+6) at FFFFh and
  never uses the saved rows. Each step fills the vacated row from fixed bank offsets: FFFFh, then
  0, 1, ... for step 1, and FFFFh - (k-1)*w onwards for step k. Offsets 0..2 are bank-header
  bytes (level 8: 5Bh 07h 12h; level 0Dh: 3Ah 0Fh 0Ah). The tile ids written then collide and draw
  like any cell. Ids without a tile word share one stray graphic, a fixed slice of the expanded
  sprite sheet (section 7.4). The shake, one firing per life, and the respawn restore and re-arm
  are fixed too.
- **Determined in the reference configuration (no EMS).** Level 0Dh's other 21 bytes are UNION.SQZ
  input-buffer residue that `LoadLevel` leaves behind. They are the same on every path into the
  level.
- **Dependent on the original machine's initial memory.** Level 8's other bytes hold whatever DOS
  memory contained before the game ran, and so does level 0Dh's residue under EMS. These are not
  reproduced.
- **Selected reference behaviour.** Fill bytes are given per level, width and step (section 7.3).
  Level 8 is zero except the header bytes; level 0Dh uses the 21 UNION bytes as constants. This is
  what the verified C translation and the native runtime produce. A native engine models no DOS
  memory, segments or load buffers.
- **Optional enhanced mode (bug fix, off by default).** Leave the vacated cells unchanged, as
  intended. It must be labelled, and it is excluded from lockstep comparison.

Evidence: static reading and oracle runs of the original routines (W2-TRAP). The difftest cases
`LoadLevel: level 8 / 13` compare C against the original over all conventional memory, and
`UpdateProximityTriggers: level 8h/Dh traps, fill step k` compare the fill steps.

## MINOR: decisions with a recommended default

| ID | Question | Known | Recommended policy | Source |
|---|---|---|---|---|
| M1 | Which password table | Codes depend on the BIOS seed and the CPU class. No ROM dumps of period machines are available. Whether the manual lists codes is external. | Seed 0020h, class 3: the reconstruction's native codes, which pre2_port also uses. Keep display and validation on one pair. | passwords.md [SC-HW O1, SC-INPUT 2] |
| M2 | Slow-tick phase at a given frame | `SlowTickCount` (18.2065 Hz) also runs during loads, menus and pauses, so its value at a gameplay frame depends on the machine. It selects the idle animation, and through that the rare ceiling push-out delay (`CeilingTileHeadBump`). | A deterministic native logical clock with a declared load-time model (timing.md section 9). | [SC-TIME] |
| M3 | First attract demo after start-up | The S1 wait records the user's inputs over the shipped demo seed at log offset 0, so the first demo on a real machine differs from the seed. | Replay the unmodified shipped seed. | frontend.md 9 [SC-FRONT O4] |
| M4 | Demo replay past a full log | Without a 55AAh terminator, replay reads the following DATA as run-length pairs. | Stop replay at the log end. | [SC-FRONT O5] |
| M5 | Demo determinism | `RandomSeed` and `VScrollDirtyStepPtr` are never reset, and the log does not record them, so the original can diverge from its own recording. | Carry the state over as the original does. Do not reset the seed per demo. | random.md [SC-LOOP, SC-PRES O1] |
| M6 | ES at loc_01C4 for `CurrentLevel >= 0Ah` | The fill target is not statically determined. The DATA and A000h cases have no effect. | Omit the 2070-byte FFFFh fill. | [SC-LOOP] |
| M7 | StartSoundEffect store race | An IRQ can arrive between the position store and the length store. | Treat the store as atomic. | audio.md [SC-TIME] |
| M8 | Unreachable cave target | `TryCaveTrigger` pans until the camera equals the target, with no failure exit. A target out of range would hang. | Shipped records are in range (camera.md). Clamp or assert. | [SC-PRES O4] |
| M9 | Initial world-map VRAM, window row 199 | The ring starts black (pre2_port capture). Row 199 is never written. | Black. | [W2-MAP] |

## MINOR: reachability only

The behaviour is specified exactly for each of these. A faithful port reproduces it, and only
the question of whether a player can ever trigger it is open.

| ID | Question | Source |
|---|---|---|
| R1 | A 7th simultaneous rope emitter: the overflow writes at 816Ah. Static estimate: at most 6. | entities.md [SC-ENT] |
| R2 | 7 terrain entities visible at once. Static estimate: at most 5. | [SC-ENT] |
| R3 | All 16 score pop-up slots (75..90) are busy when a tally item is touched, so the item is collected again the next frame. | items-and-scoring.md [SC-PROG] |
| R4 | A thrown weapon stays in the level 9 hit window and counts once per frame. | bosses.md [SC-BOSS 1] |
| R5 | Level 5 cave re-entry after the second fight. | bosses.md [SC-BOSS 3] |
| R6 | The hurt-lock quirk: a hazard tile within reach of an attack wind-up. | player.md [SC-PLAYER 2] |
| R7 | Step-table index >= 132 in `UpdateVerticalCamera`. The read-past bytes are documented. | camera.md [SC-PRES O2] |
| R8 | `VScrollActive` wraps after 256 consecutive trigger frames. | camera.md [SC-PRES O5] |
| R9 | Tile classes absent from all shipped levels: side classes 3 and 5..8, ground types 7 and above, ceiling 3 and above. | physics-and-collision.md [SC-PLAYER 3] |
| R10 | Projectile kinds 2 and 3, and item types 33h..38h on the big-bonus path. No data produces them. | [SC-PLAYER 4, SC-PROG] |
| R11 | Warps from levels 0Dh..0Fh, which would read past `WarpLevelTable`. No warp object exists there. | level-progression.md |
| R13 | Level 6 cave-trigger records are byte-identical to level 0's. They act only if the player's cell matches. | triggers.md [SC-PROG] |

## MINOR: naming, unused data and presentation detail

These do not affect behaviour. A reimplementation uses the numbers given.

| ID | Item | Source |
|---|---|---|
| N1 | Fiction names: the alt-mode vehicle, the boss creatures (gorilla, tree, minotaur), kind 1, some item sprites, the game-over scene frames and the map marker. The mechanics are complete; the names come from blues or pre2_port, or are neutral. | [SC-PLAYER 1, SC-BOSS 5, SC-ENT, SC-PROG, SC-FRONT O2] |
| N2 | Level 8 boss looks the same as level 2's (frames 195h..1A3h). Any palette difference was not checked. | [SC-BOSS 2] |
| N3 | Picture content of MENU/CASTLE/THEEND/TITUS/PRESENT. | [SC-FRONT O6] |
| N4 | ALLFONTS: the unreferenced tail 1FE0h..2920h and a 384-byte over-read by `RunCallbackMapScreen` (read as zeros); the use of glyphs >= 41 by the HUD. | assets.md 8 [SC-HW O3, O8] |
| N5 | Unread bytes: LZSS header bytes 8..13, the 64 trailing bytes of PRESENT, the "+1" byte of THEEND/SAMPLE, proximity trigger +9, entity +8, terrain-entity trailing bytes. | assets.md, level-format.md [SC-HW O4, O5, SC-LEVEL 5] |
| N6 | `LevelPropHeader`, now `CameraBandTopRow`: the authoring rule behind its values. The values are used verbatim. | camera.md [SC-LEVEL 3] |
| N7 | `GameOverPath` sets `PlayerFrameWord = 0Dh` and `BonusCompleteFlag` is set by the bonus reward. No reader was found for either. | [SC-LOOP] |
| N8 | The boss workspace A3F7h..A425h and `LastEffectTick` are never reset. The carry-over is documented. | game-state.md 4.3 [SC-LOOP] |
| N9 | Zero-width sprite at the left edge: it is marked drawn (gameplay, documented) and blitted with 0 visible bytes. | rendering.md [SC-PRES O6] |
| N10 | GC index 1 at `UpdateEffectParticles` entry: the ASM writes it before the loop and the C after. Pixels only. | [SC-PRES O3] |
| N11 | The menu idle timer starts after the fade-in. | frontend.md 3.1 [SC-FRONT O7] |
| N12 | Scan codes 74h and 79h..7Ch, which no standard AT key sends. The mapping is exact. | input.md [SC-INPUT 1] |
| N13 | The joystick algorithm is specified but was never executed in a test. | input.md [SC-INPUT 3] |
| N14 | Audio: device behaviour on a DSP 14h re-issue, the authored sample rate of SAMPLE.SQZ, and the comment on BOULA's B80 jump in native/audio.c, which the census does not support. | audio.md [SC-TIME] |
| N15 | R-paced loop durations are minima. The work time per iteration on the original machine is unspecified. | timing.md [SC-TIME] |
| N16 | The first LEVELI load in `ShowIntroBody` is discarded. | assets.md 5.4 [SC-HW O6] |
