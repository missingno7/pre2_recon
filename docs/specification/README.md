# Prehistorik 2: specification for a native reimplementation

This directory is the behavioural specification of PRE2.EXE, derived from the byte-exact
reconstruction in `src/` (the authority), the verified C translation in `c/` (differentially
equal to the ASM in 5864 cases, `tools/difftest.py`) and the shipped data files. It describes
what a clean native implementation must do. It does not describe a new engine, and it does
not replace the source: every section names the routines and data it was derived from, and
those labels are the way back to the evidence.

Unless a document says otherwise, the statements in this directory are proven from the
original instructions and data. Inferences are marked as such. Every open question is in
`unresolved.md`, which also gives a policy where one is needed.

## Conventions

- **Levels.** `CurrentLevel` is a 0-based level id from 0 to 0Fh. It selects the file:
  ids 0..8 load `LEVEL1`..`LEVEL9`, and ids 9..0Fh load `LEVELA`..`LEVELG`. A *stage* is the 1-based number the
  player sees on the HUD, in passwords and on the map. Some stages consist of two level ids,
  and some level ids are bonus rooms. level-progression.md section 3 gives the full table.
- **Numbers.** Hex is written with a trailing `h`, or with `0x` inside C-flavoured
  formulas. `ds:XXXX` is an offset in the DATA segment and `cs:XXXX` an offset in the code
  segment.
- **Units.**
  - Positions are whole pixels in world coordinates. Y is the bottom anchor of a sprite.
  - Velocities are 1/16 pixel per frame (`pos += vel sar 4`).
  - Tiles are 16x16 pixels.
  - A *frame* is one gameplay tick (timing.md). It is not a video refresh.
- **Names.** Identifiers in backquotes are labels in `src/*.ASM`. The C translation uses
  the same names, and its `DS_`/`CS_` constants are generated from those labels.
- **Quirks.** Original bugs and oddities are part of the specification. The keywords
  *quirk*, *stale*, *wraps*, *unsigned*, *reads past* and *wrong segment* mark them, and
  hardware-artifacts.md separates the machine artifacts that a port may drop.

## Reading order

1. **game-loop.md:** program lifecycle, the per-frame tick order and every ordering
   dependency.
2. **game-state.md:** all global state, who owns it, when it is reset and what carries over.
3. **timing.md:** the clock domains (PIT, frame, slow tick, retrace, audio). Read it before
   writing a main loop.
4. **input.md:** keys, joystick, logical inputs, hotkeys and the demo log.
5. **player.md**, then **physics-and-collision.md:** the player state machine, its movement,
   and tile collision.
6. **entities.md**, then **enemies.md** and **entity-kinds.json:** the entity arena,
   children, pools and per-kind behaviour.
7. **bosses.md:** bosses and the scripted level sequences.
8. **items-and-scoring.md**, **triggers.md** and **level-progression.md:** pickups,
   score, lives, cave passages, traps, secret cells, exits, warps, death and game over.
   **progression.json** is the machine-readable form.
9. **camera.md**, **rendering.md**, **animation.md** and **effects.md:** presentation, and
   the proof that it is separable from simulation, with the exceptions that are gameplay
   rules: the drawn bit and the sprite pass counter.
10. **random.md:** the generators, their seeds and every consumer.
11. **audio.md:** the music tracker, sound effects, samples and output devices.
12. **frontend.md** and **passwords.md:** every non-gameplay screen, the attract demo,
    level codes and the code cheat.
13. **assets.md** and **level-format.md:** file formats, codecs, palettes, tiles, sprites
    and the per-level static data. `tools/content.py` extracts the data deterministically.
14. **content-manifest.json:** a generated inventory of all 16 levels and the frontend
    scenes, with every content type mapped to the document that defines its behaviour
    (`python tools/content.py --manifest docs/specification/content-manifest.json`).
15. **hardware-artifacts.md:** what is historical machine behaviour and what is game.
16. **glossary.md:** game terms and the source names they map to.
17. **unresolved.md:** what is still open, why, and the recommended policy.
18. **readiness.md:** the closure report and the assessment of native readiness.

## Index

| File | Content |
|---|---|
| game-loop.md | lifecycle, MainFrameStep order, dependencies |
| game-state.md | global state ownership, lifetimes, resets |
| timing.md | PIT, frame, slow tick, retrace, audio rates; no catch-up |
| input.md | scan codes, joystick, logical inputs, demo log |
| player.md | player record, states, attack, hurt, death |
| physics-and-collision.md | velocities, gravity, tile classes, slopes |
| entities.md | entity arena, children, particles, pop-ups, terrain entities |
| enemies.md, entity-kinds.json | kinds 0..12 |
| bosses.md | boss fights and the scripted sequences of levels 5 and 9 |
| items-and-scoring.md | item types, score, lives, tally, HUD |
| triggers.md | cave passages, proximity reveals, secret cells |
| proximity-trap-residue.md | the trap-cursor reset bug and its consequence |
| level-progression.md, progression.json | level graph, exits, warps, game over |
| camera.md | following, bands, shake, cave pans |
| rendering.md | page flipping, draw order, sprite window, separation |
| animation.md | animated tiles and sprite scripts |
| effects.md | particles, fireflies, wind, flakes, palette fades |
| random.md | RandomSeed and the wind RNG |
| audio.md | tracker, effects, sample bank, devices |
| frontend.md | menus, map, intro, ending, game over, demo |
| passwords.md | code formula, ENTER CODE, the cheat |
| assets.md | SQZ codecs, pictures, palettes, sprites, fonts, the world map |
| level-format.md | level file layout, per-level tables |
| content-manifest.json | generated content inventory |
| hardware-artifacts.md | historical machine artifacts |
| glossary.md | terminology registry |
| unresolved.md | open questions and their policies |
| readiness.md | readiness report: what was done, what changed, what remains |

## Evidence

- `evidence/*.md` are the investigation ledgers behind these documents. Each one lists
  what was resolved and how, the terms it introduced, the discrepancies it found with the
  other projects, and what it left open.
- The proofs live in the reconstruction itself: the comments in `src/*.ASM` and
  `include/RECORDS.INC`, and the differential tests in `tests/`.
- Some documents and ledgers cite `build/...` files: rename proposals, audits and listings.
  These are local working files and are not committed. The proposals are already applied to
  `src/`, and the documents restate every result they cite, so the citations are provenance only.
- The other projects, `pre2_port` (Python) and cyxx/blues `p2` (C), were treated as sources
  of hypotheses only. Each document lists where they disagree with the original.
