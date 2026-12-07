# SC-ENT ledger (entities, children, effects, pools, terrain entities)

Spec files: docs/specification/entities.md, docs/specification/enemies.md,
docs/specification/entity-kinds.json. Proposal: build/proposals/SC-ENT.txt (validated with
`apply.py --dry`). Shipped-data claims come from a scratch dump of the level templates (all 16
levels, taken through the existing RND.level_state harness). That is the same data tools/content.py
parses.

## Resolved

1. **Entity list fields and kinds (Q1).**
   - Variable stride, ending at the first stride >= 32h.
   - +1 kind (bit 7 = expert only, byte_B198 == 1).
   - +2 sprite (FFFFh = retired), +4 flags, +5 child hit points.
   - +6 period in 4-frame units, +7 saturating timer, +8 signed score class.
   - +9..+0Ch: a tile box (kinds 0 and 10) or an X/Y point; +0Dh.. per-kind parameters.
   - The same kind index selects EntityHandlerTable and ChildHandlerTable (13 entries each).
   - The strides per kind are constant in the data.
   - Evidence: UpdateObjects, TickEntityTimer, every spawner, DestroyObjectWithDebris, the shipped
     templates.
2. **Child records and state machines (Q2).** The field map and all 13 state machines are in
   enemies.md.
   - States >= 0Ah mean "committed": a cull in that state takes the full death path. FFh = dying.
   - XVel FFFFh = "face left, do not move".
   - +10h packs the stomp count (bits 0..1) and the pogo count (bits 2..5).
   - Evidence: UpdateObjects, CullChildAt, loc_7CFF/loc_7CDA, the handlers, ProcessPlayerContacts.
3. **Culling and the camera.**
   - IsInCameraWindow tests the tile offset against [-2, 22] x [-2, 13] and ignores FineScroll.
   - CullChildAt uses |dX| > 140h or |dY| > 12Ch from the player, and is skipped when the child was
     drawn or is dying.
   - Both use the previous frame's camera and player, by frame order (MainFrameLoop).
   - Kinds 4, 9 and 12 have their own rules.
4. **Retire vs respawn.**
   - ChildDeath retires the entity unless flag 02h. The resulting live flags make kinds 0, 1, 3, 10,
     11 and 12 respawning generators; kinds 2 and 4..9 die permanently until ResetLevelState.
   - A cull in a state < 0Ah always leaves the entity respawnable.
   - Evidence: ChildDeath, the flag values each spawner and handler writes.
5. **Pools (Q3).**
   - Sizes: children 12, particles 32, popups 16, trail 5, chain dots 20 (no bound), terrain slots
     7 + terminator.
   - Exhaustion behaviour and iteration order are in entities.md section 10. Ascending order is
     observable as hit priority and draw stacking.
6. **Terrain entities and the signed compare (Q4).**
   - `sub ax,8 / jge` in falling state 0 is a true signed 16-bit compare: displacements
     8000h..8007h clamp to 0.
   - The falling and directional state machines and the visibility and riding pass are documented.
   - PlatformDeltaY is stale in falling states 0 and 2.
   - Overflow: exactly 7 visible platforms walks the terminator over all of DS.
   - Evidence: UpdateTerrainEntities, TryLandOnTerrainEntity.
7. **Polymorphism of render slots (Q5).**
   - One 116 x 12h array with region-specific field reuse: the slot map and the per-region field
     tables are in entities.md section 4.
   - The drawn bit (2000h) and the blink counter (+11h) are written by DrawSpriteObjects and are
     simulation inputs.
8. **Spawner triggers, word_A341/A343 (Q6).**
   - Every trigger is exact in enemies.md.
   - word_A341 = PlayerBoxSpawnIndex: byte offset 0..0Eh, +2 per allocation.
   - word_A343 = PlayerBoxSpawnOffsets: +120, +100, -90, +110, -120, +40, +80, +60.
   - Both are zeroed on the LevelRestart path only.
9. **Scripts.**
   - ChildScriptTable (ds:A871) is made of sections `7D01h, kind`; entries are keyed by sprite -
     138h; 7D00h is the death marker.
   - ChildFrameRemapTable (ds:A801) is the transform remap.
   - ScriptFrameFlags = event bits | low byte of word_6BE2 (quirk).
