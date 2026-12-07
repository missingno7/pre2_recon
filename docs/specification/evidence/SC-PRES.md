# SC-PRES ledger: rendering/presentation, camera, visual effects, animation, RNG

Specs: docs/specification/rendering.md, camera.md, effects.md, animation.md, random.md.
Proposal: build/proposals/SC-PRES.txt (10 renames, 1 define, 19 classifications, notes and
contract comments; `apply.py --dry` parses it, 65 directives). Names below are the proposed
ones.

## Resolved

| # | Question | Answer | Evidence |
|---|---|---|---|
| R1 | Can a native engine render one simulation state repeatedly without advancing gameplay or RNG? | Yes, once the state work inside drawing routines runs once per original call in the simulation: sprite visibility pass (SnowFrameTick, blink, drawn/flash), particle move+free, fireflies and flakes (RNG, wind script, SnowWind), tile animation and GridDirtyFlag, HUD extra life, shake, effect list, transition side effects, fade controller. The image is then a function of a snapshot taken before `UpdateLevelState`. | rendering.md 1, 2, 7 |
| R2 | Classification of every drawing-phase effect (Q1) | Table of the 27 MainFrameLoop steps with classes 1..7; every class 2/3/5 effect with state, tick position and consumer | rendering.md 2 |
| R3 | Who increments the gameplay frame counter? | Only `DrawSpriteObjects` (`inc word SnowFrameTick`), once per pass; gameplay readers (parity/modulo, rendering.md 5.1) plus 16-bit cooldown stamps (loc_80F7, loc_8AB1) and `UpdateProximityTriggers` (ds:[6BD5h]). Extra passes: cave trigger +1, iris 48, death bounce 60, tally/intro/game over | MODULE2 DrawSpriteObjects; xref of all readers; rendering.md 5.1 |
| R4 | Blink semantics | +11h decremented (saturating) for every non-empty slot each pass, culled or not; while nonzero, 3 of 4 passes draw a **black silhouette** (clear pass only, PlanePassMode 0), not nothing; drawn flag still set. The source comment "0 = skip" is wrong about pixels | `SpriteObjectLoop` loc_2757..loc_2761; `DrawSpriteMirrored` loc_2963 (`or al,al / je` after the clear pass) |
| R5 | Right-edge cull test | Exact signed 16-bit `left + w < 0` (`add cl,dl / adc ch,0 / jns`); the source comment's "8-bit carry, exact only for abs(left) < 256" is wrong; C agrees with the ASM | MODULE2 loc_27AE; c/sprites.c draw_object |
| R6 | RNG spec (Q2) | Two generators, formulas, cycles (seed 63331; mixer tail 8, cycle 1,050,480), reseed points (mixer at each level start after the flake fill, not at respawn; seed never), 14-row consumer table | random.md; StepRandomSeed, NextWindRandom, LevelRestart sequence (MODULE1 after PresentFrame) |
| R7 | NextWindRandom AH | Always 0 on return; `and ah,7` in UpdateWanderingChild is a no-op | NextWindRandom (`mov ah,0` kept through the routine) |
| R8 | Camera algorithm, units, sampling, consumers (Q3) | Full pseudo-code of horizontal/vertical follow, band, step tables (exact ranges from the image), primitives, look-around, entry, cave; sampled once at step 13 | camera.md; UpdateVerticalCamera, UpdateHorizontalCamera, ScrollView* |
| R9 | word_78C4 / table choice | Pointer to the dirty-grid step table: image 794Ah (coarse), 78C6h after a real game start on CpuClass >= 3; demo path jumps to loc_8F29 past the store | MODULE3 loc_8EFD..loc_8F29, 9503 |
| R10 | Step-table reads past | Index is an unbounded unsigned pixel distance: >= 132 reads the next table, >= 264 reads JumpArcVelTable (BFh..) | UpdateVerticalCamera loc_572E/loc_576A; image |
| R11 | Animation formats and where frames advance (Q4) | Player: one jump, clears 6000h; child: chained jumps, +138h, preserves 6000h, `word_6BE2` remap freezes the pointer; intro: one jump, &1FFFh (+138h), clears 6000h; projectiles: whole word, facing ORed; cyclers; tile animation display-only | animation.md; AdvancePlayerAnim, UpdateObjects loc_6881..loc_68D7, StepSpriteAnimation, UpdatePlayerProjectiles |
| R12 | Effects inventory, simulation relevance (Q5) | 14 effects, each marked | effects.md 0 |
| R13 | Shake | Vertical; `PlayerY -= 3` on odd ticks (gameplay); net decay 1 per 2 frames (UpdatePlayer -1, shake +1 on odd ticks); ShakeRows consumed next frame | UpdateCameraShake, UpdatePlayer tail (MODULE3 2927) |
| R14 | Wind script | Only level index 0Fh has a script (2D76h: 440:+1 limit 28h, 880:+6 limit 64h, 1320:+1 limit FFh); SnowWind is gameplay | LevelScriptTable image, UpdateWindAndFlakes, ApplyWindDrift |
| R15 | Palette fade | Linear 1/frame from the original endpoints toward ds:ACB7 (dark palette) or back; no outside reader of the flags | StepPaletteFade; xref of FadeOutActive/FadeInActive/PaletteFadeStep |
| R16 | Iris | 48 frames, retrace-paced (FlipDisplayPage + WaitVerticalRetrace, not PresentFrame as the source comment says), 48 sprite passes, slot clearing 2..116 with a write at ds:5736 | RunIrisClose |
| R17 | Particles | One-frame lifetime; OR not XOR; GC01 = 0 written before the loop in the ASM | UpdateEffectParticles |
| R18 | Fireflies | Record layout, retarget algorithm (4 RNG draws), colour background|0Eh / 15, plot ignores FineScroll/ShakeRows | UpdateFireflies |
| R19 | ClearStaggeredBlocks visual intent | Two black bands close from top and bottom (rows 10k and 166-10k), 9 steps; FineScroll = 0 | ClearStaggeredBlocks |
| R20 | Classification of the owned UNKNOWN cs variables | 17 blitter scratch fields (26E0..26F9; 26EE, 26F8, 26F9 never referenced), WipeColumnBase, FadeEntryIndex | proposal `class` lines; xref |
| R21 | Owned placeholders | All 10 renamed (see proposal) | proposal comments |
| R22 | Separation hazards (Q6) | 13 items | rendering.md 5 |

