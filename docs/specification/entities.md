# Entities, children, effects and pools

Owner: SC-ENT. Source of truth: src/MODULE3.ASM (labels cited). The C rendering is c/objects.c
(UpdateObjects, UpdateObjectTerrain, ComputeBobOffset, the Update*Child handlers, the Spawn*
entity handlers, CullChildAt, TickEntityTimer, AllocChildRecord, AllocDebrisRecord,
IsInCameraWindow, ScriptStepBack/Forward, SkipScriptToMarker, SpawnDebrisLine,
SetChildOrbitPosition), c/effects.c (SpawnEffectBurst, SpawnFourDebrisParticles,
RandomDebrisFrame, SpawnPlayerBurst, SpawnDebrisElement, DestroyObjectWithDebris,
ApplyFollowerHitToObjects, TestHitboxOverlap, UpdateFollowerSlots, ProcessPlayerContacts) and
c/level.c (UpdateTerrainEntities, TryLandOnTerrainEntity, UpdatePopupRing, TickDebrisSlots,
UpdateBurstParticles, ResetLevelState). The per-kind enemy behaviour is in enemies.md; the data
is also in entity-kinds.json. Names are those proposed in build/proposals/SC-ENT.txt (old
placeholder in brackets on first use).

The C files carry `pre2_view.variant` / `pre2_pool_is_wide()` branches for the native wide-screen
mode. They are not original semantics. This document gives the original constants only.

Conventions:
- "Frame" means one gameplay frame (one MainFrameLoop pass; docs/timing.md).
- Positions are world pixels. Y is the bottom anchor (feet) of a sprite.
- Velocities are 1/16 px per frame unless stated otherwise. Integration is `pos += vel sar 4`
  (floor), with no sub-pixel remainder (physics-and-collision.md section 1).
- A "tile" or "cell" is 16 x 16 px. The tile coordinate is `pos sar 4`. A map cell index is
  row * 256 + column.
- "Kind" is the entity kind byte & 7Fh, a value from 0 to 12.

## 1. The model in one paragraph

A level holds a static **entity list**: spawn points loaded from the level file. Each entity has a
kind 0..12. Every frame each idle entity runs its **spawner** (EntityHandlerTable[kind]). When the
spawner's condition holds it allocates one **child** in a 12-slot pool and marks the entity busy.
The child is the enemy that moves, animates, hurts and is hit. It runs ChildHandlerTable[kind] every
frame until it is culled or killed.
- When a child dies, its entity is either **retired** for the rest of the attempt, or **kept**
  (entity flag 02h) and can spawn again.
- A culled child in a low state always leaves its entity respawnable.
- Separately, up to 16 **terrain entities** (moving or falling platforms) carry the player.
- Effects live in their own pools:
  - burst particles
  - score popups
  - the player trail ring
  - one-frame chain dots (ropes)
- ResetLevelState restores every entity, terrain entity and item from the level template at each
  level start and at every respawn.

## 2. Frame placement and ordering

MainFrameLoop order (MODULE1, the entity-relevant part):

1. UpdatePopupRing (trail ring)
2. UpdateFollowerSlots (player weapons vs children, section 9)
3. **UpdateObjects**:
   - boss / level-5 / level-9 hooks (bosses.md)
   - then the 12 child slots in ascending order
   - then the entity list in list order
4. UpdatePlayerProjectiles
5. UpdateBurstParticles
6. TickDebrisSlots (score popups)
7. **UpdateTerrainEntities**
8. UpdatePlayer
9. ProcessPlayerContacts (player body vs children, section 9)
10. BuildEffectDrawList, TryCaveTrigger, UpdateProximityTriggers, **UpdateCameraFollow**
11. UpdateEffectParticles (plots and frees the chain dots)
12. **DrawSpriteObjects** (sets or clears the "drawn" bit and ticks the blink counters)
13. then the HUD and the rest

The death-bounce loop (MODULE3 around cs:50DE) runs UpdatePopupRing, UpdateObjects, the
projectiles, UpdateBurstParticles, TickDebrisSlots and the draw passes. It does not run
UpdateFollowerSlots or UpdateTerrainEntities. Children therefore keep moving while the player dies.

Consequences a reimplementation must keep (all observable):
- UpdateObjects and UpdateTerrainEntities see **PlayerX/PlayerY and CameraCol/CameraRow of the
  previous frame**, because the player and camera update later in the frame.
- The child "drawn" bit (frame word bit 13) read by culling and contacts is the result of the
  **previous** DrawSpriteObjects pass.
- Children move first, then entities spawn. A child spawned this frame moves for the first time on
  the next frame. Its first update is also the first time its handler runs.
