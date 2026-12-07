# The player

Scope: the player's state, input-driven state machine, animation tables, attacks and weapons,
projectiles, damage/energy/lives, death trigger, alt mode (the flying vehicle), the dust trail,
and the collection rewards checked after each frame. Motion arithmetic and tile collision are in
physics-and-collision.md. Labels are src/ labels (c/player.c, c/effects.c, c/objects.c have the
same function names); placeholders renamed by build/proposals/SC-PLAYER.txt appear with their
new names (old name in parentheses on first use).

Units: frame = one MainFrameLoop iteration; px = pixel; velocities in 1/16 px per frame.

## 1. State

### 1.1 Player record = render slot 1 (ds:4F1C, 18 bytes, drawn by DrawSpriteObjects)

| off | label | type | meaning |
|---|---|---|---|
| +0 | PlayerX | s16 px | world X (body hot spot) |
| +2 | PlayerY | s16 px | world Y of the feet; may be negative (above the map) |
| +4 | PlayerFrameWord | u16 | bits 0..12 body frame; 13 drawn (DrawSpriteObjects); 15 mirror = facing left. Script flag bits 13..14 are stripped by AdvancePlayerAnim |
| +5 | PlayerFrameHigh | u8 | high byte of +4 (bit 7 = mirror) |
| +6 | PlayerVelX | s16 1/16 px | X velocity |
| +7 | PlayerVelXHigh | u8 | sign byte of +6 |
| +8 | MotionShift | u8 0..3 | traction shift (physics section 3) |
| +9 | PlayerFacing | s16 | +1 right, -1 left, 0 after a level reset (no acceleration until a direction key). Low byte bit 7 is the mirror source |
| +0Bh | CurrentAnimId | u8 | anim key of SetPlayerAnim: state id 0..8, FFh after the alt-mode pickup (forces a reload), or a low byte of |VelX| (crawl, hurt: quirk, section 3) |
| +0Ch | PlayerAnimPtr | u16 | cursor into the anim scripts (ds offset) |
| +0Eh | PlayerVelY | s16 1/16 px | Y velocity (+ = down) |
| +0Fh | PlayerVelYHigh | u8 | sign byte of +0Eh; ProcessPlayerContacts' "not rising" test |
| +10h | SubAnimKey | u8 | anim key of SetPlayerAnimLocked (idle sub-anims) |
| +11h | PlayerHurtTimer | u8 | hurt/invulnerability countdown = the record's blink byte (RS_BLINK) |

PlayerHurtTimer is set to 2Ch by every damage path and is decremented only by DrawSpriteObjects
(saturating, once per frame). While nonzero: the body is drawn only when SpritePassCounter & 3 == 0
(blink), enemy-slot contacts are skipped, and while it is >= 16h UpdatePlayer forces state 8.
Set during ProcessPlayerContacts (after UpdatePlayer): 22 frames of state 8 (values 2Bh..16h at
selection), 44 frames of enemy immunity and blinking in total.

### 1.2 Overlay sprite = render slot 0 (ds:4F0A)

| off | label | meaning |
|---|---|---|
| +0 | RenderSlots | X of the overlay sprite |
| +2 | PlayerRenderY | Y of the overlay sprite |
| +4 | PlayerSprite | overlay frame (FFFFh = hidden). Reset to FFFFh at the start of every UpdatePlayer |
| +11h | PlayerOverlayBlink | copy of PlayerHurtTimer taken at state selection, so the overlay blinks with the body |

The overlay is the weapon during attacks (normal mode) or the vehicle (alt mode). DrawSpriteObjects
walks slots from 115 down to 0, so the overlay is drawn over the body. In normal mode slot 0 is
also the melee hitbox (section 4.3).

### 1.3 Player globals (ds)

