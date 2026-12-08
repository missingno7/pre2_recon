# Native reimplementation readiness report

Branch `semantic-closure`. This report covers the semantic-closure pass over the matching reconstruction
and its finalization:
- all the data is named;
- the game is specified by subsystem;
- two independent adversarial reviews attacked the specification, and all their findings are resolved;
- the one decision the evidence could not make, the proximity-trap fill, is now taken.

## Assessment

**A direct native implementation is possible without further reverse engineering or guessing.**

Every behaviour of the shipped game is specified in this directory, down to exact constants, orders,
signedness, wraps and quirks. Each claim points back to the source labels it was derived from.

**No blocker remains.** The former blocker B1, the proximity traps of levels 8 and 0Dh, is decided
(unresolved.md D1; proximity-trap-residue.md section 7):
- The traps reproduce the C reference runtime through explicit fill tables per level, width and step.
- The native engine models no DOS memory, segments or load buffers.
- The intended behaviour is available only as a labelled, optional bug-fix mode.

**Every other open item is MINOR**, of one of these kinds:
- **Reachability:** can a player ever hit a corner whose behaviour is fully specified?
- **Fiction names:** the mechanics are complete, and only the in-game name is uncertain.
- **Unused bytes.**
- **Machine-dependent detail with a stated default:** passwords, the slow-tick phase, the first
  attract demo.

None of them needs a guess to implement the game.

## Semantic completeness and the strength of the evidence

These are two different claims, and this report keeps them apart.

**Semantic completeness** means that nothing a native implementer needs is left unspecified or
ambiguous:
- every routine and data object of the program has a contract;
- every content type has a defining document;
- every open question has a policy.

That claim is about the specification, and it holds as stated above.

**The evidence that the specification is right** comes in different strengths:

| Evidence | What it establishes | Limits |
|---|---|---|
| Byte-exact rebuild (`tools/verify.py`) | The source **is** the program: every instruction and data byte equals the original. | It says nothing about what the comments and documents claim. |
| Differential tests (`tools/difftest.py`, 5864 cases) | For each case, the C translation and the original ASM produce identical memory, registers, VGA state and DOS/port logs from the same constructed state. This includes long lockstep frame runs on real levels, whole-memory LoadLevel comparisons for six levels (8 and 0Dh among them), and the trap fill steps of levels 8 and 0Dh. | **Strong evidence of equivalence, not a proof.** It covers the states the cases construct. Across all cases the original executes 90.1 % of the routine instructions (measured 2026-10-13 before the 6 cases added here; docs/completeness.md, `tools/coverage.py`). A path no case reaches, or an input combination not constructed, is covered only by reading the code. |
| Oracle runs (Unicorn, original code, constructed state) | They settle specific questions: the trap residue, the world-map window, password hashes. | They apply only to the questions asked. |
| Static reading plus two adversarial reviews | The specification documents agree with the source. Each review spot-checked at least 8 implementation-critical claims per document, and all 76 findings are resolved. | **Sampled, not exhaustive.** A document error may remain. Where a document and `src/` disagree, `src/` is the authority, and the labels cited in every section lead back to it. |
| Static derivation only | Facts not executed in any test: the EMS configuration, the joystick algorithm (N13), the trap tiles' stray graphic slice (proximity-trap-residue.md 7.4) and machine-dependent defaults. | Each one is marked where it is stated. |

**How to use this when implementing:**
- When a document seems wrong, read the cited routine in `src/`.
- When behaviour must match exactly, compare in lockstep against the C reference. It is the
  executable oracle in the reference configuration: Sound Blaster, no EMS/XMS.

## Work completed

**Data model**
- About 230 placeholder names were replaced by names supported by evidence.
- No address placeholder is left: no `sub_`, `byte_`, `word_`, `dword_`, `cvar_` or `unused_`
  label. Only local jump labels keep `loc_XXXX`.
- No `; UNKNOWN` row is left.
- No DATA comment claims "purpose unknown". The finalization corrected the generated comments that
  still did:
  - The key flags are written by `KeyboardIsr`.
  - The level header fields are written by the `LoadLevel` block copy.
  - Template-backed fields are restored by `ResetLevelState`.