- No child handler allocates a child. Every spawn happens in the entity walk, so the child walk
  never sees a slot appear behind it.
- Weapons hit children (UpdateFollowerSlots) **before** the children move. The player body contacts
  them (ProcessPlayerContacts) **after** they move and after the player moves.
- Slot order is observable:
  - The weapon test and the contact test take the **first** matching child in ascending slot
    order.
  - In DrawSpriteObjects a lower slot index is drawn later, i.e. on top.

## 3. Entity list (ds:8489, `EntityArena`; RECORDS.INC ENT_*)

Storage is a 2048-byte arena of variable-stride records copied from the level template (section 8).

| Off | Width | Name | Meaning |
|---|---|---|---|
| +0 | u8 | stride | record size in bytes. Any stride >= 32h ends the list (unsigned compare in UpdateObjects). Shipped lists end with FFh. Stride 0 would loop forever |
| +1 | u8 | kind | bits 0..6 = kind (index into both handler tables); bit 7 = expert only: the entity is skipped unless ExpertMode == 1 |
| +2 | u16 | sprite | the child's initial frame word (also the script key, section 5); FFFFh = **retired** (skipped for the rest of the attempt) |
| +4 | u8 | flags | see below; rewritten by the spawner |
| +5 | u8 | hit points | copied to child +0Fh at spawn |
| +6 | u8 | period | in units of 4 frames (see TickEntityTimer) |
| +7 | u8 | timer | saturating frame counter (FFh max); kind 10 child reuses it as a charge countdown, kind 12 child as an off-screen counter |
| +8 | s8 | score class | kill popup frame = cbw(+8) + 4Ah |
| +9..+0Ch | | position | kinds 0 and 10: a tile box `x, y, w, h` (bytes). All other kinds: X word at +9, Y word at +0Bh (pixels; the child spawn point / anchor) |
| +0Dh.. | | parameters | per kind (enemies.md) |

Strides used by the shipped data (always the same per kind):

| Kind | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Stride | 0Dh | 0Dh | 0Fh | 0Eh | 11h | 10h | 15h | 0Fh | 11h | 13h | 0Eh | 10h | 0Fh |

Entity flags (+4). The spawner overwrites them; only kind 9 keeps the template bits.

| Bit | Meaning | Evidence |
|---|---|---|
| 01h | on death: knockback fall with the death script (else: particle burst). Cleared when this entity's child hurts the player | DestroyObjectWithDebris, ChildFallOrDie (loc_7CDA), ProcessPlayerContacts hurt path |
| 02h | keep: after the child dies the entity stays (respawnable); clear = retired (sprite := FFFFh) | ChildDeath (loc_7CFF) |
| 04h | busy: the child is alive; the entity walk skips the entity | UpdateObjects, every spawner, ChildDeath, CullChildAt |
| 08h | the child has terrain response (UpdateObjectTerrain: gravity, ground, walls) | UpdateObjects |
| 10h | the child cannot be contacted or hit | ProcessPlayerContacts, ApplyFollowerHitToObjects |
| 20h | landing does not bounce (YVel := 0 instead of -YVel/2) | UpdateObjectTerrain |
| 40h | climber: a wall ahead starts a climb instead of a turn | UpdateObjectTerrain |
| 80h | with 40h: climbing now. Without 40h: when (flags & C8h) == 88h, the death knockback keeps 08h (the dying child still collides with the terrain) | UpdateObjectTerrain, DestroyObjectWithDebris |

Flags written at spawn: kind 0: 07h. Kinds 1, 10: 17h. Kind 2: 05h. Kinds 3, 11: 37h. Kinds
4..8: 05h. Kind 9: template | 05h, also | 80h on level 6. Kind 12: 8Fh.
- Shipped template flags are 00h, 01h, 03h and 08h. They matter only for kind 9: in levels 6 and 8
  its template has 08h.
- In level 6 the result is 8Dh, so the dying patrol keeps its terrain response. In level 8 it is
  0Dh, so the dying patrol falls through the floor.

**TickEntityTimer** (MODULE3): timer := min(timer + 1, FFh). The period has elapsed when
`(timer >> 2) >= period` (CF = 0).
- Period FFh never elapses, because (FFh >> 2) = 3Fh.
- Period 0 elapses at once.
- The longest usable period is 3Fh, about 252 frames.
- The timer advances only on the frames that call it:
  - child state 0 of kinds 0, 3 and 4
  - hop state 0 and state 0Ch
  - the spawners of kinds 10, 11 and 12, which inline the same test
- ChildDeath and the low-state cull reset the timer to 0. Kind 12 resets it on spawn.