| label | type | meaning; writers -> readers |
|---|---|---|
| Energy (27D6) | u8 | hearts, 3 = full. 0 is still alive; a hit at 0 kills. Set 3 by ResetLevelState, 0 by TriggerPlayerRespawnCore; FFh transiently at death |
| EnergyPieces | u8 | sixths of a heart (food pieces) 0..5; above 5 only while Energy = 3 (wraps at 256). Section 5.2 |
| Lives (27D8) | u8 | extra lives; 2 at a new game; max 63h (99) |
| PlayerWeaponType (7B18) | u8 0..3 | weapon; 0 at a new game, kept across levels and deaths; set by pickup types 0Dh, 0B6h, 2Ch, 0E0h (-> 0..3, sound 8; loc_87AE..loc_87D8) |
| PlayerAttackPower (7B19) | u8 | damage of the current hit; 14h at a new game; recomputed on every attack frame |
| ChargeLevel (6BCE) | u8 0..32h | crouch charge; nonzero = power x4 |
| AttackRecoveryTimer (6BCD) | u8 | frames of forced no-input after an attack |
| AttackAnimLock (6BD0) | u8 0/40h | attack in progress: other handlers continue the attack |
| FrameFlagsRaw (6BCF) | u8 | flags byte of the last script frame (bit 6 = release frame) |
| JumpFrame (6BD1) | u8 | jump-body frames since landing |
| JumpCooldown (6BE0) | u8 | 6 while falling, -1 per soft-landing frame; jump refused while nonzero |
| FallCounter (6BD2) | u8 | falling frames (VelY > 0, airborne); wraps after 255 (no shipped fall is that long) |
| LastLandY (6BCA) | s16 | Y of the last landing (soft landings and hard-landing checks; physics section 7) |
| AirborneFlag (6BF3) | u8 | collision result (physics section 5) |
| PlayerOnPlatform (6BFE) | u8 0/1 | riding a terrain entity this frame |
| LandingBlockTimer (6BE1) | u8 | 4 while Down is held in crouch/crawl (and in alt-mode standing); decays 1/frame. Drop-through floors (ground type 5) and cave entrances (TryCaveTrigger) need it nonzero |
| PlayerActionTicks (6BD3) | u8 | +1 per run/attack frame (saturating), 0 in crawl; idle shows the out-of-breath anim while >= 1Eh, -3 per frame |
| StrokeCounter (6BC8) | u8 | alt-mode run-up frames at |VelX| >= 40h (saturating); 0 in idle/crouch |
| PlayerAltModeFlag (6BC5) | u8 0/1 | alt mode (section 6) |
| PlayerAirFlags (6BC7) | u8 | alt-mode flight: bit 0 flying (glide gravity), bit 1 dive this frame |
| MomentumCounter (6BC6) | u8 | alt-mode lift reserve (frames of climb) |
| AltMomentumStep (7B1A) | u8 0..6 | alt-mode pitch, 3 = level; initial 3, never reset |
| EnemyTransformTimer | u16 | frames of the utensil reward (section 8) |
| BonusFlashTimer (6C00) | u8 | HUD BONUS-row flash frames |
| BonusCompleteFlag | u8 | set to 1 when the BONUS word completes; never read |
| UnusedCountdown | u8 | decremented every frame, never set nonzero, never read |
| StateFrameCounter (6BEB) | u16 | frames in the current state (saturating); never read |
| HorizontalInputHeld / VerticalInputHeld (6BDB/6BDC) | u8 | L or R / U or D held; the vertical one is never read |
| RespawnState (6BE4) | u8 | 0 alive, 2 death triggered, 1 restart this frame (section 5.4) |
| BridgeDipTile (6BAB), CeilingPushPtr | u16 | physics sections 6, 9 |
| PopupRingHead (6BBE) | u16 | next dust record (section 7) |

Reset: ResetLevelState (every level start and checkpoint restart) zeroes ds:6BC4..6C0B (all of the
6Bxx player globals above, alt mode, the timers, RespawnState/EndSignal) and sets Energy = 3;
ResetRenderSlots zeroes the player record (frame FFFFh, facing 0) and puts it at LevelStartX/Y.
Kept: Lives, PlayerWeaponType, PlayerAttackPower, AltMomentumStep, BonusLetterMask and the
utensil mask SpecialItemMask.

### 1.4 Inputs (owned by INPUT; consequences here)

| byte | key (KeyDownTable / joystick) | player use |
|---|---|---|
| 27ECh / 27EDh | right / left | facing, state index bits 4 / 3, HorizontalInputHeld |
| 27EAh | up | jump (state index bit 2); alt-mode climb; stomp high bounce |
| 27EBh | down | crouch (bit 1); alt-mode dive |
| 27E8h | fire | attack (bit 0) |
| 27E9h | keypad 5 (KeyDownTable[4Ch]) or joystick button 2 | look-around (idle, section 3); not in the state index |
| KeyDownF1 (282Fh) | F1 | give up this life (UpdatePlayer step 2) |
| KeyDownF2 | F2 | EndSignal = 1: abandon the game |

