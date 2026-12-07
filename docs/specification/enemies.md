# Enemy kinds (entity kinds 0..12)

Owner: SC-ENT. Companion to entities.md, which covers the shared machinery: the update order,
records, flags, culling, death, hits and pools. This file gives, for each kind:
- the spawner (EntityHandlerTable[kind]) and its trigger
- the child handler (ChildHandlerTable[kind]) and its state machine
- the parameters and exact constants

Machine-readable summary: entity-kinds.json. ASM labels are in src/MODULE3.ASM; the C functions
in c/objects.c have the same names. The constants are the original ones. The C `pre2_view.variant`
branches belong to the native wide mode and are not original.

Notation:
- `E+n` is a byte or word of the owner entity. `C.x` is a child field.
- `dX = PlayerX - C.X` and `dY = PlayerY - C.Y`.
- "tiles(v)" = `|v| sar 4` compared as an unsigned byte.
- "toward" = the sign that points at the player.
- Velocities are 1/16 px per frame unless stated otherwise.

Every handler except kinds 4, 9 and 12 starts with CullChildFarFromPlayer, i.e. CullChildAt at the
child position. Every kind's state FFh is the shared dying path (entities.md section 7). Spawns
copy E+5 into C hit points, set state 0 and the velocities (0 unless stated), and take frame =
E+2.

## Overview

| Kind | Spawner | Spawn trigger | Child handler | Behaviour | Flags at spawn | Killed -> |
|---|---|---|---|---|---|---|
| 0 | SpawnDropOverPlayer | player tile inside E box | UpdateGroundChild | drops beside the player, walks | 07h | respawns (keep) |
| 1 | SpawnChildWhenVisible | E point in camera window | CullChildOnly | passive animated sprite, not contactable | 17h | (cannot be hit) |
| 2 | SpawnFixedChild | E point visible | UpdateBobChild | bobs up and down on a rope | 05h | retired |
| 3 | SpawnChildLatchState37 | E point visible | UpdateWalkerChild | waits, lowers on a rope, walks and climbs | 37h | respawns |
| 4 | SpawnChildResetCounters | E point visible | UpdateOrbitChild | lowers on a rope, then swings as a pendulum | 05h | retired |
| 5 | SpawnChildLatched | E point visible | UpdatePounceChild | dives at the player's height, then runs | 05h | retired |
| 6 | SpawnChildLatched | E point visible | UpdateWanderingChild | flies around the player, flees attacks | 05h | retired |
| 7 | SpawnChildLatched | E point visible | UpdateLeaperChild | straight 45-degree dive | 05h | retired |
| 8 | SpawnChildLatched | E point visible | UpdateHopChild | repeated hops toward the player | 05h | retired |
| 9 | SpawnChildWithFlags | E point visible | UpdatePatrolChild | accelerating back-and-forth patrol | template \| 05h (\| 80h level 6) | retired |
| 10 | SpawnChildOnPlayerBox | player tile inside E box + period | UpdateChargerChild | appears near the player on the ground, charges | 17h | respawns |
| 11 | SpawnChildRandomY | period + E point visible | UpdateLeapChild | leaps up out of hiding on a script event | 37h | respawns |
| 12 | SpawnChildOnApproach | player below and approaching + period | UpdateLaunchedChild | rolling/bouncing projectile | 8Fh | respawns |

"Killed ->" is the effect of the keep flag (02h) in ChildDeath:
- Kinds whose live flags include 02h (0, 1, 3, 10, 11, 12) are generators. Their entity spawns
  again after the child is killed or culled.
- Kinds 2 and 4..9 are retired when killed, until the next ResetLevelState.
- They are also retired when culled in a state >= 0Ah. A low-state cull is always respawnable.
- Kind 9 keeps 02h only if its template has it. No shipped template does.

Position fields: kinds 0 and 10 use E+9..E+0Ch as a tile box (x, y, w, h). All others use E+9 =
X and E+0Bh = Y in pixels. Box test, as unsigned bytes:
`tx = PlayerX sar 4; 0 <= tx - E+9 <= E+0Bh`, and the same for Y with E+0Ah / E+0Ch.

## Kind 0 - ground dropper (SpawnDropOverPlayer / UpdateGroundChild)