Expert gating: kind-bit-7 entities exist in levels 0, 1, 2, 4, 5, 6 and 7 of the shipped data
(41 records: level 0: 3, 1: 12, 2: 6, 4: 9, 5: 5, 6: 4, 7: 2; see entity-kinds.json). ExpertMode is the difficulty byte (owned by PROG/FRONT).

## 4. Render slots and child records (ds:4F0A, `RenderSlots`, 116 x 12h; RECORDS.INC RS_*)

One array of 18-byte records serves every drawn sprite. Fields +0 X, +2 Y, +4 frame word and +11h
blink are common. The rest is reused per region.

| Slots | ds | Region | Writer |
|---|---|---|---|
| 0 | 4F0A | player display/attack sprite | player (player.md) |
| 1 | 4F1C | player record (PlayerX/Y/frame/vel) | player |
| 2..5 | 4F2E | player projectiles (followers) | player |
| 6..10 | 4F76 | player trail ring (5) | PopupRingHead |
| 11..22 | 4FD0 | **children** (12) | AllocChildRecord |
| 23..54 | 50A8 | burst particles (32) | SpawnEffectBurst, Spawn*Particle |
| 55..74 | 52E8 | item draw list (20), rebuilt each frame; reused for exit tally flights | BuildEffectDrawList (PROG) |
| 75..90 | 5450 | score popups (16) | SpawnDebrisElement |
| 91..97 | 5570 | terrain entities (7) + terminator | UpdateTerrainEntities |
| 98..102 | 55EE | level-5 projectile mirrors (BOSS) | |
| 103..107 | 5648 | boss parts (BOSS) | |
| 108..115 | 56A2 | gauge (BOSS) | |

Frame word (+4), common to all slots:
- bits 0..12 = frame number
- bit 13 (2000h) = **drawn**: DrawSpriteObjects clears it and sets it again only when it actually
  drew the sprite this pass, so it means "on screen last frame"
- bit 14 (4000h) = flash request: consumed by the draw, which draws the sprite in all planes for
  one frame
- bit 15 = mirror
- FFFFh = empty slot

+11h is the blink countdown. DrawSpriteObjects decrements it, saturating at 0. While it is nonzero
the sprite is drawn only on frames with `SpritePassCounter & 3 == 0`. SpritePassCounter is the frame
counter incremented once per DrawSpriteObjects. Because the draw ticks +11h, a slot with blink != 0
is "not drawn" on 3 of 4 frames. Culling and contacts can see that.

Child record (slots 11..22):

| Off | Width | Meaning |
|---|---|---|
| +0, +2 | s16 | X, Y |
| +4 | u16 | frame word (rebuilt every frame from the script, section 5) |
| +6 | u16 | owner entity (pointer into the entity list) |
| +8 | s16 | XVel. FFFFh = "face left, do not move" (UpdateObjects skips the X step for exactly FFFFh); +1 faces right and also moves 0 per frame (floor of 1/16) |
| +9 | u8 | high byte of XVel; its bit 7 becomes the mirror bit (RS_FACING) |
| +0Ah | s16 | YVel (positive = down) |
| +0Ch | u16 | script pointer (ds offset into ChildScriptTable) |
| +0Eh | u8 | state; FFh = dying (shared death path) |
| +0Fh | s8/u8 | hit points (from entity +5); weapon damage subtracts with borrow = death |
| +10h | u8 | hit counter: bits 0..1 = airborne stomps (the 3rd kills); bits 2..5 = pogo bounces (+4 each, stops at 0Bh << 2). Index of KillPopupCounts = (+10h >> 3) & 7, at most 5 |
| +11h | u8 | blink countdown (common) |

Particle record (slots 23..54):
- +6 = XVel (word)
- +9 = source link word (FFFFh = none). It is read by SpawnDebrisElement when an item record is
  picked up.
- +0Ch = lifetime
- +0Eh = YVel
- +11h = blink

Score popup (75..90): +0Ch = lifetime. Trail ring (6..10): the frame only.

These variants are named in include/RECORDS.INC (RS_*, ENT_*, ENTF_*, DEBRIS_*, TERR_*).

## 5. The child update (UpdateObjects child walk)

For each child slot in ascending order with frame word != FFFFh:

1. `Y += YVel sar 4`. Then `X += XVel sar 4`, except when XVel == FFFFh.
2. If owner flag 08h is set: **UpdateObjectTerrain** (section 6).
3. Script step. The script pointer moves over words:
   - A negative word is a relative byte jump (pointer += word) and the walk continues.
   - The first word >= 0 is the command.
   - FFFEh as a jump means "stay on the current word" (hold the frame).