Each byte is 0, 1 or FFh; only bit 0 is used in the index.

## 2. State selection (UpdatePlayer)

```
facing: R && !L -> +1 ; L && !R -> -1 (a change zeroes StateFrameCounter)
index  = R<<4 | L<<3 | U<<2 | D<<1 | F           ; 0 when AttackRecoveryTimer != 0
state  = InputAnimTable[index]                     ; 8 when PlayerHurtTimer >= 16h (unsigned)
if state != CurrentAnimId: StateFrameCounter = 0, SubAnimKey = 0
handler = alt ? AltStateHandlers[state] : StateHandlers[state]   (AL = state, BX = 2*state, +40h alt)
```

InputAnimTable (index 0..31):

| R L | U D F = 000 | 001 F | 010 D | 011 DF | 100 U | 101 UF | 110 UD | 111 UDF |
|---|---|---|---|---|---|---|---|---|
| none | 0 | 3 | 5 | 7 | 2 | 6 | 0 | 0 |
| L | 1 | 3 | 4 | 7 | 2 | 6 | **1** | 0 |
| R | 1 | 3 | 4 | 7 | 2 | 6 | **0** | 0 |
| L+R | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

States: 0 idle, 1 run, 2 jump, 3 attack, 4 crawl (charge), 5 crouch, 6 jump attack, 7 crouch
attack, 8 hurt. Quirk: L+U+D runs, R+U+D idles. With L+R everything is idle (the look key).

StateHandlers: Idle, Run, Jump, Attack, Charge(crawl), Crouch, Attack, Attack, Hurt.
AltStateHandlers: Crouch, Run, AltBounce, Crouch, Crouch, Crouch, Crouch, Crouch, and entry 8 is
read past the table from the text 'LE' (word 454Ch = a bare `ret`): the alt-mode hurt state does
nothing (no friction, wind or animation). Reached when alt mode survives a hurt: hazards, boss and
level-5 contacts (enemy contact ends alt mode).

Attack lock: while AttackAnimLock != 0 the idle, run, jump, crawl and crouch handlers jump to
ContinueAttackAnim (AL = CurrentAnimId, so the running attack script continues). The hurt handler
does not check the lock.

## 3. State behaviour (normal mode)

All handlers end with the anim step (SetPlayerAnim / SetPlayerAnimLocked + AdvancePlayerAnim)
unless noted. Accel/friction/wind: physics section 3.

- 1 Run: PlayerActionTicks++ (sat.); accelerate to +-50h; wind; anim 1. Alt-mode extra: section 6.
- 2 Jump: physics section 4 (arc, JumpCooldown refusal -> idle). Sets PlayerOnPlatform = 0. Anim 2.
- 4 Crawl/charge (Down + L/R): PlayerActionTicks = 0, LandingBlockTimer = 4, ChargeLevel += 2
  (if <= 30h); if |VelX| > 20h (unsigned): idle handler instead (with BX = 8); else accelerate to
  +-20h, anim 4. Quirk: the anim key passed is the low byte of |VelX| before acceleration, not 4,
  so CurrentAnimId = 0, 10h, 20h... while accelerating (the script restarts while the key changes)
  and UpdatePlayer sees a state change every frame (SubAnimKey = 0, StateFrameCounter = 0).
- 5 Crouch (Down alone): LandingBlockTimer = 4, StrokeCounter = 0, anim 5, friction,
  ChargeLevel += 2 (if <= 30h).
- 3/6/7 Attack: section 4.
- 8 Hurt: wind, friction, anim 8 (frame 21h). Quirk: the anim key is the low byte of PlayerVelX
  after friction.
