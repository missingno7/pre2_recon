# SC-BOSS ledger (bosses and scripted level sequences)

Spec: docs/specification/bosses.md. Proposal: build/proposals/SC-BOSS.txt (`--dry` parses).
Evidence: src/MODULE3.ASM labels; level values from tests/game.py `started(n)` state on the oracle
(scratch scripts in the BOSS scratch directory); tables decoded from the original image.

## Resolved

1. Which levels have bosses. UpdateBossFight runs while BossState != FFh: only levels 2 and 8 load
   BossState 0 (all others FFh). Same code, scripts and frames (195h..1A3h); level 2: energy 64h,
   BossMinX/MaxX 0C70h/0FD0h, BossLevelFactor 2, start (0E20h, 02E0h); level 8: 32h, 0680h/08C0h,
   3, (0870h, 0100h). Level 5 runs UpdateLevel5Sequence (tree), level 9 RunLevel9Script. Evidence:
   UpdateObjects cs:6822; ds:91F7..9202 dumps.
2. Boss structure. Five parts P0..P4 (pose triples at A403h, 6 bytes each), P1 hangs on P0, P2..P4
   on P1 through a 46-entry joint table at A6EDh (FindBossJointOffset, unbounded but complete for
   the shipped ops). 13h ops of 14h bytes at A571h; slot 103 = P4 in every op; slots 104..107 =
   P2, P1, P0, P3 (op 12h swaps P0/P3). P2 = damageable/bounce part (BossWeakPartSlot), P3 =
   guard (frames 19Ch/19Dh destroy weapons) + strike, P4 = strike. Evidence: ComputeBossPose,
   PlaceBossParts, CheckHazardHitsBoss, CheckPlayerBossContact.
3. State machine: all eight states, transitions, timers (2Ch, 58h, 6Eh, 42h/9Ah, 13h), thresholds
   (BossDistX FAh, 190h, 4Bh, 50h, 64h, 19h, 23h; energy 3Ch, 28h, 64h, 32h +- 19h), jump
   velocities (FF20h leap; aimed jump -(q*16), q*8 with q = |dx|/0Eh, reach 50h*factor; FFAFh/50h
   hop; FF9Fh/30h retreat), gravity 10h to E0h, landing quake 7, pound quake 4. Spec 2.4.
4. Damage: PlayerAttackPower (19h, 1Eh, 14h, 1Eh by weapon; x4 charged) per hit; 22-frame
   invulnerability via BossHitTick (blocked attackers are not freed); knockback state 5 only for
   damage > 14h; defeat on a negative result only (exactly 0 survives). Hits needed table in 2.7.
5. Contact: P4/P3 drain one step per overlapping frame each (no PlayerHurtTimer gate), knockback
   +-80h; landing on P2 bounces. Only in states 2 (to the leap), 3, 4. BossCounter dynamics.
6. Defeat: 8 frames after the killing hit (36 px rise), 16 random pickups (RandomDebrisFrame:
   types 4Bh..A9h) and the key 63h at slot 103 (P4) + (-40h, -20h); key lost with >= 16 live pool
   records; key turns exits 116h -> 117h. Respawn restores the boss, the exit stays open (template
   copy covers 91F7..9202; build/audit/review_boss.md runs). Correction: review_boss.md calls the
   origin "part 0"; it is render slot 103, which holds pose part P4 (A41Bh), not the anchor.
7. Level 5: trigger (TryCaveTrigger level-5 tail), phases 0..2 with 5 + 7 + 7 hits, targets slot
   103/105/107, pose tables, step/rest timing, leaves (spawn, sway, hit), part contacts (x3 drain
   below Y 7BBh), right wall 3D8h, end (debris + key at slot 103 - C8h). Spec section 3.
8. Level 9: schedule, script format and every opcode, per-script frame timelines (simulated from
   the shipped bytes), hit window, 24 hits, hit cycle, finale chain 2137h -> type 102h ->
   LevelEndMode FFh -> WarpLevelTable[9] = 0Eh. Panel = VRAM only. Spec section 4.
9. RNG: NextWindRandom only; draws per frame tabulated (spec 6). No draws in fight logic.
10. Presentation vs simulation tabulated (spec 7). Note the drawn bit feedback: gauge and part
    contacts depend on DrawSpriteObjects' visibility result of the previous frame.
11. Label structure A403..A426: five {X, Y, frame} triples + three slot pointers. Interior bytes:
    word_A408, word_A40E, word_A414, word_A41A, word_A420 are the high bytes of the frame words
    at A407, A40D, A413, A419, A41F (targets of `xor word ptr ..., 80h`, i.e. mirror bit toggles).
    No other overlap. word_A425's db rows continue with the boss scripts (A427), level 5 tables
    (A485, A4B5, A4E5); word_A4F7's with the level 9 schedule (A4F9); word_A519's with the level 9
    scripts (A51B), the op table (A571) and the joint table (A6ED..A800): `define`/`class`
    directives added.
