# SC-PLAYER ledger (player record, state machine, physics, tile collision, weapons, energy, alt mode)

Outputs: build/proposals/SC-PLAYER.txt (13 renames, 22 routine comments, 13 data notes;
`apply.py --dry` parses all 48 directives), docs/specification/player.md,
docs/specification/physics-and-collision.md. Scratch scripts:
work/PLAYER/ (throwaway scripts, not kept) (ds.py: DATA
bytes from the original image; anims.py: anim/pose/weapon table dumps; scan_classes.py: per-level
ground/side/ceiling class distributions from the shipped level files; jump.py / jump_oracle.py:
jump heights on the oracle (tools/emu.py Machine + tests/player.py helpers); fh.py: frame
heights; lock.py: hurt-lock soft-lock confirmation).

## Resolved

1. **Units of the player record (the "12.4" question).** PlayerX/PlayerY are signed 16-bit whole
   world pixels (Y = feet line); PlayerVelX/PlayerVelY are signed 1/16 px per frame. Each frame
   `pos += vel sar 4` (floor: VelX -1..-15 moves -1 px, +1..+15 moves 0); the fraction is
   discarded every frame (no sub-pixel accumulator). Evidence: UpdatePlayer integrate (sar 4 of
   PlayerVelX/PlayerVelY added to PlayerX/PlayerY), cell math `PlayerX sar 4` in
   UpdatePlayerCollision, RECORDS.INC RS_X/RS_Y. pre2_port model.py "x/y 12.4 fixed" is wrong.
2. **Player record layout.** Render slot 1 (ds:4F1C): +0 PlayerX, +2 PlayerY, +4 PlayerFrameWord
   (bit 15 mirror, bit 13 drawn), +6 PlayerVelX (+7 PlayerVelXHigh), +8 MotionShift, +9
   PlayerFacing (word +-1/0), +0Bh CurrentAnimId, +0Ch PlayerAnimPtr, +0Eh PlayerVelY (+0Fh
   byte_4F2B -> PlayerVelYHigh), +10h SubAnimKey, +11h PlayerHurtTimer (blink countdown, only
   DrawSpriteObjects decrements it). Slot 0 (ds:4F0A) is the overlay (weapon / alt vehicle) and
   the melee hitbox; its +11h (byte_4F1B -> PlayerOverlayBlink) is a copy of PlayerHurtTimer.
3. **State machine.** InputAnimTable index = R<<4|L<<3|U<<2|D<<1|F (0 during
   AttackRecoveryTimer) -> states 0 idle, 1 run, 2 jump, 3 attack, 4 crawl/charge, 5 crouch,
   6 jump-attack, 7 crouch-attack; 8 hurt forced while PlayerHurtTimer >= 16h. Quirks: L+U+D -> 1,
   R+U+D -> 0. AttackAnimLock redirects every handler to ContinueAttackAnim. Alt mode uses
   AltStateHandlers; entry 8 is the text 'LE' = 454Ch = a `ret` byte (no-op). player.md 2-3.
4. **Physics constants** (physics-and-collision.md 3-4, JSON in player.md 10): accel 16 sar
   MotionShift, friction 12 sar MotionShift; MotionShift 1..3 from ground types 2..4 (traction,
   not slopes); hurt sets 3; wind `VelX -= SnowWind sar 3` floored at -60h; gravity 10h cap 0C0h
   (alt glide: 4, cap 18h); JumpArcVelTable -65,-51,-35,-20,-10,-5,-2,-1,0 (decimal, added to
   PlayerVelY for JumpFrame 0..8; `sar 1` in alt mode); JumpCooldown 6; run limit +-50h, crawl
   +-20h; X commit window 8 <= X' < 0FF8h and X' < (CameraLeftLimit+20)*16.
   Oracle check (level 0, flat ground, tools/emu.py): Up held 1 frame -> 15 px / 11 frames,
   2 -> 33/17, 4 -> 56/23, 9 -> 64/24 (maximum), 10 -> 61/22, held -> 60/21 then re-jump after
   6 ground frames. Quirk: the jump body compares JumpFrame with 30h unsigned.