- 0 Idle (also entered from jump refusal and crawl overspeed with their BX):
  1. StrokeCounter = 0; wind; friction.
  2. Airborne (not on a platform and PlayerVelY != 0): one more wind if JumpFrame > 4; return
     (frame left to ApplyAirMotionAnim).
  3. |VelX| >= 8 and moving the way the body faces: locked anim 12h (skid) + dust every 4th
     frame. |VelX| >= 8 the other way, or 1..7: static first frame of AnimSeqPtrTable[BX].
  4. VelX = 0, PlayerActionTicks >= 1Eh, look not requested: locked anim 10h (out of breath),
     PlayerActionTicks -= 3.
  5. Look requested (27E9h or L+R) and not on a platform: locked anim 13h; unless LevelFlags bit 1
     or ScrollFollowGate: facing right, ScrollViewRight while (PlayerX sar 4) - CameraCol > 2;
     facing left, ScrollViewLeft while that offset < 11h (both unsigned): the camera pans one step
     per frame to show more of the facing side.
  6. Otherwise the idle table by wall time: t = SlowTickCount & 1FFh (SlowTickCount: BIOS-rate 18.2 Hz
     counter, TIME): t in [10h,60h), [80h,B0h) or [100h,200h) -> locked anim 11h (glance/blink);
     else the static standing frame. The table's 4th pair starts with a code pointer (6272h) that
     ends the search. Consequence: the idle pose depends on real time, not frames, and frames 8/9/0Ah
     differ in width/hot spot (hitbox), so a replay can differ by wall clock.
  7. CurrentAnimId = 0.

## 4. Attacks and weapons

### 4.1 Attack timeline (UpdatePlayerStateAttack, states 3/6/7 and ContinueAttackAnim)

Every attack frame: anim step, friction, PlayerActionTicks++ (sat.), PlayerAttackPower =
WeaponPower[w] (x4 when ChargeLevel != 0, 8-bit), AttackAnimLock = 40h unless the frame just
shown has script flag 40h (the release frame).
- Lock frames: overlay display (4.2).
- Release frame: AttackRecoveryTimer = WeaponRecoveryTime[w] (forces input index 0 for that many
  frames minus one: the tail decrements it in the same frame); sound (weapon 0: 5, 1: 0, 2/3: 0Ah);
  hop: CurrentAnimId 6 -> none, 3 -> PlayerVelY -= 20h, else -= 30h; the hop is skipped while
  PlayerOnPlatform; the "else" case also calls MaybeEmitPlayerTrail first (dust only when
  SpritePassCounter & 3 = 0, also on a platform); then a projectile if the weapon throws and a slot is free (4.4; overlay hidden
  this frame), else the overlay display (hidden if FallCounter != 0).

Attack anims (body frames, '!' = release): 3 stand: 22 22 23 23 24 24 24!; 6 up+fire: 25 25 25 26
26 26 0E 0E 0E!; 7 down+fire: 0F 0F 0F 23 23 23 10 10 10! (hex frame numbers). Holding Fire
repeats the attack after the recovery.

### 4.2 Weapon table (ds:7B04, 4 records x 5 bytes, index PlayerWeaponType)

| w | WeaponOverlayTable | WeaponRecoveryTime | WeaponPower | WeaponFlags | projectile |
|---|---|---|---|---|---|
| 0 | 79F0h | 2 | 19h (25) | 0 | none |
| 1 | 7A32h | 6 | 1Eh (30) | 0 | none |
| 2 | 7A74h | 6 | 14h (20) | 1 | kind 0, frames 43 44 45 5B loop, VelX D0h, VelY -40h |
| 3 | 7ABCh | 0Ch | 1Eh (30) | 3 | kind 1, frames 112 113 114 115 loop, VelX D0h, VelY -20h |

Flags: bit 0 = throws; kind = (flags >> 1) & 3. Overlay table: 8-byte rows (body key word,
overlay frame word, dx s16, dy s16), 55AAh ends; after it (throwing weapons) VelX word, VelY word,
then the projectile frame script. Overlay position for body frame key k:
`X = PlayerX + (PlayerVelX sar 4) - dx` (facing left: `+ dx` and mirror bit),
`Y = PlayerY + (PlayerVelY sar 4) - dy` (the position after this frame's integrate, before
collision). No matching key: overlay hidden. Rows (key: frame dx dy):
- w0: 22: 3A 11 16; 23: 3B 7 25; 24: 3C -23 2; 25: 3D 11 3; 26: 3E 8 21; 0E: 3F -18 27; 0F: 40 8 18; 10: 41 -9 -10
- w1: 22: EB 15 31; 23: EC -6 15; 24: F0 -26 -10; 25: EE 20 0; 26: EC -6 15; 0E: EF -25 20; 0F: EB 14 31; 10: ED -18 -21
- w2: 22: 43 8 39; 23: 43 2 30; 24: 44 -12 13; 25: 44 2 30; 0E: 44 0 32; 0F: 43 8 37; 10: 44 -6 3
- w3: 22: 112 8 19; 23: 113 2 10; 24: 114 -12 -3; 25: 115 2 10; 0E: 114 0 12; 0F: 112 8 17; 10: 112 -6 -17
(frames hex, offsets decimal.)