- Spawn: the player is inside the tile box and a child slot is free. No period.
  - SpawnSideToggle ^= 1. The child X = PlayerX - C0h when the toggle becomes 1, + C0h when it
    becomes 0, so the side alternates.
  - The child Y = PlayerY - B0h (176 px above).
  - Flags 07h.
- State 0 (hidden wait):
  - TickEntityTimer(E+6). When the period elapses:
    - If C.Y - PlayerY >= B0h (signed; the player has climbed far above), ChildDeath (kept).
    - Else owner flags |= 08h (terrain on: it falls with gravity) and state 1.
- State 1: wait until YVel == 0 (landed; bounce allowed, 20h clear). Then state 2, XVel = +-20h
  toward the player (2 px per frame), ScriptStepForward.
- State 2: walks. UpdateObjectTerrain reverses it at walls and gives gravity over gaps. No further
  logic until culled (state 2 < 0Ah: freed, respawnable) or killed.

## Kind 1 - passive sprite (SpawnChildWhenVisible / CullChildOnly)

- Spawn when (E+9, E+0Bh) is in the camera window. Flags 17h: 10h makes it not contactable and not
  hittable.
- The handler only culls. The child shows its script animation at the entity point.
- Shipped: sprite 13Dh, hit points FFh, 44 records. Its game role is presentation: it cannot
  interact with the player.

## Kind 2 - rope bob (SpawnFixedChild / UpdateBobChild)

Parameters: E+0Dh depth (s8, px), E+0Eh speed (s8, px per frame). Flags 05h (no terrain).

Each frame in states 0 and 1 it first emits the rope: SpawnDebrisLine(angle 0, length = low byte of
C.Y - E+0Bh). Let off = C.Y - E+0Bh.
- State 0 (down): YVel = cbw(E+0Eh) << 4.
  - When the **signed byte** compare `(s8)E+0Dh < (s8)low(off)` holds: state 1, ScriptStepForward.
  - Quirk: a depth >= 80h, or an offset >= 80h, wraps.
- State 1 (up): YVel = -(cbw(E+0Eh) << 4).
  - When off < 0 (word): state 0, ScriptStepBack.
- Other states (except FFh) do nothing.
- Shipped: depth 20h..77h and speed 1..5. The offset therefore stays below 80h, and the
  signed-byte quirk is not reached by the shipped data.

## Kind 3 - rope walker (SpawnChildLatchState37 / UpdateWalkerChild)

Parameter: E+0Dh trigger range (tiles). Flags 37h at spawn (not contactable, no bounce, keep,
knockback).
- State 0 (hanging, invisible to contact):
  - TickEntityTimer(E+6).
  - When the period has elapsed and tiles(E+9 - PlayerX) <= E+0Dh (measured from the **entity**
    point): owner flags &= EFh (contactable), state 1, YVel = 20h (2 px per frame down, no gravity),
    ScriptStepForward.
- State 1 (lowering):
  - Rope every frame (angle 0, length = low byte of C.Y - E+0Bh).
  - When GroundTypeTable[foot tile] != 0:
    - Y &= FFF0h, YVel = 0, state 2.
    - Owner flags |= 48h (terrain + climber; 37h & EFh | 48h = 6Fh).
    - XVel = +-30h toward the player (positive when PlayerX >= C.X).
    - ScriptStepForward.
- State 2 (walking): UpdateObjectTerrain makes it climb walls (40h) and fall over edges. If
  C.X < 0 (signed), XVel is negated.

## Kind 4 - pendulum (SpawnChildResetCounters / UpdateOrbitChild)

Parameters:
- E+0Dh rope length r (px, u8)
- E+0Eh swing amplitude (angle units, u8, 256 per turn)
- E+0Fh angle (state)
- E+10h angular rate (state)

The spawner sets E+0Fh = E+10h = 0. Flags 05h.

Culling uses the **anchor** (E+9, E+0Bh), not the child.
- State 0 (lowering):
  - TickEntityTimer(E+6). Once elapsed, every frame: rope (angle 0, length = low byte of
    C.Y - E+0Bh).
  - If r <= low(C.Y - E+0Bh) (unsigned): state 1. Else C.Y += 2.
- State 1 (swing out):
  - SetChildOrbitPosition, then angle += 4.
  - When angle >= amplitude (unsigned): angle = amplitude, state 2.