5. **Tile collision.** Foot cell, ground cell (+100h), head cell (-100h); ground types 0 snap/fall,
   1 land, 2..4 land + traction, 5 drop-through (airborne while LandingBlockTimer != 0), 6 deadly;
   side classes 0 (flag 10h -> firefly spawn), 1 wall (BlockPlayerHorizontal), 2 deadly; ceiling
   classes 0 none, 1 HeadBump, 2 deadly. Slopes come from TileSolidProps (bit 4 rising, bit 5
   falling, (X & 15)/3). Bridge dip flag 20h. Corner push-out +-2 px. Shipped data (all level
   files): side classes only 0,1,2; ground 0..6 (5 only in level 1, 14 cells); ceiling 0,1,2
   (2 in levels 5 and 8). physics-and-collision.md 5-9.
6. **DH clobber quirk (corrected).** UpdatePlayerTileContact does not preserve DX: the push-out and
   CeilingTileHeadBump's push branch leave DH = 00h (no upper side cells scanned) or FFh (15
   cells). The C (c/player.c contact_dx) already models it. Agrees with
   build/audit/review_camera_terrain.md item 1.
7. **word_6BB1 -> CeilingPushPtr.** Never written (grep: only the read in CeilingTileHeadBump), so
   it is 0 and the push branch addresses ds:0000 = the 'KEYB.SQZ' text (X 454Bh, Y 4259h,
   cell 2554h). In every shipped level that has ceiling class 1, cell 2554h has side class 0, so
   the branch only reads (scan_classes.py). Level 0Bh: cell solid, but no class-1 head tiles.
8. **Weapons** (word_7B04 table, 4 x 5 bytes): w0 79F0h/recovery 2/power 19h/flags 0, w1
   7A32h/6/1Eh/0, w2 7A74h/6/14h/1 (projectile kind 0 heavy: VelY += 20h, VelX D0h, VelY -40h,
   frames 43 44 45 5B), w3 7ABCh/0Ch/1Eh/3 (kind 1 light: VelY -= 10h, VelX D0h, VelY -20h,
   frames 112..115). Sounds w0 5, w1 0, w2/w3 0Ah. Power x4 while ChargeLevel != 0. Melee =
   slot 0 tested next frame by UpdateFollowerSlots (not in alt mode); air bounce VelY -50h on hit.
   Projectiles: 4 slots, lowest free first, freed when not drawn (2000h), no terrain collision,
   origin from the previous frame's overlay (stale), damage = PlayerAttackPower at hit time.
9. **Energy.** Hearts (Energy 0..3; 0 still alive), byte_6BC9 -> EnergyPieces = sixths. Enemy
   contact: -1 heart (or leaves alt mode), VelX = -4*VelX knockback, VelY -80h. Hazard tiles
   1CAh/1CBh and A7h/A8h are not gated by the hurt timer. Bosses: DrainPlayerEnergy per
   overlapping frame. player.md 5.
10. **Lives.** TriggerPlayerRespawnCore: Lives 0 -> EndSignal 1, else Lives-1, Energy 0,
    RespawnState 2. IncrementPlayerLives caps at 63h; Lives > 63h on entry writes IRET at cs:26FAh
    (DrawSpriteObjects) - anti-tamper trap. F1 (RespawnRequestFlag) = suicide/restart costing a
    life; F2 (ds:2830h) = give up (EndSignal 1). Respawn from UpdatePlayer restarts in the same
    frame, from ProcessPlayerContacts one frame later.
11. **Alt mode.** Enter: pickup keys 41h..4Ah (CurrentAnimId = FFh forces an anim reload). Leave:
    enemy contact, CheckBossHits, level reset. Take-off StrokeCounter >= 18h + Up; flight block
    replaces the state handler (Up climbs VelY -40h with MomentumCounter; Down: step--, flag 2,
    lift). Pitch AltMomentumStep 0..6 (3 neutral; never reset across levels). word_7B1B ->
    AltPitchFrames 7C 7B 7A 79 7D 7E 7F; pose table ds:7B29. player.md 6.
12. **sub_67D7 -> ApplyCollectionRewards** (blues: level_update_player_bonuses). BonusLetterMask
    1Fh -> reward burst frame 6Eh at (X, Y-70h), mask 0, BonusCompleteFlag 1, BonusFlashTimer 2Ch;
    else SpecialItemMask (ds:6CA8h) bits 3..5 all set -> cleared, word_6BE2 -> EnemyTransformTimer =
    294h. Runs after PresentFrame. Effects of EnemyTransformTimer: UpdateObjects stops child
    scripts and remaps frames (ds:A801), ShakeMagnitude 9 at 7, ORs its low byte into
    ScriptFrameFlags; ProcessPlayerContacts destroys a touched enemy instead of hurting.