4. ScriptFrameFlags := (command bits 13..15) OR (low byte of EnemyTransformTimer).
   - Quirk: while the EnemyTransformTimer transform timer runs, its low byte makes ScriptFrameFlags
     nonzero for every child (except on the frames where the low byte is 0, i.e. timer 200h and
     100h). That triggers the event-driven kinds 10 and 11 (the only readers).
5. Frame := (command & 1FFFh) + 138h.
6. Transform remap: if EnemyTransformTimer != 0, look the frame up in ChildFrameRemapTable (ds:A801).
   - The table holds triples (low, high, replacement), ascending, ended by low == FFFFh.
   - A frame in [low, high] is shown as replacement + 35h, and the script pointer is not advanced
     this frame. A frame outside every range is shown unchanged and its script advances normally
     (shipped table: 138h..194h except 13Dh is remapped; 13Dh and frames above 194h are not).
   - EnemyTransformTimer == 7 sets ShakeMagnitude := 9.
7. Frame word := (old & 6000h, i.e. keep drawn and flash) | (XVel bit 15 as mirror) | frame.
8. Call ChildHandlerTable[kind of owner] with SI = child.

The kind is taken from owner +1 as an 8-bit `shl bl,1`:
- Kinds 80h..FFh index like kind & 7Fh.
- Kinds 13..127 would index past the 13-entry tables. No shipped data uses them.

**Scripts** (ChildScriptTable, ds:A871):
- The table is divided into sections, each headed by `7D01h, kind`.
- Inside a section each entry begins with its key = entity sprite - 138h.
- At spawn UpdateObjects searches from A86Fh + 2 for the section of `kind & 7Fh`, then for the
  first word equal to the key. The child's script pointer (+0Ch) is set to that key word itself,
  so the key is also the entry's first frame command (frame key + 138h = the entity sprite).
- The search has no bound, and the first equal word wins. Example: in kind 9 the key for sprite
  13Ah matches inside the entry of sprite 139h.
- Inside an entry, 7D00h separates the live script from the death script.
- ScriptStepForward advances to just past the next jump word (negative word). Handlers use it for
  "next animation phase".
- ScriptStepBack moves back to the nearest jump word before the pointer.
- SkipScriptToMarker moves to just past 7D00h (the death animation).

The scripts are DATA in src/MODULE1.ASM (ChildScriptTable). Per-level entity records are
dumped by tools/content.py (level-format.md). A reimplementation can carry the scripts as data:
a list of (frame, event bits) per phase, with phase jumps.

## 6. Terrain response (UpdateObjectTerrain)

This runs after the velocity step, for children whose owner has flag 08h.

Cells:
- foot = (Y sar 4, X sar 4)
- above = the foot cell minus one row
- wall = the cell one column ahead in the direction of XVel (none when XVel == 0), one row up,
  classed by SideTileClassTable

Order of the tests:

1. **Climbing** (owner 40h and 80h):
   - Wall class == 0 (the wall ended): ScriptStepBack, YVel := 0, owner flags &= 7Fh, Y -= 10h,
     and return.
   - Otherwise X -= XVel sar 4 (X held while YVel climbs), and return.
2. **Wall ahead** (class != 0):
   - Climber (40h): ScriptStepForward, owner |= 80h, YVel := -10h, X += (XVel sar 1) sar 1, and
     return.
   - Others: XVel := -XVel and X += new XVel sar 4. Then continue with the ground test.
3. **Ground**:
   - If GroundTypeTable[tile above] != 0, the ground cell is the one above.
   - Else, if GroundTypeTable[foot tile] != 0, the ground cell is the foot cell.
   - Else (none): gravity. YVel += 10h while YVel < 100h (signed), and return.
   - Found: Y := (Y & FFF0h) of the ground cell + ComputeBobOffset(tile). This is the slope height:
     - Translate the tile id through TileSolidProps.
     - Property bits 30h clear: a fixed signed offset.
     - Bit 10h set: q + (prop & 0Fh); otherwise (prop & 0Fh) - q; with q = (X & 0Fh) / 3.
   - Then YVel := 0 if owner flag 20h is set. Otherwise YVel := (-YVel) sar 1, and 0 when the
     magnitude is <= 20h (bounce).

ComputeBobOffset is the child twin of the player's SlopeHeightOffset (physics-and-collision.md).
SideTileClassTable (7E5Eh) is the table the chain-dot overflow writes into (section 10).

## 7. Culling and death