10. **Placeholders.**
    - byte_6BC0/6BC1 = WanderStepX/Y: re-plan direction bytes, written and read only in
      UpdateWanderingChild.
    - word_A30E/A310 = WanderDistSqLow/High (32-bit squared distance).
    - byte_A3F1 = KillPopupCounts.
    - unused_66D3 = TestHitboxOverlapInset: dead variant of the overlap test (height - 3, halved
      widths, no landing).
    - unused_6760 = GetFacingFrontX: dead; returns X + 0Ch, or X - 0Ah when mirrored.
    - Evidence: tools/graph.py shows no callers for the two dead routines; the data readers are
      single-routine.
11. **Comment corrections** (in the proposal):
    - UpdateBurstParticles: +11h IS decremented, by DrawSpriteObjects.
    - ChildHandlerTable: BX = 2*kind on entry, not the owner.
    - UpdateLaunchedChild: it moves in Y too, through the terrain response.
    - UpdateWanderingChild: the flag tested is AttackAnimLock, not byte_6BD0.
    - UpdateBobChild: only FFh is the death path.
    - ApplyFollowerHitToObjects: the damage is PlayerAttackPower, not byte_7B19.
    - DestroyObjectWithDebris: BX is the owner entity, not a sprite-definition record.
    - UpdateObjects: a child is never spawned during the child walk.
    - DebrisRecord: +4 is the angle and +5 the distance.

## Open

- MINOR: **Does a 7th simultaneous rope emitter ever occur?**
  - Known: the overflow mechanics and the landing address (816Ah with shipped data).
  - Static estimate: at most 6 rope children (kinds 2, 3 in state 1, 4 in states 0..2) near one
    screen in level 1.
  - Why open: it depends on the player path and the 12-child pool.
  - Consequence: a reimplementation can bound the pool at 20, but then differs only if the case is
    reachable.
  - To close: a bounded search over the entity positions per level, counting rope kinds within cull
    range (|dX| <= 140h).
- MINOR: **Do 7 terrain entities ever become visible together?**
  - Level 6 holds 14 and level 8 holds 13; a static estimate is at most 5 in one view.
  - To close: the same window search over the terrain records.
- MINOR: **The exact meaning of "drawn".**
  - It is "DrawSpriteObjects drew it in the previous frame". The clip rectangle and the blink-skip
    are owned by PRES.
  - Culling and contacts depend on it, so a native port must reproduce the clip exactly. Cross-check
    against the PRES spec.
- MINOR: **word_6BE2 (transform) and PlayerAirFlags semantics** are owned by PLAYER. This spec only
  uses their observable effect on children.
- MINOR: **Kind 1's game role.** It is mechanically a passive animated sprite (not contactable,
  HP FFh, sprite 13Dh). The game-level identity is unknown and not needed.

There are no BLOCKERs in this subsystem.

## Terms