- State 2 (pendulum):
  - SetChildOrbitPosition, then rate += (angle bit 7 set ? +1 : -1), then angle += rate.
  - This is a discrete pendulum about angle 0 (straight down). Rate and angle are 8-bit and wrap.
- SetChildOrbitPosition:
  - X = E+9 + ((SineTable[a] sar 2) * r) sar 4
  - Y = E+0Bh + ((CosineTable[a] sar 2) * r) sar 4
  - SineTable is sine and CosineTable is cosine (signed bytes, amplitude about 7Fh), so the radius is
    about r px.
  - Then the rope: SpawnDebrisLine(angle a, length r).
- Shipped: r 14h..68h, amplitude 1Eh..46h. The template bytes E+0Fh/E+10h are FFh and are
  zeroed at spawn.

## Kind 5 - pounce (SpawnChildLatched / UpdatePounceChild)

Parameters: E+0Dh X range (tiles), E+0Eh Y range (tiles), E+0Fh speed (u8). Flags 05h (no
terrain, no gravity).
- State 0:
  - XVel = +-1 toward the player (faces it, moves 0).
  - When tiles(dX) <= E+0Dh and tiles(dY) <= E+0Eh:
    - state 0Ah
    - YVel = E+0Fh << 4, **zero-extended** (always down)
    - XVel = the same magnitude, negated when C+9 bit 7 is set (the XVel just written points left)
- State 0Ah (dive): when |C.Y - PlayerY| <= 8: ScriptStepForward, state 0Bh, YVel = 0.
- State 0Bh: keeps running horizontally until culled (retired) or killed.

## Kind 6 - wanderer (SpawnChildLatched / UpdateWanderingChild)

Parameter: E+0Dh trigger range (tiles). State in the entity:
- E+0Eh X velocity (s8)
- E+0Fh Y velocity (s8)
- E+10h re-plan countdown
- E+11h, E+13h position accumulators (words, 1/8 px)

Velocities are in **1/8 px per frame**. Flags 05h.
- State 0:
  - XVel = +-1 toward the player (facing only).
  - When tiles(dX) <= E+0Dh: state 1, E+10h = 18h, velocities 0, E+11h = C.X << 3,
    E+13h = C.Y << 3.
- State 1, every frame:
  - Facing toward the player.
  - d2 = dX*dX + dY*dY (32-bit, in WanderDistSqLow/High [WanderDistSqLow/A310]).
  - **Flee** when d2 < 2710h (100 px radius) and AttackAnimLock != 0 (the player is attacking):
    - If |dY| >= 30h: E+0Fh = C0h (cbw -40h: up 8 px per frame).
    - Else E+0Eh = 40h, or 68h when d2 < 0E10h (60 px), signed away from the player (negative when
      dX > 0).
    - The other velocity component is left unchanged.
  - Else E+10h--. When it goes negative, **re-plan**:
    - E+10h = 3 + (StepRandomSeed & 0Fh).
    - WanderStepX [WanderStepX] = NextWindRandom & 0Fh, negated when PlayerX < C.X.
    - WanderStepY [WanderStepY] = NextWindRandom & 0Fh, negated when PlayerY < C.Y + 32h (head up
      unless the child is more than 50 px above the player).
    - E+0Eh = StepRandomSeed & 1Fh with the sign of WanderStepX.
    - E+0Fh = min(8*|StepY| / |StepX|, 20h) with the sign of StepY. When StepX == 0 it is 2 (then
      signed).
  - Then accumulators += cbw(velocities), C.X = E+11h sar 3, C.Y = E+13h sar 3. The child X/Y are
    overwritten after the generic velocity step. C.XVel is +-1, so that step moves 0 or -1 px,
    which the overwrite discards.
- The first re-plan comes 25 frames after the trigger (E+10h = 18h). Until then the child hovers.
- RNG order per re-plan: StepRandomSeed, NextWindRandom, NextWindRandom, StepRandomSeed.

## Kind 7 - diagonal diver (SpawnChildLatched / UpdateLeaperChild)

Parameters: E+0Dh X range (tiles), E+0Eh speed (s8). Flags 05h.
- State 0: XVel = +-1 toward the player.
  - When tiles(dX) <= E+0Dh:
    - state 0Ah
    - YVel = cbw(E+0Eh) << 4
    - XVel = the same value, negated when C+9 & 50h != 0 (the XVel high byte is FFh, i.e. the
      player is to the left)
    - ScriptStepForward