**IsInCameraWindow(X, Y)** is used by the "when visible" spawners (kinds 1..9, 11):
- Visible when (X sar 4) - CameraCol is in [-2, 22] and (Y sar 4) - CameraRow is in [-2, 13].
- Signed compares on the tile offsets.
- FineScroll is ignored.
- The test uses the camera of the previous frame.

**CullChildAt(child, X, Y)**. Most handlers call it first with the child's own X/Y. The orbit kind
passes the owner anchor (+9/+0Bh).
- It is skipped when the state is FFh, or when the child was drawn last frame (+5 & 20h).
- Otherwise the child is far when |X - PlayerX| > 140h or |Y - PlayerY| > 12Ch. The difference is
  signed; the compare after abs is unsigned.
- Far, state >= 0Ah: **ChildDeath** (loc_7CFF):
  - owner timer := 0
  - child frame := FFFFh
  - owner busy cleared
  - the entity is retired (sprite := FFFFh) unless keep (02h)
- Far, state < 0Ah:
  - child freed
  - owner busy cleared
  - owner timer := 0
  - the entity stays (it can respawn when its condition holds again)

Kind-specific removal (enemies.md):
- Kind 9 (patrol) has its own range test, does not use CullChildAt, and never retires.
- Kind 12 dies after 9Ah frames off screen.
- Kind 10 removes itself after its charge.

**Shared dying state FFh** (ChildFallOrDie, loc_7CDA). Each handler calls it in state FFh:
- Owner flag 01h clear: ChildDeath now. The burst has already been spawned by
  DestroyObjectWithDebris.
- Flag 01h set: knockback fall.
  - If the child was not drawn last frame and PlayerY < child Y (signed): ChildDeath.
  - Otherwise YVel += 0Fh while YVel < F0h (signed).
  - Movement continues through the generic step. Terrain applies only if 08h survived (section 9).

## 8. Retirement, reset and lifetime

ResetLevelState copies the level template 9203h -> 815Eh (10A5h bytes). It runs at level start,
at level exit and at every respawn/checkpoint (level-progression.md). The copy restores:
- every entity: sprite, flags, timers, parameters
- the terrain entities
- items and boss data

It also frees every render slot, sets the chain-dot records and the level-5 records to FFh, and
sets PopupRingHead := 4F76h.

So:
- Retirement lasts until the next death or level start.
- Killed enemies come back after a respawn.
- Children never survive a reset.

PlayerBoxSpawnIndex and SpawnSideToggle are zeroed only on the LevelStart path (MODULE1). They survive a checkpoint respawn. RebaseEntitySpriteRefs (MODULE2) runs once at
level load, before the template copy. It adds the sprite bank to every ENT_SPRITE below the first
stride > 32h (`ja`, so a stride of exactly 32h is processed there but ends the UpdateObjects walk;
no shipped list has one).

## 9. Hits and contacts

**Weapons -> children** (UpdateFollowerSlots, then ApplyFollowerHitToObjects), before UpdateObjects:
- FollowerOverlapMode := 1 (full-width overlap, no landing detection).
- Each of the 4 live projectile records at 4F2E, then slot 0 (the attack sprite) unless the player
  is in alt mode, is tested against the 12 children in ascending order.
- The **first** child that matches takes the hit. A match requires:
  - live (frame word != FFFFh)
  - state != FFh
  - owner flag 10h clear
  - TestHitboxOverlap
- Hit: hit points (+0Fh) -= PlayerAttackPower; flash (+5 |= 40h); the projectile record is freed.
  - No borrow: knockback X -= XVel sar 2.
  - Borrow: sound 2 and DestroyObjectWithDebris.
- A slot-0 hit sets PlayerVelY := FFB0h when VelY != 0 (owned by PLAYER).
- One child per weapon record per frame. The drawn bit is NOT required, so an off-screen child can
  be hit.

**TestHitboxOverlap(a, b)** (both are slot records):
- Quick rejects: |dX| >= 40h, |dY| >= 46h.
- The lower record (larger Y) supplies FrameHeights[frame]. The two overlap vertically when
  lowerY - height < upperY.
- Horizontally, each left edge = X - FrameHotX[frame]. The record with the smaller left edge
  supplies its FrameWidths value w.
- Overlap when leftSmall + w > leftLarge.
- In contact mode (FollowerOverlapMode = 0) w is halved, and a "landing" is detected. LandingFlag++
  and LandingDepth = penetration when PlayerVelY >= 80h (whichever record is above), or when the
  depth <= height/2 and the lower record (larger Y) is not the player, i.e. the player is the upper
  record.
- LandingFlag := 0 at entry. The routine is shared with items and bosses.