## Open

| # | Item | Known | Why open | Consequence | To close | Mark |
|---|---|---|---|---|---|---|
| O1 | Demo determinism vs `RandomSeed` | The seed is never reset; wandering children use it; demos replay input only | Not checked whether a shipped demo level contains a wandering child whose retargets depend on the seed (and on firefly activity since boot) | A reimplementation that resets the seed per demo could diverge from the original demos | Scan the demo levels for wandering-child kinds; if present, replay from a known boot state | MINOR |
| O2 | Step-table indices >= 132 in shipped levels | Reachable in principle (moving dy = 11 gives up to 143; the player far above the view gives more) | No level/trajectory scan done | Only matters if reached; the spec documents the read-past bytes exactly | Static scan of map heights / bounded emulator run of UpdateVerticalCamera with constructed states | MINOR |
| O3 | GC index 1 at `UpdateEffectParticles` entry | ASM writes 0 before the loop, C only after | Previous GC01 writer not traced for every caller path | Pixel-only | Trace GC01 writers before step 17 | MINOR |
| O4 | Unreachable cave target | `TryCaveTrigger` pans by byte equality with no failure exit | Shipped records not checked for reachability | Original hangs if a target is out of range | Check the 20 records of each level against MapRows-11 and 236 | MINOR |
| O5 | `VScrollActive` wrap | Byte counter incremented each trigger frame; wraps after 256 | Not observed | One skipped step per 256 consecutive trigger frames | none needed (documented) | MINOR |
| O6 | Zero-width sprite at the left edge | `left + w = 0` is not culled, marked drawn, blitted with 0 visible bytes | Blitter behaviour with 0 bytes not traced | Drawn flag is set (gameplay, documented); pixels unknown | Trace DrawSpriteStraight/Mirrored with SpriteVisibleBytes = 0 | MINOR |

No BLOCKER remains in this subsystem.

## Terms

