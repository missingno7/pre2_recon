# Random number generators (specification)

Owner: semantic-closure worker PRES. Source of truth: src/MODULE2.ASM (`StepRandomSeed`,
`NextWindRandom`) and the call sites listed below. C: c/render.c `NextWindRandom`,
c/sprites.c `StepRandomSeed`. Evidence for the sequences: a Python model of both generators
(throwaway, scratchpad work/PRES/rng.py) run from the image values.

## 1. Summary

The game has exactly **two** generators. Both are fully deterministic, are never seeded from a
clock or input, and are shared by gameplay and decoration. Nothing else produces randomness
(checked: every `call StepRandomSeed`, `call NextWindRandom`, `call RandomDebrisFrame` in
src/; no `in 40h`, no BIOS time read feeds game state). The one machine-dependent value is not
a generator: `ComputePasswordCode` hashes the BIOS ROM bytes (`BiosSeed`) and `CpuClass` into
the level codes, which `BuildDecorList` also writes into decor frames (see
hardware-artifacts.md and the SC-INPUT/SC-HW specs).

| Generator | State | Reset | Output |
|---|---|---|---|
| `StepRandomSeed` ("seed") | `RandomSeed` word, ds:28C1, image 1234h | **never** (only writer is the routine itself) | AX = new RandomSeed |
| `NextWindRandom` ("mixer") | `WindRandA`, `WindRandB`, `WindRandC` bytes, `WindRandWord` word (ds:2CEC..2CF0), image 05h, 22h, 86h, E58Dh | at every level (re)start to the same values (`LevelStart` in MODULE1, after its `PresentFrame`, just before the first `MainFrameLoop` tick) | AL = new WindRandB, **AH = 0** |

Consequences for a reimplementation:

- The mixer is re-seeded at each level (re)start by `LevelStart`. The re-seed
  comes **after** `ResetLevelState` has drawn its 512 flake values, so the flake table of a
  fresh level depends on the mixer state left by the previous level, while the in-level
  gameplay stream starts identically every time.
- The mixer is **not** re-seeded at a checkpoint respawn (`RestartFromCheckpoint` calls
  `ResetLevelState`, 512 draws, and goes back into the main loop without the re-seed), so after
  a death the stream continues.
- `RandomSeed` runs from boot for the whole session: across levels, demos, game over and the
  front end. Its value at any moment depends on everything that consumed it before
  (fireflies and wandering children only, see section 4).
- Order of consumption is observable: every caller below must draw the same number of values in
  the same order within the frame (MainFrameLoop order, docs/specification/timing.md).

## 2. StepRandomSeed

```
RandomSeed = ror16(RandomSeed + 9248h, 3)      ; 16-bit add wraps; rotate right by 3
return RandomSeed
```

- Callers use the low bits only (`and al,7`, `and al,1Fh`, `and al,0Fh`).
- From 1234h the sequence has no tail and a cycle of 63331 values. First outputs: 948Fh,
  E4DAh, 4EE4h, 9C25h.
- The existing source comment ("AX is clobbered") understates the contract: AX is the
  result and callers consume it.

## 3. NextWindRandom

```
W = W + A                       ; 16-bit, A zero-extended
A = A + 3 + high(W)             ; 8-bit wrap, uses the NEW W
B = 2 * (B + C) + A             ; 8-bit wrap, uses the NEW A
C = C xor A xor B               ; NEW A and NEW B
return AX = 00:B
```

- Preserves BX, CX, DX, DS (pushes them); clobbers AX and flags.
- AH = 0 on return always. A consequence: `and ah,7` after the call in `UpdateWanderingChild`
  (loc_79A7) is a no-op, and callers that `cbw`/use AX get 0..255.
- From the level seed (05h, 22h, 86h, E58Dh): tail 8, cycle 1,050,480 calls. First outputs:
  3Dh, FCh, B0h, 23h, E4h, 36h, 5Eh, FBh.
- `RandomDebrisFrame` wraps it with rejection sampling:
  `repeat r = mixer() & 7Fh until r < 5Fh; return 2080h + r` (uniform over 0..5Eh, on average
  128/95 = 1.35 mixer calls). The 2000h bit is the render-slot drawn flag preset (see
  rendering.md 3.4).

## 4. Consumer table

Per-frame position: the MainFrameLoop step that runs the consumer (game-loop.md 4.1 numbering,
identical to rendering.md 2). "Gameplay" means the drawn value changes state that collision, contacts, AI,
scoring or the camera read; "visual" means only pixels and decorative state depend on it.