- State 0Ah: a straight line (no terrain, no gravity) until culled (retired) or killed.
- Shipped speed 3, 4, 6 (down-diagonal). All four records are in levels 2 and 4.

## Kind 8 - hopper (SpawnChildLatched / UpdateHopChild)

Parameters:
- E+0Dh X range (tiles)
- E+0Eh jump speed (s8)
- E+0Fh X speed (s8)
- E+10h Y range (tiles)
- E+6 period (hop delay)

Flags 05h. Every frame, if XVel == 0: XVel = +-1 toward the player (+1 when C.X <= PlayerX).

- **HopStart**:
  - YVel = -(cbw(E+0Eh) << 4).
  - XVel = cbw(E+0Fh) << 4, positive when PlayerX > C.X.
  - State 0Ah.
  - Owner flags = (flags & D3h) | 2Ch, i.e. |= 2Ch: terrain on and no bounce. Flags 05h become 2Dh.
  - ScriptStepForward.
- State 0: TickEntityTimer. Once elapsed: if tiles(dX) <= E+0Dh and tiles(dY) <= E+10h, HopStart.
- State 0Ah (rising): when YVel >= 0: state 0Bh, ScriptStepForward.
- State 0Bh (falling): when YVel <= 0 (the terrain zeroed it on landing): state 0Ch,
  ScriptStepBack twice, XVel = 0, E+7 = 0.
- State 0Ch: TickEntityTimer. Once elapsed, HopStart. **No range test**: once triggered it keeps
  hopping toward the player.
- Shipped: X range 1..0Ah, Y range 0..7, jump 4..0Eh, X speed 0..6.
  - One record has jump FAh (-6): its HopStart sends it downward.
  - Periods are 1..0Ah, except one record with period 96h. That period never elapses
    ((FFh >> 2) = 3Fh), so that hopper never hops: it only faces the player.

## Kind 9 - patrol (SpawnChildWithFlags / UpdatePatrolChild)

Parameters:
- E+0Dh left X (word)
- E+0Fh right X (word)
- E+11h current speed (s8; zeroed by the spawner)
- E+12h maximum speed (u8)

Flags: template | 05h, | 80h on level 6. Shipped levels 6 and 8 templates carry 08h (terrain);
see entities.md section 3 for the 88h death rule.

Own removal rule (no CullChildAt). When the child was not drawn last frame and state != FFh, it is
removed (frame FFFFh, owner busy cleared; not retired, timer kept) if either holds:
- |C.Y - PlayerY| >= BEh, or
- the player is out of the patrol window:
  - when PlayerX < left: PlayerX + 1E0h < left
  - otherwise: right + 1E0h <= PlayerX

All compares are signed.

- State 0 (right):
  - XVel = cbw(E+11h).
  - If cbw(E+11h) + 3 <= E+12h: E+11h += 3.
  - When C.X > right: state 1.
- State 1 (left):
  - XVel = cbw(E+11h).
  - If cbw(E+11h) - 3 >= -E+12h: E+11h -= 3.
  - When C.X <= left: state 0.
- The speed ramps by 3 per frame, so the turn is a smooth deceleration and reacceleration.
- Shipped max 20h..70h (2..7 px per frame).

## Kind 10 - charger (SpawnChildOnPlayerBox / UpdateChargerChild)

Spawner:
- Level 5: no spawn while ShakeMagnitude != 0 or Level5Phase == 3.
- E+7 = sat_inc. Requires (E+7 >> 2) >= E+6 and the player inside the tile box.
- After AllocChildRecord:
  - X = PlayerX + PlayerBoxSpawnOffsets[PlayerBoxSpawnIndex] (ds:A343). The offsets are +120,
    +100, -90, +110, -120, +40, +80, +60 px.
  - The index advances by 2 mod 10h **before** the ground search.
  - XVel = 0, or FFFFh (face left, no move) when the child is right of the player.
- Y = 16 * row of the first cell, searching upward from the player row + 4 for at most 10 rows,
  that is ground (GroundTypeTable != 0) with two free cells above. Rows >= MapRows are skipped; the
  search stops when the row is < 3.