| Term | Canonical label(s) | Meaning |
|---|---|---|
| sprite pass / visibility pass | `DrawSpriteObjects` | per-call walk of the 116 render slots that sets drawn flags, ticks blink, increments the frame counter |
| render slot | ds:4F0A + 12h*i | 18-byte record drawn by the sprite pass (RECORDS.INC) |
| drawn flag | frame word bit 13 (2000h) | slot reached the blitter in the last pass |
| flash | frame word bit 14 (4000h) | one white silhouette at the next pass that reaches the blitter |
| blink countdown | slot +11h; `PlayerHurtTimer` for slot 1 | while nonzero, black silhouette 3 passes in 4 |
| frame counter | `SnowFrameTick` | global gameplay frame counter, incremented by the sprite pass |
| seed generator | `StepRandomSeed`, `RandomSeed` | ror3(x + 9248h), never reseeded |
| mixer | `NextWindRandom`, `WindRandA/B/C`, `WindRandWord` | 4-byte mixing generator, reseeded per level start |
| camera | `CameraCol`, `CameraRow`, `FineScroll` | top-left of the view: whole tiles + vertical pixel offset |
| dead zone / target row | `VScrollTargetRow`, `VScrollActive`, `HScrollDir` | follow state machines |
| step tables | `VScrollStepTable`, `VScrollCoarseStepTable`, `VScrollDirtyStepPtr` | distance -> vertical scroll step |
| grid dirty | `GridDirtyFlag` | an overlay-class tile is (or was recently) in view |
| band | `LevelPropHeader` (SC-LEVEL: `CameraBandTopRow`) | top row of the camera snap band |
| shake | `ShakeMagnitude`, `ShakeRows` | decaying vertical jolt; image shift of the next frame |
| wind | `SnowWind`, `ScriptPointer`, `ScriptFrameCounter`, `LevelScriptTable` | level-0Fh wind script; pushes the player |
| flakes | `FlakeTable` | 256 snow flake screen addresses |
| fireflies | ds:6EA9 records | 20 decorative points that follow the player |
| point particles | `DebrisRecord` ds:7DE6 | one-frame white dots |
| effect draw list | render slots 55..74, sources ds:8F1D | camera-windowed copy of effect sources, also the pickup contact list |
| dark-zone fade | `StepPaletteFade`, `FadeOutActive`, `FadeInActive`, `PaletteFadeStep`, ds:ACB7 | palette blend toward/away from the dark palette |
| iris | `RunIrisClose`, `Iris*` | level-exit circular close |
| closing bands / column reveal | `ClearStaggeredBlocks` / `RevealLevelColumns` | entry/cave blank and reveal |

## Discrepancies

| Source | Claim | Original truth | Evidence |
|---|---|---|---|
| pre2_port camera_shake.py | `[0x4F1E] -= 3` is a horizontal nudge | 4F1E is `PlayerY`: vertical | UpdateCameraShake |
| pre2_port camera_shake.py | magnitude +1 per shake frame (growth) | UpdatePlayer decrements each frame; net decay 1 per 2 frames | MODULE3 2927 |
| pre2_port animation.py | 6BF6 is a scroll speed | `SnowWind` (wind strength, flake count, player drift) | UpdateWindAndFlakes, ApplyWindDrift |
| pre2_port fireflies.py | colour 14 on even timer | background OR 0Eh (plane 0 kept via set/reset) | UpdateFireflies loc_557D..loc_559E |
| pre2_port fireflies.py | drift toward a random target point | steered toward PlayerX and PlayerY - 32, away while fleeing | UpdateFireflies |
| pre2_port renderer_bug_table #5 | 1030:3054 is the per-frame double-buffer flip | it is `RevealLevelColumns` (entry and cave only); the per-frame flip is `FlipDisplayPage` | call sites |
| blues level_draw_objects | the 0x2000 drawn flag is never cleared; blink-off objects skipped without being marked drawn; different cull bounds; ShakeRows ignored | flag cleared and recomputed every pass; blink-off draws a black silhouette and sets the flag; exact bounds in rendering.md 3.3 | DrawSpriteObjects |
| blues level_adjust_y_scroll | index range-checked to 0..131; single table | unbounded index (reads past); two tables chosen by GridDirtyFlag/CpuClass | UpdateVerticalCamera |
| blues horizontal follow | x_pos >= 20 signed | unsigned (`jae`): negative dx counts as outside | UpdateHorizontalCamera |
| blues level_draw_flies | retargets every frame (4 RNG per fly per frame); flee decrement ungated; no +32 Y bias; subtracts scroll dy; no overflow guard; colour 15 | retarget only when the timer expires; flee decrement on SnowFrameTick & 0Fh = 0; +32 bias; no FineScroll; X overflow undone; two colours | UpdateFireflies |
| blues level_draw_snow | counter += 3 instead of advancing the script pointer (wind never above 40); no clamp >= 0 | 6-byte script entries, pointer advance, clamp 0..limit | UpdateWindAndFlakes |
| blues level_shake_screen | y_pos -= 12 | PlayerY -= 3 | UpdateCameraShake |
| blues | random reset at do_level start; seed 0x1234 once | equivalent order for the mixer reseed; seed matches | LevelRestart sequence |
| blues dos_scrolling | optional smooth scroll | original vertical steps from tables, horizontal whole tiles | camera.md |
| source comments (this repo) | DrawSpriteObjects "FrameCounter", "8-bit carry test", PlanePassMode "0 = skip"; StepSpriteAnimation "& 1Fh"; RunIrisClose "PresentFrame, sub_6772"; UpdateEffectParticles/UpdateFireflies "XOR"; UpdateCameraShake stale names; UpdateHorizontalCamera "byte_4F23, byte_6BFE"; ResetLevelState "ShakeRows is not reset"; UpdateBurstParticles "+11h never decremented"; StepRandomSeed "AX clobbered" | corrected in SC-PRES comments (ResetLevelState and UpdateBurstParticles are corrected by SC-LOOP and SC-ENT proposals) | as cited |