| Term | Canonical label(s) | Meaning |
|---|---|---|
| entity | EntityArena (ds:8489), ENT_* | static spawn point from the level file; spawns at most one child |
| kind | ENT_KIND & 7Fh | 0..12; indexes EntityHandlerTable and ChildHandlerTable |
| expert-only | ENT_KIND bit 7, byte_B198 | entity skipped unless byte_B198 == 1 |
| child | render slots 11..22 (4FD0h), RS_* | live enemy instance owned by one entity |
| retired | ENT_SPRITE = FFFFh | entity ignored until ResetLevelState |
| keep | entity flag 02h | entity survives its child's death (generator) |
| busy | entity flag 04h | child alive; spawner not run |
| period / timer | ENT_PERIOD, ENT_TIMER, TickEntityTimer | elapsed when (timer >> 2) >= period |
| drawn bit | frame word bit 13 (+5 & 20h) | sprite was drawn by the previous DrawSpriteObjects |
| blink | RS_BLINK (+11h) | draw only every 4th frame while nonzero; DrawSpriteObjects decrements |
| flash | frame word bit 14 | one-frame all-planes draw (hit feedback) |
| dying state | child state FFh, ChildFallOrDie (loc_7CDA) | burst or knockback fall, then ChildDeath |
| ChildDeath | loc_7CFF | free the child, clear busy, timer 0, retire unless keep |
| script | ChildScriptTable (ds:A871) | per-kind, per-sprite frame/event word lists |
| ScriptFrameFlags | ScriptFrameFlags | event bits 13..15 of this frame's script command, OR the low byte of word_6BE2 |
| transform remap | ChildFrameRemapTable (ds:A801), word_6BE2 | frame substitution while the player is transformed |
| terrain response | UpdateObjectTerrain, flag 08h | gravity, ground snap and slope, bounce, wall turn or climb |
| chain dot | DebrisRecord (ds:7DE6), AllocDebrisRecord, SpawnDebrisLine | one-frame rope pixel |
| burst particle | slots 23..54, SpawnEffectBurst | debris/sparks with gravity and bounce |
| score popup | slots 75..90, SpawnDebrisElement, TickDebrisSlots | rising score/bonus sprite; score added at spawn |
| trail ring | slots 6..10, UpdatePopupRing, PopupRingHead | player afterimage ring |
| terrain entity | ds:9107 (16 x 0Fh), UpdateTerrainEntities | moving or falling platform |
| stomp / pogo count | child +10h bits 0..1 / 2..5 | contact counters; pogo count picks KillPopupCounts |
| PlayerBoxSpawnIndex / Offsets | word_A341 / word_A343 | kind 10 X offset ring |
| WanderStepX/Y, WanderDistSqLow/High | byte_6BC0/1, word_A30E/A310 | wanderer scratch |
| KillPopupCounts | byte_A3F1 | popups per kill by pogo count |

## Discrepancies

| Source | Claim | Original | Evidence |
|---|---|---|---|
| blues monsters.c type 6 | wanderer moves through a fixed offset table at 3 px steps | random re-plan (StepRandomSeed/NextWindRandom), 1/8 px accumulators, flees the attack within 100 px | UpdateWanderingChild |
| blues type 10 | XVel always 0; ground search checks pos >= 300h before the first row | XVel FFFFh when the child is right of the player; the row test is after the first probe | SpawnChildOnPlayerBox |
| blues level.c platforms | stops after 7 visible platforms | continues; the terminator at BX = 0 writes over all of DS | UpdateTerrainEntities |
| blues find_orb | returns null when the chain-dot pool is full | no bound; overflows into SideTileClassTable.. | AllocDebrisRecord |
| blues | cos_tbl / sin_tbl names | swapped: SineTable (6F90) is sine (X), byte_7090 cosine (Y) | SetChildOrbitPosition (a = 0 hangs straight down) |
| pre2_port | "24-type object catalogue" | two 13-entry tables indexed by the same kind | ChildHandlerTable, EntityHandlerTable |
| pre2_port | idx 5 and 7 are never witnessed | kind 5 in levels 2, 6, 8; kind 7 in levels 2, 4 | shipped templates |
| pre2_port | the final boss is one of the never-witnessed idx | bosses are separate (UpdateBossFight etc.) | UpdateObjects |
| pre2_port | 6F90 is cos | sine | as above |
| pre2_port | 7FD9 "spread of effect stars/projectiles" | rope chain dots (3 per rope per frame) | SpawnDebrisLine |
| pre2_port ArenaEntity | entry 0 is the player; bit 7 = off-screen cull | the entity list has no player; bit 7 = expert only | UpdateObjects |
| pre2_port Actor.life (+11h) | lifetime | blink countdown, decremented by the draw | DrawSpriteObjects, UpdateBurstParticles |
| pre2_port idx 6 / 12 | earthquake / falling-quake | 6 = flying wanderer; 12 = rolling, bouncing projectile (terrain via flags 8Fh) | UpdateWanderingChild, SpawnChildOnApproach |
| docs/completeness.md | terrain entity +0Bh is a velocity | fall displacement below the rest Y (+7 is the speed) | UpdateTerrainEntities |

## For other owners