**Player body -> children** (ProcessPlayerContacts child loop; the routine is owned by PROG, the
child effects are here):
- Skipped while PlayerHurtTimer != 0.
- A child qualifies when all of these hold:
  - live
  - **drawn last frame**
  - owner flag 10h clear
  - state != FFh
  - TestHitboxOverlap(player, child)
- Children are scanned in ascending order.

Cases:

1. EnemyTransformTimer != 0 (transformed player): DestroyObjectWithDebris, and **continue** with the next
   child. All overlapping children die in one frame.
2. LandingFlag set and PlayerVelY >= 0 (stomp from above):
   - PlayerAirFlags != 0 (alt-mode flight, or the glide left over by the boss-hit quirk, player.md):
     - If VelY > 20h: popup frame 52h + 2*(stomps & 3), flash.
       - If stomps & 3 == 2 (third stomp): kill. State FFh, death script, owner flag 08h cleared,
         YVel := FF38h, XVel := 3*|PlayerVelY| pointing away from the player. Return with no
         player bounce.
       - Else stomps++.
     - Bounce: PlayerVelY := FFA0h.
   - PlayerAirFlags == 0 (ordinary stomp; "pogo" bounces):
     - Sound 3.
     - If the pogo count (+10h >> 2) != 0Bh: +10h += 4. When the new count n is even, a popup from
       StompPopupFrames[n/2].
     - Bounce: PlayerVelY := FFC0h, or FF20h when Up is held (InputUp).
   - Both stomp cases then set FallCounter := 0 and PlayerY -= LandingDepth, and **return** (one
     stomp per frame).
3. Otherwise **hurt**:
   - sound 9
   - owner flag 01h cleared (that enemy will now die by burst, not knockback)
   - PlayerHurtTimer := 2Ch, AttackAnimLock := 0, PlayerVelY := FF80h, PlayerVelX := -4*PlayerVelX,
     PlayerAirFlags := 0
   - Alt mode is lost instead of energy when it was on. Otherwise Energy--, and below 0 a respawn.
   - **Return.**

**DestroyObjectWithDebris(child, owner, hitter)**:
- Popups: n = KillPopupCounts[(+10h >> 3) & 7]. The table [KillPopupCounts] is 1, 2, 3, 4, 6, 8; index
  <= 5 is reachable.
  - Popup frame = cbw(owner+8) + 4Ah (score frames: SpawnDebrisElement adds
    BonusPointTable[frame-4Ah]).
  - Piece i (0..n-1) is placed at (X + 9i, Y + 7i) with lifetime 2Ch - 4(n - i).
  - Quirk: the lifetime is written through LastDebrisSlot. When the popup pool is full the score is
    still added, and a stale slot's lifetime is changed.
- State := FFh.
- Owner flag 01h clear: SpawnEffectBurst of 6 particles, frame 2046h, seeds X 30h / Y FF80h. The
  child is freed by its handler on the next update (ChildDeath).
- Flag 01h set: knockback.
  - SkipScriptToMarker.
  - Owner flag 08h cleared, unless (flags & C8h) == 88h.
  - YVel := -8 * min(PlayerAttackPower, 19h).
  - XVel := YVel sar 1, negated unless the hitter +5 bit 80h (mirrored hitter -> knocked left).

## 10. Pools

| Pool | Records | Location | Allocation | When full | Iteration |
|---|---|---|---|---|---|
| Children | 12 | slots 11..22 | AllocChildRecord: lowest free (frame == FFFFh) | spawn fails (CF = 1; the entity stays idle and retries next frame) | ascending; first match wins for hits and contacts; lower = drawn on top |
| Burst particles | 32 | slots 23..54 | SpawnEffectBurst fills free records in ascending order | the remaining particles of the burst are dropped | ascending |
| Score popups | 16 | slots 75..90 | SpawnDebrisElement: lowest free | no popup; score still added; LastDebrisSlot stale | ascending |
| Trail ring | 5 | slots 6..10 | PopupRingHead ring (player) | overwrites | backwards from the head |
| Chain dots | 20 x 6 bytes | ds:7DE6 (`DebrisRecord`) | AllocDebrisRecord: first record with word FFFFh, **no bound** | overflow (below) | plotted and freed in the same frame by UpdateEffectParticles |
| Terrain slots | 7 + terminator | slots 91..97 | sequential per frame | overflow (section 11) | record order |

Chain dots:
- Fields: +0 anchor X (FFFFh = free), +2 anchor Y, +4 angle byte (256 per turn), +5 distance in px.
- Plot position (UpdateEffectParticles, exact integer form): X += ((s8 SineTable[a] sar 2) *
  s8 dist) sar 4, Y += ((s8 CosineTable[a] sar 2) * s8 dist) sar 4 (8-bit sar, signed IMUL, 16-bit
  sar). SineTable (ds:6F90) is the sine; CosineTable (ds:7090) is the cosine.