- The finalization also classified tables the comment generator had missed because they are
  referenced by literal address:
  - `AttributePaletteRegs`, `VgaProbePalette`, `LevelPaletteBank` (13 DAC blocks, one with no reader);
  - `DecimalDigitBuffer`, `PowersOfTen`, `BonusLetterPositions`;
  - `WeaponOverlayRows`, `LevelTemplate`;
  - `DarkPalette`, `PresentMorphPalette`, `GameOverPalette`, `GameOverLetters`,
    `GameOverOrbitPaths`;
  - `CodeScanCharTable`, `WorldMapPalette`, `MapScreenPalette`.
- Numeric table rows that were mislabelled as text are now hex.
- `include/RECORDS.INC` holds the record layouts:
  - render slots and their regions;
  - children, particles and pop-ups;
  - the entity arena and its flags;
  - chain dots and terrain entities;
  - cave, proximity, cell and effect-source records;
  - the boss pose and level-5 projectiles;
  - the player-record overlay.

**Specification (27 documents)**
- The simulation contract: the tick order of `MainFrameStep`, with every ordering dependency
  (game-loop.md).
- The ownership, lifetime and reset of every piece of global state (game-state.md).
- The timing domains (timing.md).
- One document per subsystem: input, player, physics, entities, enemies, bosses, items, triggers,
  progression, camera, rendering, animation, effects, random, audio, frontend, passwords, assets,
  level format.
- hardware-artifacts.md classifies the historical machine artifacts.
- glossary.md: one meaning per term. The label word "debris", which has three unrelated meanings,
  is resolved into three terms.
- unresolved.md is the debt ledger, with a policy or a decision for every item.

**Separation of simulation and presentation**
rendering.md classifies every step of the tick as one of SIM, DRAW, RNG or HUD. The renderer can run
repeatedly without advancing gameplay or the RNG, with these exceptions, which are gameplay rules:
- `DrawSpriteObjects` increments `SpritePassCounter`, the gameplay frame counter.
- It sets the drawn bit (2000h), which gates the next tick's contacts and culling. The 320x176
  sprite window is therefore a gameplay rule.
- It decrements the blink and hurt countdowns.
- `UpdateHud` awards extra lives.
- `RedrawOverlayTiles` sets `GridDirtyFlag`.

A native renderer must move these into the simulation step.

**Assets**
- assets.md covers every codec and format of the 53 shipped data files, including the world map.
- `tools/content.py` decodes the SQZ files deterministically, using only the Python standard
  library.
- `content-manifest.json` is the generated content inventory: 16 levels and the frontend scenes,
  with every content type mapped to its contract (`coverage.ok`).

**Evidence**
- `evidence/*.md` holds the 15 investigation and review ledgers. They use the names that were
  current when each was written.
- Every source change was verified byte-exact.
- The differential suite and the native host build were run after each batch.

## Discoveries and corrected assumptions

**Timing**
- A frame is 3 PIT ticks: **24.2754 Hz**, or 21.882 Hz with the AdLib sample player.
- The PIT ticks at 72.826 Hz. The slow tick runs at 18.2065 Hz.
- The music is clocked by the Sound Blaster block (50.02 Hz), independent of the frame rate.
- There is no catch-up after a late frame.
- The only wall-clock value read during gameplay is the slow tick, which drives the idle animation.

**Units**
- Positions are whole pixels.
- Velocities are 1/16 px per frame.
- Y is the bottom anchor of a sprite.

**Input**
- InputLook (keypad 5) plays the look-around animation and pans the camera.

**Passwords**
- `code(i) = rol16(((i xor 55A3h) * seed) & FFFFh, CpuClass)`, with `i = stage + 10*expert`.
- The cheat is two rejected histories, `DEAD C0DE F00D` or `ADDE C0DE F00D`, followed by `00NN`.

**Level data and items**
- `WarpLevelTable[6] = 0` marks a two-part stage for the percentage totals. It is a latent table
  entry, never a warp target.
- `EnemyTransformTimer` (the utensil reward, 660 frames) remaps enemy frames, and touching an enemy
  then destroys it. It does not freeze enemies.
- Wind exists only in level 0Fh.
- Score carries over after the ending and CASTLE.
- `RandomSeed` is never reset.

**Trap residue (decided)**
- `LoadLevel` pushes and pops `NextFreeSegment` with the wrong segment around the backdrop load,
  which moves the pristine bank.
