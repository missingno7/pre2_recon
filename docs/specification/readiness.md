# Native reimplementation readiness report

Branch `semantic-closure`. This report covers the semantic-closure pass over the matching reconstruction.
That pass named all the data, specified the game by subsystem, attacked the specification with two
independent reviews, and settled the open blockers or reduced each one to a decision the evidence
cannot make.

## Assessment

**A direct native implementation is now possible without further reverse engineering.**

Every behaviour of the shipped game is specified in this directory, to the level of exact constants,
orders, signedness, wraps and quirks. Each claim points back to the source labels it came from. In
the reference configuration (Sound Blaster, no EMS/XMS) the executable oracle covers all of it:

- the ASM rebuilds byte-exact;
- the verified C translation agrees with the ASM in 5858 of 5858 differential cases.

**One decision remains, and it is a product decision rather than a reverse-engineering gap.**
The proximity traps of levels 8 and 0Dh read memory that the program never writes (unresolved.md B1).
For level 8 that memory holds whatever DOS left there, so its contents cannot be known from the
program or the data. The specification gives three policies and recommends one, so an implementer is
never left to guess.

**Every other open item is MINOR**, of one of these kinds:

- **Reachability:** is a fully specified corner ever hit?
- **Fiction names:** the mechanics are complete; only the in-game name is uncertain.
- **Unused bytes.**
- **Machine-dependent detail with a stated default:** passwords, the slow-tick phase, the first
  attract demo.

None of these needs a guess to implement the game.

## Work completed

**Data model**
- About 230 placeholder names were replaced by evidence-based names.
- No address placeholder is left: no `sub_`, `byte_`, `word_`, `dword_`, `cvar_` or `unused_`
  label. Only local jump labels keep `loc_XXXX`.
- The 60 unclassified DATA bytes are classified (AdlibLevelTable, with an unreachable tail).
- `StartupDacTable` is labelled.
- `include/RECORDS.INC` holds the record layouts:
  - render slots and their regions;
  - children, particles and popups;
  - the entity arena and its flags;
  - chain dots and terrain entities;
  - cave, proximity, cell and effect-source records;
  - boss pose, level-5 projectiles;
  - the player-record overlay.

**Specification (27 documents, about 8500 lines)**
- The simulation contract: the tick order of `MainFrameStep`, with every ordering dependency
  (game-loop.md).
- The ownership, lifetime and reset of every piece of global state (game-state.md).
- The timing domains (timing.md).
- One document per subsystem: input, player, physics, entities, enemies, bosses, items, triggers,
  progression, camera, rendering, animation, effects, random, audio, frontend, passwords, assets,
  level format.
- hardware-artifacts.md classifies the historical machine artifacts.
- glossary.md has 159 terms, each with one meaning.
- unresolved.md is the debt ledger, with a policy for every item.

**Separation of simulation and presentation**
rendering.md classifies every step of the tick as one of SIM, DRAW, RNG or HUD. The renderer can run
repeatedly without advancing gameplay or the RNG, with these exceptions, which are gameplay rules:

- `DrawSpriteObjects` increments `SpritePassCounter`, the gameplay frame counter.
- It sets the drawn bit (2000h) that gates the next tick's contacts and culling. The 320x176 sprite
  window is therefore a gameplay rule.
- It decrements the blink and hurt countdowns.
- `UpdateHud` awards extra lives.
- `RedrawOverlayTiles` sets `GridDirtyFlag`.

A native renderer must move these into the simulation step.

**Assets**
- assets.md covers every codec and format of the 53 shipped data files, now including the world map.
- `tools/content.py` decodes the SQZ files deterministically with the standard library only.
- `content-manifest.json` is the generated content inventory: 16 levels and the frontend scenes,
  with every content type mapped to its contract (`coverage.ok`).

**Evidence**
- `evidence/*.md` holds the 15 investigation and review ledgers. They use the names that were current
  when each was written.
- Every source change was verified byte-exact.
- The differential suite and the native host build were run after each batch.