Release-frame register quirk: on the projectile and FallCounter paths the tail still writes
RenderSlots/PlayerRenderY from leftover registers (garbage) while PlayerSprite = FFFFh; nothing
shows it, but the next projectile spawn reads these words (4.4).

### 4.3 Melee (overlay hitbox)

UpdateFollowerSlots, at the start of the NEXT frame and only when not in alt mode, tests slot 0
(if visible) with ApplyFollowerHitToObjects: the first live, contactable enemy child overlapping
it (full-width box) loses PlayerAttackPower hit points (8-bit; destroyed when power > HP); the
overlay is then hidden for that frame (one hit per frame, but a new one every frame the swing
overlaps). Otherwise TriggerCellChangeGroup (breakable cells). A hit or cell trigger while
PlayerVelY != 0 sets PlayerVelY = -50h (air bounce). Every weapon shows the overlay on its wind-up
frames, so throwing weapons also hit in melee. CheckBossHits tests slot 0 too (also in alt mode).

### 4.4 Projectiles (render slots 2..5, ds:4F2E.., FindFreeProjectileSlot = lowest free)

Spawn: +8 kind, +0Ch script, +4 first frame (mirror when facing left), +6 VelX (negated when
facing left), +0Eh VelY, X = RenderSlots + (VelX sar 4), Y = PlayerRenderY + (VelY sar 4): the
origin is the overlay position written on the PREVIOUS frame (stale by design).
Per frame (UpdatePlayerProjectiles, before UpdatePlayer): a slot whose frame was not drawn last
frame (bit 2000h clear: off screen or culled) is freed; else X += VelX sar 4, Y += VelY sar 4,
frame script step, kind step: kind 0 (ApplyProjectileHeavy) VelY += 20h, kind 1
(ApplyProjectileLight) VelY -= 10h (rises ever faster). No terrain collision. Hits: as melee
(UpdateFollowerSlots, freed on the first hit; damage = PlayerAttackPower at the moment of the
hit, not at the throw), boss (CheckBossHits). Lifetime = until it leaves the screen or hits.
At most 4; with none free the release shows the melee overlay instead.

### 4.5 Charge

ChargeLevel += 2 per crouch/crawl frame while <= 30h, -1 per frame always (net +1 while
crouching, max 32h). Any nonzero value multiplies the power of each attack frame by 4.

## 5. Damage, energy, lives, death

### 5.1 Damage sources (player side)

| source (owner) | gate | effect on the player |
|---|---|---|
| enemy child contact, not a stomp (ProcessPlayerContacts loop 1, ENT) | PlayerHurtTimer == 0, EnemyTransformTimer == 0 | sound 9, PlayerHurtTimer 2Ch, AttackAnimLock 0, VelY -80h, VelX = -4 * VelX (own velocity reversed, not away from the enemy), PlayerAirFlags 0; in alt mode: alt mode ends, no energy lost; else Energy -1 (death when it goes below 0) |
| stomp (same loop: LandingFlag from TestHitboxOverlap and VelY >= 0) | as above | normal: sound 3, VelY = -40h (-E0h with Up), FallCounter 0, PlayerY -= LandingDepth; flying: VelY -60h except on the killing stomp |
| EnemyTransformTimer != 0 | | contact destroys the enemy (DestroyObjectWithDebris), no damage |
| pool hazard frames 1CAh/1CBh (PROG) | none (not blocked by the hurt timer) | Energy 0: death. Else sound 1, hurt 2Ch, CurrentAnimId 8, Energy -1, burst 6 + EnergyPieces food pieces, EnergyPieces 0 |
| pool hazard keys A7h/A8h (PROG) | none | sound 1, hurt 2Ch, CurrentAnimId 8, all energy scattered: burst 6*Energy + EnergyPieces pieces, Energy = EnergyPieces = 0, ShakeMagnitude 7 |
| boss part (ApplyBossPartContact, ENT) | RespawnState == 0 only | per overlapping frame: DrainPlayerEnergy, sound 1, hurt 2Ch, lock 0, VelY -80h, MotionShift 3, VelX +-80h away from BossX, PlayerAirFlags 0 |
| level 5 (UpdateLevel5Sequence, ENT) | RespawnState == 0 | DrainPlayerEnergy x1 or x3, hurt 2Ch, MotionShift 3, knockback |
| deadly tiles, out of view, F1 | | TriggerPlayerRespawn (physics section 11) |