| Consumer (label) | Generator | Draws per call | Condition | Use | Gameplay/visual |
|---|---|---|---|---|---|
| `ResetLevelState` loop loc_527A | mixer | 512 (256 x 2; the first of each pair is discarded) | every level setup, respawn and level exit | `FlakeTable[i] = r2 * 0101h` | visual (but it advances the shared mixer: gameplay-observable order) |
| `UpdateFireflies` loc_54D2..loc_5515 | seed, mixer, mixer, seed | 4 per retarget | firefly timer went negative | timer = (s&7)+3; step dir x/y = m&0Fh; speed x = s&1Fh | visual |
| `UpdateWanderingChild` loc_79A7..loc_79DB | seed, mixer, mixer, seed | 4 per re-plan | child timer below 0 | like fireflies, but timer = (s&0Fh)+3, unscaled coordinates, Y bias +32h, no flee | gameplay |
| `SpawnDriftParticle` loc_6CBC | mixer | 1 | a free slot was found | X velocity = -(m&0Fh)*8 | gameplay (contact object) |
| `SpawnFallingParticle` loc_6D06 | mixer | 1 | a free slot was found | X = (m&7Fh) - 10h | gameplay |
| `UpdateLevel5Sequence` loc_6ED4 | mixer | 1 | per projectile spawn | X offset from m&7Ch, sign from bit 2 | gameplay |
| `UpdateLevel5Sequence` loc_6F0F | mixer | 2 | `Level5StepsLeft` counted to 0 | next delay (m&0Fh)*8, speed (m&0Fh)*8 + 40h | gameplay |
| `SpawnChildRandomY` | mixer | 1 | after `SpawnChildWhenVisible` succeeded | spawn Y -= m&3Fh | gameplay |
| `ProcessPlayerContacts` loc_8582 | mixer | 1 | bounce contact with [si+0Eh] >= 80h | bit 0: knock velocity +20h or -20h (and ShakeMagnitude = 7) | gameplay |
| `TickCellChangeTimer` loc_8A90 | mixer | 1..n (repeat while m&7 = 0) | cell-change record fires | burst frame 6Eh + (m&7) = 6Fh..75h | gameplay (frame selects pickup kind) |
| `TickCellChangeTimer` loc_8B40 | `RandomDebrisFrame` | 1 call (>= 1 mixer) | debris spawn | debris frame | gameplay (debris are contact objects) |
| `SpawnFourDebrisParticles` loc_94FF | `RandomDebrisFrame` | 4 calls | per call | debris frames | gameplay |
| `UpdateWindAndFlakes` loc_39C4 | mixer | 3 | `SnowWind != 0` after the script step | replace one flake: index m1, word m2:m3 | visual |
| `RunGameOverScreen` loc_9BAC, loc_9BD4 | mixer | 8 (one per letter) | once at screen start | letter speeds (m&7; a 0 becomes 1 for the first four letters GAME and stays 0 for OVER) | visual |

Notes:

- Fireflies and wandering children share the **seed** generator; a firefly that retargets in a
  frame changes the values a wandering child gets later in the same frame (`UpdateObjects`
  runs at step 3, `UpdateFireflies` at step 20, so the firefly draws of frame N precede the
  child draws of frame N+1). Fireflies are therefore gameplay-relevant through the shared
  stream even though their own positions are not.
- Likewise the flake replacement (3 mixer draws per frame while wind blows, level index 0Fh
  only, see effects.md 5) and the `ResetLevelState` flake fill shift every later gameplay draw
  of the mixer.
- `WanderStepX`/`WanderStepY` (SC-ENT name `WanderStepX`/`WanderStepY`) are scratch written before
  being read inside each of the two retarget routines; there is no data flow between them.

## 5. Rule for a native engine

Both generators belong to the simulation. A renderer, an interpolator or a replayed frame
must never call them. Every consumer in the table, including the visual ones (fireflies, flake
replacement, game-over letters, the flake fill), must run once per original call in the
original order, even when the native presenter draws nothing or draws the frame several times.

## 6. Uncertainty

- Demo determinism: the attract demos replay recorded input, but `RandomSeed` is not reset
  before a demo, so wandering-child behaviour in a demo depends on how many firefly/child
  retargets happened since boot. Whether the shipped demos contain a seed-dependent
  wandering child was not checked (no level data scan done for this). See the ledger
  (evidence/SC-PRES.md, Open).
