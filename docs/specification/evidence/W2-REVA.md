# W2-REVA: adversarial review of game-loop, game-state, timing, rendering, camera, effects, animation, random, audio, frontend, input, passwords

Reviewed against src/MODULE1..4.ASM (with labels renamed) and c/. Every doc got at least 8 spot checks. The items checked include constants, orderings, signedness, counts, sentinels, resets and RNG draws.

Scratch scripts are in work/W2-REVA/ (throwaway scripts, not kept):
- ids.py: identifier existence check.
- sym.py: label to address lookup.
- dump.py: image bytes.
- rng.py: RNG replay.

Severity counts: WRONG 10, CONTRADICTION 3, GAP 4, NIT 16. Every WRONG, CONTRADICTION and GAP item is fixed in the docs unless it is marked "not edited".

## WRONG

1. **game-loop.md 4.1 step 17 (UpdateEffectParticles).**
   - Claim: particles are XOR-plotted, and the ones outside the view are freed.
   - Truth: every live particle is OR-plotted, then freed unconditionally, so each particle lives for one tick. Evidence: the `or es:[di],al` plot, then the slot is cleared on every path; c/ effects agrees.
   - Edited: the step text now says OR plot and free-all.
2. **game-loop.md 4.1 step 20 (fireflies).**
   - Claim: XOR plot.
   - Truth: OR plot.
   - Edited.
3. **game-loop.md 4.4 item 16 and 8.3 (particle overflow).**
   - Claim: overflow can build up over several ticks.
   - Truth: the pool is empty at the start of each tick, because of the free-all in step 17. Overflow needs more than 20 dots spawned in one tick, for example a 7th rope child at 3 dots each.
   - Edited both places.
4. **game-state.md EndSignal row.**
   - Claim: ProcessPlayerContacts writes FFh.
   - Truth: UpdatePlayerCollision writes it, inside UpdatePlayer (MODULE3, near the out-of-range test), when the level is 0Eh.
   - Edited.
5. **camera.md 4.3 (FineScroll down range).**
   - Claim: down-scroll values are 16..127.
   - Truth: any byte >= 16 is taken as down. For example BFh gives AFh..BEh. The FFh wrap case is noted.
   - Edited.
6. **timing.md (game-over input).**
   - Claim: PollInputState runs once per R in RunGameOverScreen.
   - Truth: it runs once per game-over frame (PresentFrame, then WaitNextVerticalRetrace, then poll).
   - Edited.
7. **timing.md (video mode geometry).**
   - Claim: every mode has 449 lines.
   - Truth: mode 12h has 525 lines at 59.94 Hz and no retrace-paced loop. Modes 13h and 0Dh run at 70.09 Hz.
   - Edited.
8. **frontend.md section 0 (retrace rates).**
   - Claim: mode 12h runs at about 70 Hz.
   - Truth: same as item 7.
   - Edited.
9. **frontend.md section 9, Consequence C.**
   - Claim: a full demo log overwrites the 55AAh terminator.
   - Truth: recording never writes 083Bh..083Ch, so a full log still ends with 55AAh. input.md section 6 already said this.
   - Edited.
10. **input.md evidence index.**
    - Claim: InputAnimTable is in the "ds:6856 region".
    - Truth: InputAnimTable is at ds:7B7F, 32 bytes (checked by sym.py and an image dump).
    - Edited.

## CONTRADICTION

1. **Blink frames: game-loop.md 4.3 against rendering.md 3.3.**
   - game-loop.md said blinking sprites are "skipped for drawing on 3 of 4 frames".
   - Truth: on those frames only the clear pass is drawn, which gives a black silhouette. The source comment ("0 = clear pass only: black silhouette") agrees.
   - Edited game-loop.md 4.3; added an agreement note to rendering.md 3.3.
2. **Right-edge test: game-loop.md 4.3 and rendering.md 5.2 against rendering.md 8.**
   - Two places described an "8-bit right-edge carry quirk".
   - Truth: the test is an exact signed 16-bit `left + w` test.
   - Edited both places; rendering.md 8 now notes the source comment is correct.
3. **frontend.md C against input.md 6.** This is the same issue as WRONG 9 and is fixed there.

## GAP

1. **game-loop.md 4.1 step 2 (slot-0 bounce).**
   - The doc did not state the bounce condition.
   - Truth: PlayerVelY becomes FFB0h only when PlayerVelY != 0 (`cmp PlayerVelY,0 / je skip`) and the 4F0Ah slot hits an object or reveals a secret cell. c/effects.c tests `!= 0`.
   - Edited. See source comment S1.
2. **camera.md section 7, UpdatePlayerCollision row.** Added the missing out-of-range rules:
   - With LevelFlags bit 2 set, PlayerY < CameraRow*16 is out of range.
   - PlayerY > (MapRows+1)*16 is out of range.
   - PlayerY < 0 alone is not out of range.
   - In level 0Eh, out of range sets EndSignal to FFh.
3. **game-loop.md 4.2 (readers of the frame-counter mask).**
   - Claim: the vague "child handlers (&3, &7)".
   - Replaced with the named readers: UpdateChargerChild &3, UpdateLevel5Sequence &3, UpdateBossFight &7, AnimateTallyPotFlame &3 and ItemTallyPath &7.
4. **rendering.md row 18 and the ordering bullet.**
   - Row 18 consumers are now steps 20..23 and 27.
   - The ordering bullet now says steps 19..27 see the new value: readers 20 and 21, the exit loops of 22, then 23 and 27.

