# Items, pickups, scoring, tally and HUD values

Owner: PROG (pickup and scoring side of ProcessPlayerContacts; the child-slot stomp/hurt side and
the hazard damage rules are PLAYER's). ASM: ProcessPlayerContacts (MODULE3 loc_83D7..loc_885F),
SpawnDebrisElement, ApplyCollectionRewards, UpdateHud, IncrementPlayerLives, UpdateLevelState tally loop
(loc_4E3A..loc_4F07), RenderTallyPercent, RenderTallyPanel, LoadLevel totals, ApplySecretTilePatches,
ApplyCellChangeRecord. C: c/effects.c ProcessPlayerContacts, c/level.c. Names used:
SecretCellsRevealed, LevelItemsCollected, LightsOffFlag, StompPopupFrames; KeyItemMask is used
below for SpecialItemMask (not owned here, see the ledger).

## 1. State

| State | Addr | Type | Meaning | Lifetime |
|---|---|---|---|---|
| ScoreLow/ScoreHigh | 6C0E/6C10 | u32 | score in internal units; the screen shows 10 x (value mod 1000000) | cleared only by GameOverPath |
| ExtraLifeBlocks | 6C0C | u16 | number of 25000-unit blocks already rewarded | cleared only by GameOverPath |
| Lives | 27D8 | u8 | spare lives, max 99 from pickups | 2 at a new game |
| Energy | 27D6 | u8 | 0..3 | 3 per level start and respawn |
| EnergyPieces | 6BC9 | u8 | small-food counter (6 = one energy point); shared with DrainPlayerEnergy's cooldown | ResetLevelState |
| BonusLetterMask | 6CA7 | u8 | bits 0..4 = letters B,O,N,U,S collected | new game; cleared when complete |
| KeyItemMask (SpecialItemMask) | 6CA8 | u8 | bit (type - 2Dh) per key item; bits 3..5 = the three power-up pieces | new game only (kept across levels and deaths) |
| PlayerWeaponType | 7B18 | u8 | 0..3 | new game (0) |
| PlayerAltModeFlag | 6BC5 | u8 | flying mode | ResetLevelState; LevelTransitionStart; a hit while flying |
| EnemyTransformTimer | 6BE2 | u16 | power-up timer, frames | ResetLevelState |
| LightsOffFlag | 6C04 | u8 | palette darkened by a lights-off item | ResetLevelState |
| ItemTallyCounts | 6C12.. | u8[71h used] | per tally index (type - 39h) count of items collected since the last tally reset | ResetItemTally; drained by the tally |
| ItemTotal | 6C9E | u16 | items added to ItemTallyCounts | ResetItemTally |
| SecretCellTotal | 2A74 | u16 | percent denominator part: secret cells | LoadLevel |
| SecretCellsRevealed | 2A76 | u16 | percent numerator part: secret cells revealed | LoadLevel (levels <= 0Ah) |
| LevelItemTotal | 2A78 | u16 | percent denominator part: placed tally items | LoadLevel |
| LevelItemsCollected | 2A7A | u16 | percent numerator part: placed tally items collected | LoadLevel (levels <= 0Ah) |

## 2. Where items live

- Effect sources (placed items and level objects): 70 records of 7 bytes at ds:8F1D (+0 X, +2 Y
  pixels, +4 frame word, FFFFh = gone, +6 sway). Part of the respawn template. Frame numbers are
  rebased at load (ScrollEffectSources) so that type = (frame & 1FFFh) - 35h is level independent.
- Draw list: every frame BuildEffectDrawList (after the contact pass) copies at most 20 sources
  whose cell lies in columns CameraCol..CameraCol+16h and rows CameraRow..CameraRow+2Bh into the
  render records at ds:52E8 (+9 = the source pointer). Sources beyond the first 20 in table order
  are neither drawn nor collectible that frame. The copied Y bobs by the sway value (-3..3, every
  other frame) and is written back to the source.
- Effect pool: 32 particle records at ds:50A8 (burst items from blocks, bosses, bonus completion,
  energy scatter, enemy kills; +9 = FFFFh: no source; +0Ch lifetime, starts C6h; +0Eh Y velocity).

The pickup pass (second half of ProcessPlayerContacts, every frame, also while PlayerHurtTimer is
running) scans the 32 pool records then the 20 draw-list records. A record is eligible when its
frame word is not FFFFh, its +0Ch is <= 0BCh (signed: a fresh particle needs 10 frames), it was
drawn last frame (+5 bit 20h, set by DrawSpriteObjects) and TestHitboxOverlap says it overlaps the
player. Frames 0E5h, 12Ch, 132h, 134h, 136h (rock debris) are never eligible. For an eligible
record the frame is taken (record +4 = FFFFh) and dispatched by type. "Source freed" below means
the owning source's frame becomes FFFFh (gone for the rest of the level, also after respawn unless
listed in level-progression.md section 6). Where the source is not freed, the item is drawn and
collectible again from the next frame on.