- BOSS: unused_81B0 is a bare `stc; ret` between the CheckHazardHitsBoss tails, with no callers.
  Keep the placeholder or name it DeadStcTail. SpawnDriftParticle and SpawnFallingParticle each
  consume one NextWindRandom.
- Platform (VGA): unused_443E is a bare RET among the VGA probe routines. It is not in my region.
- PROG (ProcessPlayerContacts):
  - The comment calling child +6 a "sprite-def pointer" is wrong: it is the owner entity.
  - Child loop semantics, for the PROG spec:
    - Needs the drawn bit, flag 10h clear and state != FFh.
    - The word_6BE2 kill continues the scan.
    - A stomp or a hurt returns (one per frame).
    - The hurt clears entity flag 01h.
    - The pool loop accepts lifetime <= BCh.
- PROG/PRES: SpawnDebrisElement is the score-popup spawner, and it adds the score before the pool
  search. TickDebrisSlots frees only on lifetime == 0 (equality quirk).
- PLAYER:
  - ComputeBobOffset is the child twin of SlopeHeightOffset.
  - TryLandOnTerrainEntity sets PlayerOnPlatform and MotionShift = 0 and adds DeltaX to PlayerX.
  - PlatformDeltaY is stale in falling states 0 and 2.
  - word_6BE2 effects on children: kills on contact, remaps frames, freezes scripts, forces
    ScriptFrameFlags nonzero, ShakeMagnitude 9 at 7.
  - UpdateFollowerSlots slot-0 hit: VelY := FFB0h.
- PRES: DrawSpriteObjects clears and sets the drawn bit (2000h), decrements +11h, and draws
  highest slot first. These are simulation inputs; please specify the exact clip.
- Supervisor / tools: rename.py now also rewrites C `DS_` names. The C symbols DS_byte_6BC0,
  DS_word_A30E, DS_word_A341 and so on will follow the renames.

## Source edits proposed outside the proposal format

Proposed replacement of the record section of include/RECORDS.INC. Existing names are kept because
c/pre2_sym.h and the C sources use them; only comments are corrected and constants are added:

```
; Render slot record: RenderSlots (ds:4F0A), 116 slots of 12h bytes.
; Regions (slot index): 0 player display, 1 player record,
; 2..5 projectiles, 6..10 trail ring, 11..22 children (4FD0h),
; 23..54 particles (50A8h), 55..74 item draw list (52E8h),
; 75..90 score popups (5450h), 91..97 terrain entities (5570h),
; 98..102 L5 mirrors, 103..107 boss parts, 108..115 gauge.
RS_SIZE         equ 12h
RS_X            equ 00h     ; word: world X, pixels
RS_Y            equ 02h     ; word: world Y, pixels, bottom anchor
RS_FRAME        equ 04h     ; word: frame 0..1FFFh | 2000h drawn
                            ; last pass | 4000h flash | 8000h
                            ; mirror; 0FFFFh = empty slot
RS_FLAGS        equ 05h     ; byte: high byte of RS_FRAME
RS_DRAWN        equ 20h     ; RS_FLAGS bit: drawn last pass
RS_FLASH        equ 40h     ; RS_FLAGS bit: flash request
RS_BLINK        equ 11h     ; byte: blink countdown (draw ticks)
; Child (slots 11..22):
RS_OWNER        equ 06h     ; word: owner entity record
RS_XVEL         equ 08h     ; word: X vel 1/16 px; 0FFFFh = face
                            ; left, no X step
RS_FACING       equ 09h     ; byte: XVel high byte; bit 7 = mirror
RS_YVEL         equ 0Ah     ; word: Y vel 1/16 px, + = down
RS_SCRIPT       equ 0Ch     ; word: script pointer
RS_STATE        equ 0Eh     ; byte: state; 0FFh = dying
RS_AUX          equ 0Fh     ; byte: hit points (from ENT_HP)
RS_COUNT        equ 10h     ; byte: bits 0..1 stomps, 2..5 pogos
CHILD_STATE_COMMITTED equ 0Ah ; cull at >= this: full death
CHILD_STATE_DYING     equ 0FFh
; Particle (slots 23..54), score popup (75..90):
RS_PVELX        equ 06h     ; word: particle X vel 1/16 px
RS_PLINK        equ 09h     ; word: source record, 0FFFFh = none
RS_LIFE         equ 0Ch     ; word: lifetime (particle C6h,
                            ; popup 2Ch)
RS_PVELY        equ 0Eh     ; word: particle Y vel 1/16 px
RENDER_SLOTS    equ 116
CHILD_SLOTS     equ 12
PARTICLE_SLOTS  equ 32
POPUP_SLOTS     equ 16
TRAIL_SLOTS     equ 5
TERRAIN_SLOTS   equ 7

; Entity record: EntityArena (ds:8489, 2048 bytes), variable
; stride; a stride byte >= ENT_END_STRIDE ends the list.
ENT_STRIDE      equ 00h     ; byte: record size
ENT_KIND        equ 01h     ; byte: kind 0..12, 80h = expert only
ENT_SPRITE      equ 02h     ; word: child frame; 0FFFFh = retired
ENT_FLAGS       equ 04h     ; byte: ENTF_* below
ENT_HP          equ 05h     ; byte: child hit points
ENT_PERIOD      equ 06h     ; byte: period, units of 4 frames
ENT_TIMER       equ 07h     ; byte: saturating frame counter
ENT_SCORE       equ 08h     ; byte: signed kill popup class
                            ; (frame = class + 4Ah)
ENT_BOX         equ 09h     ; kinds 0, 10: tile box x,y,w,h bytes
ENT_X           equ 09h     ; other kinds: word X, pixels
ENT_Y           equ 0Bh     ; other kinds: word Y, pixels
ENT_PARAM       equ 0Dh     ; 0Dh..14h: per-kind parameters
ENT_END_STRIDE  equ 32h
ENTF_FALL       equ 01h     ; death: knockback fall, not burst
ENTF_KEEP       equ 02h     ; survive the child's death
ENTF_BUSY       equ 04h     ; child alive
ENTF_TERRAIN    equ 08h     ; child terrain response
ENTF_NOHIT      equ 10h     ; child not contactable or hittable
ENTF_NOBOUNCE   equ 20h     ; landing sets YVel 0
ENTF_CLIMBER    equ 40h     ; wall ahead starts a climb
ENTF_CLIMBING   equ 80h     ; with 40h: climbing

; Chain dot: DebrisRecord (ds:7DE6), 20 records, freed every
; frame by UpdateEffectParticles; AllocDebrisRecord has no bound.
DEBRIS_SIZE     equ 6
DEBRIS_X        equ 00h     ; word: anchor X, 0FFFFh = free
DEBRIS_Y        equ 02h     ; word: anchor Y
DEBRIS_KIND     equ 04h     ; byte: angle, 256 per turn
DEBRIS_PHASE    equ 05h     ; byte: distance from anchor, pixels
DEBRIS_COUNT    equ 20

; Terrain entity: ds:9107, 16 records of 0Fh bytes.
TERR_SIZE       equ 0Fh
TERR_COUNT      equ 16
TERR_X          equ 00h     ; word: X, pixels
TERR_Y          equ 02h     ; word: Y, pixels (rest Y if falling)
TERR_SPRITE     equ 04h     ; word: 0FFFFh = free
TERR_FLAGS      equ 06h     ; byte: low nibble 8 = falling, else
                            ; dir = flags & 7; 40h ridden; 80h always
TERR_SPEED      equ 07h     ; falling: speed; dir: target (word)
TERR_RELOAD     equ 09h     ; falling: ride-delay reload
TERR_STATE      equ 0Ah     ; falling: state; dir: period word
TERR_DISP       equ 0Bh     ; falling: displacement word
TERR_COUNTER    equ 0Ch     ; dir: counter word
TERR_DELAY      equ 0Dh     ; falling: countdown byte
TERR_CURSPEED   equ 0Eh     ; dir: current speed byte
```

The L5P_* block is unchanged; it belongs to BOSS. DEBRIS_KIND/DEBRIS_PHASE keep their names because
c/objects.c uses them. The supervisor may rename them to DEBRIS_ANGLE/DEBRIS_DIST together with
the C. The ENT_X alias at 09h duplicates ENT_BOX by design.