13. **Write-only / dead state.** byte_6BE8 (decrement only -> UnusedCountdown), byte_6BFF (set
    only -> BonusCompleteFlag), StateFrameCounter and VerticalInputHeld (written, never read).
14. **Idle look (InputLook ds:27E9h).** Consumer is UpdatePlayerStateIdle: look anim 13h and a
    camera pan step (ScrollViewRight/Left) like L+R held. Idle glance anim 11h chosen from
    SlowTickCount (ds:27F0h, 18.2 Hz wall time) & 1FFh in [10h,60h), [80h,B0h), [100h,200h).
15. **Hurt-lock soft-lock (oracle-confirmed, lock.py).** A hazard hit during the attack wind-up
    leaves AttackAnimLock = 40h; the hurt state does not clear it, so after the hurt timer the
    player stays frozen in frame 21h until Fire is pressed or a contact clears the lock.
16. **Camera-shake lift.** UpdateCameraShake raises PlayerY 3 px on odd ticks unless
    CurrentAnimId is 5 or 20h (20h = full-speed crawl key, from the |VelX| low-byte quirk).

## Open

1. MINOR - Fiction of the alt-mode vehicle (blues/pre2_port: "flying"). Rules are complete
   without it; only naming depends on it. Close by looking at the frames 79h..7Fh/30h..33h.
2. MINOR - Reachability of the hurt-lock quirk per level (needs a hazard tile within reach of an
   attack wind-up). Behaviour is exact; only "does a player ever see it" is open. Close by a
   level-data scan for hazard keys 1CAh/1CBh/A7h/A8h next to attackable positions.
3. MINOR - Ground type 4 reached as side class 4, side classes 3, 5..8, ground types 7+, ceiling
   3+: alias table targets documented, but absent from every shipped level (scan_classes.py), so
   unreachable without modified data.
4. MINOR - Projectile kinds 2 and 3 would jump to data words 0022h/003Ah; no shipped weapon has
   flags giving kind >= 2.
No BLOCKERs.

## Terms

| Term | canonical label(s) | meaning |
|---|---|---|
| player record | RenderSlots slot 1, PlayerX.. | 18-byte record at ds:4F1C, drawn as a sprite |
| overlay sprite | RenderSlots slot 0, PlayerOverlayBlink | weapon/vehicle sprite and melee hitbox |
| sub-pixel velocity | PlayerVelX, PlayerVelY | 1/16 px per frame; integrated with sar 4 |
| traction | MotionShift | 0..3; divides acceleration and friction by 2^n |
| foot / ground / head cell | UpdatePlayerTileContact | map cell of the feet, below, above |
| side class | SideTileHandlers | 0 free (fireflies), 1 wall, 2 deadly |
| ground type | GroundTypeTable, GroundTileHandlers | 0..6 per tile id |
| head class | CeilingTileHandlers | TileFlagsTable & 0Fh: 0, 1 bump, 2 deadly |
| hurt timer | PlayerHurtTimer | blink countdown; >= 16h forces the hurt state |
| energy | Energy, EnergyPieces | hearts 0..3, pieces 0..5 (6 per heart) |
| attack lock | AttackAnimLock | 40h until the release frame of an attack |
| recovery | AttackRecoveryTimer, WeaponRecoveryTime | input lockout after a release |
| alt mode | PlayerAltModeFlag, AltStateHandlers | vehicle mode (pickups 41h..4Ah) |
| flight / glide | PlayerAirFlags | bit 0 flying; ==1 glide gravity; bit 1 dive |
| pitch step | AltMomentumStep, AltPitchFrames | 0..6, 3 = level |
| freeze timer | EnemyTransformTimer | utensil reward: enemies frozen, 660 frames |
| drop-through | GroundTileReleaseLand, LandingBlockTimer | type 5 floor, Down within 4 frames |

## Discrepancies

pre2_port (hypothesis source):
- model.py: player x/y "12.4 fixed". Original: whole pixels; velocities are the 1/16 values.
  Evidence: UpdatePlayer integrate, UpdatePlayerCollision `sar 4` cell math.
- model.py: record +11h "death_state / alive". Original: PlayerHurtTimer, blink countdown
  decremented by DrawSpriteObjects; state 8 while >= 16h.
- TIMER_WORD "scale_level" / "boss zoom" for ds:6BE2. Original: EnemyTransformTimer (sub_67D7 sets
  294h; UpdateObjects / ProcessPlayerContacts consume).