The hazard rows above do not clear AttackAnimLock. Hurt during an attack wind-up therefore leaves
the lock set; after the hurt state the handlers keep calling the attack body with the hurt anim
(no release flag), and the player stands frozen in frame 21h until Fire is pressed (a new attack
anim reaches its release frame) or a contact clears the lock (oracle run: 80 frames of Run or Up
held move nothing; one Fire press releases). Original quirk; keep it.

### 5.2 Energy pieces

DrainPlayerEnergy: EnergyPieces -1; when it goes below 0: EnergyPieces = 5, Energy -1, and below 0
-> TriggerPlayerRespawnCore. Always spawns one food piece (frame 2046h) at (PlayerX, PlayerY - 30h)
with VelX +30h (even pieces) or -30h (odd), VelY -80h. Food pickups (frame keys <= 14h, PROG):
EnergyPieces +1; at >= 6 with Energy != 3: Energy +1, EnergyPieces 0. Heart item (key ADh): +1
Energy below 3. Scattered pieces are pool records the player can collect again (after their
pickup delay, PROG). So: 1 heart = 6 pieces; enemies cost a whole heart, bosses one piece per frame.

### 5.3 Lives

TriggerPlayerRespawnCore (death): does nothing while RespawnState != 0; Lives == 0 -> EndSignal = 1
(game over through LifeLostPath); else Lives -1, Energy = 0, RespawnState = 2.
IncrementPlayerLives (life item AEh, every 25000 points via UpdateHud): +1 below 63h, none at 63h;
above 63h (only by tampering) it first writes IRET (CFh) over the first byte of DrawSpriteObjects
(cs:26FAh), which wrecks the next frame: an anti-tamper trap. A reimplementation caps at 99 and
may treat > 99 as a fatal error.

### 5.4 Respawn timing

RespawnState 2 is decremented by UpdatePlayer's tail; UpdateLevelState runs the restart
(RespawnPath: PlayDeathBounce, then RestartFromCheckpoint or game over) when it is 1. Deaths
triggered inside UpdatePlayer (tiles, F1) or before it (boss/level-5 drain inside UpdateObjects)
restart in the same frame; deaths in ProcessPlayerContacts (after UpdatePlayer) leave one more
frame of normal play (UpdatePlayer skips the F1 check while RespawnState != 0). UpdateHud draws
nothing while RespawnState != 0. A restart runs ResetLevelState (1.3).

## 6. Alt mode (flying vehicle; blues: "flying")

Enter: pickup keys 41h..4Ah (PROG) when not in alt mode: PlayerAltModeFlag = 1, CurrentAnimId = FFh.
Leave: enemy contact (instead of losing energy), damaging the boss (CheckBossHits), level start/
exit (ResetLevelState, LevelTransitionStart, RunLevelIntroScene). No timer.

On the ground (PlayerAirFlags bit 0 clear): if PlayerVelY > 0A0h, PlayerAirFlags = 1 (falling fast
starts flight); then the alt handler:
- 0, 3..7 -> Crouch handler with anim 20h (body 2Fh): friction, LandingBlockTimer = 4 (so drop-
  through floors give way under a standing alt player; quirk), ChargeLevel += 2, StrokeCounter 0.
  No attacks in alt mode.
- 1 Run: as normal run with anim 21h (27h..2Ch); while |VelX| >= 40h StrokeCounter +1 (sat.),
  dust when it reaches 17h.