## 3. Pickup table (type = (frame & 1FFFh) - 35h, tested in this order)

| Type (frame) | Effect | Sound | Source |
|---|---|---|---|
| raw 1CAh, 1CBh | hazard: Energy < 1: death; else hurt (PlayerHurtTimer 2Ch, anim 8), Energy - 1 and 6 + EnergyPieces food particles burst from the player (EnergyPieces = 0) | 1 | kept |
| 91h | all 20 fireflies get +7 = 7 (scatter), then as a tally item | 8 | via tally |
| E2h (117h), only if PlayerY > 20h (signed) | open exit: remap (level-progression.md), LevelEndMode = 1; ends the pass | - | kept |
| 102h (137h) | warp: LevelEndMode = FFh; ends the pass | - | kept |
| E4h (119h) | checkpoint: CheckpointX/Y = current PlayerX/Y; every source with frame 118h becomes 119h, then this source becomes 118h; ends the pass | - | 119h -> 118h |
| AEh | extra life: IncrementPlayerLives (max 99); popup E3h at the player | 4 | freed |
| 0Dh, B6h, 2Ch, E0h | PlayerWeaponType = 0, 1, 2, 3 | 8 | freed |
| 00h..14h | small food: EnergyPieces + 1; when it is >= 6 and Energy != 3: Energy + 1, EnergyPieces = 0, popup E2h | 8 | freed |
| 15h..26h | nothing (none shipped) | 8 | kept |
| 27h..2Bh | BonusLetterMask bit (type - 27h) | 8 | freed |
| 2Dh..32h | KeyItemMask bit (type - 2Dh); 2Eh also turns every 116h source (dormant exit E1h) into 117h (open exit E2h) | 8 | freed |
| 33h..40h | big bonus: if the record's +0Eh (signed) >= 80h (a falling particle) it bounces: +0Eh negated, +6 = +20h or -20h at random (-20h also sets ShakeMagnitude 7), frame restored; else tally item | 4 | via tally |
| 41h..4Ah | flying mode: if not flying, PlayerAltModeFlag = 1, CurrentAnimId = FFh | 8 | freed (kept if already flying) |
| 4Bh..A6h | tally item | 8 | via tally |
| A7h, A8h | energy scatter: hurt (PlayerHurtTimer 2Ch, anim 8), 6 * Energy + EnergyPieces food particles from the player, Energy = 0, EnergyPieces = 0, ShakeMagnitude 7, popup E4h | 1 | freed |
| A9h | smart bomb: every child object drawn last frame and not flagged non-contact (sprite definition +4 bit 10h) is destroyed with debris (DestroyObjectWithDebris), ShakeMagnitude 9, popup E6h | 0 | freed |
| AAh | transmute: every child object selected as for A9h is removed and becomes 4 random item particles (SpawnFourDebrisParticles), popup E7h | 0 | freed |
| ADh | energy: if Energy < 3: Energy + 1; else nothing and the pass ends | 4 | freed / kept |
| B4h | lights on: if LightsOffFlag: palette fade in, flag 0 | - | freed |
| B5h | lights off: if not LightsOffFlag: palette fade out, flag 1 | 1 | freed |
| other (E1h dormant exit, E3h used checkpoint, E5h..F5h password digits, ...) | nothing | - | kept |

"Ends the pass": the routine returns, later records are not tested this frame. Popups are the score
pop-up slots 75..90 (SpawnDebrisElement, 16 records at ds:5450, lifetime 2Ch) showing a sprite; only codes
4Ah..5Ah add score. Types 33h..38h (frames 68h..6Dh, the tally pot flame sprites) would index
ItemTallyCounts at -6..-1 (ExtraLifeBlocks and the score) and BonusItemClass inside
BonusPointTable: no level or code produces those frames, so this is unreachable.

## 4. Tally items and points

Tally path (loc_85B6), tally index i = type - 39h (0..7 big bonuses, 12h..6Dh items):
ItemTallyCounts[i] + 1; ItemTotal + 1; SpawnDebrisElement(4Ah + BonusItemClass[i]) at the item,
which adds BonusPointTable[BonusItemClass[i]] to the score immediately (before looking for a free
pop-up slot) and shows the matching points popup; if the record has a source (+9 != FFFFh),
LevelItemsCollected + 1, and the source is freed by SpawnDebrisElement only when it found a free
pop-up slot.