12. Existing comments corrected: RunLevel9Script ("unless 83h" is wrong: `cmp al, 3` never matches,
    every jump decrements); EmitLevel9Sparkles velocities (exact); UpdateLevel5Sequence ("L6",
    "phase-2/phase-0 spawns" wrong); CheckPlayerBossContact/ApplyBossPartContact old byte names.

## Open

1. MINOR - Level 9 weapon persistence in the hit window. RunLevel9Script does not free the weapon
   and has no cooldown, so a thrown weapon inside X B9h..EAh, Y 1Eh..4Fh counts once per frame.
   Whether the player-weapon/tile code removes it there (level 9 map tiles under the window) was
   not checked. A reimplementation that keeps the original weapon code reproduces it; no guess.
   Close: a bounded oracle run of level 9 with one thrown weapon crossing the window, counting
   Level9BossEnergy per frame.
2. MINOR - Visual identity of the level 8 boss. Same frames 195h..1A3h from the global sprite sheet
   as level 2; whether anything (palette) makes it look different was not checked. No gameplay
   effect.
3. MINOR - Level 5 cave trigger re-entry after the defeat. TryCaveTrigger re-arms phase 0
   unconditionally; whether the player can stand on the trigger tile again after Level5Phase 3
   (second fight, second key) depends on the map. Reproduced automatically by a faithful port.
4. MINOR - DrawLevel9Panel destination on screen: ring column 12, ring row 0 maps to screen tile
   columns 12..17, rows 0..6 only with level 9's fixed camera at the origin (camera not checked
   here; RENDER owner). Presentation only.
5. MINOR - Game-term names (gorilla, tree, minotaur, leaves, part roles) come from blues; the
   program text proves only the mechanics. Labels use neutral names (P0..P4, part A/B/C).

## Terms

Term | canonical label(s) | one-line meaning
---|---|---
sprite boss | UpdateBossFight, BossState | the five-part boss of levels 2 and 8
boss part P0..P4 | BossPart0X..BossPart4Frame (A403..A420) | pose triples; P0 = anchor (BossX, BossY)
boss slots | BossSlot103X..BossSlot107Flags (render slots 103..107) | drawn parts; slot 103 = P4
weak part | BossWeakPartSlot (P2) | the only damageable part; the player bounces on it
guard part | BossGuardPartSlot (P3) | hurts the player; frames 19Ch/19Dh block weapons
strike part | BossStrikePartSlot (P4) | hurts the player
op / animation script | BossOpTable (A571), BossAnimScripts (A427), BossAnimPtr, BossAnimCursor | 20-byte pose op; byte script of ops and jumps
joint table | BossJointTable (A6ED), FindBossJointOffset | child offset per (parent frame, child frame)
lowered op | BossOpByte bit 6 | P1 + 2 px, P2..P4 + 1 px
activity gate | BossDistX <= 190h, dY <= FAh | outside it only motion and gauge run
aggression counter | BossCounter | drives state 1 -> 2/3 and state 3 -> 7
hit invulnerability | BossHitTick, SnowFrameTick | 22-frame window between damaging hits
gauge | SetGaugeSprites, render slots 108..115 | HUD sprites, frame 135h, screen space
key | pool particle frame 63h (type 2Eh) | opens exits 116h -> 117h
level 5 tree | UpdateLevel5Sequence, Level5Phase | three-phase scripted boss of level 5
part A / B / C | Level5PartAPose (107/106), Level5PartBPose (105/104), Level5PartCFrame (103) | tree components; targets of phases 2 / 1 / 0
leaf | L5Projectile, mirror slots 98..102 | falling level 5 hazard
pose step / rest | Level5StepTimer, Level5StepsLeft | tree animation cadence
level 9 boss | RunLevel9Script, Level9BossEnergy | tile-picture boss, 24 hits
schedule | Level9Schedule (A4F9), Level9ScheduleCursor, Level9RepeatsLeft | sequence of {script, loop count}
glyph | script byte 00h..7Fh, DrawLevel9Panel | boss picture index (2 = defeated)
sparkle | EmitLevel9Sparkles, frame 2137h (type 102h) | finale warp items

## Discrepancies

pre2_port (docs/pre2/recovered_islands.md, naming_reference.md, bridge/field_registry.py):
- Claim: UpdateBossFight (70D7) is a "camera/scroll engine", "camera sequencer", 93B2/93F6 build
  "camera targets", 81B4 a "camera-boundary crush", A421/23/25 "camera targets". Truth: the boss AI,
  pose placement and contact (BossX/BossY move the boss; parts are render slots 103..107).
- Claim: 91F7/91F9 "cursor_x_lo/hi", 91FB "scroll_push". Truth: BossMinX/BossMaxX (X clamp) and the
  per-level factor (jump reach, contact penalty).
- naming_reference says cyxx's gorilla bytes are a "level-9 view". Truth: the sprite boss runs on
  levels 2 and 8; level 9 is the RunLevel9Script boss.