## NIT (edited unless marked otherwise)

- Stale "existing source comment is wrong" claims were removed or corrected, because the comments have since been fixed:
  - game-state.md 4.2 (ShakeRows reset)
  - effects.md sections 2 and 3
  - rendering.md 3.3 and 8
  - animation.md section 4 (`& 1Fh`); this section now also names RunLevelIntroScene as the caller.
- random.md (two places) and timing.md: the reseed point is LevelStart, not the "LevelRestart sequence".
- random.md step numbers now refer to game-loop.md 4.1, not timing.md.
- random.md game-over row: a drawn 0 becomes 1 for the four letters of GAME and stays 0 for OVER.
- effects.md section 2: ShakeMagnitude setters are now labelled "by value written". The values 8, 9, 7 and 4 could be misread as step numbers.
- game-loop.md section 2: UpdateLevelState uses `inc ax` at loc_4C99, not `mov ax,1`.
- passwords.md:
  - Claim: "Lives are 2 (LevelRestart with AX = 1 before RunFrontEnd)".
  - Truth: lives are set by LevelRestart's AX != 0 branch. The castle and game-over paths pass 1, but ProgramEntry passes NextFreeSegment.
  - Edited.
- audio.md device table: "CPU >= 286" is now "CpuClass >= 2 (80186/80286 or later)". AdLib is gated on CpuClass, not on a 286 check.
- Not edited:
  - Headers in game-loop, timing, audio and camera contain tautological rename leftovers of the form "`X` = X". game-state has "SceneHeapBase (was SceneHeapBase)".
  - Render slots 75..90 are called "debris" in one doc and "score pop-ups" in another.
  - game-state.md reset matrix: the ItemTally "warp out" column is ambiguous.
  - UpdateHud: `jns` means an AL value above 128 awards nothing (signed byte test, mod 256); this could be stated explicitly.
  - game-loop.md 4.5 does not mention that PlayDeathBounce ends with ClearStaggeredBlocks.
  - animation.md section 2 cites hard-coded source line numbers, which go stale.

## Verified correct (no change)

The following match the source:
- MainFrameLoop order; option parse defaults (001Fh, FFh, FFh); UpdateCameraShake and its decay; WaitSoundTicks.
- ResetLevelState range 6BC4..6C0B; ApplyCollectionRewards 294h; UpdateHud 25000 (61A8h).
- PlayDeathBounce (60 frames, VelY minimum -16); RestartFromCheckpoint with 7 kinds.
- Iris 48 frames; ClearStaggeredBlocks 9 steps; RevealLevelColumns 10 steps.
- Idle table at 79E0; AnimateTiles; camera dead zones; step tables 78C6 and 794A, and VScrollDirtyStepPtr at 78C4.
- PIT 4000h (72.83, 24.28 and 18.2 Hz); AdLib divisor 8Eh with a tick every 128 IRQs.
- LevelMusicSlot table; sfx table (total ED60h); speaker records; TrackerTick order wrap.
- LevelScriptTable at 2D40: only level 0Fh has a wind script (at 2D76), and the copy at 2D62 is unused.
- StepRandomSeed (image 1234h, cycle 63331, never reseeded); NextWindRandom outputs 3D, FC, B0, ...; 26 RNG call sites; game over draws 4 + 4.
- InputAnimTable values; PollInputState recording and playback.
- Password tables and the BiosSeed fold, rol16(((i^55A3h)*BiosSeed) & FFFF, CpuClass); cheat histories DEAD/C0DE/F00D and ADDE/C0DE/F00D.

## Source-comment findings for the supervisor (src/ not edited)

- **S1, MODULE3 UpdateFollowerSlots header.** Replace
  `; In: DS = DATA. Out: PlayerVelY = FFB0h if the 4F0Ah slot hits while PlayerVelY is 0.`
  with
  `; In: DS = DATA. Out: PlayerVelY = FFB0h when the 4F0Ah slot hits an object or reveals a secret cell while PlayerVelY != 0.`
  The code skips when PlayerVelY is 0 (`cmp PlayerVelY,0 / je`).
- **S2, MODULE1 ActivateResourceSlot.** The header is duplicated.
  - Delete the older, truncated block. It starts `; Makes resource slot AX the active slot. Returns at once when SbDetected is 0 ...` and ends mid-sentence at `...rescales the bank bytes in`.
  - Keep the `; Makes music resource slot AX the playing song ...` block.
- **S3, MODULE1 ShakeMagnitude data comment.** Replace `(values 4, 7 and 9 in this region)` with `(values 4, 7, 8 and 9)`. LandPlayerOnGround writes 8.
- **S4, MODULE1 PeriodTable comment.** Replace `written at run time by loc_0425` with `constant: read (repne scasw) by the pattern rewrite at loc_0425, never written`.
- **S5, MODULE2 NextWindRandom comment.** Replace `(LevelRestart sequence)` with `(LevelStart)`.

## Closure (finalization pass)

The six NIT items marked "not edited" above are now resolved:
- The tautological "`X` = X" headers and the stale proposal references are removed.
- Render slots 75..90 are "score pop-ups" everywhere. The glossary records the three meanings of the
  label word "debris".
- The reset-matrix tally cell now separates continuation and warp in (kept) from warp out (reset).
- UpdateHud's `jns` was already stated in game-loop.md section 8 item 7 and items-and-scoring.md 8 (no edit needed).
- game-loop.md 4.5 now ends the death bounce with ClearStaggeredBlocks.
- animation.md 2 now cites routine labels instead of line numbers.