Quirk (pop-up slots full): with all 16 pop-up slots busy (popups live 44 frames) a placed tally
item is scored, counted and tallied but its source is not freed, so it is collected again on the
next frame while the player still overlaps it, until a popup expires. LevelItemsCollected can then
exceed LevelItemTotal. Reachability in the shipped levels is unproven (needs 16 popups in 44
frames).

BonusPointTable (ds:A353, 17 words, internal units; shown x10 on screen): class 0..10h =
10, 20, 30, 50, 60, 70, 75, 80, 100, 200, 500, 800, 1000, 2000, 3000, 6000, 10000.
BonusItemClass (ds:A375, 70h bytes; index 70h reads the next byte, 9Bh, never with a count).
Points per type (each paid at pickup and again at the tally):

39h:10000, 3Ah:6000, 3Bh:2000, 3Ch:3000, 3Dh:1000, 3Eh:1000, 3Fh:2000, 40h:3000, 4Bh:50, 4Ch:50,
4Dh:30, 4Eh:30, 4Fh:20, 50h:20, 51h:50, 52h:30, 53h:50, 54h:50, 55h:50, 56h:30, 57h:50, 58h:10,
59h:10, 5Ah:10, 5Bh:10, 5Ch:10, 5Dh:20, 5Eh:30, 5Fh:30, 60h:50, 61h:50, 62h:20, 63h:50, 64h:50,
65h:20, 66h:50, 67h:800, 68h:20, 69h:10, 6Ah:50, 6Bh:20, 6Ch:50, 6Dh:30, 6Eh:30, 6Fh:30, 70h:10,
71h:50, 72h:30, 73h:20, 74h:10, 75h:30, 76h:50, 77h:20, 78h:20, 79h:20, 7Ah:30, 7Bh:50, 7Ch:20,
7Dh:50, 7Eh:50, 7Fh:10, 80h:200, 81h:500, 82h:100, 83h:100, 84h:200, 85h:500, 86h:100, 87h:80,
88h:100, 89h:800, 8Ah:500, 8Bh:60, 8Ch:75, 8Dh:60, 8Eh:80, 8Fh:70, 90h:60, 91h:60, 92h:70, 93h:80,
94h:60, 95h:800, 96h:80, 97h:50, 98h:75, 99h:75, 9Ah:75, 9Bh:75, 9Ch:50, 9Dh:75, 9Eh:500, 9Fh:80,
A0h:70, A1h:70, A2h:800, A3h:500, A4h:100, A5h:200, A6h:10.

Other score sources: none. SpawnDebrisElement is the only score writer during play; the tally
flights add the same table values; GameOverPath clears.

## 5. BONUS letters, keys and the power-up

- Letters: types 27h..2Bh set BonusLetterMask bits 0..4. ApplyCollectionRewards (end of every played frame):
  when the mask is 1Fh, one item of frame 6Eh (type 39h, 10000 points) appears at (PlayerX,
  PlayerY - 70h) with zero velocity; it falls under gravity and a contact while its fall speed
  is 80h or more makes it bounce instead of being collected (see 33h..40h), the mask is cleared, BonusCompleteFlag = 1 (no reader) and BonusFlashTimer = 2Ch (the HUD
  flashes all five letters for 44 frames). The mask survives deaths and level changes.
- Keys: type 2Eh opens the level's exits (the only key with an effect on its own; also dropped by
  the bosses of levels 2 and 8 and the level-5 sequence). Types 30h, 31h, 32h are three pieces:
  when all three bits are set at the end of a frame, ApplyCollectionRewards clears them and sets EnemyTransformTimer = 294h
  (660 frames, about 27 s): while it runs, touching an enemy destroys it instead of hurting the
  player and the children's frames are remapped (OBJECTS/PLAYER specs). Bits 0 (2Dh) and 2 (2Fh)
  have no consumer and no shipped item.
- Shipped pieces (CurrentLevel index): levels 1, 2 and 8 contain all three; level 0 one (32h);
  level 4 one (30h); level 0Eh two (30h, 31h).

## 6. End-of-level tally (flights)