- One white pixel per dot, written with GC function OR (1003h), not XOR, all four planes; plotted
  only when Y - cbw(FineScroll) - CameraRow*16 < B0h and X - CameraCol*16 < 140h (unsigned).
- SpawnDebrisLine emits 3 dots per rope per frame: anchor = owner (+9, +0Bh - 18h), steps s, 2s, 3s
  with s = length sar 2 (signed byte).
- Six rope children fit.
- Quirk: a seventh rope in one frame runs past the pool into SideTileClassTable and the following
  tables. With the shipped data the first FFFFh word at a 6-byte step is at ds:816Ah (inside
  TileForegroundGraphic). Those records are never freed and corrupt the tables until the next ResetLevelState.
  A static count of rope kinds (2 bob, 3 walker-on-rope, 4 orbit) in one screen window gives at most
  6 in level 1, so it is probably unreachable. Not proven.

**SpawnEffectBurst(vx, vy, count)**:
- Writes particles at EffectOriginX/Y with frame EffectFrame, lifetime C6h and blink 0.
- Velocities fan out:
  - Every particle negates vx.
  - After every even-numbered particle, vx -= 10h and vy -= 10h. Past 12 particles vx restarts from
    0 before that subtraction.
- count = 0 fills every free record (16-bit count).
- ProcessPlayerContacts accepts a pool contact only when lifetime <= BCh, i.e. 10 frames after the
  spawn (PROG).

SpawnFourDebrisParticles:
- 4 single bursts with RandomDebrisFrame frames.
- Seeds start at vx 20h, vy FF60h. vx is negated each time; when the result is >= 0, vx -= 10h and
  vy -= 10h.
- RandomDebrisFrame = 2080h + r, where r = NextWindRandom & 7Fh, redrawn while r >= 5Fh.

SpawnPlayerBurst:
- Count = 6*Energy + EnergyPieces, with EnergyPieces added to the low byte only (no carry). Nothing
  happens when that low byte is 0. The particles come from (PlayerX, PlayerY - 30h).
- Frame 2046h, seeds 30h / FF80h.
- Energy and EnergyPieces := 0.

**UpdateBurstParticles** (slots 23..54):
- Lifetime-- first:
  - > 0: physics.
  - = 0: blink := 0Fh (the particle freezes and blinks for 15 frames).
  - < 0: freed once the blink reaches 0.
- Frames 136h, 134h, 12Ch and 132h clamp the lifetime to 32h and skip the tile tests. Frame E5h
  skips the tile tests.
- Physics:
  - X += VX sar 4. X < 0 clamps X to 0 and negates VX; X >= 1000h (unsigned) negates VX.
  - Y += VY sar 4. VY += 9 while below 100h.
  - Moving down onto GroundTypeTable class != 0: VY := (-VY) sar 1, and VX moves 8 toward 0.
    - Quirk: VX becomes 0 when its high byte changes, which also happens when |VX| crosses a
      multiple of 100h.
  - Else (not moving down onto ground), a side class in the cell above negates VX and steps X.
- Frames 46h..49h cycle on even SpritePassCounter while VX != 0.

**TickDebrisSlots** (score popups):
- Y -= 1 and lifetime -= 1 per frame.
- Freed only when the lifetime is exactly 0. Quirk: an equality test, so a lifetime written <= 0
  lives about 65536 frames.

**UpdatePopupRing** (trail ring):
- Walks backward from PopupRingHead.
- Each frame: frame (& 1FFFh) + 1 and Y - 1. Freed at frame 3Ah (trail frames 35h..39h).
- Quirk: the empty test is dead because the word is masked first. An empty record becomes 2000h,
  then is >= 3Ah and freed again, and its Y is still decremented every frame.

**SpawnDebrisElement(frame, source)** (popup spawner, used by PROG/PLAYER as well):
- Frames 4Ah..5Ah add BonusPointTable[frame - 4Ah] to the score before the pool search.
- Lifetime 2Ch.
- A source at or above 50A8h marks its +9 link record dead (picked-up item).

## 11. Terrain entities (ds:9107, 16 x 0Fh; drawn in slots 91..97)

The record has +0 X, +2 Y, +4 sprite (FFFFh = free) and +6 flags:
- low nibble 8 = falling platform; otherwise the direction is flags & 7
- 40h = ridden (set this frame by the visibility pass)
- 80h = always moving

At entry PlayerOnPlatform := 0. Records are processed in order. The exact algorithm is in the
UpdateTerrainEntities comment in the proposal and in c/level.c. In summary:

**Falling**: +7 fall speed, +9 ride-delay reload, +0Ah state, +0Bh displacement below rest, +0Dh
countdown.
- State 0:
  - Rises 8 px per frame back toward displacement 0. `sub ax,8 / jge` is a signed compare, so
    8000h..8007h clamp to 0.
  - When ridden: if +7 != 0 it falls at once; else it falls after +0Dh ridden frames.
  - +7 is cleared (byte := 0) on every state-0 frame whose displacement - 8 is negative (the rise
    completes, and every frame at rest) and when a fall starts. So +7 != 0 only while the platform
    is still rising back after a fall (it keeps the last fall speed): riding it then drops it at
    once, and a new fall always starts from speed 0.
- State 1:
  - speed += 8 up to C0h; displacement += old speed sar 4 (written to PlatformDeltaY).
  - Stops on a tile of GroundTypeTable class not in {0, 6}, or 3 rows below the map. Then
    +0Dh := 16h and state 2.
- State 2:
  - Counts +0Dh down while not ridden.
  - Then state 0 with +0Dh := +9.
- Quirk: states 0 and 2 do not write PlatformDeltaY. It is stale, from the previous record or the
  previous frame.

**Directional**: +7 target speed (signed), +0Eh current speed, +0Ah cruise period, +0Ch counter.
- Idle while speed == 0, target >= 0 and flags & C0h == 0. It waits to be ridden or for flag 80h.
- The speed moves 1 toward the target per frame.
- Step by direction: 0 (0,-v), 1 (v,-v), 2 (v,0), 3 (v,v), 4 (0,v), 5 (-v,v), 6 (-v,0), 7 (-v,-v).
- At cruise speed the counter runs. At +0Ah the target word is negated (reverse).

**Visible** when X - CameraCol*16 is in (-20h, 160h) and Y - CameraRow*16 is in (-20h, D0h). X is
written to the next slot before the Y test. Then:
- If PlayerVelY > -10h: flag 40h is set and TryLandOnTerrainEntity runs.
- Not landed: flag 40h is cleared and the slot is drawn 2 px higher.
- Flag 40h changes only while the platform is visible.

**TryLandOnTerrainEntity** probes with player frame 7 at PlayerY + max(DeltaY, 0). On landing:
- PlayerOnPlatform := 1, MotionShift := 0, PlayerX += DeltaX, FinishPlayerLanding.
- Then either snap to top + 1 with VelY := 1, or VelY := DeltaY << 4 (physics-and-collision.md
  covers the player side).

Quirk: with exactly 7 visible platforms the terminator loop starts at BX = 0 and writes FFFFh every
12h bytes across the whole data segment, 65536 times. With more than 7 visible it first overwrites
slots 98.. (55EEh).
- The shipped levels hold at most 14 terrain entities (level 6). A static estimate puts at most
  about 5 in one view.
- blues stops processing at 7 instead.

## 12. Random numbers consumed

| Consumer | Calls |
|---|---|
| UpdateWanderingChild re-plan | StepRandomSeed, NextWindRandom, NextWindRandom, StepRandomSeed |
| SpawnChildRandomY (kind 11 spawn) | NextWindRandom x1 |
| RandomDebrisFrame | NextWindRandom x (1 + rejections); 4 per SpawnFourDebrisParticles |
| SpawnDriftParticle, SpawnFallingParticle (BOSS) | NextWindRandom x1 each |

No other routine in this subsystem draws a random number. Spawning, culling, hits and the scripts
are deterministic given the frame inputs. The order of RNG calls follows the walk order (section 2).

## 13. Presentation vs simulation

| Item | Class | Note |
|---|---|---|
| child X/Y/vel/state/script, entity flags/timers | simulation | |
| drawn bit (+5 & 20h) | **simulation input** | culling, contacts and kind 12 read it. "Drawn" = inside the DrawSpriteObjects clip in the previous frame, and not skipped by blink |
| blink +11h | simulation input (via drawn) | |
| flash bit 4000h | presentation | |
| chain dots | presentation, except the overflow quirk | |
| particles, popups, trail | presentation; score added at popup spawn | the particle pool is also contactable (PROG) |
| slot order | simulation (hit priority) and presentation (draw order) | |

## 14. Uncertainty

See evidence/SC-ENT.md `## Open`. In short:
- The exact on-screen clip that defines "drawn" belongs to DrawSpriteObjects (PRES).
- Whether 7 rope emitters or 7 visible platforms ever happen in the shipped data is not proven.
- The transform (EnemyTransformTimer) and PlayerAirFlags meanings belong to PLAYER.
