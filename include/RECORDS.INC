; Record layouts recovered from the object, player and render code.
; Constants only; the arrays are labels in DATA (src/MODULE1.ASM).
; Keep lines short: TASM wraps long listing rows (tools/lst.py).
; Semantics: docs/specification/entities.md, player.md, bosses.md,
; level-format.md.

; Render slot record: RenderSlots (ds:4F0A), 116 slots of 12h bytes.
; Regions (slot index): 0 player attack sprite (alt mode: pose
; sprite), 1 player record (PlayerX), 2..5 projectiles, 6..10 trail
; ring, 11..22 children (4FD0h), 23..54 particles (50A8h), 55..74
; item draw list (52E8h), 75..90 score popups (5450h), 91..97
; terrain entities (5570h), 98..102 L5 mirrors, 103..107 boss
; parts, 108..115 gauge. Exit tally and game-over screens reuse
; slots 2.. for their own sprites (level-progression.md, frontend.md).
RS_SIZE         equ 12h
RS_X            equ 00h     ; word: world X, pixels
RS_Y            equ 02h     ; word: world Y, pixels, bottom anchor
RS_FRAME        equ 04h     ; word: frame 0..1FFFh | 2000h drawn
                            ; last pass | 4000h flash | 8000h
                            ; mirror; 0FFFFh = empty slot
RS_FLAGS        equ 05h     ; byte: high byte of RS_FRAME
RS_DRAWN        equ 20h     ; RS_FLAGS bit: drawn last pass
RS_FLASH        equ 40h     ; RS_FLAGS bit: flash request
RS_BLINK        equ 11h     ; byte: blink countdown (draw passes)
; Player record = slot 1 (PlayerX, ds:4F1C); fields are DATA labels:
; +6 PlayerVelX, +8 MotionShift, +9 PlayerFacing (word),
; +0Bh CurrentAnimId, +0Ch PlayerAnimPtr, +0Eh PlayerVelY,
; +10h SubAnimKey, +11h PlayerHurtTimer (= RS_BLINK).
; Velocities 1/16 px per frame; X/Y whole pixels (pos += vel sar 4).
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

; Level state block records (from LEVELn.SQZ into ds:7E5E..9202).
CAVE_SIZE       equ 07h     ; cave trigger: word source tile,
                            ; word camera (col,row), word dest
                            ; (col,row), byte gate
CAVE_COUNT      equ 20
PROX_SIZE       equ 0Ah     ; proximity trigger: +0 word map offset,
                            ; +2 cols, +3 rows, +4 word state, +6 word
                            ; bank cursor, +8 byte steps, +9 unused
PROX_COUNT      equ 15
CELL_SIZE       equ 05h     ; cell change: +0 camouflage tile, +1 saved
                            ; tile, +2 timer/flags, +3 word cell
CELL_COUNT      equ 80
SRC_SIZE        equ 07h     ; effect source: +0 word X, +2 word Y,
                            ; +4 word frame (FFFFh unused), +6 sway
SRC_COUNT       equ 70

; Boss pose: BossPart0X (ds:A403), 5 triples; ops at ds:A571.
BP_SIZE         equ 6
BP_X            equ 00h     ; word: X, pixels
BP_Y            equ 02h     ; word: Y, pixels, bottom anchor
BP_FRAME        equ 04h     ; word: frame; 8000h mirror (toggled)
BOSS_PARTS      equ 5
BOSS_OP_SIZE    equ 14h     ; 5 frame words + 5 triple pointers
BOSS_SLOT0      equ 103     ; render slots 103..107

; Level-5 projectile: L5Projectile (ds:7DAF), 5 records.
L5P_SIZE        equ 0Bh
L5P_X           equ 00h     ; word
L5P_Y           equ 02h     ; word
L5P_FRAME       equ 04h     ; word: base frame; 0FFFFh = free
L5P_YVEL        equ 06h     ; word: >> 4 per frame
L5P_DRIFT       equ 08h     ; word
L5P_DRIFT_STEP  equ 0Ah     ; byte
L5P_COUNT       equ 5