- `ResetLevelState` discards the trap cursors, so the traps fill from residue.
- Level 0Dh's residue is deterministic UNION.SQZ bytes. Level 8's depends on DOS memory.
- The specification fixes the C reference's bytes as explicit tables.
- The tiles without a graphic that the fill writes take one stray graphic. It is a fixed slice of
  the expanded sprite sheet, so it is deterministic (former R12).

**Rendering**
- Chain dots, particles and fireflies are OR-plotted.
- Every effect particle lives one tick.
- A blinking sprite is drawn as a black silhouette three passes in four.
- The sprite right-edge test is an exact signed 16-bit test.

**World map**
- MAP.SQZ is a 640x200 EGA planar picture.
- The window shows map columns `X-320..X-9`, displaced up one row. The last frame is X = 639.

**Corrections from the adversarial reviews** (W2-REVA, W2-REVB: 76 findings, all resolved)
- the EndSignal writer;
- the video-mode line counts;
- traction, not slopes, for ground types 2..4;
- the hit points and score class in the entity record;
- the 16-entry THEEND fade;
- the startup palette;
- a missing power-up piece in level 0;
- the level-5 6a/6b fall-through;
- the warp-out tally reset;
- the naming of render slots 75..90;
- several source comments.

## Resolved discrepancies with the other projects

The other projects were used as hypotheses only. Each ledger's Discrepancies section gives the
claim, the original's behaviour and the evidence. The main ones:

| Project | Wrong claim | Original |
|---|---|---|
| pre2_port | 70/3 Hz tick | 24.2754 Hz frames from PIT ticks |
| pre2_port | "12.4 fixed" positions | whole pixels; velocities 1/16 px |
| pre2_port | UpdateHud and RedrawOverlayTiles are pure rendering | both change state |
| pre2_port | ds:6BE2 is a scale or zoom value | EnemyTransformTimer |
| pre2_port | camera-shake direction and growth | vertical, decaying |
| pre2_port | firefly targeting | steered toward the player |
| pre2_port | percentage rules | as in items-and-scoring.md |
| blues | 30 Hz gameplay | 24.2754 Hz |
| blues | idle timer in PIT ticks | slow ticks since the last front end |
| blues | no MODE or ENTER CODE screens | both exist |
| blues | TITUS can be skipped | it cannot |
| blues | missing InputLook | keypad 5 look-around |
| blues | wanderer path | randomly re-planned |
| blues | sine and cosine tables | swapped |
| blues | chain-dot pool bound | the original has none |
| blues | boss gauge X, defeat velocity, guard frames | as in bosses.md |
| blues | traps fill with the saved rows | they fill with residue (the reference tables) |
| blues | signed trigger test | unsigned |
| blues | trap re-arm on respawn missing | it re-arms |

## Remaining blockers

None.

The former B1 is decided (unresolved.md D1). What could not be settled from the evidence is the
level-8 memory contents on a real DOS machine. It is recorded as historical uncertainty
(proximity-trap-residue.md section 8) and does not affect the specified behaviour.

## Evidence of completeness

- **Binary:** `python tools/verify.py` reports an exact program image and MZ header.
- **Source:**
  - 0 `; UNKNOWN` rows.
  - 0 address-placeholder labels.
  - 0 DATA comments claiming an unknown purpose.
  - No placeholder name appears in this directory, except in unresolved.md's record of what was
    resolved.
- **Translation:**
  - `python tools/difftest.py` reports 5864 of 5864 cases equal. This is strong evidence; see the
    section above for what it does not prove.
  - `tools/coverage.py` reports no unresolved routine.
- **Content:** `python tools/content.py --manifest ...` reports 16 levels with coverage ok. Every
  effect, item, entity kind and special sequence has a contract.
- **Reviews:** two independent adversarial reviews covered all 25 subsystem documents. All 76
  findings are resolved, and two needed no edit because the point was already stated elsewhere.
- **Open items in unresolved.md:**
  - 0 BLOCKER;
  - 1 decided (D1);
  - 37 MINOR:
    - 9 policy defaults;
    - 12 reachability questions;
    - 16 naming, unused-data and presentation items.

## Reading order

README.md lists all documents, from game-loop.md and game-state.md through unresolved.md. For a
first native build, read:

1. game-loop.md
2. game-state.md
3. timing.md
4. player.md and physics-and-collision.md
5. entities.md and enemies.md
6. rendering.md
7. level-format.md and assets.md
8. level-progression.md
9. unresolved.md: take the M1 password default, and implement D1 from
   proximity-trap-residue.md section 7.