- 2 Up: StrokeCounter >= 18h -> take-off: PlayerAirFlags = 1, MomentumCounter = 18h,
  PlayerY -= 3, StrokeCounter = 0, wind x2. Else a hop: the jump body with the halved arc (anim 2).
- 8: nothing ('LE' quirk, section 2).
In the air ApplyAirMotionAnim shows body frame 2Dh (rising) / 2Eh and never sets JumpCooldown.

Flying (PlayerAirFlags bit 0 set): bit 1 is cleared, then INSTEAD of a handler:
```
if Up:   if step == 6 { if VelY > 10h: AirFlags |= 2 } else step++
         if MomentumCounter: MomentumCounter--; if step >= 4: VelY = -40h; goto integrate
if !Down: MomentumCounter = max(MomentumCounter - 1, 0); goto integrate
step = max(step - 1, 0); AirFlags |= 2
if step <= 1: s = |VelX sar 4|; if MomentumCounter < (5*s & FFh): MomentumCounter += s
```
(step = AltMomentumStep, the pitch.) Gravity comes from the airborne tail: AirFlags == 1 glides
(+4/frame, cap 18h); AirFlags == 3 (dive or stall this frame) falls normally (+10h, cap 0C0h).
Air control +-16/frame to +-50h. Landing (LandPlayerOnGround) clears PlayerAirFlags. Note
|VelX sar 4| floors, so leftward speeds give one more unit than rightward ones.

Display (UpdatePlayerRenderSlot, alt mode only, after collision): flying: body frame = 30h
(|VelX| > 40h), 31h (> 20h) or 32h, replaced by 33h - step when step < 3. Pitch relaxes toward 3
by one per frame when neither Up nor Down is held. Overlay from the pose table at ds:7B29 (rows:
body key word, overlay frame word, dx s8, dy s8; key 0 ends): keys 27h..2Fh -> frame 77h
(78h while StrokeCounter > 18h), keys 30h..34h -> AltPitchFrames[step] (AltPitchFrames: 7Ch 7Bh 7Ah
79h 7Dh 7Eh 7Fh for steps 0..6). X = PlayerX + dx (mirror: - dx), Y = PlayerY + dy. dx/dy:
27h -2/-17, 28h 0/-16, 29h 0/-17, 2Ah 1/-16, 2Bh 0/-15, 2Ch -2/-15, 2Dh 1/-14, 2Eh -1/-11,
2Fh 2/-16, 30h -6/-25, 31h -9/-31, 32h -11/-33, 33h -13/-31, 34h -13/-31.

Quirks: hitting the boss ends alt mode without clearing PlayerAirFlags (glide physics continue in
normal mode until landing) and without a state change (a running player keeps the alt run script
until the state changes).

## 7. Dust trail (EmitPlayerTrail, MaybeEmitPlayerTrail, EmitPlayerTrailAt)

A 5-record ring in render slots 6..10 (4F76h..4FBEh, head PopupRingHead stepping down 12h and
wrapping to 4FBEh): X, Y, frame 35h; UpdatePopupRing animates and frees them (PRES). Emitted on
landings with FallCounter > 4, crouch attacks, skids (every 4th frame: MaybeEmitPlayerTrail tests
SpritePassCounter & 3), and the alt run-up.

## 8. Collection rewards (ApplyCollectionRewards)

Runs once per frame after PresentFrame (only when UpdateLevelState continued the level):
- BonusLetterMask == 1Fh (all five BONUS letters): one reward object (SpawnEffectBurst, frame 6Eh,
  no velocity) at (PlayerX, PlayerY - 70h); BonusLetterMask = 0; BonusCompleteFlag = 1;
  BonusFlashTimer = 2Ch.
- else, utensil mask SpecialItemMask bits 3, 4 and 5 all set: clear them; EnemyTransformTimer = 294h
  (660 frames, 27 s). While it is nonzero (UpdateObjects, entities.md section 5): a child whose
  current frame (command + 138h) lies inside a ChildFrameRemapTable range (ds:A801; shipped:
  138h..194h except 13Dh) is shown with the replacement frame and its script pointer is held;
  children on other frames animate normally; movement and child handlers keep running; the
  timer's low byte is ORed into ScriptFrameFlags (which fires the frame events of kinds 10 and 11
  on most frames); touching an enemy destroys it (5.1); at value 7 ShakeMagnitude = 9 (ENT).