## For other owners

| Label | Finding | Evidence |
|---|---|---|
| `SnowFrameTick` (named, not a placeholder) | Misleading name: it is the global gameplay frame counter (incremented only by the sprite pass). Suggest `FrameTick` or `SpritePassCounter` | rendering.md 5.1 |
| SC-LEVEL ledger "wind script is empty for every level" | Wrong: level 0Fh points to the script at 2D76h (the copy at 2D62h is unused) | LevelScriptTable image: 15 x 2D60h then 2D76h |
| `LevelPropHeader` (SC-LEVEL `CameraBandTopRow`) | Supported: top row of the camera snap band (camera.md 3.4) | UpdateVerticalCamera loc_56EA, loc_5716 |
| `word_6BE2` | Global child-frame override: nonzero remaps child frames via ds:A801 and freezes their scripts; low byte ORed into ScriptFrameFlags; 7 forces shake 9 | UpdateObjects loc_688F..loc_68D7 |
| `byte_6BC0`/`byte_6BC1` (SC-ENT `WanderStepX/Y`) | Also the firefly step scratch; written before read in both routines, no data flow between them | UpdateFireflies, UpdateWanderingChild |
| `ResetLevelState` source comment | "ShakeRows is not reset" is wrong (ds:6BF8 is in the cleared 6BC4..6C0B); SC-LOOP's replacement comment is right | ResetLevelState |
| `UpdateBurstParticles` source comment | "+11h never decremented" is wrong: DrawSpriteObjects decrements it; SC-ENT's replacement is right | DrawSpriteObjects |
| c/level.c `UpdateEffectParticles` | Missing the initial `out 3CEh, 0001h` (GC01 = 0) the ASM does before the loop | MODULE3 UpdateEffectParticles |
| c/sprites.c `draw_object` (`pre2_view.variant`) | Wide-view path culls against the wide window, so drawn flags (gameplay) differ from the original in wide mode; must be a declared variant policy | c/sprites.c 551..571 |
| `DrawForegroundTile` | Ignores ShakeRows: foreground overlays are not shifted during a shake (pixel quirk) | xref of ShakeRows readers |
| `AllocDebrisRecord` | No bound; overflow into ds:7E5E (SC-ENT documents) | AllocDebrisRecord |
| `CameraFixedStep` | Two stale comment lines under the label (see next section) | MODULE3 above StepPaletteFade |

## Source edits proposed outside the proposal format

In src/MODULE3.ASM, delete the two stale comment lines directly under `CameraFixedStep label
byte` (the new meaning is supplied above the label by `comment CameraFixedStep`):

```
; Code-segment flag byte, set and cleared in MODULE3 source lines 2304..2432 (another region).
; Meaning not proven in this region.
```
