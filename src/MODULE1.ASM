; Prehistorik 2 (PRE2.EXE), link module 1 of 4
include RECORDS.INC
STK segment para stack 'STACK'
    db 200h dup(0)
STK ends
; module interface (tools/symtab.py)
public ActivateResourceSlot
public AirborneFlag
public AltMomentumStep
public AltPitchFrames
public AnimPhase0At1
public AnimPhase0At2
public AnimPhase0Table
public AnimPhase1At1
public AnimPhase1At2
public AnimPhase1Table
public AnimPhase2At1
public AnimPhase2At2
public AnimPhase2Table
public AnimRemapPtr
public AnimSeqPtrTable
public AnimTickCounter
public AnimTileFlags
public AnimTileFlagsTail
public AnimVisibleFlag
public AttackAnimLock
public AttackRecoveryTimer
public BackFileChar
public BackFileCharTable
public BackdropCursor
public BiosSeed
public BiosSeedReady
public BonusCompleteFlag
public BonusFlashTimer
public BonusLetterMask
public BossAnimCursor
public BossAnimLatch
public BossAnimPtr
public BossCounter
public BossDistX
public BossEnergy
public BossGuardPartSlot
public BossHitTick
public BossLevelFactor
public BossMaxX
public BossMinX
public BossMirrored
public BossOpByte
public BossPart0Frame
public BossPart0FrameHi
public BossPart0X
public BossPart0Y
public BossPart1Frame
public BossPart1FrameHi
public BossPart1X
public BossPart1Y
public BossPart2Frame
public BossPart2FrameHi
public BossPart2X
public BossPart2Y
public BossPart3Frame
public BossPart3FrameHi
public BossPart3X
public BossPart3Y
public BossPart4Frame
public BossPart4FrameHi
public BossPart4X
public BossPart4Y
public BossSlot103Flags
public BossSlot103Frame
public BossSlot103X
public BossSlot103Y
public BossSlot104Flags
public BossSlot104Frame
public BossSlot104X
public BossSlot104Y
public BossSlot105Flags
public BossSlot105Frame
public BossSlot105X
public BossSlot105Y
public BossSlot106Flags
public BossSlot106Frame
public BossSlot106X
public BossSlot106Y
public BossSlot107Flags
public BossSlot107Frame
public BossSlot107X
public BossSlot107Y
public BossState
public BossStateTimer
public BossStrikePartSlot
public BossVelX
public BossVelY
public BossWeakPartSlot
public BossX
public BossY
public BridgeDipTile
public CameraBandTopRow
public CameraCol
public CameraRightLimitCol
public CameraRow
public CeilingPushPtr
public CeilingTileHandlers
public ChargeLevel
public CheckpointX
public CheckpointY
public ClockYear
public CodeEntryState
public CodeInputCount
public ColumnRing
public CosineTable
public CpuClass
public CurrentAnimId
public CurrentLevel
public CurrentObject
public DemoExpertFlag
public DemoInputValue
public DemoPlayback
public DemoRepeatCount
public DemoStartLevel
public DisplayPage
public DrawPage
public EffectFrame
public EffectOriginX
public EffectOriginY
public EndSignal
public EnemyTransformTimer
public Energy
public EnergyPieces
public ExpandDstSegment
public ExpandSrcSegment
public ExpertFlag
public ExpertMode
public ExtraLifeBlocks
public FadeInActive
public FadeOutActive
public FallCounter
public FineScroll
public FlakeTable
public FollowerOverlapMode
public FontSheetSegment
public ForegroundTileSegment
public FrameCallback
public FrameDataOffsets
public FrameDataSegments
public FrameFlagsRaw
public FrameHeights
public FrameHotX
public FrameHotY
public FrameKeptPace
public FrameWidths
public GameOverAnimFrame
public GridDirtyFlag
public GroundTileHandlers
public GroundTypeTable
public HScrollDir
public HaltWithMessage
public HorizontalInputHeld
public HudCacheBonus
public HudCacheEnergy
public HudCacheLives
public HudCacheScoreHigh
public HudCacheScoreLow
public InputAnimTable
public InputDown
public InputFire
public InputLeft
public InputLogCursor
public InputLook
public InputRight
public InputUp
public IrisAngleIndex
public IrisBottomRow
public IrisCenterX
public IrisCenterY
public IrisPointX
public IrisPointY
public IrisPrevPointY
public IrisRadius
public IrisScanRow
public IrisSpanX
public IrisSpeed
public IrisSpeedCounter
public ItemTallyCounts
public ItemTotal
public JumpArcVelTable
public JumpCooldown
public JumpFrame
public KeyDown1
public KeyDown2
public KeyDownAlt
public KeyDownCtrl
public KeyDownE
public KeyDownEnter
public KeyDownF1
public KeyDownF2
public KeyDownP
public KeyDownSpace
public KeyDownTable
public KeyDownW
public LandingBlockTimer
public LandingDepth
public LandingFlag
public LastDebrisSlot
public LastEffectTick
public LastLandY
public LastScanCode
public LastSpawnedChild
public Level5HitRecoil
public Level5HitsLeft
public Level5PartAPose
public Level5PartBPose
public Level5PartCFrame
public Level5Phase
public Level5StepTimer
public Level5StepsLeft
public Level9BossEnergy
public Level9HitCycle
public Level9RepeatsLeft
public Level9ScheduleCursor
public Level9ScriptPtr
public LevelEndMode
public LevelFileChar
public LevelFlags
public LevelItemTotal
public LevelItemsCollected
public LevelMapRowsTable
public LevelPaletteTable
public LevelScriptTable
public LevelSegment
public LevelStartX
public LevelStartY
public LightsOffFlag
public Lives
public LoadSqzFile
public MapMarkerFrameOffset
public MapMarkerFrameSegment
public MapMarkerFrameSize
public MapNodeTable
public MapNodeTableY
public MapRows
public MapScrollX
public MapScrollY
public MixedTileCount
public MomentumCounter
public MotionShift
public NextFreeSegment
public OptionBits
public OptionVByte
public PageInResource
public PaletteFadeStep
public PictureSegment
public PixelsToBytesShift
public PlatformDeltaX
public PlatformDeltaY
public PlayerActionTicks
public PlayerAirFlags
public PlayerAltModeFlag
public PlayerAnimPtr
public PlayerAttackPower
public PlayerBoxSpawnIndex
public PlayerFacing
public PlayerFrameHigh
public PlayerFrameWord
public PlayerHurtTimer
public PlayerOnPlatform
public PlayerOverlayBlink
public PlayerRenderY
public PlayerSprite
public PlayerVelX
public PlayerVelXHigh
public PlayerVelY
public PlayerVelYHigh
public PlayerWeaponType
public PlayerX
public PlayerY
public PollInputState
public PopupRingHead
public PrevCameraCol
public PrevCameraRow
public PrevMapScrollX
public PrevMapScrollY
public PrevScreenStartOffset
public PrintAsciiz
public PrintDecimalWord
public ProjectileKindHandlers
public RandomSeed
public RenderSlot2Facing
public RenderSlot2Frame
public RenderSlot2Owner
public RenderSlot2Script
public RenderSlot2State
public RenderSlot2X
public RenderSlot2Y
public RenderSlot3Frame
public RenderSlot3X
public RenderSlot3Y
public RenderSlot4Frame
public RenderSlot4X
public RenderSlot4Y
public RenderSlots
public RespawnState
public RingTileOffset
public RowRing
public SceneHeapBase
public ScoreHigh
public ScoreLow
public ScreenExitRequested
public ScreenFirstFrame
public ScreenRowBytes
public ScreenStartOffset
public ScriptFrameCounter
public ScriptFrameFlags
public ScriptPointer
public ScrollAnimCounter
public ScrollFollowGate
public SecretCellTotal
public SecretCellsRevealed
public SetLevelPalette
public SetStartupPalette
public ShakeMagnitude
public ShakeRows
public SideTileHandlers
public SineTable
public SlowTickCount
public SlowTickCountHigh
public SnowWind
public SpawnSideToggle
public SpecialItemMask
public SpriteBankA
public SpriteBankB
public SpriteDataSegment
public SpritePassCounter
public SpriteRelY
public StartSoundEffect
public StateFrameCounter
public StateHandlers
public StrokeCounter
public SubAnimKey
public TextAdvance
public TextByteColumn
public TextRowOffset
public TileClassTable
public TileSheetSegment
public UnusedCountdown
public VScrollActive
public VScrollDirtyStepPtr
public VScrollStepTable
public VScrollTargetRow
public VerticalInputHeld
public VisibleTileFlags
public WaitForButtonPressRelease
public WaitSoundTicks
public WanderDistSqHigh
public WanderDistSqLow
public WanderStepX
public WanderStepY
public WarpLevelTable
public WavePhase
public WeaponFlags
public WeaponOverlayTable
public WeaponPower
public WeaponRecoveryTime
public WindRandA
public WindRandB
public WindRandC
public WindRandWord
; end module interface
CODE segment para public 'CODE'
assume cs:CODE, ds:DATA, es:nothing, ss:nothing
; module interface (tools/symtab.py)
extrn AnimateTiles:near
extrn ApplyCollectionRewards:near
extrn ApplyProjectileHeavy:near
extrn ApplyProjectileLight:near
extrn BuildEffectDrawList:near
extrn CeilingTileHeadBump:near
extrn CeilingTileNone:near
extrn CheckVgaAdapter:near
extrn CopyRingWindowToPage:near
extrn DrawForegroundOverSprites:near
extrn DrawSpriteObjects:near
extrn DrawStatusBarBackground:near
extrn EnterLevelView:near
extrn FadeOutPaletteToBlack:near
extrn GroundTileLand:near
extrn GroundTileLandTraction1:near
extrn GroundTileLandTraction2:near
extrn GroundTileLandTraction3:near
extrn GroundTileReleaseLand:near
extrn GroundTileSnapOrFall:near
extrn LoadLevel:near
extrn LoadSpriteSheet:near
extrn PresentFrame:near
extrn ProcessPlayerContacts:near
extrn ReadClockYear:near
extrn RedrawOverlayTiles:near
extrn ResetLevelState:near
extrn ResetRenderSlots:near
extrn RunFrontEnd:near
extrn SetCpuWriteMode:near
extrn SetLevelVideoMode:near
extrn ShowLateYearCredits:near
extrn ShowMode13PictureFadeIn:near
extrn ShowPresentTitle:near
extrn ShowTitusScreen:near
extrn ShowWorldMapScrollIn:near
extrn SideTileBlockStop:near
extrn SideTileWallImpactHandler:near
extrn StepPaletteFade:near
extrn TickDebrisSlots:near
extrn TriggerPlayerRespawn:near
extrn TryCaveTrigger:near
extrn UpdateBurstParticles:near
extrn UpdateCameraFollow:near
extrn UpdateCameraShake:near
extrn UpdateEffectParticles:near
extrn UpdateFireflies:near
extrn UpdateFollowerSlots:near
extrn UpdateHud:near
extrn UpdateLevelState:near
extrn UpdateObjects:near
extrn UpdatePlayer:near
extrn UpdatePlayerAltStateBounce:near
extrn UpdatePlayerProjectiles:near
extrn UpdatePlayerStateAttack:near
extrn UpdatePlayerStateCharge:near
extrn UpdatePlayerStateCrouch:near
extrn UpdatePlayerStateHurt:near
extrn UpdatePlayerStateIdle:near
extrn UpdatePlayerStateJump:near
extrn UpdatePlayerStateRun:near
extrn UpdatePopupRing:near
extrn UpdateProximityTriggers:near
extrn UpdateTerrainEntities:near
extrn UpdateWindAndFlakes:near
; end module interface
; PixelsToBytesShift: constant 3 (initial image byte at cs:0000, never written). Read by
; DrawSpriteObjects as the shift count that turns a pixel width into plane bytes (8 pixels per
; byte). The old "unused" note was wrong: it has four readers (MODULE2 sprite blitter).
PixelsToBytesShift label byte
; DATA: command-line option and CPU state bytes/words (written by entry 0008..007C, CPU probe 1C0C, INT 12h at 00A9)
    db 03h
; OptionVByte: FFh by default, 1 when /V is given (ProgramEntry), 5 after a good VGA probe
; (CheckVgaAdapter, MODULE2). Read by CheckVgaAdapter (FFh), WaitVerticalRetrace (nonzero),
; SetDacBlock0To15IfFlag and FadeOutPaletteToBlack (5).
OptionVByte label byte
; DATA: OptionVByte: FFh default, 1 = /V, 5 = VGA probe passed (code-segment variable)
    db 0FFh
; SoundEnabledFlag: FFh by default, 0 when /M is given (ProgramEntry). InitSoundDevices returns
; at once when it is 0.
SoundEnabledFlag label byte
; DATA: SoundEnabledFlag: FFh default, 0 = /M (code-segment variable)
    db 0FFh
; OptionBits (word, default 001Fh). Command-line effects (cleared = bit off unless stated):
;   01h /F: palette fades off (ShowMode13PictureFadeIn at loc_91E4 and FadeOutPaletteToBlack).
;   02h /A: FRONT.SQZ not loaded at start-up.
;   04h /E: EMS not used.   08h /X: XMS not used.   10h /L: no resource cache (see
;   InitResourceMemory).   20h /D: resources loaded into the heap; never set by any path, so /D
;   has no effect.   40h /B: low-memory mode, set by /B and also by a memory check near cs:1F23
;   (outside R1); makes ActivateResourceSlot and sample placement skip.
OptionBits label word
; DATA: OptionBits word, default 001Fh; bit meanings in the comment above (code-segment variable)
    db 1Fh, 00h
; CpuClass: 0 = 8086/8088, 2 = 80186/80286, 3 = 80386 or later (ProbeCpuClass). InitSoundDevices
; needs at least 2 for the OPL path; OplWriteRegister uses the longer delays at 3.
CpuClass label byte
; DATA: CpuClass: 0 = 8086, 2 = 80186/286, 3 = 80386+ (ProbeCpuClass; code-segment variable)
    db 00h
; ConventionalTopSeg (word): INT 12h KB * 64, the first segment above conventional memory. Set by
; ProgramEntry; used as the heap limit by the loaders and the memory checks.
ConventionalTopSeg label word
; DATA: ConventionalTopSeg: INT 12h KB * 64, first segment above conventional memory (code-segment variable)
    db 00h, 00h

; Program entry (far entry 0020:0008). Never returns to DOS: the only exit is the ESC quit in
; KeyboardIsr. Semantic content of the start-up (docs/specification/game-loop.md, "Start-up"):
;   1. Command tail: OptionVByte (/V), SoundEnabledFlag (/M), OptionBits (/F /A /E /X /L /D /B).
;      quirk: only the first switch is honoured; only /V lets the scan continue (see loc_0072).
;   2. Platform set-up: heap start (NextFreeSegment = first paragraph after DATA), INT 24h vector,
;      SwapInt08Int09Vectors, INT 12h -> ConventionalTopSeg, ReadClockYear (ClockYear), CpuClass,
;      CalibrateJoystick, CheckVgaAdapter, SetLevelVideoMode.
;   3. KEYB.SQZ: its first 800h bytes become the input log at DATA:003Fh (the seed of the attract
;      demo, level 083Eh in mode 083Dh); PIT ch0 = 4000h (72.83 Hz timer ticks).
;   4. ALLFONTS.SQZ (font and HUD sheet; see the FontSheetSegment quirk), ShowLateYearCredits (year >=
;      1996), InitSoundDevices, ShowTitusScreen, music slot 3, ShowPresentTitle, InitResourceMemory,
;      FRONT.SQZ -> ForegroundTileSegment unless /A, LoadSpriteSheet.
;   5. SceneHeapBase = NextFreeSegment (everything above is reloaded per scene), then falls into
;      LevelRestart with AX = that segment (nonzero: the front end runs first).
ProgramEntry:
    cli
    cld
    mov dx, 0FFFFh
    mov si, 80h
    lodsb
    cbw
    mov cx, ax
    jcxz loc_007E
loc_0016:
    lodsb
    cmp al, 2Fh
    je loc_001F
    loop loc_0016
    jmp short loc_007E
loc_001F:
    lodsb
    and al, 0DFh
    cmp al, 46h
    jne loc_002C
    and word ptr cs:OptionBits, 0FFFEh
loc_002C:
    cmp al, 4Dh
    jne loc_0036
    mov byte ptr cs:SoundEnabledFlag, 0
loc_0036:
    cmp al, 41h
    jne loc_0040
    and word ptr cs:OptionBits, 0FFFDh
loc_0040:
    cmp al, 45h
    jne loc_004A
    and word ptr cs:OptionBits, 0FFFBh
loc_004A:
    cmp al, 58h
    jne loc_0054
    and word ptr cs:OptionBits, 0FFF7h
loc_0054:
    cmp al, 4Ch
    jne loc_005E
    and word ptr cs:OptionBits, 0FFEFh
loc_005E:
    cmp al, 44h
    jne loc_0068
    and word ptr cs:OptionBits, 0FFDFh
loc_0068:
    cmp al, 42h
    jne loc_0072
    or word ptr cs:OptionBits, 40h
loc_0072:
    cmp al, 56h
; quirk: every switch letter falls through to this test, and the jne leaves the parser, so
;   only the first switch on the command line takes effect; only /V continues the scan.
    jne loc_007E
    mov byte ptr cs:OptionVByte, 1
    loop loc_0016
loc_007E:
    mov ax, seg DATA
    mov ds, ax
    mov ax, 0B1BCh
    mov cl, 4
    shr ax, cl
    add ax, seg DATA+1
    mov word ptr NextFreeSegment, ax
    push ds
    xor ax, ax
    mov ds, ax
    mov word ptr ds:[90h], 0FC0h
    mov word ptr ds:[92h], cs
    pop ds
    call SwapInt08Int09Vectors
    int 12h
    mov cl, 6
    shl ax, cl
    mov word ptr cs:ConventionalTopSeg, ax
    sti
    call ReadClockYear
    mov ax, seg DATA
    mov ds, ax
    call ProbeCpuClass
    call CalibrateJoystick
    call CheckVgaAdapter
    call SetLevelVideoMode
    mov dx, 0Ch
    push ds
    push es
    call LoadSqzFile
    pop es
    pop ds
    mov word ptr NextFreeSegment, ax
    mov word ptr FontSheetSegment, ax
    xor si, si
    mov ds, word ptr FontSheetSegment
    mov ax, seg DATA
    mov es, ax
    mov di, 3Fh
    mov cx, 400h
    rep movsw
    mov ax, 4000h
    out 40h, al
    mov al, ah
    out 40h, al
    mov dx, 15h
    push ds
    push es
    call LoadSqzFile
    pop es
    pop ds
    mov word ptr ds:[3Dh], ax
    call ShowLateYearCredits
    call InitSoundDevices
    call ShowTitusScreen
    mov ax, 3
    call ActivateResourceSlot
    call ShowPresentTitle
    call InitResourceMemory
    test word ptr cs:OptionBits, 2
    je loc_0126
    mov dx, 22h
    push ds
    push es
    call LoadSqzFile
    pop es
    pop ds
    mov word ptr ForegroundTileSegment, ax
loc_0126:
    call LoadSpriteSheet
    mov ax, word ptr NextFreeSegment
    mov word ptr SceneHeapBase, ax
; Level (re)entry. Entered from ProgramEntry (AX nonzero) and from MainFrameLoop when
; UpdateLevelState returns CF = 1 (AX = its result). NextFreeSegment = SceneHeapBase first.
; In: AX = 0: enter CurrentLevel directly (next level, warp, warp return);
;     AX != 0: new game: FadeOutPaletteToBlack, SetLevelVideoMode, Lives = 2, BonusLetterMask = 0,
;     PlayerAttackPower = 14h, PlayerWeaponType = 0, SpecialItemMask = 0, music slot 3, RunFrontEnd
;     (picks CurrentLevel and ExpertMode, or starts the attract demo). Score and ExtraLifeBlocks
;     are NOT reset here (only GameOverPath clears them), so after the ending or the castle picture
;     the next game starts with the old score (quirk).
; Then: CurrentLevel 8 or 9 with ExpertMode = 0: CASTLE.SQZ picture, button wait, and back here
; with AX = 1 (a beginner game ends at level 8). CurrentLevel < 0Ah: SetLevelVideoMode and
; ShowWorldMapScrollIn (world map). Falls into LevelStart (level start).
LevelRestart:
    mov dx, word ptr SceneHeapBase
    mov word ptr NextFreeSegment, dx
    or ax, ax
    je loc_0163
    call FadeOutPaletteToBlack
    call SetLevelVideoMode
    mov byte ptr Lives, 2
    mov byte ptr BonusLetterMask, 0
    mov byte ptr PlayerAttackPower, 14h
    mov byte ptr PlayerWeaponType, 0
    mov byte ptr SpecialItemMask, 0
    mov ax, 3
    call ActivateResourceSlot
    call RunFrontEnd
loc_0163:
    cmp byte ptr ds:CurrentLevel, 8
    jb loc_019E
    cmp byte ptr ds:CurrentLevel, 0Ah
    jae loc_019E
    cmp byte ptr ds:ExpertMode, 0
    jne loc_019E
    mov dx, 2Ch
    push ds
    push es
    call LoadSqzFile
    pop es
    pop ds
    mov word ptr NextFreeSegment, ax
    mov word ptr LevelSegment, ax
    xor si, si
    mov ds, ax
    mov cl, 0FFh
    call ShowMode13PictureFadeIn
    mov ax, seg DATA
    mov ds, ax
    call WaitForButtonPressRelease
    mov ax, 1
    jmp short LevelRestart
loc_019E:
    cmp byte ptr ds:CurrentLevel, 0Ah
    jae LevelStart
    call SetLevelVideoMode
    call ShowWorldMapScrollIn
; Level start (C: LevelStart). Music slot LevelMusicSlot[CurrentLevel]; SetLevelVideoMode unless the
; level is >= 0Ah; the slot fill at loc_01C4; LoadLevel; SetLevelPalette; ResetLevelState;
; ResetRenderSlots (again); EnterLevelView (camera from the player); DrawStatusBarBackground (HUD
; caches); CopyRingWindowToPage; PresentFrame (first frame shown, frame timer re-based). Then
; PlayerBoxSpawnIndex = 0, SpawnSideToggle = 0, the wind generator reseeded (WindRandA/B/C = 05h, 22h, 86h,
; WindRandWord = 0E58Dh) and LastScanCode = 0, and the first MainFrameLoop tick follows.
; Notes: the reseed comes after ResetLevelState, whose flake-table fill already drew 512 values
;   from the previous generator state (flake positions depend on history; the simulation stream
;   after the reseed does not).
LevelStart:
    mov bl, byte ptr CurrentLevel
    xor bh, bh
    mov al, byte ptr [bx+LevelMusicSlot]
    xor ah, ah
    call ActivateResourceSlot
    cmp byte ptr ds:CurrentLevel, 0Ah
    jae loc_01C4
    call SetLevelVideoMode
; Stale-ES fill: rep stosw of 40Bh words 0FFFFh at ES:4F0Ah (render slots 0..114 if ES = DATA).
; ES is whatever the code before left (no load of ES here): A000h on the CurrentLevel < 0Ah path
; (ShowWorldMapScrollIn), else the ES the last frame or the front end left. Logical effect: none
; found on any path. In DATA, LoadLevel and ResetRenderSlots rewrite slots 1..115 afterwards and
; ResetRenderSlots resets slot 0 +4/+11h; slot 0 bytes +0..+3, +6..+10h differ (FFh or stale) but
; every slot-0 reader tests +4 first and its writers set +0/+2/+4 together. In VRAM the words land
; in the tile ring (3F40h..5D3Fh), which EnterLevelView redraws completely.
loc_01C4:
    mov ax, 0FFFFh
    mov di, 4F0Ah
    mov cx, 40Bh
    rep stosw
    mov al, byte ptr CurrentLevel
    call LoadLevel
    call SetLevelPalette
    call ResetLevelState
    mov ax, seg DATA
    mov ds, ax
    call ResetRenderSlots
    call EnterLevelView
    call DrawStatusBarBackground
    call CopyRingWindowToPage
    call PresentFrame
    mov word ptr PlayerBoxSpawnIndex, 0
    mov byte ptr SpawnSideToggle, 0
    mov byte ptr WindRandA, 5
    mov byte ptr WindRandB, 22h
    mov byte ptr WindRandC, 86h
    mov word ptr WindRandWord, 0E58Dh
    mov byte ptr LastScanCode, 0
; One gameplay tick per iteration (24.28 ticks/s with the default PIT set-up; PresentFrame paces
; it). Order (docs/specification/game-loop.md, "The gameplay tick"):
;   simulation: UpdatePopupRing UpdateFollowerSlots UpdateObjects UpdatePlayerProjectiles
;     UpdateBurstParticles TickDebrisSlots UpdateTerrainEntities UpdatePlayer (input sampled,
;     pause, credits) ProcessPlayerContacts BuildEffectDrawList TryCaveTrigger
;     UpdateProximityTriggers UpdateCameraFollow;
;   drawing that also advances state: AnimateTiles RedrawOverlayTiles CopyRingWindowToPage
;     UpdateEffectParticles DrawSpriteObjects (frame counter++, visibility flags read by the next
;     tick's simulation) DrawForegroundOverSprites UpdateFireflies (RNG) UpdateWindAndFlakes
;     (wind script, RNG);
;   UpdateLevelState: CF = 1 -> LevelRestart with its AX (the rest of the tick is skipped);
;   tail (CF = 0 only): UpdateHud (extra lives) PresentFrame StepPaletteFade ApplyCollectionRewards
;     UpdateCameraShake (moves PlayerY).
; STI at the head of every tick.
MainFrameLoop:
    mov ax, seg DATA
    mov ds, ax
    sti
    call UpdatePopupRing
    call UpdateFollowerSlots
    call UpdateObjects
    call UpdatePlayerProjectiles
    call UpdateBurstParticles
    call TickDebrisSlots
    call UpdateTerrainEntities
    call UpdatePlayer
    call ProcessPlayerContacts
    call BuildEffectDrawList
    call TryCaveTrigger
    call UpdateProximityTriggers
    call UpdateCameraFollow
    call AnimateTiles
    call RedrawOverlayTiles
    call CopyRingWindowToPage
    call UpdateEffectParticles
    call DrawSpriteObjects
    call DrawForegroundOverSprites
    call UpdateFireflies
    call UpdateWindAndFlakes
    call UpdateLevelState
    jae loc_0261
    jmp near ptr LevelRestart
loc_0261:
    call UpdateHud
    call PresentFrame
    call StepPaletteFade
    call ApplyCollectionRewards
    call UpdateCameraShake
    jmp short MainFrameLoop
; SbBasePort (word): the detected Sound Blaster base (e.g. 220h) written by DetectSoundBlaster; the initial
; words 0000h, 000Ah, 000Ch, 000Eh are offsets until detection replaces them.
SbBasePort label word
; DATA: detected SB port words (written 1DA2..1DC1)
    db 00h, 00h
; SbReadPort (word): SB base + 0Ah, the DSP read-data port. Written by DetectSoundBlaster after the
; reset handshake (which reads AAh through DX directly); no later reader.
SbReadPort label word
; DATA: SB DSP read-data port word (base + 0Ah); written by DetectSoundBlaster, not read later
    db 0Ah, 00h
; SbWritePort (word): SB base + 0Ch, DSP write port; busy while bit 7 of a read is set.
SbWritePort label word
; DATA: SB DSP write/status port word (base + 0Ch); DspWriteWait, DspWriteChecked, quit path
    db 0Ch, 00h
; SbAckPort (word): SB base + 0Eh, the DSP read-buffer status port. Reading it acknowledges the
; 8-bit DMA completion interrupt: SbIrqHandler and the CountSbIrq2..7 probe handlers read it.
SbAckPort label word
; DATA: SB read-status port word (base + 0Eh); read to acknowledge each 8-bit DMA IRQ
    db 0Eh, 00h
; Int08SwapSlot: four words at cs:027Ah, the swap slot for IVT 08h (offset, segment), followed by
; the IVT 09h slot at cs:027Eh (no label in the source; a `cvar_027E label dword` would name it).
; Initially holds SpeakerTimerIsr and KeyboardIsr (both 0020:xxxx); SwapInt08Int09Vectors
; exchanges them with the IVT and so holds the BIOS vectors while the game's handlers are
; installed. The busy path of the timer body (loc_17C0) chains through this slot.
Int08SwapSlot label dword
    dd SpeakerTimerIsr
    dd KeyboardIsr

; Starts sound effect DX (0..10; callers pass DH = 0). Sample devices (AdLibEnabled or
; SbDetected equal to 1): SfxPlayPos = SfxStart[4*DX], SfxBytesLeft = SfxLength[4*DX] (the
; whole DX is scaled, no range check). Otherwise: SpeakerSequencePtr = 1037h + 10*DL.
; In: DX. Out: none. Preserves all registers.
; Notes: one effect voice: the newest trigger replaces any effect in progress (an identical one
;   restarts). Not gated by SoundState or demo mode. quirk: the two stores are not protected by
;   CLI; an SB IRQ between them mixes the new position with the old count.
StartSoundEffect:
    cmp byte ptr cs:AdLibEnabled, 1
    je loc_02A9
    cmp byte ptr cs:SbDetected, 1
    je loc_02A9
    push ax
    push bx
    push ds
    mov ax, seg DATA
    mov ds, ax
    mov al, 0Ah
    mul dl
    add ax, 1037h
    mov word ptr SpeakerSequencePtr, ax
    pop ds
    pop bx
    pop ax
    jmp short loc_02C8
loc_02A9:
    push ax
    push bx
    push ds
    mov bx, dx
    shl bx, 1
    shl bx, 1
    mov ax, seg DATA
    mov ds, ax
    mov ax, word ptr [bx+SfxStart]
    mov word ptr SfxPlayPos, ax
    mov ax, word ptr [bx+SfxLength]
    mov word ptr SfxBytesLeft, ax
    pop ds
    pop bx
    pop ax
loc_02C8:
    ret
loc_02C9:
    jmp near ptr loc_0482

; Makes music resource slot AX the playing song (Sound Blaster only). NextFreeSegment += 80h
; paragraphs for the duration of the call. Returns without effect when SbDetected = 0, when the
; slot already has ResourceFlags bit 01h (song already playing), or in demo playback
; (DemoPlayback = 1). With OptionBits 40h (/B, no music memory) only the restart tail runs
; (loc_046F), on every call. Otherwise: sets bit 01h on the slot and clears it on every other
; slot without bit 08h (pinned pictures), clears SoundState bit 1 (the SB chain stops after the
; block in flight), PageInResource(AX) (copies the TRK into ModuleSegment), then interprets the
; MOD: InstrumentCount 31 if 'M.K.' at 438h else 15; instrument records (length, volume word =
; finetune*256 + volume, loop start, loop length: big-endian words, lengths doubled to bytes);
; SongLength and the 128-byte OrderTable; PatternCount = 1 + highest order among the first
; SongLength entries; sample far pointers (offset normalised to 0..15) after the patterns; every
; sample byte b := ((b + 80h) mod 256) >> 2; every nonzero first cell word := 1-based index of
; its period among 36 words from PeriodTable (36 when absent). Resets order 0, row 0, tick 1,
; speed 6, ChannelPos = FFFFh, the other channel arrays 0. Tail: StartSbBlock if SoundState
; bit 0, set SoundState bit 1 (under CLI).
; In: AX = slot (0..17). Out: none. Preserves all registers.
; Notes: the cell rewrite overwrites the MOD instrument high nibble (instruments 16..31 become
;   unreachable). With OptionBits 40h the slot is never marked active, so each call issues a new
;   DSP block start even while one is playing.
ActivateResourceSlot:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    add word ptr NextFreeSegment, 80h
    cmp byte ptr cs:SbDetected, 0
    je loc_02C9
    mov si, ax
    mov al, byte ptr [si+ResourceFlags]
    test al, 1
    jne loc_02C9
    cmp byte ptr ds:DemoPlayback, 1
    je loc_02C9
    test word ptr cs:OptionBits, 40h
    je loc_0300
    jmp near ptr loc_046F
loc_0300:
    or byte ptr [si+ResourceFlags], 1
    xor di, di
    mov cx, 12h
loc_030A:
    cmp di, si
    je loc_031A
    test byte ptr [di+ResourceFlags], 8
    jne loc_031A
    and byte ptr [di+ResourceFlags], 0FEh
loc_031A:
    inc di
    loop loc_030A
    mov cx, si
    and byte ptr cs:SoundState, 0FDh
    call PageInResource
    mov ax, seg DATA
    mov es, ax
    mov ds, word ptr es:ModuleSegment
    mov si, 14h
    xor di, di
    mov dx, 0Fh
    cmp word ptr ds:[438h], 2E4Dh
    jne loc_034C
    cmp word ptr ds:[43Ah], 2E4Bh
    jne loc_034C
    mov dl, 1Fh
loc_034C:
    mov byte ptr es:InstrumentCount, dl
loc_0351:
    add si, 16h
    lodsw
    xchg al, ah
    shl ax, 1
    mov word ptr es:[di+InstrumentTable], ax
    lodsw
    xchg al, ah
    mov word ptr es:[di+InstrumentVolume], ax
    lodsw
    xchg al, ah
    shl ax, 1
    mov word ptr es:[di+InstrumentLoopStart], ax
    lodsw
    xchg al, ah
    shl ax, 1
    mov word ptr es:[di+InstrumentLoopLength], ax
    add di, 10h
    dec dx
    jne loc_0351
    lodsb
    mov byte ptr es:SongLength, al
    inc si
    mov di, 0DC7h
    mov cx, 40h
    rep movsw
    mov ax, seg DATA
    mov ds, ax
    mov es, word ptr ModuleSegment
    cmp byte ptr ds:InstrumentCount, 0Fh
    je loc_03A1
    add si, 4
loc_03A1:
    mov cl, byte ptr SongLength
    xor ch, ch
    mov di, 0DC7h
    xor ah, ah
loc_03AC:
    mov al, byte ptr [di]
    cmp al, ah
    jbe loc_03B4
    mov ah, al
loc_03B4:
    inc di
    loop loc_03AC
    inc ah
    mov byte ptr PatternCount, ah
    mov word ptr PatternDataOffset, si
    xor al, al
    shr ax, 1
    shr ax, 1
    add ax, word ptr ModuleSegment
    xor bx, bx
    mov cl, byte ptr InstrumentCount
    xor ch, ch
loc_03D3:
    mov dx, si
    and si, 0Fh
    mov word ptr [bx+InstrumentSampleOffset], si
    shr dx, 1
    shr dx, 1
    shr dx, 1
    shr dx, 1
    add ax, dx
    mov word ptr [bx+InstrumentSampleSegment], ax
    mov bp, word ptr [bx+InstrumentTable]
    or bp, bp
    je loc_0407
    mov di, si
    mov es, ax
    mov dx, ax
loc_03F8:
    mov al, byte ptr es:[di]
    add al, 80h
    shr al, 1
    shr al, 1
    stosb
    dec bp
    jne loc_03F8
    mov ax, dx
loc_0407:
    add si, word ptr [bx+InstrumentTable]
    add bx, 10h
    loop loc_03D3
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov si, word ptr PatternDataOffset
    mov dh, byte ptr PatternCount
    mov ds, word ptr ModuleSegment
    xor dl, dl
loc_0425:
    lodsw
    or ax, ax
    je loc_043F
    mov cx, 24h
    mov di, 0E75h
    xchg al, ah
    and ah, 0Fh
    repne scasw
    sub cx, 24h
    neg cx
    mov word ptr [si-2], cx
loc_043F:
    inc si
    inc si
    dec dx
    jne loc_0425
    mov ax, es
    mov ds, ax
    mov word ptr SongOrderPos, 0
    mov word ptr SongRow, 0
    mov byte ptr SongTickCount, 1
    mov byte ptr SongSpeed, 6
    mov di, 0B8Ah
    mov cx, 4
    mov ax, 0FFFFh
    rep stosw
    inc ax
    mov cx, 20h
    rep stosw
loc_046F:
    cli
    test byte ptr cs:SoundState, 1
    je loc_047B
    call StartSbBlock
loc_047B:
    or byte ptr cs:SoundState, 2
    sti
loc_0482:
    sub word ptr NextFreeSegment, 80h
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; Makes resource slot CX resident. Location code = ResourceFlags bits 02h and 04h:
;   0 (no copy): name from ResourceNameAt, SQZ load by LoadSqzFile into the heap, then unless pinned
;     (08h) copy 105Bh paragraphs into ModuleSegment and restore NextFreeSegment;
;   1 (02h): copy from the conventional segment in ResourceAddressTable[CX] (DecodeLzssStream);
;   2 (04h): map EMS logical pages from ResourceAddressTable[CX] with INT 67h AH=44h (handle
;     EmsHandle, physical pages 0 and 1), then copy (DecodeLzssStream);
;   3 (06h): XMS move with XmsDriverEntry, function 0Bh, from XMS offset ResourceAddressTable[CX].
; In: CX = slot. Out: the data is at the location above; AX is not defined on return.
; Notes: an EMS or XMS failure goes to the fatal XMS message in CriticalErrorHandler (ReportXmsError).
PageInResource:
    mov si, cx
    mov al, byte ptr [si+ResourceFlags]
    mov ah, al
    and ah, 8
    mov byte ptr ResourcePinnedFlag, ah
    shr al, 1
    and al, 3
    jne loc_04AA
    jmp near ptr loc_0699
loc_04AA:
    cmp al, 1
    jne loc_04E1
    mov bx, si
    shl bx, 1
    shl bx, 1
    mov ax, word ptr NextFreeSegment
    cmp byte ptr ds:ResourcePinnedFlag, 0
    jne loc_04C1
    mov ax, word ptr ModuleSegment
loc_04C1:
    mov es, ax
    mov ds, word ptr [bx+ResourceAddressTable]
    mov si, 11h
    xor di, di
    mov byte ptr cs:LzssSourceMode, 1
    call DecodeLzssStream
    mov byte ptr cs:LzssSourceMode, 0
    mov ax, word ptr NextFreeSegment
    jmp near ptr loc_06D4
loc_04E1:
    cmp al, 2
    jne loc_0542
    mov ah, 44h
    mov al, 0
    mov bx, si
    shl bx, 1
    shl bx, 1
    mov bx, word ptr [bx+ResourceAddressTable]
    mov si, bx
    and si, 0Fh
    mov cl, 0Ah
    shl si, cl
    add si, 11h
    shr bx, 1
    shr bx, 1
    shr bx, 1
    shr bx, 1
    mov dx, word ptr EmsHandle
    int 67h
    inc bx
    mov ax, 4401h
    int 67h
    mov word ptr cs:EmsNextLogicalPage, bx
    mov ax, word ptr NextFreeSegment
    cmp byte ptr ds:ResourcePinnedFlag, 0
    jne loc_0525
    mov ax, word ptr ModuleSegment
loc_0525:
    mov es, ax
    xor di, di
    mov ds, word ptr EmsFrameSegment
    mov byte ptr cs:LzssSourceMode, 2
    call DecodeLzssStream
    mov byte ptr cs:LzssSourceMode, 0
    mov ax, word ptr NextFreeSegment
    jmp near ptr loc_06D4
loc_0542:
    cmp al, 3
    je loc_0549
    jmp near ptr loc_0699
loc_0549:
    mov al, byte ptr [si+ResourceSizeKb]
    xor ah, ah
    xor bx, bx
    mov cx, 0Ah
loc_0554:
    shl ax, 1
    rcl bx, 1
    loop loc_0554
    mov word ptr cs:XmsBytesLeftLow, ax
    mov word ptr cs:XmsBytesLeftHigh, bx
    mov bx, si
    shl bx, 1
    shl bx, 1
    mov ax, word ptr [bx+ResourceAddressTable]
    xor dx, dx
    mov cx, 0Ah
loc_0572:
    shl ax, 1
    rcl dx, 1
    loop loc_0572
    mov word ptr XmsSourceOffsetLow, ax
    mov word ptr XmsSourceOffsetHigh, dx
    mov word ptr XmsMoveLength, 18h
    mov word ptr XmsMoveLengthHigh, 0
    mov word ptr XmsDestOffsetLow, 0B31h
    mov word ptr XmsDestOffsetHigh, ds
    mov word ptr XmsDestHandle, 0
    mov ax, word ptr XmsHandle
    mov word ptr XmsSourceHandle, ax
    mov si, 0B21h
    mov ah, 0Bh
    inc byte ptr cs:DosCallActive
    call dword ptr XmsDriverEntry
    cmp ax, 1
    je loc_05B7
    jmp near ptr ReportXmsError
loc_05B7:
    dec byte ptr cs:DosCallActive
    mov dl, byte ptr LzssHeaderSizeHigh
    mov ax, word ptr LzssHeaderSizeLow
    mov cx, 4
    shr dl, 1
    shr dl, 1
loc_05CA:
    shr dl, 1
    rcr ax, 1
    loop loc_05CA
    inc ax
    cmp byte ptr ds:ResourcePinnedFlag, 0
    jne loc_05DA
    xor ax, ax
loc_05DA:
    mov dx, ax
    add dx, word ptr NextFreeSegment
    cmp dx, word ptr cs:ConventionalTopSeg
    jb loc_05EA
    jmp near ptr loc_06D5
loc_05EA:
    mov es, dx
    mov ax, dx
    sub ax, word ptr cs:ConventionalTopSeg
    neg ax
    mov dx, 0F000h
    cmp ax, 0F00h
    ja loc_0603
    mov cl, 4
    shl ax, cl
    mov dx, ax
loc_0603:
    mov word ptr cs:LzssChunkBytes, dx
    sub dx, 80h
    mov word ptr cs:LzssRefillThreshold, dx
    mov word ptr XmsDestOffsetLow, 0
    mov word ptr XmsDestOffsetHigh, es
    mov ax, word ptr cs:LzssChunkBytes
    cmp word ptr cs:XmsBytesLeftHigh, 0
    jne loc_0632
    cmp word ptr cs:XmsBytesLeftLow, ax
    jae loc_0632
    mov ax, word ptr cs:XmsBytesLeftLow
loc_0632:
    sub word ptr cs:XmsBytesLeftLow, ax
    sbb word ptr cs:XmsBytesLeftHigh, 0
    mov word ptr XmsMoveLength, ax
    mov word ptr XmsMoveLengthHigh, 0
    mov ah, 0Bh
    mov si, 0B21h
    inc byte ptr cs:DosCallActive
    call dword ptr XmsDriverEntry
    cmp ax, 1
    je loc_065C
    jmp near ptr ReportXmsError
loc_065C:
    dec byte ptr cs:DosCallActive
    mov ax, word ptr XmsMoveLength
    add word ptr XmsSourceOffsetLow, ax
    adc word ptr XmsSourceOffsetHigh, 0
    xor di, di
    mov si, 11h
    mov byte ptr cs:LzssSourceMode, 3
    mov ax, word ptr NextFreeSegment
    cmp byte ptr ds:ResourcePinnedFlag, 0
    jne loc_0685
    mov ax, word ptr ModuleSegment
loc_0685:
    mov ds, ax
    push ds
    push es
    pop ds
    pop es
    call DecodeLzssStream
    mov byte ptr cs:LzssSourceMode, 0
    mov ax, word ptr NextFreeSegment
    jmp short loc_06D4
loc_0699:
    call ResourceNameAt
    push word ptr NextFreeSegment
    cmp byte ptr ds:ResourcePinnedFlag, 0
    jne loc_06CD
    push ds
    push es
    call LoadSqzFile
    mov dx, word ptr ModuleSegment
    mov bx, 105Bh
loc_06B3:
    xor si, si
    xor di, di
    mov ds, ax
    mov es, dx
    mov cx, 8
    rep movsw
    inc dx
    inc ax
    dec bx
    jne loc_06B3
    pop es
    pop ds
    pop word ptr NextFreeSegment
    jmp short loc_06D4
loc_06CD:
    call LoadSqzFile
    pop word ptr NextFreeSegment
loc_06D4:
    ret
loc_06D5:
    mov ax, 3
    int 10h
    mov ax, seg DATA
    mov ds, ax
    mov ah, 9
    mov dx, 840h
    int 21h
    jmp near ptr HaltWithMessage
loc_06E9:
    mov ax, 4000h
    out 40h, al
    mov al, ah
    out 40h, al
    pop ax
    jmp near ptr loc_07AD

; INT 08h handler of the AdLib sample configuration (installed by InitAdlibSampler).
; DosCallActive != 0: PIT ch0 = 4000h and the tick path (loc_07AD) on every interrupt, so file
; loads run on 72.83 Hz ticks. Otherwise PIT ch0 = 142 (8402.7 Hz); SampleTickDivider =
; (+1) & 7Fh; when it wraps to 0 this interrupt is a tick (loc_07AD, 65.65 Hz) and outputs no
; sample; else, with SoundState bit 0 set and SfxBytesLeft != 0: SfxBytesLeft--, the raw byte
; at SfxBankSegment:SfxPlayPos++ is converted (xor 80h, shr 1, xlat through the 128-byte
; attenuation table at DATA:0F05h) and written to port 389h (OPL register 40h, selected last
; by InitAdlibSampler), then EOI. Preserves all registers.
; Notes: effective effect rate 8402.7 * 127/128 = 8337 Hz. No music in this configuration.
SampleTimerIsr:
    push ax
    cmp byte ptr cs:DosCallActive, 0
    jne loc_06E9
    mov al, 8Eh
    out 40h, al
    xor al, al
    out 40h, al
    pop ax
    inc word ptr cs:SampleTickDivider
    and word ptr cs:SampleTickDivider, 7Fh
    jne loc_0718
    jmp near ptr loc_07AD
loc_0718:
    push ax
    push bx
    push dx
    push si
    push ds
    test byte ptr cs:SoundState, 1
    je loc_0752
    mov ax, seg DATA
    mov ds, ax
    cmp word ptr ds:SfxBytesLeft, 0
    je loc_0752
    dec word ptr SfxBytesLeft
    mov si, word ptr SfxPlayPos
    inc word ptr SfxPlayPos
    mov dx, ds
    mov ds, word ptr SfxBankSegment
    lodsb
    xor al, 80h
    mov ds, dx
    mov dx, 389h
    mov bx, 0F05h
    shr al, 1
    xlat
    out dx, al
loc_0752:
    mov al, 20h
    out 20h, al
    pop ds
    pop si
    pop dx
    pop bx
    pop ax
    iret

; INT 08h handler of the SB, PC-speaker and no-sound configurations (PIT divisor 4000h,
; 72.83 Hz). Unless SbDetected or AdLibEnabled is set, steps the speaker record at
; SpeakerSequencePtr (FFFFh = idle; 10 bytes: +0 divisor, +2 start divisor, +4 count, +6 signed
; step, +8 count reload): PIT ch2 = divisor, divisor -= step, count--; at 0 the record is
; restored from +2/+8, the pointer becomes FFFFh and ch2 gets 000Ah (inaudible). Then the tick
; path (loc_07AD). Preserves all registers.
; Notes: count - 1 tones of one tick each are audible (the last is overwritten at once).
;   quirk: a new effect only moves the pointer; an interrupted record keeps its mutated divisor
;   and count and resumes mid-sweep when triggered again (re-triggering does not restart it).
;   Initial value of Int08SwapSlot (installed first by SwapInt08Int09Vectors).
SpeakerTimerIsr:
    push ax
    push bx
    push si
    push ds
    mov ax, seg DATA
    mov ds, ax
    mov al, byte ptr cs:SbDetected
    or al, byte ptr cs:AdLibEnabled
    jne loc_07A9
    mov si, word ptr SpeakerSequencePtr
    cmp si, -1
    je loc_07A9
    mov bx, word ptr [si]
    mov al, bl
    out 42h, al
    mov al, bh
    out 42h, al
    sub bx, word ptr [si+6]
    mov word ptr [si], bx
    dec word ptr [si+4]
    jne loc_07A9
    mov ax, word ptr [si+8]
    mov word ptr [si+4], ax
    mov ax, word ptr [si+2]
    mov word ptr [si], ax
    mov word ptr SpeakerSequencePtr, 0FFFFh
    mov bx, 0Ah
    mov al, bl
    out 42h, al
    mov al, bh
    out 42h, al
loc_07A9:
    pop ds
    pop si
    pop bx
    pop ax
; Tick path shared by both INT 08h handlers: TimerTickCount++ and SlowTickDivider = (+1) & 3;
; every 4th tick continues in loc_17C0 (slow tick), the others send EOI and IRET.
loc_07AD:
    inc word ptr cs:TimerTickCount
    inc byte ptr cs:SlowTickDivider
    and byte ptr cs:SlowTickDivider, 3
    je loc_07C6
    push ax
    mov al, 20h
    out 20h, al
    pop ax
    iret
loc_07C6:
    jmp near ptr loc_17C0

; Sound set-up, called once from ProgramEntry. Saves the PIC mask in PicMaskSaved. Returns at
; once when SoundEnabledFlag is 0 (/M: no device, speaker gate closed). Otherwise loads
; SAMPLE.SQZ into SfxBankSegment and fills SfxStart[k] (k = 0..10) with the running sum of the
; image's SfxLength values. Then, first match wins:
;   DetectSoundBlaster succeeds: SbDetected = 1 (SB set-up also converts the bank to 6 bits and
;     sets SoundState bit 0);
;   DetectAdLib succeeds and CpuClass >= 2: InitAdlibSampler, AdLibEnabled = 1, SoundState = 1;
;   else PC speaker: PIT ch2 mode 3 (port 43h, B6h), port 61h bits 0-1 set (SoundState stays
;     0), NextFreeSegment reset to SfxBankSegment (the sample bank is discarded).
; Out: AdLibEnabled, SbDetected, SoundState, SfxBankSegment, SfxBankParagraphs, NextFreeSegment,
;   PicMaskSaved.
InitSoundDevices:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov ax, seg DATA
    mov ds, ax
    in al, 21h
    mov byte ptr PicMaskSaved, al
    cmp byte ptr cs:SoundEnabledFlag, 0
    je loc_0849
    mov dx, 859h
    push ds
    push es
    call LoadSqzFile
    pop es
    pop ds
    mov word ptr SfxBankSegment, ax
    sub ax, word ptr NextFreeSegment
    neg ax
    mov word ptr SfxBankParagraphs, ax
    mov si, 1009h
    mov cx, 0Bh
    xor dx, dx
loc_0802:
    mov ax, word ptr [si+2]
    mov word ptr [si], dx
    add dx, ax
    add si, 4
    loop loc_0802
    call DetectSoundBlaster
    jb loc_081B
    mov byte ptr cs:SbDetected, 1
    jmp short loc_0849
loc_081B:
    call DetectAdLib
    jb loc_0839
    cmp byte ptr cs:CpuClass, 2
    jb loc_0839
    call InitAdlibSampler
    mov byte ptr cs:AdLibEnabled, 1
    mov byte ptr cs:SoundState, 1
    jmp short loc_0849
loc_0839:
    mov ax, word ptr SfxBankSegment
    mov word ptr NextFreeSegment, ax
    mov al, 0B6h
    out 43h, al
    in al, 61h
    or al, 3
    out 61h, al
loc_0849:
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; Programs the OPL (ports 388h/389h through OplWriteRegister) for sample output, waits for the OPL status
; at 388h to clear, sets PIT ch0 to 142 (~8.4 kHz) and writes SampleTimerIsr straight into IVT 08h
; (cs:06F6h) over the swapped-in handler. Called only from InitSoundDevices.
; In: none. Out: IVT 08h, PIT ch0 divisor 142. Interrupts are enabled again at return (STI).
; Clobbers: AX, CX, DX; ES is left 0000h.
InitAdlibSampler:
    mov ax, 2001h
    call OplWriteRegister
    mov ax, 0BDh
    call OplWriteRegister
    mov ax, 0B0h
    call OplWriteRegister
    mov ax, 2120h
    call OplWriteRegister
    mov ax, 0F060h
    call OplWriteRegister
    mov ax, 0F080h
    call OplWriteRegister
    mov ax, 1C0h
    call OplWriteRegister
    mov ax, 0E0h
    call OplWriteRegister
    mov ax, 3F43h
    call OplWriteRegister
    mov ax, 6004h
    call OplWriteRegister
    mov ax, 0F302h
    call OplWriteRegister
    mov ax, 8FA0h
    call OplWriteRegister
    mov ax, 2EB0h
    call OplWriteRegister
    mov ax, 2304h
    call OplWriteRegister
    mov dx, 388h
    cli
loc_08AB:
    in al, dx
    test al, 0F0h
    jne loc_08AB
    mov ax, 0A0h
    call OplWriteRegister
    mov ax, 20B0h
    call OplWriteRegister
    mov ax, 3F40h
    call OplWriteRegister
    mov al, 8Eh
    out 40h, al
    xor al, al
    out 40h, al
    xor ax, ax
    mov es, ax
    mov word ptr es:[20h], 6F6h
    mov word ptr es:[22h], cs
    sti
    ret

; Sets up the resource cache. If OptionBits 10h (/L) is clear: clears the resident bit 02h of
; ResourceFlags[0..17] and returns (every resource is loaded from disk on use).
; Otherwise EMS (unless OptionBits 04h, /E): INT 67h AH=40h/41h/42h/43h give EmsFrameSegment,
; EmsFreeKb (= pages * 16) and EmsHandle (55AAh = none). XMS (unless OptionBits 08h, /X, or when
; the current DOS drive from INT 21h AH=19h is above B:): INT 2Fh AX=4300h/4310h give XmsDriverEntry;
; AH=08h/09h give XmsFreeKb and XmsHandle for all free XMS. Then each of the 18 ResourceSlotList
; entries, in order, is placed: EMS (EmsFreeKb >= size and EMS handle set) via LoadResourceToEms,
; else XMS (XmsFreeKb >= size, handle set, flags 10h clear) via LoadResourceToXms, else if the
; resident bit 02h is set: LoadResourceFile when OptionBits 20h is set, otherwise bit 02h is
; cleared. Which entries are tried depends on SbDetected and the pinned bit 08h.
; Out: the EMS/XMS variables, ResourceFlags, ResourceAddressTable, NextFreeSegment.
; Notes: the XMS branch is skipped when the current drive (AH=19h) is above 1.
InitResourceMemory:
    mov ax, seg DATA
    mov ds, ax
    test word ptr cs:OptionBits, 10h
    jne loc_08F7
    mov cx, 12h
    mov di, 0ABCh
loc_08F0:
    and byte ptr [di], 0FDh
    inc di
    loop loc_08F0
    ret
loc_08F7:
    test word ptr cs:OptionBits, 4
    je loc_094F
    xor ax, ax
    mov es, ax
    mov es, word ptr es:[19Eh]
    mov di, 0Ah
    mov cx, 4
    mov si, 0B49h
    repe cmpsw
    jne loc_094F
    mov ah, 40h
    int 67h
    or ah, ah
    jne loc_094F
    mov ah, 41h
    int 67h
    or ah, ah
    jne loc_094F
    mov word ptr EmsFrameSegment, bx
    mov ah, 42h
    int 67h
    or ah, ah
    jne loc_094F
    mov ax, bx
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
    mov word ptr EmsFreeKb, ax
    or bx, bx
    je loc_094F
    mov ah, 43h
    int 67h
    or ah, ah
    jne loc_094F
    mov word ptr EmsHandle, dx
loc_094F:
    test word ptr cs:OptionBits, 8
    je loc_0991
    mov ah, 19h
    int 21h
    cmp al, 1
    ja loc_0991
    mov ax, 4300h
    int 2Fh
    cmp al, 80h
    jne loc_0991
    mov ax, 4310h
    int 2Fh
    mov word ptr XmsDriverEntry, bx
    mov word ptr XmsDriverEntrySegment, es
    mov ah, 8
    call dword ptr XmsDriverEntry
    mov word ptr XmsFreeKb, ax
    mov ah, 9
    mov dx, word ptr XmsFreeKb
    call dword ptr XmsDriverEntry
    or ax, ax
    je loc_0991
    mov word ptr XmsHandle, dx
loc_0991:
    xor si, si
    mov cx, 12h
loc_0996:
    push si
    mov al, byte ptr [si+ResourceSlotList]
    xor ah, ah
    mov si, ax
    cmp byte ptr cs:SbDetected, 1
    je loc_09B0
    test byte ptr [si+ResourceFlags], 8
    je loc_0A23
    jmp short loc_09C0
loc_09B0:
    test byte ptr [si+ResourceFlags], 8
    jne loc_09C0
    test word ptr cs:OptionBits, 40h
    jne loc_0A23
loc_09C0:
    mov al, byte ptr [si+ResourceSizeKb]
    xor ah, ah
    cmp word ptr EmsFreeKb, ax
    jb loc_09DD
    cmp word ptr ds:EmsHandle, 55AAh
    je loc_09DD
    call LoadResourceToEms
    sub word ptr EmsFreeKb, ax
    jmp short loc_0A23
loc_09DD:
    cmp word ptr XmsFreeKb, ax
    jb loc_09FF
    cmp word ptr ds:XmsHandle, 55AAh
    je loc_09FF
    test byte ptr [si+ResourceFlags], 10h
    jne loc_09FF
    sub word ptr XmsFreeKb, ax
    call LoadResourceToXms
    add word ptr XmsNextOffsetKb, ax
    jmp short loc_0A23
loc_09FF:
    test byte ptr [si+ResourceFlags], 2
    je loc_0A23
    test word ptr cs:OptionBits, 20h
    je loc_0A1E
    call LoadResourceFile
    mov bx, si
    shl bx, 1
    shl bx, 1
    mov word ptr [bx+ResourceAddressTable], ax
    jmp short loc_0A23
loc_0A1E:
    and byte ptr [si+ResourceFlags], 0FDh
loc_0A23:
    pop si
    inc si
    dec cx
    je loc_0A2B
    jmp near ptr loc_0996
loc_0A2B:
    ret

; Loads slot SI from disk into the heap (LoadRawFile, name from ResourceNameAt), copies it
; into EMS pages through EmsFrameSegment (INT 67h AH=44h, handle EmsHandle), sets ResourceFlags
; [SI] to location code 04h (other bits cleared), ResourceAddressTable[SI] = EmsNextOffsetKb and
; advances EmsNextOffsetKb by the size. NextFreeSegment is restored. The caller reduces EmsFreeKb.
; In: SI = slot (size from ResourceSizeKb[SI]). Out: none.
LoadResourceToEms:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov di, si
    mov cx, si
    call ResourceNameAt
    push word ptr NextFreeSegment
    call LoadRawFile
    mov word ptr NextFreeSegment, ax
    mov al, byte ptr [di+ResourceFlags]
    and al, 0F9h
    or al, 4
    mov byte ptr [di+ResourceFlags], al
    mov cl, byte ptr [di+ResourceSizeKb]
    xor ch, ch
    shl di, 1
    shl di, 1
    mov ax, word ptr EmsNextOffsetKb
    mov word ptr [di+ResourceAddressTable], ax
    mov es, word ptr EmsFrameSegment
    mov dx, word ptr EmsHandle
loc_0A6B:
    xor si, si
    mov al, 0
    mov ah, 44h
    mov bx, word ptr EmsNextOffsetKb
    mov di, bx
    shr bx, 1
    shr bx, 1
    shr bx, 1
    shr bx, 1
    and di, 0Fh
    int 67h
    sub di, 10h
    neg di
    mov bx, cx
    cmp bx, di
    jb loc_0A91
    mov bx, di
loc_0A91:
    xchg bx, cx
    xchg cl, ch
    shl cx, 1
    shl cx, 1
    mov ax, word ptr EmsNextOffsetKb
    and ax, 0Fh
    xchg al, ah
    shl ax, 1
    shl ax, 1
    mov di, ax
    mov ds, word ptr NextFreeSegment
    mov bp, cx
    rep movsb
    mov ax, seg DATA
    mov ds, ax
    mov cl, 4
    shr bp, cl
    add word ptr NextFreeSegment, bp
    mov cl, 6
    shr bp, cl
    add word ptr EmsNextOffsetKb, bp
    mov cx, bx
    sub cx, bp
    je loc_0ACC
    jmp short loc_0A6B
loc_0ACC:
    pop word ptr NextFreeSegment
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; Loads slot SI from disk into the heap (LoadRawFile) and moves it into the XMS block at
; XmsNextOffsetKb with XMS function 0Bh (XmsDriverEntry). Sets ResourceFlags[SI] to location code 06h,
; ResourceAddressTable[SI] = XmsNextOffsetKb. The caller reduces XmsFreeKb and advances
; XmsNextOffsetKb by the size.
; In: SI = slot, AX = size in KB. Out: AX preserved.
LoadResourceToXms:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov dx, ax
    mov ax, word ptr XmsNextOffsetKb
    mov bx, si
    shl bx, 1
    shl bx, 1
    mov word ptr [bx+ResourceAddressTable], ax
    mov al, byte ptr [si+ResourceFlags]
    and al, 0F9h
    or al, 6
    mov byte ptr [si+ResourceFlags], al
    mov ax, dx
    xor dx, dx
    mov cx, 0Ah
loc_0B05:
    shl ax, 1
    rcl dx, 1
    loop loc_0B05
    mov word ptr XmsMoveLength, ax
    mov word ptr XmsMoveLengthHigh, dx
    mov word ptr XmsSourceHandle, 0
    mov word ptr XmsSourceOffsetLow, 0
    mov ax, word ptr NextFreeSegment
    mov word ptr XmsSourceOffsetHigh, ax
    mov ax, word ptr XmsHandle
    mov word ptr XmsDestHandle, ax
    mov ax, word ptr XmsNextOffsetKb
    xor dx, dx
    mov cx, 0Ah
loc_0B32:
    shl ax, 1
    rcl dx, 1
    loop loc_0B32
    mov word ptr XmsDestOffsetLow, ax
    mov word ptr XmsDestOffsetHigh, dx
    mov cx, si
    call ResourceNameAt
    push word ptr NextFreeSegment
    call LoadRawFile
    pop word ptr NextFreeSegment
    mov si, 0B21h
    mov ah, 0Bh
    inc byte ptr cs:DosCallActive
    call dword ptr XmsDriverEntry
    cmp ax, 1
    je loc_0B65
    jmp near ptr ReportXmsError
loc_0B65:
    dec byte ptr cs:DosCallActive
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; Loads the file named by ResourceNameAt(SI) raw with LoadRawFile (not SQZ). Only reached
; through InitResourceMemory when OptionBits 20h is set, which no code path sets: effectively
; unused in the shipped configuration.
; In: SI = slot. Out: AX = segment of the file (heap top before the load); heap advanced.
LoadResourceFile:
    push cx
    push si
    mov cx, si
    call ResourceNameAt
    call LoadRawFile
    pop si
    pop cx
    ret

; Returns the file name of resource CX: DX = DS offset of the CX-th NUL-terminated name in the
; table that starts at DATA:09E0h (first name PRES.TRK).
; In: CX = index. Out: DX = name offset. Clobbers SI and CX.
ResourceNameAt:
    mov si, 9E0h
    jcxz loc_0B8F
loc_0B86:
    inc si
    cmp byte ptr [si], 0
    jne loc_0B86
    loop loc_0B86
    inc si
loc_0B8F:
    mov dx, si
    ret

; Sets DS = ES = DATA and calls SetDacBlock0To15IfFlag with DX = 287Eh (16-entry DAC table).
; Out: DS = ES = DATA. DAC 0..15 change only when OptionVByte is 5 (see SetDacBlock0To15IfFlag).
SetStartupPalette:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov dx, 287Eh
    call SetDacBlock0To15IfFlag
    ret

; Sets DAC registers 0..15 (INT 10h AX=1012h) from the 16-entry palette at the offset stored in
; LevelPaletteTable for the level id CurrentLevel (ES:DX = DS:[LevelPaletteTable + 2*CurrentLevel]).
; In: none. Out: DS = ES = DATA. Clobbers AX, BX, CX, DX.
SetLevelPalette:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov ax, 1012h
    mov bl, byte ptr CurrentLevel
    xor bh, bh
    shl bx, 1
    mov dx, word ptr [bx+LevelPaletteTable]
    xor bx, bx
    mov cx, 10h
    int 10h
    ret

; Waits for a button press and its release: polls PollInputState until InputFire or KeyDownF4
; (F4, read live from KeyDownTable) is nonzero, then until both are zero. No timeout.
; In: none. Out: InputFire.. as left by the last poll. Notes: a busy loop: the number of polls
;   depends on CPU speed. With DemoPlayback = 0 every poll is recorded into InputLog (the
;   late-year credits wait at startup overwrites the shipped demo this way); with DemoPlayback
;   = 1 each poll consumes a log entry. F4 is not in the log (a wait ended by F4 desyncs a replay).
;   Callers: ShowLateYearCredits, TryShowCredits, ShowIntroBody, ShowEndingPicture, the CASTLE
;   path of LevelRestart.
WaitForButtonPressRelease:
    mov ax, seg DATA
    mov ds, ax
loc_0BC3:
    call PollInputState
    mov al, byte ptr KeyDownF4
    or al, byte ptr InputFire
    je loc_0BC3
loc_0BCF:
    call PollInputState
    mov al, byte ptr InputFire
    or al, byte ptr KeyDownF4
    jne loc_0BCF
    ret

; Sets DAC registers 0..15 (INT 10h AX=1012h) from ES:DX when OptionVByte equals 5, which a good
; VGA probe stores (CheckVgaAdapter). Only SetStartupPalette calls this.
SetDacBlock0To15IfFlag:
    mov al, byte ptr cs:OptionVByte
    cmp al, 5
    jne loc_0BEE
    mov ax, 1012h
    xor bx, bx
    mov cx, 10h
    int 10h
loc_0BEE:
    ret

; Prints DX as an unsigned decimal number (0..65535) with DrawFontChar: five digit positions,
; leading zeros printed as spaces (the last digit is always printed).
; In: DX. Out: none. Clobbers AX, BX, DX; DecimalLeadingZeroFlag is the leading-zero state.
PrintDecimalWord:
    mov byte ptr DecimalLeadingZeroFlag, 0
    mov bx, 2710h
loc_0BF7:
    mov al, 30h
loc_0BF9:
    cmp dx, bx
    jb loc_0C03
    sub dx, bx
    inc al
    jmp short loc_0BF9
loc_0C03:
    cmp al, 30h
    jne loc_0C17
    cmp bx, 1
    je loc_0C17
    cmp byte ptr ds:DecimalLeadingZeroFlag, 0
    jne loc_0C17
    mov al, 20h
    jmp short loc_0C1C
loc_0C17:
    mov byte ptr DecimalLeadingZeroFlag, 1
loc_0C1C:
    call DrawFontChar
    mov ax, bx
    push dx
    xor dx, dx
    mov bx, 0Ah
    div bx
    pop dx
    mov bx, ax
    or bx, bx
    jne loc_0BF7
    ret

; Draws the NUL-terminated string at DS:SI with DrawFontChar. In: DS:SI. Out: SI past the NUL.
; Preserves AX.
PrintAsciiz:
    push ax
loc_0C32:
    lodsb
    or al, al
    je loc_0C3C
    call DrawFontChar
    jmp short loc_0C32
loc_0C3C:
    pop ax
    ret

; Draws one text character at the text cursor. In: AL = character. Cursor byte offset =
; TextRowOffset + TextByteColumn + DisplayPage (TextByteColumn is then incremented: 8 pixels per
; character, no wrap or clipping). A space clears a 12-row by 4-plane column (A000h, all planes).
; Other characters: glyph index = AL - 30h (as a byte), minus 2 when it exceeds 9 (so ':' and
; ';' collide with '8' and '9', 'A' = 15, 'Z' = 40 and a character below '0' wraps to an index
; >= 0CEh, so it reads past the 10528-byte font block; lowercase letters index the HUD
; graphics that follow the 41 text glyphs). The 48-byte glyph (4 planes x 12 rows,
; one byte per row, bit 7 = leftmost; index * 30h) is read from the font block FontSheetSegment
; (ALLFONTS.SQZ), opaque (colour 0 is drawn). Preserves all registers.
; Notes: ALLFONTS offset 3Dh..3Eh (glyph 1, plane 1, rows 1..2) is overwritten at start-up with
;   the font's own segment (ProgramEntry stores ds:[3Dh] with DS = the font segment), so the
;   digit '1' shows a corrupted top stroke in the original.
DrawFontChar:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov di, word ptr ds:TextRowOffset
    add di, word ptr ds:TextByteColumn
    add di, word ptr ds:DisplayPage
    inc word ptr TextByteColumn
    cmp al, 20h
    jne loc_0C7B
    mov ax, 0A000h
    mov es, ax
    call SetCpuWriteMode
    mov dx, 3C4h
    mov ax, 0F02h
    out dx, ax
    xor al, al
    mov cx, 0Ch
loc_0C6F:
    stosb
    add di, 27h
    loop loc_0C6F
    sub di, 1E0h
    jmp short loc_0CB2
loc_0C7B:
    sub al, 30h
    cmp al, 9
    jbe loc_0C83
    sub al, 2
loc_0C83:
    mov ds, word ptr FontSheetSegment
    mov ah, 30h
    mul ah
    mov si, ax
    mov ax, 0A000h
    mov es, ax
    call SetCpuWriteMode
    mov dx, 3C4h
    mov al, 2
    out dx, al
    inc dx
    mov al, 1
loc_0C9E:
    out dx, al
    mov cx, 0Ch
loc_0CA2:
    movsb
    add di, 27h
    loop loc_0CA2
    sub di, 1E0h
    shl al, 1
    cmp al, 8
    jbe loc_0C9E
loc_0CB2:
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; Finds and calibrates a joystick on game port 201h (once, from ProgramEntry). Up to three
; attempts (JoyCalibrateTries). Each attempt samples the port 0C80h times without firing it: an
; axis pair whose bits are ever 1 counts as absent (A = bits 0-1, B = bits 2-3). JoystickShift =
; JoyShiftA when A is quiet, else JoyShiftB when B is quiet, else FFh. Then one ReadJoystickTimes
; (timeout 320h) must give centre counts X0, Y0 in 1..31Fh. Limits: JoyLeftLimit = X0 - X0/4,
; JoyRightLimit = X0 + X0/2, JoyUpLimit = Y0 - Y0/4, JoyDownLimit = Y0 + Y0/4 (quirk: the
; right limit is 1.5 X0 but the down limit 1.25 Y0); JoystickTimeout = 2 * max(right, down).
; A failed attempt swaps JoyShiftA/JoyShiftB (so A, B, A are tried); three failures leave
; JoystickShift = FFh (no joystick: PollInputState then uses the keyboard only).
; Out: JoystickShift, the four limits, JoystickTimeout. Interrupts off while sampling; STI at
; return. ReadJoystickTimes here also does `sbb` on InputFire/InputLook (stale until the first
; PollInputState clears them; no reader in between).
CalibrateJoystick:
    mov ax, seg DATA
    mov ds, ax
    mov byte ptr JoyCalibrateTries, 3
loc_0CC6:
    mov byte ptr JoystickInhibit, 0
    mov word ptr JoystickTimeout, 320h
    mov dx, 201h
    mov cx, 0C80h
    mov ah, 3
    cli
loc_0CDA:
    in al, dx
    test al, 3
    je loc_0CE2
    and ah, 2
loc_0CE2:
    test al, 0Ch
    je loc_0CE9
    and ah, 1
loc_0CE9:
    loop loc_0CDA
    mov al, 0FFh
    test ah, 2
    je loc_0CF5
    mov al, byte ptr JoyShiftB
loc_0CF5:
    test ah, 1
    je loc_0CFD
    mov al, byte ptr JoyShiftA
loc_0CFD:
    mov byte ptr JoystickShift, al
    call ReadJoystickTimes
    jb loc_0D51
    cmp ax, 320h
    jae loc_0D51
    cmp bx, 320h
    jae loc_0D51
    or ax, ax
    je loc_0D51
    or bx, bx
    je loc_0D51
    mov cl, 2
    mov bp, ax
    shr ax, cl
    sub ax, bp
    neg ax
    mov word ptr JoyLeftLimit, ax
    mov ax, bp
    shr ax, 1
    add ax, bp
    mov word ptr JoyRightLimit, ax
    mov bp, bx
    shr bx, cl
    sub bx, bp
    neg bx
    mov word ptr JoyUpLimit, bx
    mov bx, bp
    shr bx, cl
    add bx, bp
    mov word ptr JoyDownLimit, bx
    cmp ax, bx
    jae loc_0D4A
    mov ax, bx
loc_0D4A:
    shl ax, 1
    mov word ptr JoystickTimeout, ax
    jmp short loc_0D69
loc_0D51:
    dec byte ptr JoyCalibrateTries
    je loc_0D64
    mov al, byte ptr JoyShiftA
    xchg byte ptr JoyShiftB, al
    mov byte ptr JoyShiftA, al
    jmp near ptr loc_0CC6
loc_0D64:
    mov byte ptr JoystickShift, 0FFh
loc_0D69:
    sti
    ret

; Reads one joystick: buttons, then the X and Y one-shot times on port 201h.
; In: JoystickShift (0 = joystick A, 2 = joystick B, bit 7 set = none), JoystickInhibit (must
;   be 0; no code sets it nonzero), JoystickTimeout (loop limit).
; Out: CF = 1 when there is no joystick, JoystickInhibit is set, or the selected axis bits are
;   not both low before the trigger (nothing else changed). Otherwise CF = 0, AX = X count,
;   BX = Y count: loop iterations each line stayed high after the trigger, up to JoystickTimeout
;   (a line still high at the limit gives the limit; units are CPU-speed dependent, the
;   calibration makes the limits relative). Buttons: button 1 -> InputFire, button 2 ->
;   InputLook, by `sbb byte, 0` (FFh when pressed, given a cleared byte).
; Notes: interrupts are off during the timing loop; PUSHF/POPF restore IF.
ReadJoystickTimes:
    pushf
    mov cl, byte ptr JoystickShift
    or cl, cl
    js loc_0DBE
    cmp byte ptr ds:JoystickInhibit, 0
    jne loc_0DBE
    mov dx, 201h
    in al, dx
    shr al, cl
    test al, 3
    jne loc_0DBE
    xor al, 30h
    shr al, 1
    shr al, 1
    shr al, 1
    shr al, 1
    xor bp, bp
    xor di, di
    xor bx, bx
    shr al, 1
    sbb byte ptr ds:InputFire, bh
    shr al, 1
    sbb byte ptr ds:InputLook, bh
    mov si, word ptr JoystickTimeout
    cli
    out dx, al
loc_0DA7:
    in al, dx
    shr al, cl
    test al, 3
    je loc_0DB9
    shr al, 1
    adc di, bp
    shr al, 1
    adc bx, bp
    dec si
    jne loc_0DA7
loc_0DB9:
    mov ax, di
    popf
    clc
    ret
loc_0DBE:
    popf
    stc
    ret

; Samples the six logical inputs (InputLeft, InputRight, InputUp, InputDown, InputFire,
; InputLook) and records or replays them through InputLog. One call = one "poll"; the callers
; are UpdatePlayer (once per gameplay frame), ShowWorldMapScrollIn (once per map frame),
; RunGameOverScreen (once per frame), WaitForButtonPressRelease (busy loop), ShowCreditsTimed.
; Playback (DemoPlayback = 1): any byte received from the keyboard since the last clear
;   (LastScanCode != 0) sets EndSignal = 1. Entry k of InputLog is (value, count): the value is
;   used for count + 1 polls (DemoInputValue/DemoRepeatCount hold the current entry). A new entry
;   is read when the cursor is 0 or the repeat count is 0; reading the word 55AAh sets
;   EndSignal = 1 and its value AAh (right, down, look) is still applied for that poll. Bits:
;   0 left, 1 right, 2 up, 3 down, 4 fire, 5 look; bits 6-7 ignored. Played inputs are 0/1.
; Live (DemoPlayback = 0): all six cleared, joystick (ReadJoystickTimes: X <= JoyLeftLimit
;   left, else X >= JoyRightLimit right; Y <= JoyUpLimit up, else Y >= JoyDownLimit down;
;   unsigned), then ORed with KeyDownTable groups (FFh while down): left = Left/KP4, L, Sc2B,
;   Sc7A; right = Right/KP6, Semicolon, PadPlus, Sc79; up = Up/KP8, Q, Sc29, Sc7C; down =
;   Down/KP2, A, PadMinus, Sc7B; fire = Enter, Space, F11, Sc74; look = Pad5. Then, while
;   InputLogCursor < 7FCh, the bit-0s are packed as above and recorded: at cursor 0 the current
;   CurrentLevel goes to DemoStartLevel and a new entry is started; otherwise an equal value
;   increments the previous entry's count unless it is FFh, else a new entry (count 0) starts.
;   At 7FCh recording stops (InputLog 003Fh..083Ah holds at most 1022 entries; 083Bh-083Ch keep
;   the 55AAh fill of RunFrontEnd's exit path, so a full log ends with the marker).
; [si+InputLog-2] and [si+InputLog-1] below are the previous entry's value and count (the
;   original encodes them as disp16 003Dh/003Eh, which an earlier source spelled with the labels).
; Out: the six inputs, InputLogCursor, DemoInputValue, DemoRepeatCount, InputLog, EndSignal.
;   All registers preserved.
PollInputState:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov ax, seg DATA
    mov ds, ax
    cmp byte ptr ds:DemoPlayback, 0
    je loc_0E51
    cmp byte ptr ds:LastScanCode, 0
    je loc_0DE2
    mov byte ptr EndSignal, 1
loc_0DE2:
    mov si, word ptr InputLogCursor
    or si, si
    je loc_0DF1
    cmp byte ptr ds:DemoRepeatCount, 0
    jne loc_0E0E
loc_0DF1:
    mov ax, word ptr [si+InputLog]
    inc si
    inc si
    cmp ax, 55AAh
    jne loc_0E01
    mov byte ptr EndSignal, 1
loc_0E01:
    mov word ptr InputLogCursor, si
    mov byte ptr DemoInputValue, al
    mov byte ptr DemoRepeatCount, ah
    jmp short loc_0E15
loc_0E0E:
    dec byte ptr DemoRepeatCount
    mov al, byte ptr DemoInputValue
loc_0E15:
    xor ah, ah
    shr al, 1
    rcl ah, 1
    mov byte ptr InputLeft, ah
    xor ah, ah
    shr al, 1
    rcl ah, 1
    mov byte ptr InputRight, ah
    xor ah, ah
    shr al, 1
    rcl ah, 1
    mov byte ptr InputUp, ah
    xor ah, ah
    shr al, 1
    rcl ah, 1
    mov byte ptr InputDown, ah
    xor ah, ah
    shr al, 1
    rcl ah, 1
    mov byte ptr InputFire, ah
    xor ah, ah
    shr al, 1
    rcl ah, 1
    mov byte ptr InputLook, ah
loc_0E51:
    cmp byte ptr ds:DemoPlayback, 1
    jne loc_0E5B
    jmp near ptr loc_0F75
loc_0E5B:
    xor ax, ax
    mov byte ptr InputUp, al
    mov byte ptr InputDown, al
    mov byte ptr InputRight, al
    mov byte ptr InputLeft, al
    mov byte ptr InputFire, al
    mov byte ptr InputLook, al
    call ReadJoystickTimes
    jb loc_0EA4
    cmp ax, word ptr JoyLeftLimit
    ja loc_0E81
    mov byte ptr InputLeft, 0FFh
    jmp short loc_0E8C
loc_0E81:
    cmp ax, word ptr JoyRightLimit
    jb loc_0E8C
    mov byte ptr InputRight, 0FFh
loc_0E8C:
    cmp bx, word ptr JoyUpLimit
    ja loc_0E99
    mov byte ptr InputUp, 0FFh
    jmp short loc_0EA4
loc_0E99:
    cmp bx, word ptr JoyDownLimit
    jb loc_0EA4
    mov byte ptr InputDown, 0FFh
loc_0EA4:
    mov al, byte ptr KeyDownUp
    or al, byte ptr KeyDownSc7C
    or al, byte ptr KeyDownSc29
    or al, byte ptr KeyDownQ
    or byte ptr InputUp, al
    mov al, byte ptr KeyDownDown
    or al, byte ptr KeyDownSc7B
    or al, byte ptr ds:KeyDownPadMinus
    or al, byte ptr KeyDownA
    or byte ptr InputDown, al
    mov al, byte ptr KeyDownRight
    or al, byte ptr KeyDownSc79
    or al, byte ptr KeyDownPadPlus
    or al, byte ptr KeyDownSemicolon
    or byte ptr InputRight, al
    mov al, byte ptr KeyDownLeft
    or al, byte ptr KeyDownSc7A
    or al, byte ptr KeyDownSc2B
    or al, byte ptr KeyDownL
    or byte ptr InputLeft, al
    mov al, byte ptr KeyDownEnter
    or al, byte ptr KeyDownSpace
    or al, byte ptr KeyDownSc74
    or al, byte ptr KeyDownF11
    or byte ptr InputFire, al
    mov al, byte ptr KeyDownPad5
    or byte ptr InputLook, al
    mov si, word ptr InputLogCursor
    cmp si, 7FCh
    jae loc_0F75
    xor al, al
    mov ah, byte ptr InputLook
    shr ah, 1
    rcl al, 1
    mov ah, byte ptr InputFire
    shr ah, 1
    rcl al, 1
    mov ah, byte ptr InputDown
    shr ah, 1
    rcl al, 1
    mov ah, byte ptr InputUp
    shr ah, 1
    rcl al, 1
    mov ah, byte ptr InputRight
    shr ah, 1
    rcl al, 1
    mov ah, byte ptr InputLeft
    shr ah, 1
    rcl al, 1
    or si, si
    jne loc_0F54
    mov ah, byte ptr CurrentLevel
    mov byte ptr ds:DemoStartLevel, ah
    jmp short loc_0F67
loc_0F54:
    cmp byte ptr [si+InputLog-2], al
    jne loc_0F67
    cmp byte ptr [si+InputLog-1], 0FFh
    je loc_0F67
    inc byte ptr [si+InputLog-1]
    jmp short loc_0F75
loc_0F67:
    mov byte ptr [si+InputLog], al
    mov byte ptr [si+InputLogCounts], 0
    add word ptr InputLogCursor, 2
loc_0F75:
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; Reads the whole file named at DS:DX into the heap at NextFreeSegment (one INT 21h read of up to
; FFFEh bytes), closes it and advances NextFreeSegment by bytes/16 + 1. Sets RawLoadInProgress = 1 while it
; runs. In: DS:DX = ASCIIZ name in DATA. Out: AX = segment of the data (the old NextFreeSegment).
; Open failure: ReportOpenError shows the swap message with the name, waits for RETURN (WaitRetryPrompt) and
; retries (RawLoadInProgress = 1 retries this routine). Read failure: fatal read error (ReportReadError), halt.
; Notes: the MOV BX,BX before the close is a no-op.
LoadRawFile:
    mov ax, seg DATA
    mov ds, ax
    mov byte ptr RawLoadInProgress, 1
    mov ax, 3D00h
    int 21h
    jae loc_0F93
    jmp near ptr ReportOpenError
loc_0F93:
    mov dx, word ptr NextFreeSegment
    push dx
    push ds
    mov ds, dx
    mov bx, ax
    mov cx, 0FFFEh
    mov dx, 0
    mov ah, 3Fh
    int 21h
    jb ReportReadError
    mov cl, 4
    shr ax, cl
    inc ax
    pop ds
    add word ptr NextFreeSegment, ax
    mov bx, bx
    mov ah, 3Eh
    int 21h
    pop ax
    mov byte ptr RawLoadInProgress, 0
    ret

; INT 24h handler (vector set in ProgramEntry at ds:90h/92h). Never returns to DOS: sets text
; mode, prints "FATAL: Disk missing !" (DATA:0864h) with INT 21h AH=09h, then halts in HaltWithMessage,
; which prints "PRESS ESC TO RESET & DEBUG." and spins with interrupts on. ESC is handled by
; KeyboardIsr. Other entries reuse the halt: ReportSqzError (DATA:087Ah, squeezed file error), ReportXmsError
; (DATA:0896h, XMS error), ReportReadError (DATA:08C7h, read error), loc_06D5 (DATA:0840h, memory).
; Notes: the program does not restore this vector; DOS normally restores INT 22h-24h from the PSP
; at normal termination (not verified in R1).
CriticalErrorHandler:
    mov ax, 3
    int 10h
    mov ax, seg DATA
    mov ds, ax
    mov byte ptr cs:DosCallActive, 0
    mov ah, 9
    mov dx, 864h
    int 21h
    jmp short HaltWithMessage
; Fatal: prints "FATAL: squeezed file error." then HaltWithMessage. Never returns.
ReportSqzError:
    mov ax, seg DATA
    mov ds, ax
    mov ax, 3
    int 10h
    mov ah, 9
    mov dx, 87Ah
    int 21h
    jmp short HaltWithMessage
; Fatal: prints "FATAL: XMS error, use /X or another XMS driver !" then HaltWithMessage.
ReportXmsError:
    mov ax, 3
    int 10h
    mov ax, seg DATA
    mov ds, ax
    mov ah, 9
    mov dx, 896h
    int 21h
    jmp short HaltWithMessage
; Fatal: prints "FATAL: read error !" (video mode 3 first) then HaltWithMessage. Never returns.
ReportReadError:
    mov ax, 3
    int 10h
    mov ax, seg DATA
    mov ds, ax
    mov ah, 9
    mov dx, 8C7h
    int 21h
    jmp short HaltWithMessage
; Open-failure path of both loaders. Video mode 3, prints "SWAP MESSAGE: Insert the disk with "
; then the file name (DX, ASCIIZ), then WaitRetryPrompt. On RETURN it restores DX/AX/BX/CX and
; re-enters LoadRawFile when RawLoadInProgress = 1, else LoadSqzFile.
; In: DX = file name offset (DATA). AX = DOS error (unused).
; Notes: The NUL after the name is found by scanning up to 90 bytes; the byte after it is
;        temporarily replaced by '$' for the print and restored.
ReportOpenError:
    push ax
    push bx
    push cx
    push dx
    push di
    mov ax, 3
    int 10h
    mov di, dx
    push dx
    mov ah, 9
    mov dx, 8DBh
    int 21h
    push ds
    pop es
    mov cx, 5Ah
    xor ax, ax
    repne scasb
    mov bl, byte ptr [di]
    mov byte ptr [di], 24h
    pop dx
    mov ah, 9
    int 21h
    mov byte ptr [di], bl
    call WaitRetryPrompt
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    cmp byte ptr ds:RawLoadInProgress, 1
    jne loc_104D
    jmp near ptr LoadRawFile
loc_104D:
    jmp short LoadSqzFile
; Prints "PRESS ESC TO RESET & DEBUG." and spins with interrupts enabled. Never returns.
HaltWithMessage:
    mov ah, 9
    mov dx, 8FFh
    int 21h
    mov byte ptr cs:DosCallActive, 0
    sti
loc_105D:
    jmp short loc_105D

; Prints "Press RETURN to continue or ESC to cancel." and waits for the RETURN key.
; In: none. Out: jumps to SetLevelVideoMode when LastScanCode = 1Ch (RETURN make code); SetLevelVideoMode restores
;     the display and RETs to the caller (ReportOpenError), which then retries the load.
; Notes: Only RETURN is accepted; ESC is printed as an option but never tested here.
;        The wait is a busy loop on LastScanCode with interrupts enabled.
WaitRetryPrompt:
    mov byte ptr cs:DosCallActive, 0
    mov ah, 9
    mov dx, 91Dh
    int 21h
    mov byte ptr LastScanCode, 0
loc_1071:
    mov al, byte ptr LastScanCode
    cmp al, 1Ch
    jne loc_1071
    jmp near ptr SetLevelVideoMode

; Opens the SQZ resource named at DS:DX, allocates its decoded size at NextFreeSegment and
; decodes it there. The first 6 bytes pick the codec (all multi-byte header fields little endian):
;   word0 == 4CB4h (bytes B4 4C CD 21 = a DOS "exit" stub): LZSS, 17-byte header; signature
;       9D 89 64 6C at +4; size = ((byte[14] >> 2) << 16) | word[15]; stream at +17.
;   byte1 == 10h: LZW, 4-byte header; size = ((byte0 & 0Fh) << 16) | word[2]; stream at +4.
;   otherwise: Huffman + run lengths; size = word0:word1 (high word first), word[4] = tree
;       bytes, tree at +6, bit stream after it.
; In: DX = ds offset of the ASCIIZ file name. Out: AX = segment of the decoded data (the
;   NextFreeSegment value on entry); NextFreeSegment advanced by size/16 + 1 paragraphs. DS = DATA.
; Notes: the size field only reserves memory; no decoder stops on it (the LZSS and LZW end
;   codes, or end of file for Huffman, end the decode). A decoded block can therefore exceed the
;   reservation by a few bytes; the decoders also use unallocated memory above the block as
;   work area. Errors: open -> ReportOpenError (swap prompt, retry); read -> ReportReadError;
;   bad LZSS signature -> ReportSqzError; heap end >= ConventionalTopSeg -> "Not enough memory".
;   ES is not restored (SqzOutputSegment-relative, or the end of the output).
LoadSqzFile:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov byte ptr cs:DosCallActive, 1
    mov ax, 3D00h
    int 21h
    mov byte ptr cs:DosCallActive, 0
    jae loc_1098
    jmp near ptr ReportOpenError
loc_1098:
    mov word ptr cs:SqzFileHandle, ax
    mov ax, word ptr NextFreeSegment
    mov word ptr cs:SqzOutputSegment, ax
    mov ds, ax
    mov byte ptr cs:DosCallActive, 1
    mov bx, word ptr cs:SqzFileHandle
    mov cx, 6
    mov dx, 41Ah
    mov ah, 3Fh
    int 21h
    jae loc_10BF
    jmp near ptr ReportReadError
loc_10BF:
    dec byte ptr cs:DosCallActive
    mov si, dx
    lodsw
    cmp ax, 4CB4h
    jne loc_10CF
    jmp near ptr LoadLzssStream
loc_10CF:
    cmp ah, 10h
    jne DecodeHuffmanRle
    jmp near ptr LoadLzwStream
; Huffman + RLE path of LoadSqzFile (the header is neither LZSS nor LZW).
; Header: bytes 0-3 = size as LE words, high word first. Bytes 4-5 = tree size (LE).
;         Tree bytes start at file offset 6, then the bit stream (MSB first).
; Out: AX = SqzOutputSegment via HuffmanStreamEnd. Output placement: SqzOutputSegment:0000.
; Notes: The size is not used to stop decoding. Stream blocks of 2800h bytes go to DS:041Ah.
;        A tree longer than 414h bytes is overwritten by the first block read.
DecodeHuffmanRle:
    mov bx, ax
    lodsw
    mov cx, 4
loc_10DD:
    shr bx, 1
    rcr ax, 1
    loop loc_10DD
    inc ax
    mov cx, word ptr [si]
    add ax, word ptr es:[2875h]
    mov word ptr es:[2875h], ax
    cmp word ptr cs:ConventionalTopSeg, ax
    ja loc_10F9
    jmp near ptr loc_06D5
loc_10F9:
    mov ds, ax
    mov ax, word ptr cs:SqzOutputSegment
    mov es, ax
    mov byte ptr cs:DosCallActive, 1
    mov bx, word ptr cs:SqzFileHandle
    mov cx, cx
    mov dx, 6
    mov ah, 3Fh
    int 21h
    jae loc_111A
    jmp near ptr ReportReadError
loc_111A:
    dec byte ptr cs:DosCallActive
    mov dl, 1
    mov word ptr ds:[0], 2
    xor di, di
loc_1129:
; Huffman main loop. An RLE symbol before any output reads ES:[FFFFh]. Window moves happen at
; loc_117C only (DI >= 4000h), so a long run can run past the window before the move.
    xor bx, bx
    call ReadHuffmanSymbol
    or bh, bh
    je loc_1178
    cmp bl, 2
    jb loc_1147
    mov cl, bl
    xor ch, ch
    mov bp, ax
    mov al, byte ptr es:[di-1]
    rep stosb
    mov ax, bp
    jmp short loc_117C
loc_1147:
    or bl, bl
    jne loc_115E
    xor bx, bx
    call ReadHuffmanSymbol
    mov bp, ax
    mov cx, bx
    mov al, byte ptr es:[di-1]
    rep stosb
    mov ax, bp
    jmp short loc_117C
loc_115E:
    xor bx, bx
    call ReadHuffmanSymbol
    mov ch, bl
    xor bx, bx
    call ReadHuffmanSymbol
    mov cl, bl
    mov bp, ax
    mov al, byte ptr es:[di-1]
    rep stosb
    mov ax, bp
    jmp short loc_117C
loc_1178:
    mov byte ptr es:[di], bl
    inc di
loc_117C:
    cmp di, 4000h
    jb loc_1129
    mov bx, es
    add bx, 3FFh
    mov es, bx
    sub di, 3FF0h
    jmp short loc_117C
; Huffman stream block refill: reads up to 2800h bytes to DS:041Ah. DS:0 = bytes left, rounded up
;      to even, reduced by 2 per 16-bit word; zero means the block is used up.
; Out: AX = next stream word (bytes swapped, MSB first), SI = 041Ah + bytes used, DL = 17 (the
;      bit step decrements it to 16 for this word).
; Notes: With an odd byte count the final word includes one byte past the data (stale memory).
;        That is why odd-length streams can emit symbols past the header size.
RefillHuffmanBuffer:
    sub word ptr ds:[0], 2
    jne loc_11CB
    push bx
    push di
    mov byte ptr cs:DosCallActive, 1
    mov bx, word ptr cs:SqzFileHandle
    mov cx, 2800h
    mov dx, 41Ah
    mov ah, 3Fh
    int 21h
    jae loc_11B3
    jmp near ptr ReportReadError
loc_11B3:
    dec byte ptr cs:DosCallActive
    mov word ptr ds:[0], ax
    or ax, ax
    pop di
    pop bx
    je HuffmanStreamEnd
    shr ax, 1
    adc word ptr ds:[0], 0
    mov si, 41Ah
loc_11CB:
    lodsw
    xchg al, ah
    mov dl, 11h

; Reads one Huffman symbol from the tree at DS:0006, consuming bits MSB first.
; In: BX = 0 (tree root); DS = work segment (tree at DS:6, see DecodeHuffmanRle).
; Out: BX = symbol (0..7FFFh). Clobbers AX, DL, CF. The bit buffer is in AX.
; Notes: Node N = two LE words at DS:6+N (bit 0) and DS:8+N (bit 1); a child word is the next node
;        offset; bit 15 set = leaf. Refills 16 bits at a time through RefillHuffmanBuffer.
;        When the stream is exhausted there is no return: HuffmanStreamEnd pops this routine's
;        return address and returns from LoadSqzFile with AX = SqzOutputSegment.
ReadHuffmanSymbol:
    dec dl
    je RefillHuffmanBuffer
    rol ax, 1
    jae loc_11DA
    inc bx
    inc bx
loc_11DA:
    mov bx, word ptr [bx+6]
    or bh, bh
    jns ReadHuffmanSymbol
    and bh, 7Fh
    ret
; End of the Huffman stream (a block read returned 0 bytes). Pops the return address of the
; ReadHuffmanSymbol call (a nonlocal exit), closes the handle and returns from LoadSqzFile.
; Out: AX = SqzOutputSegment.
HuffmanStreamEnd:
    pop ax
    mov byte ptr cs:DosCallActive, 1
    mov bx, word ptr cs:SqzFileHandle
    mov ah, 3Eh
    int 21h
    dec byte ptr cs:DosCallActive
    mov ax, seg DATA
    mov ds, ax
    mov ax, word ptr cs:SqzOutputSegment
    ret
SqzFileHandle label word
; DATA: SQZ loader: file handle (cs:1204) and output segment (cs:1206)
    db 00h, 00h
SqzOutputSegment label word
; DATA: SqzOutputSegment: segment of the SQZ output block being written (code-segment variable)
    db 00h, 00h
; LZW path of LoadSqzFile (header byte 1 == 10h). Seeks to 0, reads the 4-byte header to
; SqzOutputSegment:000Eh, checks (byte1 & F0h) == 10h, sizes the output, and decodes.
; In: SqzFileHandle, SqzOutputSegment. Out: AX = SqzOutputSegment, file closed.
; Notes: The seek result is not checked. Paragraphs = (size >> 4) + 1 with size =
;        ((byte0 & 0Fh) << 16) | word(byte2). Output is not size-checked; END (101h) ends it.
LoadLzwStream:
    xor dx, dx
    xor cx, cx
    mov ax, 4200h
    mov byte ptr cs:DosCallActive, 1
    int 21h
    mov byte ptr cs:DosCallActive, 0
    mov ax, seg DATA
    mov es, ax
    mov ax, word ptr cs:SqzOutputSegment
    mov ds, ax
    mov cx, 4
    mov dx, 0Eh
    mov bx, word ptr cs:SqzFileHandle
    mov ah, 3Fh
    mov byte ptr cs:DosCallActive, 1
    int 21h
    jae loc_1242
    jmp near ptr ReportReadError
loc_1242:
    mov byte ptr cs:DosCallActive, 0
    mov al, byte ptr ds:[0Fh]
    and al, 0F0h
    cmp al, 10h
    je loc_1254
    jmp near ptr LoadLzssStream
loc_1254:
    xor di, di
    mov bx, word ptr ds:[0Eh]
    mov ax, word ptr ds:[10h]
    mov cx, 4
loc_1260:
    shr bx, 1
    rcr ax, 1
    loop loc_1260
    inc ax
    add ax, word ptr es:[2875h]
    mov word ptr es:[2875h], ax
    cmp word ptr cs:ConventionalTopSeg, ax
    ja loc_127A
    jmp near ptr loc_06D5
loc_127A:
    mov ds, ax
    mov ax, word ptr cs:SqzOutputSegment
    mov es, ax
    mov word ptr ds:[0], di
    mov word ptr ds:[2], di
loc_128A:
; LZW restart after CLEAR (100h) and at stream start: resets the dictionary, reads a code.
; A first code of 101h ends the stream with empty output. Otherwise its low byte is emitted.
    call ResetLzwDictionary
    call ReadLzwCode
    cmp ax, 101h
    je loc_12A7
    mov word ptr ds:[5], ax
    mov byte ptr ds:[4], al
    stosb
loc_129C:
    call ReadLzwCode
    cmp ax, 100h
    je loc_128A
    cmp ax, 101h
loc_12A7:
    je loc_131E
    mov word ptr ds:[7], ax
    mov si, 4C10h
    cmp word ptr ds:[0Ch], ax
    ja loc_12BF
    mov dl, byte ptr ds:[4]
    mov byte ptr [si], dl
    inc si
    mov ax, word ptr ds:[5]
loc_12BF:
    or ah, ah
    je loc_12D4
    mov bx, ax
    mov dl, byte ptr [bx+1C10h]
    mov byte ptr [si], dl
    inc si
    shl bx, 1
    mov ax, word ptr [bx+2C10h]
    jmp short loc_12BF
loc_12D4:
    mov byte ptr [si], al
    inc si
    mov byte ptr ds:[4], al
loc_12DA:
    dec si
    mov al, byte ptr [si]
    stosb
    cmp di, 8000h
    jb loc_12EF
    mov ax, es
    add ax, 800h
    mov es, ax
    sub di, 8000h
loc_12EF:
    cmp si, 4C10h
    jne loc_12DA
    mov bx, word ptr ds:[0Ch]
    cmp bx, 1000h
    jae loc_1315
    mov dl, byte ptr ds:[4]
    mov byte ptr [bx+1C10h], dl
    mov dx, word ptr ds:[5]
    shl bx, 1
    mov word ptr [bx+2C10h], dx
    inc word ptr ds:[0Ch]
loc_1315:
; Reached when the next free code is 1000h or more (dictionary full): no entry is added, the
; previous code is still saved, and decoding continues at 12 bits.
    mov ax, word ptr ds:[7]
    mov word ptr ds:[5], ax
    jmp near ptr loc_129C
loc_131E:
    mov byte ptr cs:DosCallActive, 1
    mov bx, word ptr cs:SqzFileHandle
    mov ah, 3Eh
    int 21h
    dec byte ptr cs:DosCallActive
    mov ax, seg DATA
    mov ds, ax
    mov ax, word ptr cs:SqzOutputSegment
    ret

; Resets the LZW state: code width 9, next free code 102h, threshold 200h.
; In: DS = LZW work segment (the paragraph after the output block).
; Out: DS:0Ah = 200h, DS:09h = 9, DS:0Ch = 102h.
ResetLzwDictionary:
    mov word ptr ds:[0Ah], 200h
    mov byte ptr ds:[9], 9
    mov word ptr ds:[0Ch], 102h
    ret

; Reads the next LZW code (9..12 bits, MSB first) and returns it.
; In: DS = LZW work segment: DS:0Ch next free code, DS:0Ah width threshold, DS:09h width.
; Out: AX = code. CF/flags as after the last compare.
; Notes: Width grows by one when next free code == threshold (equality; threshold doubles; no
;        growth past 12 bits). Bit position DS:02h (bit 0 = DS:000Eh); bit limit DS:00h =
;        (bytes read + 2) * 8. On a short limit, the old block's last 2 bytes (DS:1C0Eh) are
;        carried to DS:000Eh and 1C00h bytes are read to DS:0010h. A 0-byte read is not detected.
ReadLzwCode:
    mov ax, word ptr ds:[0Ch]
    cmp word ptr ds:[0Ah], ax
    jne loc_1366
    cmp byte ptr ds:[9], 0Ch
    je loc_1366
    inc byte ptr ds:[9]
    shl word ptr ds:[0Ah], 1
loc_1366:
    mov bx, word ptr ds:[2]
    mov si, bx
    add bl, byte ptr ds:[9]
    adc bh, 0
    cmp word ptr ds:[0], bx
    jae loc_13CD
    mov cx, 1C00h
    mov dx, 10h
    mov bx, 10h
    sub bx, word ptr ds:[0]
    add bx, word ptr ds:[2]
    mov word ptr ds:[2], bx
    mov si, bx
    mov ax, word ptr ds:[1C0Eh]
    mov word ptr ds:[0Eh], ax
    mov bx, word ptr cs:SqzFileHandle
    mov ah, 3Fh
    mov byte ptr cs:DosCallActive, 1
    int 21h
    jae loc_13AA
    jmp near ptr ReportReadError
loc_13AA:
    dec byte ptr cs:DosCallActive
    inc ax
    inc ax
    shl ax, 1
    shl ax, 1
    shl ax, 1
    mov word ptr ds:[0], ax
    push di
    shr di, 1
    shr di, 1
    shr di, 1
    shr di, 1
    mov ax, es
    add ax, di
    mov es, ax
    pop di
    and di, 0Fh
loc_13CD:
    mov cx, si
    shr si, 1
    shr si, 1
    shr si, 1
    and cl, 7
    mov ax, word ptr [si+0Eh]
    xchg al, ah
    xor dh, dh
    shl ax, cl
    mov ch, 10h
    sub ch, cl
    sub ch, byte ptr ds:[9]
    jae loc_13F6
    neg ch
    mov cl, 8
    sub cl, ch
    mov dh, byte ptr [si+10h]
    shr dh, cl
loc_13F6:
    mov bl, byte ptr ds:[9]
    xor bh, bh
    add word ptr ds:[2], bx
    mov cl, 10h
    sub cl, bl
    shr ax, cl
    or al, dh
    ret
XmsBytesLeftLow label word
; DATA: EMS/XMS copy state: dword cs:1409, words 140D/1410/1412, mode byte 140F
    db 00h, 00h
XmsBytesLeftHigh label word
; DATA: XmsBytesLeftHigh: high word of the 32-bit count of resource bytes not yet moved from XMS (code-segment variable)
    db 00h, 00h
EmsNextLogicalPage label word
; DATA: EmsNextLogicalPage: next EMS logical page to map during an EMS-sourced LZSS decode (code-segment variable)
    db 00h, 00h
LzssSourceMode label byte
; DATA: LzssSourceMode: 0 file, 1 conventional memory, 2 EMS, 3 XMS (code-segment variable)
    db 00h
LzssChunkBytes label word
; DATA: LzssChunkBytes: size of the LZSS input window in bytes (code-segment variable)
    db 00h, 00h
LzssRefillThreshold label word
; DATA: LzssRefillThreshold: input offset at which the window is refilled, chunk - 80h (code-segment variable)
    db 00h, 00h
; LZSS path of LoadSqzFile (bytes 0-1 = B4 4C). Seeks to 0 (checked), reads the 17-byte header
; to SqzOutputSegment:0000 (not checked), tests the signature bytes 4..7 (9Dh 89h 64h 6Ch),
; sizes the output, reads the first stream chunk to DS:0000, and enters DecodeLzssStream.
; In: SqzFileHandle. Out: via DecodeLzssStream (AX = SqzOutputSegment, mode 0).
; Notes: Header byte 9 (00/01) is not read by any code here. Paragraphs = ((byte14>>2)<<16 |
;        word(15..16)) >> 4 + 1 (see the report). Chunk = LzssChunkBytes (loc_149D).
LoadLzssStream:
    xor dx, dx
    xor cx, cx
    mov ax, 4200h
    mov byte ptr cs:DosCallActive, 1
    int 21h
    jae loc_1428
    jmp near ptr ReportSqzError
loc_1428:
; The 17-byte header read has no carry test. A failed read is caught only if the signature at
; bytes 4..7 is wrong. Bytes 2..3 and 8..13 are never read.
    dec byte ptr cs:DosCallActive
    mov ax, seg DATA
    mov es, ax
    mov ax, word ptr cs:SqzOutputSegment
    mov ds, ax
    mov cx, 11h
    xor dx, dx
    mov bx, word ptr cs:SqzFileHandle
    mov ah, 3Fh
    inc byte ptr cs:DosCallActive
    int 21h
    dec byte ptr cs:DosCallActive
    cmp word ptr ds:[4], 899Dh
    je loc_145B
loc_1458:
    jmp near ptr ReportSqzError
loc_145B:
    cmp word ptr ds:[6], 6C64h
    jne loc_1458
    mov dl, byte ptr ds:[0Eh]
    mov ax, word ptr ds:[0Fh]
    mov cx, 4
    shr dl, 1
    shr dl, 1
loc_1471:
    shr dl, 1
    rcr ax, 1
    loop loc_1471
    inc ax
    add ax, word ptr es:[2875h]
    mov word ptr es:[2875h], ax
    mov ds, ax
    mov dx, 0F000h
    sub ax, word ptr cs:ConventionalTopSeg
    jb loc_1490
    jmp near ptr loc_06D5
loc_1490:
    neg ax
    cmp ax, 0F00h
    jae loc_149D
    mov cl, 4
    shl ax, cl
    mov dx, ax
loc_149D:
; LzssChunkBytes = min(0F000h, (cs:0006 - end) * 16); LzssRefillThreshold = chunk - 80h, which
; wraps unsigned when the chunk is under 80h (no refills then; not reachable with shipped data).
    mov word ptr cs:LzssChunkBytes, dx
    add dx, 0
    sub dx, 80h
    mov word ptr cs:LzssRefillThreshold, dx
    mov es, word ptr cs:SqzOutputSegment
    xor di, di
    mov si, 0
    inc byte ptr cs:DosCallActive
    mov bx, word ptr cs:SqzFileHandle
    mov cx, word ptr cs:LzssChunkBytes
    mov dx, 0
    mov ah, 3Fh
    int 21h
    jae loc_14D3
    jmp near ptr ReportSqzError
loc_14D3:
    dec byte ptr cs:DosCallActive

; LZSS core: decodes the bit stream at DS:SI into ES:DI until the end marker.
; In: DS:SI = stream start (SI = 0 for the file path, 11h for memory and XMS sources, the EMS
;     page offset + 11h for EMS), ES:DI = output (DI = 0), LzssSourceMode = 0..3 (section 4).
; Out: mode 0: handle closed, AX = SqzOutputSegment, DS = DATA. Modes 1..3: AX = DATA segment,
;      DS = DATA, nothing closed.
; Notes: No output size check; the end marker (short match, distance byte FFh) stops it. Copies
;        read ES:[(DI + distance) & 0FFFFh]. Callers: 04D2 (mode 1), 0533 (mode 2), 068B (mode 3).
DecodeLzssStream:
    mov dl, 10h
    lodsw
    xchg bp, ax
    xor cx, cx
    jmp short loc_14EF
loc_14E0:
    call LzssNextBitWord
    jmp short loc_14F5
loc_14E5:
    call LzssNextBitWord
    jmp short loc_1500
loc_14EA:
    call LzssNextBitWord
    jmp short loc_150C
loc_14EF:
    shr bp, 1
    dec dl
    je loc_14E0
loc_14F5:
    jae loc_14FA
    movsb
    jmp short loc_14EF
loc_14FA:
    shr bp, 1
    dec dl
    je loc_14E5
loc_1500:
    lodsb
    mov ah, 0FFh
    xchg bx, ax
    jb loc_154D
    shr bp, 1
    dec dl
    je loc_14EA
loc_150C:
    jb loc_151C
    cmp bl, bh
    je loc_152C
loc_1512:
    mov cl, 2
loc_1514:
    mov al, byte ptr es:[bx+di]
    stosb
    loop loc_1514
    jmp short loc_14EF
loc_151C:
    mov cl, 3
loc_151E:
    shr bp, 1
    dec dl
    je loc_1548
loc_1524:
    rcl bh, 1
    loop loc_151E
    dec bh
    jmp short loc_1512
loc_152C:
    jmp near ptr loc_15D7
loc_152F:
    call LzssNextBitWord
    jmp short loc_1553
loc_1534:
    call LzssNextBitWord
    jmp short loc_155B
loc_1539:
    call LzssNextBitWord
    jmp short loc_1567
loc_153E:
    call LzssNextBitWord
    jmp short loc_156F
loc_1543:
    call LzssNextBitWord
    jmp short loc_1583
loc_1548:
    call LzssNextBitWord
    jmp short loc_1524
loc_154D:
    shr bp, 1
    dec dl
    je loc_152F
loc_1553:
    rcl bh, 1
    shr bp, 1
    dec dl
    je loc_1534
loc_155B:
    jb loc_1577
    mov dh, 2
    mov cl, 3
loc_1561:
    shr bp, 1
    dec dl
    je loc_1539
loc_1567:
    jb loc_1575
    shr bp, 1
    dec dl
    je loc_153E
loc_156F:
    rcl bh, 1
    add dh, dh
    loop loc_1561
loc_1575:
    sub bh, dh
loc_1577:
    mov dh, 2
    mov cl, 4
loc_157B:
    inc dh
    shr bp, 1
    dec dl
    je loc_1543
loc_1583:
    jb loc_159A
    loop loc_157B
    shr bp, 1
    dec dl
    je loc_15C3
loc_158D:
    jae loc_159F
    inc dh
    shr bp, 1
    dec dl
    je loc_15C8
loc_1597:
    adc dh, 0
loc_159A:
    mov cl, dh
    jmp near ptr loc_1514
loc_159F:
    shr bp, 1
    dec dl
    je loc_15CD
loc_15A5:
    jb loc_15BA
    mov cl, 3
    mov dh, 0
loc_15AB:
    shr bp, 1
    dec dl
    je loc_15D2
loc_15B1:
    rcl dh, 1
    loop loc_15AB
    add dh, 9
    jmp short loc_159A
loc_15BA:
    lodsb
    mov cl, al
    add cx, 11h
    jmp near ptr loc_1514
loc_15C3:
    call LzssNextBitWord
    jmp short loc_158D
loc_15C8:
    call LzssNextBitWord
    jmp short loc_1597
loc_15CD:
    call LzssNextBitWord
    jmp short loc_15A5
loc_15D2:
    call LzssNextBitWord
    jmp short loc_15B1
loc_15D7:
; LZSS exit. Mode 0 closes the handle (loc_15E5) and returns SqzOutputSegment. Modes 1..3 return
; with AX = DATA's segment and do not close the handle (none of their own is open).
    cmp byte ptr cs:LzssSourceMode, 0
    je loc_15E5
    mov ax, seg DATA
    mov ds, ax
    ret
loc_15E5:
    mov byte ptr cs:DosCallActive, 1
    mov bx, word ptr cs:SqzFileHandle
    mov ah, 3Eh
    int 21h
    dec byte ptr cs:DosCallActive
    mov ax, seg DATA
    mov ds, ax
    mov ax, word ptr cs:SqzOutputSegment
    ret
loc_1603:
    cmp di, 0F000h
    jb loc_1614
    sub di, 8000h
    mov ax, es
    add ax, 800h
    mov es, ax
loc_1614:
    cmp si, word ptr cs:LzssRefillThreshold
    ja RefillXmsChunk
    lodsw
    xchg bp, ax
    shr dl, 1
    mov dl, 10h
    ret
; Mode-3 input refill from extended memory. Rewinds XmsSourceOffset by the unread bytes
; (LzssChunkBytes - SI), adds them back to XmsBytesLeft, then moves min(XmsBytesLeft, chunk)
; bytes with XmsDriverEntry AH=0Bh (EMB at DATA:0B21h) into DS:0000.
; Notes: Result AX != 1 -> ReportXmsError. XmsBytesLeft is a 32-bit count of unmoved bytes.
RefillXmsChunk:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov ax, word ptr cs:LzssChunkBytes
    sub si, ax
    neg si
    mov dx, seg DATA
    mov ds, dx
    sub word ptr XmsSourceOffsetLow, si
    sbb word ptr XmsSourceOffsetHigh, 0
    add word ptr cs:XmsBytesLeftLow, si
    adc word ptr cs:XmsBytesLeftHigh, 0
    cmp word ptr cs:XmsBytesLeftHigh, 0
    jne loc_165F
    cmp word ptr cs:XmsBytesLeftLow, ax
    jae loc_165F
    mov ax, word ptr cs:XmsBytesLeftLow
loc_165F:
    sub word ptr cs:XmsBytesLeftLow, ax
    sbb word ptr cs:XmsBytesLeftHigh, 0
    mov word ptr XmsMoveLength, ax
    mov si, 0B21h
    mov ah, 0Bh
    inc byte ptr cs:DosCallActive
    call dword ptr XmsDriverEntry
    cmp ax, 1
    je loc_1683
    jmp near ptr ReportXmsError
loc_1683:
    dec byte ptr cs:DosCallActive
    mov ax, word ptr XmsMoveLength
    add word ptr XmsSourceOffsetLow, ax
    adc word ptr XmsSourceOffsetHigh, 0
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    mov si, 0
    jmp near ptr loc_1735
loc_16A3:
    cmp di, 0F000h
    jb loc_16BE
    sub di, 8000h
    mov ax, es
    add ax, 800h
    mov es, ax
    cmp ax, word ptr cs:ConventionalTopSeg
    jb loc_16BE
    jmp near ptr loc_06D5
loc_16BE:
    cmp si, 7F80h
    jae RemapEmsPair
    lodsw
    xchg bp, ax
    shr dl, 1
    mov dl, 10h
    ret
; Mode-2 input refill: maps the next EMS logical page pair (EmsNextLogicalPage, +1) to physical
; pages 0 and 1 with INT 67h AH=44h and EmsHandle, then SI -= 4000h.
; Notes: No status check on the INT 67h calls.
RemapEmsPair:
    push ax
    push bx
    push cx
    push dx
    push ds
    mov ax, seg DATA
    mov ds, ax
    mov dx, word ptr EmsHandle
    mov bx, word ptr cs:EmsNextLogicalPage
    inc word ptr cs:EmsNextLogicalPage
    mov ax, 4400h
    int 67h
    inc bx
    mov ax, 4401h
    int 67h
    sub si, 4000h
    pop ds
    pop dx
    pop cx
    pop bx
    pop ax
    jmp short loc_1735

; Dead fragment: a copy of the LZSS bit step that would fall into LzssNextBitWord. Reached by no
; instruction (it follows an unconditional jump). Kept for the byte image.
UnusedLzssBitStep:
    shr bp, 1
    dec dl
    je LzssNextBitWord
    ret

; Advances the LZSS bit reader by one 16-bit word and refreshes the window for the source mode.
; In: CF = the bit just taken from BP (carried through the refill); DL = 0.
; Out: BP = next word, DL = 16, CF = that carried bit, SI += 2 (or reset by a refill).
; Modes: 1 plain fetch. 2 (EMS): if DI >= F000h shift ES (fatal if ES >= cs:0006); if
;        SI >= 7F80h RemapEmsPair. 3 (XMS): if DI >= F000h shift ES; if SI > threshold
;        RefillXmsChunk. 0 (file): if SI >= threshold RefillFileChunk (no DI test that time);
;        else if DI >= C000h shift ES.
; Notes: Window tests run once per word, not per byte: a word's worth of output can pass the
;        threshold (at most a few hundred bytes).
LzssNextBitWord:
    rcl dl, 1
    cmp byte ptr cs:LzssSourceMode, 1
    je loc_1735
    cmp byte ptr cs:LzssSourceMode, 2
    je loc_16A3
    cmp byte ptr cs:LzssSourceMode, 3
    jne loc_171D
    jmp near ptr loc_1603
loc_171D:
    cmp si, word ptr cs:LzssRefillThreshold
    jae RefillFileChunk
    cmp di, 0C000h
    jb loc_1735
    sub di, 8000h
    mov ax, es
    add ax, 800h
    mov es, ax
loc_1735:
    lodsw
    xchg bp, ax
    shr dl, 1
    mov dl, 10h
    ret
; Mode-0 input refill: moves the unread tail (DS:SI..LzssChunkBytes) to DS:0000 and reads SI
; bytes from the file after it; SI = 0. Read failure -> ReportSqzError.
; Notes: A short read near EOF is not detected; the buffer tail then holds stale bytes.
RefillFileChunk:
    push bx
    push cx
    push dx
    push di
    mov cx, word ptr cs:LzssRefillThreshold
    add cx, 80h
    sub cx, si
    mov di, 0
    mov ax, word ptr cs:LzssChunkBytes
    sub ax, cx
    push es
    push ds
    pop es
    rep movsb
    pop es
    mov dx, di
    mov bx, word ptr cs:SqzFileHandle
    mov cx, ax
    mov ah, 3Fh
    inc byte ptr cs:DosCallActive
    int 21h
    dec byte ptr cs:DosCallActive
    jae loc_1776
    jmp near ptr ReportSqzError
loc_1776:
    mov si, 0
    pop di
    pop dx
    pop cx
    pop bx
    jmp short loc_1735

; Exchanges IVT 08h and 09h (es:0020h..0027h) with the four words at cs:Int08SwapSlot. The first
; call installs SpeakerTimerIsr (08h) and KeyboardIsr (09h) and leaves the BIOS vectors in the
; slot; the second call (quit path in KeyboardIsr) restores the BIOS vectors. Also stores the
; INT 03h segment in SavedInt03Segment and clears KeyDownTable (128 bytes at DATA:27F4h).
; In/Out: none. Interrupts are off during the exchange; flags are restored; DS and ES preserved.
SwapInt08Int09Vectors:
    push ax
    push cx
    push di
    push si
    push ds
    push es
    mov ax, seg DATA
    mov ds, ax
    xor ax, ax
    mov es, ax
    mov ax, word ptr es:[0Eh]
    mov word ptr SavedInt03Segment, ax
    mov si, 27Ah
    mov di, 20h
    mov cx, 4
    pushf
    cli
    cld
loc_17A1:
    mov ax, word ptr es:[di]
    xchg word ptr cs:[si], ax
    stosw
    inc si
    inc si
    loop loc_17A1
    push ds
    pop es
    mov di, 27F4h
    xor ax, ax
    mov cx, 40h
    rep stosw
    popf
    pop es
    pop ds
    pop si
    pop di
    pop cx
    pop ax
    ret
; Slow tick (every 4th timer tick: 18.2 Hz with divisor 4000h, 16.4 Hz in the AdLib
; configuration): SlowTickCount:SlowTickCountHigh += 1 (32-bit), always. Then, with no DOS call
; active (DosCallActive = 0), the BIOS timer duties: 0040:0040 floppy-motor countdown (motors
; off via 3F2h at 0), 0040:006C day counter with the midnight wrap at 1800B0h (0040:0070 = 1),
; EOI, IRET. With a DOS call active it chains to the BIOS INT 08h vector in Int08SwapSlot
; instead, which performs those duties. The game itself never reads the BIOS counter.
loc_17C0:
    push ax
    push ds
    push di
    push dx
    mov ax, seg DATA
    mov ds, ax
    add word ptr SlowTickCount, 1
    adc word ptr SlowTickCountHigh, 0
    cmp byte ptr ds:DosCallActive, 0
    jne loc_181A
    mov ax, 40h
    mov ds, ax
    dec byte ptr ds:[40h]
    jne loc_17F0
    and byte ptr ds:[3Fh], 0F0h
    mov al, 0Ch
    mov dx, 3F2h
    out dx, al
loc_17F0:
    mov di, 6Ch
    inc word ptr [di]
    jne loc_17FA
    inc word ptr [di+2]
loc_17FA:
    cmp word ptr [di+2], 18h
    jne loc_1811
    cmp word ptr [di], 0B0h
    jne loc_1811
    xor ax, ax
    mov word ptr [di], ax
    mov word ptr [di+2], ax
    inc ax
    mov word ptr [di+4], ax
loc_1811:
    mov al, 20h
    out 20h, al
    pop dx
    pop di
    pop ds
    pop ax
    iret
loc_181A:
    pop dx
    pop di
    pop ds
    pop ax
    jmp dword ptr cs:Int08SwapSlot

; INT 09h handler (installed by SwapInt08Int09Vectors). Every byte read from port 60h is
; stored in LastScanCode and, after the F3/ESC handling, sets KeyDownTable[byte & 7Fh] to FFh
; when bit 7 is clear (make) and to 00h when it is set (break). Prefix and status bytes are not
; filtered: E0h clears entry 60h, E1h clears 61h, FAh (ACK) clears 7Ah; an E0-prefixed key
; (grey arrows, keypad Enter, right Ctrl/Alt) therefore shares the entry of its unprefixed key.
; Typematic repeats are more make codes (F3, ESC and the screens that read LastScanCode see each).
; F3 make (3Dh): SoundState bit 0 (sound on) toggles; with a Sound Blaster, turning on calls
; StartSbBlock; without SB or AdLib the speaker gate (port 61h bits 0-1) follows the bit.
; ESC make (01h) with DosCallActive = 0: the quit, never returning: stop SB DMA (waits for the
; block to end), restore the SB IRQ vector, free EMS (3 tries) and XMS, text mode, print
; "100% MACHINE LANGUAGE by ERIC ZMIRO 1992" (DATA:094Ah), a short wait on PIT ch0, text
; mode again (clears it), restore INT 08h/09h, speaker off, zero cs:0000..1937h and 350 KB from
; cs:1976h up, unmask the PIC, INT 21h AH=4Ch (exit code 0) from interrupt context. During a DOS
; call ESC is only recorded in the table (not queued).
; Notes: the code after that INT 21h (out 64h,0FEh and a far jump to F000:FFF0) is unreachable.
KeyboardIsr:
    push ds
    push bx
    push ax
    cld
    mov ax, seg DATA
    mov ds, ax
    in al, 60h
    mov bl, al
    in al, 61h
    mov ah, al
    or al, 80h
    out 61h, al
    mov al, ah
    out 61h, al
    mov byte ptr LastScanCode, bl
    cmp bl, 1
    jne loc_184B
    cmp byte ptr cs:DosCallActive, 0
loc_184B:
    je loc_1850
    jmp near ptr loc_1976
loc_1850:
    inc byte ptr DosCallActive
    cmp byte ptr cs:SbDetected, 0
    je loc_18B3
    mov al, byte ptr cs:SoundState
    and al, 3
    cmp al, 3
    jne loc_1885
    mov byte ptr cs:SoundState, 0
    mov cl, byte ptr SbIrqLine
    mov al, 0FEh
    rol al, cl
    out 21h, al
    mov al, 20h
    out 20h, al
    mov al, byte ptr SbIrqCount
    sti
loc_187E:
    cmp byte ptr SbIrqCount, al
    je loc_187E
    cli
loc_1885:
    mov bl, byte ptr SbIrqLine
    add bl, 8
    xor bh, bh
    shl bx, 1
    shl bx, 1
    xor ax, ax
    mov es, ax
    mov ax, word ptr SbSavedIrqOffset
    mov word ptr es:[bx], ax
    mov ax, word ptr SbSavedIrqSegment
    mov word ptr es:[bx+2], ax
    mov dx, word ptr cs:SbWritePort
    mov cx, 0FFFFh
loc_18AB:
    in al, dx
    test al, 80h
    loopne loc_18AB
    mov al, 0D3h
    out dx, al
loc_18B3:
    mov ax, seg DATA
    mov ds, ax
    mov dx, word ptr EmsHandle
    cmp dx, 55AAh
    je loc_18D0
    mov bp, 3
loc_18C5:
    mov ah, 45h
    int 67h
    or ah, ah
    je loc_18D0
    dec bp
    jne loc_18C5
loc_18D0:
    mov dx, word ptr XmsHandle
    cmp dx, 55AAh
    je loc_18EA
    mov ah, 0Ah
    inc byte ptr cs:DosCallActive
    call dword ptr XmsDriverEntry
    dec byte ptr cs:DosCallActive
loc_18EA:
    mov ax, 3
    int 10h
    mov si, 94Ah
    mov cx, 1
    mov ah, 0Eh
    mov bx, 3
loc_18FA:
    lodsb
    or al, al
    je loc_1903
    int 10h
    jmp short loc_18FA
loc_1903:
    xor al, al
    out 40h, al
    out 40h, al
    mov dx, 40h
loc_190C:
    in al, dx
    mov ah, al
    in al, dx
    xchg al, ah
    cmp ax, 0F000h
    jb loc_190C
loc_1917:
    in al, dx
    mov ah, al
    in al, dx
    xchg al, ah
    cmp ax, 6000h
    ja loc_1917
    mov ax, 3
    int 10h
    call SwapInt08Int09Vectors
    mov al, 0Ah
    out 42h, al
    xor al, al
    out 42h, al
    in al, 61h
    and al, 0FCh
    out 61h, al
    mov ax, cs
    mov es, ax
    mov cx, 1938h
    xor di, di
    rep stosb
    mov di, 1976h
    mov dx, 15Eh
loc_1949:
    mov cx, 400h
    rep stosb
    sub di, 400h
    add ax, 40h
    mov es, ax
    dec dx
    jne loc_1949
    mov al, 0
    out 21h, al
    mov al, 20h
    out 20h, al
    xor al, al
    out 40h, al
    out 40h, al
    mov ax, 4C00h
    int 21h
    mov al, 0FEh
    out 64h, al
    db 0EAh, 0F0h, 0FFh, 00h, 0F0h ; ENCODED: ljmp 0xf000:0xfff0
loc_1976:
    cmp bl, 3Dh
    jne loc_19B0
    xor byte ptr cs:SoundState, 1
    cmp byte ptr cs:SbDetected, 1
    je loc_19A3
    cmp byte ptr cs:AdLibEnabled, 1
    je loc_19B0
    in al, 61h
    and al, 0FCh
    test byte ptr cs:SoundState, 1
    je loc_199F
    or al, 3
loc_199F:
    out 61h, al
    jmp short loc_19B0
loc_19A3:
    test byte ptr cs:SoundState, 1
    je loc_19B0
    call StartSbBlock
    jmp short loc_19B0
loc_19B0:
    and bl, 7Fh
    xor bh, bh
    mov al, byte ptr LastScanCode
    cbw
    not ah
    mov byte ptr [bx+KeyDownTable], ah
    mov al, 20h
    out 20h, al
    pop ax
    pop bx
    pop ds
    iret

; Unused: no caller. Copy-protection check for the original floppy: tests the first byte of the INT 03h
; handler against 0CDh (debugger test), probes disk sectors through UnusedProtectionDiskProbe and on
; failure shows the "run with the original disk" text (DATA:2387h) or resets the machine
; (out 64h,0FEh; far jump F000:FFF0). It erases itself with UnusedWipeProtectionCode.
; It patches its own code: the INT 03h vector is stored into the operand of the far call at
; cs:1AFAh (UnusedProtectionDiskIo). Nothing in the shipped game reaches it; no gameplay effect.
UnusedProtectionCheck:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    cli
    in al, 21h
    push ax
    mov al, 3
    out 21h, al
    xor ax, ax
    mov ds, ax
    les di, dword ptr ds:[0Ch]
    cmp byte ptr es:[di], 0CDh
    je loc_1A16
    mov word ptr ds:[4], 0FFF0h
    mov word ptr ds:[6], 0F000h
    mov ax, word ptr ds:[0Ch]
    mov dx, word ptr ds:[0Eh]
    mov bx, ax
    shr bx, 1
    shr bx, 1
    shr bx, 1
    shr bx, 1
    add bx, dx
    cmp bx, 0C000h
    jb loc_1A16
    mov word ptr cs:[1AFBh], ax
    mov word ptr cs:[1AFDh], dx
    jmp short loc_1A1F
loc_1A16:
    mov al, 0FEh
    out 64h, al
    db 0EAh, 0F0h, 0FFh, 00h, 0F0h ; ENCODED: ljmp 0xf000:0xfff0
loc_1A1F:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov byte ptr ProtectionDrive, 0
    call UnusedProtectionDiskProbe
    jae loc_1A95
    call UnusedProtectionDiskProbe
    jae loc_1A95
    xor byte ptr ProtectionDrive, 1
    call UnusedProtectionDiskProbe
    jae loc_1A95
    call UnusedProtectionDiskProbe
    jae loc_1A95
    mov ax, seg DATA
    mov ds, ax
    push cs
    pop es
    mov word ptr NextFreeSegment, 0
    mov di, 26FAh
    mov cx, 800h
    rep stosb
    call UnusedWipeProtectionCode
    xor ax, ax
    mov es, ax
    mov word ptr es:[0Ch], 0FFF0h
    mov word ptr es:[0Eh], 0F000h
    xor al, al
    out 21h, al
    mov ax, 3
    int 10h
    mov dx, 2387h
    mov ah, 9
    int 21h
    mov ah, 0Eh
    mov al, byte ptr ProtectionBestStage
    add al, 30h
    int 10h
    mov al, 2Dh
    int 10h
    mov dx, word ptr ProtectionBestDetail
    call UnusedPrintHexWord
    jmp near ptr HaltWithMessage
loc_1A95:
    call UnusedWipeProtectionCode
    cmp byte ptr ds:ProtectionMediaFlag, 1
    je loc_1AAC
    mov ah, 19h
    int 21h
    cmp al, 3
    jb loc_1AAC
    mov byte ptr ProtectionMediaFlag, 1
loc_1AAC:
    pop ax
    and al, 0FCh
    out 21h, al
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; Unused: reached only from UnusedProtectionDiskProbe. For AH = 02h it calls through the far
; pointer at cs:1AFBh with PUSHF (the INT 13h-shaped call; the slot is the INT 03h vector per
; UnusedProtectionCheck, so the intended target is unclear). Other AH values use the placeholder
; far call at cs:1AF9h (encoded as lcall 0:0). In: INT 13h registers. Out: AX stored at DATA:27CFh.
UnusedProtectionDiskIo:
    cmp ah, 2
    jne loc_1AF9
    push ax
    mov ax, es
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
    add ax, bx
    add ax, 200h
    jae loc_1AF8
    pop ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push bx
    mov bx, 25CEh
    pushf
    call dword ptr cs:[1AFBh]
    mov word ptr ds:[27CFh], ax
    mov si, bx
    pop di
    cld
    push es
    pop ds
    mov cx, 100h
    rep movsb
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    ret
loc_1AF8:
    pop ax
loc_1AF9:
    pushf
    db 9Ah, 00h, 00h, 00h, 00h ; ENCODED: lcall 0, 0
    mov word ptr ds:[27CFh], ax
    ret

; Unused: reached only from UnusedProtectionCheck. Reads sectors through UnusedProtectionDiskIo
; at several cylinder/head positions, checks the words 4C42h and 3255h in the read buffer
; (DATA:23CEh, 23D0h) and records the outcome in ProtectionProbeStage, ProtectionBestStage and ProtectionBestDetail.
; Out: CF=0 when the signature matches, else CF=1. Clobbers AX, BX, CX, DX, DI.
UnusedProtectionDiskProbe:
    mov dl, byte ptr ProtectionDrive
    xor ah, ah
    call UnusedProtectionDiskIo
    mov ax, 201h
    mov bx, 23CEh
    mov cx, 2
    mov dl, byte ptr ProtectionDrive
    mov dh, 0
    mov byte ptr ProtectionProbeStage, 1
    call UnusedProtectionDiskIo
    jb loc_1B82
    mov byte ptr ProtectionMediaFlag, 0
    mov ax, 2701h
    cmp byte ptr [bx], 0F9h
    jne loc_1B3A
    mov byte ptr ProtectionMediaFlag, 1
    mov ax, 4F00h
loc_1B3A:
    mov byte ptr ProtectionCylinder, ah
    mov byte ptr ProtectionHead, al
    mov byte ptr ProtectionProbeStage, 2
    mov cl, 1
loc_1B48:
    mov ax, 201h
    mov bx, 23CEh
    mov ch, byte ptr ProtectionCylinder
    mov dh, byte ptr ProtectionHead
    call UnusedProtectionDiskIo
    jb loc_1B82
    inc cl
    cmp cl, 0Ah
    jbe loc_1B48
    mov ax, 201h
    mov cl, 0F7h
    mov dl, byte ptr ProtectionDrive
    call UnusedProtectionDiskIo
    mov byte ptr ProtectionProbeStage, 3
    jae loc_1B82
    mov byte ptr ProtectionProbeStage, 4
    mov word ptr ProtectionProbeDetail, ax
    cmp ah, 10h
    je loc_1B96
loc_1B82:
    mov al, byte ptr ProtectionProbeStage
    cmp byte ptr ProtectionBestStage, al
    jae loc_1B94
    mov byte ptr ProtectionBestStage, al
    mov ax, word ptr ProtectionProbeDetail
    mov word ptr ProtectionBestDetail, ax
loc_1B94:
    stc
    ret
loc_1B96:
    mov byte ptr ProtectionProbeStage, 5
    mov ax, word ptr ProtectionSigWord0
    mov word ptr ProtectionProbeDetail, ax
    cmp ax, 4C42h
    jne loc_1B82
    mov byte ptr ProtectionProbeStage, 6
    mov ax, word ptr ProtectionSigWord1
    mov word ptr ProtectionProbeDetail, ax
    cmp ax, 3255h
    jne loc_1B82
    mov byte ptr ProtectionProbeStage, 9
    mov di, 25CDh
    mov al, byte ptr [di]
    xor bx, bx
loc_1BC2:
    dec bx
    cmp byte ptr [bx+di], al
    je loc_1BC2
    not bx
    mov word ptr ProtectionProbeDetail, bx
    cmp bx, 0A8h
    jb loc_1B82
    clc
    ret

; Unused: reached only from UnusedProtectionCheck. Prints DX as four hex digits through INT 10h
; teletype output. In: DX. Out: none.
UnusedPrintHexWord:
    mov cx, 4
loc_1BD8:
    xor al, al
    shl dx, 1
    rcl al, 1
    shl dx, 1
    rcl al, 1
    shl dx, 1
    rcl al, 1
    shl dx, 1
    rcl al, 1
    cmp al, 9
    jbe loc_1BF0
    add al, 7
loc_1BF0:
    add al, 30h
    mov ah, 0Eh
    int 10h
    loop loc_1BD8
    ret

; Unused: reached only from the protection routines. Zeroes the code bytes from cs:19C7h up to
; the return address on the stack (the caller's offset), so the protection code erases itself.
; In: return offset at [SP]. Out: none. Clobbers BP.
UnusedWipeProtectionCode:
    mov bp, sp
    mov ax, word ptr [bp]
    mov bp, 19C7h
loc_1C01:
    mov byte ptr cs:[bp], 0
    inc bp
    cmp bp, ax
    jne loc_1C01
    ret

; Sets CpuClass: 0 = 8086/8088 (shift count not masked), 2 = 80186/80286 (count masked, 386 opcode
; faults), 3 = 80386 or later. Hooks INT 06h (IVT 0018h) to CpuProbeInt06Handler and restores it.
; In: none. Out: CpuClass; DX = 02C5h (left over). Interrupts are disabled and re-enabled (STI).
ProbeCpuClass:
    cli
    push ds
    push es
    mov ax, seg DATA
    mov ds, ax
    xor ax, ax
    mov es, ax
    push word ptr es:[18h]
    push word ptr es:[1Ah]
    mov word ptr es:[18h], 1C4Bh
    mov word ptr es:[1Ah], cs
    mov al, 1
    mov cl, 20h
    shl al, cl
    cmp al, 1
    je loc_1C40
    mov byte ptr cs:CpuClass, 0
    jmp short loc_1C54
loc_1C40:
    P386
    xor eax, eax
    P8086
    mov byte ptr cs:CpuClass, 3
    jmp short loc_1C54

; INT 06h (invalid opcode) handler while ProbeCpuClass runs: sets CpuClass = 2, discards the
; three-word fault frame (ADD SP,6) and falls into ProbeCpuClass's restore code (loc_1C54).
CpuProbeInt06Handler:
    mov byte ptr cs:CpuClass, 2
    add sp, 6
loc_1C54:
    mov dx, 2C5h
    pop word ptr es:[1Ah]
    pop word ptr es:[18h]
    sti
    pop es
    pop ds
    ret

; The gameplay frame limiter (only caller: PresentFrame). Spins until TimerTickCount is 3 or
; more ticks away from LastFrameTick, then stores the counter in LastFrameTick.
; In: LastFrameTick. Out: LastFrameTick = TimerTickCount (second read); FrameKeptPace = 1 when the
;   advance was exactly 3, else 0.
; Notes: the deadline counts tick edges. Work that ends after the 3rd but before the 4th edge
;   still advances LastFrameTick by exactly 3, so the 3-tick grid is kept; an advance >= 4
;   moves the grid to the current tick and the lost ticks are never caught up (no frame skip,
;   no extra simulation step). The advance is |LastFrameTick - TimerTickCount| in 16 bits
;   (neg folds the sign), so only gaps within +-2 of a multiple of 65536 ticks wait again.
;   quirk: an interrupt between the compare and the store slips the grid by one tick while
;   FrameKeptPace says 1. No timeout.
WaitSoundTicks:
    mov ax, seg DATA
    mov ds, ax
    mov byte ptr FrameKeptPace, 0
loc_1C6F:
    mov ax, word ptr LastFrameTick
    sub ax, word ptr cs:TimerTickCount
    jns loc_1C7B
    neg ax
loc_1C7B:
    cmp ax, 3
    jb loc_1C6F
    ja loc_1C86
    inc byte ptr FrameKeptPace
loc_1C86:
    mov ax, word ptr cs:TimerTickCount
    mov word ptr LastFrameTick, ax
    ret

; Writes AL to the DSP write port (SbWritePort), busy-waiting while bit 7 is set.
; In: AL = byte. Out: none. Preserves all registers.
; Notes: no timeout. Used after DetectSoundBlaster succeeded (SbIrqHandler, StartSbBlock).
DspWriteWait:
    push ax
    push dx
    mov ah, al
    mov dx, word ptr cs:SbWritePort
loc_1C97:
    in al, dx
    test al, 80h
    jne loc_1C97
    mov al, ah
    out dx, al
    pop dx
    pop ax
    ret

; Writes AL to the DSP with a bounded wait: 10 rounds of up to 65535 polls of bit 7
; of SbWritePort.
; In: AL = byte. Out: CF=0 written; CF=1 on timeout. Preserves AX, BX, CX, DX.
; Notes: on timeout the routine unhooks the probe ISRs if hooked (ToggleIrqProbeHooks),
;        restores the PIC mask from PicMaskSaved, sets text mode 03h, prints the message at
;        ds:0973h ("Sound Blaster does not work correctly."), then calls WaitRetryPrompt (message at
;        91Dh, waits for scan code 1Ch, then jumps to SetLevelVideoMode). CF=1 is therefore not a
;        clean failure return.
DspWriteChecked:
    push ax
    push dx
    push cx
    push bx
    mov ah, al
    mov dx, word ptr cs:SbWritePort
    mov bx, 0Ah
loc_1CB0:
    mov cx, 0FFFFh
loc_1CB3:
    in al, dx
    test al, 80h
    loopne loc_1CB3
    jcxz loc_1CC3
    mov al, ah
    out dx, al
    pop bx
    pop cx
    pop dx
    pop ax
    clc
    ret
loc_1CC3:
    dec bx
    jne loc_1CB0
    cmp byte ptr cs:IrqProbeHooked, 0
    je loc_1CD1
    call ToggleIrqProbeHooks
loc_1CD1:
    mov al, byte ptr PicMaskSaved
    out 21h, al
    mov ax, 3
    int 10h
    mov ah, 9
    mov dx, 973h
    int 21h
    call WaitRetryPrompt
    pop bx
    pop cx
    pop dx
    pop ax
    stc
    ret

; OPL2 (AdLib) register write: AL = register, AH = value. Writes address port 388h, then
; data port 389h, with a busy-wait after each. Loop counts depend on the CPU class byte
; cs:[5] (set by the CPU probe):
;   cs:[5] < 3 (8086/286): 5 loops after the address write, 35 after the data write.
;   cs:[5] >= 3 (386+):    40 loops after the address write, 280 after the data write.
; In: AL, AH. Out: none. Preserves all registers (flags changed).
; Notes: the OPL needs about 3.3 us after an address and 23 us after data; a port must
;        wait at least that long.
OplWriteRegister:
    push dx
    push ax
    push cx
    cmp byte ptr cs:CpuClass, 3
    jae loc_1D0C
    mov dx, 388h
    out dx, al
    mov cx, 5
loc_1CFD:
    loop loc_1CFD
    inc dx
    mov al, ah
    out dx, al
    mov cx, 23h
loc_1D06:
    loop loc_1D06
    pop cx
    pop ax
    pop dx
    ret
loc_1D0C:
    mov dx, 388h
    out dx, al
    mov cx, 28h
loc_1D13:
    loop loc_1D13
    inc dx
    mov al, ah
    out dx, al
    mov cx, 118h
loc_1D1C:
    loop loc_1D1C
    pop cx
    pop ax
    pop dx
    ret

; Detects an OPL2 by its timer flags. Sequence: reg 01h = 20h; reg 04h = 63h (both timers
; masked and started), then poll status 388h for 65535 reads expecting bits 6 and 5 clear;
; reg 04h = 23h, expect status & 60h == 40h (timer 1 expired); reg 04h = 43h, expect
; status & 60h == 20h (timer 2 expired).
; In: none. Out: CF=0 OPL2 present; CF=1 not found. Clobbers AX, CX, DX.
; Notes: timer counts (regs 02h/03h) are never written; detection uses their power-on values.
;        Timer 2 is left running (reg 04h = 43h); no IRQ is enabled (reg 04h bit 7 clear).
DetectAdLib:
    mov ax, 2001h
    call OplWriteRegister
    mov ax, 6304h
    call OplWriteRegister
    mov dx, 388h
    mov cx, 0FFFFh
loc_1D34:
    in al, dx
    and al, 60h
    jne loc_1D65
    loop loc_1D34
    mov ax, 2304h
    call OplWriteRegister
    mov cx, 0FFFFh
loc_1D44:
    in al, dx
    and al, 60h
    cmp al, 40h
    je loc_1D4F
    loop loc_1D44
    jmp short loc_1D65
loc_1D4F:
    mov ax, 4304h
    call OplWriteRegister
    mov cx, 0FFFFh
loc_1D58:
    in al, dx
    and al, 60h
    cmp al, 20h
    je loc_1D63
    loop loc_1D58
    jmp short loc_1D65
loc_1D63:
    clc
    ret
loc_1D65:
    stc
    ret
; TimerTickCount (word, wraps): incremented by every timer tick (loc_07AD): 72.83 Hz with PIT
; divisor 4000h, 65.65 Hz in the AdLib sample configuration. Only reader: WaitSoundTicks.
; SampleTickDivider (word, 0..7Fh): SampleTimerIsr's interrupt counter; when it wraps to 0 the
; interrupt is a tick instead of a sample (AdLib only).
; SlowTickDivider (byte, 0..3): loc_07AD's divider; when it wraps to 0 the tick is also a slow
; tick (loc_17C0, SlowTickCount). Never reset after start-up.
; AdLibEnabled, SbDetected: device flags set once by InitSoundDevices (at most one is 1).
; SoundState: bit 0 = sound on (SB/AdLib set-up sets it, F3 toggles it), bit 1 = module ready
; and output started (ActivateResourceSlot clears it before a load, sets it in its tail).
; SbIrqHandler mixes only when both bits are set.
TimerTickCount label word
; DATA: timer/sound counters and flags
    db 00h, 00h
SampleTickDivider label word
; DATA: SampleTimerIsr divider word, 0..7Fh (AdLib configuration only)
    db 00h, 00h
SlowTickDivider label byte
; DATA: tick divider byte, 0..3: every 4th timer tick is a slow tick (loc_17C0)
    db 00h
AdLibEnabled label byte
; DATA: AdLibEnabled flag byte: 1 = AdLib sample output selected (InitSoundDevices)
    db 00h
SbDetected label byte
; DATA: SbDetected flag byte: 1 = Sound Blaster selected (InitSoundDevices)
    db 00h
SoundState label byte
; DATA: SoundState bits: 01h sound on (F3), 02h module ready / output started
    db 00h

; Finds a Sound Blaster and prepares 8-bit DMA playback. Steps:
;  1. Scan DSP bases 210h, 220h .. 260h: reset (base+6), read base+0Ah == AAh once
;     base+0Eh bit 7 is set. Stores SbBasePort, SbReadPort, SbWritePort, SbAckPort.
;  2. PIC mask 53h; ToggleIrqProbeHooks (counting ISRs on IRQ 2,3,5,7); 10 x WaitCrtRetrace.
;  3. TC C1h; DMA ch1 page 0 offset 0 count 17 (mode 49h); DSP 14h 10h 00h; 2 x
;     WaitCrtRetrace; unhook. Exactly one probe counter equal to 1 gives SbIrqLine
;     (= counter index k, IRQ k, INT 08h+k).
;  4. PIC mask = PicMaskSaved and not (1 shl k). INT 08h+k := SbIrqHandler (old vector
;     saved to SbSavedIrqOffset/Segment).
;  5. If cs:[3] bit 40h is clear: if (cs:[6] - SS) >= 7D00h, ModuleSegment = NextFreeSegment
;     and NextFreeSegment += 105Ch paragraphs; else message at ds:09A6h ("not enough memory"),
;     bit 40h set, no allocation (cs:[6] is an R1 word; its units are not verified here).
;  6. SFX bank (SfxBankParagraphs*16 bytes) converted in place to 6-bit; volume table built
;     at 12C1h.
;  7. DMA records for buffers A (10C9h) and B (1171h) built with LinearDmaAddress; mode 49h.
;  8. D1h speaker on; TC 89h (8403 Hz); SoundState bit 0 set.
; In: none. Out: CF=0 success; CF=1 failure, PIC mask restored and probe ISRs unhooked.
; Notes: no SB at all returns CF=1 silently; a DSP write timeout goes through
;        DspWriteChecked. Bases 270h and above are not tried. ES=0 (set by
;        ToggleIrqProbeHooks) is needed by WaitCrtRetrace.
DetectSoundBlaster:
    mov ax, seg DATA
    mov ds, ax
    mov dx, 216h
loc_1D77:
    mov al, 1
    out dx, al
    mov cx, 14h
loc_1D7D:
    jmp short loc_1D7F
loc_1D7F:
    loop loc_1D7D
    mov al, 0
    out dx, al
    and dl, 0F0h
    or dl, 0Eh
    mov cx, 7D0h
loc_1D8D:
    in al, dx
    and al, 80h
    loope loc_1D8D
    jcxz DetectSbNextBase
    and dl, 0F0h
    or dl, 0Ah
    in al, dx
    cmp al, 0AAh
    jne DetectSbNextBase
    and dl, 0F0h
    mov word ptr cs:SbBasePort, dx
    mov ax, word ptr cs:SbBasePort
    mov dx, ax
    or dl, 0Ah
    mov word ptr cs:SbReadPort, dx
    mov dx, ax
    or dl, 0Ch
    mov word ptr cs:SbWritePort, dx
    or al, 0Eh
    mov word ptr cs:SbAckPort, ax
    jmp short loc_1DD9
DetectSbNextBase:
    and dl, 0F0h
    add dl, 16h
    cmp dl, 6Fh
    jb loc_1D77
DetectSbFail:
; quirk: CF=1 return leaves SoundState bit 0 clear and the PIC mask restored (PicMaskSaved).
; quirk: the probe hooks are removed on the normal paths; a DspWriteChecked timeout does its
; quirk: own unhook and then calls WaitRetryPrompt, so the caller sees CF=1 only when the DSP never
; quirk: answered.
    mov al, byte ptr PicMaskSaved
    out 21h, al
    stc
    ret
loc_1DD9:
    mov al, 53h
    out 21h, al
    call ToggleIrqProbeHooks
    mov cx, 0Ah
loc_1DE3:
    call WaitCrtRetrace
    loop loc_1DE3
    mov al, 0D1h
    call DspWriteChecked
    jb DetectSbFail
    xor bx, bx
    xor dl, dl
    mov al, 40h
    call DspWriteChecked
    jb DetectSbFail
    mov al, 0C1h
    call DspWriteChecked
    jb DetectSbFail
    mov al, 5
    out 0Ah, al
    mov al, 0
    out 0Ch, al
    mov al, 49h
    out 0Bh, al
    mov ax, bx
    out 2, al
    mov al, ah
    out 2, al
    mov al, dl
    out 83h, al
    mov ax, 10h
    out 3, al
    mov al, ah
    out 3, al
    mov al, 1
    out 0Ah, al
    mov al, 14h
    call DspWriteChecked
    jb DetectSbFail
    mov ax, 10h
    mov al, al
    call DspWriteChecked
    jb DetectSbFail
    mov al, ah
    mov al, al
    call DspWriteChecked
    jb DetectSbFail
    call WaitCrtRetrace
    call WaitCrtRetrace
    call ToggleIrqProbeHooks
    mov al, 0D3h
    call DspWriteChecked
    jb DetectSbFail
    mov si, 0E67h
    mov bx, 0FFFFh
    mov cx, 8
loc_1E59:
    cmp byte ptr [si], 1
    jne loc_1E6A
    or bx, bx
    js loc_1E65
    jmp near ptr DetectSbFail
loc_1E65:
    mov bx, 8
    sub bx, cx
loc_1E6A:
    inc si
    loop loc_1E59
    or bx, bx
    jns loc_1E74
    jmp near ptr DetectSbFail
loc_1E74:
    mov byte ptr SbIrqLine, bl
    mov cl, bl
    mov al, 1
    shl al, cl
    not al
    and al, byte ptr PicMaskSaved
    out 21h, al
    mov ax, seg DATA
    mov es, ax
    mov di, 12C1h
    xor cl, cl
loc_1E90:
    xor ch, ch
loc_1E92:
    mov al, cl
    mul ch
    shr ax, 1
    shr ax, 1
    shr ax, 1
    shr ax, 1
    shr ax, 1
    shr ax, 1
    stosb
    inc ch
    cmp ch, 40h
    jne loc_1E92
    inc cl
    cmp cl, 41h
    jne loc_1E90
    xor ax, ax
    mov es, ax
    mov bl, byte ptr SbIrqLine
    add bl, 8
    xor bh, bh
    shl bx, 1
    shl bx, 1
    cli
    mov ax, 204Dh
    xchg word ptr es:[bx], ax
    mov word ptr SbSavedIrqOffset, ax
    mov ax, cs
    xchg word ptr es:[bx+2], ax
    mov word ptr SbSavedIrqSegment, ax
    sti
    mov dx, ds
    mov cx, 10C9h
    call LinearDmaAddress
    mov byte ptr DmaPageA, cl
    mov word ptr DmaOffsetA, dx
    mov dx, ds
    mov cx, 1171h
    call LinearDmaAddress
    mov byte ptr DmaPageB, cl
    mov word ptr DmaOffsetB, dx
    test word ptr cs:OptionBits, 40h
    jne loc_1F2F
    mov ax, word ptr cs:ConventionalTopSeg
    mov dx, ss
    sub ax, dx
    cmp ax, 7D00h
    jae loc_1F23
    mov ax, 3
    int 10h
    mov ah, 9
    mov dx, 9A6h
    int 21h
    call WaitRetryPrompt
    or byte ptr cs:OptionBits, 40h
    jmp short loc_1F2F
loc_1F23:
    mov ax, word ptr NextFreeSegment
    mov word ptr ModuleSegment, ax
    add word ptr NextFreeSegment, 105Ch
loc_1F2F:
    mov ax, word ptr SfxBankSegment
    mov es, ax
    xor di, di
    mov ax, word ptr SfxBankParagraphs
    mov cl, 4
    shl ax, cl
    mov cx, ax
loc_1F3F:
    mov al, byte ptr es:[di]
    add al, 80h
    shr al, 1
    shr al, 1
    stosb
    loop loc_1F3F
    or byte ptr cs:SoundState, 1
    mov al, 0D1h
    call DspWriteChecked
    jae loc_1F5B
    jmp near ptr DetectSbFail
loc_1F5B:
    mov al, 40h
    call DspWriteChecked
    jae loc_1F65
    jmp near ptr DetectSbFail
loc_1F65:
    mov al, 89h
    call DspWriteChecked
    jae loc_1F6F
    jmp near ptr DetectSbFail
loc_1F6F:
    ret

; Waits for the start of the next retrace interval: finishes the current one, then waits
; for the next.
; Colour CRTC (base 3D4h): input status 3DAh bit 3 (vertical). Mono (3B4h): 3BAh bit 0
; (horizontal).
; In: ES = 0 (BIOS CRTC base read at 0040:0063h). Out: none. Preserves AX, DX.
; Notes: monochrome adapters are paced by horizontal retrace in this code.
WaitCrtRetrace:
    push ax
    push dx
    mov dx, word ptr es:[463h]
    add dl, 6
    mov ah, 8
    cmp dl, 0DAh
    je loc_1F83
    mov ah, 1
loc_1F83:
    in al, dx
    test al, ah
    jne loc_1F83
loc_1F88:
    in al, dx
    test al, ah
    je loc_1F88
    pop dx
    pop ax
    ret
IrqProbeHooked label byte
; DATA: toggle flag (not at 1F91)
    db 00h

; Toggles the IRQ probe: exchanges IVT entries INT 08h..0Fh (es:[20h+4*i]) with the eight
; dword entries at IrqVectorTable (ds:0E47h). Entries holding FFFF:FFFF are skipped.
; Flips IrqProbeHooked (nonzero = hooked). Calling it twice restores the vectors.
; In: none. Out: ES = 0, DS = DATA, IrqProbeHooked toggled. Clobbers AX, CX, DX, SI, DI.
; Notes: interrupts are disabled during the exchange. After the first call the table holds
;        the original BIOS vectors, which the chained probe ISRs jump to.
ToggleIrqProbeHooks:
    not byte ptr cs:IrqProbeHooked
    cli
    xor ax, ax
    mov es, ax
    mov ax, seg DATA
    mov ds, ax
    mov si, 0E47h
    mov di, 20h
    mov cx, 8
loc_1FA9:
    mov ax, word ptr [si]
    mov dx, word ptr [si+2]
    cmp ax, 0FFFFh
    jne loc_1FB8
    cmp dx, -1
    je loc_1FC4
loc_1FB8:
    xchg word ptr es:[di], ax
    mov word ptr [si], ax
    xchg word ptr es:[di+2], dx
    mov word ptr [si+2], dx
loc_1FC4:
    add di, 4
    add si, 4
    loop loc_1FA9
    sti
    ret

; IRQ-probe counter for IRQ 2 (INT 0Ah): acknowledges the SB (read SbAckPort), increments
; IrqProbeCounts[2] (ds:0E69h), sends EOI, then jumps to the original vector at ds:0E4Fh.
; In: DS must be DATA (the handler uses the interrupted DS). Out: none (the chained
; handler IRETs).
; Notes: the counter is a byte; DetectSoundBlaster needs exactly one counter equal to 1.
CountSbIrq2:
    push ax
    push dx
    mov dx, word ptr cs:SbAckPort
    in al, dx
    inc byte ptr ds:[0E69h]
    mov al, 20h
    out 20h, al
    pop dx
    pop ax
    jmp dword ptr ds:[0E4Fh]

; IRQ-probe counter for IRQ 3 (INT 0Bh): ack, IrqProbeCounts[3] (ds:0E6Ah), EOI, chain
; through ds:0E53h. In: DS = DATA. Out: none (chained handler IRETs).
CountSbIrq3:
    push ax
    push dx
    mov dx, word ptr cs:SbAckPort
    in al, dx
    inc byte ptr ds:[0E6Ah]
    mov al, 20h
    out 20h, al
    pop dx
    pop ax
    jmp dword ptr ds:[0E53h]

; IRQ-probe counter for IRQ 5 (INT 0Dh): ack, IrqProbeCounts[5] (ds:0E6Ch), EOI, chain
; through ds:0E5Bh. In: DS = DATA. Out: none (chained handler IRETs).
CountSbIrq5:
    push ax
    push dx
    mov dx, word ptr cs:SbAckPort
    in al, dx
    inc byte ptr ds:[0E6Ch]
    mov al, 20h
    out 20h, al
    pop dx
    pop ax
    jmp dword ptr ds:[0E5Bh]

; IRQ-probe counter for IRQ 7 (INT 0Fh): ack, IrqProbeCounts[7] (ds:0E6Eh), EOI, chain
; through ds:0E63h. In: DS = DATA. Out: none (chained handler IRETs).
CountSbIrq7:
; quirk: the four probe ISRs use the interrupted DS. They are safe only because detection
; quirk: runs with DS = DATA.
    push ax
    push dx
    mov dx, word ptr cs:SbAckPort
    in al, dx
    inc byte ptr ds:[0E6Eh]
    mov al, 20h
    out 20h, al
    pop dx
    pop ax
    jmp dword ptr ds:[0E63h]

; Converts segment:offset into the DMA page and offset of the 168-byte block that starts
; there. In: DX = segment, CX = offset. Out: CL = page (linear bits 16-19), DX = linear
; bits 0-15 (linear = DX*16 + CX). Preserves AX.
; Notes: if DX > FF57h (the block would cross a 64K boundary) it recomputes with DATA:1219h,
;        but callers keep the mixer buffer pointers at 10C9h/1171h, so DMA and mixer then
;        disagree. Dormant unless the low word of DATA*16+10C9h or DATA*16+1171h exceeds FF57h.
;        If DATA*16+1219h also exceeds FF57h the routine loops forever.
LinearDmaAddress:
    push ax
    rol dx, 1
    rol dx, 1
    rol dx, 1
    rol dx, 1
    mov ax, dx
    and dl, 0F0h
    and ax, 0Fh
    add dx, cx
    mov cx, ax
    adc cl, ch
    pop ax
    cmp dx, 0FF57h
    jbe loc_204C
    mov dx, seg DATA
    mov cx, 1219h
    jmp short LinearDmaAddress
loc_204C:
    ret

; SB 8-bit DMA completion ISR (vector INT 08h + SbIrqLine). Once per 168-byte block:
;  1. Ack (read SbAckPort), SbIrqCount++.
;  2. Exit unless SoundState & 3 == 3 (device ready and output started).
;  3. Swap PlayBuffer/MixBuffer and PlayDmaRecord/MixDmaRecord.
;  4. Program DMA ch1 from PlayDmaRecord; DSP 14h A7h 00h (168 bytes).
;  5. If cs:[3] bit 40h is clear: TrackerTick.
;  6. Fill MixBuffer: SFX bytes (SfxBytesLeft) or zeros, to 168 bytes.
;  7. If cs:[3] bit 40h is clear: MixChannel for channels 0-2, and channel 3 only when no
;     SFX remains.
;  8. EOI (out 20h, 20h), IRET. Registers preserved.
; In: none (IRQ context, IF=0). Out: none.
; Notes: see the R3 proposal header for the exact byte order and the overrun and stale-byte
;        cases.
SbIrqHandler:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    cld
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov dx, word ptr cs:SbAckPort
    in al, dx
    inc byte ptr SbIrqCount
    mov al, byte ptr cs:SoundState
    and al, 3
    cmp al, 3
    je SbIrqPlay
    jmp near ptr SbIrqExit
SbIrqPlay:
    mov ax, word ptr PlayBuffer
    xchg word ptr MixBuffer, ax
    mov word ptr PlayBuffer, ax
    mov ax, word ptr PlayDmaRecord
    xchg word ptr MixDmaRecord, ax
    mov word ptr PlayDmaRecord, ax
    mov bx, word ptr PlayDmaRecord
    mov al, 5
    out 0Ah, al
    mov al, 0
    out 0Ch, al
    mov ax, word ptr [bx+1]
    out 2, al
    mov al, ah
    out 2, al
    mov al, byte ptr [bx]
    out 83h, al
    mov ax, 0A7h
    out 3, al
    mov al, ah
    out 3, al
    mov al, 1
    out 0Ah, al
    mov al, 14h
    call DspWriteWait
    mov ax, 0A7h
    mov al, al
    call DspWriteWait
    mov al, ah
    mov al, al
    call DspWriteWait
    test word ptr cs:OptionBits, 40h
    jne loc_20CF
    call TrackerTick
loc_20CF:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov di, word ptr ds:MixBuffer
    mov cx, word ptr SfxBytesLeft
    jcxz SfxSilenceBlock
    cmp cx, 0A8h
    jb SfxCopyBlock
    mov cx, 0A8h
SfxCopyBlock:
; quirk: odd SFX remainder n: (n-1) bytes copied, the last source byte dropped, and bytes
; quirk: A6h-A7h of the block not written.
    sub word ptr SfxBytesLeft, cx
    mov ax, cx
    mov si, word ptr SfxPlayPos
    mov ds, word ptr SfxBankSegment
    shr cx, 1
    rep movsw
    sub ax, 0A8h
    neg ax
    mov cx, ax
    xor ax, ax
    shr cx, 1
    rep stosw
    mov ax, es
    mov ds, ax
    mov word ptr SfxPlayPos, si
    jmp short loc_2119
SfxSilenceBlock:
    xor ax, ax
    mov cx, 54h
    rep stosw
loc_2119:
    test word ptr cs:OptionBits, 40h
    jne SbIrqExit
    xor bx, bx
    call MixChannel
    mov bx, 2
    call MixChannel
    mov bx, 4
    call MixChannel
    cmp word ptr ds:SfxBytesLeft, 0
    jne SbIrqExit
    mov bx, 6
    call MixChannel
SbIrqExit:
    mov al, 20h
    out 20h, al
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    iret

; Starts the first 168-byte block from PlayDmaRecord (no swap, no mixing): DMA ch1 is
; programmed, then DSP 14h A7h 00h. In: none. Out: none. Preserves all registers.
; Notes: callers set SoundState bit 1 afterwards. Uses DspWriteWait (no timeout).
StartSbBlock:
    push ax
    push bx
    push dx
    mov bx, word ptr PlayDmaRecord
    mov al, 5
    out 0Ah, al
    mov al, 0
    out 0Ch, al
    mov ax, word ptr [bx+1]
    out 2, al
    mov al, ah
    out 2, al
    mov al, byte ptr [bx]
    out 83h, al
    mov ax, 0A7h
    out 3, al
    mov al, ah
    out 3, al
    mov al, 1
    out 0Ah, al
    mov al, 14h
    call DspWriteWait
    mov ax, 0A7h
    mov al, al
    call DspWriteWait
    mov al, ah
    mov al, al
    call DspWriteWait
    pop dx
    pop bx
    pop ax
    ret

; Adds one MOD channel into MixBuffer (168 bytes) and advances its sample position.
; In: BX = channel offset (0, 2, 4, 6). State: ChannelPos, ChannelEnd, ChannelInstrument,
;     ChannelVolume, ChannelStep, ChannelPhase (arrays indexed by channel offset).
; Out: ChannelPos, ChannelEnd, ChannelPhase updated. Preserves BX and all registers except SP.
; Per output byte: out = (out + VolumeTable[volume*64 + sample]) mod 256, then pos advances
;   by 1 + the signed integer part of (phase + step); phase keeps its low 8 bits.
; Notes: ChannelPos FFFFh = silent. SP is used as the limit (SP = sample offset + ChannelEnd)
;        and restored at the end; interrupts must stay disabled. Wrap and overrun cases are
;        documented at MixChannelWrap, MixChannelOneShotFade and MixChannelStore.
MixChannel:
    mov word ptr MixChannelOffset, bx
    mov di, bx
    mov dx, word ptr [bx+ChannelVolume]
    shl dx, 1
    shl dx, 1
    shl dx, 1
    shl dx, 1
    shl dx, 1
    shl dx, 1
    mov bp, word ptr [bx+ChannelStep]
    mov ax, word ptr [bx+ChannelPos]
    cmp ax, 0FFFFh
    jne loc_21B5
    jmp near ptr loc_227B
loc_21B5:
    mov cx, word ptr [bx+ChannelEnd]
    sub cx, ax
    mov bx, word ptr [bx+ChannelInstrument]
    shl bx, 1
    shl bx, 1
    shl bx, 1
    shl bx, 1
    les si, dword ptr [bx+InstrumentSampleOffset]
    add si, ax
    mov bx, dx
    add bx, 12C1h
    mov dx, word ptr [di+ChannelPhase]
    mov word ptr MixSavedSp, sp
    mov sp, cx
    add sp, si
    mov cx, 0A8h
    mov di, word ptr ds:MixBuffer
loc_21E6:
    lods byte ptr es:[si]
    xlat
    add byte ptr [di], al
    inc di
    add dx, bp
    mov al, dh
    xor dh, dh
    cbw
    add si, ax
    cmp si, sp
    ja MixChannelWrap
    loop loc_21E6
    jmp short MixChannelStore
MixChannelWrap:
; quirk: loop wrap (sample end inside a block, loop length > 2 bytes): si := loop-start field
; quirk: (raw BD6h, relative to the sample start, read through the sample segment, so it is
; quirk: off by the far-pointer offset); ChannelEnd not updated; the wrap iteration does not
; quirk: decrement CX (one extra output byte past the 168-byte block); the new end is stored
; quirk: at ds:(ChannelEnd + 16*instrument_index) instead of this channel's ChannelEnd.
    mov word ptr MixSavedVolumeRow, bx
    mov bx, word ptr MixChannelOffset
    mov bx, word ptr [bx+ChannelInstrument]
    shl bx, 1
    shl bx, 1
    shl bx, 1
    shl bx, 1
    mov ax, word ptr [bx+InstrumentLoopLength]
    cmp ax, 2
    jbe MixChannelOneShotFade
    mov si, word ptr [bx+InstrumentLoopStart]
    add ax, si
    mov word ptr [bx+ChannelEnd], ax
    mov bx, word ptr MixSavedVolumeRow
    jmp short loc_21E6
MixChannelOneShotFade:
; quirk: one-shot sample (loop length <= 2 bytes) ends inside the block: the previous output
; quirk: byte P is added to the following bytes as P, P-1, ... until P == 0 or the block is
; quirk: full, then the channel goes silent.
    mov al, byte ptr [di-1]
    or al, al
    je MixChannelStore
loc_2231:
    add byte ptr [di], al
    inc di
    dec ax
    je MixChannelStore
    loop loc_2231
MixChannelStore:
; quirk: at block end a looping channel uses ChannelEnd (updated correctly here, unlike
; quirk: MixChannelWrap). A channel whose ChannelEnd was not updated after a mid-block wrap
; quirk: keeps the old end for the rest of this block.
    mov sp, word ptr MixSavedSp
    mov ax, ds
    mov es, ax
    mov bx, word ptr MixChannelOffset
    mov di, bx
    mov word ptr [di+ChannelPhase], dx
    mov bx, word ptr [bx+ChannelInstrument]
    shl bx, 1
    shl bx, 1
    shl bx, 1
    shl bx, 1
    sub si, word ptr [bx+InstrumentSampleOffset]
    cmp word ptr [di+ChannelEnd], si
    ja loc_2277
    mov si, 0FFFFh
    mov ax, word ptr [bx+InstrumentLoopLength]
    cmp ax, 2
    jbe loc_2277
    mov si, word ptr [bx+InstrumentLoopStart]
    add ax, si
    mov word ptr [di+ChannelEnd], ax
loc_2277:
    mov word ptr [di+ChannelPos], si
loc_227B:
    ret

; Advances the MOD sequencer by one tick (one 168-byte block, 50 Hz). Called from
; SbIrqHandler.
; 1. Volume slides: channels with a nonzero ChannelVolumeSlide get
;    ChannelVolume += slide, clamped to 0..64.
; 2. SongTickCount--; if nonzero return; otherwise SongTickCount = SongSpeed.
; 3. Processes row SongRow of pattern OrderTable[SongOrderPos] for channels 0-3
;    (ProcessChannelCell). es = ModuleSegment + pattern*64; si = SongRow*16 +
;    PatternDataOffset, latched before the channels.
; 4. SongRow++; at 64: SongOrderPos++ (kept if its low byte <= SongLength, else 0),
;    SongRow = 0.
; In/Out: state above. Clobbers all registers.
; Notes: Bxx/Dxx change the row/order used for the next row only (row pointer latched).
;        The order wrap compares only the low byte of the new position (cmp byte, al).
TrackerTick:
    xor di, di
loc_227E:
    mov ax, word ptr [di+ChannelVolumeSlide]
    or ax, ax
    je loc_229A
    add ax, word ptr [di+ChannelVolume]
    jns loc_228E
    xor ax, ax
loc_228E:
    cmp ax, 40h
    jle loc_2296
    mov ax, 40h
loc_2296:
    mov word ptr [di+ChannelVolume], ax
loc_229A:
    inc di
    inc di
    cmp di, 8
    jb loc_227E
    dec byte ptr SongTickCount
    jne loc_230F
    mov al, byte ptr SongSpeed
    mov byte ptr SongTickCount, al
    mov bx, word ptr SongOrderPos
    xor al, al
    mov ah, byte ptr [bx+OrderTable]
    inc bx
    shr ax, 1
    shr ax, 1
    add ax, word ptr ModuleSegment
    mov es, ax
    mov si, word ptr SongRow
    shl si, 1
    shl si, 1
    shl si, 1
    shl si, 1
    add si, word ptr PatternDataOffset
    xor di, di
    call ProcessChannelCell
    add si, 4
    inc di
    inc di
    call ProcessChannelCell
    add si, 4
    inc di
    inc di
    call ProcessChannelCell
    add si, 4
    inc di
    inc di
    call ProcessChannelCell
    inc word ptr SongRow
    cmp word ptr ds:SongRow, 40h
    jne loc_230F
    mov ax, word ptr SongOrderPos
    inc ax
    cmp byte ptr SongLength, al
    jae loc_2306
    xor ax, ax
loc_2306:
    mov word ptr SongOrderPos, ax
    mov word ptr SongRow, 0
loc_230F:
    ret
loc_2310:
    ret

; Decodes one 4-byte cell at ES:SI and applies it to the channel at DI (channel offset).
; In: ES:SI = cell (word0 = note index, byte2/byte3 = instrument/effect), DI = channel
;     offset.
; Out: channel fields updated (see TrackerTick notes); SI unchanged.
; Notes: ChannelVolumeSlide is cleared first, even for empty cells. Instrument-only cells
;        restart the sample at position 0 and reset volume and phase, with no note. The
;        effect is dispatched for any nonzero cell with AL = parameter.
ProcessChannelCell:
    mov word ptr [di+ChannelVolumeSlide], 0
    mov ax, word ptr es:[si]
    mov dx, word ptr es:[si+2]
    mov bx, ax
    or bx, dx
    je loc_2310
    xchg dl, dh
    mov bl, dh
    shr bl, 1
    shr bl, 1
    shr bl, 1
    shr bl, 1
    mov bh, ah
    and bh, 10h
    or bl, bh
    xor bh, bh
    and dh, 0Fh
    mov word ptr [di+ChannelEffect], dx
    or bx, bx
    je loc_236D
    dec bx
    mov word ptr [di+ChannelInstrument], bx
    shl bx, 1
    shl bx, 1
    shl bx, 1
    shl bx, 1
    mov word ptr [di+ChannelPos], 0
    mov cx, word ptr [bx+InstrumentTable]
    mov word ptr [di+ChannelEnd], cx
    mov cx, word ptr [bx+InstrumentVolume]
    mov word ptr [di+ChannelVolume], cx
    mov word ptr [di+ChannelPhase], 0
loc_236D:
    and ax, 7FFFh
    je loc_2382
    mov word ptr [di+ChannelNote], ax
    mov bx, ax
    shl bx, 1
    mov ax, word ptr [bx+StepTable]
    mov word ptr [di+ChannelStep], ax
loc_2382:
    mov ax, word ptr [di+ChannelEffect]
    mov bl, ah
    xor bh, bh
    shl bx, 1
    jmp word ptr [bx+EffectJumpTable]

; Effect handler for commands 0-9 and 0Eh (not implemented in PRE2). RET.
IgnoreEffect:
    ret

; Axy (cmd 0Ah): if x (high nibble of AL) is nonzero the slide is +x, else -y (16-bit).
; In: AL = parameter, DI = channel. Out: ChannelVolumeSlide[DI] set.
EffectVolumeSlide:
    mov ah, al
    shr ah, 1
    shr ah, 1
    shr ah, 1
    shr ah, 1
    je loc_23A3
    mov al, ah
    xor ah, ah
    jmp short loc_23A5
loc_23A3:
    neg ax
loc_23A5:
    mov word ptr [di+ChannelVolumeSlide], ax
    ret

; Bxx (cmd 0Bh): SongOrderPos = AL (0..255, not range-checked), SongRow = FFFFh (the next
; row is 0).
; In: AL. Out: SongOrderPos, SongRow.
EffectPositionJump:
    xor ah, ah
    mov word ptr SongOrderPos, ax
    mov word ptr SongRow, 0FFFFh
    ret

; Cxx (cmd 0Ch): ChannelVolume[DI] = min(AL, 64) (AL >= 80h gives 64).
; In: AL, DI. Out: ChannelVolume[DI].
EffectSetVolume:
    cbw
    cmp ax, 40h
    jbe loc_23BF
    mov ax, 40h
loc_23BF:
    mov word ptr [di+ChannelVolume], ax
    ret

; Dxx (cmd 0Dh): SongRow = AL - 1 (decimal, not BCD; AL = 0 gives FFFFh), SongOrderPos++.
; The next row is therefore AL. Rows above 63 read past the pattern (no range check).
; A row of 64 triggers the row-64 wrap, which adds a second order increment.
EffectPatternBreak:
    dec al
    cbw
    mov word ptr SongRow, ax
    inc word ptr SongOrderPos
    ret

; Fxx (cmd 0Fh): SongSpeed = AL, applied at the next row reload. No tempo mode: any value
; is a speed. Speed 0 reloads 0, so the countdown wraps and each row lasts 256 ticks.
EffectSetSpeed:
    mov byte ptr SongSpeed, al
    ret
CODE ends
DATA segment word public 'DATA'
; DATA: text
    db 'KEYB.SQZ', 0
; DATA: text
    db 'ALLFONTS.SQZ', 0
; DATA: text
    db 'FRONT.SQZ', 0
; DATA: text
    db 'CASTLE.SQZ', 0
ClockYear label word
; DATA: ClockYear: initialized state: year word, set by ReadClockYear; image 07BCh (1980)
    db 0BCh, 07h
SceneHeapBase label word
; Heap mark after the permanent start-up resources (fonts, sprites, sound, foreground tiles).
; LevelRestart, ShowEndingPicture and the intro pictures reset NextFreeSegment to it, so every
; scene (level, picture) is loaded over the previous one. Set once by ProgramEntry.
; DATA: workspace: set by ProgramEntry at run time; zero initially; read by ShowIntroPicture, TryShowIntroKeyed +1
    db 00h, 00h
ForegroundTileSegment label word
; Segment of the FRONT.SQZ foreground graphics (128 bytes per tile graphic, indexed through
; TileForegroundGraphic). Loaded only when OptionBits bit 1 is set (cleared by /A); the only
; reader, DrawForegroundTile, is reached only under the same bit.
; DATA: workspace: set by ProgramEntry at run time; zero initially; read by DrawForegroundTile
    db 00h, 00h
FontSheetSegment label word
; Segment of the decoded ALLFONTS.SQZ (font glyphs, HUD graphics, digit font, map shift source).
; quirk: ProgramEntry stores the KEYB.SQZ segment here, then resets NextFreeSegment to that segment,
; so ALLFONTS.SQZ decompresses at the same segment and this word ends as the ALLFONTS segment.
; The later store at cs:00F8 (mov ds:[3Dh], ax) runs with DS = that segment, so it writes the
; segment value into ALLFONTS offset 3Dh, not into DATA. DATA:003D already holds the same value,
; so the DATA word is right and only ALLFONTS byte 3Dh-3Eh is overwritten. The same label is used
; DATA: FontSheetSegment: segment word set by ProgramEntry (KEYB.SQZ = ALLFONTS segment); low byte
    db 00h, 00h
InputLog label word
; Demo/input log: up to 1022 (value, count) byte pairs, 003Fh..083Ah; value bits 0 left,
; 1 right, 2 up, 3 down, 4 fire, 5 look; each value lasts count + 1 polls; word 55AAh ends it.
; 083Bh..083Eh: end-marker word, DemoExpertFlag, DemoStartLevel. KEYB.SQZ seeds all 800h bytes.
; DATA: input log: (value,count) byte pairs from 003Fh, seeded by 800h bytes of KEYB.SQZ; PollInputState appends and decodes entries; cursor InputLogCursor
    db 00h
InputLogCounts label byte
; Count byte of the entry at the cursor ([si+InputLogCounts]); also the log's byte 1.
; DATA: input log bytes 0040h..00FFh of the (value,count) array from 003Fh; PollInputState (seeded from KEYB.SQZ)
    db 192 dup(0)
; DATA: input log bytes 0100h..083Ch of the (value,count) array from 003Fh (continued)
    db 1382 dup(0)
    db 471 dup(0)
DemoExpertFlag label byte
; Expert flag (0/1) of the log's game: ExpertFlag at the live game start (RunFrontEnd), byte 7FEh
; of KEYB.SQZ (01h) at startup; the attract demo copies it to ExpertMode.
; DATA: workspace: expert-mode flag saved with the log; RunFrontEnd stores ExpertFlag here
    db 00h
DemoStartLevel label byte
; Stage of the log's game: CurrentLevel at the first recorded poll (cursor 0) and at RunFrontEnd's
; exit; byte 7FFh of KEYB.SQZ (00h) at startup. The attract demo starts this level.
; DATA: workspace: level id saved with the log; PollInputState stores CurrentLevel at log start
    db 00h, 00h
; DATA: text
    db 'FATAL: Not enough memory$'
; DATA: text
    db 'SAMPLE.SQZ', 0
; DATA: text
    db 'FATAL: Disk missing !$'
; DATA: text
    db 'FATAL: squeezed file error.$'
; DATA: text
    db 'FATAL: XMS error, use /X or another XMS driver !$'
; DATA: text
    db 'FATAL: read error !$'
; DATA: text
    db 'SWAP MESSAGE: Insert the disk with $'
; DATA: string table: CR LF (0Ah 0Dh) between two $-terminated messages; no direct reference
    db 0Ah, 0Dh
; DATA: text
    db 'PRESS ESC TO RESET & DEBUG.$'
; DATA: string table: CR LF (0Ah 0Dh) between two $-terminated messages; no direct reference
    db 0Ah, 0Dh
; DATA: text
    db 'Press RETURN to continue or ESC to cancel.$'
; DATA: text
    db '100% MACHINE LANGUAGE by ERIC ZMIRO 1992', 0
; DATA: text
    db 'SORRY: Your Sound Blaster does not work correctly.$'
; DATA: text
    db 'SORRY: There is not enough memory for SoundTracker Music.$'
; DATA: text
    db 'PRES.TRK', 0
; DATA: text
    db 'CODE.TRK', 0
; DATA: text
    db 'CARTE.TRK', 0
; DATA: text
    db 'PRESENTA.TRK', 0
; DATA: text
    db 'GLACE.TRK', 0
; DATA: text
    db 'MAP.SQZ', 0
; DATA: text
    db 'MOTIF.SQZ', 0
; DATA: text
    db 'UNION.SQZ', 0
; DATA: text
    db 'MENU.SQZ', 0
; DATA: text
    db 'MINES.TRK', 0
; DATA: text
    db 'MYSTERY.TRK', 0
; DATA: text
    db 'GAMEOVER.SQZ', 0
; DATA: text
    db 'MENU2.SQZ', 0
; DATA: text
    db 'MONSTER.TRK', 0
; DATA: text
    db 'FINAL.TRK', 0
; DATA: text
    db 'BRAVO.TRK', 0
; DATA: text
    db 'KOOL.TRK', 0
; DATA: text
    db 'BOULA.TRK', 0
ResourceSlotList label byte
; Placement order of InitResourceMemory (slot ids, not file names): MONSTER MAP MOTIF CODE CARTE
; UNION BOULA GAMEOVER MENU2 PRES BRAVO PRESENTA MENU MINES MYSTERY GLACE KOOL FINAL.
; DATA: table: resource slot order, 18 x byte (image = load order); read by InitResourceMemory
    db 0Dh, 05h, 06h, 01h, 02h, 07h, 11h, 0Bh, 0Ch, 00h, 0Fh, 03h
    db 08h, 09h, 0Ah, 04h, 10h, 0Eh
ResourceSizeKb label byte
; = ceil(compressed file size / 1024) per slot, the size of the raw .SQZ/.TRK file that
; LoadResourceToEms/Xms would cache (e.g. PRES.TRK 30103 bytes -> 1Eh). Not the decoded size.
; DATA: table: resource size in KB per slot, 18 x byte; read by PageInResource and loaders
    db 1Eh, 04h, 05h, 2Dh, 1Ch, 24h, 0Ah, 2Dh, 15h, 16h, 1Eh, 0Bh
    db 13h, 19h, 1Bh, 17h, 1Ah, 13h
ResourceFlags label byte
; Bits: 01h = slot is the active music slot (set by ActivateResourceSlot, cleared elsewhere);
;   02h = "resident" (copy kept in memory: 1 conventional, 2 EMS pages, 3 XMS; location code is
;   (flags >> 1) & 3); 04h = EMS location; 06h = XMS location; 08h = pinned: a picture/data
;   resource that stays on the heap top (NextFreeSegment restored) instead of being copied to
;   ModuleSegment, and is cached even without a Sound Blaster; 10h = not for XMS.
; Initial 02h on slots 1, 2 (CODE.TRK, CARTE.TRK) and 0Ah on slot 6 (MOTIF.SQZ: 08h pinned plus 02h).
; In the shipped native configuration InitResourceMemory clears 02h everywhere (no EMS/XMS).
; DATA: initialized state: resource location code per slot, 18 x byte (bits 02h and 04h)
    db 00h, 02h, 02h, 00h, 00h, 08h, 0Ah, 08h, 08h, 00h, 00h, 08h
    db 08h, 00h, 00h, 00h, 00h, 00h
ResourceAddressTable label word
; 18 entries of 4 bytes (stride 4: slot << 2); only the low word is ever read or written
; (segment, EMS page offset in KB, or XMS offset in KB); the high words stay 0.
; DATA: workspace: 18 x word per slot: resource address (segment, EMS page or XMS KB offset)
    db 72 dup(0)
ResourcePinnedFlag label byte
; DATA: workspace: set by PageInResource at run time; zero initially
    db 00h
XmsDriverEntry label dword
; DATA: XmsDriverEntry: offset word of the XMS driver far pointer (INT 2Fh AX=4310h)
    db 00h, 00h
XmsDriverEntrySegment label word
; DATA: XmsDriverEntrySegment: segment word of XmsDriverEntry (INT 2Fh AX=4310h), set by InitResourceMemory
    db 00h, 00h
XmsNextOffsetKb label word
; DATA: XmsNextOffsetKb: workspace: set by InitResourceMemory at run time; zero initially; read by LoadResourceToXms
    db 00h, 00h
XmsFreeKb label word
; DATA: XmsFreeKb: workspace: set by InitResourceMemory at run time; zero initially
    db 00h, 00h
XmsHandle label word
; DATA: XmsHandle: workspace: set by InitResourceMemory at run time; initial bytes AA 55; read by KeyboardIsr, LoadResourceToXms +1
    db 0AAh, 55h
XmsMoveLength label word
; DATA: XmsMoveLength: workspace: set by LoadResourceToXms, LzssNextBitWord +2 at run time; zero initially
    db 00h, 00h
XmsMoveLengthHigh label word
; DATA: workspace: set by LoadResourceToXms, PageInResource at run time; zero initially
    db 00h, 00h
XmsSourceHandle label word
; DATA: XmsSourceHandle: workspace: set by LoadResourceToXms, PageInResource at run time; zero initially
    db 00h, 00h
XmsSourceOffsetLow label word
; DATA: XmsSourceOffsetLow: workspace: set by LoadResourceToXms, LzssNextBitWord +2 at run time; zero initially
    db 00h, 00h
XmsSourceOffsetHigh label word
; DATA: XmsSourceOffsetHigh: workspace: set by LoadResourceToXms, LzssNextBitWord +2 at run time; zero initially
    db 00h, 00h
XmsDestHandle label word
; DATA: workspace: set by LoadResourceToXms, PageInResource at run time; zero initially
    db 00h, 00h
XmsDestOffsetLow label word
; DATA: workspace: set by LoadResourceToXms, PageInResource at run time; zero initially
    db 00h, 00h
XmsDestOffsetHigh label word
; DATA: workspace: set by LoadResourceToXms, PageInResource at run time; zero initially
    db 2 dup(0)
XmsHeaderBuffer label byte
; DATA: workspace: set by LoadResourceToXms, PageInResource at run time; zero initially
    db 14 dup(0)
LzssHeaderSizeHigh label byte
; DATA: workspace: byte 0Eh of the 17-byte SQZ header at 0B31h, written by the XMS move or DOS read that fills the header; read by PageInResource; zero initially
    db 00h
LzssHeaderSizeLow label word
; DATA: string field: EMS device name EMMXXXX0 at 0B49h, compared by the EMS check (loc_08F7)
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 45h, 4Dh, 4Dh
    db 58h, 58h, 58h, 58h, 30h
EmsFrameSegment label word
; DATA: EmsFrameSegment: workspace: set by InitResourceMemory at run time; zero initially; read by LoadResourceToEms, PageInResource
    db 00h, 00h
EmsFreeKb label word
; DATA: EmsFreeKb: workspace: set by InitResourceMemory at run time; zero initially
    db 00h, 00h
EmsHandle label word
; DATA: EmsHandle: workspace: set by InitResourceMemory at run time; initial bytes AA 55; read by KeyboardIsr, LoadResourceToEms +3
    db 0AAh, 55h
EmsNextOffsetKb label word
; DATA: EmsNextOffsetKb: workspace: set by LoadResourceToEms at run time; zero initially
    db 00h, 00h
SfxBankSegment label word
; DATA: SfxBankSegment: workspace: set by InitSoundDevices at run time; zero initially; read by DetectSoundBlaster, SampleTimerIsr +1
    db 00h, 00h
SfxBankParagraphs label word
; DATA: SfxBankParagraphs: workspace: set by InitSoundDevices at run time; zero initially; read by DetectSoundBlaster
    db 00h, 00h
SbIrqCount label byte
; DATA: SbIrqCount: workspace: set by SbIrqHandler at run time; zero initially; read by KeyboardIsr
    db 00h
ModuleSegment label word
; Set at cs:1F23 (outside R1) to NextFreeSegment, then NextFreeSegment += 105Ch: a window of
; 105Ch paragraphs at the heap top that PageInResource copies resources into.
; DATA: ModuleSegment: workspace: set by DetectSoundBlaster at run time; zero initially; read by ActivateResourceSlot, PageInResource +1
    db 00h, 00h
MixSavedSp label word
; DATA: MixSavedSp: workspace: set by MixChannel at run time; zero initially
    db 00h, 00h
MixChannelOffset label word
; DATA: MixChannelOffset: workspace: set by MixChannel at run time; zero initially
    db 00h, 00h
EffectJumpTable label word
; Sixteen word entries, index = effect command: 0-9 and 0Eh IgnoreEffect, 0Ah
; EffectVolumeSlide, 0Bh EffectPositionJump, 0Ch EffectSetVolume, 0Dh EffectPatternBreak,
; 0Fh EffectSetSpeed.
    dw offset IgnoreEffect
    dw offset IgnoreEffect
    dw offset IgnoreEffect
    dw offset IgnoreEffect
    dw offset IgnoreEffect
    dw offset IgnoreEffect
    dw offset IgnoreEffect
    dw offset IgnoreEffect
    dw offset IgnoreEffect
    dw offset IgnoreEffect
    dw offset EffectVolumeSlide
    dw offset EffectPositionJump
    dw offset EffectSetVolume
    dw offset EffectPatternBreak
    dw offset IgnoreEffect
    dw offset EffectSetSpeed
SongSpeed label byte
; DATA: SongSpeed: workspace: set by ActivateResourceSlot, EffectSetSpeed at run time; initial bytes 01; read by TrackerTick
    db 01h
SongTickCount label byte
; DATA: SongTickCount: workspace: set by ActivateResourceSlot, TrackerTick at run time; initial bytes 01
    db 01h
SongOrderPos label word
; DATA: SongOrderPos: workspace: set by ActivateResourceSlot, EffectPatternBreak +2 at run time; zero initially
    db 00h, 00h
SongRow label word
; DATA: SongRow: workspace: set by ActivateResourceSlot, EffectPatternBreak +2 at run time; zero initially
    db 00h, 00h
ChannelPos label word
; DATA: ChannelPos: 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by MixChannel, ProcessChannelCell at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
ChannelEnd label word
; DATA: ChannelEnd: 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by MixChannel, ProcessChannelCell at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
ChannelInstrument label word
; DATA: ChannelInstrument: 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by ProcessChannelCell at run time; zero initially; read by MixChannel
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
ChannelEffect label word
; DATA: ChannelEffect: 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by ProcessChannelCell at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
ChannelStep label word
; DATA: ChannelStep: 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by ProcessChannelCell at run time; zero initially; read by MixChannel
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
ChannelNote label word
; DATA: ChannelNote: 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by ProcessChannelCell at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
ChannelVolume label word
; DATA: ChannelVolume: 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by EffectSetVolume, ProcessChannelCell +1 at run time; zero initially; read by MixChannel
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
ChannelVolumeSlide label word
; DATA: ChannelVolumeSlide: 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by EffectVolumeSlide, ProcessChannelCell at run time; zero initially; read by TrackerTick
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
ChannelPhase label word
; DATA: ChannelPhase: 4 x word per channel (index = channel offset 0,2,4,6); workspace: set by MixChannel, ProcessChannelCell at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
InstrumentTable label word
; DATA: instrument records: 31 x 16 bytes (see InstrumentTable comment in R3 header)
    db 00h, 00h
; Instrument record fields (16-byte records at InstrumentTable + 16*i, i = 0..30, built by
; ActivateResourceSlot): +0 InstrumentTable = length in bytes; +2 InstrumentVolume = finetune*256
; + volume (copied whole into ChannelVolume); +4 InstrumentLoopStart and +6 InstrumentLoopLength
; in bytes relative to the sample start (loop length <= 2 = one-shot); +8 InstrumentSampleOffset
; (0..15) and +0Ah InstrumentSampleSegment = far pointer to the 6-bit sample; +0Ch..0Fh unused.
; quirk: MixChannelWrap's stray store (ChannelEnd + 16*index) can overwrite fields here.
InstrumentVolume label word
; DATA: workspace: set by ActivateResourceSlot at run time; zero initially; read by ProcessChannelCell
    db 00h, 00h
InstrumentLoopStart label word
; DATA: workspace: set by ActivateResourceSlot at run time; zero initially; read by MixChannel
    db 00h, 00h
InstrumentLoopLength label word
; DATA: workspace: set by ActivateResourceSlot at run time; zero initially; read by MixChannel
    db 00h, 00h
InstrumentSampleOffset label word
; DATA: workspace: set by ActivateResourceSlot at run time; zero initially; read by MixChannel
    db 00h, 00h
InstrumentSampleSegment label word
; DATA: InstrumentTable records 0BD2h..0DC1h (31 x 16 bytes), tail from record 0 +0Ah
    db 486 dup(0)
SongLength label byte
; DATA: SongLength: workspace: set by ActivateResourceSlot at run time; zero initially; read by TrackerTick
    db 00h
PatternCount label byte
; DATA: PatternCount: workspace: set by ActivateResourceSlot at run time; zero initially
    db 00h
InstrumentCount label byte
; DATA: InstrumentCount: workspace: set by ActivateResourceSlot at run time; zero initially
    db 00h
PatternDataOffset label word
; DATA: PatternDataOffset: workspace: set by ActivateResourceSlot at run time; zero initially; read by TrackerTick
    db 00h, 00h
OrderTable label byte
; DATA: song order table: OrderTable[pos] = pattern number (SongLength entries used)
    db 128 dup(0)
IrqVectorTable label dword
; DATA: IrqVectorTable: dword per IRQ 0..3: FFFFFFFFh, FFFFFFFFh, CountSbIrq2, CountSbIrq3 (LEN also covers dw/dd rows)
    db 0FFh, 0FFh, 0FFh, 0FFh, 0FFh, 0FFh, 0FFh, 0FFh
    dd CountSbIrq2
    dd CountSbIrq3
; DATA: IrqVectorTable: dword per IRQ 4..5: FFFFFFFFh, CountSbIrq5 (LEN also covers dw/dd rows)
    db 0FFh, 0FFh, 0FFh, 0FFh
    dd CountSbIrq5
; DATA: IrqVectorTable: dword per IRQ 6..7: FFFFFFFFh, CountSbIrq7 (LEN also covers dw/dd rows)
    db 0FFh, 0FFh, 0FFh, 0FFh
    dd CountSbIrq7
IrqProbeCounts label byte
; DATA: IrqProbeCounts: byte per IRQ 0..7; incremented by the probe ISRs (IRQ 2, 3, 5, 7)
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
PicMaskSaved label byte
; DATA: PicMaskSaved: workspace: set by InitSoundDevices at run time; zero initially; read by DetectSoundBlaster, DspWriteChecked
    db 00h
SbIrqLine label byte
; DATA: SbIrqLine: workspace: set by DetectSoundBlaster at run time; zero initially; read by KeyboardIsr
    db 00h
SbSavedIrqOffset label word
; DATA: SbSavedIrqOffset: workspace: set by DetectSoundBlaster at run time; zero initially; read by KeyboardIsr
    db 00h, 00h
SbSavedIrqSegment label word
; DATA: SbSavedIrqSegment: workspace: set by DetectSoundBlaster at run time; zero initially; read by KeyboardIsr
    db 00h, 00h
PeriodTable label word
; DATA: PeriodTable: 35 x word MOD period values (0358h..0078h); constant: read by the pattern
; rewrite at loc_0425 (repne scasw over 36 words, so it reads past into StepTable[0] = 0071h;
; a match there gives index 36, the same as 'absent'), never written
    db 58h, 03h, 28h, 03h, 0FAh, 02h, 0D0h, 02h, 0A6h, 02h
    db 80h, 02h, 5Ch, 02h, 3Ah, 02h, 1Ah, 02h, 0FCh, 01h, 0E0h, 01h
    db 0C5h, 01h, 0ACh, 01h, 94h, 01h, 7Dh, 01h, 68h, 01h, 53h, 01h
    db 40h, 01h, 2Eh, 01h, 1Dh, 01h, 0Dh, 01h, 0FEh, 00h, 0F0h, 00h
    db 0E2h, 00h, 0D6h, 00h, 0CAh, 00h, 0BEh, 00h, 0B4h, 00h, 0AAh, 00h
    db 0A0h, 00h, 97h, 00h, 8Fh, 00h, 87h, 00h, 7Fh, 00h, 78h, 00h
StepTable label word
; DATA: note step table: 37 signed words, StepTable[n] for note n = 1..36 (index 0 unused)
    db 71h, 00h, 7Fh, 0FFh, 87h, 0FFh, 8Fh, 0FFh, 98h, 0FFh, 0A1h, 0FFh
    db 0ABh, 0FFh, 0B5h, 0FFh, 0C0h, 0FFh, 0CBh, 0FFh, 0D7h, 0FFh, 0E4h, 0FFh
    db 0F1h, 0FFh, 00h, 00h, 0Fh, 00h, 1Fh, 00h, 30h, 00h, 43h, 00h
    db 56h, 00h, 6Ah, 00h, 80h, 00h, 97h, 00h, 0AFh, 00h, 0C8h, 00h
    db 0E4h, 00h, 00h, 01h, 1Eh, 01h, 40h, 01h, 60h, 01h, 84h, 01h
    db 0ACh, 01h, 0D5h, 01h, 0FEh, 01h, 2Bh, 02h, 5Eh, 02h, 91h, 02h
    db 0C9h, 02h
AdlibLevelTable label byte
; DATA: AdLib attenuation table (OPL register 40h levels): SampleTimerIsr xlat with index
; (sample xor 80h) >> 1, 0..127; values 63 -> 7 (row spelled as text by the disassembler)
    db '?72/,*(', 27h, '&$'
; DATA: AdlibLevelTable continued; bytes 0F85h..0FEEh (values 7 -> 1) are unreachable
    db 23h, 22h, 21h, 21h, 20h, 1Fh, 1Eh, 1Eh, 1Dh, 1Ch, 1Ch, 1Bh
    db 1Bh, 1Ah, 1Ah, 19h, 19h, 19h, 18h, 18h, 17h, 17h, 17h, 16h
    db 16h, 16h, 15h, 15h, 15h, 15h, 14h, 14h, 14h, 14h, 13h, 13h
    db 13h, 13h, 12h, 12h, 12h, 12h, 11h, 11h, 11h, 11h, 11h, 10h
    db 10h, 10h, 10h, 10h, 0Fh, 0Fh, 0Fh, 0Fh, 0Fh, 0Fh, 0Eh, 0Eh
    db 0Eh, 0Eh, 0Eh, 0Eh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Ch
    db 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Bh, 0Bh, 0Bh, 0Bh, 0Bh
    db 0Bh, 0Bh, 0Bh, 0Ah, 0Ah, 0Ah, 0Ah, 0Ah, 0Ah, 0Ah, 0Ah, 0Ah
    db 09h, 09h, 09h, 09h, 09h, 09h, 09h, 09h, 09h, 08h, 08h, 08h
    db 08h, 08h, 08h, 08h, 08h, 08h, 08h, 08h, 07h, 07h, 07h, 07h
    db 07h, 07h, 07h, 07h, 07h, 07h, 07h, 07h, 06h, 06h, 06h, 06h
    db 06h, 06h, 06h, 06h, 06h, 06h, 06h, 06h, 06h, 05h, 05h, 05h
    db 05h, 05h, 05h, 05h, 05h, 05h, 05h, 05h, 05h, 05h, 04h, 04h
    db 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h
    db 04h, 04h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h
    db 03h, 03h, 03h, 03h, 03h, 03h, 02h, 02h, 02h, 02h, 02h, 02h
    db 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h
    db 01h, 01h, 01h, 01h, 01h, 01h, 01h, 01h, 01h, 01h, 01h, 01h
    db 01h, 01h, 01h, 01h, 01h, 01h, 01h, 01h
; DATA: padding/unused: no reference found (searched routine accessors); zero
    db 21 dup(0)
SfxPlayPos label word
; DATA: SfxPlayPos: workspace: set by SampleTimerIsr, SbIrqHandler +1 at run time; initial bytes FF FF
    db 0FFh, 0FFh
SfxBytesLeft label word
; DATA: SfxBytesLeft: workspace: set by SampleTimerIsr, SbIrqHandler +1 at run time; initial bytes 00 00 FF
    db 00h, 00h, 0FFh
; Sound-effect table: 11 records of 4 bytes at 1009h + 4*id: +0 SfxStart = offset in the
; sample bank (computed by InitSoundDevices as the running sum of the lengths), +2 SfxLength =
; length in bytes (image constants; id 6 has length 0 and no trigger). Read by StartSoundEffect.
SfxStart label word
; DATA: SfxTable: 11 x 4 bytes {src word, len word} at 1009h+4*k; record 0 src word
    db 00h, 00h
SfxLength label word
; DATA: SfxTable: record fields of records 0..10 (src/len words); read by StartSoundEffect
    db 8Eh, 18h, 00h, 00h, 80h, 1Ch, 00h, 00h, 5Eh, 23h, 00h, 00h
    db 0E6h, 19h, 00h, 00h, 0B2h, 0Ah, 00h, 00h, 12h, 09h, 00h, 00h
    db 00h, 00h, 00h, 00h, 0D2h, 35h, 00h, 00h, 0C4h, 06h, 00h, 00h
    db 86h, 1Ch, 00h, 00h, 2Eh, 0Eh
SpeakerSequencePtr label word
; DATA: SpeakerSequencePtr: word, FFFFh = idle; written by SpeakerTimerIsr, StartSoundEffect
    db 0FFh, 0FFh
; DATA: SpeakerSequence records: 13 x 10 bytes from 1037h+10*DL (StartSoundEffect)
    db 70h, 17h, 70h, 17h, 08h, 00h, 9Ch, 0FFh, 08h, 00h
    db 40h, 1Fh, 40h, 1Fh, 0Ah, 00h, 2Ch, 01h, 0Ah, 00h, 0E8h, 03h
    db 0E8h, 03h, 12h, 00h, 0D4h, 0FEh, 12h, 00h, 40h, 1Fh, 40h, 1Fh
    db 08h, 00h, 64h, 00h, 08h, 00h, 0E8h, 03h, 0E8h, 03h, 06h, 00h
    db 14h, 00h, 06h, 00h, 0Ah, 00h, 0Ah, 00h, 03h, 00h, 08h, 00h
    db 03h, 00h, 0Ah, 00h, 0Ah, 00h, 03h, 00h, 0F8h, 0FFh, 03h, 00h
    db 0E8h, 03h, 0E8h, 03h, 0Ah, 00h, 28h, 00h, 0Ah, 00h, 0E8h, 03h
    db 0E8h, 03h, 0Ah, 00h, 28h, 00h, 0Ah, 00h, 40h, 1Fh, 40h, 1Fh
    db 0Ah, 00h, 2Ch, 01h, 0Ah, 00h, 0E8h, 03h, 0E8h, 03h, 0Ah, 00h
    db 28h, 00h, 0Ah, 00h, 0E8h, 03h, 0E8h, 03h, 0Ah, 00h, 14h, 00h
    db 0Ah, 00h, 0E8h, 03h, 0E8h, 03h, 0Ah, 00h, 28h, 00h, 0Ah, 00h
MixSavedVolumeRow label word
; DATA: MixSavedVolumeRow: workspace: set by MixChannel at run time; zero initially
    db 00h, 00h
DmaPageA label byte
; DATA: DmaPageA: workspace: set by DetectSoundBlaster at run time; zero initially
    db 00h
DmaOffsetA label word
; DATA: DmaOffsetA: workspace: set by DetectSoundBlaster at run time; zero initially
    db 00h, 00h
DmaPageB label byte
; DATA: DmaPageB: workspace: set by DetectSoundBlaster at run time; zero initially
    db 00h
DmaOffsetB label word
; DATA: DmaOffsetB: workspace: set by DetectSoundBlaster at run time; zero initially
    db 00h, 00h
PlayBuffer label word
; DATA: PlayBuffer: word pointer, initial 10C9h (sample buffer A); set by SbIrqHandler
    db 0C9h, 10h
PlayDmaRecord label word
; DATA: PlayDmaRecord: workspace: set by SbIrqHandler at run time; initial bytes BB 10; read by StartSbBlock
    db 0BBh, 10h
MixBuffer label word
; DATA: MixBuffer: word pointer, initial 1171h (sample buffer B); read by MixChannel
    db 71h, 11h
MixDmaRecord label word
; DATA: MixDmaRecord: workspace: set by SbIrqHandler at run time; initial bytes BE 10
    db 0BEh, 10h
; DATA: sample buffer A: 168 bytes, PlayBuffer initially points here (DMA block)
    db 168 dup(0)
; DATA: sample buffer B: 168 bytes, MixBuffer initially points here (DMA block)
    db 168 dup(0)
; DATA: sample buffer C: 168 bytes, LinearDmaAddress fallback block; zero
    db 168 dup(0)
VolumeTable label byte
; DATA: volume table: VolumeTable[v*64+s] = (v*s)>>6, v = 0..64, s = 0..63
    db 3159 dup(0)
; DATA: padding/unused: no reference found
    db 1001 dup(0)
; DATA: table: 128 bytes, character per index ('1'..'0' at 02h..0Bh); no direct reference found
    db 2Dh, 2Dh, 31h, 32h, 33h, 34h, 35h, 36h, 37h, 38h, 39h, 30h
    db 2Dh, 2Dh, 2Dh, 2Dh, 41h, 2Dh, 45h, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 41h, 2Dh, 44h, 46h, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 43h, 2Dh
    db 42h, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
; SavedInt03Segment (word): segment of the INT 03h vector, copied by SwapInt08Int09Vectors on
; each call. It has no reader: the INT 03h vector is never restored from it.
SavedInt03Segment label word
; Written by SwapInt08Int09Vectors (INT 03h segment) and never read.
; DATA: workspace: written by SwapInt08Int09Vectors (INT 03h segment), never read; zero
    db 00h, 00h
TextByteColumn label word
; DATA: TextByteColumn: workspace: set by DrawFontChar, ShowCreditsScreen +1 at run time; zero initially
    db 00h, 00h
TextRowOffset label word
; DATA: TextRowOffset: workspace: set by ShowCreditsScreen, ShowLateYearCredits at run time; zero initially; read by DrawFontChar
    db 00h, 00h
; DATA: text
    db 'YOU MUST RUN THE GAME WITH THE ORIGINAL DISK #1 IN ANY DRIVE! err.#$'
ProtectionHead label byte
; DATA: workspace: set by UnusedProtectionDiskProbe at run time; zero initially
    db 00h
ProtectionCylinder label byte
; DATA: workspace: set by UnusedProtectionDiskProbe at run time; zero initially
    db 00h
ProtectionDrive label byte
; DATA: workspace: set by UnusedProtectionCheck at run time; zero initially; read by UnusedProtectionDiskProbe
    db 00h
ProtectionSigWord0 label word
; DATA: workspace: part of the sector buffer filled by the disk read of UnusedProtectionDiskProbe (unreachable); read by UnusedProtectionDiskProbe; zero initially
    db 00h, 00h
ProtectionSigWord1 label word
; DATA: workspace: part of the sector buffer filled by the disk read of UnusedProtectionDiskProbe (unreachable); read by UnusedProtectionDiskProbe; zero initially
    db 1022 dup(0)
ProtectionProbeStage label byte
; DATA: workspace: set by UnusedProtectionDiskProbe at run time; zero initially
    db 00h
ProtectionProbeDetail label word
; DATA: workspace: set by UnusedProtectionDiskProbe at run time; zero initially
    db 00h, 00h
ProtectionBestStage label byte
; DATA: workspace: set by UnusedProtectionDiskProbe at run time; zero initially; read by UnusedProtectionCheck
    db 00h
ProtectionBestDetail label word
; DATA: workspace: set by UnusedProtectionDiskProbe at run time; zero initially; read by UnusedProtectionCheck
    db 00h, 00h
ProtectionMediaFlag label byte
; DATA: workspace: set by UnusedProtectionCheck, UnusedProtectionDiskProbe at run time; zero initially
    db 00h
DecimalLeadingZeroFlag label byte
; DATA: workspace: set by PrintDecimalWord at run time; zero initially
    db 00h
Energy label byte
; DATA: Energy: workspace: set by DrainPlayerEnergy, ProcessPlayerContacts +3 at run time; zero initially; read by UpdateHud
    db 00h, 00h
Lives label byte
; DATA: Lives: workspace: set by ProgramEntry, TriggerPlayerRespawnCore at run time; zero initially; read by UpdateHud
    db 00h
JoystickInhibit label byte
; Nonzero makes ReadJoystickTimes fail. Only CalibrateJoystick writes it (0): always 0.
; DATA: workspace: set by CalibrateJoystick at run time; zero initially; read by ReadJoystickTimes
    db 00h
JoystickTimeout label word
; Iteration limit of the ReadJoystickTimes timing loop (320h while calibrating).
; DATA: workspace: set by CalibrateJoystick at run time; zero initially; read by ReadJoystickTimes
    db 00h, 00h
JoyLeftLimit label word
; Joystick X count at or below which InputLeft is set (3/4 of the centre count).
; DATA: workspace: set by CalibrateJoystick at run time; zero initially; read by PollInputState
    db 00h, 00h
JoyUpLimit label word
; Joystick Y count at or below which InputUp is set (3/4 of the centre count).
; DATA: workspace: set by CalibrateJoystick at run time; zero initially; read by PollInputState
    db 00h, 00h
JoyDownLimit label word
; Joystick Y count at or above which InputDown is set (5/4 of the centre count).
; DATA: workspace: set by CalibrateJoystick at run time; zero initially; read by PollInputState
    db 00h, 00h
JoyRightLimit label word
; Joystick X count at or above which InputRight is set (3/2 of the centre count).
; DATA: workspace: set by CalibrateJoystick at run time; zero initially; read by PollInputState
    db 00h, 00h
JoystickShift label byte
; Port 201h bit shift of the joystick used: 0 = A, 2 = B, FFh = none.
; DATA: workspace: set by CalibrateJoystick at run time; zero initially; read by ReadJoystickTimes
    db 00h
JoyCalibrateTries label byte
; CalibrateJoystick attempts left (3 at start).
; DATA: workspace: set by CalibrateJoystick at run time; zero initially
    db 00h
JoyShiftA label byte
; Shift chosen when joystick A's axis bits are quiet (0 initially); swapped with JoyShiftB after
; a failed calibration attempt.
; DATA: workspace: set by CalibrateJoystick at run time; zero initially
    db 00h
JoyShiftB label byte
; Shift chosen when only joystick B's axis bits are quiet (2 initially).
; DATA: workspace: set by CalibrateJoystick at run time; initial bytes 02
    db 02h
InputFire label byte
; Logical fire: attack in play; confirm/skip in the map, game over and button waits. 0 or FFh
; live, 0 or 1 in demo playback (consumers test nonzero or bit 0).
; DATA: workspace: set by PollInputState, ReadJoystickTimes at run time; zero initially; read by RunGameOverScreen, ShowCreditsTimed +3
    db 00h
InputLook label byte
; Logical look (keypad 5, joystick button 2): in UpdatePlayerStateIdle it acts like holding left
; and right together (look-around animation 13h, camera pan) and suppresses idle animation 10h.
; DATA: workspace: set by PollInputState, ReadJoystickTimes at run time; zero initially; read by UpdatePlayerStateCharge, UpdatePlayerStateIdle +1
    db 00h
InputUp label byte
; Logical up: jump (state 2); held at a bounce: higher bounce (CheckPlayerBossContact,
; ProcessPlayerContacts, UpdateLevel5Sequence); alt-mode flight momentum (UpdatePlayer).
; DATA: workspace: set by PollInputState at run time; zero initially; read by CheckPlayerBossContact, ProcessPlayerContacts +3
    db 00h
InputDown label byte
; Logical down: crouch (state 5); with left/right state 4 (UpdatePlayerStateCharge); with fire
; attack state 7; alt-mode flight momentum (UpdatePlayer, UpdatePlayerRenderSlot).
; DATA: workspace: set by PollInputState at run time; zero initially; read by UpdatePlayer, UpdatePlayerRenderSlot
    db 00h
InputRight label byte
; Logical right. Right with left: index 24..31 of InputAnimTable (idle, look-around).
; DATA: workspace: set by PollInputState at run time; zero initially; read by UpdatePlayer, UpdatePlayerStateCharge +2
    db 00h
InputLeft label byte
; Logical left.
; DATA: workspace: set by PollInputState at run time; zero initially; read by UpdatePlayer, UpdatePlayerStateCharge +2
    db 00h
; LastFrameTick (word): TimerTickCount stored by WaitSoundTicks at the end of each frame wait;
; the next frame ends 3 ticks later. Only WaitSoundTicks reads and writes it.
LastFrameTick label word
; DATA: workspace: set by WaitSoundTicks at run time; zero initially
    db 00h, 00h
; SlowTickCount (low word) / SlowTickCountHigh: 32-bit count of slow ticks (every 4th timer tick,
; 18.2 Hz; 16.4 Hz with AdLib), incremented by loc_17C0 even during DOS calls, so it is wall
; clock time. Reset by RunFrontEnd (both words) and RunGameOverScreen (low word). Readers of the
; low word: the front-end attract timeout (>= 10Eh), the game-over timeout (>= 276h), the unused
; ShowCreditsTimed (>= 168h, then sets 870h) and the player idle animation choice in
; UpdatePlayerStateIdle (SlowTickCount & 1FFh against the pairs at 79E0h). The high word is
; never read.
SlowTickCount label word
; DATA: workspace: set by RunFrontEnd, RunGameOverScreen +3 at run time; zero initially; read by UpdatePlayerStateCharge, UpdatePlayerStateIdle +1
    db 00h, 00h
SlowTickCountHigh label word
; DATA: workspace: set by RunFrontEnd, SampleTimerIsr +1 at run time; zero initially
    db 00h, 00h
KeyDownTable label byte
; DATA: KeyDownTable: workspace: set by KeyboardIsr at run time; zero initially; read by TryShowCredits, TryShowIntroKeyed
    db 00h, 00h
KeyDown1 label byte
; Scan code 02h ('1'): front end MODE request.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by RunFrontEnd; zero initially
    db 00h
KeyDown2 label byte
; Scan code 03h ('2'): front end ENTER CODE request.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by RunFrontEnd; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h
KeyDownQ label byte
; Scan code 10h (Q; A on AZERTY): up.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h
KeyDownW label byte
; Scan code 11h (W; Z on AZERTY): Ctrl+Alt+W credits gate (TryShowCredits).
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by TryShowCredits; zero initially
    db 00h
KeyDownE label byte
; Scan code 12h (E): Ctrl+Alt+E intro-picture gate (TryShowIntroKeyed).
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by TryShowIntroKeyed; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h
KeyDownP label byte
; Scan code 19h (P): the pause (WaitWhilePaused).
; DATA: KeyDownTable[19h], the P key (KeyboardIsr): the pause in WaitWhilePaused
    db 00h, 00h, 00h
KeyDownEnter label byte
; Scan code 1Ch (Enter, also keypad Enter): fire; MODE confirm, ENTER CODE cancel.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState, RunFrontEnd; zero initially
    db 00h
KeyDownCtrl label byte
; Scan code 1Dh (left or right Ctrl): credits and intro-picture gates.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by TryShowCredits, TryShowIntroKeyed; zero initially
    db 00h
KeyDownA label byte
; Scan code 1Eh (A; Q on AZERTY): down.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
KeyDownL label byte
; Scan code 26h (L): left.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h
KeyDownSemicolon label byte
; Scan code 27h (';'; M on AZERTY): right.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h, 00h
KeyDownSc29 label byte
; Scan code 29h (` on US, the key left of 1): up.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h, 00h
KeyDownSc2B label byte
; Scan code 2Bh (\ on US): left.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h
KeyDownAlt label byte
; Scan code 38h (left or right Alt): credits and intro-picture gates.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by TryShowCredits, TryShowIntroKeyed; zero initially
    db 00h
KeyDownSpace label byte
; Scan code 39h (Space): fire; front end MODE request; MODE confirm, ENTER CODE cancel.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState, RunFrontEnd; zero initially
    db 00h, 00h
KeyDownF1 label byte
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by UpdatePlayer; zero initially
    db 00h
KeyDownF2 label byte
; Scan code 3Ch (F2): give up (UpdatePlayer sets EndSignal = 1: game over).
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by UpdatePlayer; zero initially
    db 00h, 00h
KeyDownF4 label byte
; Scan code 3Eh (F4): ends WaitForButtonPressRelease like fire (read live, not logged).
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by WaitForButtonPressRelease; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
KeyDownUp label byte
; Scan code 48h (Up, keypad 8): up.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h, 00h
KeyDownPadMinus label byte
; Scan code 4Ah (keypad -): down.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h
KeyDownLeft label byte
; Scan code 4Bh (Left, keypad 4): left.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h
KeyDownPad5 label byte
; Scan code 4Ch (keypad 5): look (InputLook).
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h
KeyDownRight label byte
; Scan code 4Dh (Right, keypad 6): right.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h
KeyDownPadPlus label byte
; Scan code 4Eh (keypad +): right.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h, 00h
KeyDownDown label byte
; Scan code 50h (Down, keypad 2): down.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h
KeyDownF11 label byte
; Scan code 57h (F11): fire.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 29 dup(0)
KeyDownSc74 label byte
; Scan code 74h (no key on a standard AT keyboard): fire.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h, 00h, 00h, 00h, 00h
KeyDownSc79 label byte
; Scan code 79h (no key on a standard AT keyboard): right.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h
KeyDownSc7A label byte
; Scan code 7Ah (no key on a standard AT keyboard; FAh ACK bytes clear it): left.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h
KeyDownSc7B label byte
; Scan code 7Bh (no key on a standard AT keyboard): down.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h
KeyDownSc7C label byte
; Scan code 7Ch (no key on a standard AT keyboard): up.
; DATA: state: key flag (FFh while down), written by KeyboardIsr through KeyDownTable[scan & 7Fh]; read by PollInputState; zero initially
    db 00h, 00h, 00h, 00h
LastScanCode label byte
; DATA: LastScanCode: workspace: set by KeyboardIsr, ProgramEntry +2 at run time; zero initially; read by PollInputState
    db 00h
NextFreeSegment label word
; DATA: NextFreeSegment: workspace: set by ActivateResourceSlot, CheckVgaAdapter +17 at run time; zero initially; read by RestoreSceneryMap, RunCallbackMapScreen +3
    db 00h, 00h
DosCallActive label byte
; DATA: DosCallActive: workspace: set by KeyboardIsr at run time; zero initially; read by SampleTimerIsr, SpeakerTimerIsr
    db 00h
RawLoadInProgress label byte
; DATA: RawLoadInProgress: workspace: set by LoadRawFile, LoadSqzFile at run time; zero initially
    db 00h
DemoPlayback label byte
; 0 = live input, recorded into InputLog; 1 = the attract demo replays InputLog (set by
; RunFrontEnd's attract path, cleared on every RunFrontEnd entry). No other value is written.
; DATA: workspace: set by RunFrontEnd at run time; zero initially; read by ActivateResourceSlot, PollInputState +2
    db 00h
InputLogCursor label word
; Byte offset of the next InputLog entry (0, 2, ... 7FCh). Recording stops at 7FCh.
; DATA: workspace: set by PollInputState, RunFrontEnd at run time; zero initially
    db 00h, 00h
DemoInputValue label byte
; Playback: value of the current InputLog entry.
; DATA: workspace: set by PollInputState, RunFrontEnd at run time; zero initially
    db 00h
DemoRepeatCount label byte
; Playback: polls left for DemoInputValue before the next entry is read.
; DATA: workspace: set by PollInputState, RunFrontEnd at run time; zero initially
    db 00h
StartupDacTable label byte
; DATA: DAC table: 16 x (R, G, B) 6-bit entries loaded into DAC 0..15 by SetStartupPalette
; (via SetDacBlock0To15IfFlag): black, black, three greens, then a yellow-to-brown ramp. Constant.
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 3Ch, 00h, 00h, 3Ch
    db 00h, 00h, 3Ch, 00h, 3Ch, 3Ch, 1Ch, 3Ch, 3Ch, 0Ch, 3Ch, 38h
    db 00h, 38h, 30h, 00h, 34h, 2Ch, 00h, 34h, 24h, 00h, 2Ch, 24h
    db 00h, 24h, 1Ch, 00h, 20h, 18h, 00h, 18h, 14h, 00h, 14h, 10h
    db 00h
PictureSegment label word
; DATA: PictureSegment: workspace: set by ShowIntroPicture, TryShowIntroKeyed at run time; initial non-zero bytes
    db 00h, 00h, 00h, 01h, 02h, 03h, 04h, 05h, 06h, 07h, 08h, 09h
    db 0Ah, 0Bh, 0Ch, 0Dh, 0Eh, 0Fh, 00h
RandomSeed label word
; DATA: RandomSeed: workspace: set by StepRandomSeed at run time; initial non-zero bytes
    db 34h, 12h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
; DATA: text
    db 'YEAAA > > >', 0
; DATA: text
    db 'MY GAME IS STILL WORKING IN', 0
; DATA: text: credits line " <<" (string of the credits screen text above)
    db 20h, 3Ch, 3Ch, 00h
; DATA: text
    db 'PROGRAMMED IN 1992 ON AT >286 12MHZ>', 0
; DATA: text
    db '> > > ENJOY OLDIES<<', 0
; DATA: text
    db 'CODER> DESIGNER AND ARTIST DIRECTOR>', 0
; DATA: text
    db 'ERIC ZMIRO', 0
; DATA: text
    db '>MAIN GRAPHICS AND BACKGROUND>', 0
; DATA: text
    db 'FRANCIS FOURNIER', 0
; DATA: text
    db '>MONSTERS AND HEROS>', 0
; DATA: text
    db 'LYES  BELAIDOUNI', 0
; DATA: text
    db 'THANKS TO', 0
; DATA: text
    db 'CRISTELLE> GIL ESPECHE AND CORINNE>', 0
; DATA: text
    db 'SEBASTIEN BECHET AND OLIVIER AKA DELTA>', 0
; DATA: text
    db 'LEVELI.SQZ', 0
; DATA: text
    db 'LEVELH.SQZ', 0
; DATA: text
    db 'LEVELI.SQZ', 0
; DATA: padding/unused: no reference found (searched routine accessors)
    db 00h
; DATA: text
    db 'SPRITES.SQZ', 0
; DATA: text
    db 'FATAL! : Video not 100% compatible VGA !$'
AttributePaletteRegs label byte
; EGA attribute-controller palette registers 0..15 (identity) and the overscan colour (0), set
; with INT 10h AX=1002h by SetLevelVideoMode.
; DATA: table: 16 palette registers + overscan, constant
    db 00h, 01h, 02h, 03h, 04h, 05h, 06h, 07h, 08h, 09h, 0Ah, 0Bh
    db 0Ch, 0Dh, 0Eh, 0Fh, 00h
SecretCellTotal label word
; Percent denominator part: secret-cell records of the level (ApplySecretTilePatches count).
; LoadLevel: zeroed for 0..0Ah, halved above 0Ah, doubled for 0..9 when WarpLevelTable != FFh.
; DATA: SecretCellTotal: workspace: set by ApplySecretTilePatches, LoadLevel at run time; zero initially; read by RenderTallyPercent
    db 00h, 00h
SecretCellsRevealed label word
; Percent numerator part: cell-change (secret) records revealed (ApplyCellChangeRecord + 1 each).
; Zeroed by LoadLevel for levels 0..0Ah, kept above 0Ah and across respawns.
; DATA: workspace: set by ApplyCellChangeRecord, LoadLevel +1 at run time; zero initially; read by RenderTallyPercent
    db 00h, 00h
LevelItemTotal label word
; Percent denominator part: effect sources with rebased frame 6Eh..75h or 80h..0DBh (tally
; items). Same zero/halve/double rules as SecretCellTotal.
; DATA: LevelItemTotal: workspace: set by LoadLevel at run time; zero initially; read by RenderTallyPercent
    db 00h, 00h
LevelItemsCollected label word
; Percent numerator part: tally items collected that came from an effect source (pool record
; +9 != FFFFh). Zeroed by LoadLevel for levels 0..0Ah, kept above 0Ah and across respawns.
; quirk: with the score pop-up slots full the source is not freed, so this can exceed LevelItemTotal.
; DATA: workspace: set by LoadLevel, ProcessPlayerContacts at run time; zero initially; read by RenderTallyPercent
    db 00h, 00h
VgaProbePalette label byte
; DAC block 16 x (R, G, B), 6-bit, same layout as the level palettes below. CheckVgaAdapter writes
; its first 10 colours to DAC 40h..49h and reads them back (VGA probe); no other reader.
; DATA: palette: 48 bytes
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 10h, 28h, 38h, 28h, 00h, 08h, 05h, 05h, 05h, 38h, 30h, 08h
    db 00h, 18h, 10h, 08h, 20h, 0Ch, 08h, 30h, 18h, 10h, 10h, 10h
    db 18h, 18h, 18h, 20h, 20h, 20h, 28h, 28h, 28h, 38h, 38h, 38h
LevelPaletteBank label byte
; Level palettes: 16 x (R, G, B) 6-bit DAC values per 48-byte block, selected per level through
; LevelPaletteTable (ds:2D00) and loaded into DAC 0..15. One block (2C2Ch) has no table entry.
; DATA: palette: ds:2AACh, levels 6h, Fh
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 18h, 18h, 24h, 28h, 00h, 08h, 00h, 00h, 00h, 38h, 30h, 08h
    db 18h, 1Ch, 2Ch, 18h, 24h, 2Ch, 28h, 30h, 38h, 34h, 20h, 14h
    db 00h, 18h, 14h, 00h, 24h, 1Ch, 14h, 34h, 2Ch, 3Ch, 3Ch, 38h
; DATA: palette: ds:2ADCh, levels 8h, 9h, Eh
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 0Ch, 08h, 14h, 28h, 00h, 08h, 00h, 00h, 00h, 38h, 30h, 08h
    db 00h, 0Eh, 00h, 00h, 14h, 00h, 00h, 1Ah, 00h, 0Ch, 0Ah, 02h
    db 14h, 18h, 14h, 1Ch, 20h, 20h, 2Ch, 28h, 2Ch, 3Ch, 3Ch, 38h
; DATA: palette: ds:2B0Ch, levels 4h
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 10h, 28h, 38h, 28h, 00h, 08h, 04h, 04h, 00h, 38h, 30h, 08h
    db 18h, 00h, 00h, 28h, 04h, 00h, 3Ch, 14h, 00h, 34h, 20h, 14h
    db 20h, 14h, 24h, 28h, 1Ch, 3Ch, 2Ch, 2Ch, 3Ch, 34h, 38h, 3Ch
; DATA: palette: ds:2B3Ch, levels 7h
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 10h, 28h, 38h, 28h, 00h, 08h, 04h, 04h, 04h, 38h, 30h, 08h
    db 00h, 10h, 10h, 00h, 20h, 10h, 08h, 30h, 08h, 14h, 08h, 00h
    db 00h, 18h, 14h, 00h, 24h, 1Ch, 14h, 34h, 2Ch, 3Ch, 3Ch, 3Ch
; DATA: palette: ds:2B6Ch, levels 5h
    db 00h, 00h, 00h, 3Ch, 24h, 14h, 2Ch, 0Ch, 00h, 1Ch, 08h, 04h
    db 3Ch, 30h, 28h, 28h, 00h, 08h, 04h, 04h, 04h, 3Ch, 2Ch, 08h
    db 08h, 18h, 00h, 18h, 20h, 0Ch, 28h, 2Ch, 10h, 34h, 18h, 10h
    db 24h, 08h, 18h, 2Ch, 18h, 24h, 34h, 24h, 30h, 3Ch, 34h, 38h
; DATA: palette: ds:2B9Ch, levels 3h
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 10h, 28h, 38h, 28h, 00h, 08h, 04h, 04h, 04h, 38h, 30h, 08h
    db 00h, 14h, 14h, 00h, 20h, 14h, 08h, 30h, 1Ch, 34h, 20h, 14h
    db 04h, 08h, 1Ch, 10h, 14h, 30h, 14h, 24h, 38h, 2Ch, 34h, 3Ch
; DATA: palette: ds:2BCCh, levels 2h
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 28h, 34h, 3Ch, 28h, 00h, 08h, 04h, 04h, 04h, 38h, 30h, 08h
    db 00h, 14h, 18h, 00h, 20h, 1Ch, 00h, 30h, 28h, 08h, 14h, 0Ch
    db 14h, 1Ch, 14h, 20h, 28h, 20h, 28h, 30h, 28h, 38h, 3Ch, 38h
; DATA: palette: ds:2BFCh, levels 0h
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 24h, 28h, 3Ch, 28h, 00h, 08h, 04h, 04h, 04h, 38h, 30h, 08h
    db 00h, 18h, 10h, 08h, 20h, 0Ch, 08h, 30h, 18h, 14h, 10h, 0Ch
    db 1Ch, 18h, 14h, 24h, 20h, 1Ch, 2Ch, 28h, 24h, 3Ch, 38h, 34h
; DATA: palette: ds:2C2Ch, no LevelPaletteTable entry and no other reader (unused)
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 2Ch, 28h, 3Ch, 28h, 00h, 08h, 04h, 04h, 04h, 38h, 30h, 08h
    db 1Ch, 00h, 14h, 2Ch, 14h, 1Ch, 3Ch, 1Ch, 1Ch, 0Ch, 10h, 18h
    db 10h, 14h, 20h, 14h, 1Ch, 2Ch, 1Ch, 28h, 34h, 2Ch, 38h, 3Ch
; DATA: palette: ds:2C5Ch, levels 1h
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 10h, 28h, 38h, 28h, 00h, 08h, 00h, 00h, 00h, 38h, 30h, 08h
    db 00h, 18h, 10h, 08h, 20h, 0Ch, 08h, 30h, 18h, 10h, 10h, 10h
    db 18h, 18h, 18h, 20h, 20h, 20h, 28h, 28h, 28h, 38h, 38h, 38h
; DATA: palette: ds:2C8Ch, levels Ah, Bh, Ch
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 10h, 28h, 38h, 28h, 00h, 08h, 00h, 00h, 00h, 38h, 30h, 08h
    db 00h, 14h, 00h, 00h, 20h, 00h, 08h, 30h, 08h, 34h, 20h, 14h
    db 1Ch, 08h, 08h, 28h, 14h, 14h, 3Ch, 28h, 28h, 38h, 38h, 38h
; DATA: palette: ds:2CBCh, levels Dh
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 10h, 28h, 38h, 28h, 00h, 08h, 00h, 00h, 00h, 38h, 30h, 08h
    db 00h, 14h, 00h, 00h, 20h, 00h, 08h, 30h, 08h, 34h, 20h, 14h
    db 14h, 18h, 1Ch, 1Ch, 20h, 24h, 28h, 28h, 2Ch, 38h, 38h, 38h
WindRandA label byte
; DATA: WindRandA: workspace: set by NextWindRandom, ProgramEntry at run time; initial bytes 05
    db 05h
WindRandB label byte
; DATA: WindRandB: workspace: set by NextWindRandom, ProgramEntry at run time; initial bytes 22
    db 22h
WindRandC label byte
; DATA: WindRandC: workspace: set by NextWindRandom, ProgramEntry at run time; initial bytes 86
    db 86h
WindRandWord label word
; DATA: WindRandWord: workspace: set by NextWindRandom, ProgramEntry at run time; initial bytes 8D E5
    db 8Dh, 0E5h
ExpandDstSegment label word
; DATA: ExpandDstSegment: workspace: set by LoadSpriteSheet at run time; zero initially
    db 00h, 00h
ExpandSrcSegment label word
; DATA: ExpandSrcSegment: workspace: set by LoadSpriteSheet at run time; zero initially
    db 00h, 00h
MapRows label byte
; DATA: MapRows: workspace: set by LoadLevelTileSet at run time; zero initially; read by ScrollViewDown, SpawnChildOnPlayerBox +3
    db 00h
WarpLevelTable label byte
; Consumers: UpdateLevelState (LevelEndMode >= 2: forward lookup for levels < 0Ah, unbounded
; reverse scan for levels >= 0Ah) and LoadLevel (entry != FFh doubles the percent totals).
; Entry 6 = 00h is never a warp destination with the shipped data (no type-102h source in
; LEVEL7, no frame-137h emitter outside level 9); it marks stage 6 as two-part for the totals.
; DATA: WarpLevelTable: level slot 0..9 -> level/map id (0Ah..0Eh); 0FFh = none
    db 0FFh, 0Ch, 0Bh, 0Ah, 0FFh, 0FFh, 00h, 0FFh, 0FFh, 0Eh
LevelPaletteTable label word
; DATA: LevelPaletteTable: initialized state: read by CheckVgaAdapter, SetLevelPalette +3; no direct writer found; initial non-zero bytes
    db 0FCh, 2Bh, 5Ch, 2Ch, 0CCh, 2Bh, 9Ch, 2Bh, 0Ch, 2Bh, 6Ch, 2Bh
    db 0ACh, 2Ah, 3Ch, 2Bh, 0DCh, 2Ah, 0DCh, 2Ah, 8Ch, 2Ch, 8Ch, 2Ch
    db 8Ch, 2Ch, 0BCh, 2Ch, 0DCh, 2Ah, 0ACh, 2Ah
LevelMusicSlot label byte
; Resource slot activated by LevelRestart before LoadLevel (CurrentLevel 0..0Fh): the level's
; music module (0 PRES, 4 GLACE, 9 MINES, 0Ah MYSTERY, 0Dh MONSTER, 0Eh FINAL, 10h KOOL).
; DATA: table: resource slot per level, LevelMusicSlot[level] (16 x byte); read by LevelRestart
    db 09h, 09h, 00h, 00h, 00h, 0Dh, 04h, 04h, 0Ah, 0Dh, 10h, 10h
    db 10h, 09h, 0Eh, 04h
LevelMapRowsTable label byte
; DATA: LevelMapRowsTable: initialized state: read by LoadLevelTileSet; no direct writer found; initial non-zero bytes
    db 31h, 68h, 31h, 2Dh, 80h, 80h, 80h, 56h, 6Eh, 0Ch, 18h, 33h
    db 33h, 26h, 0ADh, 54h
LevelScriptTable label word
; DATA: LevelScriptTable: initialized state: read by LoadLevel, ResetLevelState; no direct writer found; initial non-zero bytes
    db 60h, 2Dh, 60h, 2Dh, 60h, 2Dh, 60h, 2Dh, 60h, 2Dh, 60h, 2Dh
    db 60h, 2Dh, 60h, 2Dh, 60h, 2Dh, 60h, 2Dh, 60h, 2Dh, 60h, 2Dh
    db 60h, 2Dh, 60h, 2Dh, 60h, 2Dh, 76h, 2Dh, 0FFh, 0FFh, 0B8h, 01h
    db 01h, 00h, 28h, 00h, 70h, 03h, 06h, 00h, 64h, 00h, 28h, 05h
    db 01h, 00h, 0FFh, 00h, 0FFh, 0FFh, 0B8h, 01h, 01h, 00h, 28h, 00h
    db 70h, 03h, 06h, 00h, 64h, 00h, 28h, 05h, 01h, 00h, 0FFh, 00h
    db 0FFh, 0FFh
CurrentLevel label byte
; DATA: CurrentLevel: workspace: set by LoadLevel, ProcessPlayerContacts +2 at run time; initial non-zero bytes; read by BuildDecorList, CheckVgaAdapter +16
    db 00h, 4Ch, 45h, 56h, 45h, 4Ch
LevelFileChar label byte
; DATA: text
    db '0.SQZ', 0
BackFileCharTable label byte
; 16 ASCII digits, one per level: the backdrop BACK<digit>.SQZ (levels 0,1,2,9,0Eh '0'; 3,4,5
;   '1';
; 6,0Fh '2'; 7,8 '3'; 0Ah..0Ch '4'; 0Dh '5'). The last four bytes of the 20-byte row are not
;   table
; entries: they are the text "BACK" of the file name template that starts at
;   BackFileCharTable+16.
; DATA: table: back-file character per level (BackFileCharTable[level], 16 entries, then the text 'BACK' of the name template); read by LoadLevel
    db 30h, 30h, 30h, 31h, 31h, 31h, 32h, 33h, 33h, 30h, 34h, 34h
    db 34h, 35h, 30h, 32h, 42h, 41h, 43h, 4Bh
BackFileChar label byte
; DATA: text
    db '0.SQZ', 0
ScreenRowBytes label word
; DATA: ScreenRowBytes: workspace: set by DrawSpriteObjects at run time; initial bytes 28 00 00 00
    db 28h, 00h, 00h, 00h
SpriteDataSegment label word
; DATA: SpriteDataSegment: workspace: set by LoadSpriteSheet at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h
RingTileOffset label word
; DATA: RingTileOffset: workspace: set by ComputeRingTileOffset at run time; zero initially; read by AnimateTiles, CopyRingWindowToPage +4
    db 00h, 00h
ScriptPointer label word
; DATA: ScriptPointer: workspace: set by LoadLevel, ResetLevelState +1 at run time; zero initially
    db 00h, 00h
ScriptFrameCounter label word
; DATA: ScriptFrameCounter: workspace: set by LoadLevel, ResetLevelState +1 at run time; zero initially
    db 00h, 00h
IrisSpeed label word
; DATA: IrisSpeed: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h
IrisSpeedCounter label word
; DATA: IrisSpeedCounter: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h
IrisBottomRow label word
; First (bottom) scanline of the iris blackout: max(2 * IrisCenterY, 0F0h), unsigned compare.
; DATA: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h
IrisCenterY label word
; DATA: IrisCenterY: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h
IrisCenterX label word
; DATA: IrisCenterX: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h
IrisSpanX label word
; Right edge X of the visible span on the current scan row (starts at IrisCenterX; updated at
; each row that matches the next accepted point).
; DATA: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h
IrisPrevPointY label word
; Y of the last accepted iris point; a point is accepted only below it and IrisBottomRow
; (strictly decreasing Y). Reset to 7D0h every iris frame.
; DATA: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h
IrisAngleIndex label word
; DATA: IrisAngleIndex: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h
IrisRadius label word
; DATA: IrisRadius: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h
IrisScanRow label word
; Scan row counter of the iris: IrisBottomRow down to 1 (row 0 is never processed).
; The two bytes after the word are never referenced.
; DATA: workspace: set by RunIrisClose at run time; zero initially
    db 00h, 00h, 00h, 00h
DisplayPage label word
; DATA: DisplayPage: workspace: set by CheckVgaAdapter, FlipDisplayPage +2 at run time; zero initially; read by ClearDisplayPage, ClearStaggeredBlocks +5
    db 00h, 00h
DrawPage label word
; DATA: DrawPage: workspace: set by CheckVgaAdapter, FlipDisplayPage +2 at run time; zero initially; read by BlackoutSpan, ClearBonusLetterRow +15
    db 00h, 00h
LevelSegment label word
; DATA: LevelSegment: workspace: set by LoadLevel, ProgramEntry +4 at run time; zero initially; read by AnimateTiles, ApplyCellChangeRecord +20
    db 00h, 00h
TileSheetSegment label word
; DATA: TileSheetSegment: workspace: set by LoadLevel at run time; zero initially; read by UploadSpriteTiles
    db 00h, 00h, 00h, 00h
PrevCameraCol label word
; DATA: PrevCameraCol: workspace: set by ApplyCellChangeRecord, ClassifyTileCache +5 at run time; zero initially
    db 00h, 00h
PrevCameraRow label word
; DATA: PrevCameraRow: workspace: set by RedrawOverlayTiles at run time; zero initially
    db 00h, 00h
CameraCol label word
; DATA: CameraCol: workspace: set by EnterLevelView, RunGameOverScreen +4 at run time; zero initially; read by AnimateTiles, ApplyCellChangeRecord +21
    db 00h, 00h
CameraRow label word
; DATA: CameraRow: workspace: set by EnterLevelView, RunGameOverScreen +4 at run time; zero initially; read by AnimateTiles, ApplyCellChangeRecord +16
    db 00h, 00h
ColumnRing label word
; DATA: ColumnRing: workspace: set by EnterLevelView, ScrollViewLeft +1 at run time; zero initially; read by AnimateTiles, CopyRingWindowToPage +5
    db 00h, 00h
RowRing label word
; DATA: RowRing: workspace: set by EnterLevelView, ScrollViewDown +1 at run time; zero initially; read by ComputeRingTileOffset, CopyRingWindowToPage
    db 00h, 00h
SpriteRelY label word
; DATA: SpriteRelY: workspace: set by DrawSpriteObjects at run time; zero initially
    db 00h, 00h
CurrentObject label word
; DATA: CurrentObject: workspace: set by DrawSpriteObjects at run time; zero initially
    db 00h, 00h, 00h, 00h
VisibleTileFlags label byte
; DATA: VisibleTileFlags: workspace: set by AnimateTiles, RedrawOverlayTiles at run time; zero initially; read by DrawForegroundOverSprites
    db 00h
MixedTileCount label byte
; DATA: MixedTileCount: workspace: set by ClassifyTileCache at run time; zero initially
    db 00h
GridDirtyFlag label byte
; DATA: GridDirtyFlag: workspace: set by ApplyCellChangeRecord, ClassifyTileCache +4 at run time; zero initially; read by UpdateVerticalCamera
    db 00h
ScrollAnimCounter label byte
; DATA: ScrollAnimCounter: workspace: set by RedrawOverlayTiles, ScrollViewDown +1 at run time; zero initially
    db 00h
BackdropCursor label word
; DATA: BackdropCursor: word (backdrop restore pointer); zero initially
    db 2 dup(0)
; DATA: workspace: 2000h-byte mask area at 2DF8h (add bx,2DF8h at MODULE2 3194); zero
    db 8192 dup(0)
TileClassTable label byte
; DATA: TileClassTable: workspace: set by ClassifyTileCache at run time; zero initially; read by BlitTileCell, RedrawOverlayTiles +1
    db 274 dup(0)
RenderSlots label word
; DATA: render slot records, 116 x 18 bytes (slot 1 = player; +4 word, FFFFh = empty)
    db 00h, 00h
PlayerRenderY label word
; DATA: PlayerRenderY (render slot 0 +2): workspace: set by UpdatePlayerRenderSlot, UpdatePlayerStateAttack +5 at run time; zero initially
    db 00h, 00h
PlayerSprite label word
; DATA: PlayerSprite (render slot 0 +4): workspace: set by PlayDeathBounce, UpdateLevelState +8 at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h
PlayerOverlayBlink label byte
; Render slot 0 (overlay sprite) +11h blink countdown. UpdatePlayer copies PlayerHurtTimer here
; at state selection, so the weapon/vehicle overlay blinks with the body (DrawSpriteObjects).
; DATA: render slot 0 +17: workspace: set by UpdatePlayer at run time; zero initially
    db 00h
PlayerX label word
; DATA: PlayerX (render slot 1 +0): workspace: set by BlockPlayerHorizontal, PlayDeathBounce +8 at run time; zero initially; read by ApplyBossPartContact, CheckBossHits +39
    db 00h, 00h
PlayerY label word
; DATA: PlayerY (render slot 1 +2): workspace: set by CeilingTileHeadBump, GroundTileReleaseLand +11 at run time; zero initially; read by CullChildAt, CullChildFarFromPlayer +37
    db 00h, 00h
PlayerFrameWord label word
; DATA: PlayerFrameWord (render slot 1 +4): workspace: set by AdvancePlayerAnim, ApplyAirMotionAnim +8 at run time; zero initially; read by CeilingTileHeadBump, UpdatePlayerCollision +3
    db 00h
PlayerFrameHigh label byte
; DATA: render slot 1 field, written through word stores to the field it belongs to; read by RunLevelIntroScene, UpdatePlayerStateCharge +2; zero initially
    db 00h
PlayerVelX label word
; DATA: PlayerVelX (render slot 1 +6): workspace: set by ApplyBossPartContact, ApplyPlayerAcceleration +9 at run time; zero initially; read by UpdateHorizontalCamera, UpdatePlayer +9
    db 00h
PlayerVelXHigh label byte
; DATA: render slot 1 field, written through word stores to the field it belongs to; read by UpdateHorizontalCamera, UpdatePlayerStateCharge +2; zero initially
    db 00h
MotionShift label byte
; DATA: MotionShift (render slot 1 +8): workspace: set by ApplyBossPartContact, GroundTileLandTraction1 +7 at run time; zero initially; read by ApplyPlayerAcceleration, ApplyPlayerFriction
    db 00h
PlayerFacing label word
; DATA: PlayerFacing (render slot 1 +9): workspace: set by RunLevelIntroScene, UpdateLevelState +1 at run time; zero initially; read by AdvancePlayerAnim, ApplyAirMotionAnim +8
    db 00h, 00h
CurrentAnimId label byte
; DATA: CurrentAnimId (render slot 1 +11): workspace: set by ProcessPlayerContacts, SetPlayerAnim +3 at run time; zero initially; read by UpdateCameraShake, UpdatePlayer +3
    db 00h
PlayerAnimPtr label word
; DATA: PlayerAnimPtr (render slot 1 +12): workspace: set by AdvancePlayerAnim, RunLevelIntroScene +6 at run time; zero initially
    db 00h, 00h
PlayerVelY label word
; DATA: PlayerVelY (render slot 1 +14): workspace: set by ApplyBossPartContact, ApplyPlayerGravity +17 at run time; zero initially; read by ApplyAirMotionAnim, GroundTileSnapOrFall +5
    db 00h
PlayerVelYHigh label byte
; High (sign) byte of PlayerVelY (player record +0Fh). ProcessPlayerContacts reads it as the
; "not rising" test of a stomp (>= 0 signed).
; DATA: render slot 1 field, written through word stores to the field it belongs to; read by ProcessPlayerContacts; zero initially
    db 00h
SubAnimKey label byte
; DATA: SubAnimKey (render slot 1 +16): workspace: set by ProcessPlayerContacts, ResetLevelState +5 at run time; zero initially
    db 00h
PlayerHurtTimer label byte
; DATA: PlayerHurtTimer (render slot 1 +17): workspace: set by ApplyBossPartContact, PlayDeathBounce +2 at run time; zero initially; read by UpdatePlayer
    db 00h
RenderSlot2X label word
; Render slot 2 (fields RS_*): player projectile slot 0 in play; the tally prop (frame 64h at Y
; 0AFh) in the exit sequence; the first companion sprite in RunLevelIntroScene. Slots 3, 4 below
; are the other two tally props (frame 62h at Y 94h; flame 68h..6Dh at Y 9Bh).
; DATA: render slot 2 +0: workspace: set by RunLevelIntroScene, UpdateLevelState at run time; zero initially
    db 00h, 00h
RenderSlot2Y label word
; DATA: render slot 2 +2: workspace: set by RunLevelIntroScene, UpdateLevelState at run time; zero initially
    db 00h, 00h
RenderSlot2Frame label word
; DATA: render slot 2 +4: workspace: set by UpdateLevelState at run time; zero initially
    db 00h, 00h
RenderSlot2Owner label word
; DATA: render slot 2 +6: workspace: set by RunLevelIntroScene at run time; zero initially
    db 00h, 00h, 00h
RenderSlot2Facing label word
; DATA: render slot 2 +9: workspace: set by RunLevelIntroScene at run time; zero initially
    db 00h, 00h, 00h
RenderSlot2Script label word
; DATA: render slot 2 +12: workspace: set by RunLevelIntroScene at run time; zero initially
    db 00h, 00h
RenderSlot2State label word
; DATA: render slot 2 +14: workspace: set by RunLevelIntroScene at run time; zero initially
    db 00h, 00h, 00h, 00h
RenderSlot3X label word
; DATA: render slot 3 +0: workspace: set by UpdateLevelState at run time; zero initially
    db 00h, 00h
RenderSlot3Y label word
; DATA: render slot 3 +2: workspace: set by UpdateLevelState at run time; zero initially
    db 00h, 00h
RenderSlot3Frame label word
; DATA: render slot 3 +4: workspace: set by UpdateLevelState at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h, 00h
RenderSlot4X label word
; DATA: render slot 4 +0: workspace: set by UpdateLevelState at run time; zero initially
    db 00h, 00h
RenderSlot4Y label word
; DATA: render slot 4 +2: workspace: set by UpdateLevelState at run time; zero initially
    db 00h, 00h
RenderSlot4Frame label word
; Frame word of render slot 4 (tally flame 68h..6Dh, AnimateTallyPotFlame). The storage that
; follows covers render slots 4..21 (projectile slots 4, 5 and the child slots from 4FD0h).
; DATA: render slots 4..21 (18-byte records): workspace: set by AnimateTallyPotFlame, UpdateLevelState at run time; zero initially
    db 306 dup(0)
GameOverAnimFrame label word
; Frame word (+4) of render slot 21, one of the four static decor records of the game-over
;   scene.
; UpdateGameOverSprites cycles it 68h..6Dh, one step every 4th rendered frame.
; DATA: render slots 21..102 (18-byte records): workspace: set by UpdateGameOverSprites at run time; zero initially
    db 1472 dup(0)
BossSlot103X label word
; Render slots 103..107 hold the boss parts (levels 2, 8) or the level 5 tree parts. Slot 103
; = part P4 in every boss op; its position is the boss defeat origin.
; DATA: render slot 103 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially; read by UpdateBossFight
    db 00h, 00h
BossSlot103Y label word
; DATA: render slot 103 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially; read by UpdateBossFight
    db 00h, 00h
BossSlot103Frame label word
; DATA: render slot 103 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero initially
    db 00h
BossSlot103Flags label byte
; DATA: render slot 103 +5: workspace: set by CheckBossHits at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h
BossSlot104X label word
; DATA: render slot 104 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially
    db 00h, 00h
BossSlot104Y label word
; DATA: render slot 104 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially
    db 00h, 00h
BossSlot104Frame label word
; DATA: render slot 104 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero initially
    db 00h
BossSlot104Flags label byte
; DATA: render slot 104 +5: workspace: set by CheckBossHits at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h
BossSlot105X label word
; DATA: render slot 105 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially
    db 00h, 00h
BossSlot105Y label word
; DATA: render slot 105 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially
    db 00h, 00h
BossSlot105Frame label word
; DATA: render slot 105 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero initially
    db 00h
BossSlot105Flags label byte
; DATA: render slot 105 +5: workspace: set by CheckBossHits at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h
BossSlot106X label word
; DATA: render slot 106 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially
    db 00h, 00h
BossSlot106Y label word
; DATA: render slot 106 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially
    db 00h, 00h
BossSlot106Frame label word
; DATA: render slot 106 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero initially
    db 00h
BossSlot106Flags label byte
; DATA: render slot 106 +5: workspace: set by CheckBossHits at run time; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h
BossSlot107X label word
; DATA: render slot 107 +0: workspace: set by UpdateLevel5Sequence at run time; zero initially
    db 00h, 00h
BossSlot107Y label word
; DATA: render slot 107 +2: workspace: set by UpdateLevel5Sequence at run time; zero initially
    db 00h, 00h
BossSlot107Frame label word
; DATA: render slot 107 +4: workspace: set by UpdateBossFight, UpdateLevel5Sequence at run time; zero initially
    db 00h
BossSlot107Flags label byte
; DATA: render slots 107..115 (18-byte records): workspace: set by CheckBossHits at run time; zero initially
    db 157 dup(0)
; DATA: padding/unused: render-slot loop ends at 5732h (MODULE2 2635); no reference found; zero
    db 2070 dup(0)
FrameDataOffsets label word
; DATA: FrameDataOffsets: workspace: set by LoadSpriteSheet at run time; zero initially; read by BlitHudSpriteGlyph, DrawSpriteObjects
    db 914 dup(0)
MapMarkerFrameOffset label word
; Element 457 of FrameDataOffsets: offset of sprite frame 457, the world-map stage marker (40
;   x 34 px).
; DATA: workspace: written by LoadSpriteSheet (BuildFrameOffsets, indexed store); read by ShowWorldMapScrollIn; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h, 00h
FrameDataSegments label word
; DATA: FrameDataSegments: workspace: set by LoadSpriteSheet at run time; zero initially; read by BlitHudSpriteGlyph, DrawSpriteObjects
    db 914 dup(0)
MapMarkerFrameSegment label word
; Element 457 of FrameDataSegments: segment of sprite frame 457 (the world-map stage marker).
; DATA: workspace: written by LoadSpriteSheet (BuildFrameOffsets, indexed store); read by ShowWorldMapScrollIn; zero initially
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h, 00h
AnimPhase0Table label byte
; Tile id -> tile drawn in animation phase 0 (identity). Phase 1 (AnimPhase1Table): t->t+1,
; t+1->t+2, t+2->t for the three tiles of a triple; phase 2 (AnimPhase2Table): t->t+2, t+1->t,
; t+2->t+1; every other tile maps to itself. AnimRemapPtr cycles 6688h -> 6788h -> 6888h.
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 00h
AnimPhase0At1 label byte
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 00h
AnimPhase0At2 label byte
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 254 dup(0)
AnimPhase1Table label byte
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 00h
AnimPhase1At1 label byte
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 00h
AnimPhase1At2 label byte
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 254 dup(0)
AnimPhase2Table label byte
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 00h
AnimPhase2At1 label byte
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 00h
AnimPhase2At2 label byte
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 254 dup(0)
AnimTileFlags label byte
; DATA: AnimTileFlags: workspace: set by BuildAnimatedTileTables at run time; zero initially; read by AnimateTiles
    db 00h
AnimTileFlagsTail label word
; Alias of AnimTileFlags[1]: the word store 0101h flags the 2nd and 3rd tile of a triple, so all
; three tiles of an animated triple have AnimTileFlags = 1.
; DATA: workspace: set by BuildAnimatedTileTables at run time; zero initially
    db 255 dup(0)
IrisPointX label word
; X of the accepted iris points (70 words). The same 140 bytes are BuildDecorList's pointer
; list (literal 6A88h); after the accepted points the iris loop reads stale entries (quirk).
; DATA: workspace: set by RunIrisClose at run time; zero initially
    db 140 dup(0)
IrisPointY label word
; Y of the accepted iris points (70 words); stale beyond the accepted count (see IrisPointX).
; DATA: workspace: set by RunIrisClose at run time; zero initially
    db 140 dup(0)
; DATA: text
    db 'THEEND.SQZ', 0
BridgeDipTile label word
; DATA: BridgeDipTile: workspace: set by UpdatePlayerTileContact at run time; initial bytes AA 55
    db 0AAh, 55h
CheckpointX label word
; DATA: CheckpointX: workspace: set by LoadLevel, ProcessPlayerContacts at run time; zero initially; read by UpdateLevelState
    db 00h, 00h
CheckpointY label word
; DATA: CheckpointY: workspace: set by LoadLevel, ProcessPlayerContacts at run time; zero initially; read by UpdateLevelState
    db 00h, 00h
CeilingPushPtr label word
; Pointer to an X/Y record that CeilingTileHeadBump's push branch moves by +-16. Never written:
; it stays 0, so the branch uses ds:0000 (the 'KEYB.SQZ' text: X 454Bh, Y 4259h, cell 2554h).
; DATA: never written (stays 0); read by CeilingTileHeadBump (see the push branch quirk above)
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
AnimVisibleFlag label byte
; DATA: AnimVisibleFlag: workspace: set by AnimateTiles, ApplyCellChangeRecord +2 at run time; zero initially
    db 00h
PopupRingHead label word
; DATA: PopupRingHead: workspace: set by EmitPlayerTrail, EmitPlayerTrailAt +2 at run time; zero initially; read by UpdatePopupRing
    db 00h, 00h
WanderStepX label byte
; Signed random step direction X (-15..15), scratch of one re-plan: UpdateWanderingChild and
; UpdateFireflies each set it (NextWindRandom & 0Fh, sign toward the player) and read it at once.
; DATA: workspace: set by UpdateFireflies, UpdateWanderingChild at run time; zero initially
    db 00h
WanderStepY label byte
; Signed random step direction Y (-15..15), scratch like WanderStepX. Wanderer: negative unless
; PlayerY >= child Y + 32h (it keeps 50 px above the player); fireflies: their own rule.
; DATA: workspace: set by UpdateFireflies, UpdateWanderingChild at run time; zero initially
    db 00h
AnimRemapPtr label word
; DATA: AnimRemapPtr: workspace: set by AnimateTiles at run time; initial bytes 88 66
    db 88h, 66h
FineScroll label byte
; DATA: FineScroll: workspace: set by ClearStaggeredBlocks, CopyBackdropStrip +9 at run time; zero initially; read by DrawSpriteObjects, RunIrisClose +2
    db 00h
PlayerAltModeFlag label byte
; DATA: PlayerAltModeFlag: workspace: set by CheckBossHits, ProcessPlayerContacts +2 at run time; zero initially; read by ApplyAirMotionAnim, TryCaveTrigger +5
    db 00h
MomentumCounter label byte
; DATA: MomentumCounter: workspace: set by UpdatePlayer at run time; zero initially
    db 00h
PlayerAirFlags label byte
; DATA: PlayerAirFlags: workspace: set by ApplyBossPartContact, GroundTileReleaseLand +3 at run time; zero initially; read by ApplyPlayerGravity, UpdatePlayerRenderSlot
    db 00h
StrokeCounter label byte
; DATA: StrokeCounter: workspace: set by UpdatePlayerStateCharge, UpdatePlayerStateCrouch +3 at run time; zero initially; read by UpdatePlayerRenderSlot
    db 00h
EnergyPieces label byte
; Sixths of a heart (food pieces), normally 0..5. Food pickups add 1; at 6 with Energy < 3 it
; becomes a heart (Energy + 1, back to 0); with Energy = 3 it keeps counting (unsigned, wraps).
; DrainPlayerEnergy takes 1; below 0 it is 5 again and Energy - 1. SpawnPlayerBurst scatters it.
; DATA: workspace: set by DrainPlayerEnergy, ProcessPlayerContacts +1 at run time; zero initially
    db 00h
LastLandY label word
; DATA: LastLandY: workspace: set by FinishPlayerLanding, GroundTileReleaseLand +1 at run time; zero initially
    db 00h, 00h
SpawnSideToggle label byte
; DATA: SpawnSideToggle: workspace: set by ProgramEntry, SpawnDropOverPlayer at run time; zero initially
    db 00h
AttackRecoveryTimer label byte
; DATA: AttackRecoveryTimer: workspace: set by UpdatePlayer, UpdatePlayerStateAttack +5 at run time; zero initially
    db 00h
ChargeLevel label byte
; DATA: ChargeLevel: workspace: set by IncrementChargeLevel, UpdatePlayer at run time; zero initially; read by UpdatePlayerStateAttack, UpdatePlayerStateCharge +4
    db 00h
FrameFlagsRaw label byte
; DATA: FrameFlagsRaw: workspace: set by AdvancePlayerAnim at run time; zero initially; read by UpdatePlayerStateAttack, UpdatePlayerStateCharge +4
    db 00h
AttackAnimLock label byte
; DATA: AttackAnimLock: workspace: set by ApplyBossPartContact, ProcessPlayerContacts +7 at run time; zero initially; read by ApplyAirMotionAnim, UpdateBossFight +1
    db 00h
JumpFrame label byte
; DATA: JumpFrame: workspace: set by FinishPlayerLanding, GroundTileReleaseLand +2 at run time; zero initially; read by UpdatePlayerStateCharge, UpdatePlayerStateIdle
    db 00h
FallCounter label byte
; DATA: FallCounter: workspace: set by GroundTileReleaseLand, LandPlayerOnGround +2 at run time; zero initially; read by ApplyAirMotionAnim, UpdatePlayerStateAttack +5
    db 00h
PlayerActionTicks label byte
; DATA: PlayerActionTicks: workspace: set by UpdatePlayerStateAttack, UpdatePlayerStateCharge +4 at run time; zero initially
    db 00h
AnimTickCounter label byte
; DATA: AnimTickCounter: workspace: set by AnimateTiles at run time; zero initially
    db 00h
SpritePassCounter label byte
; The global frame counter of gameplay, incremented (INC WORD) only by DrawSpriteObjects, once
; per sprite pass: also by the extra passes of TryCaveTrigger, RunIrisClose, PlayDeathBounce,
; the tally, intro and game-over loops. Read as parity/modulo by gameplay (bursts, bosses,
; level 5, cell changes, trail, effect sway, shake, proximity triggers) and as a 16-bit time
; stamp (loc_80F7, loc_8AB1). Cleared per life by ResetLevelState.
; DATA: SpritePassCounter: workspace: set by DrawSpriteObjects at run time; zero initially; read by AnimateTallyPotFlame, BuildEffectDrawList +13
    db 00h, 00h, 00h, 00h
ScrollFollowGate label byte
; DATA: ScrollFollowGate: workspace: set by TryCaveTrigger at run time; zero initially; read by UpdateCameraFollow, UpdateCameraScroll +3
    db 00h, 00h
HorizontalInputHeld label byte
; DATA: HorizontalInputHeld: workspace: set by UpdatePlayer at run time; zero initially; read by ApplyPlayerAcceleration
    db 00h
VerticalInputHeld label byte
; DATA: VerticalInputHeld: workspace: set by UpdatePlayer at run time; zero initially
    db 00h, 00h, 00h, 00h
JumpCooldown label byte
; DATA: JumpCooldown: workspace: set by ApplyAirMotionAnim, FinishPlayerLanding +2 at run time; zero initially; read by UpdatePlayerStateJump
    db 00h
LandingBlockTimer label byte
; DATA: LandingBlockTimer: workspace: set by TryCaveTrigger, UpdatePlayer +2 at run time; zero initially; read by GroundTileReleaseLand
    db 00h
EnemyTransformTimer label word
; Frames of the utensil reward (ApplyCollectionRewards sets 294h = 660). While nonzero: enemy
; child scripts stop and their frames are remapped (UpdateObjects, table ds:A801), an enemy
; contact destroys the enemy (ProcessPlayerContacts), at 7 ShakeMagnitude = 9. Its low byte is
; also ORed into ScriptFrameFlags (UpdateObjects). UpdatePlayer counts it down (saturating).
; DATA: workspace: set by UpdatePlayer, ApplyCollectionRewards at run time; zero initially; read by ProcessPlayerContacts, UpdateObjects
    db 00h, 00h
RespawnState label byte
; DATA: RespawnState: workspace: set by TriggerPlayerRespawnCore, UpdatePlayer at run time; zero initially; read by CheckPlayerBossContact, UpdateHud +2
    db 00h
EndSignal label byte
; DATA: EndSignal: workspace: set by PollInputState, ShowWorldMapScrollIn +3 at run time; zero initially; read by UpdateLevelState
    db 00h
LevelEndMode label byte
; DATA: LevelEndMode: workspace: set by ProcessPlayerContacts at run time; zero initially; read by UpdateLevelState
    db 00h
; FrameKeptPace (byte): 1 when the last WaitSoundTicks advance was exactly 3 ticks (the frame
; grid was kept), 0 when the grid slipped. Only reader: PresentFrame's dead test.
FrameKeptPace label byte
; DATA: workspace: set by WaitSoundTicks at run time; zero initially; read by PresentFrame
    db 00h
UnusedCountdown label byte
; Decremented (saturating) by UpdatePlayer every frame; nothing sets it nonzero or reads it.
; DATA: workspace: set by UpdatePlayer at run time; zero initially
    db 00h, 00h
ShakeMagnitude label byte
; Screen-shake amount written by the object code (values 4, 7, 8 and 9).
; DATA: ShakeMagnitude: workspace: set by GroundTileReleaseLand, LandPlayerOnGround +6 at run time; zero initially; read by SpawnChildOnPlayerBox, UpdateChargerChild
    db 00h
StateFrameCounter label word
; DATA: StateFrameCounter: workspace: set by UpdatePlayer at run time; zero initially
    db 00h, 00h
HScrollDir label byte
; DATA: HScrollDir: workspace: set by UpdateHorizontalCamera at run time; zero initially; read by EnterLevelView
    db 00h
VScrollActive label byte
; DATA: VScrollActive: workspace: set by UpdateVerticalCamera at run time; zero initially; read by EnterLevelView
    db 00h, 00h, 00h
VScrollTargetRow label word
; Target screen row (tile rows below CameraRow) chosen by the last dead-zone trigger:
; 3 or 8 while the player moves vertically, 9/8 (LevelFlags bit 0 clear) or 7/6 (bit 0 set)
; when still. The follow stops when (PlayerY sar 4) - CameraRow equals it.
; DATA: workspace: set by UpdateVerticalCamera at run time; zero initially
    db 00h, 00h
AirborneFlag label byte
; DATA: AirborneFlag: workspace: set by FinishPlayerLanding, GroundTileReleaseLand +4 at run time; zero initially
    db 00h, 00h, 00h
SnowWind label word
; Wind strength 0..255 from the level 0Fh wind script (UpdateWindAndFlakes); 0 elsewhere.
; Gameplay: ApplyWindDrift pushes the player left by SnowWind shr 3; AnimateTiles runs twice
; as fast while SnowWind >= 14h. Also the number of snow flakes drawn.
; DATA: SnowWind: workspace: set by UpdateWindAndFlakes at run time; zero initially; read by AnimateTiles, ApplyWindDrift
    db 00h, 00h
ShakeRows label word
; Image shift in pixels for the next frame's CopyRingWindowToPage and DrawSpriteObjects
; (0 or ShakeMagnitude, written after PresentFrame by UpdateCameraShake). It moves sprites in
; the visibility test, so it changes drawn flags. Cleared per life by ResetLevelState.
; DATA: ShakeRows: workspace: set by CopyRingWindowToPage, RunGameOverScreen +1 at run time; zero initially; read by DrawSpriteObjects
    db 00h, 00h
PlatformDeltaX label word
; DATA: PlatformDeltaX: workspace: set by UpdateTerrainEntities at run time; zero initially; read by TryLandOnTerrainEntity
    db 00h, 00h
PlatformDeltaY label word
; DATA: PlatformDeltaY: workspace: set by UpdateTerrainEntities at run time; zero initially; read by TryLandOnTerrainEntity
    db 00h, 00h
PlayerOnPlatform label byte
; DATA: PlayerOnPlatform: workspace: set by TryLandOnTerrainEntity, UpdatePlayerStateJump +1 at run time; zero initially; read by UpdateHorizontalCamera, UpdatePlayerCollision +5
    db 00h
BonusCompleteFlag label byte
; Set to 1 by ApplyCollectionRewards when the five BONUS letters complete; never read.
; DATA: workspace: set by ApplyCollectionRewards at run time; zero initially
    db 00h
BonusFlashTimer label byte
; DATA: BonusFlashTimer: workspace: set by UpdatePlayer, ApplyCollectionRewards at run time; zero initially; read by UpdateHud
    db 00h
FadeOutActive label byte
; DATA: FadeOutActive: workspace: set by ProcessPlayerContacts, RunLevelIntroScene +2 at run time; zero initially
    db 00h
FadeInActive label byte
; DATA: FadeInActive: workspace: set by ProcessPlayerContacts, RunLevelIntroScene +2 at run time; zero initially
    db 00h
PaletteFadeStep label byte
; DATA: PaletteFadeStep: workspace: set by ProcessPlayerContacts, RunLevelIntroScene +2 at run time; zero initially
    db 00h
LightsOffFlag label byte
; 1 = palette darkened by a lights-off item (type B5h), 0 = lights on (type B4h). The exit
; sequence fades the palette back in when set. Cleared by ResetLevelState.
; DATA: workspace: set by ProcessPlayerContacts at run time; zero initially; read by UpdateLevelState
    db 00h
BossCounter label byte
; Boss aggression counter (u8, saturating at 0FFh): +1 per damaging hit and per state-1 timeout,
; +1 every 8th frame of state 1 while the player attacks; -(4 - BossLevelFactor) per contact.
; State 1: >= 0Ah -> state 3, > 3 -> state 2; state 3 at 0 -> state 7.
; DATA: BossCounter: workspace: set by ApplyBossPartContact, IncrementBossCounter +1 at run time; zero initially
    db 00h
BossVelX label word
; Boss velocity in 1/16 px per frame (signed); moves only while airborne (zeroed on landing).
; DATA: BossVelX: workspace: set by CheckBossHits, UpdateBossFight at run time; zero initially
    db 00h, 00h
BossVelY label word
; DATA: BossVelY: workspace: set by CheckBossHits, UpdateBossFight at run time; zero initially
    db 00h, 00h
BossAnimLatch label word
; The BossAnimPtr value BossAnimCursor was last restarted from (zeroed by ResetLevelState).
; DATA: workspace: set by UpdateBossFight at run time; zero initially
    db 00h, 00h
ExtraLifeBlocks label word
; DATA: ExtraLifeBlocks: workspace: set by UpdateHud, UpdateLevelState at run time; zero initially
    db 00h, 00h
ScoreLow label word
; DATA: ScoreLow: workspace: set by SpawnDebrisElement, UpdateLevelState at run time; zero initially; read by RenderTallyPanel, UpdateHud
    db 00h, 00h
ScoreHigh label word
; DATA: ScoreHigh: workspace: set by SpawnDebrisElement, UpdateLevelState at run time; zero initially; read by RenderTallyPanel, UpdateHud
    db 00h, 00h
ItemTallyCounts label byte
; Index = tally item type - 39h (types 39h..40h -> 0..7, 4Bh..0A6h -> 12h..6Dh). The tally loop
; scans 0..70h; ResetItemTally clears 71h bytes. The region runs to ItemTotal (8Ch bytes); the
; respawn snapshot writes 6C12h..6C9Fh and leaves 6C83h..6C9Dh stale (never read).
; DATA: ItemTallyCounts: workspace: set by ProcessPlayerContacts, UpdateLevelState at run time; zero initially
    db 140 dup(0)
ItemTotal label word
; DATA: ItemTotal: workspace: set by ProcessPlayerContacts, ResetItemTally at run time; zero initially; read by UpdateLevelState
    db 00h, 00h
HudCacheScoreLow label word
; DATA: HudCacheScoreLow: workspace: set by UpdateHud at run time; zero initially
    db 00h, 00h
HudCacheScoreHigh label word
; DATA: HudCacheScoreHigh: workspace: set by DrawStatusBarBackground, UpdateHud at run time; zero initially
    db 00h, 00h
HudCacheLives label byte
; DATA: HudCacheLives: workspace: set by DrawStatusBarBackground, UpdateHud at run time; zero initially
    db 00h
HudCacheEnergy label byte
; DATA: HudCacheEnergy: workspace: set by DrawStatusBarBackground, UpdateHud at run time; zero initially
    db 00h
HudCacheBonus label byte
; DATA: HudCacheBonus: workspace: set by DrawStatusBarBackground, UpdateHud at run time; zero initially
    db 00h
BonusLetterMask label byte
; DATA: BonusLetterMask: workspace: set by ProcessPlayerContacts, ProgramEntry +1 at run time; zero initially; read by UpdateHud
    db 00h
SpecialItemMask label byte
; Bit i set when the player collects pool item frame 2Dh + i (i = 0..5, ProcessPlayerContacts).
; Only bits 3..5 are read: when all three are set, ApplyCollectionRewards clears them and sets EnemyTransformTimer =
; 294h (660 ticks). Bits 0..2 have no reader. Reset to 0 at a new game (LevelRestart AX != 0),
; kept across levels and lives.
; DATA: workspace: set by ProcessPlayerContacts, ProgramEntry +1 at run time; zero initially
    db 00h
FlakeTable label word
; 256 flake words (6CA9h..6EA8h): byte address in the play field (40 bytes per row, < 1B58h);
; pixel mask 02h shl ((low byte rol 1) & 3). The 20 firefly records follow at 6EA9h.
; DATA: FlakeTable: workspace: set by UpdateWindAndFlakes at run time; zero initially
    db 672 dup(0)
; DATA: padding/unused: 4 bytes after the firefly records (their loops stop at 6F49h)
    db 00h, 00h, 00h, 00h
; DATA: padding/unused: no reader (initial 24h)
    db 24h
DecimalDigitBuffer label byte
; FormatDecimal32 output: 10 ASCII digits (most significant first) at 6F4Eh..6F57h and a '$' at
; 6F58h. The HUD score draws from 6F52h (the last 6 digits).
; DATA: workspace: set by FormatDecimal32 at run time; zero initially
    db 11 dup(0)
; DATA: padding/unused: no reader
    db 00h, 00h, 00h, 00h, 00h
PowersOfTen label word
; 10 entries of (high word, low word) = 1, 10, ..., 1000000000, ascending. FormatDecimal32 starts at
; the last entry (6F82h) and walks down by 4.
; DATA: table: 10 x (high, low) words, constant
    db 00h, 00h, 01h, 00h, 00h, 00h, 0Ah, 00h, 00h, 00h, 64h, 00h
    db 00h, 00h, 0E8h, 03h, 00h, 00h, 10h, 27h, 01h, 00h, 0A0h, 86h
    db 0Fh, 00h, 40h, 42h, 98h, 00h, 80h, 96h, 0F5h, 05h, 00h, 0E1h
    db 9Ah, 3Bh, 00h, 0CAh
BonusLetterPositions label word
; HUD positions (draw-page offsets) of the five BONUS letters, indexed by letter (UpdateHud).
; DATA: table: 5 words, constant
    db 91h, 1Ch, 0F2h, 1Bh, 0E3h, 1Ch, 6Ch, 1Ch, 1Dh, 1Ch
SineTable label byte
; DATA: SineTable: initialized state: read by RunIrisClose, SetChildOrbitPosition; no direct writer found; initial non-zero bytes
    db 00h, 01h, 03h, 04h, 06h, 07h, 09h, 0Ah, 0Ch, 0Eh, 0Fh, 11h
    db 12h, 14h, 15h, 17h, 18h, 19h, 1Bh, 1Ch, 1Eh, 1Fh, 20h, 22h
    db 23h, 24h
; DATA: continuation of SineTable (the classifier split the table by byte pattern)
    db 26h, 27h, 28h, 29h, 2Ah, 2Ch, 2Dh, 2Eh, 2Fh, 30h, 31h, 32h
    db 33h, 34h, 35h, 36h, 36h, 37h, 38h, 39h, 39h, 3Ah, 3Bh, 3Bh
    db 3Ch, 3Ch, 3Dh, 3Dh, 3Eh, 3Eh, 3Eh, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh
    db 3Fh, 3Fh, 40h, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh, 3Eh, 3Eh
    db 3Eh, 3Dh, 3Dh, 3Ch, 3Ch, 3Bh, 3Bh, 3Ah, 39h, 39h, 38h, 37h
    db 36h, 36h, 35h, 34h, 33h, 32h, 31h, 30h, 2Fh, 2Eh, 2Dh, 2Ch
    db 2Ah, 29h, 28h, 27h, 26h, 24h
; DATA: continuation of SineTable (the classifier split the table by byte pattern)
    db 23h, 22h, 20h, 1Fh, 1Eh, 1Ch, 1Bh, 19h, 18h, 17h, 15h, 14h
    db 12h, 11h, 0Fh, 0Eh, 0Ch, 0Ah, 09h, 07h, 06h, 04h, 03h, 01h
    db 0FFh, 0FEh, 0FCh, 0FBh, 0F9h, 0F8h, 0F6h, 0F5h, 0F3h, 0F1h, 0F0h, 0EEh
    db 0EDh, 0EBh, 0EAh, 0E8h, 0E7h, 0E6h, 0E4h, 0E3h, 0E1h, 0E0h, 0DFh, 0DDh
    db 0DCh, 0DBh, 0D9h, 0D8h, 0D7h, 0D6h, 0D5h, 0D3h, 0D2h, 0D1h, 0D0h, 0CFh
    db 0CEh, 0CDh, 0CCh, 0CBh, 0CAh, 0C9h, 0C9h, 0C8h, 0C7h, 0C6h, 0C6h, 0C5h
    db 0C4h, 0C4h, 0C3h, 0C3h, 0C2h, 0C2h, 0C1h, 0C1h, 0C1h, 0C0h, 0C0h, 0C0h
    db 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h
    db 0C1h, 0C1h, 0C1h, 0C2h, 0C2h, 0C3h, 0C3h, 0C4h, 0C4h, 0C5h, 0C6h, 0C6h
    db 0C7h, 0C8h, 0C9h, 0C9h, 0CAh, 0CBh, 0CCh, 0CDh, 0CEh, 0CFh, 0D0h, 0D1h
    db 0D2h, 0D3h, 0D5h, 0D6h, 0D7h, 0D8h, 0D9h, 0DBh, 0DCh, 0DDh, 0DFh, 0E0h
    db 0E1h, 0E3h, 0E4h, 0E6h, 0E7h, 0E8h, 0EAh, 0EBh, 0EDh, 0EEh, 0F0h, 0F1h
    db 0F3h, 0F5h, 0F6h, 0F8h, 0F9h, 0FBh, 0FCh, 0FEh
; 256 signed bytes, 64 * cos(2*pi*i/256) (i = 0 gives 64, i = 64 gives 0), the
; companion of SineTable (ds:6F90). Readers: RunIrisClose, SetChildOrbitPosition,
;   UpdateGameOverSprites
; (creature orbit Y), objects and render orbit code. Only the first 256 bytes are the table.
CosineTable label byte
; DATA: table: cosine, 256 signed bytes (amplitude 40h), constant
    db 40h, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh, 3Eh, 3Eh, 3Eh, 3Dh
    db 3Dh, 3Ch, 3Ch, 3Bh, 3Bh, 3Ah, 39h, 39h, 38h, 37h, 36h, 36h
    db 35h, 34h, 33h, 32h, 31h, 30h, 2Fh, 2Eh, 2Dh, 2Ch, 2Ah, 29h
    db 28h, 27h, 26h, 24h
; DATA: continuation of CosineTable (the classifier split the table by byte pattern)
    db 23h, 22h, 20h, 1Fh, 1Eh, 1Ch, 1Bh, 19h, 18h, 17h, 15h, 14h
    db 12h, 11h, 0Fh, 0Eh, 0Ch, 0Ah, 09h, 07h, 06h, 04h, 03h, 01h
    db 00h, 0FEh, 0FCh, 0FBh, 0F9h, 0F8h, 0F6h, 0F5h, 0F3h, 0F1h, 0F0h, 0EEh
    db 0EDh, 0EBh, 0EAh, 0E8h, 0E7h, 0E6h, 0E4h, 0E3h, 0E1h, 0E0h, 0DFh, 0DDh
    db 0DCh, 0DBh, 0D9h, 0D8h, 0D7h, 0D6h, 0D5h, 0D3h, 0D2h, 0D1h, 0D0h, 0CFh
    db 0CEh, 0CDh, 0CCh, 0CBh, 0CAh, 0C9h, 0C9h, 0C8h, 0C7h, 0C6h, 0C6h, 0C5h
    db 0C4h, 0C4h, 0C3h, 0C3h, 0C2h, 0C2h, 0C1h, 0C1h, 0C1h, 0C0h, 0C0h, 0C0h
    db 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h, 0C0h
    db 0C1h, 0C1h, 0C1h, 0C2h, 0C2h, 0C3h, 0C3h, 0C4h, 0C4h, 0C5h, 0C6h, 0C6h
    db 0C7h, 0C8h, 0C9h, 0C9h, 0CAh, 0CBh, 0CCh, 0CDh, 0CEh, 0CFh, 0D0h, 0D1h
    db 0D2h, 0D3h, 0D5h, 0D6h, 0D7h, 0D8h, 0D9h, 0DBh, 0DCh, 0DDh, 0DFh, 0E0h
    db 0E1h, 0E3h, 0E4h, 0E6h, 0E7h, 0E8h, 0EAh, 0EBh, 0EDh, 0EEh, 0F0h, 0F1h
    db 0F3h, 0F5h, 0F6h, 0F8h, 0F9h, 0FBh, 0FCh, 0FEh, 00h, 01h, 03h, 04h
    db 06h, 07h, 09h, 0Ah, 0Ch, 0Eh, 0Fh, 11h, 12h, 14h, 15h, 17h
    db 18h, 19h, 1Bh, 1Ch, 1Eh, 1Fh, 20h, 22h, 23h, 24h, 26h, 27h
    db 28h, 29h, 2Ah, 2Ch, 2Dh, 2Eh, 2Fh, 30h, 31h, 32h, 33h, 34h
    db 35h, 36h, 36h, 37h, 38h, 39h, 39h, 3Ah, 3Bh, 3Bh, 3Ch, 3Ch
    db 3Dh, 3Dh, 3Eh, 3Eh, 3Eh, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh, 3Fh
FrameWidths label byte
; Sprite frame table: 460 frames x 2 bytes (width in pixels, height in rows), terminated by a zero
; word at ds:7528; FrameHeights is the odd byte of each pair (ds:7191). Widths are multiples of 8.
; FrameHotX/FrameHotY (ds:752A/752B) use the same stride. See LoadSpriteSheet.
; DATA: FrameWidths: initialized state: read by DrawSpriteObjects, TestHitboxOverlap; no direct writer found; initial bytes 28
    db 28h
FrameHeights label byte
; DATA: FrameHeights: initialized state: read by LoadSpriteSheet, TestHitboxOverlap +2; no direct writer found; initial non-zero bytes
    db 24h, 20h, 23h, 18h, 24h
; DATA: continuation of FrameHeights (the classifier split the table by byte pattern)
    db 20h, 22h, 20h, 25h, 20h, 25h, 20h, 24h
; DATA: continuation of FrameHeights (the classifier split the table by byte pattern)
    db 20h, 23h, 20h, 23h, 20h, 23h, 18h, 23h, 20h, 26h, 28h, 1Fh
    db 30h, 1Fh, 20h, 1Fh, 20h, 24h, 18h, 20h, 28h, 1Eh, 28h, 1Fh
    db 28h, 1Fh, 20h, 1Eh, 18h, 1Eh, 20h, 1Fh, 18h, 1Eh, 18h, 20h
    db 28h, 22h, 20h, 21h, 20h, 23h, 20h, 22h, 28h, 1Fh, 28h, 20h
    db 28h, 1Eh, 28h, 1Fh, 30h, 20h, 20h, 24h, 18h, 20h, 20h, 20h
    db 20h, 21h, 18h, 1Dh, 18h, 11h, 10h, 10h, 18h, 11h, 20h, 0Eh
    db 18h, 0Fh, 10h, 0Fh, 18h, 0Eh, 20h, 0Bh, 18h, 10h, 20h, 19h
    db 20h, 1Fh, 18h, 21h, 20h, 1Fh, 20h, 1Fh, 08h, 06h, 08h, 08h
    db 10h, 09h, 10h, 0Bh, 10h, 0Bh, 10h, 13h, 18h, 12h, 18h, 0Dh
    db 10h, 10h, 10h, 10h, 10h, 10h, 10h, 0Fh, 18h, 0Fh, 18h, 13h
    db 18h, 18h, 20h, 13h, 18h, 19h, 10h, 0Fh, 10h, 0Fh, 10h, 09h
    db 10h, 0Fh, 18h, 09h, 18h, 09h, 18h, 09h, 18h, 09h, 18h, 09h
    db 18h, 09h, 18h, 09h, 18h, 09h, 18h, 09h, 18h, 09h, 18h, 09h
    db 18h, 09h, 28h, 0Dh, 30h, 0Dh, 30h, 0Dh, 30h, 0Dh, 38h, 11h
    db 18h, 13h, 10h, 0Dh, 10h, 0Dh, 10h, 0Dh, 10h, 0Dh, 10h, 0Dh
    db 18h, 13h, 20h, 16h, 18h, 1Eh, 18h, 1Dh, 18h, 21h, 10h, 21h
    db 18h, 21h, 18h, 07h, 18h, 07h, 18h, 07h, 18h, 07h, 18h, 07h
    db 18h, 07h, 30h, 41h, 28h, 2Ch, 30h, 20h, 28h, 2Eh, 20h, 26h
    db 28h, 23h, 30h, 21h, 28h, 21h, 30h, 0Eh, 30h, 1Dh, 30h, 1Fh
    db 30h, 13h, 30h, 14h, 30h, 17h, 30h, 1Bh, 30h, 17h, 28h, 1Bh
    db 28h, 22h, 18h, 0Eh, 10h, 0Fh, 18h, 13h, 10h, 12h, 10h, 12h
    db 18h, 0Ch, 18h, 13h, 10h, 19h, 18h, 15h, 18h, 17h, 10h, 1Bh
    db 10h, 14h, 10h, 17h, 10h, 15h, 18h, 0Bh, 18h, 0Bh, 10h, 16h
    db 10h, 16h, 10h, 13h, 10h, 12h, 10h, 12h, 10h, 13h, 10h, 1Dh
    db 10h, 15h, 10h, 1Ch, 18h, 14h, 18h, 0Fh, 10h, 0Fh, 10h, 13h
    db 10h, 15h, 10h, 15h, 18h, 11h, 18h, 0Ch, 18h, 0Dh, 18h, 0Dh
    db 18h, 11h, 18h, 16h, 10h, 0Dh, 10h, 10h, 10h, 18h, 10h, 11h
    db 18h, 0Bh, 10h, 17h, 18h, 12h, 18h, 0Fh, 18h, 0Fh, 18h, 0Fh
    db 10h, 13h, 18h, 14h, 10h, 12h, 08h, 17h, 10h, 15h, 10h, 12h
    db 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 18h, 17h, 10h, 12h, 10h, 10h
    db 10h, 0Eh, 10h, 16h, 20h, 0Dh, 18h, 10h, 18h, 12h, 10h, 0Dh
    db 18h, 0Eh, 10h, 13h, 10h, 19h, 08h, 16h, 10h, 0Dh, 10h, 13h
    db 18h, 10h, 18h, 12h, 18h, 0Dh, 10h, 0Fh, 10h, 1Ch, 10h, 0Eh
    db 10h, 18h, 18h, 12h, 20h, 14h, 20h, 11h, 10h, 0Bh, 10h, 1Ah
    db 18h, 12h, 18h, 0Dh, 18h, 0Ch, 10h, 0Fh, 10h, 13h, 10h, 13h
    db 10h, 13h, 10h, 13h, 10h, 13h, 18h, 10h, 18h, 16h, 10h, 12h
    db 18h, 10h, 10h, 0Ch, 10h, 0Ch, 10h, 0Bh, 20h, 10h, 28h, 0Eh
    db 28h, 0Eh, 28h, 0Eh, 20h, 0Eh, 20h, 0Dh, 10h, 12h, 10h, 12h
    db 18h, 12h, 20h, 29h, 20h, 1Dh, 18h, 14h, 28h, 21h, 30h, 1Ah
    db 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh
    db 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh
    db 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh
    db 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 10h, 0Bh
    db 10h, 0Bh, 10h, 0Bh, 10h, 0Bh, 08h, 08h, 10h, 0Bh, 08h, 0Bh
    db 08h, 05h, 08h, 05h, 10h, 0Ch, 30h, 28h, 38h, 1Eh, 30h, 30h
    db 20h, 33h, 30h, 46h, 30h, 46h, 28h, 1Bh, 30h, 1Dh, 38h, 0Eh
    db 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 10h, 0Ch
    db 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 10h, 0Ch
    db 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 20h, 15h, 08h, 0Ah
    db 10h, 0Ch, 10h, 0Ch, 10h, 0Ch, 40h, 1Fh, 20h, 10h, 08h, 0Ah
    db 30h, 15h, 10h, 0Ch, 08h, 0Ch, 10h, 0Ch, 10h, 1Ah, 18h, 18h
    db 20h, 1Dh, 18h, 1Eh, 20h, 1Dh, 30h, 28h, 20h, 13h, 20h, 19h
    db 18h, 1Ch, 20h, 0Eh, 20h, 0Fh, 20h, 0Eh, 20h, 0Fh, 10h, 1Ch
    db 10h, 1Ch, 10h, 1Ch, 10h, 1Ch, 18h, 15h, 18h, 19h, 20h, 17h
    db 20h, 17h, 18h, 20h, 18h, 1Eh, 20h, 16h, 28h, 0Eh, 28h, 0Ch
    db 18h, 0Fh, 20h, 0Bh, 18h, 15h, 10h, 0Ah, 10h, 09h, 08h, 0Ah
    db 10h, 0Ah, 10h, 0Ah, 18h, 07h, 10h, 0Eh, 18h, 0Ch, 18h, 0Bh
    db 28h, 1Dh, 20h, 1Ch, 20h, 1Ch, 28h, 18h, 28h, 24h, 28h, 1Fh
    db 18h, 20h, 20h, 1Fh, 20h, 1Fh, 20h, 1Fh, 10h, 15h, 10h, 15h
    db 10h, 18h, 18h, 18h, 28h, 14h, 28h, 12h, 20h, 1Ch, 08h, 05h
    db 18h, 07h, 20h, 0Ch, 20h, 15h, 18h, 06h, 18h, 08h, 18h, 16h
    db 20h, 1Ch, 18h, 1Fh, 28h, 1Eh, 20h, 1Ah, 20h, 13h, 10h, 13h
    db 18h, 12h, 18h, 0Bh, 18h, 05h, 30h, 1Bh, 30h, 1Dh, 30h, 29h
    db 30h, 20h, 20h, 03h, 20h, 05h, 28h, 0Bh, 30h, 13h, 38h, 1Bh
    db 40h, 20h, 40h, 1Fh, 40h, 1Fh, 40h, 20h, 30h, 27h, 30h, 1Dh
    db 30h, 1Eh, 30h, 1Bh, 40h, 22h, 38h, 24h, 28h, 20h, 40h, 23h
    db 40h, 2Bh, 38h, 2Dh, 20h, 25h, 20h, 25h, 20h, 22h, 20h, 25h
    db 30h, 2Eh, 30h, 2Bh, 38h, 1Eh, 28h, 1Ch, 28h, 18h, 38h, 10h
    db 20h, 31h, 20h, 3Bh, 20h, 30h, 38h, 22h, 40h, 1Bh, 20h, 1Eh
    db 20h, 1Ch, 20h, 20h, 28h, 15h, 20h, 20h, 20h, 1Fh, 20h, 1Eh
    db 30h, 1Ch, 50h, 20h, 28h, 1Eh, 28h, 23h, 28h, 3Eh, 38h, 16h
    db 38h, 18h, 38h, 17h, 28h, 10h, 28h, 12h, 20h, 0Eh, 68h, 29h
    db 10h, 16h, 18h, 17h, 18h, 17h, 18h, 17h, 20h, 17h, 18h, 18h
    db 20h, 18h, 20h, 18h, 20h, 17h, 20h, 1Bh, 20h, 1Bh, 20h, 18h
    db 18h, 18h, 20h, 14h, 30h, 1Ch, 40h, 1Ch, 30h, 1Fh, 30h, 26h
MapMarkerFrameSize label word
; Element 457 of FrameWidths/FrameHeights: low byte width 28h px, high byte height 22h rows
;   (frame 457).
; DATA: initialized state: read by ShowWorldMapScrollIn; no direct writer found; initial non-zero bytes
    db 28h, 22h, 20h, 1Ah, 30h, 17h, 00h, 00h
FrameHotX label byte
; DATA: FrameHotX: initialized state: read by DrawSpriteObjects, TestHitboxOverlap; no direct writer found; initial bytes 14
    db 14h
FrameHotY label byte
; DATA: FrameHotY: workspace: set by LoadSpriteSheet at run time; initial non-zero bytes; read by DrawSpriteObjects
    db 24h, 10h, 23h, 0Ch, 24h, 10h, 24h, 10h, 25h, 10h, 25h, 0Fh
    db 24h, 10h, 23h, 0Fh, 23h, 0Fh, 23h, 0Ch, 23h, 10h, 26h, 14h
    db 1Fh, 18h, 1Fh, 10h, 1Fh, 10h, 24h, 0Ch, 20h, 14h, 1Eh, 14h
    db 1Fh, 14h, 1Fh, 10h, 1Eh, 0Ch, 1Eh, 10h, 1Fh, 0Ch, 1Eh, 0Ch
    db 20h, 14h, 22h, 10h, 21h, 10h, 23h, 10h, 22h, 14h, 1Fh, 14h
    db 20h, 14h, 1Eh, 14h, 1Fh, 18h, 20h, 10h, 24h, 0Ch, 20h, 10h
    db 20h, 10h, 21h, 0Ch, 1Dh, 0Eh, 11h, 09h, 10h, 0Eh, 11h, 0Fh
    db 10h, 09h, 0Fh, 0Ah, 0Fh, 0Ch, 0Eh, 10h, 0Bh, 0Ch, 10h, 10h
    db 19h, 10h, 1Fh, 0Ch, 21h, 10h, 1Fh, 10h, 1Fh, 04h, 06h, 04h
    db 08h, 08h, 09h, 08h, 0Bh, 08h, 0Bh, 08h, 13h, 0Ch, 12h, 0Ch
    db 0Dh, 08h, 10h, 08h, 10h, 08h, 10h, 08h, 0Fh, 0Ch, 0Fh, 0Ch
    db 13h, 11h, 0Fh, 0Eh, 0Dh, 07h, 0Ah, 08h, 0Fh, 08h, 0Fh, 08h
    db 0Ch, 08h, 0Fh, 0Bh, 09h, 0Ch, 09h, 0Ch, 09h, 0Ch, 09h, 0Ch
    db 09h, 0Ch, 09h, 0Bh, 09h, 0Ch, 09h, 0Ch, 09h, 0Ch, 09h, 0Ch
    db 09h, 0Ch, 09h, 14h, 0Dh, 17h, 0Dh, 16h, 0Dh, 17h, 0Dh, 1Bh
    db 11h, 0Eh, 05h, 07h, 0Dh, 07h, 0Dh, 07h, 0Dh, 07h, 0Dh, 07h
    db 0Dh, 06h, 13h, 0Fh, 16h, 0Bh, 1Eh, 0Bh, 1Dh, 0Bh, 21h, 06h
    db 21h, 0Bh, 21h, 0Bh, 07h, 0Bh, 07h, 0Bh, 07h, 0Bh, 07h, 0Bh
    db 07h, 0Bh, 07h, 19h, 41h, 16h, 2Ch, 16h, 20h, 13h, 2Eh, 10h
    db 26h, 13h, 23h, 11h, 21h, 14h, 21h, 18h, 0Eh, 18h, 1Dh, 18h
    db 1Fh, 0Ch, 13h, 0Ch, 14h, 09h, 17h, 09h, 1Bh, 0Fh, 17h, 0Ch
    db 1Bh, 0Ch, 1Fh, 0Ch, 0Eh, 08h, 0Fh, 0Ch, 13h, 08h, 12h, 08h
    db 12h, 0Ch, 0Ch, 0Ch, 13h, 08h, 19h, 0Ch, 15h, 0Ch, 17h, 08h
    db 1Bh, 08h, 14h, 08h, 17h, 08h, 15h, 0Ch, 0Bh, 0Ch, 0Bh, 08h
    db 16h, 08h, 16h, 08h, 13h, 08h, 12h, 08h, 12h, 08h, 13h, 08h
    db 1Dh, 08h, 15h, 08h, 1Ch, 0Ch, 14h, 0Ch, 0Fh, 08h, 0Fh, 08h
    db 13h, 08h, 15h, 08h, 15h, 0Ch, 11h, 0Ch, 0Ch, 0Ch, 0Dh, 0Ch
    db 0Dh, 0Ch, 11h, 0Ch, 16h, 08h, 0Dh, 08h, 10h, 08h, 18h, 08h
    db 11h, 0Ch, 0Bh, 08h, 17h, 0Ch, 12h, 0Ch, 0Fh, 0Ch, 0Fh, 0Ch
    db 0Fh, 08h, 13h, 0Ch, 14h, 08h, 12h, 04h, 17h, 08h, 15h, 08h
    db 12h, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 0Ch, 17h, 08h, 12h, 08h
    db 10h, 08h, 0Eh, 08h, 16h, 10h, 0Dh, 0Ch, 10h, 0Ch, 12h, 08h
    db 0Dh, 0Ch, 0Eh, 08h, 13h, 08h, 19h, 04h, 16h, 08h, 0Dh, 08h
    db 13h, 0Ch, 10h, 0Ch, 12h, 0Ch, 0Dh, 08h, 0Fh, 08h, 1Ch, 08h
    db 0Eh, 08h, 18h, 0Ch, 12h, 10h, 14h, 10h, 11h, 08h, 0Bh, 08h
    db 1Ah, 0Ch, 12h, 0Ch, 0Dh, 0Ch, 0Ch, 08h, 0Fh, 08h, 13h, 08h
    db 13h, 08h, 13h, 08h, 13h, 08h, 13h, 0Ch, 10h, 0Ch, 16h, 08h
    db 12h, 0Ch, 10h, 08h, 0Ch, 08h, 0Ch, 08h, 0Bh, 10h, 10h, 14h
    db 0Eh, 14h, 0Eh, 14h, 0Eh, 10h, 0Eh, 10h, 0Dh, 08h, 12h, 08h
    db 12h, 0Ch, 12h, 10h, 29h, 10h, 1Dh, 0Ch, 14h, 14h, 21h, 18h
    db 1Ah, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h
    db 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h
    db 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h
    db 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 08h
    db 0Bh, 08h, 0Bh, 08h, 0Bh, 08h, 0Bh, 04h, 08h, 08h, 0Bh, 04h
    db 0Bh, 04h, 05h, 04h, 05h, 08h, 0Ch, 18h, 28h, 1Ch, 1Eh, 18h
    db 30h, 10h, 33h, 22h, 46h, 13h, 46h, 0Dh, 1Ah, 19h, 1Dh, 1Ch
    db 0Eh, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 08h
    db 0Ch, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 08h
    db 0Ch, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 10h, 15h, 04h
    db 0Ah, 08h, 0Ch, 08h, 0Ch, 08h, 0Ch, 20h, 1Fh, 10h, 10h, 04h
    db 0Ah, 18h, 15h, 07h, 0Bh, 04h, 0Ch, 08h, 0Ch, 08h, 1Ah, 0Ch
    db 18h, 10h, 1Dh, 0Ch, 1Eh, 10h, 1Dh, 18h, 28h, 10h, 13h, 10h
    db 19h, 0Ch, 1Ch, 10h, 0Eh, 10h, 0Fh, 10h, 0Eh, 10h, 0Fh, 08h
    db 1Ch, 08h, 1Ch, 08h, 1Ch, 08h, 1Ch, 0Ch, 15h, 0Ch, 19h, 10h
    db 17h, 11h, 17h, 0Ch, 20h, 0Ch, 1Fh, 10h, 16h, 14h, 0Eh, 14h
    db 09h, 0Ch, 0Fh, 0Fh, 0Bh, 0Ch, 15h, 08h, 0Ah, 08h, 09h, 04h
    db 0Ah, 08h, 0Ah, 08h, 0Ah, 0Ch, 07h, 08h, 0Eh, 0Ch, 0Ch, 0Ch
    db 0Bh, 14h, 1Dh, 10h, 1Ch, 10h, 1Ch, 14h, 18h, 14h, 24h, 14h
    db 1Fh, 0Ch, 20h, 0Fh, 1Fh, 0Dh, 1Fh, 10h, 1Fh, 02h, 15h, 01h
    db 15h, 0FFh, 18h, 0FFh, 18h, 10h, 14h, 10h, 14h, 0Ch, 1Ch, 04h
    db 05h, 0Ch, 07h, 10h, 0Ch, 10h, 15h, 0Ch, 06h, 0Ch, 08h, 0Ch
    db 16h, 10h, 1Ch, 0Ch, 1Fh, 14h, 1Eh, 10h, 1Ah, 10h, 13h, 08h
    db 13h, 0Ch, 12h, 0Ch, 0Bh, 0Ch, 05h, 18h, 1Bh, 18h, 1Dh, 18h
    db 29h, 18h, 20h, 10h, 03h, 10h, 05h, 14h, 0Bh, 18h, 13h, 1Bh
    db 1Ah, 20h, 20h, 1Eh, 1Fh, 20h, 1Fh, 21h, 20h, 18h, 27h, 18h
    db 1Dh, 15h, 1Eh, 18h, 1Bh, 20h, 22h, 1Ch, 24h, 14h, 20h, 20h
    db 23h, 20h, 2Bh, 1Ch, 2Dh, 10h, 25h, 10h, 25h, 10h, 22h, 10h
    db 25h, 18h, 2Eh, 18h, 2Bh, 1Ch, 1Eh, 14h, 1Ch, 14h, 18h, 1Ch
    db 10h, 10h, 31h, 10h, 3Bh, 10h, 30h, 1Ch, 22h, 20h, 1Bh, 20h
    db 32h, 28h, 21h, 20h, 28h, 14h, 15h, 10h, 20h, 10h, 1Fh, 10h
    db 1Eh, 18h, 1Ch, 28h, 20h, 14h, 1Eh, 14h, 23h, 14h, 3Eh, 1Ch
    db 19h, 1Ch, 19h, 1Ch, 19h, 14h, 10h, 14h, 12h, 10h, 0Eh, 34h
    db 29h, 08h, 16h, 0Ch, 17h, 0Ch, 17h, 0Ch, 17h, 10h, 17h, 0Ch
    db 18h, 10h, 18h, 10h, 18h, 10h, 17h, 10h, 1Bh, 10h, 1Bh, 10h
    db 18h, 0Ch, 18h, 10h, 14h, 19h, 1Ch, 20h, 1Bh, 18h, 1Dh, 18h
    db 26h, 14h, 22h, 10h, 1Ah, 17h, 17h, 00h, 00h
VScrollDirtyStepPtr label word
; Step table used while GridDirtyFlag != 0: VScrollCoarseStepTable (image) or VScrollStepTable
; (RunFrontEnd, CpuClass >= 3, real game only; attract demos before the first game keep the
; coarse table). Gameplay-observable through the camera position.
; DATA: workspace: set by RunFrontEnd at run time; initial bytes 4A 79; read by UpdateVerticalCamera
    db 4Ah, 79h
VScrollStepTable label byte
; 132 bytes: pixel distance to target row -> scroll step in pixels (1..16, fine steps).
; Indexed without a bound: indices >= 132 read VScrollCoarseStepTable, >= 264 read
; JumpArcVelTable (quirk, reads past).
; DATA: initialized state: read by UpdateVerticalCamera; no direct writer found; initial non-zero bytes
    db 01h, 01h, 01h, 01h, 01h, 01h, 02h, 02h, 02h, 02h, 02h, 02h
    db 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h, 02h
    db 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h
    db 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h, 03h
    db 03h, 03h, 03h, 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h
    db 04h, 04h, 04h, 04h, 05h, 05h, 05h, 05h, 05h, 05h, 05h, 05h
    db 05h, 06h, 06h, 06h, 06h, 06h, 06h, 06h, 07h, 07h, 07h, 07h
    db 07h, 07h, 08h, 08h, 08h, 09h, 09h, 09h, 0Ah, 0Ah, 0Bh, 0Bh
    db 0Ch, 0Dh, 0Eh, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h
    db 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h
    db 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h
VScrollCoarseStepTable label byte
; 132 bytes: distance -> step (1..16), larger steps than VScrollStepTable for short distances.
; Reached through VScrollDirtyStepPtr; indices >= 132 read JumpArcVelTable (reads past).
; DATA: initialized state: read by UpdateVerticalCamera; no direct writer found; initial non-zero bytes
    db 01h, 01h, 01h, 01h, 02h, 02h, 02h, 02h, 03h, 03h, 04h, 04h
    db 05h, 06h, 07h, 08h, 09h, 09h, 09h, 09h, 0Ah, 0Ah, 0Ah, 0Ah
    db 0Ah, 0Ah, 0Ah, 0Bh, 0Bh, 0Bh, 0Bh, 0Bh, 0Bh, 0Bh, 0Bh, 0Bh
    db 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Ch, 0Ch
    db 0Ch, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh
    db 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Dh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh
    db 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh
    db 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Eh, 0Fh, 0Fh, 0Fh, 0Fh, 0Fh, 0Fh
    db 0Fh, 0Fh, 0Fh, 0Fh, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h
    db 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h
    db 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h, 10h
JumpArcVelTable label word
; DATA: JumpArcVelTable: initialized state: read by UpdatePlayerStateJump; no direct writer found; initial non-zero bytes (LEN also covers ProjectileKindHandlers)
    db 0BFh, 0FFh, 0CDh, 0FFh, 0DDh, 0FFh, 0ECh, 0FFh, 0F6h, 0FFh, 0FBh, 0FFh
    db 0FEh, 0FFh, 0FFh, 0FFh, 00h, 00h, 10h, 00h, 60h, 00h, 80h, 00h
    db 0B0h, 00h, 00h, 01h, 00h, 02h
ProjectileKindHandlers label word
    dw offset ApplyProjectileHeavy
    dw offset ApplyProjectileLight
WeaponOverlayRows label word
; Weapon overlay tables 79F0h, 7A32h, 7A74h, 7ABCh (pointed to by WeaponOverlayTable below): 8-byte
; rows of body frame key, overlay frame, dx, dy; 55AAh ends a table, and a throwing weapon
; follows it with projectile VelX, VelY and its frame script (player.md).
; DATA: table: weapon overlay rows, constant
    db 22h, 00h, 3Ah, 00h, 0Bh, 00h, 10h, 00h, 23h, 00h, 3Bh, 00h
    db 07h, 00h, 19h, 00h, 24h, 00h, 3Ch, 00h, 0E9h, 0FFh, 02h, 00h
    db 25h, 00h, 3Dh, 00h, 0Bh, 00h, 03h, 00h, 26h, 00h, 3Eh, 00h
    db 08h, 00h, 15h, 00h, 0Eh, 00h, 3Fh, 00h, 0EEh, 0FFh, 1Bh, 00h
    db 0Fh, 00h, 40h, 00h, 08h, 00h, 12h, 00h, 10h, 00h, 41h, 00h
    db 0F7h, 0FFh, 0F6h, 0FFh, 0AAh, 55h, 22h, 00h, 0EBh, 00h, 0Fh, 00h
    db 1Fh, 00h, 23h, 00h, 0ECh, 00h, 0FAh, 0FFh, 0Fh, 00h, 24h, 00h
    db 0F0h, 00h, 0E6h, 0FFh, 0F6h, 0FFh, 25h, 00h, 0EEh, 00h, 14h, 00h
    db 00h, 00h, 26h, 00h, 0ECh, 00h, 0FAh, 0FFh, 0Fh, 00h, 0Eh, 00h
    db 0EFh, 00h, 0E7h, 0FFh, 14h, 00h, 0Fh, 00h, 0EBh, 00h, 0Eh, 00h
    db 1Fh, 00h, 10h, 00h, 0EDh, 00h, 0EEh, 0FFh, 0EBh, 0FFh, 0AAh, 55h
    db 22h, 00h, 43h, 00h, 08h, 00h, 27h, 00h, 23h, 00h, 43h, 00h
    db 02h, 00h, 1Eh, 00h, 24h, 00h, 44h, 00h, 0F4h, 0FFh, 0Dh, 00h
    db 25h, 00h, 44h, 00h, 02h, 00h, 1Eh, 00h, 0Eh, 00h, 44h, 00h
    db 00h, 00h, 20h, 00h, 0Fh, 00h, 43h, 00h, 08h, 00h, 25h, 00h
    db 10h, 00h, 44h, 00h, 0FAh, 0FFh, 03h, 00h, 0AAh, 55h, 0D0h, 00h
    db 0C0h, 0FFh, 43h, 00h, 44h, 00h, 45h, 00h, 5Bh, 00h, 0F8h, 0FFh
    db 22h, 00h, 12h, 01h, 08h, 00h, 13h, 00h, 23h, 00h, 13h, 01h
    db 02h, 00h, 0Ah, 00h, 24h, 00h, 14h, 01h, 0F4h, 0FFh, 0FDh, 0FFh
    db 25h, 00h, 15h, 01h, 02h, 00h, 0Ah, 00h, 0Eh, 00h, 14h, 01h
    db 00h, 00h, 0Ch, 00h, 0Fh, 00h, 12h, 01h, 08h, 00h, 11h, 00h
    db 10h, 00h, 12h, 01h, 0FAh, 0FFh, 0EFh, 0FFh, 0AAh, 55h, 0D0h, 00h
    db 0E0h, 0FFh, 12h, 01h, 13h, 01h, 14h, 01h, 15h, 01h, 0F8h, 0FFh
WeaponOverlayTable label word
; Weapon records, 4 x 5 bytes indexed by 5 * PlayerWeaponType: +0 word = overlay table pointer
; (8-byte rows: body frame key, overlay frame, dx, dy; 55AAh ends; a throwing weapon follows it
; with projectile VelX, VelY and its frame script), +2 WeaponRecoveryTime, +3 WeaponPower,
; +4 WeaponFlags. Values: w0 79F0h/2/19h/0, w1 7A32h/6/1Eh/0, w2 7A74h/6/14h/1, w3 7ABCh/0Ch/1Eh/3.
; DATA: initialized state: read by UpdatePlayerStateAttack, UpdatePlayerStateCharge +4; no direct writer found; initial bytes F0 79
    db 0F0h, 79h
WeaponRecoveryTime label byte
; Weapon record +2: AttackRecoveryTimer on the release frame (input forced to none meanwhile).
; DATA: initialized state: read by UpdatePlayerStateAttack, UpdatePlayerStateCharge +4; no direct writer found; initial bytes 02
    db 02h
WeaponPower label byte
; Weapon record +3: PlayerAttackPower (x4 while ChargeLevel != 0), hit points taken per hit.
; DATA: initialized state: read by UpdatePlayerStateAttack, UpdatePlayerStateCharge +4; no direct writer found; initial bytes 19
    db 19h
WeaponFlags label byte
; Weapon record +4: bit 0 = throws a projectile, projectile kind = (flags >> 1) & 3
; (ProjectileKindHandlers: 0 heavy, VelY += 20h; 1 light, VelY -= 10h).
; DATA: initialized state: read by UpdatePlayerStateAttack, UpdatePlayerStateCharge +4; no direct writer found; initial non-zero bytes
    db 00h, 32h, 7Ah, 06h, 1Eh, 00h, 74h, 7Ah, 06h, 14h, 01h, 0BCh
    db 7Ah, 0Ch, 1Eh, 03h
PlayerWeaponType label byte
; DATA: PlayerWeaponType: workspace: set by ProcessPlayerContacts, ProgramEntry +6 at run time; initial bytes 03
    db 03h
PlayerAttackPower label byte
; DATA: PlayerAttackPower: workspace: set by ProgramEntry, UpdatePlayerStateAttack +5 at run time; zero initially; read by ApplyFollowerHitToObjects, CheckBossHits +1
    db 00h
AltMomentumStep label byte
; DATA: AltMomentumStep: workspace: set by UpdatePlayer, UpdatePlayerRenderSlot at run time; initial bytes 03
    db 03h
AltPitchFrames label word
; Alt-mode overlay frames by AltMomentumStep 0..6 (7Ch 7Bh 7Ah 79h 7Dh 7Eh 7Fh), used for pose
; rows whose frame is >= 79h. The pose table follows at ds:7B29 (6-byte rows: body key word,
; overlay frame word, dx s8, dy s8; key 0 ends). Read by UpdatePlayerRenderSlot.
; DATA: initialized state: read by UpdatePlayerRenderSlot; no direct writer found; initial non-zero bytes
    db 7Ch, 00h, 7Bh, 00h, 7Ah, 00h, 79h, 00h, 7Dh, 00h, 7Eh, 00h
    db 7Fh, 00h, 27h, 00h, 77h, 00h, 0FEh, 0EFh, 28h, 00h, 77h, 00h
    db 00h, 0F0h, 29h, 00h, 77h, 00h, 00h, 0EFh, 2Ah, 00h, 77h, 00h
    db 01h, 0F0h, 2Bh, 00h, 77h, 00h, 00h, 0F1h, 2Ch, 00h, 77h, 00h
    db 0FEh, 0F1h, 2Dh, 00h, 77h, 00h, 01h, 0F2h, 2Eh, 00h, 77h, 00h
    db 0FFh, 0F5h, 2Fh, 00h, 77h, 00h, 02h, 0F0h, 30h, 00h, 79h, 00h
    db 0FAh, 0E7h, 31h, 00h, 79h, 00h, 0F7h, 0E1h, 32h, 00h, 79h, 00h
    db 0F5h, 0DFh, 33h, 00h, 79h, 00h, 0F3h, 0E1h, 34h, 00h, 79h, 00h
    db 0F3h, 0E1h, 00h, 00h
InputAnimTable label byte
; DATA: InputAnimTable: initialized state: read by UpdatePlayer; no direct writer found; initial non-zero bytes
    db 00h, 03h, 05h, 07h, 02h, 06h, 00h, 00h, 01h, 03h, 04h, 07h
    db 02h, 06h, 01h, 00h, 01h, 03h, 04h, 07h, 02h, 06h, 00h, 00h
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 09h, 00h, 0FEh, 0FFh
    db 2Fh, 00h, 0FEh, 0FFh, 00h, 00h, 00h, 00h, 01h, 00h, 01h, 00h
    db 02h, 00h, 02h, 00h, 03h, 00h, 03h, 00h, 04h, 00h, 04h, 00h
    db 05h, 00h, 05h, 00h, 0E8h, 0FFh, 27h, 00h, 27h, 00h, 28h, 00h
    db 28h, 00h, 29h, 00h, 29h, 00h, 2Ah, 00h, 2Ah, 00h, 2Bh, 00h
    db 2Bh, 00h, 2Ch, 00h, 2Ch, 00h, 0E8h, 0FFh, 0Bh, 00h, 0Bh, 00h
    db 0Bh, 00h, 0Bh, 00h, 0Ch, 00h, 0FEh, 0FFh, 22h, 00h, 22h, 00h
    db 23h, 00h, 23h, 00h, 24h, 00h, 24h, 00h, 24h, 40h, 0F2h, 0FFh
    db 15h, 00h, 15h, 00h, 15h, 00h, 15h, 00h, 16h, 00h, 16h, 00h
    db 16h, 00h, 16h, 00h, 17h, 00h, 17h, 00h, 17h, 00h, 17h, 00h
    db 18h, 00h, 18h, 00h, 18h, 00h, 18h, 00h, 13h, 00h, 13h, 00h
    db 13h, 00h, 13h, 00h, 14h, 00h, 14h, 00h, 14h, 00h, 14h, 00h
    db 0D0h, 0FFh, 12h, 00h, 12h, 00h, 12h, 00h, 12h, 00h, 12h, 00h
    db 11h, 00h, 11h, 00h, 11h, 00h, 11h, 00h, 11h, 00h, 0ECh, 0FFh
    db 25h, 00h, 25h, 00h, 25h, 00h, 26h, 00h, 26h, 00h, 26h, 00h
    db 0Eh, 00h, 0Eh, 00h, 0Eh, 40h, 0EEh, 0FFh, 0Fh, 00h, 0Fh, 00h
    db 0Fh, 00h, 23h, 00h, 23h, 00h, 23h, 00h, 10h, 00h, 10h, 00h
    db 10h, 40h, 0EEh, 0FFh, 21h, 00h, 0FEh, 0FFh, 19h, 00h, 19h, 00h
    db 1Ah, 00h, 1Ah, 00h, 1Bh, 00h, 1Bh, 00h, 1Ch, 00h, 1Ch, 00h
    db 0F8h, 0FFh, 06h, 00h, 06h, 00h, 06h, 00h, 07h, 00h, 07h, 00h
    db 07h, 00h, 06h, 00h, 06h, 00h, 06h, 00h, 06h, 00h, 07h, 00h
    db 07h, 00h, 07h, 00h, 07h, 00h, 06h, 00h, 06h, 00h, 06h, 00h
    db 06h, 00h, 06h, 00h, 07h, 00h, 07h, 00h, 07h, 00h, 07h, 00h
    db 07h, 00h, 0ECh, 0FFh, 09h, 00h, 09h, 00h, 09h, 00h, 09h, 00h
    db 0Ah, 00h, 0Ah, 00h, 0Ah, 00h, 0Ah, 00h, 09h, 00h, 09h, 00h
    db 09h, 00h, 09h, 00h, 08h, 00h, 08h, 00h, 08h, 00h, 08h, 00h
    db 0E0h, 0FFh, 1Dh, 00h, 1Dh, 00h, 1Dh, 00h, 1Fh, 00h, 1Fh, 00h
    db 1Fh, 00h, 0F4h, 0FFh
AnimSeqPtrTable label word
; DATA: AnimSeqPtrTable: initialized state: read by SetPlayerAnim, SetPlayerAnimLocked +3; no direct writer found; initial non-zero bytes
    db 9Fh, 7Bh, 0A7h, 7Bh, 0DBh, 7Bh, 0E7h, 7Bh, 0F7h
; DATA: continuation of AnimSeqPtrTable (the classifier split the table by byte pattern)
    db 7Bh, 29h, 7Ch, 3Fh, 7Ch, 53h, 7Ch, 67h, 7Ch, 00h
; DATA: continuation of AnimSeqPtrTable (the classifier split the table by byte pattern)
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
    db 00h, 7Dh, 7Ch, 0AFh, 7Ch, 6Bh, 7Ch, 0D1h, 7Ch
; DATA: padding/unused: no reference found (searched routine accessors)
    db 24 dup(0)
; DATA: continuation of AnimSeqPtrTable (the classifier split the table by byte pattern)
    db 0A3h, 7Bh, 0C1h, 7Bh, 00h, 00h, 0A3h, 7Bh, 0A3h, 7Bh, 0A3h, 7Bh
    db 0A3h, 7Bh, 0A3h, 7Bh
StateHandlers label word
    dw offset UpdatePlayerStateIdle
    dw offset UpdatePlayerStateRun
    dw offset UpdatePlayerStateJump
    dw offset UpdatePlayerStateAttack
    dw offset UpdatePlayerStateCharge
    dw offset UpdatePlayerStateCrouch
    dw offset UpdatePlayerStateAttack
    dw offset UpdatePlayerStateAttack
    dw offset UpdatePlayerStateHurt
; DATA: padding/unused: no reference found (searched routine accessors) (LEN also covers AltStateHandlers)
    db 46 dup(0)
AltStateHandlers label word
    dw offset UpdatePlayerStateCrouch
    dw offset UpdatePlayerStateRun
    dw offset UpdatePlayerAltStateBounce
    dw offset UpdatePlayerStateCrouch
    dw offset UpdatePlayerStateCrouch
    dw offset UpdatePlayerStateCrouch
    dw offset UpdatePlayerStateCrouch
    dw offset UpdatePlayerStateCrouch
; DATA: text
    db 'LEVEL COMPLETED$'
; DATA: text
    db 'SCORE$'
SideTileHandlers label word
    dw offset SideTileWallImpactHandler
    dw offset SideTileBlockStop
    dw offset TriggerPlayerRespawn
GroundTileHandlers label word
    dw offset GroundTileSnapOrFall
    dw offset GroundTileLand
    dw offset GroundTileLandTraction1
    dw offset GroundTileLandTraction2
    dw offset GroundTileLandTraction3
    dw offset GroundTileReleaseLand
    dw offset TriggerPlayerRespawn
CeilingTileHandlers label word
    dw offset CeilingTileNone
    dw offset CeilingTileHeadBump
    dw offset TriggerPlayerRespawn
L5Projectile label word
; Level-5 projectile records at 7DAFh, 5 records of 11 bytes: +0 word X, +2 word Y, +4 word frame
; (FFFFh = free), +6 word Y velocity (>>4 per frame), +8 word drift accumulator, +0Ah byte drift
; step (negated at +-20h). Mirrored into render slots 55EEh.. by UpdateLevel5Sequence; +4 is
; the base frame, and the mirror slot shows +1/+2 while drifting right/left.
; DATA: L5Projectile: 55 bytes of workspace; filled with 0FFh by code at MODULE3 2021 (mov di,7DAFh)
    db 55 dup(0)
; Chain-dot pool at 7DE6h, 20 records of 6 bytes: +0 word anchor X (FFFFh = free), +2 word anchor
; Y, +4 byte angle index (256 per turn; X uses SineTable, Y uses CosineTable = cosine), +5 byte
; distance (pixels). UpdateEffectParticles plots one XOR pixel at anchor + distance * (sin, cos)
; and frees the record in the same frame. Written by SpawnDebrisLine (rope of rope children).
DebrisRecord label word
; Debris pool at 7DE6h, 20 records of 6 bytes: +0 word X (FFFFh = free), +2 word Y, +4 byte kind
; (AL from SpawnDebrisLine), +5 byte phase. Walked by the effect system (UpdateEffectParticles, bp = 20).
; pre2_port 4.12 names +4 angle and +5 speed; the writer here does not prove that.
; DATA: DebrisRecord: 120 bytes of workspace; filled with 0FFh by code at MODULE3 2017 (mov di,7DE6h)
    db 120 dup(0)
SideTileClassTable label byte
; DATA: side tile class table (xlat index = tile id; filled by LoadLevel)
    db 256 dup(0)
GroundTypeTable label byte
; DATA: ground type table (xlat index = tile id; filled by LoadLevel)
    db 256 dup(0)
TileFlagsTable label byte
; DATA: table: tile flags, 256 x byte (&0Fh handler, 40h foreground, 10h side-solid); filled by LoadLevel from the level file (step 5 copy 7E5Eh..9202h)
    db 256 dup(0)
CameraBandTopRow label word
; DATA: level data: written by LoadLevel (block copy from the level file) and ResetLevelState (template copy); read by UpdateVerticalCamera; zero initially
    db 00h, 00h
LevelStartX label word
; DATA: level data: written by LoadLevel (block copy from the level file) and ResetLevelState (template copy); read by LoadLevel, ResetRenderSlots; zero initially
    db 00h, 00h
LevelStartY label word
; DATA: level data: written by LoadLevel (block copy from the level file) and ResetLevelState (template copy); read by LoadLevel, ResetRenderSlots; zero initially
    db 00h, 00h
CameraRightLimitCol label word
; DATA: CameraRightLimitCol: workspace: set by TryCaveTrigger at run time; zero initially; read by ScrollViewRight, UpdatePlayer
    db 00h, 00h
LevelFlags label byte
; DATA: LevelFlags: workspace: set by TryCaveTrigger at run time; zero initially; read by EnterLevelView, GroundTileReleaseLand +9
    db 00h
TileForegroundGraphic label word
; 256 words, indexed by tile id: 128-byte graphic number in FRONT.SQZ (segment ForegroundTileSegment) used by
; DrawForegroundTile; meaningful only for tiles with TileFlagsTable bit 40h (other words are
; editor residue up to FFFDh). The 652-byte db row also spans the 20 cave-trigger records at
;   8367h
; (7 bytes: word source tile, word camera col/row, word destination col/row, byte
;   ScrollFollowGate).
; DATA: table: word per tile (FRONT.SQZ graphic per tile, used for tiles with flag 40h; 8167h..83F2h also spans the cave-trigger table at 8367h); filled by LoadLevel from the level file (step 5 copy 7E5Eh..9202h)
    db 652 dup(0)
; DATA: proximity trigger records, 15 x 10 bytes (+0 map offset, +2 width, +3 rows)
    db 150 dup(0)
; DATA: table: entity arena, variable-stride records (byte 0 = stride, word +2 = ENT_SPRITE; stride > 32h ends); filled by LoadLevel from the level file (step 5 copy 7E5Eh..9202h)
    db 2048 dup(0)
SpriteBankA label word
; DATA: SpriteBankA: workspace: set by RebaseEntitySpriteRefs at run time; initial bytes 35 00; read by ScrollEffectSources
    db 35h, 00h
SpriteBankB label word
; DATA: SpriteBankB: workspace: set by RebaseEntitySpriteRefs at run time; initial bytes 38 01
    db 38h, 01h
; DATA: secret-tile patch records, 80 x 5 bytes (+0 new tile, +1 saved tile, +3 offset)
    db 400 dup(0)
TileSolidProps label byte
; DATA: tile solid/slope property table (xlat index = tile id; filled by LoadLevel)
    db 256 dup(0)
; DATA: effect source records, 70 x 7 bytes (+4 word X, FFFFh = inactive)
    db 490 dup(0)
; DATA: terrain entity records, 16 x 15 bytes (+4 word X, FFFFh = inactive)
    db 240 dup(0)
BossMinX label word
; Boss level data (template 9203h -> 815Eh): BossMinX..BossMaxX bound BossX (signed; a move
; outside is dropped, the velocity kept). Level 2: 0C70h..0FD0h, level 8: 0680h..08C0h.
; DATA: level data: written by LoadLevel (block copy from the level file) and ResetLevelState (template copy); read by UpdateBossFight; zero initially
    db 00h, 00h
BossMaxX label word
; DATA: level data: written by LoadLevel (block copy from the level file) and ResetLevelState (template copy); read by UpdateBossFight; zero initially
    db 00h, 00h
BossLevelFactor label byte
; Per-level boss factor (level 2: 2, level 8: 3): aimed-jump reach 50h * factor px, and
; BossCounter loses 4 - factor per player contact.
; DATA: level data: written by LoadLevel (block copy from the level file) and ResetLevelState (template copy); read by ApplyBossPartContact, UpdateBossFight; zero initially
    db 00h
BossEnergy label word
; DATA: BossEnergy: workspace: set by CheckBossHits at run time; zero initially; read by UpdateBossFight
    db 00h, 00h
; 0FFh = inactive (UpdateObjects skips the boss); 0 dormant, 1 watch, 2 leap/aimed jump,
; 3 attack, 4 pound, 5 hit stagger, 6 defeated (BossEnergy went negative), 7 retreat.
; Loaded from level data (0 on levels 2 and 8, 0FFh elsewhere); restored on respawn.
BossState label byte
; 0FFh = inactive; 0..5 and 7 are active states (not individually named); 6 = defeated (set when
; BossEnergy goes below zero).
; DATA: BossState: workspace: set by CheckBossHits, UpdateBossFight at run time; zero initially; read by UpdateObjects
    db 00h
BossX label word
; DATA: BossX: workspace: set by UpdateBossFight at run time; zero initially; read by ApplyBossPartContact, CheckBossHits
    db 00h, 00h
BossY label word
; DATA: BossY: word; written by UpdateBossFight; zero initially
    db 2 dup(0)
LevelTemplate label byte
; Pristine copy of the mutable level block 815Eh..9202h (10A5h bytes): written by LoadLevel after
; the level file is copied in, copied back over 815Eh by ResetLevelState at every level start
; and respawn (game-state.md section 2).
; DATA: workspace: set by LoadLevel at run time; zero initially; read by ResetLevelState
    db 4261 dup(0)
CellChangeMarks label byte
; 80 bytes, one per cell-change record (8C8Dh). Flood fill of TriggerCellChangeGroup: 1 = revealed
; in this fill. RestartFromCheckpoint reuses it as a snapshot: 1 = record still pending.
; DATA: workspace: set by TriggerCellChangeGroup at run time; zero initially
    db 80 dup(0)
; DATA: text
    db 'PRESENT.SQZ', 0
; DATA: text
    db 'TITUS.SQZ', 0
WanderDistSqLow label word
; Low word of the 32-bit squared child-to-player distance dX*dX + dY*dY (pixels squared), written
; and read only inside one UpdateWanderingChild call (threat test < 2710h = 100 px).
; DATA: workspace: set by UpdateWanderingChild at run time; zero initially
    db 00h, 00h
WanderDistSqHigh label word
; High word of the 32-bit squared distance (see WanderDistSqLow).
; DATA: workspace: set by UpdateWanderingChild at run time; zero initially
    db 00h, 00h
FollowerOverlapMode label byte
; DATA: FollowerOverlapMode: workspace: set by UpdateFollowerSlots, UpdateLevel5Sequence at run time; initial non-zero bytes; read by TestHitboxOverlap
    db 00h, 00h, 17h, 10h, 10h, 07h, 14h, 04h, 04h, 04h, 00h, 00h
    db 00h, 00h, 00h, 00h, 00h, 00h
Level5HitRecoil label byte
; Frames of level 5 hit recoil (6 on a hit); at 1 the hit poses are undone; pose steps wait.
; DATA: workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially
    db 00h
Level5HitsLeft label byte
; Hits left in the level 5 phase: 5 for phase 0 (TryCaveTrigger), then 7 per phase.
; DATA: workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially
    db 00h
Level5Phase label word
; Level 5 tree phase: 0, 1, 2 fighting (targets slot 103, 105, 107), 3 defeated. Outside the
; respawn template; TryCaveTrigger resets its low byte.
; DATA: Level5Phase: workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially; read by SpawnChildOnPlayerBox, UpdateObjects
    db 00h, 00h
Level5PartCFrame label byte
; Level 5 part C (slot 103, phase 0 only) frame 0..2, advanced every 4th SpritePassCounter.
; DATA: workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially
    db 00h
Level5PartBPose label byte
; Level 5 part B (slots 105/104, phases 0-1) pose 0..2, 3 = hit pose.
; DATA: workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially
    db 00h
Level5PartAPose label byte
; Level 5 part A (slots 107/106) pose 0..2, 3 = hit pose; poses 0 and 2 drop a leaf. Becomes
; 0FFh after a phase-2 hit at pose 0 (reads past the pose table).
; DATA: workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially
    db 00h
Level5StepTimer label byte
; Frames until the next level 5 pose step (u8, saturating decrement every frame).
; DATA: workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially
    db 00h
Level5StepsLeft label byte
; Level 5 pose steps left before a random rest; reloaded with (random & 0Fh) * 8 (0 wraps to
; 255 steps).
; DATA: workspace: set by TryCaveTrigger, UpdateLevel5Sequence at run time; zero initially
    db 00h, 00h
LastSpawnedChild label word
; Pointer to the child made by the latest successful spawn (set in SpawnChildAtOwner,
; SpawnDropOverPlayer, SpawnChildOnPlayerBox, SpawnFixedChild and SpawnChildOnApproach paths).
; UpdateObjects reads it to patch the new child's script pointer.
; DATA: LastSpawnedChild: workspace: set by SpawnChildAtOwner, SpawnChildOnPlayerBox +3 at run time; zero initially; read by UpdateObjects
    db 00h, 00h
LandingFlag label byte
; DATA: LandingFlag: workspace: set by TestHitboxOverlap at run time; zero initially; read by CheckPlayerBossContact, ProcessPlayerContacts +1
    db 00h
LandingDepth label word
; DATA: LandingDepth: workspace: set by TestHitboxOverlap at run time; zero initially; read by ProcessPlayerContacts
    db 00h, 00h
BiosSeed label word
; DATA: BiosSeed: workspace: set by ComputePasswordCode at run time; zero initially
    db 00h, 00h
BiosSeedReady label byte
; DATA: BiosSeedReady: workspace: set by ComputePasswordCode at run time; zero initially
    db 00h
EffectOriginX label word
; DATA: EffectOriginX: workspace: set by DestroyObjectWithDebris, DrainPlayerEnergy +7 at run time; zero initially; read by SpawnEffectBurst
    db 00h, 00h
EffectOriginY label word
; DATA: EffectOriginY: workspace: set by DestroyObjectWithDebris, DrainPlayerEnergy +8 at run time; zero initially; read by SpawnEffectBurst
    db 00h, 00h
EffectFrame label word
; DATA: EffectFrame: workspace: set by DestroyObjectWithDebris, DrainPlayerEnergy +8 at run time; zero initially; read by SpawnEffectBurst
    db 00h, 00h
LastEffectTick label word
; DATA: LastEffectTick: workspace: set by TickCellChangeTimer at run time; zero initially
    db 00h, 00h
LastDebrisSlot label word
; DATA: LastDebrisSlot: workspace: set by SpawnDebrisElement at run time; zero initially; read by DestroyObjectWithDebris
    db 00h, 00h
ScriptFrameFlags label byte
; Bits 13..15 of the last script frame command (copied by UpdateObjects). Read by child
; handlers after the step (UpdateLeapChild, UpdateChargerChild, CullChildAt paths).
; DATA: ScriptFrameFlags: workspace: set by UpdateObjects at run time; zero initially; read by UpdateChargerChild, UpdateLeapChild
    db 00h
PlayerBoxSpawnIndex label word
; Byte offset 0, 2, .., 0Eh into PlayerBoxSpawnOffsets: the next X offset of an entity kind 10
; spawn. Advanced by 2 (mod 10h) on every allocation, also when the ground search then fails.
; Zeroed at level start (LevelRestart path), kept across checkpoint respawns.
; DATA: workspace: set by ProgramEntry, SpawnChildOnPlayerBox at run time; zero initially
    db 00h, 00h
PlayerBoxSpawnOffsets label word
; 8 signed words: child X = PlayerX + offset for SpawnChildOnPlayerBox, cycled by
; PlayerBoxSpawnIndex: +120, +100, -90, +110, -120, +40, +80, +60 pixels. Read-only.
; DATA: initialized state: read by SpawnChildOnPlayerBox; no direct writer found; initial non-zero bytes
    db 78h, 00h, 64h, 00h, 0A6h, 0FFh, 6Eh, 00h, 88h, 0FFh, 28h, 00h
    db 50h, 00h, 3Ch, 00h
BonusPointTable label word
; DATA: BonusPointTable: word points per item class 0..10h (10 .. 10000)
; DATA: score table: word per debris code 4Ah..5Ah (10,20,..,10000); ScoreLow/High += it
    db 0Ah, 00h, 14h, 00h, 1Eh, 00h, 32h, 00h, 3Ch, 00h, 46h, 00h
    db 4Bh, 00h, 50h, 00h, 64h, 00h, 0C8h, 00h, 0F4h, 01h, 20h, 03h
    db 0E8h, 03h, 0D0h, 07h, 0B8h, 0Bh, 70h, 17h, 10h, 27h
BonusItemClass label byte
; Index = tally item type - 39h; value = class 0..10h into BonusPointTable. Entries 6Eh/6Fh
; (9Ah) belong to the hazard types 0A7h/0A8h and are never counted.
; DATA: BonusItemClass: byte class per tally item index 0..6Fh (StompPopupFrames follows)
    db 10h, 0Fh, 0Dh, 0Eh, 0Ch, 0Ch, 0Dh, 0Eh, 00h, 00h, 00h, 00h
    db 00h, 00h, 00h, 00h, 00h, 00h, 03h, 03h, 02h, 02h, 01h, 01h
    db 03h, 02h, 03h, 03h, 03h, 02h, 03h, 00h, 00h, 00h, 00h, 00h
    db 01h, 02h, 02h, 03h, 03h, 01h, 03h, 03h, 01h, 03h, 0Bh, 01h
    db 00h, 03h, 01h, 03h, 02h, 02h, 02h, 00h, 03h, 02h, 01h, 00h
    db 02h, 03h, 01h, 01h, 01h, 02h, 03h, 01h, 03h, 03h, 00h, 09h
    db 0Ah, 08h, 08h, 09h, 0Ah, 08h, 07h, 08h, 0Bh, 0Ah, 04h, 06h
    db 04h, 07h, 05h, 04h, 04h, 05h, 07h, 04h, 0Bh, 07h, 03h, 06h
    db 06h, 06h, 06h, 03h, 06h, 0Ah, 07h, 05h, 05h, 0Bh, 0Ah, 08h
    db 09h, 00h, 9Ah, 9Ah
StompPopupFrames label word
; Popup frames for repeated stomps on one child (count in child +10h bits 2..7): stomps 2, 4, 6,
; 8, 10 spawn E0h, E1h, 12Dh, 12Eh, 12Fh (words at +2..+0Ah, read unaligned). Word 0 is never
; read here; its low byte 9Bh is BonusItemClass[70h], read by the tally only with a zero count.
; DATA: initialized state: read by ProcessPlayerContacts; no direct writer found; initial non-zero bytes
    db 9Bh, 00h, 0E0h, 00h, 0E1h, 00h, 2Dh, 01h, 2Eh, 01h, 2Fh, 01h
KillPopupCounts label byte
; Score-popup pieces per destroyed child: index (child hit counter +10h >> 3) & 7. 6 entries
; 1, 2, 3, 4, 6, 8; indices 6 and 7 would read BossStateTimer (unreachable: the counter
; stays below 30h, see ProcessPlayerContacts).
; DATA: debris count table: byte i = pieces for (object phase >> 3) & 7 (6 bytes + 2 zero)
    db 01h, 02h, 03h, 04h, 06h, 08h
BossStateTimer label word
; Frames in the current boss state (u16); not reset by level setup.
; DATA: BossStateTimer: workspace: set by CheckBossHits, UpdateBossFight at run time; zero initially
    db 00h, 00h
BossOpByte label byte
; The current boss animation op byte: op = byte & 0BFh, bit 6 = lowered variant (P1 + 2 px,
; P2..P4 + 1 px).
; DATA: workspace: set by UpdateBossFight at run time; zero initially; read by ComputeBossPose
    db 00h
BossMirrored label byte
; 1 when BossX < PlayerX (unsigned): parts mirrored (joint dx negated, frame bit 15 toggled).
; DATA: workspace: set by UpdateBossFight at run time; zero initially; read by ComputeBossPose
    db 00h
BossDistX label word
; abs(PlayerX - BossX), 16-bit; activity gate 190h, engage/disengage 0FAh.
; DATA: BossDistX: workspace: set by UpdateBossFight at run time; zero initially
    db 00h, 00h
BossHitTick label word
; SpritePassCounter of the last damaging hit; hits within 16h ticks are ignored. Never reset
; (SpritePassCounter is zeroed at each level setup).
; DATA: workspace: set by CheckBossHits at run time; zero initially
    db 00h, 00h
BossAnimCursor label word
; Cursor in the boss animation scripts (0A427h..0A484h): ops 00h..7Fh, jumps 80h..FFh.
; DATA: workspace: set by UpdateBossFight at run time; initial bytes 27 A4
    db 27h, 0A4h
BossAnimPtr label word
; Animation script requested by the boss state machine; a change restarts BossAnimCursor.
; DATA: BossAnimPtr: workspace: set by UpdateBossFight at run time; zero initially
    db 00h, 00h
BossPart0X label word
; Boss pose, five {X, Y, frame} triples P0..P4 at 0A403h (6 bytes each), written by
; ComputeBossPose; P0 = anchor (BossX, BossY). The *FrameHi labels are the frame words' high
; bytes (mirror toggles), not separate words.
; DATA: workspace: set by UpdateBossFight at run time; zero initially; read by ComputeBossPose
    db 00h, 00h
BossPart0Y label word
; DATA: workspace: set by UpdateBossFight at run time; zero initially; read by ComputeBossPose
    db 00h, 00h
BossPart0Frame label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossPart0FrameHi label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossPart1X label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h, 00h
BossPart1Y label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h, 00h
BossPart1Frame label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossPart1FrameHi label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossPart2X label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h, 00h
BossPart2Y label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h, 00h
BossPart2Frame label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossPart2FrameHi label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossPart3X label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h, 00h
BossPart3Y label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h, 00h
BossPart3Frame label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossPart3FrameHi label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossPart4X label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h, 00h
BossPart4Y label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h, 00h
BossPart4Frame label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossPart4FrameHi label word
; DATA: workspace: set by ComputeBossPose at run time; zero initially
    db 00h
BossStrikePartSlot label word
; Render slot (103..107) holding part P4: contact hurts the player.
; DATA: workspace: set by PlaceBossParts at run time; zero initially; read by CheckPlayerBossContact
    db 00h, 00h
BossGuardPartSlot label word
; Render slot holding part P3: hurts the player; with frame 19Ch/19Dh it blocks weapons.
; DATA: workspace: set by PlaceBossParts at run time; zero initially; read by CheckHazardHitsBoss, CheckPlayerBossContact
    db 00h, 00h
BossWeakPartSlot label word
; Render slot holding part P2: the only part weapons damage; the player bounces on it.
; The bytes after it are the boss animation scripts (0A427h).
; DATA: workspace: set by PlaceBossParts at run time; initial non-zero bytes; read by CheckHazardHitsBoss, CheckPlayerBossContact
    db 00h, 00h
BossAnimScripts label byte
; DATA: boss animation scripts: op bytes 00h..7Fh, relative jumps 80h..FFh (12 scripts)
; DATA: workspace: set by PlaceBossParts at run time; initial non-zero bytes; read by CheckHazardHitsBoss, CheckPlayerBossContact
    db 00h, 00h, 00h, 00h, 00h, 00h, 40h, 40h, 40h, 40h
    db 40h, 40h, 0F4h, 00h, 00h, 00h, 40h, 40h, 40h, 0FAh, 10h, 50h
    db 10h, 11h, 51h, 11h, 10h, 50h, 10h, 11h, 51h, 11h, 10h, 50h
    db 10h, 11h, 51h, 11h, 00h, 00h, 40h, 40h, 00h, 00h, 40h, 40h
    db 00h, 00h, 40h, 40h, 00h, 00h, 40h, 40h, 0DEh, 03h, 0FFh, 04h
    db 0FFh, 07h, 0FFh, 0Dh, 0Dh, 0Dh, 0Eh, 0Eh, 0Eh, 0FAh, 0Dh, 0Dh
    db 0Ch, 0Ch, 0FCh, 0Dh, 0Dh, 0Eh, 0Eh, 0FCh, 12h, 12h, 52h, 12h
    db 0Eh, 0Eh, 4Eh, 0Eh, 0F8h, 05h, 0FFh, 05h, 05h, 0Fh, 0Fh, 0FCh
Level5PartAPoses label word
; DATA: level 5 part A poses: 4 rows x 2 {X, Y, frame} (slots 107, 106); row 3 = hit
    db 0A9h, 03h, 0D4h, 07h, 0A4h, 01h, 0D1h, 03h, 0B9h, 07h, 0A5h, 01h
    db 0A2h, 03h, 0A6h, 07h, 0A6h, 01h, 0B4h, 03h, 9Fh, 07h, 0A7h, 01h
    db 96h, 03h, 8Ah, 07h, 0A8h, 01h, 0B6h, 03h, 9Ch, 07h, 0A9h, 01h
    db 0E0h, 03h, 95h, 07h, 0B6h, 01h, 00h, 00h, 00h, 00h, 0FFh, 0FFh
Level5PartBPoses label word
; DATA: level 5 part B poses: 4 rows x 2 {X, Y, frame} (slots 105, 104); row 3 = hit
    db 0D5h, 03h, 0C1h, 07h, 0AAh, 01h, 0FAh, 03h, 0B6h, 07h, 0ABh, 01h
    db 0E8h, 03h, 0A8h, 07h, 0ACh, 01h, 0FFh, 03h, 88h, 07h, 0ADh, 01h
    db 0D9h, 03h, 9Bh, 07h, 0AEh, 01h, 0FFh, 03h, 0A8h, 07h, 0AFh, 01h
    db 05h, 04h, 0A9h, 07h, 0B7h, 01h, 00h, 00h, 00h, 00h, 0FFh, 0FFh
Level5PartCFrames label word
; DATA: level 5 part C frames: 3 x {X, Y, frame} (slot 103)
    db 0E3h, 03h, 73h, 07h, 0B0h, 01h, 0E4h, 03h, 71h, 07h, 0B1h, 01h
    db 0E4h, 03h, 73h, 07h, 0B2h, 01h
Level9ScheduleCursor label word
; Next entry of the level 9 schedule at 0A4F9h: {script, repeat count} words; an FFFFh entry
; holds a relative wrap (FFE8h back to the start).
; DATA: workspace: set by RunLevel9Script at run time; initial non-zero bytes
    db 0F9h, 0A4h
Level9Schedule label word
; DATA: level 9 schedule: 6 x {script, repeat count}, then FFFFh, relative wrap FFE8h
; DATA: workspace: set by RunLevel9Script at run time; initial non-zero bytes
    db 1Bh, 0A5h, 05h, 00h, 5Ah, 0A5h, 01h, 00h, 1Bh, 0A5h
    db 03h, 00h, 5Ah, 0A5h, 02h, 00h, 1Bh, 0A5h, 02h, 00h, 40h, 0A5h
    db 01h, 00h, 0FFh, 0FFh, 0E8h, 0FFh
Level9RepeatsLeft label byte
; Script loop jumps left before the next level 9 schedule entry.
; DATA: workspace: set by RunLevel9Script at run time; zero initially
    db 00h
Level9HitCycle label byte
; Level 9 hit counter mod 4 (starts 3): at 0 the hit plays script 0A540h instead of 0A534h.
; DATA: workspace: set by RunLevel9Script at run time; zero initially
    db 00h
Level9ScriptPtr label word
; FFFFh = level 9 boss not started (ResetLevelState writes it on every level setup).
; Level-9 bytecode cursor (RunLevel9Script). pre2_port conflict M lists this address as the boss
; state; the code shows a bytecode cursor (FFh/FEh/FDh opcodes).
; DATA: Level9ScriptPtr: workspace: set by ResetLevelState, RunLevel9Script at run time; initial bytes 1B A5
    db 1Bh, 0A5h
Level9BossEnergy label word
; Level 9 boss hits left: 18h at start, -1 per frame with a weapon in the window (byte,
; saturating); 0 = defeated (sparkles emitted once). The bytes after it are the scripts.
; DATA: workspace: set by RunLevel9Script at run time; initial non-zero bytes
    db 00h, 00h
Level9Scripts label byte
; DATA: level 9 scripts: glyphs 00h..7Fh, FDh sound, FEh/FFh particles, jumps
; DATA: workspace: set by RunLevel9Script at run time; initial non-zero bytes
    db 01h, 01h, 01h, 01h, 01h, 01h, 01h, 01h, 01h, 01h
    db 01h, 01h, 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h, 04h
    db 04h, 04h, 0E8h, 03h, 03h, 03h, 0FDh, 03h, 03h, 03h, 03h, 03h
    db 03h, 03h, 0F1h, 00h, 00h, 0FFh, 03h, 03h, 0FEh, 03h, 00h, 00h
    db 00h, 03h, 03h, 03h, 03h, 00h, 0FEh, 00h, 03h, 03h, 03h, 00h
    db 00h, 03h, 03h, 03h, 0E7h, 04h, 04h, 04h, 04h, 04h, 04h, 04h
    db 01h, 01h, 01h, 01h, 01h, 01h, 01h, 00h, 00h, 00h, 0FFh, 00h
    db 00h, 00h, 00h, 0EAh
BossOpTable label word
; DATA: boss ops: 13h x {frame words P0..P4, part pointers for slots 103..107}
    db 0A2h, 01h, 9Ah, 01h, 95h, 01h, 9Fh, 01h
    db 0A0h, 01h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h
    db 0A2h, 01h, 9Ah, 01h, 96h, 01h, 9Dh, 01h, 0A0h, 01h, 1Bh, 0A4h
    db 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h, 0A2h, 01h, 9Ah, 01h
    db 96h, 01h, 9Ch, 01h, 0A0h, 01h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h
    db 03h, 0A4h, 15h, 0A4h, 0A1h, 01h, 99h, 01h, 96h, 01h, 9Dh, 01h
    db 9Dh, 81h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h
    db 0A2h, 01h, 9Bh, 01h, 96h, 01h, 9Dh, 01h, 9Dh, 81h, 1Bh, 0A4h
    db 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h, 0A2h, 01h, 99h, 01h
    db 98h, 81h, 9Eh, 01h, 9Eh, 81h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h
    db 03h, 0A4h, 15h, 0A4h, 0A2h, 01h, 9Ah, 01h, 98h, 01h, 9Ch, 01h
    db 9Dh, 81h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h
    db 0A2h, 01h, 9Ah, 01h, 95h, 01h, 9Eh, 01h, 9Eh, 81h, 1Bh, 0A4h
    db 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h, 0A2h, 01h, 99h, 01h
    db 95h, 01h, 9Eh, 01h, 9Dh, 81h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h
    db 03h, 0A4h, 15h, 0A4h, 0A3h, 01h, 99h, 01h, 95h, 01h, 9Eh, 01h
    db 9Dh, 81h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h
    db 0A2h, 01h, 99h, 01h, 95h, 01h, 9Eh, 01h, 0A0h, 01h, 1Bh, 0A4h
    db 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h, 0A3h, 01h, 99h, 01h
    db 95h, 01h, 9Dh, 01h, 0A0h, 01h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h
    db 03h, 0A4h, 15h, 0A4h, 0A3h, 01h, 9Bh, 01h, 95h, 01h, 9Eh, 01h
    db 9Dh, 81h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h
    db 0A3h, 01h, 9Bh, 01h, 95h, 01h, 9Dh, 01h, 9Dh, 81h, 1Bh, 0A4h
    db 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h, 0A3h, 01h, 9Bh, 01h
    db 95h, 01h, 9Dh, 01h, 0A0h, 01h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h
    db 03h, 0A4h, 15h, 0A4h, 0A2h, 01h, 9Ah, 01h, 98h, 01h, 9Ch, 01h
    db 9Dh, 81h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h
    db 0A2h, 01h, 9Ah, 01h, 97h, 01h, 9Eh, 01h, 9Dh, 81h, 1Bh, 0A4h
    db 0Fh, 0A4h, 09h, 0A4h, 03h, 0A4h, 15h, 0A4h, 0A2h, 01h, 9Ah, 01h
    db 97h, 01h, 9Dh, 01h, 9Eh, 81h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h
    db 03h, 0A4h, 15h, 0A4h, 0A3h, 01h, 9Ah, 01h, 95h, 01h, 0A0h, 81h
    db 9Dh, 81h, 1Bh, 0A4h, 0Fh, 0A4h, 09h, 0A4h, 15h, 0A4h, 03h, 0A4h
BossJointTable label word
; DATA: boss joint table: 46 x {parent frame, child frame, s8 dx, s8 dy}
    db 0A2h, 01h, 99h, 01h, 0F8h, 0E9h, 0A2h, 01h, 9Ah, 01h, 0FBh, 0EBh
    db 0A2h, 01h, 9Bh, 01h, 0F6h, 0E8h, 0A1h, 01h, 99h, 01h, 0F6h, 0DBh
    db 0A1h, 01h, 9Ah, 01h, 01h, 0DDh, 0A1h, 01h, 9Bh, 01h, 0F3h, 0DAh
    db 0A3h, 01h, 99h, 01h, 0EDh, 0F0h, 0A3h, 01h, 9Ah, 01h, 0F0h, 0F2h
    db 0A3h, 01h, 9Bh, 01h, 0EBh, 0F0h, 99h, 01h, 95h, 01h, 0FFh, 0E8h
    db 9Ah, 01h, 95h, 01h, 0FBh, 0EAh, 9Bh, 01h, 95h, 01h, 0F8h, 0F7h
    db 99h, 01h, 96h, 01h, 0FFh, 0E8h, 9Ah, 01h, 96h, 01h, 0FBh, 0EAh
    db 9Bh, 01h, 96h, 01h, 0F8h, 0F7h, 99h, 01h, 97h, 01h, 0FFh, 0E8h
    db 9Ah, 01h, 97h, 01h, 0FBh, 0EAh, 9Bh, 01h, 97h, 01h, 0F8h, 0F7h
    db 99h, 01h, 98h, 01h, 0FFh, 0E8h, 9Ah, 01h, 98h, 01h, 0FBh, 0EAh
    db 9Bh, 01h, 98h, 01h, 0F8h, 0F7h, 99h, 01h, 98h, 81h, 0FFh, 0E8h
    db 9Ah, 01h, 98h, 81h, 0FBh, 0EAh, 9Bh, 01h, 98h, 81h, 0F8h, 0F7h
    db 99h, 01h, 9Ch, 01h, 0E2h, 0ECh, 99h, 01h, 9Dh, 01h, 0DDh, 0F1h
    db 99h, 01h, 9Eh, 01h, 0D6h, 0E9h, 99h, 01h, 9Fh, 01h, 0E8h, 0Ch
    db 9Ah, 01h, 9Ch, 01h, 0E2h, 0ECh, 9Ah, 01h, 9Dh, 01h, 0E0h, 0F1h
    db 9Ah, 01h, 9Eh, 01h, 0D4h, 0EAh, 9Ah, 01h, 9Fh, 01h, 0EAh, 0Fh
    db 9Bh, 01h, 9Ch, 01h, 0DEh, 0F8h, 9Bh, 01h, 9Dh, 01h, 0DCh, 02h
    db 9Bh, 01h, 9Eh, 01h, 0CEh, 0FBh, 9Bh, 01h, 9Fh, 01h, 0E6h, 1Dh
    db 99h, 01h, 9Dh, 81h, 21h, 0EBh, 99h, 01h, 9Eh, 81h, 2Ch, 0E4h
    db 99h, 01h, 0A0h, 01h, 12h, 10h, 9Ah, 01h, 9Dh, 81h, 18h, 0EEh
    db 9Ah, 01h, 9Eh, 81h, 29h, 0EAh, 9Ah, 01h, 0A0h, 01h, 09h, 13h
    db 9Bh, 01h, 9Dh, 81h, 1Ah, 0F9h, 9Bh, 01h, 9Eh, 81h, 29h, 0F3h
    db 9Bh, 01h, 0A0h, 01h, 0Ch, 1Eh, 9Ah, 01h, 0A0h, 81h, 0ECh, 16h
ChildFrameRemapTable label word
; Transform remap (EnemyTransformTimer != 0): triples (low, high, replacement) in the 138h-based frame
; space, ascending, ended by a low word FFFFh. A frame in [low, high] is shown as
; replacement + 35h and the child's script is not advanced (UpdateObjects). The shipped ranges
; cover frames 138h..194h except 13Dh; children on other frames animate normally.
; DATA: workspace: set by RunLevel9Script at run time; initial non-zero bytes
    db 38h, 01h, 3Ch, 01h, 56h, 00h, 3Eh, 01h, 49h, 01h, 6Fh, 00h
    db 4Ah, 01h, 53h, 01h, 6Dh, 00h, 54h, 01h, 55h, 01h, 5Dh, 00h
    db 56h, 01h, 58h, 01h, 5Ch, 00h, 59h, 01h, 5Ch, 01h, 68h, 00h
    db 5Dh, 01h, 62h, 01h, 64h, 00h, 63h, 01h, 66h, 01h, 7Dh, 00h
    db 67h, 01h, 6Dh, 01h, 6Ch, 00h, 6Eh, 01h, 71h, 01h, 6Fh, 00h
    db 72h, 01h, 7Ah, 01h, 6Bh, 00h, 7Bh, 01h, 7Dh, 01h, 56h, 00h
    db 7Eh, 01h, 81h, 01h, 5Ah, 00h, 82h, 01h, 8Bh, 01h, 51h, 00h
    db 8Ch, 01h, 91h, 01h, 5Eh, 00h, 92h, 01h, 94h, 01h, 0A1h, 00h
    db 0FFh, 0FFh, 91h, 00h, 91h, 00h, 92h, 00h, 92h, 00h, 93h, 00h
    db 93h, 00h, 0F4h, 0FFh
ChildScriptTable label word
; Child animation scripts. Sections `7D01h, kind` (kind = entity kind & 7Fh); inside a section
; each entry starts with its key word = ENT_SPRITE - 138h. Words >= 0 are frame commands
; (bits 0..12 frame - 138h, bits 13..15 event flags), negative words are relative byte jumps,
; 7D00h separates an entry's live script from its death script (SkipScriptToMarker).
; UpdateObjects searches from ds:A86Fh + 2 with no bound; a key also matches inside an
; earlier entry of the same section (the first equal word wins).
; DATA: workspace: set by RunLevel9Script at run time; initial non-zero bytes
    db 01h, 7Dh, 00h, 00h, 28h, 00h, 0FEh, 0FFh
    db 26h, 00h, 26h, 00h, 26h, 00h, 26h, 00h, 25h, 00h, 25h, 00h
    db 25h, 00h, 25h, 00h, 27h, 00h, 27h, 00h, 27h, 00h, 27h, 00h
    db 25h, 00h, 25h, 00h, 25h, 00h, 25h, 00h, 0E0h, 0FFh, 00h, 7Dh
    db 2Ah, 00h, 0FEh, 0FFh, 96h, 00h, 0FEh, 0FFh, 94h, 00h, 94h, 00h
    db 94h, 00h, 95h, 00h, 95h, 00h, 95h, 00h, 96h, 00h, 96h, 00h
    db 96h, 00h, 97h, 00h, 97h, 00h, 97h, 00h, 0E8h, 0FFh, 00h, 7Dh
    db 94h, 00h, 0FEh, 0FFh, 01h, 7Dh, 01h, 00h, 05h, 00h, 0FEh, 0FFh
    db 01h, 7Dh, 02h, 00h, 06h, 00h, 07h, 00h, 0FEh, 0FFh, 06h, 00h
    db 0FEh, 0FFh, 00h, 7Dh, 11h, 00h, 0FEh, 0FFh, 01h, 7Dh, 03h, 00h
    db 36h, 00h, 36h, 00h, 37h, 00h, 37h, 00h, 38h, 00h, 38h, 00h
    db 39h, 00h, 39h, 00h, 06h, 00h, 0FEh, 0FFh, 07h, 00h, 0FEh, 0FFh
    db 08h, 00h, 08h, 00h, 09h, 00h, 09h, 00h, 0Ah, 00h, 0Ah, 00h
    db 0Bh, 00h, 0Bh, 00h, 0F0h, 0FFh, 10h, 00h, 10h, 00h, 0Ch, 00h
    db 0Ch, 00h, 0Dh, 00h, 0Dh, 00h, 0Eh, 00h, 0Eh, 00h, 0Fh, 00h
    db 0Fh, 00h, 0F0h, 0FFh, 00h, 7Dh, 11h, 00h, 0FEh, 0FFh, 01h, 7Dh
    db 04h, 00h, 06h, 00h, 07h, 00h, 0FEh, 0FFh, 00h, 7Dh, 11h, 00h
    db 0FEh, 0FFh, 01h, 7Dh, 05h, 00h, 12h, 00h, 13h, 00h, 0FCh, 0FFh
    db 14h, 00h, 15h, 00h, 0FCh, 0FFh, 00h, 7Dh, 16h, 00h, 0FEh, 0FFh
    db 5Ch, 00h, 5Ch, 00h, 5Ch, 00h, 5Ch, 00h, 5Ah, 00h, 5Ah, 00h
    db 5Ah, 00h, 5Ah, 00h, 5Bh, 00h, 5Bh, 00h, 5Bh, 00h, 5Bh, 00h
    db 0E8h, 0FFh, 5Ch, 00h, 5Ch, 00h, 5Ch, 00h, 5Ah, 00h, 5Ah, 00h
    db 5Ah, 00h, 5Bh, 00h, 5Bh, 00h, 5Bh, 00h, 0EEh, 0FFh, 00h, 7Dh
    db 5Bh, 00h, 0FEh, 0FFh, 01h, 7Dh, 06h, 00h, 12h, 00h, 13h, 00h
    db 0FCh, 0FFh, 00h, 7Dh, 16h, 00h, 0FEh, 0FFh, 8Dh, 00h, 8Dh, 00h
    db 8Dh, 00h, 8Eh, 00h, 8Eh, 00h, 8Eh, 00h, 8Fh, 00h, 8Fh, 00h
    db 8Fh, 00h, 8Eh, 00h, 8Eh, 00h, 8Eh, 00h, 0E8h, 0FFh, 00h, 7Dh
    db 90h, 00h, 0FEh, 0FFh, 01h, 7Dh, 07h, 00h, 12h, 00h, 13h, 00h
    db 0FCh, 0FFh, 12h, 00h, 13h, 00h, 0FCh, 0FFh, 00h, 7Dh, 16h, 00h
    db 0FEh, 0FFh, 5Ch, 00h, 5Ch, 00h, 5Ch, 00h, 5Ch, 00h, 5Ah, 00h
    db 5Ah, 00h, 5Ah, 00h, 5Ah, 00h, 5Bh, 00h, 5Bh, 00h, 5Bh, 00h
    db 5Bh, 00h, 0E8h, 0FFh, 5Ch, 00h, 0FEh, 0FFh, 00h, 7Dh, 5Ah, 00h
    db 0FEh, 0FFh, 01h, 7Dh, 08h, 00h, 21h, 00h, 0FEh, 0FFh, 22h, 00h
    db 22h, 00h, 22h, 00h, 22h, 00h, 24h, 00h, 0FEh, 0FFh, 24h, 00h
    db 24h, 00h, 24h, 00h, 24h, 00h, 23h, 00h, 0FEh, 0FFh, 00h, 7Dh
    db 22h, 00h, 0FEh, 0FFh, 1Dh, 00h, 0FEh, 0FFh, 1Ch, 00h, 0FEh, 0FFh
    db 1Dh, 00h, 0FEh, 0FFh, 00h, 7Dh, 1Ch, 00h, 0FEh, 0FFh, 1Eh, 00h
    db 0FEh, 0FFh, 1Fh, 00h, 1Fh, 00h, 20h, 00h, 20h, 00h, 1Eh, 00h
    db 1Eh, 00h, 0F4h, 0FFh, 1Fh, 00h, 1Fh, 00h, 20h, 00h, 20h, 00h
    db 1Eh, 00h, 1Eh, 00h, 0F4h, 0FFh, 00h, 7Dh, 1Eh, 00h, 0FEh, 0FFh
    db 25h, 00h, 0FEh, 0FFh, 28h, 00h, 28h, 00h, 29h, 00h, 0FEh, 0FFh
    db 28h, 00h, 0FEh, 0FFh, 00h, 7Dh, 2Ah, 00h, 0FEh, 0FFh, 54h, 00h
    db 54h, 00h, 54h, 00h, 54h, 00h, 54h, 00h, 54h, 00h, 55h, 00h
    db 55h, 00h, 55h, 00h, 55h, 00h, 55h, 00h, 55h, 00h, 0E8h, 0FFh
    db 57h, 00h, 0FEh, 0FFh, 58h, 00h, 0FEh, 0FFh, 00h, 7Dh, 59h, 00h
    db 0FEh, 0FFh, 01h, 7Dh, 09h, 00h, 17h, 00h, 17h, 00h, 18h, 00h
    db 18h, 00h, 0F8h, 0FFh, 00h, 7Dh, 1Bh, 00h, 0FEh, 0FFh, 46h, 00h
    db 46h, 00h, 47h, 00h, 47h, 00h, 48h, 00h, 48h, 00h, 0F4h, 0FFh
    db 00h, 7Dh, 49h, 00h, 0FEh, 0FFh, 2Bh, 00h, 2Bh, 00h, 2Ch, 00h
    db 2Ch, 00h, 2Dh, 00h, 2Dh, 00h, 0F4h, 0FFh, 00h, 7Dh, 2Eh, 00h
    db 0FEh, 0FFh, 01h, 00h, 01h, 00h, 02h, 00h, 02h, 00h, 03h, 00h
    db 03h, 00h, 02h, 00h, 02h, 00h, 0F0h, 0FFh, 00h, 7Dh, 04h, 00h
    db 0FEh, 0FFh, 5Ah, 00h, 5Ah, 00h, 5Bh, 00h, 5Bh, 00h, 5Ch, 00h
    db 5Ch, 00h, 0F4h, 0FFh, 00h, 7Dh, 5Ah, 00h, 0FEh, 0FFh, 81h, 00h
    db 81h, 00h, 81h, 00h, 82h, 00h, 82h, 00h, 82h, 00h, 83h, 00h
    db 83h, 00h, 83h, 00h, 0EEh, 0FFh, 00h, 7Dh, 84h, 00h, 84h, 00h
    db 85h, 00h, 85h, 00h, 86h, 00h, 86h, 00h, 8Ah, 00h, 8Ah, 00h
    db 8Bh, 00h, 8Bh, 00h, 87h, 00h, 87h, 00h, 0ECh, 0FFh, 01h, 7Dh
    db 0Ah, 00h, 45h, 00h, 0FEh, 0FFh, 44h, 00h, 44h, 00h, 44h, 00h
    db 44h, 00h, 43h, 00h, 43h, 00h, 43h, 00h, 43h, 00h, 00h, 00h
    db 00h, 00h, 00h, 00h, 00h, 00h, 03h, 00h, 03h, 00h, 03h, 00h
    db 03h, 40h, 01h, 00h, 01h, 00h, 01h, 00h, 02h, 00h, 02h, 00h
    db 02h, 00h, 03h, 00h, 03h, 00h, 03h, 00h, 02h, 00h, 02h, 00h
    db 02h, 00h, 0E8h, 0FFh, 00h, 00h, 00h, 00h, 43h, 00h, 43h, 00h
    db 44h, 00h, 44h, 00h, 45h, 40h, 45h, 00h, 0FEh, 0FFh, 00h, 7Dh
    db 04h, 00h, 0FEh, 0FFh, 4Ah, 00h, 0FEh, 0FFh, 4Bh, 00h, 4Bh, 00h
    db 4Bh, 00h, 4Ch, 00h, 4Ch, 00h, 4Ch, 00h, 4Dh, 00h, 4Dh, 00h
    db 4Dh, 00h, 4Eh, 00h, 4Eh, 00h, 4Eh, 40h, 4Fh, 00h, 4Fh, 00h
    db 4Fh, 00h, 50h, 00h, 50h, 00h, 50h, 00h, 51h, 00h, 51h, 00h
    db 51h, 00h, 52h, 00h, 52h, 00h, 52h, 00h, 0E8h, 0FFh, 4Eh, 00h
    db 4Eh, 00h, 4Dh, 00h, 4Dh, 00h, 4Ch, 00h, 4Ch, 00h, 4Bh, 00h
    db 4Bh, 00h, 4Ah, 40h, 4Ah, 00h, 0FEh, 0FFh, 00h, 7Dh, 53h, 00h
    db 0FEh, 0FFh, 3Ah, 00h, 0FEh, 0FFh, 3Ah, 00h, 3Ah, 00h, 3Ah, 00h
    db 3Bh, 00h, 3Bh, 00h, 3Bh, 00h, 3Ch, 00h, 3Ch, 00h, 3Ch, 00h
    db 3Dh, 00h, 3Dh, 00h, 3Dh, 40h, 3Eh, 00h, 3Eh, 00h, 3Eh, 00h
    db 3Fh, 00h, 3Fh, 00h, 3Fh, 00h, 0F4h, 0FFh, 3Fh, 00h, 3Fh, 00h
    db 3Fh, 00h, 40h, 00h, 40h, 00h, 40h, 00h, 41h, 00h, 41h, 00h
    db 41h, 00h, 42h, 00h, 42h, 00h, 42h, 40h, 42h, 00h, 0FEh, 0FFh
    db 00h, 7Dh, 3Fh, 00h, 0FEh, 0FFh, 01h, 7Dh, 0Bh, 00h, 2Fh, 00h
    db 2Fh, 00h, 2Fh, 00h, 30h, 00h, 30h, 00h, 30h, 00h, 2Fh, 00h
    db 2Fh, 00h, 2Fh, 00h, 30h, 00h, 30h, 00h, 30h, 00h, 2Fh, 00h
    db 2Fh, 00h, 2Fh, 00h, 30h, 00h, 30h, 00h, 30h, 00h, 31h, 00h
    db 31h, 00h, 32h, 00h, 32h, 40h, 33h, 00h, 33h, 00h, 34h, 00h
    db 34h, 00h, 0F8h, 0FFh, 00h, 7Dh, 35h, 00h, 0FEh, 0FFh, 01h, 7Dh
    db 0Ch, 00h, 80h, 00h, 88h, 00h, 89h, 00h, 0FCh, 0FFh, 00h, 7Dh
    db 84h, 00h, 84h, 00h, 85h, 00h, 85h, 00h, 86h, 00h, 86h, 00h
    db 8Ah, 00h, 8Ah, 00h, 8Bh, 00h, 8Bh, 00h, 87h, 00h, 87h, 00h
    db 0ECh, 0FFh, 2Bh, 00h, 2Bh, 00h, 2Ch, 00h, 2Ch, 00h, 2Dh, 00h
    db 2Dh, 00h, 0F4h, 0FFh, 00h, 7Dh, 2Eh, 00h, 0FEh, 0FFh, 3Eh, 00h
    db 3Eh, 00h, 3Fh, 00h, 3Fh, 00h, 0F8h, 0FFh, 00h, 7Dh, 3Eh, 00h
    db 0FEh, 0FFh, 57h, 00h, 57h, 00h, 58h, 00h, 58h, 00h, 0F8h, 0FFh
    db 00h, 7Dh, 59h, 00h, 0FEh, 0FFh
DarkPalette label byte
; Dark palette: 16 x (R, G, B) 6-bit, the target of the dark-zone fade (StepPaletteFade: the level
; palette moves toward it on fade-out and back on fade-in; effects.md).
; DATA: palette: 48 bytes, constant
    db 00h, 00h, 00h, 0Fh, 12h, 18h, 0Ch, 0Fh, 15h, 09h, 0Ch, 12h
    db 00h, 0Fh, 12h, 0Ch, 0Ch, 12h, 00h, 00h, 00h, 00h, 15h, 18h
    db 00h, 0Ch, 0Ch, 00h, 0Fh, 0Fh, 06h, 12h, 12h, 00h, 09h, 0Ch
    db 00h, 0Ch, 12h, 00h, 0Fh, 18h, 00h, 12h, 1Bh, 0Fh, 15h, 1Bh
PresentMorphPalette label byte
; Target of the PRESENT title morph: 256 x (R, G, B) 6-bit; each pass moves every DAC component
; 2 toward it and snaps when closer than 2 (ShowPresentTitle; frontend.md).
; DATA: palette: 768 bytes, constant
    db 00h, 00h, 00h, 38h, 3Fh, 2Eh, 36h, 3Ah, 24h, 35h, 35h, 1Bh
    db 30h, 2Ah, 14h, 2Bh, 1Fh, 0Dh, 26h, 14h, 08h, 21h, 0Ah, 03h
    db 1Ch, 00h, 00h, 06h, 00h, 00h, 28h, 1Ch, 14h, 0Eh, 0Ch, 0Eh
    db 06h, 0Ah, 0Ah, 3Ah, 12h, 20h, 3Ah, 12h, 20h, 3Ah, 12h, 20h
    db 28h, 00h, 08h, 3Ch, 2Ch, 10h, 34h, 20h, 00h, 38h, 30h, 28h
    db 3Ch, 34h, 20h, 3Ch, 38h, 28h, 3Ch, 3Ch, 30h, 2Ch, 24h, 24h
    db 0Ch, 10h, 04h, 10h, 18h, 08h, 14h, 20h, 0Ch, 1Ch, 28h, 1Ch
    db 20h, 2Ch, 20h, 24h, 34h, 24h, 2Ch, 3Ch, 2Ch, 30h, 2Ch, 28h
    db 00h, 00h, 00h, 3Ch, 3Ch, 3Ch, 38h, 28h, 20h, 28h, 18h, 10h
    db 20h, 10h, 08h, 14h, 10h, 14h, 18h, 00h, 00h, 18h, 14h, 18h
    db 18h, 18h, 1Ch, 20h, 20h, 1Ch, 24h, 1Ch, 1Ch, 28h, 20h, 18h
    db 18h, 24h, 18h, 14h, 0Ch, 14h, 38h, 38h, 38h, 28h, 28h, 28h
    db 14h, 0Ch, 14h, 1Ch, 0Ch, 14h, 2Eh, 24h, 1Eh, 32h, 28h, 20h
    db 35h, 2Eh, 25h, 35h, 2Eh, 25h, 38h, 34h, 2Ch, 14h, 0Ch, 14h
    db 14h, 12h, 08h, 10h, 12h, 0Ah, 00h, 00h, 00h, 38h, 34h, 2Ch
    db 18h, 0Ch, 10h, 14h, 10h, 14h, 14h, 10h, 14h, 14h, 0Ch, 14h
    db 14h, 0Ch, 14h, 14h, 10h, 14h, 00h, 0Ah, 14h, 0Eh, 06h, 10h
    db 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h
    db 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h
    db 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h
    db 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h
    db 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h, 06h, 00h, 00h
    db 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h
    db 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h
    db 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h
    db 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h
    db 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h, 1Ch, 00h, 00h
    db 1Ch, 00h, 00h, 21h, 0Ah, 03h, 21h, 09h, 03h, 21h, 09h, 03h
    db 21h, 09h, 03h, 21h, 09h, 03h, 21h, 09h, 03h, 21h, 09h, 03h
    db 21h, 09h, 03h, 21h, 09h, 03h, 21h, 09h, 03h, 21h, 09h, 03h
    db 21h, 09h, 03h, 21h, 09h, 03h, 21h, 09h, 03h, 21h, 09h, 03h
    db 21h, 09h, 03h, 21h, 09h, 03h, 21h, 09h, 03h, 21h, 09h, 03h
    db 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h
    db 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h
    db 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h
    db 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h
    db 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h, 26h, 14h, 08h
    db 2Bh, 1Fh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh
    db 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh
    db 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh
    db 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh
    db 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh, 2Bh, 1Eh, 0Dh
    db 30h, 2Ah, 14h, 30h, 29h, 14h, 30h, 29h, 14h, 30h, 29h, 14h
    db 30h, 29h, 14h, 30h, 29h, 14h, 30h, 29h, 14h, 30h, 29h, 14h
    db 30h, 29h, 14h, 30h, 29h, 14h, 30h, 29h, 14h, 30h, 29h, 14h
    db 30h, 29h, 14h, 30h, 29h, 14h, 30h, 29h, 14h, 30h, 29h, 14h
    db 30h, 29h, 14h, 30h, 29h, 14h, 30h, 29h, 14h, 30h, 29h, 14h
    db 35h, 35h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh
    db 35h, 34h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh
    db 35h, 34h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh
    db 35h, 34h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh
    db 35h, 34h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh, 35h, 34h, 1Bh
    db 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h
    db 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h
    db 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h
    db 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h
    db 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h, 36h, 3Ah, 24h
    db 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh
    db 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh
    db 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh
    db 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh
    db 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh, 38h, 3Fh, 2Eh
    db 3Ah, 12h, 22h, 3Ah, 12h, 22h, 3Ah, 12h, 22h, 3Ah, 12h, 22h
    db 3Ah, 12h, 22h, 3Ah, 12h, 22h, 3Ah, 12h, 22h, 3Fh, 3Fh, 3Fh
; DATA: padding/unused: no reader
    db 00h
GameOverPalette label byte
; DAC 0..15 of the game-over screen (RunGameOverScreen, INT 10h AX=1012h).
; DATA: palette: 48 bytes, constant
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 04h, 00h, 1Ch, 28h, 00h, 08h, 00h, 04h, 10h, 38h, 30h, 08h
    db 00h, 14h, 00h, 00h, 20h, 00h, 08h, 30h, 08h, 34h, 20h, 14h
    db 00h, 10h, 24h, 14h, 20h, 24h, 20h, 28h, 2Ch, 38h, 38h, 38h
GameOverLetters label byte
; The letters G A M E O V E R, one sprite each (RunGameOverScreen; frontend.md S14).
; DATA: text: 8 letters, no terminator
    db 47h, 41h, 4Dh, 45h, 4Fh, 56h, 45h, 52h
GameOverOrbitPaths label word
; Script word lists of the three orbiting game-over creatures (frame = word + 138h, a negative word
; jumps back): paths at B020h, B032h and B054h (RunGameOverScreen; frontend.md S14).
; DATA: table: 3 frame scripts, constant
    db 01h, 00h, 01h, 00h, 02h, 00h, 02h, 00h, 03h, 00h, 03h, 00h
    db 02h, 00h, 02h, 00h, 0F0h, 0FFh, 26h, 00h, 26h, 00h, 26h, 00h
    db 26h, 00h, 25h, 00h, 25h, 00h, 25h, 00h, 25h, 00h, 27h, 00h
    db 27h, 00h, 27h, 00h, 27h, 00h, 25h, 00h, 25h, 00h, 25h, 00h
    db 25h, 00h, 0E0h, 0FFh, 81h, 00h, 81h, 00h, 81h, 00h, 82h, 00h
    db 82h, 00h, 82h, 00h, 83h, 00h, 83h, 00h, 83h, 00h, 0EEh, 0FFh
CodeScanCharTable label byte
; ENTER CODE key map, indexed by scan code: '0'..'9' from keys 02h..0Bh, 'A'..'F' from both
; layouts' letter keys, '-' otherwise (UpdateCodeEntryFrame; passwords.md).
; DATA: table: 128 bytes, constant
    db 2Dh, 2Dh, 31h, 32h, 33h, 34h, 35h, 36h, 37h, 38h, 39h, 30h
    db 2Dh, 2Dh, 2Dh, 2Dh, 41h, 2Dh, 45h, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 41h, 2Dh, 44h, 46h, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 43h, 2Dh
    db 42h, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
    db 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh, 2Dh
WorldMapPalette label byte
; DAC 0..15 of the world-map picture MAP.SQZ (ShowWorldMapScrollIn; assets.md "World map").
; DATA: palette: 48 bytes, constant
    db 00h, 00h, 00h, 38h, 28h, 20h, 28h, 18h, 10h, 20h, 10h, 08h
    db 10h, 28h, 38h, 28h, 00h, 08h, 00h, 00h, 00h, 38h, 30h, 08h
    db 00h, 14h, 00h, 00h, 20h, 00h, 08h, 30h, 08h, 34h, 20h, 14h
    db 14h, 18h, 1Ch, 1Ch, 20h, 24h, 28h, 28h, 2Ch, 38h, 38h, 38h
MapScreenPalette label byte
; DAC 0..15 of the map screen (RunCallbackMapScreen).
; DATA: palette: 48 bytes, constant
    db 08h, 10h, 1Ch, 00h, 04h, 04h, 0Ch, 14h, 20h, 10h, 18h, 20h
    db 38h, 30h, 08h, 38h, 30h, 08h, 38h, 30h, 08h, 38h, 30h, 08h
    db 34h, 20h, 14h, 34h, 20h, 14h, 34h, 20h, 14h, 34h, 20h, 14h
    db 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h, 00h
MapNodeTable label word
; Map stage nodes: 10 x (x, y) words in pixels for CurrentLevel 0..9, e.g. (5,85) (81,95) ...
;   (606,80).
; The marker's top-left is (x & not 7, y - 20h). No bounds check; levels >= 0Ah have no node.
; DATA: map stage node table: 10 word pairs (x in pixels, y) for stages 0..9
    db 05h, 00h
MapNodeTableY label word
; Field +2 of node 0 (y); ShowWorldMapScrollIn reads it as [bx + MapNodeTable + 2] with bx = 4
;   * level.
; DATA: map stage node table continued from B148h: word pairs (x in pixels, y), stages 0..9
    db 55h, 00h, 51h, 00h, 5Fh, 00h, 78h, 00h, 7Fh, 00h, 98h, 00h
    db 93h, 00h, 0E9h, 00h, 8Ah, 00h, 49h, 01h, 71h, 00h, 0A9h, 01h
    db 6Ah, 00h, 14h, 02h, 0B2h, 00h, 5Eh, 02h, 6Ch, 00h, 5Eh, 02h
    db 50h, 00h
; DATA: text
    db '[[[[', 0
; DATA: text
    db 'ENTER CODE', 0
; DATA: text
    db 'MODE', 0
; DATA: text
    db 'BEGINNER', 0
; DATA: text
    db ' EXPERT ', 0
ExpertFlag label byte
; Beginner (0) / expert (1) choice, ds:B197h. Written by UpdateModeSelectFrame (arrow keys toggle) and by an
; accepted ENTER CODE (index >= 10); persists between visits; copied to ExpertMode and DATA[083Dh] by
; RunFrontEnd's exit tail. ExpertMode is the copy the game reads (CASTLE gate, expert-only entities).
; DATA: state: written by UpdateModeSelectFrame and UpdateCodeEntryFrame through ds:[0B197h]; read by RunFrontEnd; zero initially
    db 00h
ExpertMode label byte
; Difficulty of the game in progress: 0 = beginner, 1 = expert. Set only by RunFrontEnd (from
; ExpertFlag after MODE/ENTER CODE, or from the log byte 083Dh for the attract demo); persists
; until the next front end. Read by LevelRestart (beginner ends at level 8: CASTLE), UpdateObjects
; (entity kinds with bit 7 run only when it is 1) and BuildDecorList (password index + 0Ah).
; DATA: workspace: set by RunFrontEnd at run time; zero initially; read by BuildDecorList, ProgramEntry +1
    db 00h
PrevMapScrollX label word
; DATA: PrevMapScrollX: workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially
    db 00h, 00h
PrevMapScrollY label word
; DATA: PrevMapScrollY: workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially
    db 00h, 00h
MapScrollX label word
; DATA: MapScrollX: workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially
    db 00h, 00h
MapScrollY label word
; DATA: MapScrollY: workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially
    db 00h, 00h
ScreenStartOffset label word
; DATA: ScreenStartOffset: workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially
    db 00h, 00h
PrevScreenStartOffset label word
; DATA: PrevScreenStartOffset: workspace: set by RunCallbackMapScreen, ShowWorldMapScrollIn at run time; zero initially
    db 00h, 00h
WavePhase label byte
; DATA: WavePhase: workspace: set by RunCallbackMapScreen at run time; zero initially
    db 00h
TextCursorOffset label word
; Used (by raw address ds:[0B1A6h]) by DrawFontString: map-font text origin / cursor, in bytes of the
; 40-byte-pitch ring; advanced by TextAdvance before each glyph. The DATA line above is stale.
; DATA: TextCursorOffset: padding/unused: no reference found (searched routine accessors)
    db 00h, 00h
CodeInputCount label word
; DATA: CodeInputCount: workspace: set by RunCallbackMapScreen at run time; zero initially
    db 00h, 00h
CodeEntryState label byte
; DATA: CodeEntryState: workspace: set by RunCallbackMapScreen at run time; zero initially
    db 00h
TextAdvance label byte
; DATA: TextAdvance: workspace: set by RunCallbackMapScreen at run time; zero initially
    db 00h
TextFontBank label word
; Used (by raw address ds:[0B1ACh]) by DrawFontString: byte offset of the pixel-phase font table, set by
; AdvanceMapFrame to (old MapScrollX & 7) * 1080h. The DATA line above is stale.
; DATA: TextFontBank: padding/unused: no reference found (searched routine accessors) (LEN also covers FrameCallback)
    db 2 dup(?)
FrameCallback label word
    db 2 dup(?)
CodeErrorTimer label word
; DATA: CodeErrorTimer: padding/unused: no reference found (searched routine accessors) (LEN also covers ScreenExitRequested)
    db 2 dup(?)
ScreenExitRequested label byte
    db 1 dup(?)
CodeHistory0 label word
; DATA: CodeHistory0: padding/unused: no reference found (searched routine accessors)
    db 2 dup(?)
CodeHistory1 label word
; DATA: CodeHistory1: padding/unused: no reference found (searched routine accessors)
    db 2 dup(?)
CodeHistory2 label word
; DATA: CodeHistory2: padding/unused: no reference found (searched routine accessors)
    db 2 dup(?)
CodeValue label word
; DATA: CodeValue: padding/unused: no reference found (searched routine accessors)
    db 2 dup(?)
ScreenFirstFrame label byte
; DATA: flag: set to 1 when a callback map screen starts, cleared after its first frame (skips one pel-pan write)
    db 1 dup(?)
DATA ends
end ProgramEntry