Runs inside the exit sequence when ItemTotal != 0 (level-progression.md section 4, step 7). Each
iteration (one vertical retrace): draw panel and sprites; for each of the 20 records at ds:52E8
with a frame: Y velocity (+0Eh) += 8 while below 80h, Y += velocity sar 4; when Y >= 91h the
record is freed, score += BonusPointTable[BonusItemClass[frame - 6Eh]], sound 8. Then, only when
SpritePassCounter & 7 = 0: find the next index (round robin: from the index after the last one handed
out, wrapping at 71h) with a nonzero count; if found, put a flight with frame 6Eh + index at
X = 9Bh, Y = 0, velocity 0 into the first free record and decrement the count; if no count is
left and no flight moved this iteration, leave the loop.
A flight lands after exactly 27 iterations (Y 0 -> 64 in 16 accelerating steps, then 8 px per
step); one starts per 8 iterations, so at most 4 exist at once and the "no free record" branch
(loc_4EE0 falling through to loc_4E3A) is unreachable. Items are handed out cycling through the
kinds in index order, one of each kind per round. Each tally item therefore pays twice (pickup and
flight); dying before the exit forfeits the flight payment (the tally is reset on respawn).

## 7. Percent collected (RenderTallyPercent)

percent = 100 if SecretCellTotal + LevelItemTotal = 0 (16-bit sum), else
((SecretCellsRevealed + LevelItemsCollected) mod 256) * 100 / (SecretCellTotal + LevelItemTotal)
(unsigned integer division). Quirk: only the low byte of the collected sum is used, so 256 or more
collected wraps. The panel shows "LEVEL COMPLETED" and the last three decimal digits of the value
(percent mod 1000) with only one leading zero removed ("085" -> "85", "005" -> "05", "000" -> "00"),
then a "%" glyph.

Totals per level load (LoadLevel):
- CurrentLevel <= 0Ah: all four counters zeroed. CurrentLevel > 0Ah: SecretCellTotal and
  LevelItemTotal halved (shr: floor), the collected counters kept.
- SecretCellTotal += number of secret-cell records; LevelItemTotal += number of sources with
  rebased frame in 6Eh..75h or 80h..0DBh (types 39h..40h and 4Bh..A6h).
- CurrentLevel < 0Ah with WarpLevelTable entry != FFh (levels 1, 2, 3, 6, 9): both totals doubled.

Resulting rules (numbers below are CurrentLevel indices 0..0Fh, not 1-based stage numbers): a
two-part stage counts half until its second part is loaded, which halves the doubled stage totals
and adds its own; the percent shown at the final exit covers both parts.
Level 2 -> 0Dh -> exit and level 6 -> 0Fh -> exit: (level + part 2) / (level + part 2). Level 1
-> bonus 0Ch and level 2 -> bonus 0Bh: (level + room) / (level + room). Level 3 -> bonus 0Ah:
quirk, 0Ah is not above 0Ah, so everything is zeroed and the percent shown when returning covers
the bonus room only. Levels 1 and 3 left by their normal exit (bonus room skipped) show at most 50 %.
Respawns keep all four counters (revealed cells and collected items stay so).

## 8. Lives, extra lives, energy

- Extra life by score (UpdateHud, every played frame while RespawnState = 0): q = score / 25000
  (DIV of the 32-bit score: a score of 1638400000 or more raises a divide error, quirk);
  if q != ExtraLifeBlocks: ExtraLifeBlocks = q and IncrementPlayerLives runs (q - old) times
  (loop on the low byte as a signed count: a difference of 81h..FFh adds none), plus one popup E3h
  at the player. Not checked during the exit sequence; the tally's points count at the next level.
- Pickup AEh: one life. IncrementPlayerLives stops at 99 (the self-modifying tail for counts
  above 99 is PLAYER's).
- New game: Lives = 2. Death with Lives = 0 is game over (level-progression.md section 5).
- Energy: 3 at every level start and respawn; hits subtract 1 and a hit at 0 kills (the
  decrement going negative); ADh adds 1 up to 3; six small foods add 1 (only while below 3; the
  food counter keeps counting otherwise and wraps at 256).

## 9. What the HUD shows (UpdateHud; skipped entirely while RespawnState != 0 and during
the exit sequence)

| Field | Value shown | Redraw trigger |
|---|---|---|
| Lives | one digit, min(Lives, 9) | Lives changed (cache holds the uncapped value) |
| Score | 6 digits of score mod 1000000, then a fixed 0 (leading zeros shown) | 32-bit value changed |
| Energy | 3 cells: Energy full glyphs (0Ah) then empty glyphs (0Bh) | value changed |
| BONUS | glyph 0Ch + i at position table ds:6F86[i] for each set bit i of BonusLetterMask; while BonusFlashTimer != 0 all five letters on odd frames, none on even frames | mask or flash changed |

The HUD is drawn into the draw page and its strip copied to the display page when any glyph
changed; DrawStatusBarBackground (at level start and some redraws) resets the caches.

## 10. Remaining uncertainty

- The visual identity of frames (which picture is "food", "key", etc.) is not established here;
  the semantics above do not depend on it.
- The pop-up-slots-full duplicate pickup is proven from the code; whether a player can reach it
  in the shipped levels is not.