## Discoveries and corrected assumptions

**Timing**
- A frame is 3 PIT ticks: **24.2754 Hz** (21.882 Hz with the AdLib sample player).
- The PIT ticks at 72.826 Hz and the slow tick runs at 18.2065 Hz.
- The music is clocked by the Sound Blaster block (50.02 Hz), independent of the frame rate.
- There is no catch-up after a late frame.
- The only wall-clock value read in gameplay is the slow tick (the idle animation).

**Units**
- Positions are whole pixels.
- Velocities are 1/16 px per frame.
- Y is the bottom anchor of a sprite.

**InputLook (keypad 5)** plays the look-around animation and pans the camera.

**Passwords**
- `code(i) = rol16(((i xor 55A3h) * seed) & FFFFh, CpuClass)`, with `i = stage + 10*expert`.
- The cheat is two rejected histories, `DEAD C0DE F00D` or `ADDE C0DE F00D`, followed by `00NN`.

**Level data and items**
- `WarpLevelTable[6] = 0` marks a two-part stage for the percentage totals. It is not a warp.
- `EnemyTransformTimer` (the utensil reward, 660 frames) remaps enemy frames, and touching an enemy
  then destroys it. It does not freeze enemies.
- Wind exists only in level 0Fh.
- Score carries over after the ending and CASTLE.
- `RandomSeed` is never reset.

**Trap residue**
- `LoadLevel` pushes and pops `NextFreeSegment` with the wrong segment around the backdrop load, which
  moves the pristine bank.
- `ResetLevelState` discards the trap cursors, so the traps fill with residue (proximity-trap-residue.md).

**Rendering**
- Chain dots, particles and fireflies are OR-plotted.
- Every effect particle lives one tick.
- A blinking sprite is drawn as a black silhouette three passes in four.
- The sprite right-edge test is an exact signed 16-bit test.

**World map**
- MAP.SQZ is a 640x200 EGA planar picture.
- The window shows map columns `X-320..X-9`, displaced up one row; the last frame is X = 639.

**Corrections from the adversarial reviews** (W2-REVA, W2-REVB: 76 findings, 67 fixed in the documents)
- the EndSignal writer;
- the video-mode line counts;
- traction (not slopes) for ground types 2..4;
- the hit points and score class in the entity record;
- the 16-entry THEEND fade;
- the startup palette;
- a missing power-up piece in level 0;
- several source comments.

## Resolved discrepancies with the other projects

The other projects were used as hypotheses only. Each ledger's Discrepancies section gives the claim,
the original's truth and the evidence. The main ones:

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
| blues | traps fill with the saved rows | they fill with residue |
| blues | signed trigger test | unsigned |
| blues | trap re-arm on respawn missing | it re-arms |

## Remaining blockers

- **B1:** the proximity-trap residue in levels 8 and 0Dh. It is evidence-limited: the level-8 bytes
  depend on DOS memory contents that no program or data file determines, and project policy forbids
  observing a real run. Recommended policy: (a) match the verified C and native runtime.

Nothing else.

## Evidence of completeness

- **Binary:** `python tools/verify.py` reports an exact program image and MZ header.
- **Labels:**
  - 0 `; UNKNOWN` rows remain.
  - 0 address-placeholder labels remain.
  - No placeholder name appears in this directory except in unresolved.md's record of what was resolved.
- **Translation:** `python tools/difftest.py` reports 5858 of 5858 cases equal. `tools/coverage.py`
  reports no unresolved routine.
- **Content:** `python tools/content.py --manifest ...` reports 16 levels with coverage ok. Every
  effect, item, entity kind and special sequence has a contract.
- **Reviews:** two independent adversarial reviews covered all 25 subsystem documents, and their
  corrections are applied.
- **Open items:** unresolved.md lists 1 BLOCKER and 38 MINOR items:
  - 9 policy defaults;
  - 13 reachability questions;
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
9. unresolved.md (decide B1 and M1 first)