- No cell found: the spawn fails.
  - The slot stays free, but LastSpawnedChild and the child X/XVel/+10h are already written, and the
    index has advanced.
  - The timer is not reset, so it retries every frame.
- Flags 17h.

Child (charge countdown in E+7):
- On level 5 while ShakeMagnitude != 0, and the state is not 3 or FFh: E+7 = 1 every frame. The
  charge then ends at the next countdown tick.
- State 0: owner flags |= 18h (terrain on, not contactable) -> 1Fh. When YVel == 0: state 1.
- State 1: if YVel != 0, back to state 0. Else E+7 = 1Eh, state 2, ScriptStepForward.
- State 2 (wind-up, then charge):
  - While |XVel| < 10h, the charge starts on the first frame whose ScriptFrameFlags != 0 (a script
    event, or the EnemyTransformTimer quirk): owner flags = 0Fh (contactable, keep, terrain), XVel = E+0Dh
    (**zero-extended**, unshifted: 1/16 px), negated when C.X >= PlayerX.
  - Before that event, return (no countdown).
  - Then on frames with SpritePassCounter & 3 == 0: E+7--. At 0: state 3, YVel = 0, XVel = XVel sar 15
    (0 or FFFFh: stop, keep facing), owner flags = 36h (not contactable, no terrain), and
    ScriptStepForward.
  - Charge length: 1Eh countdown ticks, about 120 frames.
- State 3: at the next ScriptFrameFlags != 0, ChildDeath (kept: respawnable after the period).
- Shipped speeds 10h..60h (1..6 px per frame).

## Kind 11 - ambush leaper (SpawnChildRandomY / UpdateLeapChild)

Spawner:
- E+7 = sat_inc. Requires (E+7 >> 2) >= E+6, and the entity point visible.
- Flags 37h (not contactable, no terrain, no bounce, keep, knockback).
- C.Y -= NextWindRandom & 3Fh (random start 0..63 px higher).

Parameters: E+0Dh X speed (s8), E+0Eh jump speed (s8), E+0Fh fall cap (s8).
- State 0 (hidden): when ScriptFrameFlags != 0:
  - state 1
  - owner flags &= EFh (contactable)
  - XVel = cbw(E+0Dh) << 4, positive when PlayerX > C.X
  - YVel = -(cbw(E+0Eh) << 4)
- State 1: YVel += 8 while YVel < cbw(E+0Fh) << 4 (signed). No terrain, so it passes through the
  floor and is culled when far (state 1 < 0Ah: freed, respawnable).

## Kind 12 - launched roller (SpawnChildOnApproach / UpdateLaunchedChild)

Spawner (in this order):
- PlayerY > E+0Bh (the player is below the point).
- |E+9 - PlayerX| < 280h.
- If that distance < 140h: B4h < PlayerY - E+0Bh < 168h.
- Then E+7 = sat_inc, and the period must have elapsed.
- After AllocChildRecord at the entity point: flags 8Fh (80h | terrain | busy | keep | knockback;
  20h clear = bounces), E+7 = 0.
- The timer advances only on frames that pass the position test.

Parameter: E+0Dh speed (s8). No CullChildAt.
- State 0: XVel = cbw(E+0Dh) << 4, negated when PlayerX < C.X. State 1.
- State 1: E+7 counts frames while the child was **not drawn** last frame, and is reset to 0 while
  drawn. At 9Ah (154 frames off screen): state FFh.
- Motion: gravity, bouncing (YVel = -YVel/2 until |YVel| <= 20h) and wall reversal all come from
  UpdateObjectTerrain.
- Death: (flags & C8h) == 88h, so a killed roller keeps its terrain response while falling
  (DestroyObjectWithDebris). Its dying state then ends when it is not drawn and below the player
  (ChildFallOrDie).
- Shipped speed 4..9 (40h..90h).

## Score and hit points (all kinds)

- Hit points = E+5. Weapons subtract PlayerAttackPower; a borrow kills.
- The kill popup frame is cbw(E+8) + 4Ah. The popup count comes from KillPopupCounts by the pogo
  count (entities.md section 9).
- Stomps: a third airborne stomp kills (popups 52h/54h/56h). Pogo bounces raise the later popup
  count.