Why after PresentFrame: ProcessPlayerContacts sets the last letter during the frame, UpdateHud
draws the complete word, the frame is shown, and only then the word is cleared and the 44-frame
flash starts; the reward item and the transform take effect from the next frame's updates. Running it
before UpdateHud would replace the complete-word frame by the first flash frame.

## 9. The player's animation scripts (format: animation.md, PRES)

AnimSeqPtrTable (ds:7CDF), index = anim id (BX/2); scripts of frame words, a negative word jumps
back by that many bytes; script flag 4000h ('!') marks the attack release. Frames hex.

| id | use | frames |
|---|---|---|
| 0 | idle (static) | 09 |
| 1 | run | 00 00 01 01 02 02 03 03 04 04 05 05 (loop) |
| 2 | jump | 0B 0B 0B 0B 0C, then 0C |
| 3 | attack | 22 22 23 23 24 24 24! (loop) |
| 4 | crawl | 15x4 16x4 17x4 18x4 13x4 14x4 (loop) |
| 5 | crouch | 12x5 11x5 (loop) |
| 6 | jump attack | 25 25 25 26 26 26 0E 0E 0E! (loop) |
| 7 | crouch attack | 0F 0F 0F 23 23 23 10 10 10! (loop) |
| 8 | hurt | 21 |
| 10h | out of breath | 06x3 07x3 06x4 07x4 06x5 07x5 then loops the 06x5 07x5 part |
| 11h | idle glance | 09x4 0Ah x4 09x4 08x4 (loop) |
| 12h | skid | 19 19 1A 1A, then 1B 1B 1C 1C (loop) |
| 13h | look-around | 1D 1D 1D 1F 1F 1F (loop) |
| 20h, 23h..27h | alt stand | 2F |
| 21h | alt run | 27 27 28 28 29 29 2A 2A 2B 2B 2C 2C (loop) |

Fixed frames set outside scripts: 0Ch/0Dh falling (0Dh after 12 falling frames), 0Ch hard
landing, 2Dh/2Eh alt airborne, 30h..33h alt flying.

## 10. Constants (machine-readable)

```json
{
  "units": {"position": "px (int16)", "velocity": "1/16 px per frame (int16), integrated as vel>>4 (floor)"},
  "run_limit": 80, "crawl_limit": 32, "air_limit": 80, "jump_body_limit": 48,
  "accel_step": "16 >> MotionShift", "friction_step": "12 >> MotionShift",
  "wind": "VelX -= SnowWind >> 3; VelX >= -96",
  "gravity": 16, "terminal_vy": 192, "glide_gravity": 4, "glide_terminal_vy": 24,
  "jump_arc": [-65, -51, -35, -20, -10, -5, -2, -1, 0], "jump_cooldown": 6,
  "hurt_timer": 44, "hurt_state_threshold": 22, "knockback_vy": -128,
  "stomp_vy": -64, "stomp_vy_up": -224, "melee_air_bounce_vy": -80,
  "charge_step": 2, "charge_cap_test": 48, "charge_power_mul": 4,
  "weapons": [
    {"recovery": 2, "power": 25, "projectile": null, "sfx": 5},
    {"recovery": 6, "power": 30, "projectile": null, "sfx": 0},
    {"recovery": 6, "power": 20, "projectile": {"vx": 208, "vy": -64, "vy_step": 32}, "sfx": 10},
    {"recovery": 12, "power": 30, "projectile": {"vx": 208, "vy": -32, "vy_step": -16}, "sfx": 10}
  ],
  "projectile_slots": 4, "energy_max": 3, "pieces_per_heart": 6, "lives_new_game": 2, "lives_max": 99,
  "transform_timer": 660, "bonus_flash": 44,
  "alt": {"takeoff_runup": 24, "takeoff_speed": 64, "lift_reserve": 24, "climb_vy": -64, "pitch_neutral": 3, "pitch_max": 6}
}
```

## 11. Remaining uncertainty

- What the alt-mode vehicle is in the game's fiction (blues and pre2_port call it flying/glider);
  the rules above do not depend on it.
- Game feel of the shipped item placement (which levels contain the alt-mode, utensil and hazard
  pickups) is PROG's inventory.