- player_fsm_island.md: 6BC5 "forced/scripted-animation gate" (it is PlayerAltModeFlag); 27EA/27EB
  "run accelerate/decelerate" (they are Up/Down); "gravity 4 in water [6BC7]" (alt-mode glide,
  PlayerAirFlags == 1); F1 "debug kill-self" (respawn request costing a life, normal key).
- player_collision_island.md: ground 2..4 "slope shift" (traction: MotionShift); side class 0
  "wall-impact marker" (firefly spawn, RecordWallImpact); side scan "dh/0x10 rows" (misses the
  DH clobber, resolved item 6).
blues p2 (independent rewrite):
- Flight Down/no-Down branches swapped vs the original (original: Down held -> step--, flag 2,
  lift added; not held -> counter saturating decrement). Evidence: UpdatePlayer flight block
  (`or byte ptr PlayerAirFlags, 2` sites).
- Side scan uses the frame height (misses the DH clobber).
- level_update_tile2 ignores class 4 (original: alias to GroundTileLandSlope3 entry; no data).
- Head-bump push record is a static zero (cell 0) vs original ds:0000 'KEYB' text (cell 2554h);
  both no-ops with shipped maps.
- X bound uses tilemap width + 20 vs original CameraLeftLimit + 20 (columns).
docs/completeness.md:
- "byte_27E9 consumer unresolved": consumer is UpdatePlayerStateIdle (resolved 14).
- "transform timer" for sub_67D7/word_6BE2 (build/audit/content.md too): it freezes enemies.
- content.md / old ASM note "weapon 3 exists only as data": loc_87D8 sets 3 (pickup 0E0h); the
  current ASM comment at UpdatePlayerStateAttack already says so.

## For other owners

- LandingBlockTimer (LEVEL/INPUT): it is a "Down pressed recently" timer (4 frames, set by crouch,
  crawl and alt standing), consumed by GroundTileReleaseLand and TryCaveTrigger. The alt crouch
  handler sets it too (drop-through in alt mode).
- RecordWallImpact / SideTileWallImpactHandler: misnamed; suggest SpawnFireflyAtPlayer /
  SideTileFireflyBush (firefly records ds:6EA9, 20 x 8, 55AAh free, 1/8 px coordinates).
- GroundTileLandSlope1..3: suggest GroundTileLandTraction1..3 (they set MotionShift, not slopes).
- UpdateCameraShake (CAMERA): the CurrentAnimId 20h exemption is the crawl |VelX| key quirk.
- CheckBossHits (BOSS): tests slot 0 also in alt mode; clears PlayerAltModeFlag without clearing
  PlayerAirFlags (glide gravity persists until landing).
- CameraLeftLimit (CAMERA): used by UpdatePlayer as the maximum camera column (right bound),
  despite its name.
- EnemyTransformTimer (OBJECTS): UpdateObjects ORs its low byte into ScriptFrameFlags - an object
  script flag side effect while frozen.
- KeyDownF2 (ds:2830h): after EndSignal = 1 UpdatePlayer has a dead wait loop.
- StateFrameCounter, VerticalInputHeld: written only (no reader found in src/).
- Heart item handler ends with `ret` that aborts the remaining contact pass for that frame
  (ProcessPlayerContacts, OBJECTS/EFFECTS owner) - verify order dependence there.

## Source edits proposed outside the proposal format

RECORDS.INC: document the player overlay of the slot layout (comment only; the fields are DATA
labels). Insert after `RS_BLINK equ 11h ...`:

```
; Player record = slot 1 (PlayerX, ds:4F1C), fields are DATA labels:
; +6 PlayerVelX, +8 MotionShift, +9 PlayerFacing (word),
; +0Bh CurrentAnimId, +0Ch PlayerAnimPtr, +0Eh PlayerVelY,
; +10h SubAnimKey, +11h PlayerHurtTimer (= RS_BLINK).
; Velocities 1/16 px per frame; X/Y whole pixels (pos += vel sar 4).
```

Renames touch consumers outside src/ (tools/rename.py updates them for placeholders): c/
(sub_67D7 / c_sub_67D7, word_6BE2, byte_6BC9, byte_4F1B ...), tests/player.py (RECORD_FLAGS
names 'byte_6BE8', 'byte_4F1B'; clear_player names 'word_6BE2', 'word_6BB1'), c/effects.c,
c/objects.c, c/game.c.