- Claim (tick_level6_boss): Level5Phase "++ every 7 hits". Truth: 5 hits in phase 0 (TryCaveTrigger
  sets byte_A325 = 5), 7 afterwards.
- Level 9 hit zone "[B9,EB) x [1E,50)": correct.

cyxx/blues p2/bosses.c (independent rewrite; same data tables, its ds offsets are ours + 1F4h):
- Gauge X = 8 + 5i; original 0Dh + 5i (AX = 0Dh survives ActivateResourceSlot; `mov ax, 8` dead).
- Defeat: boss y_velocity = -240; original BossVelY = FF80h (-128) (loc_80F7 path).
- Guard test uses frames 196h/195h on obj1 (= P3); original 19Dh/19Ch. In blues the guard never
  blocks (P3 never shows 195h/196h).
- Mirroring ORs 8000h into the frames; original XORs (pre-mirrored table frames 819Dh/819Eh/8198h/
  81A0h unmirror when the boss faces right).
- State 3 never increments state_counter, so state 3 never times out; original increments
  (loc_7370 `inc BossStateTimer`).
- Tree: energy (hits) initialised to 10; original 5 (TryCaveTrigger `mov byte_A325, 5`).
- Tree: part B poses indexed by the phase (`state * 6`); original by Level5PartBPose (byte_A329).
- Tree: leaf X offset positive when r & 4; original negative when r & 4 (`test al, 4 / neg al`).
- Minotaur: hit window only `x < 235 && y < 80`; original also requires x >= B9h, y >= 1Eh (the
  unsigned `sub/cmp 32h`).
- Minotaur picture written into the level map (leveldat) instead of VRAM: in blues the panel tiles
  become map tiles (possible collision difference); original never changes the map.
- Agreements worth noting: hit cooldown 22, state constants, aimed jump formula, defeat diamond and
  item 99 (63h), every-jump decrement of the level 9 repeat counter, x > 984 wall, y 1979 contact.

## For other owners

- RENDER/CONTACTS: TestHitboxOverlap uses FrameHotX without the mirror adjustment, so mirrored
  sprites (boss parts facing right) keep their unmirrored hit box (c/effects.c TestHitboxOverlap).
  Please confirm in the contacts spec.
- CONTACTS: RandomDebrisFrame items (frames 2080h + 0..5Eh) map to types 4Bh..A9h: 4Bh..A6h item
  pickups (loc_85B0), A7h/A8h hurt (loc_864F), A9h destroys all live children (loc_86B7). So boss
  and tree "debris" include 2 hurting and 1 smart-bomb item out of 95 equiprobable frames.
- CONTACTS: frames 1CAh/1CBh (level 9 drift/falling particles) are fatal contacts (loc_8618).
- PROG (TryCaveTrigger): the level 5 tail writes `mov byte ptr Level5Phase, 0` (low byte of a word)
  and fills ds:5570h..55D8h (render slots 91..95 and 15 bytes of slot 96) with FFh; the existing
  comment "5570h..55D8h" is right, but name the slots. Level 5's cave record: source 7E0Fh,
  camera 7223h, destination 7925h.
- PLAYER: RECORDS.INC says "Slot 0 = player display sprite"; slot 0 is the attack sprite written by
  UpdatePlayerStateAttack (weapon frame table) and, in alt mode, UpdatePlayerRenderSlot's pose.
  Boss/tree weapon tests treat it as a weapon.
- PLAYER: CheckBossHits clears PlayerAltModeFlag on every damaging boss hit.
- LEVEL: ResetLevelState zeroes BossCounter, BossVelX/Y, BossAnimLatch, SnowFrameTick (all in
  6BC4h..6C0Bh) but not BossStateTimer, BossHitTick, BossAnimCursor, BossAnimPtr, Level5* or
  BossOpByte/BossMirrored.
- PRES (random.md): consumers listed in spec section 6.
- byte_27EA: read by the boss/tree bounce (FF80h + SFX 3 instead of FFC0h); blues calls it the up
  key. Owner of input state to confirm.

## Source edits proposed outside the proposal format

include/RECORDS.INC: fix the slot-0 line and add the boss pose layout:

```
; Slot 0 = player attack sprite (alt mode: pose sprite), slot 1 = player record (PlayerX);
```
```
; Boss pose: BossPart0X (ds:A403), 5 triples; ops at ds:A571.
BP_SIZE         equ 6
BP_X            equ 00h     ; word: X, pixels
BP_Y            equ 02h     ; word: Y, pixels, bottom anchor
BP_FRAME        equ 04h     ; word: frame; 8000h mirror (toggled)
BOSS_PARTS      equ 5
BOSS_OP_SIZE    equ 14h     ; 5 frame words + 5 triple pointers
BOSS_SLOT0      equ 103     ; render slots 103..107
```

src/MODULE1.ASM, L5Projectile comment: "+6 word Y velocity (>>4 per frame)" is right; add
"+4 frame is the base frame; the mirror slot shows +1/+2 while drifting right/left".
