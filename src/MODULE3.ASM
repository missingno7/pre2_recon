; Prehistorik 2 (PRE2.EXE), link module 3 of 4
; module interface (tools/symtab.py)
public ApplyCollectionRewards
public ApplyProjectileHeavy
public ApplyProjectileLight
public BuildEffectDrawList
public CeilingTileHeadBump
public CeilingTileNone
public ComputePasswordCode
public DrawStatusBarBackground
public FadeOutPaletteToBlack
public GroundTileLand
public GroundTileLandTraction1
public GroundTileLandTraction2
public GroundTileLandTraction3
public GroundTileReleaseLand
public GroundTileSnapOrFall
public ProcessPlayerContacts
public ResetLevelState
public ResetRenderSlots
public RunFrontEnd
public ShowMode13PictureFadeIn
public ShowPresentTitle
public ShowTitusScreen
public SideTileBlockStop
public SideTileWallImpactHandler
public StepPaletteFade
public TickDebrisSlots
public TriggerPlayerRespawn
public TryCaveTrigger
public UpdateBurstParticles
public UpdateCameraFixedStep
public UpdateCameraFollow
public UpdateCameraShake
public UpdateEffectParticles
public UpdateFireflies
public UpdateFollowerSlots
public UpdateHud
public UpdateLevelState
public UpdateObjects
public UpdatePlayer
public UpdatePlayerAltStateBounce
public UpdatePlayerProjectiles
public UpdatePlayerStateAttack
public UpdatePlayerStateCharge
public UpdatePlayerStateCrouch
public UpdatePlayerStateHurt
public UpdatePlayerStateIdle
public UpdatePlayerStateJump
public UpdatePlayerStateRun
public UpdatePopupRing
public UpdateProximityTriggers
public UpdateTerrainEntities
DATA segment word public 'DATA'
extrn AirborneFlag:byte
extrn AltMomentumStep:byte
extrn AltPitchFrames:word
extrn AnimSeqPtrTable:word
extrn AnimVisibleFlag:byte
extrn AttackAnimLock:byte
extrn AttackRecoveryTimer:byte
extrn BiosSeed:word
extrn BiosSeedReady:byte
extrn BonusCompleteFlag:byte
extrn BonusFlashTimer:byte
extrn BonusLetterMask:byte
extrn BossAnimCursor:word
extrn BossAnimLatch:word
extrn BossAnimPtr:word
extrn BossCounter:byte
extrn BossDistX:word
extrn BossEnergy:word
extrn BossGuardPartSlot:word
extrn BossHitTick:word
extrn BossLevelFactor:byte
extrn BossMaxX:word
extrn BossMinX:word
extrn BossMirrored:byte
extrn BossOpByte:byte
extrn BossPart0Frame:word
extrn BossPart0FrameHi:word
extrn BossPart0X:word
extrn BossPart0Y:word
extrn BossPart1Frame:word
extrn BossPart1FrameHi:word
extrn BossPart1X:word
extrn BossPart1Y:word
extrn BossPart2Frame:word
extrn BossPart2FrameHi:word
extrn BossPart2X:word
extrn BossPart2Y:word
extrn BossPart3Frame:word
extrn BossPart3FrameHi:word
extrn BossPart3X:word
extrn BossPart3Y:word
extrn BossPart4Frame:word
extrn BossPart4FrameHi:word
extrn BossPart4X:word
extrn BossPart4Y:word
extrn BossSlot103Flags:byte
extrn BossSlot103Frame:word
extrn BossSlot103X:word
extrn BossSlot103Y:word
extrn BossSlot104Flags:byte
extrn BossSlot104Frame:word
extrn BossSlot104X:word
extrn BossSlot104Y:word
extrn BossSlot105Flags:byte
extrn BossSlot105Frame:word
extrn BossSlot105X:word
extrn BossSlot105Y:word
extrn BossSlot106Flags:byte
extrn BossSlot106Frame:word
extrn BossSlot106X:word
extrn BossSlot106Y:word
extrn BossSlot107Flags:byte
extrn BossSlot107Frame:word
extrn BossSlot107X:word
extrn BossSlot107Y:word
extrn BossState:byte
extrn BossStateTimer:word
extrn BossStrikePartSlot:word
extrn BossVelX:word
extrn BossVelY:word
extrn BossWeakPartSlot:word
extrn BossX:word
extrn BossY:word
extrn BridgeDipTile:word
extrn CameraBandTopRow:word
extrn CameraCol:word
extrn CameraRightLimitCol:word
extrn CameraRow:word
extrn CeilingPushPtr:word
extrn CeilingTileHandlers:word
extrn ChargeLevel:byte
extrn CheckpointX:word
extrn CheckpointY:word
extrn CosineTable:byte
extrn CurrentAnimId:byte
extrn CurrentLevel:byte
extrn DemoExpertFlag:byte
extrn DemoInputValue:byte
extrn DemoPlayback:byte
extrn DemoRepeatCount:byte
extrn DemoStartLevel:byte
extrn DisplayPage:word
extrn DrawPage:word
extrn EffectFrame:word
extrn EffectOriginX:word
extrn EffectOriginY:word
extrn EndSignal:byte
extrn EnemyTransformTimer:word
extrn Energy:byte
extrn EnergyPieces:byte
extrn ExpertFlag:byte
extrn ExpertMode:byte
extrn ExtraLifeBlocks:word
extrn FadeInActive:byte
extrn FadeOutActive:byte
extrn FallCounter:byte
extrn FineScroll:byte
extrn FollowerOverlapMode:byte
extrn FontSheetSegment:word
extrn FrameDataOffsets:word
extrn FrameDataSegments:word
extrn FrameFlagsRaw:byte
extrn FrameHeights:byte
extrn FrameHotX:byte
extrn FrameWidths:byte
extrn GridDirtyFlag:byte
extrn GroundTileHandlers:word
extrn GroundTypeTable:byte
extrn HorizontalInputHeld:byte
extrn HScrollDir:byte
extrn HudCacheBonus:byte
extrn HudCacheEnergy:byte
extrn HudCacheLives:byte
extrn HudCacheScoreHigh:word
extrn HudCacheScoreLow:word
extrn InputAnimTable:byte
extrn InputDown:byte
extrn InputFire:byte
extrn InputLeft:byte
extrn InputLogCursor:word
extrn InputLook:byte
extrn InputRight:byte
extrn InputUp:byte
extrn ItemTallyCounts:byte
extrn ItemTotal:word
extrn JumpArcVelTable:word
extrn JumpCooldown:byte
extrn JumpFrame:byte
extrn KeyDown1:byte
extrn KeyDown2:byte
extrn KeyDownEnter:byte
extrn KeyDownF1:byte
extrn KeyDownF2:byte
extrn KeyDownP:byte
extrn KeyDownSpace:byte
extrn LandingBlockTimer:byte
extrn LandingDepth:word
extrn LandingFlag:byte
extrn LastDebrisSlot:word
extrn LastEffectTick:word
extrn LastLandY:word
extrn LastSpawnedChild:word
extrn Level5HitRecoil:byte
extrn Level5HitsLeft:byte
extrn Level5PartAPose:byte
extrn Level5PartBPose:byte
extrn Level5PartCFrame:byte
extrn Level5Phase:word
extrn Level5StepsLeft:byte
extrn Level5StepTimer:byte
extrn Level9BossEnergy:word
extrn Level9HitCycle:byte
extrn Level9RepeatsLeft:byte
extrn Level9ScheduleCursor:word
extrn Level9ScriptPtr:word
extrn LevelEndMode:byte
extrn LevelFlags:byte
extrn LevelItemsCollected:word
extrn LevelItemTotal:word
extrn LevelPaletteTable:word
extrn LevelScriptTable:word
extrn LevelSegment:word
extrn LevelStartX:word
extrn LevelStartY:word
extrn LightsOffFlag:byte
extrn Lives:byte
extrn MapRows:byte
extrn MomentumCounter:byte
extrn MotionShift:byte
extrn NextFreeSegment:word
extrn PaletteFadeStep:byte
extrn PlatformDeltaX:word
extrn PlatformDeltaY:word
extrn PlayerActionTicks:byte
extrn PlayerAirFlags:byte
extrn PlayerAltModeFlag:byte
extrn PlayerAnimPtr:word
extrn PlayerAttackPower:byte
extrn PlayerBoxSpawnIndex:word
extrn PlayerFacing:word
extrn PlayerFrameHigh:byte
extrn PlayerFrameWord:word
extrn PlayerHurtTimer:byte
extrn PlayerOnPlatform:byte
extrn PlayerOverlayBlink:byte
extrn PlayerRenderY:word
extrn PlayerSprite:word
extrn PlayerVelX:word
extrn PlayerVelXHigh:byte
extrn PlayerVelY:word
extrn PlayerVelYHigh:byte
extrn PlayerWeaponType:byte
extrn PlayerX:word
extrn PlayerY:word
extrn PopupRingHead:word
extrn PrevCameraCol:word
extrn ProjectileKindHandlers:word
extrn RenderSlot2Facing:word
extrn RenderSlot2Frame:word
extrn RenderSlot2Owner:word
extrn RenderSlot2Script:word
extrn RenderSlot2State:word
extrn RenderSlot2X:word
extrn RenderSlot2Y:word
extrn RenderSlot3Frame:word
extrn RenderSlot3X:word
extrn RenderSlot3Y:word
extrn RenderSlot4Frame:word
extrn RenderSlot4X:word
extrn RenderSlot4Y:word
extrn RenderSlots:word
extrn RespawnState:byte
extrn SceneHeapBase:word
extrn ScoreHigh:word
extrn ScoreLow:word
extrn ScriptFrameCounter:word
extrn ScriptFrameFlags:byte
extrn ScriptPointer:word
extrn ScrollFollowGate:byte
extrn SecretCellsRevealed:word
extrn SecretCellTotal:word
extrn ShakeMagnitude:byte
extrn ShakeRows:word
extrn SideTileHandlers:word
extrn SineTable:byte
extrn SlowTickCount:word
extrn SlowTickCountHigh:word
extrn SnowWind:word
extrn SpawnSideToggle:byte
extrn SpecialItemMask:byte
extrn SpritePassCounter:byte
extrn StateFrameCounter:word
extrn StateHandlers:word
extrn StrokeCounter:byte
extrn SubAnimKey:byte
extrn TileClassTable:byte
extrn UnusedCountdown:byte
extrn VerticalInputHeld:byte
extrn VScrollActive:byte
extrn VScrollDirtyStepPtr:word
extrn VScrollStepTable:byte
extrn VScrollTargetRow:word
extrn WanderDistSqHigh:word
extrn WanderDistSqLow:word
extrn WanderStepX:byte
extrn WanderStepY:byte
extrn WeaponFlags:byte
extrn WeaponOverlayTable:word
extrn WeaponPower:byte
extrn WeaponRecoveryTime:byte
DATA ends
; end module interface
include RECORDS.INC
CODE segment word public 'CODE'
assume cs:CODE, ds:DATA, es:nothing, ss:nothing
; module interface (tools/symtab.py)
extrn ActivateResourceSlot:near
extrn AnimateTiles:near
extrn BlitTileToRing:near
extrn ClearStaggeredBlocks:near
extrn CopyRingWindowToPage:near
extrn CpuClass:byte
extrn DrawForegroundOverSprites:near
extrn DrawSpriteObjects:near
extrn EnableVideoOutput:near
extrn EnterLevelView:near
extrn FlipDisplayPage:near
extrn LoadSqzFile:near
extrn NextWindRandom:near
extrn OptionBits:word
extrn OptionVByte:byte
extrn PageInResource:near
extrn PollInputState:near
extrn PresentFrame:near
extrn RedrawOverlayTiles:near
extrn RevealLevelColumns:near
extrn RunCallbackMapScreen:near
extrn RunGameOverScreen:near
extrn RunIrisClose:near
extrn ScrollViewDown:near
extrn ScrollViewLeft:near
extrn ScrollViewRight:near
extrn ScrollViewUp:near
extrn SetCpuWriteMode:near
extrn SetLatchCopyMode:near
extrn SetLevelPalette:near
extrn SetLevelVideoMode:near
extrn ShowIntroPicture:near
extrn StartSoundEffect:near
extrn StepRandomSeed:near
extrn TryShowCredits:near
extrn TryShowIntroKeyed:near
extrn UpdateWindAndFlakes:near
extrn WaitForButtonPressRelease:near
extrn WaitVerticalRetrace:near
; end module interface

; Redraws the status-bar background: 23 rows of 40 bytes in each of the four planes, copied from
; the HUD graphic at FontSheetSegment:07B0h into DrawPage+1B80h, then latch-copied to DisplayPage+1B80h.
; Also invalidates the HUD caches so that UpdateHud redraws every field on its next call.
; In: none. Out: status strip in DrawPage and DisplayPage; HudCacheScoreHigh = -1; the HudCache
;     bytes = 0FFh. Preserves DS and ES. Callers: LevelRestart, UpdatePlayer (credits path).
DrawStatusBarBackground:
    mov word ptr HudCacheScoreHigh, 0FFFFh
    mov byte ptr HudCacheLives, 0FFh
    mov byte ptr HudCacheEnergy, 0FFh
    mov byte ptr HudCacheBonus, 0FFh
    push ds
    push es
    call SetCpuWriteMode
    mov ax, 0A000h
    mov es, ax
    push word ptr DisplayPage
    mov di, word ptr ds:DrawPage
    mov ds, word ptr FontSheetSegment
    mov si, 7B0h
    add di, 1B80h
    mov dx, 3C4h
    mov ax, 102h
loc_4586:
    out dx, ax
    mov cx, 1CCh
    rep movsw
    sub di, 398h
    shl ah, 1
    cmp ah, 10h
    jne loc_4586
    call SetLatchCopyMode
    mov si, di
    pop di
    add di, 1B80h
    push es
    pop ds
    mov cx, 398h
    rep movsb
    pop es
    pop ds
    ret
loc_45AB:
    pop es
    pop ds
    ret
HudDirtyCount label byte
; DATA: counter byte
    db 00h

; Per-frame HUD update: lives, energy, score, BONUS letters and the 25000-point extra-life check.
; MainFrameLoop calls it only when UpdateLevelState returns CF = 0.
; In: Lives, Energy, ScoreLow/ScoreHigh, BonusLetterMask, BonusFlashTimer, SpritePassCounter.
; Out: changed fields redrawn into DrawPage (cached in HudCache*); HudDirtyCount copy of the strip
;      into DisplayPage when any glyph was drawn; ExtraLifeBlocks raised and AddLife called per
;      new block. Returns at once while RespawnState != 0 (no HUD and no extra-life check).
; Notes: lives are shown capped at 9 (cache holds the uncapped value). The score shows the low six
;        digits of the 32-bit counter then a fixed 0 digit, so the displayed value is
;        (counter mod 1000000) * 10. The extra-life test divides ScoreHigh:ScoreLow by 25000 with
;        DIV: the quotient must fit 16 bits, so a counter of 1638400000 or more raises #DE (quirk).
UpdateHud:
    push ds
    push es
    cmp byte ptr ds:RespawnState, 0
    jne loc_45AB
    mov ax, word ptr ScoreLow
    mov dx, word ptr ScoreHigh
    mov bx, 61A8h
    div bx
    sub ax, word ptr ExtraLifeBlocks
    je loc_45E0
    add word ptr ExtraLifeBlocks, ax
    jmp short loc_45D3
loc_45D0:
    call IncrementPlayerLives
loc_45D3:
    dec al
    jns loc_45D0
    mov si, 4F1Ch
    mov ax, 0E3h
    call SpawnDebrisElement
loc_45E0:
    call SetCpuWriteMode
    mov byte ptr cs:HudDirtyCount, 0
    mov al, byte ptr Lives
    cmp byte ptr HudCacheLives, al
    je loc_4606
    mov byte ptr HudCacheLives, al
    cmp al, 9
    jbe loc_45FB
    mov al, 9
loc_45FB:
    mov di, word ptr ds:DrawPage
    add di, 1CEDh
    call BlitHudGlyph
loc_4606:
    xor al, al
    mov dx, word ptr ScoreLow
    cmp word ptr HudCacheScoreLow, dx
    je loc_4614
    or al, 1
loc_4614:
    mov cx, word ptr ScoreHigh
    cmp word ptr HudCacheScoreHigh, cx
    je loc_4620
    or al, 1
loc_4620:
    or al, al
    je loc_464C
    mov word ptr HudCacheScoreLow, dx
    mov word ptr HudCacheScoreHigh, cx
    call FormatDecimal32
    mov di, 1CF1h
    add di, word ptr ds:DrawPage
    mov si, 6F52h
loc_4639:
    lodsb
    cmp al, 24h
    je loc_4647
    sub al, 30h
    call BlitHudGlyph
    inc di
    inc di
    jmp short loc_4639
loc_4647:
    xor al, al
    call BlitHudGlyph
loc_464C:
    mov al, byte ptr Energy
    cmp byte ptr HudCacheEnergy, al
    je loc_4683
    mov byte ptr HudCacheEnergy, al
    mov ah, al
    mov dl, 3
    mov di, 1D01h
    add di, word ptr ds:DrawPage
    or ah, ah
    je loc_4674
    mov al, 0Ah
loc_4669:
    call BlitHudGlyph
    inc di
    inc di
    dec dl
    dec ah
    jne loc_4669
loc_4674:
    or dl, dl
    je loc_4683
    mov al, 0Bh
loc_467A:
    call BlitHudGlyph
    inc di
    inc di
    dec dl
    jne loc_467A
loc_4683:
    cmp byte ptr ds:BonusFlashTimer, 0
    je loc_469C
    mov byte ptr HudCacheBonus, 0FFh
    mov ah, 1Fh
    test byte ptr SpritePassCounter, 1
    jne loc_46AA
    xor ah, ah
    jmp short loc_46AA
loc_469C:
    mov ah, byte ptr BonusLetterMask
    cmp byte ptr HudCacheBonus, ah
    je loc_46C7
    mov byte ptr HudCacheBonus, ah
loc_46AA:
    call ClearBonusLetterRow
    mov al, 0Ch
    mov si, 6F86h
loc_46B2:
    mov di, word ptr [si]
    add di, word ptr ds:DrawPage
    inc si
    inc si
    shr ah, 1
    jae loc_46C1
    call BlitHudGlyph
loc_46C1:
    inc al
    cmp al, 10h
    jbe loc_46B2
loc_46C7:
    cmp byte ptr cs:HudDirtyCount, 0
    je loc_46EB
    call SetLatchCopyMode
    mov si, 1B80h
    mov di, si
    add si, word ptr DrawPage
    add di, word ptr ds:DisplayPage
    mov ax, 0A000h
    mov es, ax
    mov ds, ax
    mov cx, 398h
    rep movsb
loc_46EB:
    jmp near ptr loc_45AB

; Restores the background of the BONUS letter row (6 bytes by 23 rows, four planes) from the HUD
; graphic at FontSheetSegment:07D1h into DrawPage+1BA1h. Letters are drawn afterwards by UpdateHud.
; In: AH is not read (the letter mask stays in AH for the caller). Out: DrawPage+1BA1h region.
; Clobbers: none (AX..BP saved). Notes: increments HudDirtyCount.
ClearBonusLetterRow:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov ax, 0A000h
    mov es, ax
    mov di, word ptr ds:DrawPage
    add di, 1BA1h
    mov si, 7D1h
    mov ds, word ptr FontSheetSegment
    mov dx, 3C4h
    mov ax, 102h
loc_4711:
    out dx, ax
    mov bx, 17h
loc_4715:
    mov cx, 3
    rep movsw
    add di, 22h
    add si, 22h
    dec bx
    jne loc_4715
    sub di, 398h
    shl ah, 1
    cmp ah, 10h
    jne loc_4711
    inc byte ptr cs:HudDirtyCount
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

; Blits one 16x12 HUD glyph (4 planes) from the glyph sheet at FontSheetSegment:(1010h + 96 * AL).
; In: AL = glyph index (0..9 digits; 0Ah/0Bh energy pips; 0Ch..10h BONUS letters);
;     ES = A000h; DI = destination offset in the current page.
; Out: DI unchanged; HudDirtyCount incremented. Clobbers: none (DS restored).
BlitHudGlyph:
    push ax
    push cx
    push dx
    push si
    push ds
    push es
    mov dx, 0A000h
    mov es, dx
    mov ds, word ptr FontSheetSegment
    mov ah, 60h
    mul ah
    add ax, 0E60h
    add ax, 7B0h
    mov si, ax
    mov dx, 3C4h
    mov ax, 102h
loc_475E:
    out dx, ax
    mov cx, 0Ch
loc_4762:
    movsb
    movsb
    add di, 26h
    loop loc_4762
    sub di, 1E0h
    shl ah, 1
    cmp ah, 10h
    jne loc_475E
    inc byte ptr cs:HudDirtyCount
    pop es
    pop ds
    pop si
    pop dx
    pop cx
    pop ax
    ret

; Blits one 16x11 digit (4 planes) from the font at FontSheetSegment:(1C70h + 88 * AL).
; In: AL = digit 0..9; ES = A000h; DI = destination offset.
; Out: DI unchanged; HudDirtyCount incremented. Clobbers: none.
BlitHudDigit:
    push ax
    push cx
    push dx
    push si
    push ds
    push es
    mov ah, 58h
    mul ah
    add ax, 1C70h
    mov si, ax
    mov ax, 0A000h
    mov es, ax
    mov ds, word ptr FontSheetSegment
    mov dx, 3C4h
    mov ax, 102h
loc_479E:
    out dx, ax
    mov cx, 0Bh
loc_47A2:
    movsb
    movsb
    add di, 26h
    loop loc_47A2
    sub di, 1B8h
    shl ah, 1
    cmp ah, 10h
    jne loc_479E
    inc byte ptr cs:HudDirtyCount
    pop es
    pop ds
    pop si
    pop dx
    pop cx
    pop ax
    ret

; Blits one 16x11 glyph (4 planes) from sprite frame (0F1h + AL) of the loaded sprite sheet,
; skipping its 16h-byte frame header (FrameDataOffsets / FrameDataSegments).
; In: AL = glyph index from frame 0F1h (letters use AL = letter - 41h); ES = A000h; DI = offset.
; Out: DI unchanged. Notes: does not increment HudDirtyCount, so a glyph drawn only through this
;        routine does not trigger the strip copy in UpdateHud (quirk).
BlitHudSpriteGlyph:
    push ax
    push cx
    push dx
    push si
    push ds
    push es
    mov dx, 0A000h
    mov es, dx
    cbw
    add ax, 0F1h
    shl ax, 1
    mov si, ax
    mov ax, word ptr [si+FrameDataOffsets]
    mov ds, word ptr [si+FrameDataSegments]
    add ax, 16h
    mov si, ax
    mov dx, 3C4h
    mov ax, 102h
loc_47E6:
    out dx, ax
    mov cx, 0Bh
loc_47EA:
    movsb
    movsb
    add di, 26h
    loop loc_47EA
    sub di, 1B8h
    shl ah, 1
    cmp ah, 10h
    jne loc_47E6
    pop es
    pop ds
    pop si
    pop dx
    pop cx
    pop ax
    ret

; Converts the unsigned 32-bit value CX:DX (CX high word) to 10 ASCII digits at ds:6F4Eh,
; terminated by '$' at ds:6F58h, using the descending power-of-ten table ending at ds:6F82h.
; In: CX:DX. Out: ds:6F4E..6F58 written. Notes: sets DS = DATA and does not restore DS.
FormatDecimal32:
    push dx
    push ax
    push bx
    push cx
    push bp
    push si
    mov ax, seg DATA
    mov ds, ax
    mov di, 6F82h
    mov si, 6F4Eh
    mov bp, 0Ah
loc_4817:
    mov bl, 30h
loc_4819:
    or cx, cx
    je loc_4831
    cmp cx, word ptr [di]
    ja loc_4828
    jne loc_4831
    cmp dx, word ptr [di+2]
    jb loc_4831
loc_4828:
    sub dx, word ptr [di+2]
    sbb cx, word ptr [di]
    inc bl
    jmp short loc_4819
loc_4831:
    cmp word ptr [di], 0
    jne loc_483B
    cmp dx, word ptr [di+2]
    jae loc_4828
loc_483B:
    mov byte ptr [si], bl
    inc si
    sub di, 4
    dec bp
    jne loc_4817
    mov byte ptr [si], 24h
    pop si
    pop bp
    pop cx
    pop bx
    pop ax
    pop dx
    ret

; Alt-mode display (returns at once when PlayerAltModeFlag is 0). Writes overlay slot 0.
; In: PlayerAirFlags, PlayerVelX, AltMomentumStep, StrokeCounter, input bytes 27EAh/27EBh,
;   PlayerFrameWord, PlayerX/Y. Out: PlayerFrameWord (flying), AltMomentumStep, RenderSlots,
;   PlayerRenderY, PlayerSprite.
; Notes: flying (PlayerAirFlags != 0): body frame = 30h (|VelX| > 40h), 31h (> 20h) or 32h,
;   but 33h - step while AltMomentumStep < 3 (mirror bit kept). Without Up/Down the step moves
;   one toward 3. Pose table ds:7B29 (6-byte rows: key, frame, dx, dy; key 0 ends) by body
;   frame: frame >= 79h is replaced by AltPitchFrames[step]; frame < 79h gets +1 while
;   StrokeCounter > 18h. Mirror negates dx. No matching key: slot 0 stays hidden (UpdatePlayer
;   set PlayerSprite = FFFFh).
UpdatePlayerRenderSlot:
    cmp byte ptr ds:PlayerAltModeFlag, 0
    jne loc_4858
    jmp near ptr loc_4906
loc_4858:
    cmp byte ptr ds:PlayerAirFlags, 0
    je loc_488C
    and word ptr PlayerFrameWord, 8000h
    mov dx, 30h
    mov ax, word ptr PlayerVelX
    or ax, ax
    jns loc_4871
    neg ax
loc_4871:
    cmp ax, 40h
    ja loc_487D
    inc dx
    cmp ax, 20h
    ja loc_487D
    inc dx
loc_487D:
    mov al, byte ptr AltMomentumStep
    cmp al, 3
    jae loc_4888
    mov dl, 33h
    sub dl, al
loc_4888:
    or word ptr PlayerFrameWord, dx
loc_488C:
    mov si, 7B29h
    mov ax, word ptr PlayerFrameWord
    mov dl, ah
    and ah, 1Fh
    mov bl, byte ptr InputUp
    or bl, byte ptr InputDown
    jne loc_48B2
    mov bl, 1
    cmp byte ptr ds:AltMomentumStep, 3
    je loc_48B2
    jb loc_48AE
    neg bl
loc_48AE:
    add byte ptr AltMomentumStep, bl
loc_48B2:
    mov cx, word ptr [si]
    jcxz loc_4906
    cmp ax, cx
    jne loc_4901
    mov al, byte ptr [si+4]
    cbw
    mov cx, ax
    mov ax, word ptr [si+2]
    cmp ax, 79h
    jb loc_48D4
    mov bl, byte ptr AltMomentumStep
    xor bh, bh
    shl bx, 1
    mov ax, word ptr [bx+AltPitchFrames]
loc_48D4:
    and dl, 80h
    je loc_48DD
    or ah, dl
    neg cx
loc_48DD:
    cmp byte ptr ds:StrokeCounter, 18h
    jbe loc_48E9
    cmp al, 79h
    jae loc_48E9
    inc ax
loc_48E9:
    mov word ptr PlayerSprite, ax
    mov ax, word ptr PlayerX
    add ax, cx
    mov word ptr RenderSlots, ax
    mov al, byte ptr [si+5]
    cbw
    add ax, word ptr PlayerY
    mov word ptr PlayerRenderY, ax
    jmp short loc_4906
loc_4901:
    add si, 6
    jmp short loc_48B2
loc_4906:
    ret

; Advances the 16 terrain entities at 9107h (stride 0Fh; sprite word +4 FFFFh = free) in record
; order and writes the visible ones as render slots at 5570h (stride 12h, up to 7 plus a FFFFh
; terminator). PlayerOnPlatform = 0 at entry.
; Falling (flags & 0Fh = 8): +0Bh = displacement below the rest Y, +7 = fall speed (1/16 px),
;   +0Ah = state, +0Dh = ride countdown (reloaded from +9). State 0 rises 8 px per frame back to
;   displacement 0 (`sub ax,8 / jge`: a true signed 16-bit compare); when ridden (flag 40h)
;   it falls at once if +7 != 0, else after +0Dh ridden frames. State 1: speed += 8 up to 0C0h,
;   displacement += old speed sar 4 (= PlatformDeltaY); stops (state 2, +0Dh = 16h) on a tile of
;   GroundTypeTable class other than 0 and 6, or 3 rows below the map. State 2 counts +0Dh down
;   while not ridden, then state 0 with +0Dh = +9.
; Directional (other types): +7 = target speed (signed), +0Eh = speed, +0Ah word = cruise
;   frames, +0Ch word = counter. Idle while speed = 0, target >= 0 and flags & 0C0h = 0 (waits
;   to be ridden or for the 80h "always" flag). Speed moves 1 toward the target per frame; the
;   step (dX, dY) by flags & 7: 0 (0,-v) 1 (v,-v) 2 (v,0) 3 (v,v) 4 (0,v) 5 (-v,v) 6 (-v,0)
;   7 (-v,-v). At cruise speed the counter runs; at +0Ah the target word +7 is negated.
; Visible when X - CameraCol*16 in (-20h, 160h) and Y - CameraRow*16 in (-20h, 0D0h); then, if
;   PlayerVelY > -10h, flag 40h is set and TryLandOnTerrainEntity runs; not landed: flag 40h
;   cleared and the slot Y drawn 2 px higher.
; Quirks: falling states 0 and 2 do not write PlatformDeltaY (stale from the previous record
;   processed, or the previous frame). Flag 40h is only updated while visible. With 7 visible
;   entities the terminator loop starts at BX = 0 and writes FFFFh every 12h bytes over the
;   whole data segment (65536 times); with more than 7 it first overwrites slots from 55EEh.
UpdateTerrainEntities:
    mov si, 9107h
    mov di, 5570h
    mov bx, 7
    mov cx, 10h
    mov byte ptr PlayerOnPlatform, 0
loc_4918:
    cmp word ptr [si+4], -1
    jne loc_4921
    jmp near ptr loc_4AF0
loc_4921:
    mov al, byte ptr [si+6]
    and al, 0Fh
    cmp al, 8
    je loc_492D
    jmp near ptr loc_49F3
loc_492D:
    mov word ptr PlatformDeltaX, 0
    mov ax, word ptr [si+0Bh]
    sub word ptr [si+2], ax
    cmp byte ptr [si+0Ah], 0
    jne loc_496B
    mov ax, word ptr [si+0Bh]
    sub ax, 8
    jge loc_494D
    xor ax, ax
    mov byte ptr [si+7], 0
loc_494D:
    mov word ptr [si+0Bh], ax
    test byte ptr [si+6], 40h
    je loc_4969
    cmp byte ptr [si+7], 0
    jne loc_4961
    dec byte ptr [si+0Dh]
    jne loc_4969
loc_4961:
    mov byte ptr [si+0Ah], 1
    mov byte ptr [si+7], 0
loc_4969:
    jmp short loc_49EA
loc_496B:
    cmp byte ptr [si+0Ah], 1
    jne loc_49CF
    mov al, byte ptr [si+7]
    xor ah, ah
    cmp ax, 0C0h
    jge loc_497F
    add byte ptr [si+7], 8
loc_497F:
    push bx
    push cx
    mov cl, 4
    sar ax, cl
    mov word ptr PlatformDeltaY, ax
    add word ptr [si+0Bh], ax
    mov es, word ptr LevelSegment
    mov bx, word ptr [si]
    sar bx, cl
    mov dx, word ptr [si+2]
    add dx, word ptr [si+0Bh]
    sar dx, cl
    mov al, byte ptr MapRows
    xor ah, ah
    dec ax
    sub ax, dx
    jae loc_49AE
    neg ax
    cmp ax, 3
    jb loc_49CB
    jmp short loc_49C3
loc_49AE:
    mov bh, dl
    mov bl, byte ptr es:[bx]
    xor bh, bh
    cmp byte ptr [bx+GroundTypeTable], 0
    je loc_49CB
    cmp byte ptr [bx+GroundTypeTable], 6
    je loc_49CB
loc_49C3:
    mov byte ptr [si+0Ah], 2
    mov byte ptr [si+0Dh], 16h
loc_49CB:
    pop cx
    pop bx
    jmp short loc_49EA
loc_49CF:
    cmp byte ptr [si+0Ah], 2
    jne loc_49EA
    test byte ptr [si+6], 40h
    jne loc_49EA
    dec byte ptr [si+0Dh]
    jne loc_49EA
    mov byte ptr [si+0Ah], 0
    mov al, byte ptr [si+9]
    mov byte ptr [si+0Dh], al
loc_49EA:
    mov ax, word ptr [si+0Bh]
    add word ptr [si+2], ax
    jmp near ptr loc_4A8B
loc_49F3:
    xor ax, ax
    mov word ptr PlatformDeltaX, ax
    mov word ptr PlatformDeltaY, ax
    cmp byte ptr [si+0Eh], 0
    jne loc_4A0D
    cmp byte ptr [si+7], 0
    jl loc_4A0D
    test byte ptr [si+6], 0C0h
    je loc_4A8B
loc_4A0D:
    mov al, byte ptr [si+0Eh]
    cmp byte ptr [si+7], al
    je loc_4A20
    mov dl, 1
    jge loc_4A1B
    neg dl
loc_4A1B:
    add al, dl
    mov byte ptr [si+0Eh], al
loc_4A20:
    mov ah, al
    mov dl, byte ptr [si+6]
    and dl, 7
    jne loc_4A2E
    xor al, al
    neg ah
loc_4A2E:
    cmp dl, 1
    jne loc_4A35
    neg ah
loc_4A35:
    cmp dl, 2
    jne loc_4A3C
    xor ah, ah
loc_4A3C:
    cmp dl, 3
    je loc_4A61
    cmp dl, 4
    jne loc_4A48
    xor al, al
loc_4A48:
    cmp dl, 5
    jne loc_4A4F
    neg al
loc_4A4F:
    cmp dl, 6
    jne loc_4A58
    neg al
    xor ah, ah
loc_4A58:
    cmp dl, 7
    jne loc_4A61
    neg al
    neg ah
loc_4A61:
    mov dl, ah
    cbw
    mov word ptr PlatformDeltaX, ax
    add word ptr [si], ax
    mov al, dl
    cbw
    mov word ptr PlatformDeltaY, ax
    add word ptr [si+2], ax
    mov al, byte ptr [si+0Eh]
    cmp byte ptr [si+7], al
    jne loc_4A8B
    mov ax, word ptr [si+0Ch]
    inc ax
    cmp word ptr [si+0Ah], ax
    jne loc_4A88
    neg word ptr [si+7]
    xor ax, ax
loc_4A88:
    mov word ptr [si+0Ch], ax
loc_4A8B:
    mov dx, word ptr CameraCol
    mov ax, word ptr [si]
    shl dx, 1
    shl dx, 1
    shl dx, 1
    shl dx, 1
    sub dx, ax
    neg dx
    cmp dx, 160h
    jge loc_4AF0
    cmp dx, -20h
    jle loc_4AF0
    mov word ptr [di], ax
    mov ax, word ptr [si+2]
    mov dx, word ptr CameraRow
    shl dx, 1
    shl dx, 1
    shl dx, 1
    shl dx, 1
    sub dx, ax
    neg dx
    cmp dx, 0D0h
    jge loc_4AF0
    cmp dx, -20h
    jle loc_4AF0
    mov word ptr [di+2], ax
    mov ax, word ptr [si+4]
    mov word ptr [di+4], ax
    mov word ptr [di+9], si
    cmp word ptr ds:PlayerVelY, -10h
    jle loc_4AE4
    or byte ptr [si+6], 40h
    call TryLandOnTerrainEntity
    jb loc_4AEC
loc_4AE4:
    and byte ptr [si+6], 0BFh
    sub word ptr [di+2], 2
loc_4AEC:
    add di, 12h
    dec bx
loc_4AF0:
    add si, 0Fh
    dec cx
    je loc_4AF9
    jmp near ptr loc_4918
loc_4AF9:
    mov word ptr [di+4], 0FFFFh
    add di, 12h
    dec bx
    jne loc_4AF9
    ret

; Lands the player on terrain entity DI when the player is above it and the probe at PlayerY +
; PlatformDeltaY overlaps (TestHitboxOverlap, hitbox overlap). Snaps PlayerY to the top of the entity.
; In: DI = entity render slot; PlatformDeltaX/Y; PlayerOnPlatform.
; Out: CF = 1 when landed: PlayerOnPlatform = 1, PlayerX += PlatformDeltaX, PlayerY snapped,
;      PlayerVelY = 1 if it was below the top, else PlatformDeltaY * 16 (snapped to top + 1).
;      CF = 0 otherwise (also when already on a platform).
TryLandOnTerrainEntity:
    push ax
    push bx
    push si
    cmp byte ptr ds:PlayerOnPlatform, 0
    jne loc_4B89
    mov ax, word ptr PlayerY
    cmp word ptr [di+2], ax
    jle loc_4B89
    mov si, 4F1Ch
    push word ptr PlayerY
    mov ax, word ptr PlatformDeltaY
    or ax, ax
    jl loc_4B29
    add word ptr PlayerY, ax
loc_4B29:
    push word ptr [si+4]
    mov word ptr [si+4], 7
    call TestHitboxOverlap
    pop word ptr [si+4]
    pop word ptr PlayerY
    jae loc_4B89
    mov byte ptr PlayerOnPlatform, 1
    mov byte ptr MotionShift, 0
    mov ax, word ptr PlatformDeltaX
    add word ptr PlayerX, ax
    call FinishPlayerLanding
    mov bx, word ptr [di+4]
    and bh, 1Fh
    shl bx, 1
    mov al, byte ptr [bx+FrameHeights]
    xor ah, ah
    neg ax
    add ax, word ptr [di+2]
    cmp word ptr PlayerY, ax
    jle loc_4B76
    inc ax
    mov word ptr PlayerY, ax
    mov word ptr PlayerVelY, 1
    jmp short loc_4B84
loc_4B76:
    mov ax, word ptr PlatformDeltaY
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
    mov word ptr PlayerVelY, ax
loc_4B84:
    stc
    pop si
    pop bx
    pop ax
    ret
loc_4B89:
    clc
    pop si
    pop bx
    pop ax
    ret

; Moves the 20 point particles at 7DE6h (DebrisRecord, 6 bytes: X, Y, angle index, speed;
; X = FFFFh free): X += ((SineTable[a] sar 2) * speed) sar 4, Y likewise with the table at
; ds:7090h (cosine). Plots one white pixel (GC function OR, 1003h; not XOR) when
; Y - cbw(FineScroll) - CameraRow*16 < 176 and X - CameraCol*16 < 320 (unsigned), then frees
; the record unconditionally: each particle lives one frame.
; In: DS = DATA. Out: records freed; DrawPage pixels. GC 01h = 0 written before and after the
;   loop; GC 03h is left = OR; the caller does not restore them.
UpdateEffectParticles:
    push es
    call SetCpuWriteMode
    mov dx, 3C4h
    mov ax, 0F02h
    out dx, ax
    mov dl, 0CEh
    mov ax, 1003h
    out dx, ax
    mov ax, 1
    out dx, ax
    mov si, 7DE6h
    mov bp, 14h
loc_4BA9:
    cmp word ptr [si], -1
    je loc_4C21
    mov cl, 4
    mov bx, 6F90h
    mov al, byte ptr [si+4]
    xlat
    sar al, 1
    sar al, 1
    imul byte ptr [si+5]
    sar ax, cl
    add word ptr [si], ax
    mov bx, 7090h
    mov al, byte ptr [si+4]
    xlat
    sar al, 1
    sar al, 1
    imul byte ptr [si+5]
    sar ax, cl
    add word ptr [si+2], ax
    mov ax, 0A000h
    mov es, ax
    mov al, byte ptr FineScroll
    cbw
    neg ax
    add ax, word ptr [si+2]
    mov dx, word ptr CameraRow
    shl dx, cl
    sub ax, dx
    cmp ax, 0B0h
    jae loc_4C1D
    mov ah, 28h
    mul ah
    mov di, ax
    mov ax, word ptr [si]
    mov dx, word ptr CameraCol
    shl dx, cl
    sub ax, dx
    cmp ax, 140h
    jae loc_4C1D
    mov cx, ax
    and cl, 7
    shr ax, 1
    shr ax, 1
    shr ax, 1
    add di, ax
    add di, word ptr ds:DrawPage
    mov al, 80h
    shr al, cl
    xchg byte ptr es:[di], al
loc_4C1D:
    mov word ptr [si], 0FFFFh
loc_4C21:
    add si, 6
    dec bp
    jne loc_4BA9
    mov dx, 3CEh
    mov ax, 1
    out dx, ax
    pop es
    ret

; Vertical screen shake, run after PresentFrame. ShakeMagnitude 0: nothing; 1: ShakeRows = 0;
; >= 2: on even SpritePassCounter ShakeRows = 0; on odd ticks PlayerY -= 3 (unless CurrentAnimId
; is 5 or 20h), ShakeMagnitude += 1 and ShakeRows = ShakeMagnitude.
; In: ShakeMagnitude, SpritePassCounter, CurrentAnimId. Out: ShakeRows, PlayerY, ShakeMagnitude.
; Notes: UpdatePlayer decrements ShakeMagnitude (saturating) every frame, so the net decay is
;   one per two frames. Setters: 8 hard landing, 9 EnemyTransformTimer = 7 and SpawnPlayerBurst, 7 boss,
;   contacts and proximity triggers, 4 level 5 and boss. ShakeRows is consumed by the next
;   frame's CopyRingWindowToPage and DrawSpriteObjects (drawn flags); the PlayerY jolt is
;   gameplay.
UpdateCameraShake:
    cmp byte ptr ds:ShakeMagnitude, 1
    jb loc_4C68
    je loc_4C63
    xor ax, ax
    test byte ptr SpritePassCounter, 1
    je loc_4C5E
    cmp byte ptr ds:CurrentAnimId, 5
    je loc_4C55
    cmp byte ptr ds:CurrentAnimId, 20h
    je loc_4C55
    sub word ptr PlayerY, 3
loc_4C55:
    inc byte ptr ShakeMagnitude
    mov al, byte ptr ShakeMagnitude
    xor ah, ah
loc_4C5E:
    mov word ptr ShakeRows, ax
    jmp short loc_4C68
loc_4C63:
    xor ax, ax
    mov word ptr ShakeRows, ax
loc_4C68:
    ret

; Level state machine, once per frame from MainFrameLoop after the frame is drawn and before
; PresentFrame. Priority: LevelEndMode = 1 (exit), LevelEndMode >= 2 (only 0FFh is written: warp),
; then with LevelEndMode = 0: RespawnState = 1 (RespawnPath), EndSignal = 1 (LifeLostPath),
; EndSignal = 0FFh (ShowEndingPicture), else continue.
; In: LevelEndMode, RespawnState, EndSignal, CurrentLevel, DemoPlayback (demo playback).
; Out: CF = 0: the frame goes on (also after a checkpoint respawn, which rebuilds the level in
;      place; AX ignored). CF = 1: MainFrameLoop jumps to LevelRestart with AX = 0 (next level or
;      warp; ResetLevelState has run) or AX = 1 (new game via the front end: game over, ending,
;      demo end).
; Warp: CurrentLevel < 0Ah -> WarpLevelTable[CurrentLevel] at once (no iris, no tally).
;   CurrentLevel >= 0Ah -> the index of its first occurrence at 2CF6h (bonus room -> its stage),
;   then the exit path for that stage.
; Exit (or a mapped warp): CurrentLevel < 0Ah -> LevelTransitionStart (iris, walk, tally, then
;   CurrentLevel + 1; demo: GameOverPath). CurrentLevel >= 0Ah -> CurrentLevel + 1 at once (the
;   remapped exits of levels 2 and 6 arrive here as 0Ch and 0Eh and continue in 0Dh and 0Fh).
UpdateLevelState:
    xor ax, ax
    cmp byte ptr ds:LevelEndMode, 1
    je loc_4CBA
    jb loc_4C99
    mov bx, 2CF6h
    mov al, byte ptr CurrentLevel
    cmp al, 0Ah
    jb loc_4C8F
loc_4C7E:
; quirk: unbounded search. Equality-only scan of WarpLevelTable with no end test; an id absent
; from the table (0Dh) reads past it into LevelPaletteTable until a match.
    cmp byte ptr [bx], al
    je loc_4C85
    inc bx
    jmp short loc_4C7E
loc_4C85:
    sub bx, 2CF6h
    mov byte ptr CurrentLevel, bl
    jmp short loc_4CBA
loc_4C8F:
    xlat
    mov byte ptr CurrentLevel, al
    call ClearStaggeredBlocks
    jmp near ptr loc_4F65
loc_4C99:
    inc ax
    cmp byte ptr ds:RespawnState, 1
    jne loc_4CA4
    jmp near ptr RespawnPath
loc_4CA4:
    cmp byte ptr ds:EndSignal, 1
    jne loc_4CAE
    jmp near ptr LifeLostPath
loc_4CAE:
    cmp byte ptr ds:EndSignal, 0FFh
    jne loc_4CB8
    jmp near ptr ShowEndingPicture
loc_4CB8:
    clc
    ret
loc_4CBA:
    cmp byte ptr ds:CurrentLevel, 0Ah
    jb LevelTransitionStart
    call ClearStaggeredBlocks
    inc byte ptr CurrentLevel
    jmp near ptr loc_4F65
; Exit sequence, CurrentLevel < 0Ah. Restores a darkened palette (LightsOffFlag), RunIrisClose
; (48 retrace frames, empties render slots 2..116), music 0Fh, converts the player to screen
; coordinates (camera 0,0), walks it 2 px per axis per PresentFrame to (3Ch, 0AFh), then slides
; the three tally props (render slots 2..4) from X 168h to 99h at 3 px per frame (69 frames).
; ItemTotal = 0 skips the tally (LevelExitNoTally).
LevelTransitionStart:
    cmp byte ptr ds:LightsOffFlag, 0
    je loc_4CE1
    mov byte ptr FadeOutActive, 0
    mov byte ptr FadeInActive, 1
    mov byte ptr PaletteFadeStep, 0
loc_4CE1:
    call RunIrisClose
    mov ax, 0Fh
    call ActivateResourceSlot
    mov ax, word ptr CameraRow
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
    sub word ptr PlayerY, ax
    mov ax, word ptr CameraCol
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
    sub word ptr PlayerX, ax
    mov word ptr CameraCol, 0
    mov word ptr CameraRow, 0
    mov word ptr PlayerFacing, 0
    mov word ptr PlayerVelX, 0
    call SetCpuWriteMode
    call RenderTallyPanel
    mov byte ptr PlayerAltModeFlag, 0
    mov word ptr PlayerSprite, 0FFFFh
    mov word ptr PlayerAnimPtr, 7BA7h
loc_4D37:
    mov bx, word ptr PlayerAnimPtr
    call AdvancePlayerAnim
    xor bp, bp
    mov ax, word ptr PlayerX
    mov dx, 3Ch
    mov bx, 2
    sub ax, dx
    jns loc_4D4F
    neg bx
loc_4D4F:
    cmp ax, 2
    jb loc_4D5B
    mov dx, word ptr PlayerX
    sub dx, bx
    inc bp
loc_4D5B:
    mov word ptr PlayerX, dx
    mov ax, word ptr PlayerY
    mov dx, 0AFh
    mov bx, 2
    sub ax, dx
    jns loc_4D6E
    neg bx
loc_4D6E:
    cmp ax, 2
    jb loc_4D7A
    mov dx, word ptr PlayerY
    sub dx, bx
    inc bp
loc_4D7A:
    mov word ptr PlayerY, dx
    call ClearDrawPage
    call RenderTallyPanel
    call DrawSpriteObjects
    call PresentFrame
    or bp, bp
    jne loc_4D37
    mov ax, 168h
    mov word ptr RenderSlot2X, ax
    mov word ptr RenderSlot2Y, 0AFh
    mov word ptr RenderSlot2Frame, 64h
    mov word ptr RenderSlot3X, ax
    mov word ptr RenderSlot3Y, 94h
    mov word ptr RenderSlot3Frame, 62h
    mov word ptr RenderSlot4X, ax
    mov word ptr RenderSlot4Y, 9Bh
    mov word ptr RenderSlot4Frame, 68h
loc_4DBE:
    mov bx, word ptr PlayerAnimPtr
    call AdvancePlayerAnim
    call ClearDrawPage
    call AnimateTallyPotFlame
    call RenderTallyPanel
    call DrawSpriteObjects
    call PresentFrame
    sub word ptr RenderSlot2X, 3
    sub word ptr RenderSlot3X, 3
    sub word ptr RenderSlot4X, 3
    cmp word ptr ds:RenderSlot2X, 9Bh
    ja loc_4DBE
    cmp word ptr ds:ItemTotal, 0
    jne ItemTallyPath
    jmp near ptr LevelExitNoTally
; Tally: the player slides with PlayerVelX 40h and friction (MotionShift 2) until the step is 0,
; then each retrace frame moves the flights at 52E8h (20 records: +2 Y, +0Eh Y velocity += 8 up
; to 80h) and scores a flight landing at Y >= 91h with BonusPointTable[BonusItemClass[frame -
; 6Eh]]. On frames with SpritePassCounter & 7 = 0 one count of ItemTallyCounts (round robin from DI)
; becomes a new flight at (9Bh, 0). Ends when no count is left and no flight moved.
; A flight lands in 27 frames and one starts per 8 frames: at most 4 exist, so the full-table
; fall-through at loc_4EE0 is unreachable.
ItemTallyPath:
    mov word ptr PlayerAnimPtr, 7C6Bh
    mov word ptr PlayerVelX, 40h
    mov byte ptr MotionShift, 2
loc_4E06:
    mov bx, word ptr PlayerAnimPtr
    call AdvancePlayerAnim
    call ClearDrawPage
    call AnimateTallyPotFlame
    call RenderTallyPanel
    call DrawSpriteObjects
    call PresentFrame
    call ApplyPlayerFriction
    mov ax, word ptr PlayerVelX
    sar ax, 1
    sar ax, 1
    sar ax, 1
    sar ax, 1
    add word ptr PlayerX, ax
    or ax, ax
    jne loc_4E06
    mov word ptr PlayerAnimPtr, 7CAFh
    xor di, di
loc_4E3A:
    mov bx, word ptr PlayerAnimPtr
    call AdvancePlayerAnim
    call ClearDrawPage
    call AnimateTallyPotFlame
    call RenderTallyPanel
    call DrawSpriteObjects
    call FlipDisplayPage
    call WaitVerticalRetrace
    mov si, 52E8h
    mov cx, 14h
    xor bp, bp
loc_4E5B:
    cmp word ptr [si+4], -1
    je loc_4EAB
    mov ax, word ptr [si+0Eh]
    cmp ax, 80h
    jae loc_4E6F
    add ax, 8
    mov word ptr [si+0Eh], ax
loc_4E6F:
    sar ax, 1
    sar ax, 1
    sar ax, 1
    sar ax, 1
    add word ptr [si+2], ax
    inc bp
    cmp word ptr [si+2], 91h
    jb loc_4EAB
    mov bx, word ptr [si+4]
    and bh, 1Fh
    sub bx, 6Eh
    mov bl, byte ptr [bx-5C8Bh]
    xor bh, bh
    shl bx, 1
    mov ax, word ptr [bx-5CADh]
    add word ptr ScoreLow, ax
    adc word ptr ScoreHigh, 0
    mov word ptr [si+4], 0FFFFh
    mov dx, 8
    call StartSoundEffect
loc_4EAB:
    add si, 12h
    loop loc_4E5B
    test word ptr SpritePassCounter, 7
    je loc_4EBA
    jmp short loc_4E3A
loc_4EBA:
    xor al, al
    jmp short loc_4ECC
loc_4EBE:
    cmp byte ptr [di+ItemTallyCounts], 0
    jne loc_4ED5
    inc al
    cmp al, 71h
    jae loc_4F07
    inc di
loc_4ECC:
    cmp di, 71h
    jb loc_4EBE
    xor di, di
    jmp short loc_4EBE
loc_4ED5:
    mov ax, di
    add ax, 6Eh
    mov si, 52E8h
    mov cx, 14h
loc_4EE0:
    cmp word ptr [si+4], -1
    je loc_4EEE
    add si, 12h
    loop loc_4EE0
    jmp near ptr loc_4E3A
loc_4EEE:
    mov word ptr [si+4], ax
    mov word ptr [si], 9Bh
    mov word ptr [si+2], 0
    mov word ptr [si+0Eh], 0
    dec byte ptr [di+ItemTallyCounts]
    inc di
    jmp near ptr loc_4E3A
loc_4F07:
    or bp, bp
    je LevelExitNoTally
    jmp near ptr loc_4E3A
; Walk-off: props move left 2 px per frame, the player right 2 (3 once RenderSlot2X < 0), until
; RenderSlot2X <= -34h (103 frames from 99h). Demo playback then ends in GameOverPath; otherwise
; CurrentLevel + 1, ResetItemTally, ResetLevelState, AX = 0, CF = 1.
; quirk: ES is A000h here, so ResetItemTally clears video memory instead of ItemTallyCounts
; (already all zero after the tally; ItemTotal is cleared through DS). No game-state effect.
LevelExitNoTally:
    call WaitVerticalRetrace
    call WaitVerticalRetrace
    mov word ptr PlayerAnimPtr, 7BA7h
loc_4F1A:
    mov bx, word ptr PlayerAnimPtr
    call AdvancePlayerAnim
    call ClearDrawPage
    call AnimateTallyPotFlame
    call RenderTallyPanel
    call DrawSpriteObjects
    call PresentFrame
    sub word ptr RenderSlot2X, 2
    sub word ptr RenderSlot3X, 2
    sub word ptr RenderSlot4X, 2
    jns loc_4F46
    mov ax, 3
    jmp short loc_4F49
loc_4F46:
    mov ax, 2
loc_4F49:
    add word ptr PlayerX, ax
    cmp word ptr ds:RenderSlot2X, -34h
    jg loc_4F1A
    cmp byte ptr ds:DemoPlayback, 0
    je loc_4F5E
    jmp near ptr GameOverPath
loc_4F5E:
    inc byte ptr CurrentLevel
    call ResetItemTally
loc_4F65:
    call ResetLevelState
    xor ax, ax
    stc
    ret
; RespawnState = 1: death bounce; then demo playback or EndSignal != 0 (even 0FFh, losing the
; ending) -> GameOverPath, else RestartFromCheckpoint.
RespawnPath:
    call PlayDeathBounce
    cmp byte ptr ds:DemoPlayback, 0
    je loc_4F79
    jmp near ptr GameOverPath
loc_4F79:
    cmp byte ptr ds:EndSignal, 0
    je RestartFromCheckpoint
    jmp near ptr GameOverPath
; Checkpoint respawn in place. Snapshots the 70 effect-source frame words and the pending state
; of the 80 cell-change records (CellChangeMarks), runs ResetLevelState (template copy: entities,
; boss, triggers, LevelFlags; render slots, Energy 3, proximity areas of the map restored),
; places the player at CheckpointX/Y, EnterLevelView, restores the source frames except where
; the template frame's (frame - 35h) low byte is 0Dh, 2Ch, 41h, 0A9h, 0AAh, 0B6h or 0E0h (those
; pickups reappear), re-clears revealed cell records, ResetItemTally (ES = DATA: the tally is
; lost). Kept: score, lives, letters, keys, weapon, percent counters, opened exits, checkpoint.
; Out: AX = 0, CF = 0 (the frame continues).
RestartFromCheckpoint:
; quirk: the death snapshot of the effect-source table (8F1D, 70 x 7) is written into
; 6C12h..6C9Fh, over ItemTallyCounts and ItemTotal. ResetItemTally clears those afterwards, so
; item tallies restart on respawn even though the restored objects keep their state.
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
    mov es, ax
    mov si, 8F1Dh
    mov di, 6C12h
    mov cx, 46h
loc_4F9A:
    mov ax, word ptr [si+4]
    stosw
    add si, 7
    loop loc_4F9A
    mov ax, 55AAh
    stosw
    mov si, 8C8Dh
    mov di, 0A2A8h
    mov cx, 50h
loc_4FB0:
    xor al, al
    cmp word ptr [si+3], -1
    je loc_4FB9
    inc ax
loc_4FB9:
    stosb
    add si, 5
    loop loc_4FB0
    call ResetLevelState
    mov ax, word ptr CheckpointX
    mov word ptr PlayerX, ax
    mov ax, word ptr CheckpointY
    mov word ptr PlayerY, ax
    call EnterLevelView
    mov di, 8F1Dh
    mov si, 6C12h
    mov cx, 46h
loc_4FDA:
    lodsw
    mov dx, word ptr [di+4]
    sub dx, 35h
    cmp dl, 0Dh
    je loc_5007
    cmp dl, 2Ch
    je loc_5007
    cmp dl, 41h
    je loc_5007
    cmp dl, 0A9h
    je loc_5007
    cmp dl, 0AAh
    je loc_5007
    cmp dl, 0B6h
    je loc_5007
    cmp dl, 0E0h
    je loc_5007
    mov word ptr [di+4], ax
loc_5007:
    add di, 7
    loop loc_4FDA
    mov di, 8C8Dh
    mov si, 0A2A8h
    mov cx, 50h
loc_5015:
    lodsb
    or al, al
    jne loc_501F
    mov word ptr [di+3], 0FFFFh
loc_501F:
    add di, 5
    loop loc_5015
    call ResetItemTally
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    xor ax, ax
    clc
    ret
ShowEndingPicture:
    call SetLevelVideoMode
    mov ax, word ptr SceneHeapBase
    mov word ptr NextFreeSegment, ax
    mov dx, 6BA0h
    push ds
    push es
    call LoadSqzFile
    pop es
    pop ds
    mov word ptr LevelSegment, ax
    mov ds, word ptr LevelSegment
    xor si, si
    mov cl, 10h
    call ShowMode13PictureFadeIn
    call WaitForButtonPressRelease
    call FadeOutPaletteToBlack
    call ShowIntroPicture
    mov ax, 1
    stc
    ret
; EndSignal = 1 (no lives at death, F2, demo abort or log end): NextFreeSegment = LevelSegment,
; death bounce, then GameOverPath.
LifeLostPath:
    mov ax, word ptr LevelSegment
    mov word ptr NextFreeSegment, ax
    call PlayDeathBounce
; Game over: Ctrl+Alt+E gate, music 11h, RunGameOverScreen (returns at once in demo), death pose,
; CurrentLevel = 0, score and ExtraLifeBlocks = 0, ResetItemTally (ES = DATA), AX = 1, CF = 1.
; Lives are reset by LevelRestart. Nothing else clears the score: after the ending or the CASTLE
; picture the next game keeps it (quirk).
GameOverPath:
    call TryShowIntroKeyed
    mov ax, 11h
    call ActivateResourceSlot
    call RunGameOverScreen
    mov word ptr PlayerFrameWord, 0Dh
    mov byte ptr CurrentLevel, 0
    mov word ptr ScoreLow, 0
    mov word ptr ScoreHigh, 0
    mov word ptr ExtraLifeBlocks, 0
    call ResetItemTally
    mov ax, 1
    stc
    ret

; Death bounce: 60 PresentFrame frames. Sound 7, PlayerFrameWord = 21h, the display sprite hidden.
; PlayerVelX = +5 when PlayerX < (CameraCol + 10) * 16 (unsigned), else -5: toward the view
; centre. PlayerVelY starts 0Fh; each frame VelY = max(VelY - 1, -10h) and PlayerY -= VelY.
; Objects, projectiles, particles, debris, tiles, fireflies and wind keep running; no input, no
; contacts, no camera follow, no HUD. Ends with ClearStaggeredBlocks.
; Callers: RespawnPath, LifeLostPath. Preserves all registers.
PlayDeathBounce:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov dx, 7
    call StartSoundEffect
    mov byte ptr PlayerHurtTimer, 0
    mov word ptr PlayerFrameWord, 21h
    mov word ptr PlayerVelY, 0Fh
    mov ax, word ptr PlayerX
    mov dx, word ptr CameraCol
    add dx, 0Ah
    shl dx, 1
    shl dx, 1
    shl dx, 1
    shl dx, 1
    cmp ax, dx
    mov ax, 5
    jb loc_50D8
    neg ax
loc_50D8:
    mov word ptr PlayerVelX, ax
    mov cx, 3Ch
loc_50DE:
    push cx
    mov word ptr PlayerSprite, 0FFFFh
    call UpdatePopupRing
    call UpdateObjects
    call UpdatePlayerProjectiles
    call UpdateBurstParticles
    call TickDebrisSlots
    call AnimateTiles
    call RedrawOverlayTiles
    call CopyRingWindowToPage
    call UpdateEffectParticles
    call DrawSpriteObjects
    call DrawForegroundOverSprites
    call UpdateFireflies
    call UpdateWindAndFlakes
    call PresentFrame
    mov ax, word ptr PlayerVelX
    add word ptr PlayerX, ax
    mov ax, word ptr PlayerVelY
    dec ax
    cmp ax, 0FFF0h
    jge loc_5122
    mov ax, 0FFF0h
loc_5122:
    mov word ptr PlayerVelY, ax
    sub word ptr PlayerY, ax
    pop cx
    loop loc_50DE
    call ClearStaggeredBlocks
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

; Draws "LEVEL COMPLETED" (7D7Fh) at DrawPage+410h and the percent at DrawPage+430h, then '%'.
; Percent = 100 when SecretCellTotal + LevelItemTotal = 0, else
; ((SecretCellsRevealed + LevelItemsCollected) & 0FFh) * 100 / (SecretCellTotal +
; LevelItemTotal), unsigned.
; quirk: only the low byte of the collected sum is used (256 collected wraps). The last three
; digits are shown with only one leading zero dropped ("085" -> 85, "005" -> 05).
RenderTallyPercent:
    call SetCpuWriteMode
    mov di, 410h
    add di, word ptr ds:DrawPage
    mov si, 7D7Fh
    call DrawHudText
    mov ax, 64h
    mov cx, word ptr SecretCellTotal
    add cx, word ptr LevelItemTotal
    jcxz loc_5165
    mov ax, word ptr SecretCellsRevealed
    add ax, word ptr LevelItemsCollected
    mov ah, 64h
    mul ah
    xor dx, dx
    div cx
loc_5165:
    mov dx, ax
    xor cx, cx
    call FormatDecimal32
    mov si, 6F55h
    mov di, 430h
    add di, word ptr ds:DrawPage
    cmp byte ptr [si], 30h
    jne loc_517C
    inc si
loc_517C:
    lodsb
    cmp al, 24h
    je loc_518A
    sub al, 30h
    call BlitHudDigit
    inc di
    inc di
    jmp short loc_517C
loc_518A:
    mov al, 1Ah
    call BlitHudSpriteGlyph
    ret

; Draws a glyph string at DI: '$' ends it, a space advances one glyph cell (2 bytes), any other
; byte is a letter drawn by BlitHudSpriteGlyph with index (byte - 41h).
; In: SI = string in DS; DI = destination offset in the current page; ES = A000h.
; Out: SI past the terminator; DI advanced 2 per character.
DrawHudText:
    lodsb
    cmp al, 24h
    je loc_51A2
    cmp al, 20h
    je loc_519E
    sub al, 41h
    call BlitHudSpriteGlyph
loc_519E:
    inc di
    inc di
    jmp short DrawHudText
loc_51A2:
    ret

; Renders the tally score line: the text at DrawPage+230h, the six low score digits and a fixed
; 0 digit at DrawPage+23Ch via BlitHudDigit, then the percent line (RenderTallyPercent).
; In: ScoreLow/ScoreHigh. Out: DrawPage text. Notes: same display convention as UpdateHud.
RenderTallyPanel:
    call SetCpuWriteMode
    mov di, 230h
    add di, word ptr ds:DrawPage
    mov si, 7D8Fh
    call DrawHudText
    mov dx, word ptr ScoreLow
    mov cx, word ptr ScoreHigh
    call FormatDecimal32
    mov di, 23Ch
    add di, word ptr ds:DrawPage
    mov si, 6F52h
loc_51C8:
    lodsb
    cmp al, 24h
    je loc_51D6
    sub al, 30h
    call BlitHudDigit
    inc di
    inc di
    jmp short loc_51C8
loc_51D6:
    xor al, al
    call BlitHudDigit
    call RenderTallyPercent
    ret

; Clears ItemTallyCounts[0..70h] through ES and ItemTotal through DS.
; In: ES = the caller's: DATA in RestartFromCheckpoint and GameOverPath; A000h in the exit path
; (LevelExitNoTally quirk, harmless: the counts are already zero there).
ResetItemTally:
    mov di, 6C12h
    mov cx, 71h
    xor al, al
    rep stosb
    mov word ptr ItemTotal, 0
    ret

; Every 4th frame (SpritePassCounter & 3 = 0) advances the tally flame frame RenderSlot4Frame through
; 68h..6Dh (high byte masked with 1Fh before the step).
; In: RenderSlot4Frame, SpritePassCounter. Out: RenderSlot4Frame.
AnimateTallyPotFlame:
    test byte ptr SpritePassCounter, 3
    jne loc_520B
    push ax
    mov ax, word ptr RenderSlot4Frame
    and ah, 1Fh
    inc ax
    cmp ax, 6Eh
    jb loc_5207
    mov ax, 68h
loc_5207:
    mov word ptr RenderSlot4Frame, ax
    pop ax
loc_520B:
    ret

; Clears the current draw page: 8000 bytes (0FA0h words) in each of the four planes, to zero.
; In: DrawPage. Out: DrawPage zeroed. Notes: leaves GC mode 0 and rotate 0 set.
ClearDrawPage:
    push ax
    push cx
    push dx
    push di
    push es
    mov ax, 0A000h
    mov es, ax
    mov di, word ptr ds:DrawPage
    mov dx, 3C4h
    mov ax, 0F02h
    out dx, ax
    mov dl, 0CEh
    mov ax, 5
    out dx, ax
    mov al, 3
    out dx, ax
    xor ax, ax
    mov cx, 0FA0h
    rep stosw
    pop es
    pop di
    pop dx
    pop cx
    pop ax
    ret

; Per-life reset (level start, level exit/warp before LevelRestart, checkpoint respawn).
; Clears 6BC4h..6C0Bh (48h bytes: FineScroll .. BossAnimLatch, including the frame counter
; SpritePassCounter, ShakeRows, ShakeMagnitude, RespawnState, EndSignal, LevelEndMode, EnemyTransformTimer,
; SnowWind, the fade flags and the boss velocities); copies the level's mutable block from the
; template at 9203h to 815Eh (10A5h bytes: entities, triggers, effect sources, secret cells, boss
; set-up); SubAnimKey = 0, PrevCameraCol = 55AAh, PopupRingHead = 4F76h; ResetRenderSlots;
; SetLevelPalette; FlakeTable (256 words from NextWindRandom); fireflies 6EA9h (50h words 55AAh);
; RestoreSceneryMap; debris records 7DE6h and level-5 projectiles 7DAFh to 0FFh; Energy = 3;
; Level9ScriptPtr = 0FFFFh; ScriptPointer = LevelScriptTable[CurrentLevel], ScriptFrameCounter = 0.
; In: CurrentLevel, the 9203h template, NextFreeSegment (scenery patch records). Registers kept.
; Notes: quirk: each flake word is (r2 << 8) | r2: the first random byte (DH) is unused, the
;   second is stored in both halves. Lives, score, item tallies, checkpoint and camera are not
;   touched here (EnterLevelView sets the camera).
;   quirk: the template restores the proximity-trigger cursors (+6) to the file value FFFFh,
;   discarding SavePristineTriggerRows' offsets (see UpdateProximityTriggers).
ResetLevelState:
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
    mov es, ax
    mov di, 6BC4h
    mov cx, 48h
    mov al, 0
    rep stosb
    mov si, 9203h
    mov di, 815Eh
    mov cx, 10A5h
    rep movsb
    mov byte ptr SubAnimKey, al
    mov word ptr PrevCameraCol, 55AAh
    mov word ptr PopupRingHead, 4F76h
    mov ax, 0FFFFh
    call ResetRenderSlots
    call SetLevelPalette
    mov di, 6CA9h
    mov cx, 100h
loc_527A:
    call NextWindRandom
    mov dh, al
    call NextWindRandom
    mov ah, al
    stosw
    loop loc_527A
    mov di, 6EA9h
    mov ax, 55AAh
    mov cx, 50h
    rep stosw
    call RestoreSceneryMap
    mov cx, 78h
    mov di, 7DE6h
    mov ax, 0FFFFh
    rep stosb
    mov cx, 37h
    mov di, 7DAFh
    rep stosb
    mov byte ptr Energy, 3
    mov word ptr Level9ScriptPtr, 0FFFFh
    mov bl, byte ptr CurrentLevel
    xor bh, bh
    shl bx, 1
    mov ax, word ptr [bx+LevelScriptTable]
    mov word ptr ScriptPointer, ax
    mov word ptr ScriptFrameCounter, 0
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

; Writes the patch records of the pristine bank at NextFreeSegment (SavePristineTriggerRows: the
; proximity-trigger rectangles) back into the level map. Each record: word dest (FFFFh ends the
; list), word rows (low byte) and width (high byte), then width * rows bytes, rows 100h apart.
; Called by ResetLevelState, so every level start and every respawn restores the rising blocks.
; In: LevelSegment, NextFreeSegment. Out: map bytes replaced. DS and ES restored.
RestoreSceneryMap:
    push es
    push ds
    mov es, word ptr LevelSegment
    mov ds, word ptr NextFreeSegment
    xor si, si
loc_52DE:
    mov di, word ptr [si]
    cmp di, -1
    je loc_52FB
    mov ax, word ptr [si+2]
    add si, 4
loc_52EB:
    mov cl, ah
    push di
    rep movsb
    pop di
    add di, 100h
    dec al
    jne loc_52EB
    jmp short loc_52DE
loc_52FB:
    pop ds
    pop es
    ret

; Cave passage: when LandingBlockTimer != 0 (crouched within the last frames), PlayerAltModeFlag
; = 0 (not flying) and the packed cell under the player (GetPlayerTile) equals +0 of one of the
; 20 records at 8367h (stride 7: +0 trigger cell, +2 camera col/row, +4 destination col/row, +6
; ScrollFollowGate value; unused = FFFFh), the first match teleports: velocities 0, player to the
; destination * 16, camera scrolled (no frame presented) to the target with CameraRightLimitCol
; 0ECh, ScrollFollowGate = +6, LandingBlockTimer = 0. Repeatable (records are not consumed).
; Level 5: LevelFlags &= 1, the level-5 sequence bytes A324h..A32Ch and 5570h..55D8h (FFh) set.
; Then redraws the scene, which runs UpdateTerrainEntities and UpdateObjects a second time.
; quirk: an unused record matches a player cell of row FFh, column FFh.
TryCaveTrigger:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    cmp byte ptr ds:LandingBlockTimer, 0
    je loc_5325
    cmp byte ptr ds:PlayerAltModeFlag, 0
    jne loc_5325
    call GetPlayerTile
    mov si, 8367h
    mov cx, 14h
loc_531C:
    cmp word ptr [si], dx
    je loc_5326
    add si, 7
    loop loc_531C
loc_5325:
    ret
loc_5326:
    mov word ptr PlayerVelX, 0
    mov word ptr PlayerVelY, 0
    call ClearStaggeredBlocks
    mov byte ptr FineScroll, 0
    push word ptr CameraRightLimitCol
    push si
    mov word ptr CameraRightLimitCol, 0ECh
    mov ax, word ptr [si+4]
    mov cl, 4
    mov dl, al
    xor dh, dh
    shl dx, cl
    mov word ptr PlayerX, dx
    mov dl, ah
    xor dh, dh
    shl dx, cl
    mov word ptr PlayerY, dx
    mov ax, word ptr [si+2]
loc_5361:
    cmp byte ptr CameraRow, ah
    je loc_5377
    jb loc_5370
    mov dl, 10h
    call ScrollViewUp
    jmp short loc_5361
loc_5370:
    mov dl, 10h
    call ScrollViewDown
    jmp short loc_5361
loc_5377:
    cmp byte ptr CameraCol, al
    je loc_5389
    jb loc_5384
    call ScrollViewLeft
    jmp short loc_5377
loc_5384:
    call ScrollViewRight
    jmp short loc_5377
loc_5389:
    pop si
    pop word ptr CameraRightLimitCol
    mov al, byte ptr [si+6]
    mov byte ptr ScrollFollowGate, al
    mov byte ptr LandingBlockTimer, 0
    cmp byte ptr ds:CurrentLevel, 5
    jne loc_53D7
    and byte ptr LevelFlags, 1
    mov byte ptr Level5HitRecoil, 0
    mov byte ptr Level5HitsLeft, 5
    mov byte ptr Level5Phase, 0
    mov byte ptr Level5PartCFrame, 0
    mov byte ptr Level5PartAPose, 1
    mov byte ptr Level5PartBPose, 0
    mov byte ptr Level5StepTimer, 6Eh
    mov byte ptr Level5StepsLeft, 8
    mov di, 5570h
    mov cx, 69h
    mov al, 0FFh
    rep stosb
loc_53D7:
    call RedrawOverlayTiles
    call CopyRingWindowToPage
    call UpdateTerrainEntities
    call BuildEffectDrawList
    call UpdateObjects
    call DrawSpriteObjects
    call DrawForegroundOverSprites
    call UpdateFireflies
    call UpdateWindAndFlakes
    call RevealLevelColumns
    ret

; Rising blocks: 15 records at 83F3h (stride 0Ah: +0 block top-left cell, +2 width, +3 height,
; +4 trigger cell / FFFEh rising / FFFFh idle, +6 bank cursor, +8 steps). An armed record
; fires when (player cell - trigger cell), unsigned, is 0..8 (same row, 0..8 columns right).
; While rising, ShakeMagnitude = 7 every frame; every 4th frame the block moves up one row and
; its vacated bottom row is filled with +2 bytes read at NextFreeSegment:[+6] (the offset wraps
; at 64 KiB), +6 -= width; after +8 steps the record is idle. One-shot per life (ResetLevelState
; re-arms it, RestoreSceneryMap restores the map).
; quirk: +6 is always the file value FFFFh here (ResetLevelState restores the template taken
; before SavePristineTriggerRows), so the fill is not the saved rows: step 1 reads bank offsets
; FFFFh, 0, 1.. (the first bank record's header), step k reads FFFFh-(k-1)*width.., i.e. memory
; 64 KiB above the bank: UNION.SQZ input-buffer residue in level 0Dh, memory the program never
; writes in level 8 (see docs/specification/proximity-trap-residue.md).
UpdateProximityTriggers:
    call GetPlayerTile
    mov si, 83F3h
    mov cx, 0Fh
loc_53FF:
    mov ax, word ptr [si+4]
    cmp ax, 0FFFFh
    je loc_5415
    cmp ax, 0FFFEh
    je loc_5427
    sub ax, dx
    neg ax
    cmp ax, 8
    jbe loc_541B
loc_5415:
    add si, 0Ah
    loop loc_53FF
    ret
loc_541B:
    mov word ptr [si+4], 0FFFEh
    mov byte ptr ds:[6BEAh], 7
    jmp short loc_5415
loc_5427:
    push cx
    push dx
    mov byte ptr ds:[6BEAh], 7
    test byte ptr ds:[6BD5h], 3
    jne loc_5495
    mov es, word ptr ds:[2DDAh]
    mov dl, byte ptr [si+2]
    mov dh, byte ptr [si+3]
    mov di, word ptr [si]
    mov bl, dl
    xor bh, bh
    sub di, 100h
loc_5449:
    mov ah, dl
loc_544B:
    mov al, byte ptr es:[di+100h]
    mov byte ptr es:[di], al
    call RedrawTileIfVisible
    inc di
    dec ah
    jne loc_544B
    sub di, bx
    add di, 100h
    dec dh
    jne loc_5449
    sub word ptr [si], 100h
    mov bx, word ptr [si+6]
    mov dh, dl
    mov bp, seg DATA
loc_5471:
    mov ds, word ptr ds:[2875h]
    mov al, byte ptr [bx]
    mov ds, bp
    mov byte ptr es:[di], al
    call RedrawTileIfVisible
    inc di
    inc bx
    dec dl
    jne loc_5471
    mov al, dh
    cbw
    sub word ptr [si+6], ax
    dec byte ptr [si+8]
    jne loc_5495
    mov word ptr [si+4], 0FFFFh
loc_5495:
    pop dx
    pop cx
    jmp near ptr loc_5415

; Packed cell under the player's feet: DH = (PlayerY sar 4) low byte (row), DL = (PlayerX sar 4)
; low byte (column). PlayerY is the sprite's bottom edge, so this is the ground cell.
; In: PlayerX, PlayerY. Out: DX. Clobbers: AX, CL.
GetPlayerTile:
    mov cl, 4
    mov ax, word ptr PlayerY
    sar ax, cl
    mov dh, al
    mov ax, word ptr PlayerX
    sar ax, cl
    mov dl, al
    ret

; Moves and draws the 20 firefly records at 6EA9h (8 bytes: +0 X and +2 Y in 1/8 px, +4/+5
; signed X/Y velocity bytes, +6 retarget timer, +7 flee counter in bits 0..2; X = 55AAh free).
; Per live record: timer -1; below 0 it retargets with StepRandomSeed, NextWindRandom,
;   NextWindRandom, StepRandomSeed: timer = (s & 7) + 3; steps x, y (scratch ds:6BC0/6BC1)
;   = m & 0Fh signed toward PlayerX and toward PlayerY - 32 (negated again while fleeing);
;   X vel = s & 1Fh with the x sign; Y vel = 2 when x = 0, else min(8|y| / |x|, 32) with the
;   y sign; on every 16th SpritePassCounter the flee counter drops. Then X += X vel (undone on
;   signed overflow) and Y += Y vel.
; Plot (OR) when (Y sar 3) - CameraRow*16 < 176 and (X sar 3) - CameraCol*16 < 320 (unsigned;
;   FineScroll and ShakeRows ignored): odd timer colour 15; even timer GC 01h = 1 keeps plane
;   0, giving background | 0Eh. GC 01h = 0 on return.
; Notes: positions are visual only; the RNG draws are shared with gameplay. Records are
;   created by SpawnFireflyAtPlayer (+6 stale) and set fleeing by pickup loc_885F.
UpdateFireflies:
    mov si, 6EA9h
    call SetCpuWriteMode
    mov dx, 3C4h
    mov ax, 0F02h
    out dx, ax
    mov dl, 0CEh
    mov ax, 1003h
    out dx, ax
loc_54BE:
    mov cl, 3
    mov ax, word ptr [si]
    cmp ax, 55AAh
    jne loc_54CA
    jmp near ptr loc_55E8
loc_54CA:
    dec byte ptr [si+6]
    js loc_54D2
    jmp near ptr loc_5573
loc_54D2:
    call StepRandomSeed
    and al, 7
    add al, 3
    mov byte ptr [si+6], al
    call NextWindRandom
    and al, 0Fh
    mov dx, word ptr [si]
    sar dx, cl
    cmp word ptr PlayerX, dx
    jge loc_54ED
    neg al
loc_54ED:
    test byte ptr [si+7], 7
    je loc_54F5
    neg al
loc_54F5:
    mov byte ptr WanderStepX, al
    call NextWindRandom
    and al, 0Fh
    mov dx, word ptr [si+2]
    sar dx, cl
    add dx, 20h
    cmp word ptr PlayerY, dx
    jge loc_550D
    neg al
loc_550D:
    test byte ptr [si+7], 7
    je loc_5515
    neg al
loc_5515:
    mov byte ptr WanderStepY, al
    call StepRandomSeed
    and al, 1Fh
    cmp byte ptr ds:WanderStepX, 0
    jge loc_5526
    neg al
loc_5526:
    mov byte ptr [si+4], al
    cmp byte ptr ds:WanderStepX, 0
    jne loc_5534
    mov al, 2
    jmp short loc_5550
loc_5534:
    mov bl, byte ptr WanderStepX
    test bl, bl
    jns loc_553E
    neg bl
loc_553E:
    mov al, byte ptr WanderStepY
    cbw
    test ax, ax
    jns loc_5548
    neg ax
loc_5548:
    shl ax, 1
    shl ax, 1
    shl ax, 1
    div bl
loc_5550:
    cmp al, 20h
    jb loc_5556
    mov al, 20h
loc_5556:
    cmp byte ptr ds:WanderStepY, 0
    jge loc_555F
    neg al
loc_555F:
    mov byte ptr [si+5], al
    test byte ptr SpritePassCounter, 0Fh
    jne loc_5573
    mov al, byte ptr [si+7]
    and al, 7
    je loc_5573
    dec byte ptr [si+7]
loc_5573:
    mov al, byte ptr [si+4]
    cbw
    add word ptr [si], ax
    jno loc_557D
    sub word ptr [si], ax
loc_557D:
    mov al, byte ptr [si+5]
    cbw
    add word ptr [si+2], ax
    test byte ptr [si+6], 1
    jne loc_5597
    mov dx, 3CEh
    mov ax, 0
    out dx, ax
    mov ax, 101h
    out dx, ax
    jmp short loc_559E
loc_5597:
    mov dx, 3CEh
    mov ax, 1
    out dx, ax
loc_559E:
    mov ax, 0A000h
    mov es, ax
    mov ax, word ptr [si+2]
    sar ax, cl
    mov dx, word ptr CameraRow
    shl dx, cl
    shl dx, 1
    sub ax, dx
    cmp ax, 0B0h
    jae loc_55E8
    mov ah, 28h
    mul ah
    mov di, ax
    mov ax, word ptr [si]
    sar ax, cl
    mov dx, word ptr CameraCol
    shl dx, cl
    shl dx, 1
    sub ax, dx
    cmp ax, 140h
    jae loc_55E8
    mov cx, ax
    and cl, 7
    shr ax, 1
    shr ax, 1
    shr ax, 1
    add di, ax
    add di, word ptr ds:DrawPage
    mov al, 80h
    shr al, cl
    xchg byte ptr es:[di], al
loc_55E8:
    add si, 8
    cmp si, 6F49h
    jae loc_55F4
    jmp near ptr loc_54BE
loc_55F4:
    mov dx, 3CEh
    mov ax, 1
    out dx, ax
    ret

; Clears render slots 1..115 (words 4F1Ch..5731h to zero), then marks all 116 slots from 4F0Ah
; free (+4 = FFFFh, +11h blink = 0) and sets PlayerX/PlayerY = LevelStartX/Y.
; In: LevelStartX/Y. AX is not read (callers pass FFFFh). Out: slot block; PlayerX/Y.
; Notes: slot 0 (4F0Ah) is outside the zero fill: only its +4 and +11h are reset.
ResetRenderSlots:
    push bx
    push di
    push si
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov di, 4F1Ch
    mov cx, 40Bh
    xor ax, ax
    rep stosw
    mov di, 4F0Ah
    mov cx, 74h
loc_5616:
    mov word ptr [di+4], 0FFFFh
    mov byte ptr [di+11h], 0
    add di, 12h
    loop loc_5616
    mov ax, word ptr LevelStartX
    mov word ptr PlayerX, ax
    mov ax, word ptr LevelStartY
    mov word ptr PlayerY, ax
    pop si
    pop di
    pop bx
    ret

; Camera follow with CameraFixedStep = 1: vertical steps are a fixed 10h and the forced
; down-scroll of LevelFlags bit 2 is not used. Then UpdateCameraScroll.
; Caller: MODULE2 (level view entry). In/Out: as UpdateCameraScroll.
UpdateCameraFixedStep:
    mov byte ptr cs:CameraFixedStep, 1
    call UpdateCameraScroll
    dec byte ptr cs:CameraFixedStep
    ret

; Camera follow with CameraFixedStep = 0 (table-driven vertical steps). Falls through into
; UpdateCameraScroll. Called once per frame from MainFrameLoop.
UpdateCameraFollow:
    mov byte ptr cs:CameraFixedStep, 0

; Camera follow body. Returns at once when ScrollFollowGate is nonzero. Otherwise calls
; UpdateHorizontalCamera (unless LevelFlags bit 1 is set) and UpdateVerticalCamera.
; In: ScrollFollowGate, LevelFlags. Out: CameraRow/Col, HScrollDir, VScrollActive.
UpdateCameraScroll:
    mov ax, seg DATA
    mov ds, ax
    cmp byte ptr ds:ScrollFollowGate, 0
    jne loc_5662
    test byte ptr LevelFlags, 2
    jne loc_565F
    call UpdateHorizontalCamera
loc_565F:
    call UpdateVerticalCamera
loc_5662:
    ret

; Vertical camera follow. Forced mode: CameraFixedStep = 0 and LevelFlags bit 2 -> one
; ScrollViewDown(1) and return. Otherwise VScrollActive = 0 when PlayerVelY = 0; dy =
; (PlayerY sar 4) - CameraRow; dead zone (signed): moving: dy >= 9 -> target 3, dy <= 2 ->
; target 8; still, LevelFlags bit 0 clear: >= 10 -> 9, <= 3 -> 8; bit 0 set: >= 8 -> 7,
; <= 5 -> 6. A trigger stores VScrollTargetRow and increments VScrollActive (a byte counter:
; wraps to 0 after 256 trigger frames, quirk).
; While active: PlayerY <= (CameraBandTopRow + 11)*16 (unsigned) and CameraBandTopRow <
; CameraRow - 1 forces up; target == dy stops (equality); target > dy scrolls up; else down,
; refused (stop) while PlayerY is in that band and CameraRow > CameraBandTopRow.
; Step: 10h when CameraFixedStep, else table[pixel distance between PlayerY - FineScroll and
; (CameraRow + target)*16]: VScrollStepTable when GridDirtyFlag = 0, else the table at
; VScrollDirtyStepPtr. The index has no bound (reads past, see VScrollStepTable). A failed
; scroll clears VScrollActive.
; In: PlayerY, PlayerVelY, CameraRow, FineScroll, LevelFlags, CameraBandTopRow, GridDirtyFlag.
; Out: CameraRow/FineScroll via ScrollViewUp/Down, VScrollActive, VScrollTargetRow.
UpdateVerticalCamera:
    mov ax, seg DATA
    mov ds, ax
    cmp byte ptr cs:CameraFixedStep, 0
    jne loc_567D
    test byte ptr LevelFlags, 4
    je loc_567D
    mov dl, 1
    call ScrollViewDown
    ret
loc_567D:
    cmp word ptr ds:PlayerVelY, 0
    jne loc_5689
    mov byte ptr VScrollActive, 0
loc_5689:
    mov dx, word ptr PlayerY
    mov cl, 4
    sar dx, cl
    sub dx, word ptr CameraRow
    cmp word ptr ds:PlayerVelY, 0
    je loc_56AE
    mov ax, 3
    cmp dx, 9
    jge loc_56D9
    mov ax, 8
    cmp dx, 2
    jg loc_56E0
    jmp short loc_56D9
loc_56AE:
    test byte ptr LevelFlags, 1
    jne loc_56C2
    mov ax, 9
    cmp dx, 0Ah
    jge loc_56D9
    mov ax, 8
    jmp short loc_56D4
loc_56C2:
    mov ax, 7
    cmp dx, 8
    jge loc_56D9
    mov ax, 6
    cmp dx, 5
    jg loc_56E0
    jmp short loc_56D9
loc_56D4:
    cmp dx, 3
    jg loc_56E0
loc_56D9:
    mov word ptr VScrollTargetRow, ax
    inc byte ptr VScrollActive
loc_56E0:
    cmp byte ptr ds:VScrollActive, 0
    jne loc_56EA
    jmp near ptr loc_57A7
loc_56EA:
    mov ax, word ptr CameraBandTopRow
    add ax, 0Bh
    shl ax, cl
    cmp word ptr PlayerY, ax
    ja loc_5703
    mov bx, word ptr CameraRow
    dec bx
    cmp word ptr CameraBandTopRow, bx
    jl loc_576A
loc_5703:
    cmp byte ptr ds:VScrollActive, 0
    jne loc_570D
    jmp near ptr loc_57A7
loc_570D:
    cmp word ptr VScrollTargetRow, dx
    jne loc_5716
    jmp near ptr loc_57A2
loc_5716:
    jg loc_576A
    mov ax, word ptr CameraBandTopRow
    mov dx, ax
    add dx, 0Bh
    shl dx, cl
    cmp word ptr PlayerY, dx
    ja loc_572E
    cmp word ptr CameraRow, ax
    ja loc_57A2
loc_572E:
    mov dl, 10h
    cmp byte ptr cs:CameraFixedStep, 0
    jne loc_5763
    mov ax, word ptr PlayerY
    sub al, byte ptr FineScroll
    sbb ah, 0
    mov dx, word ptr CameraRow
    add dx, word ptr VScrollTargetRow
    shl dx, cl
    sub ax, dx
    mov bx, ax
    cmp byte ptr ds:GridDirtyFlag, 0
    jne loc_575D
    mov dl, byte ptr [bx+VScrollStepTable]
    jmp short loc_5763
loc_575D:
    add bx, word ptr VScrollDirtyStepPtr
    mov dl, byte ptr [bx]
loc_5763:
    call ScrollViewDown
    jb loc_57A2
    jmp short loc_57A7
loc_576A:
    mov dl, 10h
    cmp byte ptr cs:CameraFixedStep, 0
    jne loc_579D
    mov ax, word ptr PlayerY
    sub al, byte ptr FineScroll
    sbb ah, 0
    mov bx, word ptr CameraRow
    add bx, word ptr VScrollTargetRow
    shl bx, cl
    sub bx, ax
    cmp byte ptr ds:GridDirtyFlag, 0
    jne loc_5797
    mov dl, byte ptr [bx+VScrollStepTable]
    jmp short loc_579D
loc_5797:
    add bx, word ptr VScrollDirtyStepPtr
    mov dl, byte ptr [bx]
loc_579D:
    call ScrollViewUp
    jae loc_57A7
loc_57A2:
    mov byte ptr VScrollActive, 0
loc_57A7:
    ret

; Horizontal camera follow, whole tiles. dx = (PlayerX sar 4) - CameraCol. When dx < 14h
; (unsigned: a negative dx counts as outside), PlayerOnPlatform = 0 and PlayerVelX = 0:
; HScrollDir = 0. HScrollDir 0 only starts (no scroll this frame): moving right (VelX > 0, or
; VelX = 0 and dx >= 0Ah): dir 1 when dx >= 10h; else dir 2 when dx <= 4. Dir 1: stop when
; dx <= 5, else ScrollViewRight; dir 2: stop when dx >= 0Fh, else ScrollViewLeft; a failed
; scroll stops (HScrollDir = 0).
; In: PlayerX, CameraCol, PlayerVelX (sign from PlayerVelXHigh bit 7), PlayerOnPlatform,
;   HScrollDir. Out: CameraCol via ScrollViewLeft/Right; HScrollDir.
UpdateHorizontalCamera:
    mov ax, seg DATA
    mov ds, ax
    mov dx, word ptr PlayerX
    mov cl, 4
    sar dx, cl
    sub dx, word ptr CameraCol
    cmp dx, 14h
    jae loc_57CC
    cmp byte ptr ds:PlayerOnPlatform, 0
    jne loc_57CC
    cmp word ptr ds:PlayerVelX, 0
    je loc_57F0
loc_57CC:
    cmp byte ptr ds:HScrollDir, 0
    je loc_57F6
    cmp byte ptr ds:HScrollDir, 1
    je loc_57E6
    cmp dx, 0Fh
    jge loc_57F0
    call ScrollViewLeft
    jae loc_581D
    jmp short loc_57F0
loc_57E6:
    cmp dx, 5
    jle loc_57F0
    call ScrollViewRight
    jae loc_581D
loc_57F0:
    mov byte ptr HScrollDir, 0
    ret
loc_57F6:
    cmp word ptr ds:PlayerVelX, 0
    je loc_5806
    test byte ptr PlayerVelXHigh, 80h
    je loc_5813
    jmp short loc_580B
loc_5806:
    cmp dx, 0Ah
    jge loc_5813
loc_580B:
    mov al, 2
    cmp dx, 4
    jle loc_581A
    ret
loc_5813:
    mov al, 1
    cmp dx, 10h
    jl loc_581D
loc_581A:
    mov byte ptr HScrollDir, al
loc_581D:
    ret

; Ticks the player trail ring of 5 records (stride 12h, 4F76h..4FBEh), walking backwards from
; PopupRingHead. Each record's frame (frame word & 1FFFh) advances by 1 and its Y drops by 1
; per frame; at frame 3Ah the record is freed (FFFFh). The flag bits 13..15 are dropped.
; In: PopupRingHead, ring records. Out: ring records.
; Notes: the empty test is dead (after `and ah,1Fh` the word is never FFFFh): an empty record
;   becomes 2000h, compares >= 3Ah and is rewritten FFFFh, but its Y is still decremented.
UpdatePopupRing:
    mov si, word ptr PopupRingHead
    mov cx, 5
loc_5825:
    mov ax, word ptr [si+4]
    and ah, 1Fh
    cmp ax, 0FFFFh
    je loc_583F
    inc ax
    dec word ptr [si+2]
    cmp ax, 3Ah
    jb loc_583C
    mov ax, 0FFFFh
loc_583C:
    mov word ptr [si+4], ax
loc_583F:
    mov bx, si
    sub si, 12h
    cmp si, 4F76h
    jae loc_584D
    mov si, 4FBEh
loc_584D:
    loop loc_5825
    ret

; Per-frame player update, called once per gameplay frame from MainFrameLoop (after
; UpdateTerrainEntities, before ProcessPlayerContacts).
; In: input bytes 27E8h..27EDh (fire, look, up, down, right, left), KeyDownF1 (F1),
;   KeyDownF2 (ds:2830h), player record ds:4F1Ch, CX (leftover, read by the attack tail).
; Out: player record and globals; overlay slot 0. Preserves all registers, DS and ES.
; Order: PlayerSprite = FFFFh; F1 with RespawnState 0: TriggerPlayerRespawn, RespawnState-- and
;   return (restart this frame); F2: EndSignal = 1 and return (the wait loop after it is dead:
;   it spins only while the key is up); credits gate; pause; PollInputState; facing (R alone
;   +1, L alone -1); index = R<<4|L<<3|U<<2|D<<1|F (0 while AttackRecoveryTimer); state =
;   InputAnimTable[index], 8 while PlayerHurtTimer >= 16h (unsigned); PlayerOverlayBlink =
;   PlayerHurtTimer; handler StateHandlers[state] or AltStateHandlers (alt mode; entry 8 reads
;   'LE' = 454Ch, a bare ret). Alt-mode flight (PlayerAirFlags bit 0 after `and 1`) runs the
;   pitch/lift block INSTEAD of the handler. Then X' = PlayerX + (VelX sar 4), committed only if
;   8 <= X' < 0FF8h and X' < (CameraRightLimitCol+20)*16 (signed; VelX is kept when refused);
;   PlayerY += VelY sar 4; UpdatePlayerCollision; UpdatePlayerRenderSlot; saturating -1 of
;   ChargeLevel, AttackRecoveryTimer, ShakeMagnitude, UnusedCountdown, RespawnState,
;   LandingBlockTimer, BonusFlashTimer, EnemyTransformTimer.
; Units: positions whole pixels, velocities 1/16 px per frame, floor (sar) on every integrate.
UpdatePlayer:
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
    mov word ptr PlayerSprite, 0FFFFh
    cmp byte ptr ds:RespawnState, 0
    jne loc_587C
    cmp byte ptr ds:KeyDownF1, 0
    je loc_587C
    call TriggerPlayerRespawn
    dec byte ptr RespawnState
    jmp near ptr loc_5A8C
loc_587C:
    cmp byte ptr ds:KeyDownF2, 0
    je loc_5892
    mov byte ptr EndSignal, 1
loc_5888:
    cmp byte ptr ds:KeyDownF2, 0
    je loc_5888
    jmp near ptr loc_5A8C
loc_5892:
    call TryShowCredits
    jb loc_589A
    call DrawStatusBarBackground
loc_589A:
    mov es, word ptr LevelSegment
    mov si, 4F1Ch
    call WaitWhilePaused
    call PollInputState
    mov dl, byte ptr InputLeft
    or dl, byte ptr InputRight
    mov byte ptr HorizontalInputHeld, dl
    mov dl, byte ptr InputUp
    or dl, byte ptr InputDown
    mov byte ptr VerticalInputHeld, dl
    cmp byte ptr ds:InputRight, 0
    je loc_58E2
    cmp byte ptr ds:InputLeft, 0
    jne loc_58FC
    cmp word ptr ds:PlayerFacing, 1
    je loc_58FC
    mov word ptr PlayerFacing, 1
    mov word ptr StateFrameCounter, 0
    jmp short loc_58FC
loc_58E2:
    cmp byte ptr ds:InputLeft, 0
    je loc_58FC
    cmp word ptr ds:PlayerFacing, -1
    je loc_58FC
    mov word ptr PlayerFacing, 0FFFFh
    mov word ptr StateFrameCounter, 0
loc_58FC:
    xor ah, ah
    mov al, byte ptr InputRight
    shr al, 1
    rcl ah, 1
    mov al, byte ptr InputLeft
    shr al, 1
    rcl ah, 1
    mov al, byte ptr InputUp
    shr al, 1
    rcl ah, 1
    mov al, byte ptr InputDown
    shr al, 1
    rcl ah, 1
    mov al, byte ptr InputFire
    shr al, 1
    rcl ah, 1
    cmp byte ptr ds:AttackRecoveryTimer, 0
    je loc_592A
    xor ah, ah
loc_592A:
    mov bl, ah
    xor bh, bh
    mov al, byte ptr [bx+InputAnimTable]
    mov dl, byte ptr PlayerHurtTimer
    mov byte ptr PlayerOverlayBlink, dl
    cmp dl, 16h
    jb loc_5941
    mov al, 8
loc_5941:
    cmp byte ptr CurrentAnimId, al
    je loc_5952
    mov word ptr StateFrameCounter, 0
    mov byte ptr SubAnimKey, 0
loc_5952:
    add word ptr StateFrameCounter, 1
    sbb word ptr StateFrameCounter, 0
    mov bl, al
    shl bx, 1
    cmp byte ptr ds:PlayerAltModeFlag, 0
    jne loc_596A
    jmp near ptr loc_5A0B
loc_596A:
    add bx, 40h
    and byte ptr PlayerAirFlags, 1
    jne loc_5977
    jmp near ptr loc_59FE
loc_5977:
    cmp byte ptr ds:InputUp, 0
    je loc_59B1
    cmp byte ptr ds:AltMomentumStep, 6
    jne loc_5993
    cmp word ptr ds:PlayerVelY, 10h
    jle loc_5997
    or byte ptr PlayerAirFlags, 2
    jmp short loc_5997
loc_5993:
    inc byte ptr AltMomentumStep
loc_5997:
    cmp byte ptr ds:MomentumCounter, 0
    je loc_59B1
    dec byte ptr MomentumCounter
    cmp byte ptr ds:AltMomentumStep, 4
    jb loc_5A0F
    mov word ptr PlayerVelY, 0FFC0h
    jmp short loc_5A0F
loc_59B1:
    cmp byte ptr ds:InputDown, 0
    jne loc_59C4
    sub byte ptr MomentumCounter, 1
    adc byte ptr MomentumCounter, 0
    jmp short loc_5A0F
loc_59C4:
    cmp byte ptr ds:AltMomentumStep, 0
    je loc_59CF
    dec byte ptr AltMomentumStep
loc_59CF:
    or byte ptr PlayerAirFlags, 2
    cmp byte ptr ds:AltMomentumStep, 1
    ja loc_5A0F
    push ax
    mov ax, word ptr PlayerVelX
    sar ax, 1
    sar ax, 1
    sar ax, 1
    sar ax, 1
    jns loc_59EB
    neg ax
loc_59EB:
    mov dl, al
    mov ah, 5
    mul ah
    cmp byte ptr MomentumCounter, al
    jae loc_59FB
    add byte ptr MomentumCounter, dl
loc_59FB:
    pop ax
    jmp short loc_5A0F
loc_59FE:
    cmp word ptr ds:PlayerVelY, 0A0h
    jle loc_5A0B
    mov byte ptr PlayerAirFlags, 1
loc_5A0B:
    call word ptr [bx+StateHandlers]
loc_5A0F:
    mov ax, word ptr PlayerVelX
    mov cl, 4
    sar ax, cl
    mov dx, word ptr PlayerX
    add ax, dx
    mov dx, word ptr CameraRightLimitCol
    add dx, 14h
    shl dx, cl
    cmp dx, ax
    jle loc_5A36
    cmp ax, 8
    jl loc_5A36
    cmp ax, 0FF8h
    jge loc_5A36
    mov word ptr PlayerX, ax
loc_5A36:
    mov ax, word ptr PlayerVelY
    mov cl, 4
    sar ax, cl
    add word ptr PlayerY, ax
    call UpdatePlayerCollision
    call UpdatePlayerRenderSlot
    mov dx, 1
    sub byte ptr ChargeLevel, dl
    adc byte ptr ChargeLevel, dh
    sub byte ptr AttackRecoveryTimer, dl
    adc byte ptr AttackRecoveryTimer, dh
    sub byte ptr ShakeMagnitude, dl
    adc byte ptr ShakeMagnitude, dh
    sub byte ptr UnusedCountdown, dl
    adc byte ptr UnusedCountdown, dh
    sub byte ptr RespawnState, dl
    adc byte ptr RespawnState, dh
    sub byte ptr LandingBlockTimer, dl
    adc byte ptr LandingBlockTimer, dh
    sub byte ptr BonusFlashTimer, dl
    adc byte ptr BonusFlashTimer, dh
    sub word ptr EnemyTransformTimer, 1
    adc word ptr EnemyTransformTimer, 0
loc_5A8C:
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

; Ground and tile collision after the X and Y integrate.
; In: PlayerX, PlayerY, PlayerVelX/Y, FrameHeights[player frame], camera, MapRows, LevelFlags.
; Out: PlayerY, PlayerVelY, PlayerX (handlers), AirborneFlag, FallCounter; may trigger a death.
; Notes: foot cell = (PlayerX sar 4) + (((PlayerY sar 4) - 1) << 8); UpdatePlayerTileContact gets
;   it without the edge term. Out of range = |row - CameraRow| > 11 or |col - CameraCol| > 20
;   (abs, unsigned), or LevelFlags bit 2 and PlayerY < CameraRow*16, or PlayerY >= 0 and
;   PlayerY > (MapRows+1)*16: level 0Eh sets EndSignal = FFh (ending), others call
;   TriggerPlayerRespawn; the pass continues. Airborne tail only for AirborneFlag == 1: on a
;   platform FinishPlayerLanding, else ApplyAirMotionAnim and FallCounter++ while VelY > 0; any
;   other value clears FallCounter. Side scan (PlayerY > 0): cell (PlayerX + edge) sar 4 in the
;   foot row (edge +9 / -9 / 0 by the sign of VelX) to DispatchSideTileHandler, then one row up
;   per 16 of DH to DispatchSideTileClass24 until the row underflows.
;   Quirk (stale DH): DH is loaded with the frame height, but UpdatePlayerTileContact does not
;   preserve DX: its corner push-out and CeilingTileHeadBump's push branch leave DH = 00h (no
;   upper cell scanned) or FFh (15 cells); changes deaths next to side class 2 (levels 3, 7, 8).
UpdatePlayerCollision:
    push ax
    push cx
    push dx
    mov si, 4F1Ch
    mov ax, word ptr PlayerY
    mov cl, 4
    sar ax, cl
    dec ax
    xchg ah, al
    mov bx, word ptr PlayerFrameWord
    and bh, 1Fh
    shl bx, 1
    mov dh, byte ptr [bx+FrameHeights]
    mov bx, 9
    cmp word ptr ds:PlayerVelX, 0
    jg loc_5AC3
    jl loc_5AC1
    xor bx, bx
loc_5AC1:
    neg bx
loc_5AC3:
    push ax
    push bx
    mov bx, word ptr PlayerX
    sar bx, cl
    add bx, ax
    mov ax, word ptr PlayerY
    sar ax, cl
    sub ax, word ptr CameraRow
    jns loc_5ADA
    neg ax
loc_5ADA:
    cmp ax, 0Bh
    ja loc_5B18
    mov ax, word ptr PlayerX
    sar ax, cl
    sub ax, word ptr CameraCol
    jns loc_5AEC
    neg ax
loc_5AEC:
    cmp ax, 14h
    ja loc_5B18
    test byte ptr LevelFlags, 4
    je loc_5B03
    mov ax, word ptr CameraRow
    shl ax, cl
    cmp word ptr PlayerY, ax
    jl loc_5B18
loc_5B03:
    cmp word ptr ds:PlayerY, 0
    jl loc_5B29
    mov al, byte ptr MapRows
    xor ah, ah
    inc ax
    shl ax, cl
    cmp word ptr PlayerY, ax
    jle loc_5B29
loc_5B18:
    cmp byte ptr ds:CurrentLevel, 0Eh
    jne loc_5B26
    mov byte ptr EndSignal, 0FFh
    jmp short loc_5B29
loc_5B26:
    call TriggerPlayerRespawn
loc_5B29:
    mov byte ptr AirborneFlag, 0
    call UpdatePlayerTileContact
    cmp byte ptr ds:AirborneFlag, 1
    jne loc_5B54
    cmp byte ptr ds:PlayerOnPlatform, 0
    je loc_5B44
    call FinishPlayerLanding
    jmp short loc_5B54
loc_5B44:
    call ApplyAirMotionAnim
    cmp word ptr ds:PlayerVelY, 0
    jle loc_5B59
    inc byte ptr FallCounter
    jmp short loc_5B59
loc_5B54:
    mov byte ptr FallCounter, 0
loc_5B59:
    pop bx
    pop ax
    cmp word ptr ds:PlayerY, 0
    jle loc_5B7D
    add bx, word ptr PlayerX
    sar bx, cl
    add bx, ax
    call DispatchSideTileHandler
    jmp short loc_5B72
loc_5B6F:
    call DispatchSideTileClass24
loc_5B72:
    sub bx, 100h
    jb loc_5B7D
    sub dh, 10h
    ja loc_5B6F
loc_5B7D:
    pop dx
    pop cx
    pop ax
    ret

; Tile interaction for the foot cell: bridge dip, ground handler, head handler, corner push-out.
; In: BX = foot cell, ES = LevelSegment, DH = frame height (passed through), PlayerY, PlayerVelY.
; Out: map bytes (bridge dip), AirborneFlag, PlayerY/VelY/X via the handlers; DX not preserved.
; Notes: PlayerY <= -1: ApplyAirMotionAnim, AirborneFlag = FFh, return. Ground tile = map byte at
;   cell+100h, tile 0 when that row >= MapRows (unsigned). Bridge dip (BridgeDipTile, 55AAh =
;   none): leaving a dipped cell walks its id back down while the lower id has TileFlagsTable
;   20h; a new ground tile with 20h is stepped up by one id. Changed cells go to
;   RefreshChangedTile. Then GroundTileHandlers[GroundTypeTable[tile]] with DI = ground cell.
;   Head (cell-100h, only when PlayerVelY <= 0): CeilingTileHandlers[TileFlagsTable & 0Fh].
;   Push-out: foot cell side class bit 0 and PlayerY > 0: PlayerX += 2d toward the first free
;   (side class 0) neighbour in the foot row, d = -1 when VelX > 0 else +1, then the other side.
;   DX out: the push-out leaves DX = +-1 or +-2 (DH 00h/FFh), consumed by the caller's scan.
UpdatePlayerTileContact:
    push ax
    push bx
    push bp
    cmp word ptr ds:PlayerY, -1
    jg loc_5B96
    call ApplyAirMotionAnim
    mov byte ptr AirborneFlag, 0FFh
    jmp near ptr loc_5C77
loc_5B96:
    push bx
    lea di, [bx+100h]
    mov ax, di
    cmp byte ptr MapRows, ah
    mov al, byte ptr es:[di]
    ja loc_5BA8
    xor al, al
loc_5BA8:
    mov bx, 7F5Eh
    xlat
    xor ah, ah
    mov bx, ax
    shl bx, 1
    cmp word ptr ds:BridgeDipTile, di
    je loc_5C04
    push ax
    push bx
    push di
    cmp word ptr ds:BridgeDipTile, 55AAh
    je loc_5BE8
    push di
    mov di, word ptr ds:BridgeDipTile
    mov bl, byte ptr es:[di]
    xor bh, bh
loc_5BCD:
    dec bx
    test byte ptr [bx-7FA2h], 20h
    jne loc_5BDE
    mov word ptr BridgeDipTile, 55AAh
    pop di
    jmp short loc_5BE8
loc_5BDE:
    mov al, bl
    mov byte ptr es:[di], al
    call RefreshChangedTile
    jmp short loc_5BCD
loc_5BE8:
    mov bl, byte ptr es:[di]
    xor bh, bh
    test byte ptr [bx-7FA2h], 20h
    je loc_5C01
    mov word ptr ds:BridgeDipTile, di
    inc bx
    mov al, bl
    mov byte ptr es:[di], al
    call RefreshChangedTile
loc_5C01:
    pop di
    pop bx
    pop ax
loc_5C04:
    call word ptr [bx+GroundTileHandlers]
    pop bx
    sub bx, 100h
    jb loc_5C77
    cmp word ptr ds:PlayerVelY, 0
    jg loc_5C77
    mov di, bx
    mov ah, byte ptr es:[bx]
    mov al, byte ptr es:[bx+100h]
    mov bx, 7E5Eh
    xlat
    xchg ah, al
    mov bx, 805Eh
    xlat
    and al, 0Fh
    mov bl, al
    xor bh, bh
    shl bx, 1
    push ax
    call word ptr [bx+CeilingTileHandlers]
    pop ax
    and ah, 1
    je loc_5C77
    cmp word ptr ds:PlayerY, 0
    jle loc_5C77
    mov dx, 0FFFFh
    mov bx, 7E5Eh
    cmp word ptr ds:PlayerVelX, 0
    jg loc_5C53
    neg dx
loc_5C53:
    push di
    add di, dx
    mov al, byte ptr es:[di+100h]
    xlat
    or al, al
    je loc_5C70
    neg dx
    add di, dx
    add di, dx
    mov al, byte ptr es:[di+100h]
    xlat
    or al, al
    jne loc_5C76
loc_5C70:
    shl dx, 1
    add word ptr PlayerX, dx
loc_5C76:
    pop di
loc_5C77:
    pop bp
    pop bx
    pop ax
    ret

; Refreshes a changed tile: class >= 1 marks the grid dirty and forces a full redraw
; (GridDirtyFlag = 1, PrevCameraCol = 55AAh). Class 0 redraws the tile directly.
; In: DI = map cell, BX = new tile id (indexes TileClassTable).
; Out: GridDirtyFlag / PrevCameraCol, or the screen through RedrawTileIfVisible.
RefreshChangedTile:
    cmp byte ptr [bx+TileClassTable], 1
    jb loc_5C8E
    mov byte ptr GridDirtyFlag, 1
    mov word ptr PrevCameraCol, 55AAh
    ret
loc_5C8E:
    call RedrawTileIfVisible
    ret

; Calls SideTileHandlers[2*class] for the tile at ES:BX, where class = byte at ds:7E5Eh indexed
; by the tile id (xlat). Used for the foot cell of the column scan.
; In: BX = map cell, ES = LevelSegment. Out: none (handler effects only).
; Notes: entries 0 (wall impact), 1 (horizontal block), 2 (trigger). SideTileHandlers + 6 is
;   GroundTileHandlers, so class 3 calls GroundTileSnapOrFall, class 4 calls GroundTileLand,
;   and classes 5..8 call the slope and release handlers (aliasing).
DispatchSideTileHandler:
    push bx
    push dx
    push di
    mov di, bx
    mov al, byte ptr es:[bx]
    mov bx, 7E5Eh
    xlat
    xor ah, ah
    mov bx, ax
    shl bx, 1
    call word ptr [bx+SideTileHandlers]
    pop di
    pop dx
    pop bx
    ret

; Column-scan variant of DispatchSideTileHandler. Calls the side handler only for classes 2 and
; 4; other classes do nothing. Class 4 reaches GroundTileLand through the alias above.
; In: BX = map cell, ES = LevelSegment. Out: none.
DispatchSideTileClass24:
    push bx
    push dx
    push di
    mov di, bx
    mov al, byte ptr es:[bx]
    mov bx, 7E5Eh
    xlat
    cmp al, 4
    je loc_5CC0
    cmp al, 2
    jne loc_5CCA
loc_5CC0:
    xor ah, ah
    mov bx, ax
    shl bx, 1
    call word ptr [bx+SideTileHandlers]
loc_5CCA:
    pop di
    pop dx
    pop bx
    ret

; State 8 (hurt), forced while PlayerHurtTimer >= 16h. ApplyWindDrift, ApplyPlayerFriction, anim
; 8 (frame 21h). In: BX = 10h. Quirk: AL is the low byte of the new PlayerVelX (left by the
; friction), so CurrentAnimId takes that value. No AttackAnimLock check. In alt mode this state
; is not called: AltStateHandlers[8] is the text 'LE' (454Ch, a bare ret).
UpdatePlayerStateHurt:
    call ApplyWindDrift
    call ApplyPlayerFriction
    call SetPlayerAnim
    call AdvancePlayerAnim
    ret

; State 0 (idle). Also reached by tail jump from the jump state (refused jump, BX = 4) and the
; crawl state (|VelX| > 20h, BX = 8). AttackAnimLock set: ContinueAttackAnim instead.
; In: BX = dispatch index (2*state). Out: anim/frame, PlayerVelX, camera pan, PlayerActionTicks,
;   StrokeCounter = 0, CurrentAnimId = 0 (except the airborne return).
; Notes: wind and friction first. Airborne (not PlayerOnPlatform and PlayerVelY != 0): a second
;   ApplyWindDrift when JumpFrame > 4, then return (frame left to ApplyAirMotionAnim).
;   |VelX| >= 8 moving the way the body faces (frame bit 15 = VelX sign): skid anim 12h and dust
;   every 4th frame; otherwise, or |VelX| 1..7: static first frame of AnimSeqPtrTable[BX].
;   VelX 0: PlayerActionTicks >= 1Eh and no look request: out-of-breath anim 10h, ticks -= 3.
;   Look request = InputLook (ds:27E9h; keypad 5, joystick button 2) or L and R both held: off a
;   platform, look anim 13h and, unless LevelFlags bit 1 or ScrollFollowGate, one camera step
;   toward the facing side (right while (PlayerX sar 4) - CameraCol > 2, left while < 11h,
;   unsigned). Else the idle table at ds:79E0 keyed by SlowTickCount (ds:27F0h) & 1FFh (18.2 Hz):
;   [10h,60h), [80h,B0h), [100h,200h) give glance anim 11h, other values the standing frame;
;   the 4th pair starts with the code word 6272h, larger than any key, which ends the search.
UpdatePlayerStateIdle:
    cmp byte ptr ds:AttackAnimLock, 0
    je loc_5CE5
    jmp near ptr ContinueAttackAnim
loc_5CE5:
    push ax
    push bx
    push dx
    mov byte ptr StrokeCounter, 0
    call ApplyWindDrift
    call ApplyPlayerFriction
    cmp byte ptr ds:PlayerOnPlatform, 0
    jne loc_5D0E
    cmp word ptr ds:PlayerVelY, 0
    je loc_5D0E
    cmp byte ptr ds:JumpFrame, 4
    jbe loc_5D0B
    call ApplyWindDrift
loc_5D0B:
    jmp near ptr loc_5E0D
loc_5D0E:
    mov ax, word ptr PlayerVelX
    or ax, ax
    jns loc_5D17
    neg ax
loc_5D17:
    cmp ax, 8
    jb loc_5D42
    mov al, byte ptr PlayerFrameHigh
    mov ah, byte ptr PlayerVelXHigh
    rol al, 1
    rol ah, 1
    and ax, 101h
    cmp al, ah
    je loc_5D31
    jmp near ptr loc_5DED
loc_5D31:
    mov bx, 24h
    mov al, 12h
    call SetPlayerAnimLocked
    call AdvancePlayerAnim
    call MaybeEmitPlayerTrail
    jmp near ptr loc_5E08
loc_5D42:
    or ax, ax
    je loc_5D49
    jmp near ptr loc_5DED
loc_5D49:
    cmp byte ptr ds:PlayerActionTicks, 1Eh
    jb loc_5D73
    cmp byte ptr ds:InputLook, 0
    jne loc_5D83
    mov al, byte ptr InputRight
    and al, byte ptr InputLeft
    jne loc_5D83
    sub byte ptr PlayerActionTicks, 3
    mov bx, 20h
    mov al, 10h
    call SetPlayerAnimLocked
    call AdvancePlayerAnim
    jmp near ptr loc_5E08
loc_5D73:
    mov al, byte ptr InputRight
    and al, byte ptr InputLeft
    jne loc_5D83
    cmp byte ptr ds:InputLook, 0
    je loc_5DC9
loc_5D83:
    cmp byte ptr ds:PlayerOnPlatform, 0
    jne loc_5DC9
    mov bx, 26h
    mov al, 13h
    call SetPlayerAnimLocked
    call AdvancePlayerAnim
    test byte ptr LevelFlags, 2
    jne loc_5E08
    cmp byte ptr ds:ScrollFollowGate, 0
    jne loc_5E08
    mov ax, word ptr PlayerX
    mov cl, 4
    sar ax, cl
    sub ax, word ptr CameraCol
    test byte ptr PlayerFrameHigh, 80h
    jne loc_5DBF
    cmp ax, 2
    jbe loc_5E08
    call ScrollViewRight
    jmp short loc_5E08
loc_5DBF:
    cmp ax, 11h
    jae loc_5E08
    call ScrollViewLeft
    jmp short loc_5E08
loc_5DC9:
    mov si, 79E0h
    mov ax, word ptr SlowTickCount
    and ax, 1FFh
loc_5DD2:
    cmp ax, word ptr [si]
    jb loc_5DED
    cmp ax, word ptr [si+2]
    jb loc_5DE0
    add si, 4
    jmp short loc_5DD2
loc_5DE0:
    mov bx, 22h
    mov al, 11h
    call SetPlayerAnimLocked
    call AdvancePlayerAnim
    jmp short loc_5E08
loc_5DED:
    mov bx, word ptr [bx+AnimSeqPtrTable]
    mov word ptr PlayerAnimPtr, bx
    mov ax, word ptr [bx]
    mov dh, byte ptr PlayerFacing
    and dh, 80h
    or ah, dh
    mov word ptr PlayerFrameWord, ax
    mov byte ptr SubAnimKey, 0
loc_5E08:
    mov byte ptr CurrentAnimId, 0
loc_5E0D:
    pop dx
    pop bx
    pop ax
    ret

; Emits a trail record on every fourth frame (SpritePassCounter low two bits zero).
; In: none. Out: EmitPlayerTrail when the test passes, else nothing.
MaybeEmitPlayerTrail:
    test byte ptr SpritePassCounter, 3
    jne loc_5E40

; Writes one trail record at the player position and advances PopupRingHead.
; In: PlayerX, PlayerY. Out: record at [PopupRingHead] = X, Y, 35h; PopupRingHead moves.
; Notes: ring of 5 slots 4F76h, 4F88h, 4F9Ah, 4FACh, 4FBEh (stride 12h, descending). A step
;   below 4F76h wraps to 4FBEh.
EmitPlayerTrail:
    push ax
    push bx
    mov bx, word ptr PopupRingHead
    mov ax, word ptr PlayerX
    mov word ptr [bx], ax
    mov ax, word ptr PlayerY
    mov word ptr [bx+2], ax
    mov word ptr [bx+4], 35h
    sub bx, 12h
    cmp bx, 4F76h
    jae loc_5E3A
    mov bx, 4FBEh
loc_5E3A:
    mov word ptr PopupRingHead, bx
    pop bx
    pop ax
loc_5E40:
    ret

; As EmitPlayerTrail, with the position from the caller.
; In: AX = X (pixels), DX = Y (pixels). Out: record at PopupRingHead, which then advances.
EmitPlayerTrailAt:
    push bx
    mov bx, word ptr PopupRingHead
    mov word ptr [bx], ax
    mov word ptr [bx+2], dx
    mov word ptr [bx+4], 35h
    sub bx, 12h
    cmp bx, 4F76h
    jae loc_5E5C
    mov bx, 4FBEh
loc_5E5C:
    mov word ptr PopupRingHead, bx
    pop bx
    ret

; State 4 (crawl, charge). Entered when Down is held with L or R.
; In: BX = 8. AL is not an input: SetPlayerAnim gets the low byte of |PlayerVelX| before the
;   acceleration (ApplyPlayerAcceleration keeps AX), so CurrentAnimId is 0, 10h, 20h... (quirk:
;   the script restarts while the speed changes; 20h at full crawl speed, see UpdateCameraShake).
; Out: PlayerVelX, PlayerActionTicks = 0, LandingBlockTimer = 4, ChargeLevel, anim.
; Notes: |PlayerVelX| > 20h (unsigned) tail-jumps to UpdatePlayerStateIdle; otherwise it
;   accelerates with limit 20h. IncrementChargeLevel runs first in both cases.
UpdatePlayerStateCharge:
    cmp byte ptr ds:AttackAnimLock, 0
    je loc_5E6C
    jmp near ptr ContinueAttackAnim
loc_5E6C:
    mov byte ptr PlayerActionTicks, 0
    mov byte ptr LandingBlockTimer, 4
    call IncrementChargeLevel
    mov ax, word ptr PlayerVelX
    or ax, ax
    jns loc_5E82
    neg ax
loc_5E82:
    mov bp, 20h
    cmp ax, bp
    jbe loc_5E8C
    jmp near ptr UpdatePlayerStateIdle
loc_5E8C:
    call ApplyPlayerAcceleration
    call SetPlayerAnim
    call AdvancePlayerAnim
    ret

; State 5 (crouch, charge). Entered when Down is held alone.
; In: AL = 5, BX = 0Ah. Out: StrokeCounter = 0, LandingBlockTimer = 4, anim, PlayerVelX, ChargeLevel.
; Notes: sets the anim, advances it, applies symmetric friction, then IncrementChargeLevel.
UpdatePlayerStateCrouch:
    cmp byte ptr ds:AttackAnimLock, 0
    je loc_5EA0
    jmp near ptr ContinueAttackAnim
loc_5EA0:
    mov byte ptr StrokeCounter, 0
    mov byte ptr LandingBlockTimer, 4
    call SetPlayerAnim
    call AdvancePlayerAnim
    call ApplyPlayerFriction
    call IncrementChargeLevel
    ret

; Adds 2 to ChargeLevel while it is <= 30h (unsigned compare), so it reaches at most 32h.
; In: ChargeLevel. Out: ChargeLevel.
; Notes: any nonzero ChargeLevel multiplies PlayerAttackPower by 4 in UpdatePlayerStateAttack.
IncrementChargeLevel:
    cmp byte ptr ds:ChargeLevel, 30h
    ja loc_5EC3
    add byte ptr ChargeLevel, 2
loc_5EC3:
    ret

; State 1 (run). Entered when L or R is held alone.
; In: AL = 1, BX = 2. Out: PlayerVelX, PlayerActionTicks (saturating), anim, StrokeCounter.
; Notes: accelerates to +/-50h (ApplyPlayerAcceleration), applies ApplyWindDrift, sets the anim
;   and advances it. In alt mode with |PlayerVelX| >= 40h it counts StrokeCounter and emits a
;   trail record when the count reaches 17h. PlayerActionTicks saturates at FFh.
UpdatePlayerStateRun:
    cmp byte ptr ds:AttackAnimLock, 0
    je loc_5ECE
    jmp near ptr ContinueAttackAnim
loc_5ECE:
    push ax
    mov ax, word ptr PlayerVelX
    or ax, ax
    jns loc_5ED8
    neg ax
loc_5ED8:
    cmp ax, 40h
    jl loc_5EF8
    cmp byte ptr ds:PlayerAltModeFlag, 0
    je loc_5EF8
    add byte ptr StrokeCounter, 1
    sbb byte ptr StrokeCounter, 0
    cmp byte ptr ds:StrokeCounter, 17h
    jne loc_5EF8
    call EmitPlayerTrail
loc_5EF8:
    pop ax
    add byte ptr PlayerActionTicks, 1
    sbb byte ptr PlayerActionTicks, 0
    mov bp, 50h
    call ApplyPlayerAcceleration
    call ApplyWindDrift
    call SetPlayerAnim
    call AdvancePlayerAnim
    ret

; Alt-mode state 2. Bounce, or the jump body of UpdatePlayerStateJump.
; In: AL = 2, BX = 44h (alt dispatch). Out: PlayerAirFlags, MomentumCounter, PlayerY, StrokeCounter.
; Notes: when StrokeCounter >= 18h: PlayerAirFlags = 1, MomentumCounter = 18h, PlayerY -= 3,
;   StrokeCounter = 0, then ApplyWindDrift twice. Otherwise it runs the jump body (loc_5F41).
UpdatePlayerAltStateBounce:
    cmp byte ptr ds:[6BC8h], 18h
    jb loc_5F41
    mov byte ptr ds:[6BC7h], 1
    mov byte ptr ds:[6BC6h], 18h
    sub word ptr ds:[4F1Eh], 3
    mov byte ptr ds:[6BC8h], 0
    jmp short loc_5F8C

; State 2 (jump). Adds the jump arc to PlayerVelY, then drives PlayerVelX.
; In: AL = 2, BX = 4 (ground dispatch). Out: PlayerVelY, PlayerVelX, anim 2, JumpFrame.
; Notes: refused when JumpCooldown != 0 (tail-jumps to UpdatePlayerStateIdle).
;   JumpFrame (unsigned byte, incremented every frame, no saturation) indexes JumpArcVelTable.
;   For JumpFrame < 9 the arc value (-65, -51, -35, -20, -10, -5, -2, -1, 0) is added to
;   PlayerVelY (halved in alt mode). From frame 9 on, ApplyPlayerGravity runs with cap 0C0h.
;   Horizontal: if PlayerVelX >= 30h (UNSIGNED compare) friction runs, else ApplyPlayerAcceleration
;   with 30h. Quirk: left-moving (negative) velocities are >= 30h unsigned, so left motion takes
;   the friction branch and never accelerates here. Ends with two ApplyWindDrift calls.
;   JumpCooldown is set to 6 by ApplyAirMotionAnim and decremented by FinishPlayerLanding.
UpdatePlayerStateJump:
    cmp byte ptr ds:AttackAnimLock, 0
    jne ContinueAttackAnim
    cmp byte ptr ds:JumpCooldown, 0
    je loc_5F41
    jmp near ptr UpdatePlayerStateIdle
loc_5F41:
    mov byte ptr PlayerOnPlatform, 0
    mov bl, byte ptr JumpFrame
    xor bh, bh
    inc byte ptr JumpFrame
    cmp bl, 9
    jae loc_5F6A
    shl bx, 1
    mov ax, word ptr [bx+JumpArcVelTable]
    cmp byte ptr ds:PlayerAltModeFlag, 0
    je loc_5F64
    sar ax, 1
loc_5F64:
    add word ptr PlayerVelY, ax
    jmp short loc_5F70
loc_5F6A:
    mov bp, 0C0h
    call ApplyPlayerGravity
loc_5F70:
    mov bp, 30h
    cmp word ptr PlayerVelX, bp
    jb loc_5F7E
    call ApplyPlayerFriction
    jmp short loc_5F81
loc_5F7E:
    call ApplyPlayerAcceleration
loc_5F81:
    mov bx, 4
    mov al, 2
    call SetPlayerAnim
    call AdvancePlayerAnim
loc_5F8C:
    call ApplyWindDrift
    call ApplyWindDrift
    ret
; Attack-lock entry (AttackAnimLock != 0): AL = CurrentAnimId, then falls into the body of
; UpdatePlayerStateAttack (render path only).
; In: CurrentAnimId. Out: as UpdatePlayerStateAttack.
ContinueAttackAnim:
    mov al, byte ptr CurrentAnimId

; States 3, 6, 7 (attack); ContinueAttackAnim enters with AL = CurrentAnimId while the lock is on.
; In: AL = anim key, BX = 2*state, CX = caller's leftover (see the tail).
; Out: anim, PlayerVelX (friction), PlayerAttackPower, AttackAnimLock, on release:
;   AttackRecoveryTimer, sound, PlayerVelY hop, projectile; overlay slot 0 (RenderSlots,
;   PlayerRenderY, PlayerSprite).
; Notes: power = WeaponPower[w] (x4 while ChargeLevel != 0). AttackAnimLock = 40h unless the frame
;   just advanced has script flag 40h (the release frame). Lock frames only display the overlay:
;   row of WeaponOverlayTable[w] whose key = body frame; X = PlayerX + (VelX sar 4) - dx,
;   Y = PlayerY + (VelY sar 4) - dy (mirrored: + dx). Release: recovery, sound (w0 5, w1 0,
;   else 0Ah), hop unless PlayerOnPlatform (anim 6: none, 3: -20h, else -30h and dust), then a
;   projectile (WeaponFlags bit 0 and a free slot): kind, script, VelX (negated facing left),
;   VelY; position = previous frame's RenderSlots/PlayerRenderY + velocity sar 4 (stale origin).
;   Slot 0 is the melee hitbox, tested next frame by UpdateFollowerSlots.
;   Quirk (tail registers): on the projectile and FallCounter paths PlayerSprite = FFFFh, but
;   RenderSlots/PlayerRenderY are still written from leftover CX/BX/SI ([BX+SI+6]); hidden.
;   PlayerWeaponType 0..3 is set by the pickups 0Dh, 0B6h, 2Ch and 0E0h (loc_87AE..loc_87D8).
UpdatePlayerStateAttack:
    call SetPlayerAnim
    call AdvancePlayerAnim
    call ApplyPlayerFriction
    add byte ptr PlayerActionTicks, 1
    sbb byte ptr PlayerActionTicks, 0
    mov al, 5
    mul byte ptr PlayerWeaponType
    mov bx, ax
    mov al, byte ptr [bx+WeaponPower]
    cmp byte ptr ds:ChargeLevel, 0
    je loc_5FC0
    shl al, 1
    shl al, 1
loc_5FC0:
    mov byte ptr PlayerAttackPower, al
    mov al, byte ptr FrameFlagsRaw
    and al, 40h
    xor al, 40h
    mov byte ptr AttackAnimLock, al
    je loc_5FD2
    jmp near ptr loc_6081
loc_5FD2:
    mov al, byte ptr [bx+WeaponRecoveryTime]
    mov byte ptr AttackRecoveryTimer, al
    mov dx, 5
    mov al, byte ptr PlayerWeaponType
    or al, al
    je loc_5FEB
    mov dl, 0
    cmp al, 1
    je loc_5FEB
    mov dl, 0Ah
loc_5FEB:
    call StartSoundEffect
    xor dx, dx
    mov al, byte ptr CurrentAnimId
    cmp al, 6
    je loc_6004
    mov dx, 0FFE0h
    cmp al, 3
    je loc_6004
    mov dx, 0FFD0h
    call MaybeEmitPlayerTrail
loc_6004:
    cmp byte ptr ds:PlayerOnPlatform, 0
    jne loc_600F
    add word ptr PlayerVelY, dx
loc_600F:
    mov al, byte ptr [bx+WeaponFlags]
    shr al, 1
    jae loc_6075
    call FindFreeProjectileSlot
    jb loc_6075
    and al, 3
    mov byte ptr [si+8], al
    mov bx, word ptr [bx+WeaponOverlayTable]
loc_6025:
    inc bx
    inc bx
    cmp word ptr [bx], 55AAh
    jne loc_6025
    add bx, 6
    mov word ptr [si+0Ch], bx
    mov ax, word ptr [bx]
    mov cx, word ptr [bx-4]
    mov bx, word ptr [bx-2]
    mov word ptr [si+0Eh], bx
    mov dh, byte ptr PlayerFacing
    and dh, 80h
    je loc_604B
    or ah, dh
    neg cx
loc_604B:
    mov word ptr [si+4], ax
    mov word ptr [si+6], cx
    mov ax, word ptr RenderSlots
    sar cx, 1
    sar cx, 1
    sar cx, 1
    sar cx, 1
    add ax, cx
    mov word ptr [si], ax
    mov ax, word ptr PlayerRenderY
    sar bx, 1
    sar bx, 1
    sar bx, 1
    sar bx, 1
    add ax, bx
    mov word ptr [si+2], ax
    mov ax, 0FFFFh
    jmp short loc_60AE
loc_6075:
    cmp byte ptr ds:FallCounter, 0
    je loc_6081
    mov ax, 0FFFFh
    jmp short loc_60AE
loc_6081:
    mov si, word ptr [bx+WeaponOverlayTable]
    mov ax, word ptr PlayerFrameWord
    mov dh, ah
    and ah, 1Fh
    mov bx, 0FFF8h
loc_6090:
    add bx, 8
    mov cx, word ptr [bx+si]
    cmp cx, 55AAh
    je loc_60DE
    cmp cx, ax
    jne loc_6090
    mov ax, word ptr [bx+si+2]
    mov cx, word ptr [bx+si+4]
    and dh, 80h
    je loc_60AE
    or ah, dh
    neg cx
loc_60AE:
    mov word ptr PlayerSprite, ax
    mov ax, word ptr PlayerX
    mov dx, word ptr PlayerVelX
    sar dx, 1
    sar dx, 1
    sar dx, 1
    sar dx, 1
    add ax, dx
    sub ax, cx
    mov word ptr RenderSlots, ax
    mov ax, word ptr PlayerY
    mov dx, word ptr PlayerVelY
    sar dx, 1
    sar dx, 1
    sar dx, 1
    sar dx, 1
    add ax, dx
    sub ax, word ptr [bx+si+6]
    mov word ptr PlayerRenderY, ax
loc_60DE:
    ret

; Ticks the 16 score-popup slots at 5450h (stride 12h; SpawnDebrisElement fills them).
; In: none. Out: slot Y (+2), lifetime (+0Ch), free flags (frame word +4 = FFFFh).
; Notes: each tick Y -= 1 (the popup rises) and lifetime -= 1. The slot is freed only when the
;   lifetime reaches exactly 0 (equality test; a lifetime at or below 0 runs 65536 frames).
TickDebrisSlots:
    mov si, 5450h
    mov cx, 10h
loc_60E5:
    cmp word ptr [si+4], -1
    je loc_60F8
    dec word ptr [si+2]
    dec word ptr [si+0Ch]
    jne loc_60F8
    mov word ptr [si+4], 0FFFFh
loc_60F8:
    add si, 12h
    loop loc_60E5
    ret

; Updates the 32 burst/particle slots at 50A8h (stride 12h): lifetime, motion, tile bounce, frames.
; In: none (loads ES = LevelSegment). Out: slot position, velocities, frame word, blink +11h.
; Notes: lifetime +0Ch is decremented first: > 0 runs the physics; = 0 sets the blink countdown
;   +11h = 0Fh; < 0 frees the slot once +11h is 0. DrawSpriteObjects decrements +11h every frame
;   (saturating) and shows a blinking sprite every 4th frame, so an expired particle stands still
;   and blinks for 15 frames, then disappears. Frames 136h, 134h, 12Ch, 132h clamp the lifetime
;   to 32h and skip the tile tests; 0E5h skips them.
;   Physics: X += VelX sar 4; X < 0 (signed) clamps X to 0 and negates VelX; X >= 1000h
;   (unsigned) negates VelX. Y += VelY sar 4 (old VelY); VelY + 9 is stored while it stays
;   below 100h (signed). Cell = (X>>4, Y>>4) low bytes. Moving down (VelY sar 4 > 0) onto a
;   GroundTypeTable class != 0: VelY = (-VelY) sar 1 and VelX moves 8 toward zero, becoming 0
;   when its high byte changes (quirk: also when |VelX| crosses a multiple of 100h). Otherwise
;   a SideTileClassTable class != 0 in the cell above negates VelX and steps X by it.
;   Frames 46h..49h cycle on even SpritePassCounter while VelX != 0 (the wrap to 46h drops the
;   high flag bits).
UpdateBurstParticles:
    mov si, 50A8h
    mov bp, 20h
    mov cl, 4
    mov es, word ptr LevelSegment
loc_610A:
    cmp word ptr [si+4], -1
    je loc_6136
    dec word ptr [si+0Ch]
    jg loc_6139
    je loc_6124
    cmp byte ptr [si+11h], 0
    jne loc_6136
    mov word ptr [si+4], 0FFFFh
    jmp short loc_6136
loc_6124:
    mov byte ptr [si+11h], 0Fh
    jmp near ptr loc_6206
loc_612B:
    cmp word ptr [si+0Ch], 32h
    jbe loc_6136
    mov word ptr [si+0Ch], 32h
loc_6136:
    jmp near ptr loc_6206
loc_6139:
    mov ax, word ptr [si+6]
    sar ax, cl
    add word ptr [si], ax
    jns loc_6149
    mov word ptr [si], 0
    neg word ptr [si+6]
loc_6149:
    cmp word ptr [si], 1000h
    jb loc_6152
    neg word ptr [si+6]
loc_6152:
    mov ax, word ptr [si+0Eh]
    mov dx, ax
    sar ax, cl
    add word ptr [si+2], ax
    add dx, 9
    cmp dx, 100h
    jge loc_6168
    mov word ptr [si+0Eh], dx
loc_6168:
    mov dx, word ptr [si+4]
    and dh, 1Fh
    cmp dx, 136h
    je loc_612B
    cmp dx, 134h
    je loc_612B
    cmp dx, 0E5h
    je loc_6136
    cmp dx, 12Ch
    je loc_612B
    cmp dx, 132h
    je loc_612B
    mov dx, word ptr [si]
    sar dx, cl
    mov bl, dl
    mov dx, word ptr [si+2]
    sar dx, cl
    mov bh, dl
    or ax, ax
    jle loc_61CC
    mov al, byte ptr es:[bx]
    mov bx, 7F5Eh
    xlat
    or al, al
    je loc_61E3
    neg word ptr [si+0Eh]
    sar word ptr [si+0Eh], 1
    xor dx, dx
    mov ax, word ptr [si+6]
    mov dx, 8
    or ax, ax
    jns loc_61BC
    neg dx
loc_61BC:
    sub ax, dx
    mov dx, ax
    xor dh, byte ptr [si+7]
    je loc_61C7
    xor ax, ax
loc_61C7:
    mov word ptr [si+6], ax
    jmp short loc_61E3
loc_61CC:
    mov al, byte ptr es:[bx-100h]
    mov bx, 7E5Eh
    xlat
    or al, al
    je loc_61E3
    neg word ptr [si+6]
    mov ax, word ptr [si+6]
    sar ax, cl
    add word ptr [si], ax
loc_61E3:
    test byte ptr SpritePassCounter, 1
    jne loc_6206
    cmp word ptr [si+6], 0
    je loc_6206
    mov ax, word ptr [si+4]
    mov dx, ax
    inc dx
    and ah, 1Fh
    cmp ax, 49h
    jb loc_6203
    ja loc_6206
    mov dx, 46h
loc_6203:
    mov word ptr [si+4], dx
loc_6206:
    add si, 12h
    dec bp
    je loc_620F
    jmp near ptr loc_610A
loc_620F:
    ret

; Updates the four projectile slots at 4F2Eh (render slots 2..5, stride 12h).
; In: none (ES unused). Out: slot positions, frame words, VelY (kind handler).
; Notes: a slot whose frame word is FFFFh is skipped. Bit 5 of +5 (2000h, set by DrawSpriteObjects
;   when the sprite was drawn) clear frees the slot: a projectile lives until it leaves the
;   screen or hits (UpdateFollowerSlots, CheckBossHits). Otherwise X += VelX sar 4, Y += VelY sar
;   4, the frame script advances (negative word = relative jump), mirror = sign of VelX, and
;   ProjectileKindHandlers[kind] runs. No terrain collision. kind = (WeaponFlags >> 1) & 3: the
;   shipped weapons use 0 and 1; entries 2 and 3 are data words (0022h, 003Ah), not handlers.
UpdatePlayerProjectiles:
    mov si, 4F2Eh
    mov cx, 4
loc_6216:
    cmp word ptr [si+4], -1
    je loc_626C
    test byte ptr [si+5], 20h
    jne loc_6229
    mov word ptr [si+4], 0FFFFh
    jmp short loc_626C
loc_6229:
    mov ax, word ptr [si+6]
    sar ax, 1
    sar ax, 1
    sar ax, 1
    sar ax, 1
    add word ptr [si], ax
    mov ax, word ptr [si+0Eh]
    sar ax, 1
    sar ax, 1
    sar ax, 1
    sar ax, 1
    add word ptr [si+2], ax
    mov bx, word ptr [si+0Ch]
    mov ax, word ptr [bx]
    or ax, ax
    jns loc_6251
    add bx, ax
    mov ax, word ptr [bx]
loc_6251:
    inc bx
    inc bx
    mov word ptr [si+0Ch], bx
    mov bl, byte ptr [si+7]
    and bl, 80h
    or ah, bl
    mov word ptr [si+4], ax
    mov bl, byte ptr [si+8]
    xor bh, bh
    shl bx, 1
    call word ptr [bx+ProjectileKindHandlers]
loc_626C:
    add si, 12h
    loop loc_6216
    ret

; Projectile kind 0 per-frame step: VelY (+0Eh) += 20h.
; In: SI = slot. Out: slot+0Eh. Clobbers: none.
ApplyProjectileHeavy:
    add word ptr [si+0Eh], 20h
    ret

; Projectile kind 1 per-frame step: VelY (+0Eh) -= 10h.
; In: SI = slot. Out: slot+0Eh. Clobbers: none.
ApplyProjectileLight:
    sub word ptr [si+0Eh], 10h
    ret

; Finds a free projectile slot (frame word FFFFh) among the four slots at 4F2Eh.
; Out: CF = 0 and SI = slot when one is free; CF = 1 when none is free.
; Clobbers: SI, CX (AX preserved).
FindFreeProjectileSlot:
    push cx
    mov si, 4F2Eh
    mov cx, 4
loc_6283:
    cmp word ptr [si+4], -1
    je loc_6291
    add si, 12h
    loop loc_6283
    pop cx
    stc
    ret
loc_6291:
    pop cx
    clc
    ret

; The pause (P, KeyDownP = KeyDownTable[19h]). Called by UpdatePlayer once per gameplay frame,
; after TryShowCredits and before PollInputState. Returns at once when P is up. Otherwise waits
; for its release, the next press and that release (busy loops, no timeout): one press pauses,
; the next press resumes, on its release.
; During the pause only interrupts run: the timer tick counts, music and sound (SB IRQ), the
; keyboard (F3 toggles sound, ESC quits). The screen is not redrawn. The frame resumes where it
; stopped (the routines before UpdatePlayer have run); WaitSoundTicks then finds more than 3 ticks
; elapsed (a late frame; no catch-up). In demo playback the P bytes set LastScanCode, so the
; following PollInputState ends the demo.
WaitWhilePaused:
    cmp byte ptr ds:KeyDownP, 0
    je loc_62B0
loc_629B:
    cmp byte ptr ds:KeyDownP, 0
    jne loc_629B
loc_62A2:
    cmp byte ptr ds:KeyDownP, 0
    je loc_62A2
loc_62A9:
    cmp byte ptr ds:KeyDownP, 0
    jne loc_62A9
loc_62B0:
    ret

; PlayerVelX += (PlayerFacing * 16) sar MotionShift when HorizontalInputHeld != 0, then clamps to
; +/-BP (signed compares; the clamp also applies without input).
; In: BP = positive limit (1/16 px per frame). Out: PlayerVelX. Preserves AX (callers use it).
; Notes: the step is 16, 8, 4 or 2 (1, 1/2, 1/4, 1/8 px per frame per frame) for MotionShift
;   0..3; PlayerFacing 0 (after a reset) gives no step. sar of a negative step floors.
ApplyPlayerAcceleration:
    push ax
    push cx
    push dx
    push bp
    xor ax, ax
    xor dx, dx
    cmp byte ptr ds:HorizontalInputHeld, 0
    je loc_62CB
    mov ax, word ptr PlayerFacing
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
loc_62CB:
    mov cl, byte ptr MotionShift
    sar ax, cl
    mov dx, word ptr PlayerVelX
    add dx, ax
    cmp dx, bp
    jge loc_62E3
    neg bp
    cmp dx, bp
    jle loc_62E3
    mov bp, dx
loc_62E3:
    mov word ptr PlayerVelX, bp
    pop bp
    pop dx
    pop cx
    pop ax
    ret

; PlayerVelX -= (SnowWind >> 3), then floors PlayerVelX at -60h (signed compare).
; In: SnowWind (word, set by the weather code). Out: PlayerVelX.
; Notes: SnowWind is shifted with SHR (unsigned). The only clamp is the lower bound (-60h).
ApplyWindDrift:
    push ax
    mov ax, word ptr SnowWind
    shr ax, 1
    shr ax, 1
    shr ax, 1
    sub word ptr PlayerVelX, ax
    cmp word ptr ds:PlayerVelX, -60h
    jge loc_6307
    mov word ptr PlayerVelX, 0FFA0h
loc_6307:
    pop ax
    ret

; PlayerVelY = min(PlayerVelY + g, BP), signed. g = 10h; when PlayerAirFlags == 1 exactly (alt-mode
; glide) g = 4 and the cap is BP sar 3 (0C0h -> 18h). A dive (PlayerAirFlags 3) uses gravity 10h.
; In: BP = cap. Out: PlayerVelY. Notes: a PlayerVelY above the cap is reduced to the cap.
ApplyPlayerGravity:
    push ax
    push cx
    push dx
    mov dx, word ptr PlayerVelY
    mov ax, 10h
    cmp byte ptr ds:PlayerAirFlags, 1
    jne loc_6323
    mov ax, 4
    sar bp, 1
    sar bp, 1
    sar bp, 1
loc_6323:
    add dx, ax
    cmp dx, bp
    jge loc_632B
    mov bp, dx
loc_632B:
    mov word ptr PlayerVelY, bp
    pop dx
    pop cx
    pop ax
    ret

; Moves |PlayerVelX| toward zero by 0Ch >> MotionShift, floored at 0, sign kept.
; In: MotionShift. Out: PlayerVelX.
ApplyPlayerFriction:
    push cx
    push dx
    xor ch, ch
    mov ax, word ptr PlayerVelX
    or ax, ax
    jns loc_6342
    neg ax
    inc ch
loc_6342:
    mov cl, byte ptr MotionShift
    mov dx, 0Ch
    shr dx, cl
    sub ax, dx
    jae loc_6351
    xor ax, ax
loc_6351:
    or ch, ch
    je loc_6357
    neg ax
loc_6357:
    mov word ptr PlayerVelX, ax
    pop dx
    pop cx
    ret

; Keyed by SubAnimKey. When AL equals SubAnimKey, BX = PlayerAnimPtr (no change). Otherwise
; SubAnimKey = AL, PlayerAnimPtr = AnimSeqPtrTable[BX], BX = PlayerAnimPtr.
; In: AL = key, BX = 2*anim. Out: BX = PlayerAnimPtr, SubAnimKey, PlayerAnimPtr.
SetPlayerAnimLocked:
    cmp byte ptr SubAnimKey, al
    je loc_636F
    mov byte ptr SubAnimKey, al
    mov bx, word ptr [bx+AnimSeqPtrTable]
    mov word ptr PlayerAnimPtr, bx
    ret
loc_636F:
    mov bx, word ptr PlayerAnimPtr
    ret

; Keyed by CurrentAnimId, with the same logic as SetPlayerAnimLocked.
; In: AL = anim id, BX = 2*anim. Out: BX = PlayerAnimPtr, CurrentAnimId, PlayerAnimPtr.
SetPlayerAnim:
    cmp byte ptr CurrentAnimId, al
    je loc_6386
    mov byte ptr CurrentAnimId, al
    mov bx, word ptr [bx+AnimSeqPtrTable]
    mov word ptr PlayerAnimPtr, bx
    ret
loc_6386:
    mov bx, word ptr PlayerAnimPtr
    ret

; Steps the animation script at BX. A negative word is a relative byte jump (one jump; the
; target word is used as a frame even if negative). FrameFlagsRaw keeps the whole high byte
; (bit 6 = attack-frame flag); PlayerFrameWord = (word & 1FFFh) | facing (PlayerFacing bit 7
; as bit 15), which clears the player's drawn and flash bits. PlayerAnimPtr = next word.
; In: BX = script pointer. Out: PlayerFrameWord, FrameFlagsRaw, PlayerAnimPtr.
AdvancePlayerAnim:
    push ax
    push bx
    push dx
    mov ax, word ptr [bx]
    or ax, ax
    jns loc_6398
    add bx, ax
    mov ax, word ptr [bx]
loc_6398:
    mov byte ptr FrameFlagsRaw, ah
    and ah, 1Fh
    mov dh, byte ptr PlayerFacing
    and dh, 80h
    or ah, dh
    mov word ptr PlayerFrameWord, ax
    inc bx
    inc bx
    mov word ptr PlayerAnimPtr, bx
    pop dx
    pop bx
    pop ax
    ret

; Air step, run every frame in the falling and jumping paths: ApplyPlayerAcceleration(50h), then
; ApplyPlayerGravity(cap 0C0h). Then the animation: alt mode uses frame 2Dh (PlayerVelY < 0) or
; 2Eh. Otherwise, while PlayerVelY > 0, JumpCooldown = 6 and, when AttackAnimLock is clear, frame
; 0Ch, or 0Dh when FallCounter >= 12.
; In: PlayerVelX, PlayerVelY, FallCounter, AttackAnimLock. Out: PlayerVelX, PlayerVelY,
;   JumpCooldown, PlayerFrameWord.
ApplyAirMotionAnim:
    push ax
    push bp
    mov bp, 50h
    call ApplyPlayerAcceleration
    mov bp, 0C0h
    call ApplyPlayerGravity
    cmp byte ptr ds:PlayerAltModeFlag, 0
    je loc_63D6
    mov al, 2Dh
    cmp word ptr ds:PlayerVelY, 0
    jl loc_63F4
    inc ax
    jmp short loc_63F4
loc_63D6:
    cmp word ptr ds:PlayerVelY, 0
    jle loc_63FE
    mov byte ptr JumpCooldown, 6
    cmp byte ptr ds:AttackAnimLock, 0
    jne loc_63FE
    mov al, 0Ch
    cmp byte ptr ds:FallCounter, 0Ch
    jb loc_63F4
    inc al
loc_63F4:
    mov ah, byte ptr PlayerFacing
    and ah, 80h
    mov word ptr PlayerFrameWord, ax
loc_63FE:
    pop bp
    pop ax
    ret

; Sets bit 0 of AirborneFlag (the player is in the air this frame).
; In: none. Out: AirborneFlag.
SetPlayerAirborne:
    or byte ptr AirborneFlag, 1
    ret

; Wall block: PlayerX -= PlayerVelX sar 4 (undoes the step), then PlayerVelX = 0.
; In: PlayerVelX. Out: PlayerX, PlayerVelX.
BlockPlayerHorizontal:
    push ax
    mov ax, word ptr PlayerVelX
    sar ax, 1
    sar ax, 1
    sar ax, 1
    sar ax, 1
    sub word ptr PlayerX, ax
    mov word ptr PlayerVelX, 0
    pop ax
    ret

; Lands the player on the foot tile: snaps PlayerY to the row top (low nibble cleared), adds
; the slope offset of the foot tile or of the tile above, and applies the landing impact.
; In: PlayerY, PlayerVelY, PlayerAirFlags, ES = LevelSegment, DI = foot cell.
; Out: PlayerY, PlayerVelY, PlayerAirFlags = 0, FallCounter, LastLandY, ShakeMagnitude,
;   PlayerFrameWord (land frame 0Ch), MotionShift = 0.
; Notes: PlayerVelY < 0 -> SetPlayerAirborne and return. Soft landing (FinishPlayerLanding with
;   PlayerVelY = 0) when FallCounter <= 4, or when PlayerY - LastLandY < 20h, or PlayerVelY < 50h
;   (signed). Otherwise: LastLandY = PlayerY. FallCounter >= 14h and PlayerVelY > 0A0h set
;   ShakeMagnitude = 8. FallCounter <= 0Ah is a soft landing. Otherwise the bounce:
;   PlayerVelY = -20h unless LevelFlags bit 0 is set, the land frame is set, FallCounter = 0.
;   Quirk: the bounce path does not reach FinishPlayerLanding, so AirborneFlag and JumpFrame are
;   not updated by it.
LandPlayerOnGround:
    mov byte ptr MotionShift, 0
    cmp word ptr ds:PlayerVelY, 0
    jge loc_642D
    jmp short SetPlayerAirborne
loc_642D:
    mov byte ptr PlayerAirFlags, 0
    and byte ptr PlayerY, 0F0h
    mov bl, byte ptr es:[di]
    xor bh, bh
    mov al, byte ptr [bx-71E3h]
    cbw
    or ax, ax
    je loc_645E
    call SlopeHeightOffset
    mov bx, word ptr PlayerVelY
    sar bx, 1
    sar bx, 1
    sar bx, 1
    sar bx, 1
    jle loc_6478
    cmp ax, bx
    jl loc_6478
    mov ax, bx
    jmp short loc_6478
loc_645E:
    mov bl, byte ptr es:[di-100h]
    xor bh, bh
    mov al, byte ptr [bx-71E3h]
    or al, al
    je loc_647C
    call SlopeHeightOffset
    cmp ax, 10h
    jge loc_647C
    sub ax, 10h
loc_6478:
    add word ptr PlayerY, ax
loc_647C:
    cmp byte ptr ds:FallCounter, 4
    jbe loc_64D9
    call EmitPlayerTrail
    mov ax, word ptr PlayerY
    sub ax, word ptr LastLandY
    cmp ax, 20h
    jl loc_64D9
    cmp word ptr ds:PlayerVelY, 50h
    jl loc_64D9
    mov ax, word ptr PlayerY
    mov word ptr LastLandY, ax
    cmp byte ptr ds:FallCounter, 14h
    jb loc_64B3
    cmp word ptr ds:PlayerVelY, 0A0h
    jle loc_64B3
    mov byte ptr ShakeMagnitude, 8
loc_64B3:
    cmp byte ptr ds:FallCounter, 0Ah
    jbe loc_64D9
    test byte ptr LevelFlags, 1
    jne loc_64C7
    mov word ptr PlayerVelY, 0FFE0h
loc_64C7:
    mov ax, word ptr PlayerFrameWord
    and ax, 0E000h
    or ax, 0Ch
    mov word ptr PlayerFrameWord, ax
    mov byte ptr FallCounter, 0
    ret
loc_64D9:
    mov word ptr PlayerVelY, 0

; Landing tail (soft landing): JumpCooldown (sat dec), JumpFrame = 0, AirborneFlag = 2,
; LastLandY = PlayerY. Entered with PlayerVelY = 0.
FinishPlayerLanding:
    sub byte ptr JumpCooldown, 1
    adc byte ptr JumpCooldown, 0
    mov byte ptr JumpFrame, 0
    mov byte ptr AirborneFlag, 2
    mov ax, word ptr PlayerY
    mov word ptr LastLandY, ax
    ret
; Spawns a firefly at the player: the first free of the 20 firefly records at 6EA9h (8 bytes,
; free when the first word is 55AAh) gets X = PlayerX << 3, Y = PlayerY << 3 (1/8 px units of
; UpdateFireflies) and zero bytes at +4, +5, +7. Nothing when all 20 are in use.
; In: PlayerX, PlayerY. Out: one firefly record.
SpawnFireflyAtPlayer:
    mov si, 6EA9h
loc_64FD:
    cmp word ptr [si], 55AAh
    jne loc_6522
    mov cl, 3
    mov ax, word ptr PlayerX
    shl ax, cl
    mov word ptr [si], ax
    mov ax, word ptr PlayerY
    shl ax, cl
    mov word ptr [si+2], ax
    mov byte ptr [si+4], 0
    mov byte ptr [si+5], 0
    mov byte ptr [si+7], 0
    jmp short loc_652B
loc_6522:
    add si, 8
    cmp si, 6F49h
    jb loc_64FD
loc_652B:
    ret

; Side class 0 (no wall). When the side tile at ES:DI has TileFlagsTable flag 10h (a firefly
; bush), SpawnFireflyAtPlayer releases a firefly; one per frame while the player touches it.
; In: ES:DI = side tile. Out: optional firefly record.
SideTileWallImpactHandler:
    mov bl, byte ptr es:[di]
    xor bh, bh
    test byte ptr [bx-7FA2h], 10h
    jne SpawnFireflyAtPlayer
    ret

; Side class 1. Calls BlockPlayerHorizontal (wall block).
SideTileBlockStop:
    call BlockPlayerHorizontal
    ret

; Draws the tile at map cell DI straight into the screen ring when it is inside the view window
; (column offset < 14h and row offset < 0Ch from the camera origin at 2DE4h/2DE6h).
; In: DI = cell. Out: CF = 0 when drawn (byte 6BBDh set to 1), CF = 1 when outside the window.
; Notes: the blit parameters change with OptionVByte >= 3 (SetLatchCopyMode).
RedrawTileIfVisible:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov dx, di
    sub dl, byte ptr ds:[2DE4h]
    cmp dl, 14h
    jae loc_65A4
    sub dh, byte ptr ds:[2DE6h]
    cmp dh, 0Ch
    jae loc_65A4
    push ax
    mov bl, 50h
    mov bh, 2
    cmp byte ptr cs:OptionVByte, 3
    jb loc_656E
    call SetLatchCopyMode
    mov bl, 28h
    mov bh, 1
loc_656E:
    mov ax, di
    mov al, ah
    xor ah, ah
    mov dl, 0Ch
    div dl
    mov al, bl
    mul ah
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
    push ax
    mov ax, di
    xor ah, ah
    mov dl, 14h
    div dl
    mov al, ah
    xor ah, ah
    mov cl, bh
    shl ax, cl
    pop di
    add di, ax
    pop ax
    call BlitTileToRing
    mov byte ptr ds:[6BBDh], 1
    clc
    jmp short loc_65A5
loc_65A4:
    stc
loc_65A5:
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

; Respawn request: called from the out-of-range path, the side class 2, the ceiling class 2, the
; ground class 6, and by KeyDownF1 in UpdatePlayer. Calls TriggerPlayerRespawnCore.
; In: none. Out: Lives, RespawnState, EndSignal.
TriggerPlayerRespawn:
    call TriggerPlayerRespawnCore
    ret

; Death. Does nothing while RespawnState != 0 (one death per restart). Lives == 0: EndSignal = 1
; (game over through LifeLostPath). Otherwise Lives - 1, Energy = 0, RespawnState = 2;
; UpdatePlayer's tail makes it 1 and UpdateLevelState then runs RespawnPath.
TriggerPlayerRespawnCore:
    cmp byte ptr ds:RespawnState, 0
    jne loc_65CF
    cmp byte ptr ds:Lives, 0
    je loc_65D0
    dec byte ptr Lives
    mov byte ptr Energy, 0
    mov byte ptr RespawnState, 2
loc_65CF:
    ret
loc_65D0:
    mov byte ptr EndSignal, 1
    ret

; Adds one to Lives unless it is already 63h (99). Callers: the life item and the 25000-point
; extra life (UpdateHud). Anti-tamper trap: when Lives is already above 63h on entry (impossible
; through this routine and the death decrement alone) it first writes 0CFh (IRET) to cs:26FAh,
; the first byte of DrawSpriteObjects, so the next frame's sprite draw returns through IRET
; into garbage.
IncrementPlayerLives:
    push si
    mov si, 2172h
    cmp byte ptr [si+Lives-2172h], 63h
    je loc_65ED
    jb loc_65E9
    mov byte ptr cs:[26FAh], 0CFh
loc_65E9:
    inc byte ptr [si+Lives-2172h]
loc_65ED:
    pop si
    ret

; Ground class 0. At rest (PlayerVelY == 0), if the tile one row below the foot has
; TileSolidProps != 0 and a slope offset < 10h, steps PlayerY down one tile and lands.
; Otherwise airborne (SetPlayerAirborne).
; In: DI = foot cell, PlayerVelY. Out: PlayerY, AirborneFlag.
GroundTileSnapOrFall:
    cmp word ptr ds:PlayerVelY, 0
    jne loc_6616
    mov al, byte ptr es:[di+100h]
    mov bx, 8E1Dh
    xlat
    or al, al
    je loc_6616
    call SlopeHeightOffset
    cmp ax, 10h
    jge loc_6616
    add di, 100h
    add word ptr PlayerY, 10h
    jmp short GroundTileLand
loc_6616:
    call SetPlayerAirborne
    ret

; Slope offset from the property byte in AX (TileSolidProps). When bit 4 or bit 5 is set:
; quotient = (PlayerX and 0Fh) / 3. Bit 4 set: offset = quotient + height; otherwise
; height - quotient, where height = low nibble. Else AX is returned unchanged.
; In: AX = property. Out: AX (sign-extended). Clobbers: BX, DX.
SlopeHeightOffset:
    test al, 30h
    je loc_6640
    push bx
    push ax
    mov ax, word ptr PlayerX
    and ax, 0Fh
    mov bl, 3
    div bl
    pop bx
    test bl, 10h
    je loc_6637
    and bl, 0Fh
    add al, bl
    jmp short loc_663E
loc_6637:
    and bl, 0Fh
    neg al
    add al, bl
loc_663E:
    cbw
    pop bx
loc_6640:
    ret

; Ground class 1 (plain land). Calls LandPlayerOnGround.
GroundTileLand:
    call LandPlayerOnGround
    ret

; Ground type 5 (drop-through floor). Clears MotionShift. Airborne while LandingBlockTimer != 0
; (Down held within the last 4 frames: crouch, crawl, alt-mode standing), else lands.
GroundTileReleaseLand:
    mov byte ptr MotionShift, 0
    cmp byte ptr ds:LandingBlockTimer, 0
    jne loc_6654
    jmp near ptr LandPlayerOnGround
loc_6654:
    jmp near ptr SetPlayerAirborne

; Ground type 2: lands (LandPlayerOnGround), then MotionShift = 1: slippery ground (acceleration
; 8, friction 6). Not a slope: surface height comes from TileSolidProps in LandPlayerOnGround.
GroundTileLandTraction1:
    call LandPlayerOnGround
    mov byte ptr MotionShift, 1
    ret

; Ground type 3: lands, then MotionShift = 2 (acceleration 4, friction 3; slippery).
GroundTileLandTraction2:
    call LandPlayerOnGround
    mov byte ptr MotionShift, 2
    ret

; Ground type 4: lands, then MotionShift = 3 (acceleration 2, friction 1; very slippery). Also
; reached as side class 4 through the SideTileHandlers alias (not in the shipped data).
GroundTileLandTraction3:
    call LandPlayerOnGround
    mov byte ptr MotionShift, 3
    ret

; Ceiling class 0: no-op.
CeilingTileNone:
    ret

; Head class 1. With PlayerVelY != 0: PlayerVelY = 0 and PlayerY = (PlayerY and FFF0h) + 10h
; (pushed down: feet one row below the head cell's row).
; With PlayerVelY == 0 and a frame other than 0Ah/15h: push branch on the record at CeilingPushPtr
; (X at +0, Y at +2): when its cell has side class bit 0, its X moves 16 toward the side whose
; left neighbour is free. Quirk: CeilingPushPtr is never written (0), so this reads and moves the
; word at ds:0000 (the 'KEYB.SQZ' text), and it leaves DX = +-10h (DH 00h/FFh) for the scan in
; UpdatePlayerCollision. With the shipped maps that cell (2554h) is never solid where class-1
; head tiles exist, so the branch only reads.
CeilingTileHeadBump:
    cmp word ptr ds:PlayerVelY, 0
    je loc_668B
    mov word ptr PlayerVelY, 0
    and word ptr PlayerY, 0FFF0h
    add word ptr PlayerY, 10h
    ret
loc_668B:
    mov al, byte ptr PlayerFrameWord
    cmp al, 0Ah
    je loc_66D2
    cmp al, 15h
    je loc_66D2
    push bx
    push di
    mov di, word ptr ds:CeilingPushPtr
    mov cl, 4
    mov ax, word ptr [di+2]
    sar ax, cl
    mov bh, al
    mov ax, word ptr [di]
    sar ax, cl
    mov bl, al
    mov di, bx
    mov es, word ptr LevelSegment
    mov bx, 7E5Eh
    mov al, byte ptr es:[di]
    xlat
    and al, 1
    je loc_66D0
    mov dx, 10h
    mov al, byte ptr es:[di-1]
    xlat
    and al, 1
    jne loc_66CA
    neg dx
loc_66CA:
    mov di, word ptr ds:CeilingPushPtr
    add word ptr [di], dx
loc_66D0:
    pop di
    pop bx
loc_66D2:
    ret

; Dead code (no caller in the source tree). Tests two records for overlap (|dx| < 40h,
; |dy| < 46h) and uses the tables at 7191h and 752Ah. Kept as unused; meaning not confirmed.
TestHitboxOverlapInset:
    push ax
    push bx
    push dx
    mov ax, word ptr [si]
    sub ax, word ptr [di]
    jns loc_66DE
    neg ax
loc_66DE:
    cmp ax, 40h
    jae loc_675B
    mov ax, word ptr [si+2]
    sub ax, word ptr [di+2]
    jns loc_66ED
    neg ax
loc_66ED:
    cmp ax, 46h
    jae loc_675B
    mov ax, word ptr [si+2]
    mov dx, word ptr [di+2]
    mov bx, word ptr [si+4]
    cmp ax, dx
    jge loc_6703
    xchg dx, ax
    mov bx, word ptr [di+4]
loc_6703:
    and bh, 1Fh
    shl bx, 1
    mov bl, byte ptr [bx+7191h]
    xor bh, bh
    sub bx, 3
    sub ax, bx
    cmp ax, dx
    jge loc_675B
    mov bx, word ptr [si+4]
    and bh, 1Fh
    shl bx, 1
    mov bp, bx
    mov al, byte ptr [bx+752Ah]
    xor ah, ah
    mov dx, word ptr [si]
    sub dx, ax
    mov bx, word ptr [di+4]
    and bh, 1Fh
    shl bx, 1
    mov ax, word ptr [di]
    sub al, byte ptr [bx+752Ah]
    sbb ah, 0
    mov bl, byte ptr [bx+7190h]
    shr bl, 1
    cmp ax, dx
    jl loc_674E
    xchg dx, ax
    mov bl, byte ptr ds:[bp+7190h]
    shr bl, 1
loc_674E:
    xor bh, bh
    add ax, bx
    cmp ax, dx
    jle loc_675B
    pop dx
    pop bx
    pop ax
    stc
    ret
loc_675B:
    pop dx
    pop bx
    pop ax
    clc
    ret

; Dead code (no caller). Returns X + 0Ch, or X - 0Ah when bit 7 of byte +5 is set.
GetFacingFrontX:
    mov ax, word ptr [si]
    mov dx, 0Ch
    test byte ptr [si+5], 80h
    je loc_676E
    mov dx, 0FFF6h
loc_676E:
    add ax, dx
    ret
; Code-segment flag: 1 while UpdateCameraFixedStep runs (level entry), else 0. When set,
; UpdateVerticalCamera scrolls 16 px per call and skips the LevelFlags bit 2 forced scroll.
CameraFixedStep label byte
; DATA: flag byte
    db 00h

; One step of the dark-zone palette fade (DAC entries 0..15, 48 components), run after
; PresentFrame and in the iris loop. Active while FadeOutActive or FadeInActive.
; PaletteFadeStep += 1; each component goes from the level palette (LevelPaletteTable) toward
; the dark palette at ds:ACB7 (fade in: the reverse) by PaletteFadeStep from its start value,
; clamped at the target. When no component moved, both flags clear.
; In: FadeOutActive, FadeInActive, PaletteFadeStep, CurrentLevel. Out: DAC, step, flags.
; Notes: no routine outside the fade reads the flags or the step (no state waits on it).
;   Requests: contacts loc_876C (out) / loc_8790 (in) with LightsOffFlag, LevelTransitionStart (in),
;   intro setup (in); each sets PaletteFadeStep = 0.
StepPaletteFade:
    mov al, byte ptr FadeOutActive
    or al, byte ptr FadeInActive
    je loc_67D6
    inc byte ptr PaletteFadeStep
    mov bl, byte ptr CurrentLevel
    xor bh, bh
    shl bx, 1
    mov si, word ptr [bx+LevelPaletteTable]
    mov dx, 3C8h
    xor al, al
    out dx, al
    mov bx, 0ACB7h
    mov cx, 30h
    xor bp, bp
    cmp byte ptr ds:FadeInActive, 0
    je loc_67A2
    xchg si, bx
loc_67A2:
    lodsb
    mov ah, byte ptr [bx]
    mov dl, byte ptr PaletteFadeStep
    mov dh, dl
    sub al, ah
    jns loc_67B3
    neg al
    neg dh
loc_67B3:
    cmp al, dl
    ja loc_67BB
    mov al, ah
    jmp short loc_67C1
loc_67BB:
    mov al, byte ptr [si-1]
    sub al, dh
    inc bp
loc_67C1:
    mov dx, 3C9h
    out dx, al
    inc bx
    loop loc_67A2
    or bp, bp
    jne loc_67D6
    mov byte ptr FadeOutActive, 0
    mov byte ptr FadeInActive, 0
loc_67D6:
    ret

; Collection rewards, once per frame after PresentFrame (MainFrameLoop, only when the level goes
; on). BonusLetterMask == 1Fh (all five BONUS letters): a reward object (SpawnEffectBurst, frame
; 6Eh, count 1, no velocity) at (PlayerX, PlayerY - 70h), BonusLetterMask = 0, BonusCompleteFlag
; = 1, BonusFlashTimer = 2Ch (HUD flash). Otherwise, when bits 3..5 of SpecialItemMask (ds:6CA8h)
; are all set: they are cleared and EnemyTransformTimer = 294h (660 frames).
; Order: after UpdateHud and PresentFrame, so the frame that completes the word is shown with all
; five letters before the mask clears; the reward item and the transform act from the next frame.
ApplyCollectionRewards:
    cmp byte ptr ds:BonusLetterMask, 1Fh
    jne loc_680D
    mov ax, word ptr PlayerX
    mov word ptr EffectOriginX, ax
    mov ax, word ptr PlayerY
    sub ax, 70h
    mov word ptr EffectOriginY, ax
    mov ax, 6Eh
    mov word ptr EffectFrame, ax
    xor ax, ax
    xor dx, dx
    mov cx, 1
    call SpawnEffectBurst
    mov byte ptr BonusLetterMask, 0
    mov byte ptr BonusCompleteFlag, 1
    mov byte ptr BonusFlashTimer, 2Ch
    ret
loc_680D:
    mov al, byte ptr SpecialItemMask
    and al, 38h
    cmp al, 38h
    jne loc_6821
    and byte ptr SpecialItemMask, 0C7h
    mov word ptr EnemyTransformTimer, 294h
loc_6821:
    ret

; Per-frame update of the object lists; called once per frame from the main loop and from the
; death-bounce loop. Order: boss (UpdateBossFight while BossState != 0FFh), level 5
; (UpdateLevel5Sequence when CurrentLevel = 5, LevelFlags & 0FEh = 0 and Level5Phase != 3),
; level 9 (RunLevel9Script when CurrentLevel = 9); then the 12 child slots 4FD0h.. in ascending
; order; then the entity list at 8489h in list order.
; Child slot (skipped when +4 = FFFFh): Y += YVel sar 4 first, then X += XVel sar 4 unless
;   XVel = FFFFh (the "face left, do not move" value; +1 faces right and also moves 0);
;   UpdateObjectTerrain when owner flag 08h; script step (negative words are relative byte
;   jumps; the next word >= 0 is the frame command); ScriptFrameFlags = (command bits 13..15)
;   OR the LOW BYTE of EnemyTransformTimer (quirk: a running transform timer makes it nonzero);
;   frame = (command & 1FFFh) + 138h, remapped through ChildFrameRemapTable while EnemyTransformTimer
;   != 0 (a remapped frame does not advance the script; EnemyTransformTimer = 7 sets ShakeMagnitude 9);
;   frame word = (old & 6000h) | (XVel bit 15 = mirror) | frame; ChildHandlerTable[owner kind].
; Entity: skipped when +2 = FFFFh (retired), +4 & 04h (child alive), or kind bit 7 set and
;   ExpertMode != 1 (expert-only); else EntityHandlerTable[kind] with SI = entity. CF = 0 means
;   a child was spawned (LastSpawnedChild): its script pointer is set from ChildScriptTable
;   (section kind & 7Fh, key ENT_SPRITE - 138h). A new child moves first next frame.
; In: object records in ds. Out: records updated; all registers and segments preserved.
; Notes: the entity walk ends at the first stride byte >= 32h (unsigned compare; MODULE2
;   RebaseEntitySpriteRefs uses ja, so a stride of exactly 32h is treated differently there;
;   shipped lists end with FFh). Stride 0 loops forever. The kind is shifted as 8 bits
;   (shl bl,1): kinds 80h..FFh act as kind-80h, kinds 13..127 index past the 13-entry tables.
;   No child handler allocates a child, so every spawn happens in the entity walk.
;   IsInCameraWindow and the cull tests see the camera and player of the previous frame
;   (UpdatePlayer and UpdateCameraFollow run later in the frame).
UpdateObjects:
    cmp byte ptr ds:BossState, 0FFh
    je loc_682C
    call UpdateBossFight
loc_682C:
    cmp byte ptr ds:CurrentLevel, 5
    jne loc_6844
    test byte ptr LevelFlags, 0FEh
    jne loc_6844
    cmp word ptr ds:Level5Phase, 3
    je loc_6844
    call UpdateLevel5Sequence
loc_6844:
    cmp byte ptr ds:CurrentLevel, 9
    jne loc_684E
    call RunLevel9Script
loc_684E:
    mov si, 4FD0h
    mov bp, 0Ch
    mov cl, 4
loc_6856:
    mov ax, word ptr [si+4]
    cmp ax, 0FFFFh
    jne loc_6861
    jmp near ptr loc_690A
loc_6861:
    mov ax, word ptr [si+0Ah]
    sar ax, cl
    add word ptr [si+2], ax
    mov ax, word ptr [si+8]
    cmp ax, 0FFFFh
    je loc_6875
    sar ax, cl
    add word ptr [si], ax
loc_6875:
    mov bx, word ptr [si+6]
    test byte ptr [bx+4], 8
    je loc_6881
    call UpdateObjectTerrain
loc_6881:
    mov bx, word ptr [si+0Ch]
loc_6884:
    mov dx, word ptr [bx]
    cmp dx, 0
    jge loc_688F
    add bx, dx
    jmp short loc_6884
loc_688F:
    mov ax, dx
    and dh, 1Fh
    and ah, 0E0h
    or ah, byte ptr EnemyTransformTimer
    mov byte ptr ScriptFrameFlags, ah
    add dx, 138h
    cmp word ptr ds:EnemyTransformTimer, 0
    je loc_68D2
    cmp word ptr ds:EnemyTransformTimer, 7
    jne loc_68B6
    mov byte ptr ShakeMagnitude, 9
loc_68B6:
    mov di, 0A801h
    and dh, 1Fh
loc_68BC:
    cmp dx, word ptr [di]
    jb loc_68D2
    cmp dx, word ptr [di+2]
    jbe loc_68CA
    add di, 6
    jmp short loc_68BC
loc_68CA:
    mov dx, word ptr [di+4]
    add dx, 35h
    jmp short loc_68D7
loc_68D2:
    inc bx
    inc bx
    mov word ptr [si+0Ch], bx
loc_68D7:
    and dh, 1Fh
    mov al, byte ptr [si+9]
    and al, 80h
    or dh, al
    and word ptr [si+4], 6000h
    or word ptr [si+4], dx
    mov bx, word ptr [si+6]
    mov bl, byte ptr [bx+1]
    xor bh, bh
    shl bl, 1
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    call word ptr cs:[bx+ChildHandlerTable]
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
loc_690A:
    add si, 12h
    dec bp
    je loc_6913
    jmp near ptr loc_6856
loc_6913:
    mov si, 8489h
loc_6916:
    cmp byte ptr [si], 32h
    jae loc_698B
    cmp word ptr [si+2], -1
    je loc_6984
    test byte ptr [si+4], 4
    jne loc_6984
    cmp byte ptr ds:ExpertMode, 1
    je loc_6934
    test byte ptr [si+1], 80h
    jne loc_6984
loc_6934:
    mov bl, byte ptr [si+1]
    xor bh, bh
    shl bl, 1
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    call word ptr cs:[bx+EntityHandlerTable]
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    jb loc_6984
    mov bx, 0A86Fh
    mov ax, word ptr [si+2]
    sub ax, 138h
    mov dl, byte ptr [si+1]
    and dl, 7Fh
    xor dh, dh
loc_6965:
    inc bx
    inc bx
    cmp word ptr [bx], 7D01h
    jne loc_6965
    cmp word ptr [bx+2], dx
    jne loc_6965
    add bx, 4
loc_6975:
    cmp word ptr [bx], ax
    je loc_697D
    inc bx
    inc bx
    jmp short loc_6975
loc_697D:
    mov di, word ptr ds:LastSpawnedChild
    mov word ptr [di+0Ch], bx
loc_6984:
    mov al, byte ptr [si]
    cbw
    add si, ax
    jmp short loc_6916
loc_698B:
    ret

; Terrain response of a child whose owner has flag 08h (called from UpdateObjects after the
; velocity step). Cells: foot = (Y>>4, X>>4), the tile above it, and the wall cell one column
; ahead (sign of XVel; none when XVel = 0) one row up, classed by SideTileClassTable.
; Climber (owner 40h): a wall ahead starts climbing (ScriptStepForward, owner |= 80h,
;   YVel = -10h, X += XVel sar 2); while climbing (40h and 80h) X is held (X -= XVel sar 4)
;   until the wall ends (ScriptStepBack, YVel = 0, owner &= 7Fh, Y -= 10h).
; Others: a wall ahead negates XVel and moves X back by the new XVel sar 4.
; Ground (not while climbing): GroundTypeTable class of the tile above the foot, else of the
;   foot tile: found -> Y snapped to that cell's top + ComputeBobOffset (slope height) and
;   YVel = 0 (owner 20h) or -YVel sar 1 when that is beyond +-20h (bounce); none -> gravity,
;   YVel += 10h while YVel < 100h (signed).
; In: SI = child, [SI+6] = owner. Out: child X, Y, XVel, YVel, script; owner flag 80h.
; Notes: SideTileClassTable (7E5Eh) is also the overflow area of AllocDebrisRecord.
UpdateObjectTerrain:
    push ax
    push bx
    push cx
    push dx
    push es
    mov cl, 4
    mov ax, word ptr [si+2]
    sar ax, cl
    mov bh, al
    mov ax, word ptr [si]
    sar ax, cl
    mov bl, al
    mov es, word ptr LevelSegment
    mov dl, byte ptr es:[bx]
    mov dh, byte ptr es:[bx-100h]
    mov ax, word ptr [si+8]
    cmp ax, 0
    je loc_69BB
    mov ax, 1
    jg loc_69BB
    neg ax
loc_69BB:
    add bx, ax
    mov al, byte ptr es:[bx-100h]
    mov bx, 7E5Eh
    xlat
    mov bx, word ptr [si+6]
    test byte ptr [bx+4], 40h
    je loc_69F6
    test byte ptr [bx+4], 80h
    je loc_69F6
    or al, al
    je loc_69E3
    mov ax, word ptr [si+8]
    sar ax, cl
    sub word ptr [si], ax
    jmp near ptr loc_6A77
loc_69E3:
    call ScriptStepBack
    mov word ptr [si+0Ah], 0
    and byte ptr [bx+4], 7Fh
    sub word ptr [si+2], 10h
    jmp near ptr loc_6A77
loc_69F6:
    or al, al
    je loc_6A21
    test byte ptr [bx+4], 40h
    je loc_6A17
    call ScriptStepForward
    or byte ptr [bx+4], 80h
    mov word ptr [si+0Ah], 0FFF0h
    mov ax, word ptr [si+8]
    sar ax, 1
    sar ax, 1
    add word ptr [si], ax
    jmp short loc_6A77
loc_6A17:
    neg word ptr [si+8]
    mov ax, word ptr [si+8]
    sar ax, cl
    add word ptr [si], ax
loc_6A21:
    mov bx, 7F5Eh
    sub word ptr [si+2], 10h
    xchg dl, dh
    mov al, dl
    xlat
    or al, al
    jne loc_6A3E
    add word ptr [si+2], 10h
    mov dl, dh
    mov al, dl
    xlat
    or al, al
    je loc_6A6C
loc_6A3E:
    mov al, dl
    call ComputeBobOffset
    and byte ptr [si+2], 0F0h
    add word ptr [si+2], ax
    mov bx, word ptr [si+6]
    test byte ptr [bx+4], 20h
    jne loc_6A65
    mov ax, word ptr [si+0Ah]
    neg ax
    sar ax, 1
    mov dx, ax
    jns loc_6A60
    neg ax
loc_6A60:
    cmp ax, 20h
    ja loc_6A67
loc_6A65:
    xor dx, dx
loc_6A67:
    mov word ptr [si+0Ah], dx
    jmp short loc_6A77
loc_6A6C:
    cmp word ptr [si+0Ah], 100h
    jge loc_6A77
    add word ptr [si+0Ah], 10h
loc_6A77:
    pop es
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; Ground surface height inside a tile for a child (the child twin of SlopeHeightOffset).
; In: AL = tile id, SI = child (X at +0). The id is translated through TileSolidProps; a
;   property with bits 30h clear is a fixed signed offset; otherwise AX = q + (prop & 0Fh)
;   (bit 10h set) or (prop & 0Fh) - q, with q = (X & 0Fh) / 3 (slope).
; Out: AX = signed offset added to the cell top (Y & 0FFF0h). BX and DX are preserved.
ComputeBobOffset:
    push bx
    push dx
    mov bx, 8E1Dh
    xlat
    test al, 30h
    je loc_6AA5
    mov dx, ax
    mov ax, word ptr [si]
    and ax, 0Fh
    mov bl, 3
    div bl
    test dl, 10h
    je loc_6A9E
    and dl, 0Fh
    add al, dl
    jmp short loc_6AA5
loc_6A9E:
    and dl, 0Fh
    neg al
    add al, dl
loc_6AA5:
    cbw
    pop dx
    pop bx
    ret
; Dispatch table for child records: index = owner kind byte [owner+1] (8-bit shifted, see
; UpdateObjects). The SAME kind indexes EntityHandlerTable: entity kind k spawns its child with
; EntityHandlerTable[k] and the child runs ChildHandlerTable[k] every frame. 13 entries:
;   0 UpdateGroundChild      1 CullChildOnly        2 UpdateBobChild
;   3 UpdateWalkerChild      4 UpdateOrbitChild     5 UpdatePounceChild
;   6 UpdateWanderingChild   7 UpdateLeaperChild    8 UpdateHopChild
;   9 UpdatePatrolChild     10 UpdateChargerChild  11 UpdateLeapChild
;  12 UpdateLaunchedChild
; Notes: each handler is called with SI = child, BX = 2*kind (handlers reload BX = owner
;   themselves through CullChildAt or [si+6]) and CL = 4; all registers are restored around
;   the call. Shipped levels use kinds 0..12 only.
ChildHandlerTable label word
    dw offset UpdateGroundChild
    dw offset CullChildOnly
    dw offset UpdateBobChild
    dw offset UpdateWalkerChild
    dw offset UpdateOrbitChild
    dw offset UpdatePounceChild
    dw offset UpdateWanderingChild
    dw offset UpdateLeaperChild
    dw offset UpdateHopChild
    dw offset UpdatePatrolChild
    dw offset UpdateChargerChild
    dw offset UpdateLeapChild
    dw offset UpdateLaunchedChild
; Dispatch table for entity records: index = entity kind byte [entity+1] (low 7 bits, see
; UpdateObjects). 13 entries. Each handler gets SI = entity and returns CF = 1 when it did not
; spawn, CF = 0 when it spawned a child (LastSpawnedChild = the child):
;   0 SpawnDropOverPlayer      1 SpawnChildWhenVisible    2 SpawnFixedChild
;   3 SpawnChildLatchState37   4 SpawnChildResetCounters  5..8 SpawnChildLatched
;   9 SpawnChildWithFlags     10 SpawnChildOnPlayerBox   11 SpawnChildRandomY
;  12 SpawnChildOnApproach
; Notes: the entity kind 10 handler is a code offset (7D9Bh); the data word at ds:7D9Bh is the
;   player movement-state table (pre2_port conflict B). They are different namespaces.
EntityHandlerTable label word
    dw offset SpawnDropOverPlayer
    dw offset SpawnChildWhenVisible
    dw offset SpawnFixedChild
    dw offset SpawnChildLatchState37
    dw offset SpawnChildResetCounters
    dw offset SpawnChildLatched
    dw offset SpawnChildLatched
    dw offset SpawnChildLatched
    dw offset SpawnChildLatched
    dw offset SpawnChildWithFlags
    dw offset SpawnChildOnPlayerBox
    dw offset SpawnChildRandomY
    dw offset SpawnChildOnApproach

; Level 9 boss (CurrentLevel 9). Level9ScriptPtr = FFFFh (set by ResetLevelState) starts it:
; schedule 0A4F9h, Level9BossEnergy 18h, Level9RepeatsLeft 0, Level9HitCycle 3. Gauge =
; energy sar 2. At energy 0 only panel glyph 2 is drawn. Otherwise: at RepeatsLeft 0 the next
; schedule entry {script, count} loads (FFFFh entry: relative wrap). The first thrown weapon
; (slots 4F2Eh.., not the melee slot) whose point lies in X 0B9h..0EAh, Y 1Eh..4Fh hits: script
; 0A534h, energy - 1 (saturating; 0 -> EmitLevel9Sparkles), every 4th hit script 0A540h. The
; weapon is not freed: it counts again on every frame it stays in the window.
; Script bytes: FFh SpawnDriftParticle, FEh SpawnFallingParticle, FDh sound 2; 00h..7Fh glyph:
; Level9ScriptPtr + 1, DrawLevel9Panel, end of frame; 80h..FCh relative jump that decrements
; Level9RepeatsLeft (saturating).
; Out: Level9* state, pool particles, VRAM; ES = 0A000h (left set).
; Notes: quirks: the jump test `cmp al, 3` is never true (every jump decrements); opcode bytes
;   advance a local cursor only, so the glyph after an opcode is shown for one extra frame.
RunLevel9Script:
    mov ax, seg DATA
    mov ds, ax
    mov ax, 0A000h
    mov es, ax
    cmp word ptr ds:Level9ScriptPtr, -1
    jne loc_6B04
    mov word ptr Level9ScheduleCursor, 0A4F9h
    mov word ptr Level9BossEnergy, 18h
    mov byte ptr Level9RepeatsLeft, 0
    mov byte ptr Level9HitCycle, 3
loc_6B04:
    mov cx, word ptr Level9BossEnergy
    sar cx, 1
    sar cx, 1
    call SetGaugeSprites
    cmp word ptr ds:Level9BossEnergy, 0
    jne loc_6B1C
    mov al, 2
    call DrawLevel9Panel
    ret
loc_6B1C:
    cmp byte ptr ds:Level9RepeatsLeft, 0
    jne loc_6B43
    mov bx, word ptr Level9ScheduleCursor
    mov ax, word ptr [bx]
    cmp ax, 0FFFFh
    jne loc_6B33
    add bx, word ptr [bx+2]
    mov ax, word ptr [bx]
loc_6B33:
    mov word ptr Level9ScriptPtr, ax
    mov ax, word ptr [bx+2]
    mov byte ptr Level9RepeatsLeft, al
    add bx, 4
    mov word ptr Level9ScheduleCursor, bx
loc_6B43:
    mov si, 4F2Eh
    mov cx, 4
loc_6B49:
    cmp word ptr [si+4], -1
    je loc_6B8C
    mov ax, word ptr [si]
    sub ax, 0B9h
    cmp ax, 32h
    jae loc_6B8C
    mov ax, word ptr [si+2]
    sub ax, 1Eh
    cmp ax, 32h
    jae loc_6B8C
    mov word ptr Level9ScriptPtr, 0A534h
    sub byte ptr Level9BossEnergy, 1
    adc byte ptr Level9BossEnergy, 0
    jne loc_6B79
    call EmitLevel9Sparkles
loc_6B79:
    inc byte ptr Level9HitCycle
    and byte ptr Level9HitCycle, 3
    jne loc_6B91
    mov word ptr Level9ScriptPtr, 0A540h
    jmp short loc_6B91
loc_6B8C:
    add si, 12h
    loop loc_6B49
loc_6B91:
    mov bx, word ptr Level9ScriptPtr
loc_6B95:
    mov al, byte ptr [bx]
    cmp al, 0FFh
    jne loc_6BA1
    call SpawnDriftParticle
    inc bx
    jmp short loc_6B95
loc_6BA1:
    cmp al, 0FEh
    jne loc_6BAB
    call SpawnFallingParticle
    inc bx
    jmp short loc_6B95
loc_6BAB:
    cmp al, 0FDh
    jne loc_6BB8
    mov dx, 2
    call StartSoundEffect
    inc bx
    jmp short loc_6B95
loc_6BB8:
    or al, al
    jns loc_6BD3
    cmp al, 3
    je loc_6BCA
    sub byte ptr Level9RepeatsLeft, 1
    adc byte ptr Level9RepeatsLeft, 0
loc_6BCA:
    cbw
    add bx, ax
    mov word ptr Level9ScriptPtr, bx
    jmp short loc_6B95
loc_6BD3:
    inc word ptr Level9ScriptPtr
    call DrawLevel9Panel
    ret

; The level 9 finale: four pool particles, frame 2137h (the warp item, type 102h), at (0B9h,
; 1Eh) with velocities (20h, 0FF60h), (-20h, 0FF60h), (10h, 0FF50h), (-10h, 0FF50h). Taking one
; sets LevelEndMode 0FFh (warp to WarpLevelTable[9] = 0Eh). None when the pool is full.
EmitLevel9Sparkles:
    mov ax, 0B9h
    mov word ptr EffectOriginX, ax
    mov ax, 1Eh
    mov word ptr EffectOriginY, ax
    mov cx, 4
    mov ax, 20h
    mov dx, 0FF60h
loc_6BF0:
    push cx
    mov cx, 1
    push ax
    mov word ptr EffectFrame, 2137h
    pop ax
    call SpawnEffectBurst
    neg ax
    js loc_6C09
    sub ax, 10h
    sub dx, 10h
loc_6C09:
    pop cx
    loop loc_6BF0
    ret

; Draws boss picture AL (presentation only): 6 x 7 tiles whose indices are the level map bytes
; at row 0..6, column 14h + 6*AL + 0..5 (8-bit mul), each copied from the tile cache
; (A000h:5E80h + 32*index) with the latch copy mode into the tile ring at 3F58h (ring column 12,
; row 0; 2 bytes per tile row, 28h per ring row). Writes VRAM only, never the map.
; In: AL = glyph, ES = 0A000h, LevelSegment. Out: VRAM; DS kept.
DrawLevel9Panel:
    mov di, 3F40h
    add di, 18h
    call SetLatchCopyMode
    mov ah, 6
    mul ah
    mov bx, ax
    add bx, 14h
    mov ch, 7
loc_6C21:
    mov cl, 6
loc_6C23:
    push ds
    mov ds, word ptr LevelSegment
    mov al, byte ptr [bx]
    inc bx
    push es
    pop ds
    xor ah, ah
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
    add ax, 5E80h
    mov si, ax
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    movsb
    movsb
    add di, 26h
    sub di, 27Eh
    pop ds
    dec cl
    jne loc_6C23
    add bx, 0FAh
    add di, 274h
    dec ch
    je loc_6CA6
    jmp near ptr loc_6C21
loc_6CA6:
    ret

; Adds one particle (sprite 1CAh) at (C8h, 58h) to the 32-slot particle pool at 50A8h, with X
; velocity -8*(NextWindRandom & 0Fh) and lifetime 84h. Nothing when the pool is full.
; Notes: uses the PRNG NextWindRandom (contradicts pre2_port Q23 "no RNG in gameplay").
SpawnDriftParticle:
    push cx
    push si
    mov si, 50A8h
    mov cx, 20h
loc_6CAF:
    cmp word ptr [si+4], -1
    je loc_6CBC
    add si, 12h
    loop loc_6CAF
    jmp short loc_6CEE
loc_6CBC:
    mov word ptr [si+4], 1CAh
    mov word ptr [si], 0C8h
    mov word ptr [si+2], 58h
    mov byte ptr [si+11h], 0
    mov word ptr [si+0Ch], 84h
    mov word ptr [si+9], 0FFFFh
    call NextWindRandom
    and ax, 0Fh
    shl ax, 1
    shl ax, 1
    shl ax, 1
    neg ax
    mov word ptr [si+6], ax
    mov word ptr [si+0Eh], 0
loc_6CEE:
    pop si
    pop cx
    ret

; Adds one particle (sprite 1CBh) at Y = 0, X = (NextWindRandom & 7Fh) - 10h, lifetime 42h, to
; the particle pool at 50A8h. Nothing when the pool is full.
SpawnFallingParticle:
    push cx
    push si
    mov si, 50A8h
    mov cx, 20h
loc_6CF9:
    cmp word ptr [si+4], -1
    je loc_6D06
    add si, 12h
    loop loc_6CF9
    jmp short loc_6D31
loc_6D06:
    mov word ptr [si+4], 1CBh
    call NextWindRandom
    and ax, 7Fh
    sub ax, 10h
    mov word ptr [si], ax
    mov word ptr [si+2], 0
    mov byte ptr [si+11h], 0
    mov word ptr [si+0Ch], 42h
    mov word ptr [si+9], 0FFFFh
    xor ax, ax
    mov word ptr [si+6], ax
    mov word ptr [si+0Eh], ax
loc_6D31:
    pop si
    pop cx
    ret

; Level 5 tree sequence (CurrentLevel 5, LevelFlags & 0FEh = 0, Level5Phase != 3; armed by
; TryCaveTrigger). Gauge 2*(2 - Level5Phase). Five leaves (L5Projectile, mirrored in slots
; 98..102) fall and sway; one touching the player hurts it and is freed. Part poses from the
; tables at 0A485h (A, slots 107/106), 0A4B5h (B, 105/104, phases 0-1) and 0A4E5h (C, 103, phase
; 0). Hit recoil, then pose steps every Level5StepTimer frames: poses 0 and 2 of part A shake
; (ShakeMagnitude 4), push PlayerX by 2 and drop a leaf (NextWindRandom); Level5StepsLeft steps
; then a random rest of 40h..0B8h frames. Player contact with part A (hurt below Y 7BBh, x3
; drain), the weapon hits on the phase target (slot 103 + 2 * phase: no cooldown, one hit per
; weapon overlap), the phase change after Level5HitsLeft hits (5, then 7, 7), the right wall at
; PlayerX > 3D8h. Phase 3: debris and the key (frame 63h) at slot 103 - (0C8h + 40h, 20h).
; Out: Level5* state, leaves, slots 98..107, player velocity/energy, ShakeMagnitude.
; Notes: quirks: phase-2 hits leave Level5PartAPose 0 -> 0FFh, which reads the pose table past its
;   end (ds:0B079h, scan-code text) and moves slots 106/107 off the map until the next step; a
;   new leaf's first contact test uses its mirror slot's stale position and frame.
UpdateLevel5Sequence:
    mov cx, 2
    sub cx, word ptr Level5Phase
    shl cx, 1
    call SetGaugeSprites
    mov bx, 7DAFh
    mov si, 4F1Ch
    mov di, 55EEh
    mov cx, 5
loc_6D4C:
    mov bp, word ptr [bx+4]
    cmp bp, -1
    je loc_6DD2
    cmp byte ptr ds:RespawnState, 0
    jne loc_6D80
    call TestHitboxOverlap
    jae loc_6D80
    mov byte ptr PlayerHurtTimer, 2Ch
    mov byte ptr AttackAnimLock, 0
    mov word ptr PlayerVelY, 0FF80h
    mov byte ptr MotionShift, 3
    mov word ptr PlayerVelX, 0FF80h
    call DrainPlayerEnergy
    jmp short loc_6DC9
loc_6D80:
    mov dx, word ptr [bx+6]
    sar dx, 1
    sar dx, 1
    sar dx, 1
    sar dx, 1
    add word ptr [bx+2], dx
    mov al, byte ptr [bx+0Ah]
    cbw
    add word ptr [bx+8], ax
    mov dx, word ptr [bx+8]
    cmp dx, 20h
    jge loc_6DA2
    cmp dx, -20h
    jge loc_6DA5
loc_6DA2:
    neg byte ptr [bx+0Ah]
loc_6DA5:
    sar dx, 1
    sar dx, 1
    sar dx, 1
    sar dx, 1
    je loc_6DB7
    mov ax, 1
    jg loc_6DB5
    inc ax
loc_6DB5:
    add bp, ax
loc_6DB7:
    add word ptr [bx], dx
    mov dx, word ptr [bx]
    mov word ptr [di], dx
    mov dx, word ptr [bx+2]
    mov word ptr [di+2], dx
    cmp dx, 7D8h
    jle loc_6DCF
loc_6DC9:
    mov bp, 0FFFFh
    mov word ptr [bx+4], bp
loc_6DCF:
    mov word ptr [di+4], bp
loc_6DD2:
    add di, 12h
    add bx, 0Bh
    dec cx
    je loc_6DDE
    jmp near ptr loc_6D4C
loc_6DDE:
    mov ax, 0FFFFh
    mov word ptr BossSlot105Frame, ax
    mov word ptr BossSlot104Frame, ax
    cmp word ptr ds:Level5Phase, 2
    jae loc_6E12
    mov al, 0Ch
    mul byte ptr Level5PartBPose
    mov si, ax
    add si, 0A4B5h
    lodsw
    mov word ptr BossSlot105X, ax
    lodsw
    mov word ptr BossSlot105Y, ax
    lodsw
    mov word ptr BossSlot105Frame, ax
    lodsw
    mov word ptr BossSlot104X, ax
    lodsw
    mov word ptr BossSlot104Y, ax
    lodsw
    mov word ptr BossSlot104Frame, ax
loc_6E12:
    mov al, 0Ch
    mul byte ptr Level5PartAPose
    mov si, ax
    add si, 0A485h
    lodsw
    mov word ptr BossSlot107X, ax
    lodsw
    mov word ptr BossSlot107Y, ax
    lodsw
    mov word ptr BossSlot107Frame, ax
    lodsw
    mov word ptr BossSlot106X, ax
    lodsw
    mov word ptr BossSlot106Y, ax
    lodsw
    mov word ptr BossSlot106Frame, ax
    mov al, 6
    mul byte ptr Level5PartCFrame
    mov si, ax
    add si, 0A4E5h
    lodsw
    mov word ptr BossSlot103X, ax
    lodsw
    mov word ptr BossSlot103Y, ax
    lodsw
    cmp word ptr ds:Level5Phase, 0
    je loc_6E55
    mov ax, 0FFFFh
loc_6E55:
    mov word ptr BossSlot103Frame, ax
    test byte ptr SpritePassCounter, 3
    jne loc_6E6D
    mov al, byte ptr Level5PartCFrame
    inc al
    cmp al, 2
    jbe loc_6E6A
    xor al, al
loc_6E6A:
    mov byte ptr Level5PartCFrame, al
loc_6E6D:
    cmp byte ptr ds:Level5HitRecoil, 1
    jb loc_6E8B
    jne loc_6E84
    mov byte ptr Level5PartBPose, 2
    dec byte ptr Level5PartAPose
    add byte ptr Level5StepTimer, 5
loc_6E84:
    dec byte ptr Level5HitRecoil
loc_6E88:
    jmp near ptr loc_6F8F
loc_6E8B:
    cmp byte ptr ds:Level5StepTimer, 0
    jne loc_6E88
    mov al, byte ptr Level5PartBPose
    inc al
    cmp al, 2
    jbe loc_6E9D
    xor al, al
loc_6E9D:
    mov byte ptr Level5PartBPose, al
    mov al, byte ptr Level5PartAPose
    inc al
    cmp al, 2
    jbe loc_6EAB
    xor al, al
loc_6EAB:
    mov byte ptr Level5PartAPose, al
    mov ah, 1
    cmp al, 1
    je loc_6F0F
    mov ah, 3
    mov byte ptr ShakeMagnitude, 4
    add word ptr PlayerX, 2
    push ax
    mov si, 7DAFh
    mov cx, 5
loc_6EC7:
    cmp word ptr [si+4], -1
    je loc_6ED4
    add si, 0Bh
    loop loc_6EC7
    jmp short loc_6F0E
loc_6ED4:
    mov word ptr [si+4], 1B3h
    mov ax, word ptr PlayerY
    sub ax, 96h
    mov word ptr [si+2], ax
    call NextWindRandom
    mov dl, al
    and al, 7Ch
    test al, 4
    je loc_6EEF
    neg al
loc_6EEF:
    cbw
    add ax, word ptr PlayerX
    mov word ptr [si], ax
    and dx, 3
    inc dx
    shl dx, 1
    shl dx, 1
    shl dx, 1
    shl dx, 1
    mov word ptr [si+6], dx
    mov word ptr [si+8], 0
    mov byte ptr [si+0Ah], 4
loc_6F0E:
    pop ax
loc_6F0F:
    mov byte ptr Level5StepTimer, ah
    dec byte ptr Level5StepsLeft
    jne loc_6F3C
    call NextWindRandom
    and al, 0Fh
    shl al, 1
    shl al, 1
    shl al, 1
    mov byte ptr Level5StepsLeft, al
    call NextWindRandom
    and al, 0Fh
    shl al, 1
    shl al, 1
    shl al, 1
    add al, 40h
    mov byte ptr Level5StepTimer, al
    mov byte ptr Level5PartBPose, 0
loc_6F3C:
    cmp byte ptr ds:RespawnState, 0
    je loc_6F46
    jmp near ptr loc_70CB
loc_6F46:
    mov si, 4F1Ch
    mov di, 5690h
    call TestHitboxOverlap
    jb loc_6F59
    mov di, 567Eh
    call TestHitboxOverlap
    jae loc_6F8F
loc_6F59:
    cmp word ptr ds:PlayerY, 7BBh
    jg loc_6F69
    mov word ptr PlayerVelY, 0FF60h
    jmp short loc_6FBB
loc_6F69:
    mov word ptr PlayerVelY, 0FF60h
    mov byte ptr PlayerHurtTimer, 2Ch
    mov byte ptr AttackAnimLock, 0
    mov byte ptr MotionShift, 3
    mov word ptr PlayerVelX, 0FF80h
    call DrainPlayerEnergy
    call DrainPlayerEnergy
    call DrainPlayerEnergy
    jmp short loc_6FBB
loc_6F8F:
    cmp byte ptr ds:RespawnState, 0
    je loc_6F99
    jmp near ptr loc_70CB
loc_6F99:
    mov si, 4F1Ch
    mov di, 5690h
    call TestHitboxOverlap
    jae loc_6FBB
    cmp byte ptr ds:LandingFlag, 0
    je loc_6FBB
    mov ax, 0FFC0h
    cmp byte ptr ds:InputUp, 0
    je loc_6FB8
    mov ax, 0FF80h
loc_6FB8:
    mov word ptr PlayerVelY, ax
loc_6FBB:
    mov di, 4F0Ah
    mov si, 5648h
    mov al, 24h
    mul byte ptr Level5Phase
    add si, ax
    cmp word ptr [di+4], -1
    je loc_6FDE
    mov byte ptr FollowerOverlapMode, 1
    call TestHitboxOverlap
    mov byte ptr FollowerOverlapMode, 0
    jb loc_7001
loc_6FDE:
    mov di, 4F2Eh
    mov cx, 4
loc_6FE4:
    cmp word ptr [di+4], -1
    je loc_6FF9
    mov byte ptr FollowerOverlapMode, 1
    call TestHitboxOverlap
    mov byte ptr FollowerOverlapMode, 0
    jb loc_7001
loc_6FF9:
    add di, 12h
    loop loc_6FE4
    jmp near ptr loc_70A5
loc_7001:
    xor byte ptr [si+5], 40h
    cmp word ptr ds:Level5Phase, 0
    je loc_7010
    xor byte ptr [si-0Dh], 40h
loc_7010:
    mov word ptr [di+4], 0FFFFh
    mov byte ptr Level5HitRecoil, 6
    cmp word ptr ds:Level5Phase, 2
    jae loc_702B
    mov byte ptr Level5PartBPose, 3
    mov byte ptr Level5PartAPose, 3
loc_702B:
    dec byte ptr Level5HitsLeft
    jne loc_70A5
    mov byte ptr Level5HitsLeft, 7
    inc word ptr Level5Phase
    cmp word ptr ds:Level5Phase, 3
    jne loc_70A5
    mov ax, word ptr BossSlot103X
    sub ax, 0C8h
    mov word ptr EffectOriginX, ax
    mov ax, word ptr BossSlot103Y
    mov word ptr EffectOriginY, ax
    call SpawnFourDebrisParticles
    add word ptr EffectOriginX, 20h
    add word ptr EffectOriginY, 20h
    call SpawnFourDebrisParticles
    sub word ptr EffectOriginX, 40h
    call SpawnFourDebrisParticles
    sub word ptr EffectOriginX, 20h
    sub word ptr EffectOriginY, 40h
    call SpawnFourDebrisParticles
    xor dx, dx
    xor ax, ax
    mov cx, 1
    mov word ptr EffectFrame, 63h
    call SpawnEffectBurst
    mov di, 55EEh
    mov cx, 5
loc_708B:
    mov word ptr [di+4], 0FFFFh
    add di, 12h
    loop loc_708B
    mov di, 5648h
    mov cx, 5
loc_709B:
    mov word ptr [di+4], 0FFFFh
    add di, 12h
    loop loc_709B
loc_70A5:
    cmp word ptr ds:PlayerX, 3D8h
    jle loc_70CB
    mov byte ptr PlayerHurtTimer, 2Ch
    mov byte ptr AttackAnimLock, 0
    mov word ptr PlayerVelY, 0FF70h
    mov byte ptr MotionShift, 3
    mov word ptr PlayerVelX, 0FF60h
    call DrainPlayerEnergy
loc_70CB:
    mov ax, 1
    sub byte ptr Level5StepTimer, al
    adc byte ptr Level5StepTimer, ah
    ret

; Sprite boss of levels 2 and 8 (called while BossState != 0FFh). Per frame: gauge
; (SetGaugeSprites(BossEnergy shr 3), 0 unless slot 103 is live and was drawn and state != 6);
; X += VelX sar 4 only when the new X is >= 0 and in BossMinX..BossMaxX (signed); Y += VelY sar 4;
; with VelY >= 0 a ground tile (GroundTypeTable at row BossY sar 4, col BossX sar 4) snaps Y to
; the tile top, sets ShakeMagnitude = 7 if VelY was nonzero, and zeroes both velocities, else
; gravity +10h up to 0E0h. BossMirrored, BossDistX. Outside 190h px (X) / 0FAh px (Y) of the
; player nothing else runs. Else the state machine (0 dormant, 1 watch, 2 leap and aimed jump,
; 3 attack, 4 pound, 5 hit stagger, 6 defeated, 7 retreat; docs/specification/bosses.md 2.4),
; the animation op (BossAnimPtr scripts at 0A427h, ops of 14h bytes at 0A571h) placed by
; PlaceBossParts into slots 103..107, then CheckBossHits.
; In: boss state, PlayerX/Y, AttackAnimLock, SpritePassCounter, BossLevelFactor, map.
; Out: boss state, slots 103..107, gauge slots, ShakeMagnitude; on the defeat (state 6 with
;   VelY >= 0): BossState = 0FFh, slots cleared, 16 debris pickups and the key (frame 63h) at
;   slot 103 (part P4) - (40h, 20h); returns before the animation op.
; Notes: quirks: ES is left = LevelSegment (tile probe); state 1 with energy < 3Ch and state 7
;   leave BossStateTimer running into state 2; distance compares are unsigned; the 8-bit
;   div of the aimed jump cannot fault (|dx| <= 0F0h).
UpdateBossFight:
    mov cx, word ptr BossEnergy
    shr cx, 1
    shr cx, 1
    shr cx, 1
    mov di, word ptr ds:BossSlot103Frame
    cmp di, -1
    je loc_70F7
    cmp byte ptr ds:BossState, 6
    je loc_70F7
    test di, 2000h
    jne loc_70F9
loc_70F7:
    xor cx, cx
loc_70F9:
    call SetGaugeSprites
    mov cl, 4
    mov ax, word ptr BossVelX
    sar ax, cl
    add ax, word ptr BossX
    js loc_7118
    cmp word ptr BossMinX, ax
    jg loc_7118
    cmp word ptr BossMaxX, ax
    jl loc_7118
    mov word ptr BossX, ax
loc_7118:
    mov ax, word ptr BossVelY
    sar ax, cl
    add word ptr BossY, ax
    cmp word ptr ds:BossVelY, 0
    jl loc_7165
    mov bx, word ptr BossY
    sar bx, cl
    mov ax, word ptr BossX
    sar ax, cl
    mov bh, bl
    mov bl, al
    mov es, word ptr LevelSegment
    mov al, byte ptr es:[bx]
    mov bx, 7F5Eh
    xlat
    or al, al
    je loc_7165
    and byte ptr BossY, 0F0h
    cmp word ptr ds:BossVelY, 0
    je loc_7157
    mov byte ptr ShakeMagnitude, 7
loc_7157:
    mov word ptr BossVelY, 0
    mov word ptr BossVelX, 0
    jmp short loc_7172
loc_7165:
    cmp word ptr ds:BossVelY, 0E0h
    jge loc_7172
    add word ptr BossVelY, 10h
loc_7172:
    xor dx, dx
    mov ax, word ptr PlayerX
    cmp word ptr BossX, ax
    jae loc_717E
    inc dx
loc_717E:
    mov byte ptr BossMirrored, dl
    mov ax, word ptr PlayerX
    sub ax, word ptr BossX
    jns loc_718D
    neg ax
loc_718D:
    mov word ptr BossDistX, ax
    cmp ax, 190h
    jbe loc_7198
    jmp near ptr loc_7579
loc_7198:
    mov ax, word ptr PlayerY
    sub ax, word ptr BossY
    jns loc_71A3
    neg ax
loc_71A3:
    cmp ax, 0FAh
    jbe loc_71AB
    jmp near ptr loc_7579
loc_71AB:
    cmp byte ptr ds:BossState, 0
    jne loc_71D6
    cmp word ptr ds:BossDistX, 0FAh
    jb loc_71C8
    mov byte ptr BossCounter, 0
    mov word ptr BossAnimPtr, 0A427h
    jmp near ptr loc_7534
loc_71C8:
    mov word ptr BossStateTimer, 0
    mov byte ptr BossState, 1
    jmp near ptr loc_7534
loc_71D6:
    cmp byte ptr ds:BossState, 1
    je loc_71E0
    jmp near ptr loc_7262
loc_71E0:
    cmp word ptr ds:BossDistX, 0FAh
    jb loc_71F0
    mov byte ptr BossState, 0
    jmp near ptr loc_7534
loc_71F0:
    inc word ptr BossStateTimer
    cmp word ptr ds:BossEnergy, 3Ch
    jae loc_7203
    mov byte ptr BossState, 2
    jmp near ptr loc_7534
loc_7203:
    mov word ptr BossAnimPtr, 0A434h
    cmp word ptr ds:BossStateTimer, 6Eh
    jb loc_7221
    mov byte ptr BossState, 2
    call IncrementBossCounter
    mov word ptr BossStateTimer, 0
    jmp near ptr loc_7534
loc_7221:
    cmp byte ptr ds:AttackAnimLock, 0
    je loc_7235
    test byte ptr SpritePassCounter, 7
    jne loc_7235
    call IncrementBossCounter
    jmp near ptr loc_7534
loc_7235:
    cmp byte ptr ds:BossCounter, 0Ah
    jb loc_724A
    mov byte ptr BossState, 3
    mov word ptr BossStateTimer, 0
    jmp near ptr loc_7534
loc_724A:
    cmp byte ptr ds:BossCounter, 3
    ja loc_7254
    jmp near ptr loc_7534
loc_7254:
    mov byte ptr BossState, 2
    mov word ptr BossStateTimer, 0
    jmp near ptr loc_7534
loc_7262:
    cmp byte ptr ds:BossState, 2
    je loc_726C
    jmp near ptr loc_7366
loc_726C:
    inc word ptr BossStateTimer
    cmp word ptr ds:BossStateTimer, 2Ch
    je loc_7299
    ja loc_72C4
    call CheckPlayerBossContact
    cmp word ptr ds:BossDistX, 4Bh
    jae loc_7290
    mov byte ptr BossState, 3
    mov word ptr BossStateTimer, 0
    jmp short loc_7296
loc_7290:
    mov word ptr BossAnimPtr, 0A43Bh
loc_7296:
    jmp near ptr loc_7534
loc_7299:
    call CheckPlayerBossContact
    mov word ptr BossVelY, 0FF20h
    cmp word ptr ds:BossEnergy, 28h
    jae loc_72BB
    cmp word ptr ds:BossDistX, 50h
    jae loc_72BB
    mov byte ptr BossState, 4
    mov word ptr BossStateTimer, 0
loc_72BB:
    mov word ptr BossAnimPtr, 0A45Eh
    jmp near ptr loc_7534
loc_72C4:
    cmp word ptr ds:BossVelY, 0
    jle loc_72DB
    mov ax, 0A460h
    cmp word ptr ds:BossEnergy, 64h
    jge loc_72D8
    mov ax, 0A462h
loc_72D8:
    mov word ptr BossAnimPtr, ax
loc_72DB:
    cmp word ptr ds:BossDistX, 50h
    ja loc_72F5
    mov word ptr BossStateTimer, 0
    mov byte ptr BossState, 3
    mov byte ptr BossCounter, 0Bh
    jmp near ptr loc_7534
loc_72F5:
    cmp word ptr ds:BossStateTimer, 58h
    jae loc_72FF
    jmp near ptr loc_7534
loc_72FF:
    jne loc_7349
    mov al, byte ptr BossLevelFactor
    mov ah, 50h
    mul ah
    mov bx, ax
    mov word ptr BossAnimPtr, 0A45Eh
    mov ax, word ptr BossX
    sub ax, word ptr PlayerX
    push ax
    jns loc_731C
    neg ax
loc_731C:
    cmp ax, bx
    jbe loc_7328
    mov ax, 0FFA0h
    mov dx, 30h
    jmp short loc_7338
loc_7328:
    mov dl, 0Eh
    div dl
    xor ah, ah
    mov cl, 4
    shl ax, cl
    mov dx, ax
    shr dx, 1
    neg ax
loc_7338:
    mov word ptr BossVelY, ax
    pop ax
    or ax, ax
    jl loc_7342
    neg dx
loc_7342:
    mov word ptr BossVelX, dx
    jmp near ptr loc_7534
loc_7349:
    cmp word ptr ds:BossVelY, 0
    je loc_7353
    jmp near ptr loc_7534
loc_7353:
    mov byte ptr BossCounter, 3
    mov word ptr BossStateTimer, 0
    mov byte ptr BossState, 1
    jmp near ptr loc_7534
loc_7366:
    cmp byte ptr ds:BossState, 3
    je loc_7370
    jmp near ptr loc_741A
loc_7370:
    call CheckPlayerBossContact
    inc word ptr BossStateTimer
    mov dx, 42h
    mov ax, word ptr BossEnergy
    sub ax, 32h
    jns loc_7384
    neg ax
loc_7384:
    cmp ax, 19h
    ja loc_738C
    mov dx, 9Ah
loc_738C:
    cmp word ptr BossStateTimer, dx
    ja loc_740C
    mov ax, word ptr BossVelY
    or ax, ax
    je loc_73AD
    jg loc_73A4
    mov word ptr BossAnimPtr, 0A45Eh
    jmp near ptr loc_7534
loc_73A4:
    mov word ptr BossAnimPtr, 0A464h
    jmp near ptr loc_7534
loc_73AD:
    mov ax, word ptr BossDistX
    cmp ax, 64h
    jae loc_73F1
    cmp ax, 19h
    jbe loc_73DA
    cmp ax, 23h
    jbe loc_73E3
    cmp byte ptr ds:BossCounter, 0
    jne loc_73D1
    mov byte ptr BossState, 7
    mov word ptr BossStateTimer, 0
loc_73D1:
    mov word ptr BossAnimPtr, 0A46Bh
    jmp near ptr loc_7534
loc_73DA:
    mov word ptr BossAnimPtr, 0A470h
    jmp near ptr loc_7534
loc_73E3:
    mov byte ptr BossState, 4
    mov word ptr BossStateTimer, 0
    jmp near ptr loc_7534
loc_73F1:
    mov word ptr BossVelY, 0FFAFh
    mov dx, 50h
    mov ax, word ptr BossX
    cmp word ptr PlayerX, ax
    jg loc_7405
    neg dx
loc_7405:
    mov word ptr BossVelX, dx
    jmp near ptr loc_7534
loc_740C:
    mov word ptr BossStateTimer, 0
    mov byte ptr BossState, 2
    jmp near ptr loc_7534
loc_741A:
    cmp byte ptr ds:BossState, 4
    jne loc_7452
    call CheckPlayerBossContact
    inc word ptr BossStateTimer
    cmp word ptr ds:BossStateTimer, 42h
    jbe loc_743D
    mov byte ptr BossState, 3
    mov word ptr BossStateTimer, 0
    jmp near ptr loc_7534
loc_743D:
    mov word ptr BossAnimPtr, 0A475h
    cmp word ptr ds:BossVelY, 0
    jne loc_744F
    mov byte ptr ShakeMagnitude, 4
loc_744F:
    jmp near ptr loc_7534
loc_7452:
    cmp byte ptr ds:BossState, 5
    jne loc_747A
    inc word ptr BossStateTimer
    cmp word ptr ds:BossStateTimer, 13h
    jbe loc_7471
    xor ax, ax
    mov word ptr BossStateTimer, ax
    mov byte ptr BossState, 1
    jmp near ptr loc_7534
loc_7471:
    mov word ptr BossAnimPtr, 0A47Eh
    jmp near ptr loc_7534
loc_747A:
    cmp byte ptr ds:BossState, 6
    jne loc_74EA
    mov word ptr BossAnimPtr, 0A480h
    cmp word ptr ds:BossVelY, 0
    jge loc_7491
    jmp near ptr loc_7534
loc_7491:
    mov byte ptr BossState, 0FFh
    mov ax, 0FFFFh
    mov word ptr BossSlot103Frame, ax
    mov word ptr BossSlot104Frame, ax
    mov word ptr BossSlot105Frame, ax
    mov word ptr BossSlot106Frame, ax
    mov word ptr BossSlot107Frame, ax
    mov ax, word ptr BossSlot103X
    mov word ptr EffectOriginX, ax
    mov ax, word ptr BossSlot103Y
    mov word ptr EffectOriginY, ax
    call SpawnFourDebrisParticles
    add word ptr EffectOriginX, 20h
    add word ptr EffectOriginY, 20h
    call SpawnFourDebrisParticles
    sub word ptr EffectOriginX, 40h
    call SpawnFourDebrisParticles
    sub word ptr EffectOriginX, 20h
    sub word ptr EffectOriginY, 40h
    call SpawnFourDebrisParticles
    xor dx, dx
    xor ax, ax
    mov cx, 1
    mov word ptr EffectFrame, 63h
    call SpawnEffectBurst
    ret
loc_74EA:
    cmp byte ptr ds:BossState, 7
    jne loc_7534
    inc word ptr BossStateTimer
    cmp word ptr ds:BossStateTimer, 2Ch
    jbe loc_7503
    mov byte ptr BossState, 1
    jmp short loc_7534
loc_7503:
    mov word ptr BossAnimPtr, 0A45Eh
    cmp word ptr ds:BossVelY, 0
    je loc_751A
    jl loc_7534
    mov word ptr BossAnimPtr, 0A460h
    jmp short loc_7534
loc_751A:
    mov word ptr BossVelY, 0FF9Fh
    mov dx, 0FFD0h
    mov ax, word ptr BossX
    cmp word ptr PlayerX, ax
    jg loc_752E
    neg dx
loc_752E:
    mov word ptr BossVelX, dx
    jmp short loc_7534
loc_7534:
    mov ax, word ptr BossAnimPtr
    cmp word ptr BossAnimLatch, ax
    je loc_7543
    mov word ptr BossAnimLatch, ax
    mov word ptr BossAnimCursor, ax
loc_7543:
    mov bx, word ptr BossAnimCursor
    mov al, byte ptr [bx]
    or al, al
    jns loc_7554
    cbw
    add word ptr BossAnimCursor, ax
    jmp short loc_7543
loc_7554:
    mov byte ptr BossOpByte, al
    and al, 0BFh
    inc word ptr BossAnimCursor
    mov ah, 14h
    mul ah
    mov si, ax
    add si, 0A571h
    mov ax, word ptr BossX
    mov word ptr BossPart0X, ax
    mov ax, word ptr BossY
    mov word ptr BossPart0Y, ax
    call PlaceBossParts
    call CheckBossHits
loc_7579:
    ret

; BossCounter += 1 with saturation at 0FFh (add/sbb idiom). Preserves all other registers.
IncrementBossCounter:
    add byte ptr BossCounter, 1
    sbb byte ptr BossCounter, 0
    ret

; Shows a gauge of CX sprites (capped at 8, unsigned) in render slots 108..115 (56A2h..): the
; first CX get frame 135h (drawn in screen coordinates) at (0Dh + 5*i, 0AAh), the rest FFFFh.
; A nonzero CX first calls ActivateResourceSlot(0Dh) (MONSTER.TRK: the boss music starts with
; the gauge). In: CX. Out: slots; SI, BX, AX changed.
; Notes: callers pass BossEnergy shr 3, 2*(2 - Level5Phase) and Level9BossEnergy sar 2. The
;   initial `mov ax, 8` is dead (AX = 0Dh is loaded before the first slot is written).
SetGaugeSprites:
    mov si, 56A2h
    mov ax, 8
    mov dx, 0AAh
    cmp cx, 8
    jb loc_7596
    mov cx, 8
loc_7596:
    push cx
    jcxz loc_75B1
    mov ax, 0Dh
    call ActivateResourceSlot
loc_759F:
    mov word ptr [si+4], 135h
    mov word ptr [si], ax
    mov word ptr [si+2], dx
    add ax, 5
    add si, 12h
    loop loc_759F
loc_75B1:
    pop ax
    mov cx, 8
    sub cx, ax
    jcxz loc_75C3
loc_75B9:
    mov word ptr [si+4], 0FFFFh
    add si, 12h
    loop loc_75B9
loc_75C3:
    ret

; Child kind 12: rolling/bouncing shot. State 0 sets XVel = +-(owner+0Dh << 4) toward the player
; and moves to state 1. State 1 counts frames in owner+7 while the child is not drawn (bit 20h
; of +5; reset to 0 while drawn); at 9Ah it takes state 0FFh (death path loc_7CDA).
; Notes: vertical motion comes from UpdateObjectTerrain: SpawnChildOnApproach sets owner
;   flags 8Fh (terrain 08h, no climb, 20h clear = bounces). pre2_port idx 12 says falling/quake.
UpdateLaunchedChild:
    mov bx, word ptr [si+6]
    mov cl, 4
    mov al, byte ptr [si+0Eh]
    or al, al
    jne loc_75E8
    mov al, byte ptr [bx+0Dh]
    cbw
    mov dx, word ptr [si]
    cmp word ptr PlayerX, dx
    jge loc_75DE
    neg ax
loc_75DE:
    shl ax, cl
    mov word ptr [si+8], ax
    inc byte ptr [si+0Eh]
    jmp short loc_760E
loc_75E8:
    cmp al, 1
    jne loc_7607
    test byte ptr [si+5], 20h
    jne loc_7601
    inc byte ptr [bx+7]
    cmp byte ptr [bx+7], 9Ah
    jb loc_760E
    mov byte ptr [si+0Eh], 0FFh
    jmp short loc_760E
loc_7601:
    mov byte ptr [bx+7], 0
    jmp short loc_760E
loc_7607:
    cmp al, 0FFh
    jne loc_760E
    jmp near ptr loc_7CDA
loc_760E:
    ret

; Child kind 11: leap. State 0 waits until ScriptFrameFlags is nonzero, then clears owner flag
; 10h, sets XVel = +-(owner+0Dh << 4) toward the player, YVel = -(owner+0Eh << 4), state 1.
; State 1 adds 8 to YVel per frame until it reaches owner+0Fh << 4 (fall limit).
UpdateLeapChild:
    mov cl, 4
    call CullChildFarFromPlayer
    mov al, byte ptr [si+0Eh]
    cmp al, 0
    jne loc_7649
    cmp byte ptr ds:ScriptFrameFlags, 0
    je loc_7664
    mov byte ptr [si+0Eh], 1
    and byte ptr [bx+4], 0EFh
    mov al, byte ptr [bx+0Dh]
    cbw
    shl ax, cl
    mov dx, word ptr [si]
    cmp word ptr PlayerX, dx
    jg loc_763A
    neg ax
loc_763A:
    mov word ptr [si+8], ax
    mov al, byte ptr [bx+0Eh]
    cbw
    shl ax, cl
    neg ax
    mov word ptr [si+0Ah], ax
    ret
loc_7649:
    cmp al, 1
    jne loc_765D
    mov al, byte ptr [bx+0Fh]
    cbw
    shl ax, cl
    cmp word ptr [si+0Ah], ax
    jge loc_7664
    add word ptr [si+0Ah], 8
    ret
loc_765D:
    cmp al, 0FFh
    jne loc_7664
    jmp near ptr loc_7712
loc_7664:
    ret

; Child kind 10: charger. Level 5 while shaking (not in states 3, 0FFh): owner+7 = 1 each frame.
; State 0: owner flags |= 18h (terrain, not contactable); YVel = 0 (landed) -> state 1. State 1:
; YVel still 0 -> state 2 (owner+7 = 1Eh, script step), else back to state 0. State 2: once a
; frame with ScriptFrameFlags != 0 arrives while |XVel| < 10h, owner flags = 0Fh (contactable)
; and XVel = +-owner+0Dh (unshifted) toward the player; while charging, owner+7 drops by 1 on
; frames with SpritePassCounter & 3 = 0; at 0: state 3, YVel = 0, XVel = XVel sar 15 (0 or FFFFh),
; owner flags 36h, script step. State 3 removes the child (death path, entity kept) at the
; next ScriptFrameFlags. State 0FFh = death path.
UpdateChargerChild:
    call CullChildFarFromPlayer
    mov al, byte ptr [si+0Eh]
    cmp byte ptr ds:CurrentLevel, 5
    jne loc_7685
    cmp byte ptr ds:ShakeMagnitude, 0
    je loc_7685
    cmp al, 3
    je loc_7685
    cmp al, 0FFh
    je loc_7685
    mov byte ptr [bx+7], 1
loc_7685:
    cmp al, 0
    jne loc_7698
    or byte ptr [bx+4], 18h
    cmp word ptr [si+0Ah], 0
    jne loc_7697
    mov byte ptr [si+0Eh], 1
loc_7697:
    ret
loc_7698:
    cmp al, 1
    jne loc_76B3
    cmp word ptr [si+0Ah], 0
    je loc_76A7
    mov byte ptr [si+0Eh], 0
    ret
loc_76A7:
    mov byte ptr [bx+7], 1Eh
    mov byte ptr [si+0Eh], 2
    call ScriptStepForward
    ret
loc_76B3:
    cmp al, 2
    jne loc_7703
    mov ax, word ptr [si+8]
    or ax, ax
    jns loc_76C0
    neg ax
loc_76C0:
    cmp ax, 10h
    jae loc_76E1
    cmp byte ptr ds:ScriptFrameFlags, 0
    je loc_7702
    mov byte ptr [bx+4], 0Fh
    mov dl, byte ptr [bx+0Dh]
    xor dh, dh
    mov ax, word ptr PlayerX
    cmp word ptr [si], ax
    jl loc_76DE
    neg dx
loc_76DE:
    mov word ptr [si+8], dx
loc_76E1:
    test byte ptr SpritePassCounter, 3
    jne loc_7702
    dec byte ptr [bx+7]
    jne loc_7702
    mov byte ptr [si+0Eh], 3
    mov word ptr [si+0Ah], 0
    mov cl, 0Fh
    sar word ptr [si+8], cl
    mov byte ptr [bx+4], 36h
    call ScriptStepForward
loc_7702:
    ret
loc_7703:
    cmp al, 3
    jne loc_7712
    cmp byte ptr ds:ScriptFrameFlags, 0
    je loc_7711
    jmp near ptr loc_7CFF
loc_7711:
    ret
loc_7712:
    cmp al, 0FFh
    jne loc_773C
    test byte ptr [bx+4], 1
    jne loc_771F
    jmp near ptr loc_7CFF
loc_771F:
    test byte ptr [si+5], 20h
    jne loc_7731
    mov ax, word ptr [si+2]
    cmp word ptr PlayerY, ax
    jge loc_7731
    jmp near ptr loc_7CFF
loc_7731:
    cmp word ptr [si+0Ah], 0F0h
    jge loc_773C
    add word ptr [si+0Ah], 0Fh
loc_773C:
    ret

; Child kind 9: patrol. Owner+11h is the signed speed, ramped by 3 per frame up to cap owner+12h;
; the child reverses at the word bounds owner+0Dh (left) and owner+0Fh (right). It is removed (child
; +4 = FFFFh, owner flag 04h cleared) when |Y - PlayerY| >= 0BEh or the player is outside the
; window owner+0Dh .. owner+0Fh + 1E0h.
UpdatePatrolChild:
    mov bx, word ptr [si+6]
    test byte ptr [si+5], 20h
    jne loc_7785
    cmp byte ptr [si+0Eh], 0FFh
    je loc_7785
    mov ax, word ptr [si+2]
    sub ax, word ptr PlayerY
    jns loc_7757
    neg ax
loc_7757:
    cmp ax, 0BEh
    jae loc_777B
    mov ax, word ptr [bx+0Dh]
    mov dx, word ptr PlayerX
    cmp dx, ax
    jl loc_7773
    mov ax, word ptr [bx+0Fh]
    add ax, 1E0h
    cmp ax, dx
    jg loc_7785
    jmp short loc_777B
loc_7773:
    add dx, 1E0h
    cmp dx, ax
    jge loc_7785
loc_777B:
    mov word ptr [si+4], 0FFFFh
    and byte ptr [bx+4], 0FBh
    ret
loc_7785:
    mov al, byte ptr [si+0Eh]
    or al, al
    jne loc_77AE
    mov al, byte ptr [bx+11h]
    cbw
    mov word ptr [si+8], ax
    add ax, 3
    mov dl, byte ptr [bx+12h]
    xor dh, dh
    cmp ax, dx
    jg loc_77A2
    mov byte ptr [bx+11h], al
loc_77A2:
    mov ax, word ptr [si]
    cmp word ptr [bx+0Fh], ax
    jge loc_77DD
    mov byte ptr [si+0Eh], 1
    ret
loc_77AE:
    cmp al, 1
    jne loc_77D6
    mov al, byte ptr [bx+11h]
    cbw
    mov word ptr [si+8], ax
    sub ax, 3
    mov dl, byte ptr [bx+12h]
    xor dh, dh
    neg dx
    cmp ax, dx
    jl loc_77CA
    mov byte ptr [bx+11h], al
loc_77CA:
    mov ax, word ptr [si]
    cmp word ptr [bx+0Dh], ax
    jl loc_77DD
    mov byte ptr [si+0Eh], 0
    ret
loc_77D6:
    cmp al, 0FFh
    jne loc_77DD
    jmp near ptr loc_7CDA
loc_77DD:
    ret

; Child kind 8: hop attack. State 0 waits for the owner timer; when the player is within owner+0Dh
; tiles in X and owner+10h tiles in Y, it starts a hop: YVel = -(owner+0Eh << 4), XVel =
; +-(owner+0Fh << 4) toward the player, owner flags = (flags & 0D3h) | 2Ch, state 0Ah.
; State 0Ah waits for YVel >= 0 (apex passed), then state 0Bh waits while YVel > 0 (until the terrain
; response zeroes it on landing), then
; state 0Ch: owner script stepped back twice, XVel = 0, owner+7 = 0. State 0Ch hops again when the
; owner timer is ready.
UpdateHopChild:
    call CullChildFarFromPlayer
    mov cl, 4
    cmp word ptr [si+8], 0
    jne loc_77F8
    mov dx, 1
    mov ax, word ptr PlayerX
    cmp word ptr [si], ax
    jle loc_77F5
    neg dx
loc_77F5:
    mov word ptr [si+8], dx
loc_77F8:
    mov al, byte ptr [si+0Eh]
    or al, al
    jne loc_7857
    call TickEntityTimer
    jb loc_7825
    mov ax, word ptr PlayerX
    sub ax, word ptr [si]
    jns loc_780D
    neg ax
loc_780D:
    sar ax, cl
    cmp byte ptr [bx+0Dh], al
    jb loc_7825
    mov ax, word ptr PlayerY
    sub ax, word ptr [si+2]
    jns loc_781E
    neg ax
loc_781E:
    sar ax, cl
    cmp byte ptr [bx+10h], al
    jae loc_7827
loc_7825:
    jmp short loc_7897
loc_7827:
    mov al, byte ptr [bx+0Eh]
    cbw
    shl ax, cl
    neg ax
    mov word ptr [si+0Ah], ax
    mov al, byte ptr [bx+0Fh]
    cbw
    shl ax, cl
    mov dx, word ptr [si]
    cmp word ptr PlayerX, dx
    jg loc_7842
    neg ax
loc_7842:
    mov word ptr [si+8], ax
    mov byte ptr [si+0Eh], 0Ah
    mov al, byte ptr [bx+4]
    and al, 0D3h
    or al, 2Ch
    mov byte ptr [bx+4], al
    call ScriptStepForward
    ret
loc_7857:
    cmp al, 0Ah
    jne loc_7869
    cmp word ptr [si+0Ah], 0
    jl loc_7897
    mov byte ptr [si+0Eh], 0Bh
    call ScriptStepForward
    ret
loc_7869:
    cmp al, 0Bh
    jne loc_7887
    cmp word ptr [si+0Ah], 0
    jg loc_7897
    mov byte ptr [si+0Eh], 0Ch
    call ScriptStepBack
    call ScriptStepBack
    mov word ptr [si+8], 0
    mov byte ptr [bx+7], 0
    ret
loc_7887:
    cmp al, 0Ch
    jne loc_7890
    call TickEntityTimer
    jae loc_7827
loc_7890:
    cmp al, 0FFh
    jne loc_7897
    jmp near ptr loc_7CDA
loc_7897:
    ret

; Child kind 7: diving leaper. State 0 faces the player (XVel = +-1). When |dX| >> 4 <= owner+0Dh
; it takes state 0Ah with YVel = cbw(owner+0Eh) << 4 and XVel = the same value, negated when
; child +9 & 50h (the high byte of the XVel just set: FFh when the player is to the left), and
; steps the script forward. State 0Ah keeps that straight line (no terrain, no gravity) until it
; is culled (state >= 0Ah: full death path) or killed. State 0FFh = death path.
UpdateLeaperChild:
    call CullChildFarFromPlayer
    mov cl, 4
    mov al, byte ptr [si+0Eh]
    or al, al
    jne loc_78DF
    mov dx, 1
    mov ax, word ptr PlayerX
    cmp word ptr [si], ax
    jle loc_78B0
    neg dx
loc_78B0:
    mov word ptr [si+8], dx
    mov ax, word ptr PlayerX
    sub ax, word ptr [si]
    jns loc_78BC
    neg ax
loc_78BC:
    sar ax, cl
    cmp byte ptr [bx+0Dh], al
    jb loc_78EB
    mov byte ptr [si+0Eh], 0Ah
    mov al, byte ptr [bx+0Eh]
    cbw
    shl ax, cl
    mov word ptr [si+0Ah], ax
    test byte ptr [si+9], 50h
    je loc_78D8
    neg ax
loc_78D8:
    mov word ptr [si+8], ax
    call ScriptStepForward
    ret
loc_78DF:
    cmp al, 0Ah
    jne loc_78E4
    ret
loc_78E4:
    cmp al, 0FFh
    jne loc_78EB
    jmp near ptr loc_7CDA
loc_78EB:
    ret

; Child kind 6: flying wanderer. Each frame XVel = +-1 (faces the player). State 0 becomes state 1
; when |dX| >> 4 <= owner+0Dh: owner+10h = 18h, velocities owner+0Eh/0Fh = 0, accumulators
; owner+11h = X << 3, owner+13h = Y << 3. State 1: threat when the squared distance (32-bit,
; WanderDistSqLow/High) < 2710h and AttackAnimLock != 0: if |dY| >= 30h then owner+0Fh = C0h
; (up), else owner+0Eh = 40h (68h when closer than 0E10h) pointing away from the player. Else
; owner+10h counts down; below 0 it re-plans: owner+10h = 3 + (StepRandomSeed & 0Fh), X vel =
; StepRandomSeed & 1Fh with the sign of WanderStepX, Y vel = min(8|WanderStepY| / |WanderStepX|,
; 20h) (2 when WanderStepX = 0) with the sign of WanderStepY. Accumulators += cbw velocities;
; child X/Y = accumulators sar 3 (1/8 px units). State 0FFh = death path.
; Notes: RNG per re-plan: StepRandomSeed, NextWindRandom, NextWindRandom, StepRandomSeed.
;   pre2_port idx 6 says earthquake/screen-shake; blues uses a fixed offset table (both wrong).
UpdateWanderingChild:
    call CullChildFarFromPlayer
    mov cl, 4
    mov al, byte ptr [si+0Eh]
    or al, al
    jne loc_7930
    call SetChildDirToPlayer
    mov ax, word ptr PlayerX
    sub ax, word ptr [si]
    jns loc_7904
    neg ax
loc_7904:
    sar ax, cl
    cmp byte ptr [bx+0Dh], al
    jae loc_790E
    jmp near ptr loc_7A4F
loc_790E:
    mov byte ptr [si+0Eh], 1
    mov byte ptr [bx+10h], 18h
    mov byte ptr [bx+0Eh], 0
    mov byte ptr [bx+0Fh], 0
    mov cl, 3
    mov ax, word ptr [si]
    shl ax, cl
    mov word ptr [bx+11h], ax
    mov ax, word ptr [si+2]
    shl ax, cl
    mov word ptr [bx+13h], ax
    ret
loc_7930:
    cmp al, 1
    je loc_7937
    jmp near ptr loc_7A48
loc_7937:
    call SetChildDirToPlayer
    mov ax, word ptr PlayerX
    sub ax, word ptr [si]
    mov bp, ax
    jns loc_7945
    neg ax
loc_7945:
    mul ax
    mov word ptr WanderDistSqLow, ax
    mov word ptr WanderDistSqHigh, dx
    xchg cx, ax
    mov ax, word ptr PlayerY
    sub ax, word ptr [si+2]
    jns loc_7959
    neg ax
loc_7959:
    mov cx, ax
    mul ax
    add word ptr WanderDistSqLow, ax
    adc word ptr WanderDistSqHigh, dx
    cmp word ptr ds:WanderDistSqHigh, 0
    jne loc_799F
    cmp word ptr ds:WanderDistSqLow, 2710h
    jae loc_799F
    cmp byte ptr ds:AttackAnimLock, 0
    je loc_799F
    mov al, 40h
    cmp word ptr ds:WanderDistSqLow, 0E10h
    jae loc_7987
    mov al, 68h
loc_7987:
    cmp cx, 30h
    jae loc_7998
    or bp, bp
    jle loc_7992
    neg al
loc_7992:
    mov byte ptr [bx+0Eh], al
    jmp near ptr loc_7A28
loc_7998:
    mov byte ptr [bx+0Fh], 0C0h
    jmp near ptr loc_7A28
loc_799F:
    dec byte ptr [bx+10h]
    js loc_79A7
    jmp near ptr loc_7A28
loc_79A7:
    call StepRandomSeed
    and al, 0Fh
    add al, 3
    mov byte ptr [bx+10h], al
    call NextWindRandom
    and ah, 7
    and al, 0Fh
    add al, ah
    mov dx, word ptr [si]
    cmp word ptr PlayerX, dx
    jge loc_79C5
    neg al
loc_79C5:
    mov byte ptr WanderStepX, al
    call NextWindRandom
    and al, 0Fh
    mov dx, word ptr [si+2]
    add dx, 32h
    cmp word ptr PlayerY, dx
    jge loc_79DB
    neg al
loc_79DB:
    mov byte ptr WanderStepY, al
    call StepRandomSeed
    and al, 1Fh
    cmp byte ptr ds:WanderStepX, 0
    jge loc_79EC
    neg al
loc_79EC:
    mov byte ptr [bx+0Eh], al
    cmp byte ptr ds:WanderStepX, 0
    jne loc_79FA
    mov al, 2
    jmp short loc_7A16
loc_79FA:
    mov ch, byte ptr WanderStepX
    test ch, ch
    jns loc_7A04
    neg ch
loc_7A04:
    mov al, byte ptr WanderStepY
    cbw
    test ax, ax
    jns loc_7A0E
    neg ax
loc_7A0E:
    shl ax, 1
    shl ax, 1
    shl ax, 1
    div ch
loc_7A16:
    cmp al, 20h
    jb loc_7A1C
    mov al, 20h
loc_7A1C:
    cmp byte ptr ds:WanderStepY, 0
    jge loc_7A25
    neg al
loc_7A25:
    mov byte ptr [bx+0Fh], al
loc_7A28:
    mov al, byte ptr [bx+0Eh]
    cbw
    add word ptr [bx+11h], ax
    mov al, byte ptr [bx+0Fh]
    cbw
    add word ptr [bx+13h], ax
    mov cl, 3
    mov ax, word ptr [bx+11h]
    sar ax, cl
    mov word ptr [si], ax
    mov ax, word ptr [bx+13h]
    sar ax, cl
    mov word ptr [si+2], ax
    ret
loc_7A48:
    cmp al, 0FFh
    jne loc_7A4F
    jmp near ptr loc_7CDA
loc_7A4F:
    ret

; XVel = +1 when the child is at or left of the player, -1 otherwise (child +8 word).
; In: SI = child. Out: child+8 set; DX changed.
SetChildDirToPlayer:
    mov dx, 1
    mov ax, word ptr PlayerX
    cmp word ptr [si], ax
    jle loc_7A5C
    neg dx
loc_7A5C:
    mov word ptr [si+8], dx
    ret

; Child kind 5: pounce. State 0 faces the player (XVel = +-1); when |dX| >> 4 <= owner+0Dh and
; |dY| >> 4 <= owner+0Eh it takes state 0Ah with YVel = owner+0Fh << 4 (zero-extended: always
; down) and XVel = +-(owner+0Fh << 4), negative when child +9 bit 80h (the XVel just set points
; left). State 0Ah: when |Y - PlayerY| <= 8, script step, state 0Bh, YVel = 0; the child then
; keeps its XVel. State 0FFh = death path.
UpdatePounceChild:
    call CullChildFarFromPlayer
    mov cl, 4
    mov al, byte ptr [si+0Eh]
    or al, al
    jne loc_7AB7
    mov dx, 1
    mov ax, word ptr PlayerX
    cmp word ptr [si], ax
    jle loc_7A78
    neg dx
loc_7A78:
    mov word ptr [si+8], dx
    mov ax, word ptr PlayerX
    sub ax, word ptr [si]
    jns loc_7A84
    neg ax
loc_7A84:
    sar ax, cl
    cmp byte ptr [bx+0Dh], al
    jb loc_7ADE
    mov ax, word ptr PlayerY
    sub ax, word ptr [si+2]
    jns loc_7A95
    neg ax
loc_7A95:
    sar ax, cl
    cmp byte ptr [bx+0Eh], al
    jb loc_7ADE
    mov byte ptr [si+0Eh], 0Ah
    mov al, byte ptr [bx+0Fh]
    xor ah, ah
    shl ax, cl
    mov word ptr [si+0Ah], ax
    test byte ptr [si+9], 80h
    je loc_7AB2
    neg ax
loc_7AB2:
    mov word ptr [si+8], ax
    jmp short loc_7ADE
loc_7AB7:
    cmp al, 0Ah
    jne loc_7AD7
    mov ax, word ptr [si+2]
    sub ax, word ptr PlayerY
    jns loc_7AC6
    neg ax
loc_7AC6:
    cmp ax, 8
    ja loc_7ADE
    call ScriptStepForward
    mov byte ptr [si+0Eh], 0Bh
    mov word ptr [si+0Ah], 0
loc_7AD7:
    cmp al, 0FFh
    jne loc_7ADE
    jmp near ptr loc_7CDA
loc_7ADE:
    ret

; Child kind 4: orbit / pendulum. State 0: timer, emits debris (SpawnDebrisLine kind 0), sinks 2 px
; per frame until the Y offset from owner+0Bh reaches owner+0Dh, then state 1. State 1 raises the
; amplitude owner+0Fh by 4 per frame up to owner+0Eh, then state 2. State 2 advances the angle
; owner+0Fh by the rate owner+10h, which itself changes by +-1 per frame. Positions come from
; SetChildOrbitPosition in states 1 and 2.
UpdateOrbitChild:
    mov bx, word ptr [si+6]
    mov ax, word ptr [bx+9]
    mov dx, word ptr [bx+0Bh]
    call CullChildAt
    mov al, byte ptr [si+0Eh]
    mov cl, 4
    cmp al, 0
    jne loc_7B15
    call TickEntityTimer
    jb loc_7B2F
    mov dx, word ptr [si+2]
    sub dx, word ptr [bx+0Bh]
    push dx
    xor al, al
    call SpawnDebrisLine
    pop dx
    cmp byte ptr [bx+0Dh], dl
    jbe loc_7B10
    add word ptr [si+2], 2
    ret
loc_7B10:
    mov byte ptr [si+0Eh], 1
    ret
loc_7B15:
    cmp al, 1
    jne loc_7B30
    call SetChildOrbitPosition
    add byte ptr [bx+0Fh], 4
    mov al, byte ptr [bx+0Eh]
    cmp byte ptr [bx+0Fh], al
    jb loc_7B2F
    mov byte ptr [bx+0Fh], al
    mov byte ptr [si+0Eh], 2
loc_7B2F:
    ret
loc_7B30:
    cmp al, 2
    jne loc_7B4B
    call SetChildOrbitPosition
    mov dl, 1
    cmp byte ptr [bx+0Fh], 0
    js loc_7B41
    neg dl
loc_7B41:
    add byte ptr [bx+10h], dl
    mov al, byte ptr [bx+10h]
    add byte ptr [bx+0Fh], al
    ret
loc_7B4B:
    cmp al, 0FFh
    jne loc_7B52
    jmp near ptr loc_7CDA
loc_7B52:
    ret

; Orbit position: X = owner+9 + ((SineTable[a] sar 2) * r) sar 4, Y = owner+0Bh +
; ((CosineTable[a] sar 2) * r) sar 4, a = owner+0Fh (256 per turn), r = owner+0Dh: r pixels from the
; anchor, straight down at a = 0 (CosineTable is the cosine table). Then the rope (SpawnDebrisLine
; with angle a and length r). In: SI = child, BX = owner, CL = 4. Out: child +0 and +2.
SetChildOrbitPosition:
    mov al, byte ptr [bx+0Fh]
    xor ah, ah
    mov di, ax
    mov al, byte ptr [di+SineTable]
    sar al, 1
    sar al, 1
    mov ch, byte ptr [bx+0Dh]
    imul ch
    sar ax, cl
    add ax, word ptr [bx+9]
    mov word ptr [si], ax
    mov al, byte ptr [bx+0Fh]
    xor ah, ah
    mov di, ax
    mov al, byte ptr [di+CosineTable]
    sar al, 1
    sar al, 1
    imul ch
    sar ax, cl
    add ax, word ptr [bx+0Bh]
    mov word ptr [si+2], ax
    mov al, byte ptr [bx+0Fh]
    mov dl, byte ptr [bx+0Dh]
    call SpawnDebrisLine
    ret

; Child kind 3: falling walker. State 0 waits (timer) and, when the player is within owner+0Dh
; tiles in X, takes state 1 with YVel = 20h. State 1 emits debris (SpawnDebrisLine, kind 0) and
; checks the level tile under the child (table 7F5Eh): on contact it snaps Y, sets YVel = 0,
; XVel = +-30h toward the player, owner flags |= 48h, state 2. State 2 negates XVel when the child X
; is negative (compares the world X with 0; a quirk).
UpdateWalkerChild:
    call CullChildFarFromPlayer
    mov al, byte ptr [si+0Eh]
    mov cl, 4
    cmp al, 0
    jne loc_7BC5
    call TickEntityTimer
    jb loc_7BC4
    mov ax, word ptr [bx+9]
    sub ax, word ptr PlayerX
    jns loc_7BAD
    neg ax
loc_7BAD:
    sar ax, cl
    cmp byte ptr [bx+0Dh], al
    jb loc_7C2C
    and byte ptr [bx+4], 0EFh
    mov byte ptr [si+0Eh], 1
    mov word ptr [si+0Ah], 20h
    call ScriptStepForward
loc_7BC4:
    ret
loc_7BC5:
    cmp al, 1
    jne loc_7C18
    mov dx, word ptr [si+2]
    sub dx, word ptr [bx+0Bh]
    xor al, al
    call SpawnDebrisLine
    mov ax, word ptr [si+2]
    sar ax, cl
    mov bh, al
    mov ax, word ptr [si]
    sar ax, cl
    mov bl, al
    mov es, word ptr LevelSegment
    mov al, byte ptr es:[bx]
    mov bx, 7F5Eh
    xlat
    or al, al
    je loc_7C2C
    and byte ptr [si+2], 0F0h
    mov word ptr [si+0Ah], 0
    mov byte ptr [si+0Eh], 2
    mov bx, word ptr [si+6]
    or byte ptr [bx+4], 48h
    mov dx, 30h
    mov ax, word ptr [si]
    cmp word ptr PlayerX, ax
    jge loc_7C11
    neg dx
loc_7C11:
    mov word ptr [si+8], dx
    call ScriptStepForward
    ret
loc_7C18:
    cmp al, 2
    jne loc_7C25
    cmp word ptr [si], 0
    jge loc_7C24
    neg word ptr [si+8]
loc_7C24:
    ret
loc_7C25:
    cmp al, 0FFh
    jne loc_7C2C
    jmp near ptr loc_7CDA
loc_7C2C:
    ret

; Child kind 2: vertical bob on a rope. In states 0 and 1 it first emits the rope
; (SpawnDebrisLine, angle 0, length = low byte of Y - owner+0Bh).
; State 0: YVel = +(cbw(owner+0Eh) << 4) (down) until the offset Y - owner+0Bh exceeds owner+0Dh
; (signed byte compare of the offset's low byte), then state 1 with a script step. State 1:
; YVel = -(owner+0Eh << 4) (up) until the offset is negative (word), then state 0 and
; ScriptStepBack. Other states except 0FFh (death path) do nothing.
UpdateBobChild:
    call CullChildFarFromPlayer
    mov cl, 4
    mov al, byte ptr [si+0Eh]
    cmp al, 2
    jae loc_7C85
    push ax
    mov dx, word ptr [si+2]
    sub dx, word ptr [bx+0Bh]
    xor al, al
    call SpawnDebrisLine
    pop ax
    or al, al
    jne loc_7C66
    mov al, byte ptr [bx+0Eh]
    cbw
    shl ax, cl
    mov word ptr [si+0Ah], ax
    mov ax, word ptr [si+2]
    sub ax, word ptr [bx+0Bh]
    cmp byte ptr [bx+0Dh], al
    jge loc_7C8B
    mov byte ptr [si+0Eh], 1
    call ScriptStepForward
    ret
loc_7C66:
    cmp al, 1
    jne loc_7C85
    mov al, byte ptr [bx+0Eh]
    cbw
    shl ax, cl
    neg ax
    mov word ptr [si+0Ah], ax
    mov ax, word ptr [si+2]
    sub ax, word ptr [bx+0Bh]
    jge loc_7C8B
    mov byte ptr [si+0Eh], 0
    call ScriptStepBack
    ret
loc_7C85:
    cmp al, 0FFh
    jne loc_7C8B
    jmp short loc_7CDA
loc_7C8B:
    ret

; Child kind 1: despawn only (calls CullChildFarFromPlayer).
CullChildOnly:
    call CullChildFarFromPlayer
    ret

; Child kind 0: ground enemy. State 0 waits (timer) and removes the child (death path) when its Y
; is 176 px or more below the player; otherwise owner flag 08h (terrain) is set and state 1.
; State 1 waits until YVel = 0 (landed), then state 2 with XVel = +-20h toward the player.
; Notes: spawned by SpawnDropOverPlayer at PlayerY - 176.
UpdateGroundChild:
    call CullChildFarFromPlayer
    mov al, byte ptr [si+0Eh]
    cmp al, 0
    jne loc_7CB4
    call TickEntityTimer
    jb loc_7CB3
    mov ax, word ptr [si+2]
    sub ax, word ptr PlayerY
    cmp ax, 0B0h
    jge loc_7CFF
    or byte ptr [bx+4], 8
    mov byte ptr [si+0Eh], 1
loc_7CB3:
    ret
loc_7CB4:
    cmp al, 1
    jne loc_7CD5
    cmp word ptr [si+0Ah], 0
    jne loc_7CFE
    mov byte ptr [si+0Eh], 2
    mov dx, 20h
    mov ax, word ptr PlayerX
    cmp word ptr [si], ax
    jl loc_7CCE
    neg dx
loc_7CCE:
    mov word ptr [si+8], dx
    call ScriptStepForward
    ret
loc_7CD5:
    cmp al, 2
    jne loc_7CDA
    ret
loc_7CDA:
    cmp al, 0FFh
    jne loc_7CFE
    test byte ptr [bx+4], 1
    je loc_7CFF
    test byte ptr [si+5], 20h
    jne loc_7CF3
    mov ax, word ptr [si+2]
    cmp word ptr PlayerY, ax
    jl loc_7CFF
loc_7CF3:
    cmp word ptr [si+0Ah], 0F0h
    jge loc_7CFE
    add word ptr [si+0Ah], 0Fh
loc_7CFE:
    ret
loc_7CFF:
    mov byte ptr [bx+7], 0
    mov bx, word ptr [si+6]
    mov word ptr [si+4], 0FFFFh
    and byte ptr [bx+4], 0FBh
    test byte ptr [bx+4], 2
    jne loc_7D1A
    mov word ptr [bx+2], 0FFFFh
loc_7D1A:
    ret

; Entity kind 12: timed spawn when the player is passed. Enters the timer when the player is
; 320..640 px away in X, or within 320 px and 180..360 px below the entity Y (entity +0Bh word).
; On the period (TickEntityTimer): SpawnChildAtOwner, entity +4 = 8Fh, +7 = 0.
; Out: CF = 0 when a child was spawned.
SpawnChildOnApproach:
    mov ax, word ptr [si+0Bh]
    cmp word ptr PlayerY, ax
    jle loc_7D6C
    mov ax, word ptr [si+9]
    sub ax, word ptr PlayerX
    jns loc_7D2F
    neg ax
loc_7D2F:
    cmp ax, 280h
    jge loc_7D6C
    cmp ax, 140h
    jge loc_7D49
    mov ax, word ptr PlayerY
    sub ax, word ptr [si+0Bh]
    cmp ax, 168h
    jge loc_7D6C
    cmp ax, 0B4h
    jle loc_7D6C
loc_7D49:
    add byte ptr [si+7], 1
    sbb byte ptr [si+7], 0
    mov al, byte ptr [si+7]
    shr al, 1
    shr al, 1
    cmp byte ptr [si+6], al
    ja loc_7D6C
    call SpawnChildAtOwner
    jb loc_7D6C
    mov byte ptr [si+4], 8Fh
    mov byte ptr [si+7], 0
    clc
    ret
loc_7D6C:
    stc
    ret

; Entity kind 11: periodic spawn with a random Y offset. Gated by the timer period (entity +6 vs
; +7 >> 2) and SpawnChildWhenVisible's camera test; the child Y is lowered by NextWindRandom & 3Fh;
; entity +4 = 37h. Out: CF = 0 when spawned.
SpawnChildRandomY:
    add byte ptr [si+7], 1
    sbb byte ptr [si+7], 0
    mov al, byte ptr [si+7]
    shr al, 1
    shr al, 1
    cmp byte ptr [si+6], al
    ja loc_7D96
    call SpawnChildWhenVisible
    jb loc_7D96
    mov byte ptr [si+4], 37h
    call NextWindRandom
    and al, 3Fh
    cbw
    sub word ptr [di+2], ax
    clc
    ret
loc_7D96:
    stc
    ret
loc_7D98:
    jmp near ptr loc_7E95

; Entity kind 10: when the period has elapsed (timer +7 >> 2 >= +6) and the player's tile is
; inside the entity tile box (+9 X tile, +0Ah Y tile, +0Bh width, +0Ch height; byte arithmetic),
; spawns a child at X = PlayerX + PlayerBoxSpawnOffsets[PlayerBoxSpawnIndex] (index advanced on
; every allocation), XVel = 0, or FFFFh (face left, no move) when the child is right of the
; player; Y = 16 * row of the first ground cell with two free cells above, searched upward from
; the player's row + 4 for at most 10 rows (stops below row 3; cells >= MapRows skipped).
; Level 5 blocks spawning while ShakeMagnitude is nonzero or Level5Phase = 3.
; Out: CF = 0 when spawned; entity +4 = 17h. A failed ground search leaves the slot free but
;   LastSpawnedChild, the child X/XVel/+10h bytes and the ring index already written.
SpawnChildOnPlayerBox:
    cmp byte ptr ds:CurrentLevel, 5
    jne loc_7DB0
    cmp byte ptr ds:ShakeMagnitude, 0
    jne loc_7D98
    cmp word ptr ds:Level5Phase, 3
    je loc_7D98
loc_7DB0:
    add byte ptr [si+7], 1
    sbb byte ptr [si+7], 0
    mov al, byte ptr [si+7]
    shr al, 1
    shr al, 1
    mov ah, 0
    cmp byte ptr [si+6], al
    ja loc_7D98
    mov cl, 4
    mov ax, word ptr PlayerX
    sar ax, cl
    mov dx, word ptr [si+9]
    sub al, dl
    jb loc_7D98
    cmp byte ptr [si+0Bh], al
    jb loc_7D98
    mov ax, word ptr PlayerY
    sar ax, cl
    sub al, dh
    jb loc_7D98
    cmp byte ptr [si+0Ch], al
    jb loc_7D98
    call AllocChildRecord
    jb loc_7D98
    mov byte ptr [di+10h], 0
    mov word ptr ds:LastSpawnedChild, di
    mov bx, word ptr PlayerBoxSpawnIndex
    mov ax, word ptr PlayerX
    mov dx, ax
    add ax, word ptr [bx-5CBDh]
    inc bx
    inc bx
    and bx, 0Fh
    mov word ptr PlayerBoxSpawnIndex, bx
    mov word ptr [di], ax
    cmp dx, ax
    mov dx, 0
    jge loc_7E15
    not dx
loc_7E15:
    mov word ptr [di+8], dx
    mov cl, 4
    mov ax, word ptr PlayerY
    sar ax, cl
    mov bh, al
    mov ax, word ptr [di]
    sar ax, cl
    mov bl, al
    add bh, 4
    mov bp, bx
    mov bx, 7F5Eh
    mov es, word ptr LevelSegment
    mov dh, byte ptr MapRows
    xor dl, dl
    mov ah, 0Ah
loc_7E3B:
    cmp bp, dx
    jae loc_7E5C
    mov al, byte ptr es:[bp]
    xlat
    or al, al
    je loc_7E5C
    mov al, byte ptr es:[bp-100h]
    xlat
    or al, al
    jne loc_7E5C
    mov al, byte ptr es:[bp-200h]
    xlat
    or al, al
    je loc_7E6C
loc_7E5C:
    sub bp, 100h
    cmp bp, 300h
    jl loc_7E6A
    dec ah
    jne loc_7E3B
loc_7E6A:
    jmp short loc_7E95
loc_7E6C:
    mov ax, bp
    mov al, ah
    xor ah, ah
    shl ax, cl
    mov word ptr [di+2], ax
    mov ax, word ptr [si+2]
    mov word ptr [di+4], ax
    mov word ptr [di+6], si
    mov byte ptr [si+4], 17h
    mov byte ptr [di+0Eh], 0
    mov word ptr [di+0Ah], 0
    mov al, byte ptr [si+5]
    mov byte ptr [di+0Fh], al
    clc
    ret
loc_7E95:
    stc
    ret

; Entity kind 9: clears entity +11h, spawns through SpawnChildWhenVisible, and then sets entity +4
; to (old | 5), or (old | 85h) on level 6. Out: CF from the spawn.
SpawnChildWithFlags:
    mov byte ptr [si+11h], 0
    mov al, byte ptr [si+4]
    push ax
    call SpawnChildWhenVisible
    pop ax
    jb loc_7EBE
    or al, 5
    cmp byte ptr ds:CurrentLevel, 6
    jne loc_7EB0
    or al, 80h
loc_7EB0:
    mov byte ptr [si+4], al
    clc
    ret

; Entity kinds 5..8: SpawnChildWhenVisible, then entity +4 = 5 (busy). Out: CF from the spawn.
SpawnChildLatched:
    call SpawnChildWhenVisible
    jb loc_7EBE
    mov byte ptr [si+4], 5
loc_7EBE:
    ret

; Entity kind 4: SpawnChildWhenVisible, then entity +4 = 5, +0Fh = 0, +10h = 0. Out: CF as spawn.
SpawnChildResetCounters:
    call SpawnChildWhenVisible
    jb loc_7ED7
    mov byte ptr [si+4], 5
    mov byte ptr [si+0Fh], 0
    mov al, byte ptr [si+0Eh]
    mov byte ptr [si+0Fh], 0
    mov byte ptr [si+10h], 0
loc_7ED7:
    ret

; Entity kind 3: SpawnChildWhenVisible, then entity +4 = 37h. Out: CF from the spawn.
SpawnChildLatchState37:
    call SpawnChildWhenVisible
    jb loc_7EE1
    mov byte ptr [si+4], 37h
loc_7EE1:
    ret

; Entity kind 2: if the entity point (+9 X word, +0Bh Y word, pixels) is in the camera window
; (IsInCameraWindow), allocates a child there with sprite +2, zero velocity, owner +0Fh copied from
; child +0Fh = entity +5; entity +4 = 5. Out: CF = 0 when spawned.
SpawnFixedChild:
    mov ax, word ptr [si+9]
    mov dx, word ptr [si+0Bh]
    call IsInCameraWindow
    jb loc_7F25
    call AllocChildRecord
    jb loc_7F25
    mov byte ptr [di+10h], 0
    mov word ptr ds:LastSpawnedChild, di
    mov ax, word ptr [si+9]
    mov word ptr [di], ax
    mov ax, word ptr [si+0Bh]
    mov word ptr [di+2], ax
    mov ax, word ptr [si+2]
    mov word ptr [di+4], ax
    mov word ptr [di+6], si
    mov byte ptr [si+4], 5
    xor ax, ax
    mov word ptr [di+0Ah], ax
    mov word ptr [di+8], ax
    mov byte ptr [di+0Eh], 0
    mov al, byte ptr [si+5]
    mov byte ptr [di+0Fh], al
    clc
loc_7F25:
    ret

; Entity kind 1: if the entity point (+9 X word, +0Bh Y word) is in the camera window, calls
; SpawnChildAtOwner and sets entity +4 = 17h. Out: CF = 0 when spawned, 1 when outside or full.
SpawnChildWhenVisible:
    mov ax, word ptr [si+9]
    mov dx, word ptr [si+0Bh]
    call IsInCameraWindow
    jb loc_7F6B

; Shared spawn tail: AllocChildRecord, then child X = entity +9 word, Y = entity +0Bh word, frame =
; entity +2 word, velocities zero, state 0, owner = entity (+6), child +0Fh = entity +5. Entity +4
; = 17h (busy, keep sprite). Sets LastSpawnedChild. Out: CF = 0 spawned, 1 when the pool is full.
SpawnChildAtOwner:
    call AllocChildRecord
    jb loc_7F6B
    mov byte ptr [di+10h], 0
    mov word ptr ds:LastSpawnedChild, di
    mov ax, word ptr [si+9]
    mov word ptr [di], ax
    mov ax, word ptr [si+0Bh]
    mov word ptr [di+2], ax
    mov ax, word ptr [si+2]
    mov word ptr [di+4], ax
    mov word ptr [di+6], si
    mov byte ptr [si+4], 17h
    mov word ptr [di+8], 0
    mov word ptr [di+0Ah], 0
    mov byte ptr [di+0Eh], 0
    mov al, byte ptr [si+5]
    mov byte ptr [di+0Fh], al
    clc
loc_7F6B:
    ret

; Entity kind 0: when the player is inside the entity tile box (+9 X tile, +0Ah Y tile, +0Bh width,
; +0Ch height), spawns a child at X = PlayerX +- 0C0h (the sign toggles with SpawnSideToggle) and
; Y = PlayerY - 0B0h, frame = entity +2. Entity +4 = 7 (busy). Out: CF = 0 when spawned.
SpawnDropOverPlayer:
    mov cl, 4
    mov ax, word ptr PlayerX
    sar ax, cl
    mov dx, word ptr [si+9]
    sub al, dl
    jb loc_7FD8
    cmp byte ptr [si+0Bh], al
    jb loc_7FD8
    mov ax, word ptr PlayerY
    sar ax, cl
    sub al, dh
    jb loc_7FD8
    cmp byte ptr [si+0Ch], al
    jb loc_7FD8
    call AllocChildRecord
    jb loc_7FD8
    mov byte ptr [di+10h], 0
    mov word ptr ds:LastSpawnedChild, di
    mov dx, 0C0h
    xor byte ptr SpawnSideToggle, 1
    je loc_7FA6
    neg dx
loc_7FA6:
    mov ax, word ptr PlayerX
    add ax, dx
    mov word ptr [di], ax
    mov ax, word ptr PlayerY
    sub ax, 0B0h
    mov word ptr [di+2], ax
    mov ax, word ptr [si+2]
    mov word ptr [di+4], ax
    mov word ptr [di+6], si
    mov byte ptr [si+4], 7
    mov byte ptr [di+0Eh], 0
    mov word ptr [di+0Ah], 0
    mov word ptr [di+8], 0
    mov al, byte ptr [si+5]
    mov byte ptr [di+0Fh], al
    clc
loc_7FD8:
    ret

; Emits a 3-dot rope (AllocDebrisRecord x3) for the owner in BX: anchor X = owner +9 word,
; Y = owner +0Bh word - 18h, angle byte = AL, distances s, 2s, 3s with s = DL sar 2 (signed
; byte shift: a length >= 80h gives negative steps). Preserves SI.
; In: BX = owner entity, AL = angle, DL = rope length. Out: three chain-dot records (no bound).
SpawnDebrisLine:
    sar dl, 1
    sar dl, 1
    mov ah, dl
    mov ch, dl
    mov bp, 3
loc_7FE4:
    call AllocDebrisRecord
    mov dx, word ptr [bx+9]
    mov word ptr [di], dx
    mov dx, word ptr [bx+0Bh]
    sub dx, 18h
    mov word ptr [di+2], dx
    mov byte ptr [di+5], ch
    mov byte ptr [di+4], al
    add ch, ah
    dec bp
    jne loc_7FE4
    ret

; Advances owner +7 (saturating at 0FFh) and returns CF = 1 while (owner+7) >> 2 < owner+6 (the
; period has not elapsed), CF = 0 when it has. In: BX = owner. Out: owner+7 incremented.
TickEntityTimer:
    add byte ptr [bx+7], 1
    sbb byte ptr [bx+7], 0
    mov al, byte ptr [bx+7]
    shr al, 1
    shr al, 1
    cmp al, byte ptr [bx+6]
    ret

; Returns DI = the first free record of the 20-record chain-dot pool at 7DE6h (6 bytes each,
; word +0 = FFFFh is free). No other register changes.
; Notes: there is no bound. Dots live one frame (UpdateEffectParticles frees the 20 records
;   after plotting), so 6 rope children (3 dots each) fit; a 7th in one frame runs past 7E5Eh
;   into SideTileClassTable/GroundTypeTable/... until a word FFFFh at a 6-byte step: with the
;   shipped level data that is ds:816Ah (inside TileForegroundGraphic), then 8170h, ...; those records are
;   never freed again and corrupt the table until ResetLevelState copies the template back.
AllocDebrisRecord:
    mov di, 7DE6h
loc_8017:
    cmp word ptr [di], -1
    je loc_8021
    add di, 6
    jmp short loc_8017
loc_8021:
    ret

; Tests a world point against the visible window: tile X - CameraCol in [-2, 22] and tile
; Y - CameraRow in [-2, 13] (16-px tiles, a two-tile margin on the left and top).
; In: AX = world X, DX = world Y. Out: CF = 0 inside, CF = 1 outside. BX, CX preserved.
IsInCameraWindow:
    mov cl, 4
    sar ax, cl
    sub ax, word ptr CameraCol
    cmp ax, 0FFFEh
    jl loc_8046
    cmp ax, 16h
    jg loc_8046
    sar dx, cl
    sub dx, word ptr CameraRow
    cmp dx, -2
    jl loc_8046
    cmp dx, 0Dh
    jg loc_8046
    clc
    ret
loc_8046:
    stc
    ret

; Moves the child script pointer (+0Ch) back to the previous negative (jump) word.
; In: SI = child. Out: +0Ch updated. BX is preserved.
ScriptStepBack:
    push bx
    mov bx, word ptr [si+0Ch]
loc_804C:
    dec bx
    dec bx
    cmp word ptr [bx], 0
    jge loc_804C
    mov word ptr [si+0Ch], bx
    pop bx
    ret

; Moves the child script pointer (+0Ch) forward past the next negative (jump) word.
; In: SI = child. Out: +0Ch updated. BX is preserved.
ScriptStepForward:
    push bx
    mov bx, word ptr [si+0Ch]
loc_805C:
    cmp word ptr [bx], 0
    jl loc_8065
    inc bx
    inc bx
    jmp short loc_805C
loc_8065:
    inc bx
    inc bx
    mov word ptr [si+0Ch], bx
    pop bx
    ret

; Allocates the lowest free child slot (4FD0h..50A7h, 12 slots; +4 = FFFFh is free). Out: CF = 0
; and DI = slot; CF = 1 when all 12 are used (the caller then does nothing). CX is preserved.
AllocChildRecord:
    push cx
    mov di, 4FD0h
    mov cx, 0Ch
loc_8073:
    cmp word ptr [di+4], -1
    je loc_8081
    add di, 12h
    loop loc_8073
    pop cx
    stc
    ret
loc_8081:
    pop cx
    clc
    ret

; Loads the child X and Y into AX and DX and falls into CullChildAt.
; In: SI = child, BX = owner.
CullChildFarFromPlayer:
    mov ax, word ptr [si]
    mov dx, word ptr [si+2]

; Removes a child that is too far from the player, unless it is dying or was drawn.
; In: SI = child, AX = X, DX = Y (child or owner anchor). Skipped when child state = 0FFh or
; child +5 & 20h (drawn on screen in the last DrawSpriteObjects pass). Far when
; |X - PlayerX| > 140h or |Y - PlayerY| > 12Ch (unsigned after abs; PlayerX/Y of the previous
; frame). Then state >= 0Ah takes the full death path (loc_7CFF: entity retired unless its keep
; flag 02h); lower states only free the child, clear owner flag 04h and owner+7 (respawnable).
CullChildAt:
    mov bx, word ptr [si+6]
    cmp byte ptr [si+0Eh], 0FFh
    je loc_80CA
    test byte ptr [si+5], 20h
    jne loc_80CA
    sub ax, word ptr PlayerX
    jns loc_80A0
    neg ax
loc_80A0:
    cmp ax, 140h
    ja loc_80B4
    mov ax, dx
    sub ax, word ptr PlayerY
    jns loc_80AF
    neg ax
loc_80AF:
    cmp ax, 12Ch
    jbe loc_80CA
loc_80B4:
    cmp byte ptr [si+0Eh], 0Ah
    jb loc_80BD
    jmp near ptr loc_7CFF
loc_80BD:
    mov word ptr [si+4], 0FFFFh
    and byte ptr [bx+4], 0FBh
    mov byte ptr [bx+7], 0
loc_80CA:
    ret

; Moves the script pointer of the record in DI (+0Ch) forward past the next word 7D00h.
; Notes: no bound on the scan. Callers are outside this region (lines 7351 and 8485).
SkipScriptToMarker:
    push si
    mov si, word ptr [di+0Ch]
loc_80CF:
    inc si
    inc si
    cmp word ptr [si], 7D00h
    jne loc_80CF
    inc si
    inc si
    mov word ptr [di+0Ch], si
    pop si
    ret

; Weapon hits on the boss: slot 4F0Ah (melee swing) then 4F2Eh.. (four thrown weapons) through
; CheckHazardHitsBoss; the first body hit only. Ignored (record kept) while
; |SpritePassCounter - BossHitTick| <= 16h. Else: BossHitTick, SFX 8, flash 40h on the five part
; slots (visual, one frame), PlayerAltModeFlag = 0, BossCounter + 1, BossEnergy -= the latched
; PlayerAttackPower. A negative result (sign test: exactly 0 is not a defeat) sets BossState 6
; and VelY = 0FF80h (record kept). Otherwise damage > 14h knocks the boss away from the player
; (VelX +-30h, VelY 0FFC0h or 0FF80h when falling, state 5); BossStateTimer = 0, record freed.
CheckBossHits:
    mov si, 4F0Ah
    call CheckHazardHitsBoss
    jb loc_80F7
    mov si, 4F2Eh
    mov cx, 4
loc_80EC:
    call CheckHazardHitsBoss
    jb loc_80F7
    add si, 12h
    loop loc_80EC
    ret
loc_80F7:
    mov ax, word ptr SpritePassCounter
    mov dx, ax
    sub ax, word ptr BossHitTick
    jns loc_8104
    neg ax
loc_8104:
    cmp ax, 16h
    jbe loc_8181
    mov word ptr BossHitTick, dx
    mov dx, 8
    call StartSoundEffect
    or byte ptr BossSlot103Flags, 40h
    or byte ptr BossSlot104Flags, 40h
    or byte ptr BossSlot105Flags, 40h
    or byte ptr BossSlot106Flags, 40h
    or byte ptr BossSlot107Flags, 40h
    mov byte ptr PlayerAltModeFlag, 0
    call IncrementBossCounter
    mov al, byte ptr PlayerAttackPower
    xor ah, ah
    sub word ptr BossEnergy, ax
    jns loc_814C
    mov byte ptr BossState, 6
    mov word ptr BossVelY, 0FF80h
    jmp short loc_8181
loc_814C:
    cmp al, 14h
    jbe loc_8176
    mov dx, 30h
    mov ax, word ptr PlayerX
    cmp word ptr BossX, ax
    jge loc_815E
    neg dx
loc_815E:
    mov word ptr BossVelX, dx
    mov ax, 0FFC0h
    cmp word ptr ds:BossVelY, 0
    jle loc_816E
    shl ax, 1
loc_816E:
    mov word ptr BossVelY, ax
    mov byte ptr BossState, 5
loc_8176:
    mov word ptr BossStateTimer, 0
    mov word ptr [si+4], 0FFFFh
loc_8181:
    ret

; One weapon record SI against the boss: an empty record (+4 = FFFFh) never hits. When part P3
; (BossGuardPartSlot) shows frame 19Ch or 19Dh (mask 1FFFh) and overlaps, the record is freed
; and CF = 0 (blocked). Otherwise CF = TestHitboxOverlap(SI, BossWeakPartSlot) (part P2).
CheckHazardHitsBoss:
    cmp word ptr [si+4], -1
    je loc_81B2
    mov di, word ptr ds:BossGuardPartSlot
    mov ax, word ptr [di+4]
    and ah, 1Fh
    cmp ax, 19Dh
    je loc_819C
    cmp ax, 19Ch
    jne loc_81A8
loc_819C:
    call TestHitboxOverlap
    jae loc_81A8
    mov word ptr [si+4], 0FFFFh
    jmp short loc_81B2
loc_81A8:
    mov di, word ptr ds:BossWeakPartSlot
    call TestHitboxOverlap
    ret

DeadStcReturn:
    stc
    ret
loc_81B2:
    clc
    ret

; Player against the boss parts (skipped while RespawnState != 0); uses the previous frame's
; part slots. P4 (BossStrikePartSlot) and P3 (BossGuardPartSlot) hurt via ApplyBossPartContact;
; a landing on P2 (BossWeakPartSlot, LandingFlag) bounces: PlayerVelY = 0FFC0h, or 0FF80h and
; SFX 3 while InputUp is set. Called from boss states 2 (up to the leap), 3 and 4 only.
CheckPlayerBossContact:
    cmp byte ptr ds:RespawnState, 0
    jne loc_81F2
    mov si, 4F1Ch
    mov di, word ptr ds:BossStrikePartSlot
    call ApplyBossPartContact
    mov di, word ptr ds:BossGuardPartSlot
    call ApplyBossPartContact
    mov di, word ptr ds:BossWeakPartSlot
    call TestHitboxOverlap
    jae loc_81F2
    cmp byte ptr ds:LandingFlag, 0
    je loc_81F2
    mov ax, 0FFC0h
    cmp byte ptr ds:InputUp, 0
    je loc_81EF
    mov ax, 0FF80h
    mov dx, 3
    call StartSoundEffect
loc_81EF:
    mov word ptr PlayerVelY, ax
loc_81F2:
    ret

; One boss part DI against the player: needs a live, drawn (+5 bit 20h) part that overlaps.
; BossCounter -= 4 - BossLevelFactor (a result with bit 7 set becomes 0), DrainPlayerEnergy,
; SFX 1, PlayerHurtTimer = 2Ch, AttackAnimLock = 0, PlayerVelY = 0FF80h, MotionShift = 3,
; PlayerVelX = +80h when PlayerX >= BossX else -80h, PlayerAirFlags = 0.
; Notes: no PlayerHurtTimer test: every overlapping frame drains again.
ApplyBossPartContact:
    cmp word ptr [di+4], -1
    je loc_81FF
    test byte ptr [di+5], 20h
    jne loc_8201
loc_81FF:
    jmp short loc_824C
loc_8201:
    call TestHitboxOverlap
    jae loc_824C
    mov al, 4
    sub al, byte ptr BossLevelFactor
    sub byte ptr BossCounter, al
    jns loc_8217
    mov byte ptr BossCounter, 0
loc_8217:
    call DrainPlayerEnergy
    mov dx, 1
    call StartSoundEffect
    mov byte ptr PlayerHurtTimer, 2Ch
    mov byte ptr AttackAnimLock, 0
    mov word ptr PlayerVelY, 0FF80h
    mov byte ptr MotionShift, 3
    mov ax, 80h
    mov dx, word ptr BossX
    cmp word ptr PlayerX, dx
    jge loc_8244
    neg ax
loc_8244:
    mov word ptr PlayerVelX, ax
    mov byte ptr PlayerAirFlags, 0
loc_824C:
    ret

; Takes one energy piece: EnergyPieces - 1; when it goes below 0 it is 5 again and Energy - 1;
; Energy below 0 calls TriggerPlayerRespawnCore (death). Always spawns one food piece
; (SpawnEffectBurst, frame 2046h, count 1) at (PlayerX, PlayerY - 30h) with velocity X +30h
; (EnergyPieces even) or -30h (odd) and Y -80h; the player can collect it again.
; Callers: boss part contact (every overlapping frame), level 5 contacts (1 or 3 calls).
; Out: EnergyPieces, Energy, one effect record.
DrainPlayerEnergy:
    push ax
    push cx
    push dx
    dec byte ptr EnergyPieces
    jns loc_8264
    mov byte ptr EnergyPieces, 5
    dec byte ptr Energy
    jns loc_8264
    call TriggerPlayerRespawnCore
loc_8264:
    mov ax, word ptr PlayerX
    mov word ptr EffectOriginX, ax
    mov ax, word ptr PlayerY
    sub ax, 30h
    mov word ptr EffectOriginY, ax
    mov cx, 1
    mov ax, 30h
    test byte ptr EnergyPieces, 1
    je loc_8282
    neg ax
loc_8282:
    mov dx, 0FF80h
    mov word ptr EffectFrame, 2046h
    call SpawnEffectBurst
    pop dx
    pop cx
    pop ax
    ret
loc_8292:
    jmp near ptr loc_83CE

; Per-frame player contact pass. Tests the 12 render slots at 4FD0h, then 52 records from
; 50A8h (the 32-record effect pool, then 20 draw-list records at 52E8h), against the player
; record (PlayerX/PlayerY, slot 4F1Ch). Each contact starts
; a stomp, hurt, pickup or hazard reaction, sometimes through SpawnEffectBurst and
; SpawnDebrisElement.
; While PlayerHurtTimer (PlayerHurtTimer) is nonzero the slot loop is skipped and only the pool runs.
; In: DS = DATA. Reads PlayerX, PlayerY, PlayerVelX, PlayerVelY, CurrentLevel and the slot records.
; Out: none. Slot and pool records, PlayerX/PlayerY, score and sound effects may change.
; Notes: slot record (18 bytes): +0 X, +2 Y, +4 frame word (FFFFh = free), +5 flags (20h active,
;   40h hit this frame), +6 sprite-def pointer ([bx+4] & 10h = not a contact), +0Eh state
;   (0FFh = dead), +0Fh hit points. Pool records keep an owner link at +9 (FFFFh = none).
;   Pool dispatch key = frame & 1FFFh; the frame codes are level-specific sprite numbers.
;   Called once per frame from the main loop (MODULE1 0232).
ProcessPlayerContacts:
    cmp byte ptr ds:PlayerHurtTimer, 0
    je loc_829F
    jmp near ptr loc_83D7
loc_829F:
    mov si, 4F1Ch
    mov di, 4FD0h
    mov cx, 0Ch
loc_82A8:
    cmp word ptr [di+4], -1
    je loc_8292
    test byte ptr [di+5], 20h
    je loc_8292
    mov bx, word ptr [di+6]
    test byte ptr [bx+4], 10h
    jne loc_8292
    cmp byte ptr [di+0Eh], 0FFh
    je loc_8292
    call TestHitboxOverlap
    jae loc_8292
    cmp word ptr ds:EnemyTransformTimer, 0
    je loc_82D5
    call DestroyObjectWithDebris
    jmp near ptr loc_83CE
loc_82D5:
    cmp byte ptr ds:LandingFlag, 0
    jne loc_82DF
    jmp near ptr loc_838A
loc_82DF:
    cmp byte ptr ds:PlayerVelYHigh, 0
    jge loc_82E9
    jmp near ptr loc_838A
loc_82E9:
    cmp byte ptr ds:PlayerAirFlags, 0
    je loc_8348
    cmp word ptr ds:PlayerVelY, 20h
    jle loc_8343
    mov al, byte ptr [di+10h]
    and al, 3
    mov dl, al
    cbw
    shl ax, 1
    add ax, 52h
    call SpawnDebrisElement
    or byte ptr [di+5], 40h
    cmp dl, 2
    jne loc_8340
    mov byte ptr [di+0Eh], 0FFh
    call SkipScriptToMarker
    mov bx, word ptr [di+6]
    and byte ptr [bx+4], 0F7h
    mov word ptr [di+0Ah], 0FF38h
    mov ax, word ptr PlayerVelY
    or ax, ax
    jns loc_832C
    neg ax
loc_832C:
    mov dx, word ptr PlayerX
    cmp word ptr [di], dx
    jg loc_8336
    neg ax
loc_8336:
    mov dx, ax
    shl dx, 1
    add ax, dx
    mov word ptr [di+8], ax
    ret
loc_8340:
    inc byte ptr [di+10h]
loc_8343:
    mov ax, 0FFA0h
    jmp short loc_837A
loc_8348:
    mov dx, 3
    call StartSoundEffect
    mov al, byte ptr [di+10h]
    shr al, 1
    shr al, 1
    cmp al, 0Bh
    je loc_836D
    add byte ptr [di+10h], 4
    inc ax
    mov bx, ax
    shr al, 1
    jb loc_836D
    xor bh, bh
    mov ax, word ptr [bx-5C1Bh]
    call SpawnDebrisElement
loc_836D:
    mov ax, 0FFC0h
    cmp byte ptr ds:InputUp, 0
    je loc_837A
    mov ax, 0FF20h
loc_837A:
    mov word ptr PlayerVelY, ax
    mov byte ptr FallCounter, 0
    mov ax, word ptr LandingDepth
    sub word ptr PlayerY, ax
    ret
loc_838A:
    mov dx, 9
    call StartSoundEffect
    mov di, word ptr [di+6]
    and byte ptr [di+4], 0FEh
    mov byte ptr PlayerHurtTimer, 2Ch
    mov byte ptr AttackAnimLock, 0
    mov word ptr PlayerVelY, 0FF80h
    mov ax, word ptr PlayerVelX
    shl ax, 1
    shl ax, 1
    neg ax
    mov word ptr PlayerVelX, ax
    mov byte ptr PlayerAirFlags, 0
    cmp byte ptr ds:PlayerAltModeFlag, 0
    mov byte ptr PlayerAltModeFlag, 0
    jne loc_83CD
    dec byte ptr Energy
    jns loc_83CD
    call TriggerPlayerRespawnCore
loc_83CD:
    ret
loc_83CE:
    add di, 12h
    dec cx
    je loc_83D7
    jmp near ptr loc_82A8
; Pickup pass: 32 effect-pool records (50A8h) then 20 draw-list records (52E8h). Eligible: frame
; != FFFFh, lifetime +0Ch <= 0BCh (signed), drawn last frame (+5 bit 20h), overlapping the
; player; frames 0E5h, 12Ch, 132h, 134h, 136h never. The frame is taken (+4 = FFFFh) and
; dispatched by type = (frame & 1FFFh) - 35h (items spec). A source is freed only by handlers
; that write its frame through the owner link +9; otherwise the item reappears next frame.
loc_83D7:
    mov si, 50A8h
    mov di, 4F1Ch
    mov cx, 34h
loc_83E0:
    cmp word ptr [si+4], -1
    jne loc_83E9
    jmp near ptr loc_860E
loc_83E9:
    cmp word ptr [si+0Ch], 0BCh
    jle loc_83F3
    jmp near ptr loc_860E
loc_83F3:
    test byte ptr [si+5], 20h
    jne loc_83FC
    jmp near ptr loc_860E
loc_83FC:
    call TestHitboxOverlap
    jb loc_8404
    jmp near ptr loc_860E
loc_8404:
    mov ax, word ptr [si+4]
    and ah, 1Fh
    cmp ax, 0E5h
    jne loc_8412
loc_840F:
    jmp near ptr loc_860E
loc_8412:
    cmp ax, 12Ch
    je loc_840F
    cmp ax, 132h
    je loc_840F
    cmp ax, 134h
    je loc_840F
    cmp ax, 136h
    je loc_840F
    mov ax, 0FFFFh
    xchg word ptr [si+4], ax
    mov word ptr EffectFrame, ax
    and ah, 1Fh
    cmp ax, 1CAh
    jne loc_843A
    jmp near ptr loc_8618
loc_843A:
    cmp ax, 1CBh
    jne loc_8442
    jmp near ptr loc_8618
loc_8442:
    sub ax, 35h
    cmp ax, 91h
    jne loc_844D
    jmp near ptr loc_885F
loc_844D:
    cmp word ptr ds:PlayerY, 20h
    jle loc_845C
    cmp ax, 0E2h
    jne loc_845C
    jmp near ptr loc_882A
loc_845C:
    cmp ax, 102h
    jne loc_8464
    jmp near ptr loc_8859
loc_8464:
    cmp ax, 0E4h
    jne loc_846C
    jmp near ptr loc_87FD
loc_846C:
    cmp ax, 0AEh
    jne loc_8474
    jmp near ptr loc_87E6
loc_8474:
    cmp ax, 0Dh
    jne loc_847C
    jmp near ptr loc_87AE
loc_847C:
    cmp ax, 0B6h
    jne loc_8484
    jmp near ptr loc_87BC
loc_8484:
    cmp ax, 2Ch
    jne loc_848C
    jmp near ptr loc_87CA
loc_848C:
    cmp ax, 0E0h
    jne loc_8494
    jmp near ptr loc_87D8
loc_8494:
    cmp ax, 14h
    ja loc_849C
    jmp near ptr loc_85DA
loc_849C:
    cmp ax, 2Ch
    ja loc_84A4
    jmp near ptr loc_8524
loc_84A4:
    cmp ax, 32h
    ja loc_84AC
    jmp near ptr loc_854F
loc_84AC:
    cmp ax, 40h
    ja loc_84B4
    jmp near ptr loc_8582
loc_84B4:
    cmp ax, 4Ah
    jbe loc_850A
    cmp ax, 0A6h
    ja loc_84C1
    jmp near ptr loc_85B0
loc_84C1:
    cmp ax, 0ADh
    je loc_84F6
    cmp ax, 0A7h
    je loc_84D0
    cmp ax, 0A8h
    jne loc_84D3
loc_84D0:
    jmp near ptr loc_864F
loc_84D3:
    cmp ax, 0A9h
    jne loc_84DB
    jmp near ptr loc_86B7
loc_84DB:
    cmp ax, 0AAh
    jne loc_84E3
    jmp near ptr loc_870A
loc_84E3:
    cmp ax, 0B5h
    jne loc_84EB
    jmp near ptr loc_876C
loc_84EB:
    cmp ax, 0B4h
    jne loc_84F3
    jmp near ptr loc_8790
loc_84F3:
    jmp near ptr loc_860E
loc_84F6:
    cmp byte ptr ds:Energy, 3
    jae loc_8509
    inc byte ptr Energy
    mov dx, 4
    call StartSoundEffect
    jmp short loc_853F
loc_8509:
    ret
loc_850A:
    mov dx, 8
    call StartSoundEffect
    cmp byte ptr ds:PlayerAltModeFlag, 0
    jne loc_84F3
    mov byte ptr PlayerAltModeFlag, 1
    mov ax, 0FFFFh
    mov byte ptr CurrentAnimId, al
    jmp short loc_853F
loc_8524:
    mov dx, 8
    call StartSoundEffect
    sub ax, 27h
    jb loc_84F3
    cmp al, 4
    ja loc_84F3
    push cx
    mov cl, al
    mov al, 1
    shl al, cl
    or byte ptr BonusLetterMask, al
    pop cx
loc_853F:
    mov bx, word ptr [si+9]
    cmp bx, -1
    je loc_854C
    mov word ptr [bx+4], 0FFFFh
loc_854C:
    jmp near ptr loc_860E
; Key items 2Dh..32h: KeyItemMask (SpecialItemMask) bit type - 2Dh. 2Eh turns every dormant exit
; source (frame 116h) into an open exit (117h). Bits 3..5 together are consumed by ApplyCollectionRewards.
loc_854F:
    mov dx, 8
    call StartSoundEffect
    sub ax, 2Dh
    push cx
    push si
    mov cl, al
    mov al, 1
    shl al, cl
    or byte ptr SpecialItemMask, al
    cmp cl, 1
    jne loc_857E
    mov si, 8F1Dh
    mov cx, 46h
loc_856F:
    cmp word ptr [si+4], 116h
    jne loc_8579
    inc word ptr [si+4]
loc_8579:
    add si, 7
    loop loc_856F
loc_857E:
    pop si
    pop cx
    jmp short loc_853F
; Big bonus 33h..40h: a record whose +0Eh (Y velocity) is 80h or more bounces (velocity negated,
; X velocity +-20h at random, frame restored) instead of being collected; otherwise tally item.
; Types 33h..38h would index before ItemTallyCounts; no level or code produces them.
loc_8582:
    mov dx, 4
    call StartSoundEffect
    mov bx, word ptr [si+0Eh]
    cmp bx, 80h
    jl loc_85B6
    neg word ptr [si+0Eh]
    call NextWindRandom
    test al, 1
    mov ax, 20h
    je loc_85A5
    neg ax
    mov byte ptr ShakeMagnitude, 7
loc_85A5:
    mov word ptr [si+6], ax
    mov ax, word ptr EffectFrame
    mov word ptr [si+4], ax
    jmp short loc_860E
loc_85B0:
    mov dx, 8
    call StartSoundEffect
; Tally item: ItemTallyCounts[type - 39h] + 1, ItemTotal + 1, popup 4Ah + BonusItemClass (adds
; its points at once), LevelItemsCollected + 1 for a placed item. The source is freed only by
; SpawnDebrisElement, i.e. only when a debris record was free (quirk: full pool = re-collect).
loc_85B6:
    sub ax, 39h
    mov bx, ax
    inc byte ptr [bx+ItemTallyCounts]
    inc word ptr ItemTotal
    mov al, byte ptr [bx-5C8Bh]
    xor ah, ah
    add ax, 4Ah
    mov bx, word ptr [si+9]
    cmp bx, -1
    je loc_85D8
    inc word ptr LevelItemsCollected
loc_85D8:
    jmp short loc_860B
loc_85DA:
    mov dx, 8
    call StartSoundEffect
    mov bx, word ptr [si+9]
    cmp bx, -1
    je loc_85ED
    mov word ptr [bx+4], 0FFFFh
loc_85ED:
    inc byte ptr EnergyPieces
    cmp byte ptr ds:EnergyPieces, 6
    jb loc_860E
    cmp byte ptr ds:Energy, 3
    je loc_860E
    inc byte ptr Energy
    mov byte ptr EnergyPieces, 0
    mov ax, 0E2h
loc_860B:
    call SpawnDebrisElement
loc_860E:
    add si, 12h
    dec cx
    je loc_8617
    jmp near ptr loc_83E0
loc_8617:
    ret
loc_8618:
    cmp byte ptr ds:Energy, 1
    jae loc_8624
    call TriggerPlayerRespawnCore
    jmp short loc_860E
loc_8624:
    mov dx, 1
    call StartSoundEffect
    mov byte ptr PlayerHurtTimer, 2Ch
    mov byte ptr SubAnimKey, 0
    mov byte ptr CurrentAnimId, 8
    dec byte ptr Energy
    mov al, byte ptr Energy
    push ax
    mov byte ptr Energy, 1
    call SpawnPlayerBurst
    pop ax
    mov byte ptr Energy, al
    jmp short loc_860E
loc_864F:
    mov dx, 1
    call StartSoundEffect
    mov byte ptr PlayerHurtTimer, 2Ch
    mov byte ptr SubAnimKey, 0
    mov byte ptr CurrentAnimId, 8
    call SpawnPlayerBurst
    mov byte ptr ShakeMagnitude, 7
    mov bx, word ptr [si+9]
    cmp bx, -1
    je loc_8679
    mov word ptr [bx+4], 0FFFFh
loc_8679:
    mov ax, 0E4h
    jmp short loc_860B

; Fires the player's burst: 6 * Energy + EnergyPieces particles from the player position.
; In: Energy (charge count), EnergyPieces (phase counter). Out: nothing when the count is 0;
;   otherwise Energy = 0, EnergyPieces = 0 and SpawnEffectBurst has run (frame 2046h,
;   seeds AX = 30h, DX = FF80h).
; Notes: origin is (PlayerX, PlayerY - 30h). Preserves CX. Callers are in ProcessPlayerContacts
;   (loc_8618 sets Energy = 1 around the call; loc_864F calls it directly).
SpawnPlayerBurst:
    push cx
    mov ax, word ptr PlayerX
    mov word ptr EffectOriginX, ax
    mov ax, word ptr PlayerY
    sub ax, 30h
    mov word ptr EffectOriginY, ax
    mov al, 6
    mul byte ptr Energy
    mov cx, ax
    add cl, byte ptr EnergyPieces
    je loc_86B5
    mov ax, 30h
    mov dx, 0FF80h
    mov byte ptr Energy, 0
    mov byte ptr EnergyPieces, 0
    mov word ptr EffectFrame, 2046h
    call SpawnEffectBurst
loc_86B5:
    pop cx
    ret
loc_86B7:
    mov dx, 0
    call StartSoundEffect
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov di, 4FD0h
    mov cx, 0Ch
loc_86CC:
    cmp word ptr [di+4], -1
    je loc_86E4
    mov bx, word ptr [di+6]
    test byte ptr [bx+4], 10h
    jne loc_86E4
    test byte ptr [di+5], 20h
    je loc_86E4
    call DestroyObjectWithDebris
loc_86E4:
    add di, 12h
    loop loc_86CC
    mov byte ptr ShakeMagnitude, 9
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    mov bx, word ptr [si+9]
    cmp bx, -1
    je loc_8704
    mov word ptr [bx+4], 0FFFFh
loc_8704:
    mov ax, 0E6h
    jmp near ptr loc_860B
loc_870A:
    mov dx, 0
    call StartSoundEffect
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    mov di, 4FD0h
    mov cx, 0Ch
loc_871F:
    cmp word ptr [di+4], -1
    je loc_874B
    mov bx, word ptr [di+6]
    test byte ptr [bx+4], 10h
    jne loc_874B
    test byte ptr [di+5], 20h
    je loc_874B
    mov ax, word ptr [di]
    mov word ptr EffectOriginX, ax
    mov ax, word ptr [di+2]
    mov word ptr EffectOriginY, ax
    mov byte ptr [di+0Eh], 0FFh
    mov word ptr [di+4], 0FFFFh
    call SpawnFourDebrisParticles
loc_874B:
    add di, 12h
    loop loc_871F
    pop bp
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    mov bx, word ptr [si+9]
    cmp bx, -1
    je loc_8766
    mov word ptr [bx+4], 0FFFFh
loc_8766:
    mov ax, 0E7h
    jmp near ptr loc_860B
loc_876C:
    cmp byte ptr ds:LightsOffFlag, 1
    je loc_878D
    mov dx, 1
    call StartSoundEffect
    mov byte ptr FadeInActive, 0
    mov byte ptr FadeOutActive, 1
    mov byte ptr PaletteFadeStep, 0
    mov byte ptr LightsOffFlag, 1
loc_878D:
    jmp near ptr loc_853F
loc_8790:
    cmp byte ptr ds:LightsOffFlag, 0
    je loc_87AB
    mov byte ptr FadeOutActive, 0
    mov byte ptr FadeInActive, 1
    mov byte ptr PaletteFadeStep, 0
    mov byte ptr LightsOffFlag, 0
loc_87AB:
    jmp near ptr loc_853F
loc_87AE:
    mov dx, 8
    call StartSoundEffect
    mov byte ptr PlayerWeaponType, 0
    jmp near ptr loc_853F
loc_87BC:
    mov dx, 8
    call StartSoundEffect
    mov byte ptr PlayerWeaponType, 1
    jmp near ptr loc_853F
loc_87CA:
    mov dx, 8
    call StartSoundEffect
    mov byte ptr PlayerWeaponType, 2
    jmp near ptr loc_853F
loc_87D8:
    mov dx, 8
    call StartSoundEffect
    mov byte ptr PlayerWeaponType, 3
    jmp near ptr loc_853F
loc_87E6:
    mov dx, 4
    call StartSoundEffect
    call IncrementPlayerLives
    push si
    mov ax, 0E3h
    mov si, 4F1Ch
    call SpawnDebrisElement
    pop si
    jmp near ptr loc_853F
; Checkpoint (type 0E4h, frame 119h): CheckpointX/Y = PlayerX/Y; every source 118h -> 119h, then
; this source 119h -> 118h (one used checkpoint at a time). Returns: ends the pickup pass.
loc_87FD:
    mov ax, word ptr PlayerX
    mov word ptr CheckpointX, ax
    mov ax, word ptr PlayerY
    mov word ptr CheckpointY, ax
    mov di, 8F1Dh
    mov cx, 46h
loc_880F:
    cmp word ptr [di+4], 118h
    jne loc_8819
    inc word ptr [di+4]
loc_8819:
    add di, 7
    loop loc_880F
    mov bx, word ptr [si+9]
    cmp bx, -1
    je loc_8829
    dec word ptr [bx+4]
loc_8829:
    ret
; Open exit (type 0E2h, only with PlayerY > 20h): CurrentLevel 2 -> 0Ch, 0Dh -> 2, 6 -> 0Eh,
; 0Fh -> 6 (each test reads the level before any write); LevelEndMode = 1; ends the pass.
loc_882A:
    mov al, byte ptr CurrentLevel
    cmp al, 2
    jne loc_8838
    mov byte ptr CurrentLevel, 0Ch
    jmp short loc_8841
loc_8838:
    cmp al, 0Dh
    jne loc_8841
    mov byte ptr CurrentLevel, 2
loc_8841:
    cmp al, 6
    jne loc_884A
    mov byte ptr CurrentLevel, 0Eh
loc_884A:
    cmp al, 0Fh
    jne loc_8853
    mov byte ptr CurrentLevel, 6
loc_8853:
    mov byte ptr LevelEndMode, 1
    ret
; Warp (type 102h, frame 137h): LevelEndMode = 0FFh; ends the pass.
loc_8859:
    mov byte ptr LevelEndMode, 0FFh
    ret
loc_885F:
    push cx
    push si
    mov si, 6EA9h
    mov cx, 14h
loc_8867:
    mov byte ptr [si+7], 7
    add si, 8
    loop loc_8867
    pop si
    pop cx
    jmp near ptr loc_85B0

; Spawns one score popup / pickup sprite (frame AX) at the source record's position in the
; 16-slot pool at 5450h (lowest free first). Frames 4Ah..5Ah also add BonusPointTable[AX-4Ah]
; to ScoreLow/ScoreHigh, before the pool search, so a full pool still scores.
; In: AX = frame, SI = source record. Out: LastDebrisSlot = the new slot (unchanged when the
;   pool is full: callers then patch a stale slot); flags clobbered, other registers kept.
; Notes: lifetime +0Ch = 2Ch. A source at or above 50A8h (effect pool or draw list) has its
;   owner record (+9, unless FFFFh) marked dead (+4 = FFFFh): the picked-up item source.
SpawnDebrisElement:
    push di
    push cx
    push ax
    push bx
    mov bx, ax
    sub bx, 4Ah
    jb loc_8894
    cmp bx, 10h
    ja loc_8894
    shl bx, 1
    mov bx, word ptr [bx-5CADh]
    add word ptr ScoreLow, bx
    adc word ptr ScoreHigh, 0
loc_8894:
    mov cx, 10h
    mov di, 5450h
loc_889A:
    cmp word ptr [di+4], -1
    je loc_88A7
    add di, 12h
    loop loc_889A
    jmp short loc_88D2
loc_88A7:
    mov word ptr [di+4], ax
    mov ax, word ptr [si]
    mov word ptr [di], ax
    mov ax, word ptr [si+2]
    mov word ptr [di+2], ax
    mov word ptr [di+0Ch], 2Ch
    mov word ptr ds:LastDebrisSlot, di
    cmp si, 50A8h
    jb loc_88D2
    push di
    mov di, word ptr [si+9]
    cmp di, -1
    je loc_88D1
    mov word ptr [di+4], 0FFFFh
loc_88D1:
    pop di
loc_88D2:
    pop bx
    pop ax
    pop cx
    pop di
    ret

; Runs the follower slots: the slot before the player at 4F0Ah (only while PlayerAltModeFlag is 0) and the
; four records at 4F2Eh with stride 12h. Each active one is tested for an object hit
; (ApplyFollowerHitToObjects) and for a cell-change record (TriggerCellChangeGroup).
; In: DS = DATA. Out: PlayerVelY = FFB0h when the 4F0Ah slot hits an object or reveals a secret
;   cell while PlayerVelY != 0.
; Notes: FollowerOverlapMode (FollowerOverlapMode) is 1 during the scan, so TestHitboxOverlap uses the
;   follower test; it is reset to 0 at exit.
UpdateFollowerSlots:
    mov si, 4F2Eh
    mov cx, 4
    mov byte ptr FollowerOverlapMode, 1
loc_88E2:
    cmp word ptr [si+4], -1
    je loc_88F0
    call ApplyFollowerHitToObjects
    jb loc_88F0
    call TriggerCellChangeGroup
loc_88F0:
    add si, 12h
    loop loc_88E2
    cmp byte ptr ds:PlayerAltModeFlag, 0
    jne loc_891C
    mov si, 4F0Ah
    cmp word ptr [si+4], -1
    je loc_891C
    call ApplyFollowerHitToObjects
    jb loc_890F
    call TriggerCellChangeGroup
    jae loc_891C
loc_890F:
    cmp word ptr ds:PlayerVelY, 0
    je loc_891C
    mov word ptr PlayerVelY, 0FFB0h
loc_891C:
    mov byte ptr FollowerOverlapMode, 0
    ret

; Builds the ambient effect draw list at 52E8h (18-byte records, FFFFh frame = end) from the 70
; effect sources at 8F1Dh (7 bytes each: +0 X, +2 Y, +4 frame or FFFFh free, +6 sway byte).
; Sources inside the camera window (cell column offset 0..16h, row offset 0..2Bh) are copied, at
; most 20. Each emitted source's Y advances by a sway value kept in +6 (stepped on even
; SpritePassCounter).
; In: CameraCol, CameraRow, SpritePassCounter. Out: draw list written; sources updated in place.
; Notes: writes a FFFFh frame word into every unused list slot up to the 20-record limit.
;   Each list record stores its source pointer at +9.
BuildEffectDrawList:
    mov di, 52E8h
    mov si, 8F1Dh
    mov dx, 46h
    mov bx, 14h
    mov cl, 4
loc_8930:
    cmp word ptr [si+4], -1
    je loc_898C
    mov ax, word ptr [si]
    sar ax, cl
    sub ax, word ptr CameraCol
    jb loc_898C
    cmp ax, 16h
    jg loc_898C
    mov ax, word ptr [si+2]
    sar ax, cl
    sub ax, word ptr CameraRow
    jb loc_898C
    cmp ax, 2Bh
    jg loc_898C
    mov ax, word ptr [si]
    mov word ptr [di], ax
    xor ax, ax
    test byte ptr SpritePassCounter, 1
    jne loc_8974
    mov al, byte ptr [si+6]
    cbw
    inc ax
    mov byte ptr [si+6], al
    cmp al, 4
    jl loc_8974
    neg ax
    inc ax
    mov byte ptr [si+6], al
loc_8974:
    add ax, word ptr [si+2]
    mov word ptr [si+2], ax
    mov word ptr [di+2], ax
    mov ax, word ptr [si+4]
    mov word ptr [di+4], ax
    mov word ptr [di+9], si
    add di, 12h
    dec bx
    je loc_899D
loc_898C:
    add si, 7
    dec dx
    jne loc_8930
loc_8992:
    mov word ptr [di+4], 0FFFFh
    add di, 12h
    dec bx
    jne loc_8992
loc_899D:
    ret

; Secret cells hit by the follower at SI (player projectile or attack slot): every pending record
; of the 80 at 8C8Dh with |column - (X sar 4)| <= 1 (8-bit, wraps) and |row*16 - (Y - 16)| < 16
; kills the follower and is ticked (TickCellChangeTimer) in table order. The first due record
; starts a flood fill: CellChangeMarks cleared, every pending record within one row and column
; (8-bit differences) of a revealed cell is revealed in turn (explicit stack), ignoring their
; own counters. Out: CF = 1 after a reveal, CF = 0 otherwise (the follower may still be killed).
TriggerCellChangeGroup:
    push cx
    mov di, 8C8Dh
    mov cl, 4
    mov ax, word ptr [si]
    sar ax, cl
    mov bp, word ptr [si+2]
    sub bp, 10h
    mov cx, 50h
loc_89B1:
    mov dx, word ptr [di+3]
    cmp dx, -1
    jne loc_89BC
    jmp near ptr loc_8A4E
loc_89BC:
    mov bl, dl
    sub bl, al
    jns loc_89C4
    neg bl
loc_89C4:
    cmp bl, 1
    jbe loc_89CC
    jmp near ptr loc_8A4E
loc_89CC:
    mov bl, dh
    xor bh, bh
    shl bx, 1
    shl bx, 1
    shl bx, 1
    shl bx, 1
    sub bx, bp
    jns loc_89DE
    neg bx
loc_89DE:
    cmp bx, 10h
    jae loc_8A4E
    mov word ptr [si+4], 0FFFFh
    mov dx, word ptr [di+3]
    call TickCellChangeTimer
    jae loc_8A4E
    mov ax, ds
    mov es, ax
    mov cx, 50h
    mov di, 0A2A8h
    mov al, 0
    rep stosb
    mov bp, sp
loc_8A00:
    mov cx, 50h
    mov si, 8C8Dh
loc_8A06:
    mov ax, word ptr [si+3]
    cmp ax, 0FFFFh
    je loc_8A3F
    cmp ax, dx
    je loc_8A3F
    sub al, dl
    jns loc_8A18
    neg al
loc_8A18:
    cmp al, 1
    ja loc_8A3F
    sub ah, dh
    jns loc_8A22
    neg ah
loc_8A22:
    cmp ah, 1
    ja loc_8A3F
    mov di, 50h
    sub di, cx
    cmp byte ptr [di-5D58h], 0
    jne loc_8A3F
    inc byte ptr [di-5D58h]
    push word ptr [si+3]
    mov di, si
    call ApplyCellChangeRecord
loc_8A3F:
    add si, 5
    loop loc_8A06
    cmp sp, bp
    je loc_8A4B
    pop dx
    jmp short loc_8A00
loc_8A4B:
    pop cx
    stc
    ret
loc_8A4E:
    add di, 5
    dec cx
    je loc_8A57
    jmp near ptr loc_89B1
loc_8A57:
    clc
    pop cx
    ret

; One hit on the cell-change record at DI; emits the hit spark first. +2 selects the mode:
; 80h..0FFh armed: decrement, no rate limit; at 80h -> 7Fh a random bonus item (frame 6Fh..75h)
;   appears 70h px above the cell and the cell is revealed; above that CF = 1 without revealing
;   the record itself (its neighbours are flooded by the caller).
; Others are rate limited: ignored (CF = 0) unless |SpritePassCounter word - LastEffectTick| >= 6.
; 40h: rock burst (2) and debris toward the attacker (0E5h x4; level 8: 136h x2, quirk: CX is
;   not reloaded on that branch), revealed.
; 41h..7Fh: rock burst (4), +2 - 1, CF = 0. 00h..3Fh: one random item particle (RandomDebrisFrame),
;   +2 - 1, revealed when +2 was 0.
; In: DI = record, DX = its cell, SI = follower. Out: CF = 1 due, CF = 0 not due.
TickCellChangeTimer:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    push dx
    mov cl, 4
    mov ax, word ptr [di+3]
    mov dl, ah
    xor dh, dh
    shl dx, cl
    xor ah, ah
    shl ax, cl
    add ax, 8
    add dx, 0Ch
    call EmitPlayerTrailAt
    pop dx
    test byte ptr [di+2], 80h
    je loc_8AB1
    dec byte ptr [di+2]
    jns loc_8A8B
    jmp near ptr loc_8BE8
loc_8A8B:
    push cx
    push dx
    call SetEffectOriginFromRecord
loc_8A90:
    call NextWindRandom
    and ax, 7
    je loc_8A90
    add ax, 6Eh
    mov word ptr EffectFrame, ax
    mov ax, 0
    mov dx, 0
    sub word ptr EffectOriginY, 70h
    call SpawnEffectBurst
    pop dx
    pop cx
    jmp near ptr loc_8B77
loc_8AB1:
    mov ax, word ptr SpritePassCounter
    push ax
    sub ax, word ptr LastEffectTick
    jns loc_8ABD
    neg ax
loc_8ABD:
    cmp ax, 6
    jae loc_8AC6
    pop ax
    jmp near ptr loc_8BEB
loc_8AC6:
    pop word ptr LastEffectTick
    push dx
    push cx
    call SetEffectOriginFromRecord
    test byte ptr [di+2], 40h
    je loc_8B40
    cmp byte ptr [di+2], 40h
    jne loc_8B19
    mov byte ptr [di+2], 0
    mov cx, 132h
    mov al, byte ptr CurrentLevel
    cmp al, 3
    je loc_8AF7
    mov cx, 12Ch
    cmp al, 7
    je loc_8AF7
    cmp al, 6
    je loc_8AF7
    mov cx, 134h
loc_8AF7:
    mov word ptr EffectFrame, cx
    mov ax, 20h
    mov dx, 0FFD0h
    mov cx, 2
    call SpawnEffectBurst
    mov ax, 136h
    cmp byte ptr ds:CurrentLevel, 8
    je loc_8B43
    mov ax, 0E5h
    mov cx, 4
    jmp short loc_8B43
loc_8B19:
    mov cx, 132h
    mov al, byte ptr CurrentLevel
    cmp al, 3
    je loc_8B31
    mov cx, 12Ch
    cmp al, 7
    je loc_8B31
    cmp al, 6
    je loc_8B31
    mov cx, 134h
loc_8B31:
    mov word ptr EffectFrame, cx
    mov ax, 30h
    mov dx, 0FFA0h
    mov cx, 4
    jmp short loc_8B61
loc_8B40:
    call RandomDebrisFrame
loc_8B43:
    mov word ptr EffectFrame, ax
    mov ax, 30h
    cmp si, 4F1Ch
    jae loc_8B56
    cmp word ptr ds:PlayerFacing, 0
    jmp short loc_8B5A
loc_8B56:
    cmp word ptr [si+6], 0
loc_8B5A:
    jl loc_8B5E
    neg ax
loc_8B5E:
    mov dx, 0FF90h
loc_8B61:
    call SpawnEffectBurst
    pop cx
    pop dx
    sub byte ptr [di+2], 1
    jb loc_8B77
    jmp short loc_8BEB

; Reveals the record at DI: SecretCellsRevealed + 1, +3 = FFFFh, the map cell gets +1 and is
; redrawn when inside the 20x12 view (BlitTileToRing, AnimVisibleFlag, GridDirtyFlag,
; PrevCameraCol = 55AAh). Out: CF = 1 always. loc_8B77 is also TickCellChangeTimer's tail (that
; caller pushes its own registers first).
ApplyCellChangeRecord:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
loc_8B77:
; shared tail: TickCellChangeTimer jumps here after pushing its own registers; this entry
; applies the record and always exits with CF = 1 through loc_8BE8.
    inc word ptr SecretCellsRevealed
    mov ax, 0FFFFh
    xchg word ptr [di+3], ax
    mov bl, byte ptr [di+1]
    mov es, word ptr LevelSegment
    mov di, ax
    mov byte ptr es:[di], bl
    sub al, byte ptr CameraCol
    jb loc_8BE8
    cmp al, 14h
    jae loc_8BE8
    sub ah, byte ptr CameraRow
    jb loc_8BE8
    cmp ah, 0Ch
    jae loc_8BE8
    push bx
    call SetLatchCopyMode
    mov bl, 28h
    mov bh, 1
    mov ax, di
    mov al, ah
    xor ah, ah
    mov dl, 0Ch
    div dl
    mov al, bl
    mul ah
    shl ax, 1
    shl ax, 1
    shl ax, 1
    shl ax, 1
    push ax
    mov ax, di
    xor ah, ah
    mov dl, 14h
    div dl
    mov al, ah
    xor ah, ah
    mov cl, bh
    shl ax, cl
    pop di
    add di, ax
    pop ax
    call BlitTileToRing
    mov byte ptr AnimVisibleFlag, 1
    mov byte ptr GridDirtyFlag, 1
    mov word ptr PrevCameraCol, 55AAh
loc_8BE8:
    stc
    jmp short loc_8BEC
loc_8BEB:
    clc
loc_8BEC:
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

; Sets EffectOriginX/EffectOriginY from the cell word at [di+3] of a change record.
; In: DI = change record. Out: EffectOriginX = column * 16, EffectOriginY = row * 16, CX = 1.
; Notes: the cell is split as (row = high byte, column = low byte).
SetEffectOriginFromRecord:
    mov ax, word ptr [di+3]
    mov cl, 4
    mov dl, al
    xor dh, dh
    shl dx, cl
    mov word ptr EffectOriginX, dx
    mov dl, ah
    xor dh, dh
    shl dx, cl
    mov word ptr EffectOriginY, dx
    mov cx, 1
    ret

; Returns a random debris sprite frame word.
; Out: AX = 2080h + r, r uniform in 0..5Eh (drawn by rejection from 0..7Fh). CF/flags clobbered.
; Notes: uses NextWindRandom; on reject it re-enters from the top.
RandomDebrisFrame:
    call NextWindRandom
    and ax, 7Fh
    cmp al, 5Fh
    jae RandomDebrisFrame
    add ax, 2080h
    ret

; Tests the weapon record SI against the 12 child slots at 4FD0h in ascending order. The first
; live child (state != 0FFh, owner flag 10h clear) that overlaps (TestHitboxOverlap, full-width
; mode) takes damage PlayerAttackPower from its hit points +0Fh and flashes (+5 |= 40h); the
; weapon record is freed. In: SI = record. Out: CF = 1 when a child was hit.
; Notes: no borrow: knock back X -= XVel sar 2; borrow (hit points below 0): sound 2 and
;   DestroyObjectWithDebris. One child per record per frame.
ApplyFollowerHitToObjects:
    mov di, 4FD0h
    mov dx, 0Ch
loc_8C27:
    cmp word ptr [di+4], -1
    je loc_8C68
    cmp byte ptr [di+0Eh], 0FFh
    je loc_8C68
    mov bx, word ptr [di+6]
    test byte ptr [bx+4], 10h
    jne loc_8C68
    call TestHitboxOverlap
    jae loc_8C68
    or byte ptr [di+5], 40h
    mov al, byte ptr PlayerAttackPower
    sub byte ptr [di+0Fh], al
    jae loc_8C58
    mov dx, 2
    call StartSoundEffect
    call DestroyObjectWithDebris
    jmp short loc_8C61
loc_8C58:
    mov ax, word ptr [di+8]
    sar ax, 1
    sar ax, 1
    sub word ptr [di], ax
loc_8C61:
    mov word ptr [si+4], 0FFFFh
    stc
    ret
loc_8C68:
    add di, 12h
    dec dx
    je loc_8C70
    jmp short loc_8C27
loc_8C70:
    clc
    ret

; Kills child DI: score popups, then a burst or a knockback fall.
; In: DI = child, BX = its owner entity (+8 = popup class, +4 flags), SI = the hitting record
;   (+5 bit 80h = mirrored: knockback goes left). Out: child +0Eh = 0FFh (dying).
; Notes: KillPopupCounts[(child+10h >> 3) & 7] popups, frame cbw(entity+8) + 4Ah (score
;   frames): piece i = 0..n-1 at (X + 9i, Y + 7i), lifetime 2Ch - 4(n - i) (patched through
;   LastDebrisSlot: a stale slot when the popup pool was full). Owner flag 01h clear: burst of
;   6 particles (frame 2046h, seeds 30h/FF80h) at the child; its handler's dying branch then
;   frees it on its next update. Flag 01h set: SkipScriptToMarker (death script after 7D00h),
;   owner flag 08h cleared unless flags & 0C8h = 88h, YVel = -8*min(PlayerAttackPower, 19h),
;   XVel = YVel sar 1, negated unless SI+5 bit 80h.
DestroyObjectWithDebris:
    mov al, byte ptr [bx+8]
    cbw
    add ax, 4Ah
    push bx
    mov bl, byte ptr [di+10h]
    shr bl, 1
    shr bl, 1
    shr bl, 1
    and bx, 7
    mov dl, byte ptr [bx-5C0Fh]
    xor dh, dh
    pop bx
    push si
    mov si, di
    push word ptr [si]
    push word ptr [si+2]
    push di
loc_8C96:
    call SpawnDebrisElement
    mov di, word ptr ds:LastDebrisSlot
    push dx
    shl dx, 1
    shl dx, 1
    sub word ptr [di+0Ch], dx
    pop dx
    add word ptr [si+2], 7
    add word ptr [si], 9
    dec dx
    jne loc_8C96
    pop di
    pop word ptr [si+2]
    pop word ptr [si]
    pop si
    mov byte ptr [di+0Eh], 0FFh
    test byte ptr [bx+4], 1
    jne loc_8CE1
    push cx
    mov ax, word ptr [di]
    mov word ptr EffectOriginX, ax
    mov ax, word ptr [di+2]
    mov word ptr EffectOriginY, ax
    mov cx, 6
    mov ax, 30h
    mov dx, 0FF80h
    mov word ptr EffectFrame, 2046h
    call SpawnEffectBurst
    pop cx
    ret
loc_8CE1:
    call SkipScriptToMarker
    mov al, byte ptr [bx+4]
    mov ah, al
    and ah, 0F7h
    and al, 0C8h
    cmp al, 88h
    je loc_8CF5
    mov byte ptr [bx+4], ah
loc_8CF5:
    mov al, byte ptr PlayerAttackPower
    xor ah, ah
    cmp ax, 19h
    jbe loc_8D02
    mov ax, 19h
loc_8D02:
    neg ax
    shl ax, 1
    shl ax, 1
    shl ax, 1
    mov word ptr [di+0Ah], ax
    sar ax, 1
    test byte ptr [si+5], 80h
    jne loc_8D17
    neg ax
loc_8D17:
    mov word ptr [di+8], ax
    ret

; Fills up to CX free records of the effect pool (50A8h..52E7h, 32 x 18 bytes) with particles
; placed at EffectOriginX/EffectOriginY and frame EffectFrame.
; In: AX, DX = velocity seeds, CX = particle count, EffectOriginX/Y, EffectFrame.
; Out: pool records filled (free = +4 == FFFFh). Particles beyond the free records are dropped.
; Notes: each particle gets lifetime +0Ch = 0C6h, owner +9 = FFFFh, velocities AX into +6 and DX
;   into +0Eh. AX is then negated; every second particle reduces AX and DX by 10h (AX is zeroed
;   first once the particle index exceeds 12). Ends with CX = 0 or on a full pool.
SpawnEffectBurst:
    push ax
    push bx
    push cx
    push di
    push bp
    xor di, di
    mov bx, 50A8h
loc_8D25:
    cmp word ptr [bx+4], -1
    jne loc_8D6C
    mov bp, word ptr EffectFrame
    mov word ptr [bx+4], bp
    mov byte ptr [bx+11h], 0
    mov word ptr [bx+0Ch], 0C6h
    mov bp, word ptr EffectOriginX
    mov word ptr [bx], bp
    mov bp, word ptr EffectOriginY
    mov word ptr [bx+2], bp
    mov word ptr [bx+6], ax
    mov word ptr [bx+0Eh], dx
    mov word ptr [bx+9], 0FFFFh
    neg ax
    inc di
    test di, 1
    jne loc_8D69
    cmp di, 0Ch
    jbe loc_8D63
    xor ax, ax
loc_8D63:
    sub ax, 10h
    sub dx, 10h
loc_8D69:
    dec cx
    je loc_8D75
loc_8D6C:
    add bx, 12h
    cmp bx, 52E8h
    jb loc_8D25
loc_8D75:
    pop bp
    pop di
    pop cx
    pop bx
    pop ax
    ret

; Axis-aligned overlap test of two sprite records.
; In: SI, DI = records (+0 X, +2 Y, +4 frame word; the frame index selects FrameWidths,
;   FrameHeights and FrameHotX). Out: CF = 1 when the boxes overlap, else CF = 0.
; Side effects: LandingFlag (LandingFlag) = 1 and LandingDepth (LandingDepth) set when SI stands on DI
;   with FollowerOverlapMode 0 (the player test). Clobbers those two words only.
; Notes: rejects |dx| >= 40h or |dy| >= 46h first. FollowerOverlapMode 1 skips the landing test
;   and uses the full width (the player test halves it). All registers are preserved.
TestHitboxOverlap:
    push ax
    push bx
    push dx
    push si
    push di
    push bp
    mov byte ptr LandingFlag, 0
    mov ax, word ptr [si]
    sub ax, word ptr [di]
    jns loc_8D8E
    neg ax
loc_8D8E:
    cmp ax, 40h
    jb loc_8D96
    jmp near ptr loc_8E3D
loc_8D96:
    mov ax, word ptr [si+2]
    sub ax, word ptr [di+2]
    jns loc_8DA0
    neg ax
loc_8DA0:
    cmp ax, 46h
    jb loc_8DA8
    jmp near ptr loc_8E3D
loc_8DA8:
    mov ax, word ptr [si+2]
    mov dx, word ptr [di+2]
    mov bx, word ptr [si+4]
    cmp ax, dx
    jge loc_8DBB
    mov bx, word ptr [di+4]
    xchg dx, ax
    xchg si, di
loc_8DBB:
    and bh, 1Fh
    shl bx, 1
    mov bl, byte ptr [bx+FrameHeights]
    xor bh, bh
    sub ax, bx
    cmp ax, dx
    jge loc_8E3D
    cmp byte ptr ds:FollowerOverlapMode, 0
    jne loc_8DF1
    sub dx, ax
    cmp word ptr ds:PlayerVelY, 80h
    jge loc_8DE9
    shr bx, 1
    cmp dx, bx
    ja loc_8DF1
    cmp si, 4F1Ch
    je loc_8DF1
loc_8DE9:
    inc byte ptr LandingFlag
    mov word ptr LandingDepth, dx
loc_8DF1:
    mov bx, word ptr [si+4]
    and bh, 1Fh
    shl bx, 1
    mov bp, bx
    mov al, byte ptr [bx+FrameHotX]
    xor ah, ah
    mov dx, word ptr [si]
    sub dx, ax
    mov bx, word ptr [di+4]
    and bh, 1Fh
    shl bx, 1
    mov ax, word ptr [di]
    sub al, byte ptr [bx+FrameHotX]
    sbb ah, 0
    mov bl, byte ptr [bx+FrameWidths]
    cmp ax, dx
    jl loc_8E24
    xchg dx, ax
    mov bl, byte ptr ds:[bp+FrameWidths]
loc_8E24:
    xor bh, bh
    cmp byte ptr ds:FollowerOverlapMode, 0
    jne loc_8E2F
    sar bx, 1
loc_8E2F:
    add ax, bx
    cmp ax, dx
    jle loc_8E3D
    pop bp
    pop di
    pop si
    pop dx
    pop bx
    pop ax
    stc
    ret
loc_8E3D:
    pop bp
    pop di
    pop si
    pop dx
    pop bx
    pop ax
    clc
    ret

; Front-end flow: menu picture, MODE / ENTER CODE screens, attract timeout, level start.
; In: nothing. Out: CurrentLevel and ExpertFlag/ExpertMode chosen (or the demo level, DemoPlayback
;   = 1).
; Entry resets DemoPlayback, InputLogCursor (demo log cursor), DemoInputValue/287D. Shows slot 8 (MENU.SQZ)
;   with a
; 160-entry fade and zeroes SlowTickCount. The wait loop does not call PollInputState; it reads
;   key flags:
;   '1' (KeyDown1) or Space/Enter (KeyDownSpace | KeyDownEnter) -> MODE: CurrentLevel = 0, mode 0Dh,
;     RunCallbackMapScreen(UpdateModeSelectFrame). '1' is tested before '2'.
;   '2' (KeyDown2) -> ENTER CODE: CurrentLevel = 0FFh,
;   RunCallbackMapScreen(UpdateCodeEntryFrame);
;     a negative CurrentLevel afterwards (cancelled) restarts this routine from the top.
;   SlowTickCount >= 10Eh (270 ticks, 14.8 s) with no request -> attract: fade out, MENU2.SQZ
;   (slot 0Ch)
;     planar picture, RunLevelIntroScene, fade out, DemoPlayback = 1, CurrentLevel = DATA[083Eh],
;     ExpertMode = DATA[083Dh] (the demo level and expert flag stored with the log).
; Exit tail of a real start (not the attract path): DATA[003Fh..083Eh] is filled with 55AAh
;   words, then
;   DATA[083Eh] = CurrentLevel, DATA[083Dh] = ExpertMode = ExpertFlag; VScrollDirtyStepPtr = 78C6h when
;   CpuClass >= 3 (only on this path); FadeOutPaletteToBlack. The fill erases the previous demo.
; Notes: key flags are levels, not edges (a key held from the previous screen counts at once);
;   joystick buttons do not leave the menu. Entered from LevelRestart with AX != 0.
RunFrontEnd:
    mov ax, seg DATA
    mov ds, ax
    xor ax, ax
    mov byte ptr DemoPlayback, al
    mov word ptr InputLogCursor, ax
    mov byte ptr DemoInputValue, al
    mov byte ptr DemoRepeatCount, al
    mov cx, 8
    call PageInResource
    mov word ptr LevelSegment, ax
    mov ds, word ptr LevelSegment
    xor si, si
    mov cl, 0A0h
    call ShowMode13PictureFadeIn
    mov ax, seg DATA
    mov ds, ax
    xor ax, ax
    mov word ptr SlowTickCount, ax
    mov word ptr SlowTickCountHigh, ax
    xor al, al
loc_8E7B:
    cmp byte ptr KeyDown1, al
    jne loc_8EC9
    cmp byte ptr KeyDown2, al
    jne loc_8EDE
    mov al, byte ptr KeyDownSpace
    or al, byte ptr KeyDownEnter
    jne loc_8EC9
    cmp word ptr ds:SlowTickCount, 10Eh
    jb loc_8E7B
    call FadeOutPaletteToBlack
    mov cx, 0Ch
    call PageInResource
    mov word ptr LevelSegment, ax
    mov ds, ax
    xor si, si
    call ShowPlanarPicture
    mov ax, seg DATA
    mov ds, ax
    call RunLevelIntroScene
    call FadeOutPaletteToBlack
    mov byte ptr DemoPlayback, 1
    mov al, byte ptr ds:DemoStartLevel
    mov byte ptr CurrentLevel, al
    mov al, byte ptr DemoExpertFlag
    mov byte ptr ExpertMode, al
    jmp short loc_8F29
loc_8EC9:
    mov byte ptr CurrentLevel, 0
    call SetLevelVideoMode
    mov dx, 991Fh
    call RunCallbackMapScreen
    mov byte ptr CurrentLevel, 0
    jmp short loc_8EFD
loc_8EDE:
    mov byte ptr CurrentLevel, 0
    call SetLevelVideoMode
    mov dx, 9985h
    mov byte ptr CurrentLevel, 0FFh
    call RunCallbackMapScreen
    cmp byte ptr ds:CurrentLevel, 0
    jge loc_8EFB
    jmp near ptr RunFrontEnd
loc_8EFB:
    jmp short loc_8EFD
loc_8EFD:
    mov cx, 400h
    mov di, 3Fh
    mov ax, seg DATA
    mov es, ax
    mov ax, 55AAh
    rep stosw
    dec di
    mov al, byte ptr CurrentLevel
    stosb
    mov al, byte ptr ExpertFlag
    mov byte ptr ExpertMode, al
    mov byte ptr DemoExpertFlag, al
    cmp byte ptr cs:CpuClass, 3
    jb loc_8F29
    mov word ptr VScrollDirtyStepPtr, 78C6h
loc_8F29:
    call FadeOutPaletteToBlack
    ret

; Attract scene, used only by RunFrontEnd's idle timeout (there is no per-level intro scene).
; Saves the whole planar picture (1F40h bytes of each plane at A000:0) to 3F40h, sets the
;   player at
; (0, 0A9h) with anim script 7BA7h and a chaser (render slot 2) at (30h, 0A9h) with script
;   0AB4Bh.
; Phase 1: until the player sprite is no longer drawn (bit 2000h of PlayerFrameHigh clear,
;   i.e. culled off
;   the right edge): player X += 5 per frame, chaser X += 5 (4 on every 4th frame).
; Phase 2: chaser facing = FFFFh; slot 2 is copied over slots 3..9 and slots 2..4 are placed at
;   PlayerX + 1Eh*k, PlayerY - 3*k; each frame the three move left 5 px and hop (vy += 8, y +=
;   vy >> 4,
;   vy negated when y > 0A9h) while PlayerX -= 7, until PlayerX < 0. About 120 frames (5 s) in
;   total.
; In: DS = DATA. Out: slots 1..4 and camera state reset; frames drawn and presented.
RunLevelIntroScene:
    call SetLatchCopyMode
    mov ax, 0A000h
    mov ds, ax
    mov es, ax
    xor si, si
    mov di, 3F40h
    mov cx, 1F40h
    rep movsb
    mov ax, seg DATA
    mov ds, ax
    mov byte ptr FadeOutActive, 0
    mov byte ptr FadeInActive, 1
    mov byte ptr PaletteFadeStep, 0
    mov byte ptr FineScroll, 0
    xor ax, ax
    mov word ptr CameraCol, ax
    mov word ptr CameraRow, ax
    mov word ptr PlayerX, ax
    mov word ptr PlayerY, 0A9h
    mov word ptr PlayerFacing, ax
    mov word ptr PlayerVelX, ax
    mov word ptr PlayerAnimPtr, 7BA7h
    mov word ptr RenderSlot2X, 30h
    mov word ptr RenderSlot2Y, 0A9h
    mov word ptr RenderSlot2Facing, ax
    mov word ptr RenderSlot2Owner, ax
    mov word ptr RenderSlot2Script, 0AB4Bh
    mov byte ptr PlayerAltModeFlag, 0
    xor bp, bp
loc_8F96:
    inc bp
    mov bx, word ptr PlayerAnimPtr
    call AdvancePlayerAnim
    mov si, 4F2Eh
    call StepSpriteAnimation
    call RestoreBackdropToDrawPage
    call DrawSpriteObjects
    call PresentFrame
    mov ax, 5
    add word ptr PlayerX, ax
    test bp, 3
    jne loc_8FBB
    dec ax
loc_8FBB:
    add word ptr RenderSlot2X, ax
    test byte ptr PlayerFrameHigh, 20h
    jne loc_8F96
    push ds
    pop es
    mov word ptr RenderSlot2Facing, 0FFFFh
    mov word ptr RenderSlot2State, 0
    mov word ptr PlayerFacing, 0FFFFh
    mov si, 4F2Eh
    lea di, [si+12h]
    mov cx, 3Fh
    rep movsw
    mov si, 4F2Eh
    mov cx, 3
    mov ax, word ptr PlayerX
    mov dx, word ptr PlayerY
loc_8FF2:
    add ax, 1Eh
    sub dx, 3
    mov word ptr [si], ax
    mov word ptr [si+2], dx
    add si, 12h
    loop loc_8FF2
loc_9002:
    mov bx, word ptr PlayerAnimPtr
    call AdvancePlayerAnim
    mov cx, 3
    mov si, 4F2Eh
loc_900F:
    sub word ptr [si], 5
    call StepSpriteAnimation
    cmp word ptr [si+2], 0A9h
    jbe loc_901F
    neg word ptr [si+0Eh]
loc_901F:
    add word ptr [si+0Eh], 8
    mov ax, word ptr [si+0Eh]
    sar ax, 1
    sar ax, 1
    sar ax, 1
    sar ax, 1
    add word ptr [si+2], ax
    add si, 12h
    loop loc_900F
    call RestoreBackdropToDrawPage
    call DrawSpriteObjects
    call PresentFrame
    sub word ptr PlayerX, 7
    jns loc_9002
    ret

; Advances one render slot's animation script and writes its frame (intro scene).
; In: SI = render slot; [si+0Ch] = script pointer. Out: [si+4] = frame word, [si+0Ch] advanced.
; Notes: script word >= 0 is a frame; a negative word is a relative byte jump (one jump; the
;   target word is used as is). Frame = (word & 1FFFh) + 138h with the flip bit (80h of
;   [si+9]) as bit 15; bits 13/14 (drawn, flash) are cleared.
StepSpriteAnimation:
    push ax
    push bx
    push dx
    mov bx, word ptr [si+0Ch]
    mov ax, word ptr [bx]
    or ax, ax
    jns loc_9057
    add bx, ax
    mov ax, word ptr [bx]
loc_9057:
    and ah, 1Fh
    add ax, 138h
    mov dh, byte ptr [si+9]
    and dh, 80h
    or ah, dh
    mov word ptr [si+4], ax
    inc bx
    inc bx
    mov word ptr [si+0Ch], bx
    pop dx
    pop bx
    pop ax
    ret

; Copies 1F40h bytes of each VRAM plane from A000:3F40h (saved backdrop) to the draw page.
; In: DrawPage. Out: draw page holds the backdrop. Sets latch copy mode (SetLatchCopyMode).
; Notes: pairs with the backdrop save in RunLevelIntroScene (A000:0 -> 3F40h).
RestoreBackdropToDrawPage:
    push ax
    push cx
    push si
    push di
    call SetLatchCopyMode
    mov si, 3F40h
    mov di, word ptr ds:DrawPage
    mov ax, 0A000h
    mov ds, ax
    mov es, ax
    mov cx, 1F40h
    rep movsb
    pop di
    pop si
    pop cx
    pop ax
    ret

; Shows the PRESENT.SQZ title: 320x200 mode 13h background, logo overlay and palette morph.
; In: none (filename at ds:A2F8h). Out: title on screen; the morph runs to completion.
; Notes: asset layout (SQZ output): 0..2FFh 6-bit palette, 300h..0FA00h background,
;   10300h..(+7440h) logo strip (320x93) copied to A000:0. NextFreeSegment and LevelSegment
;   are set to the asset segment. ShowMode13PictureFadeIn fades in 255 entries first (FadeEntryCount = 0FFh).
;   The morph reads 768 bytes at ds:ACE7h as target and ramps each component by +/-2 toward it
;   (snap when |diff| = 1). Passes repeat while a pass snapped a component by one step. A retrace
;   is waited after every 82 (52h) component writes, and that counter is continuous across passes.
;   Not gated by OptionBits. Leaves the DAC showing the morphed palette.
ShowPresentTitle:
    mov ax, seg DATA
    mov ds, ax
    push ds
    mov dx, 0A2F8h
    push ds
    push es
    call LoadSqzFile
    pop es
    pop ds
    mov word ptr NextFreeSegment, ax
    mov word ptr LevelSegment, ax
    mov cl, 0FFh
    call ShowMode13PictureFadeIn
    pop ds
    mov ax, word ptr NextFreeSegment
    add ax, 1030h
    mov ds, ax
    mov ax, 0A000h
    mov es, ax
    xor di, di
    xor si, si
    mov cx, 3A20h
    rep movsw
    mov ax, seg DATA
    mov ds, ax
    mov es, word ptr NextFreeSegment
    xor di, di
    mov dx, 3C7h
    mov al, 0
    out dx, al
    mov dl, 0C9h
    mov cx, 300h
loc_90D8:
    in al, dx
    and al, 3Fh
    stosb
    loop loc_90D8
loc_90DE:
    mov dl, 0C8h
    mov al, 0
    out dx, al
    inc dx
    mov si, 0ACE7h
    xor di, di
    xor bp, bp
    mov cx, 300h
loc_90EE:
    xor ah, ah
    mov bh, byte ptr [si]
    mov al, byte ptr es:[di]
    sub bh, al
    je loc_9110
    jns loc_90FD
    neg bh
loc_90FD:
    mov ah, 2
    cmp bh, ah
    jae loc_9108
    inc bp
    mov al, byte ptr [si]
    jmp short loc_9110
loc_9108:
    cmp byte ptr [si], al
    ja loc_910E
    neg ah
loc_910E:
    add al, ah
loc_9110:
    stosb
    inc si
    out dx, al
    inc bl
    cmp bl, 52h
    jb loc_911F
    call WaitVerticalRetrace
    xor bl, bl
loc_911F:
    loop loc_90EE
    or bp, bp
    jne loc_90DE
    mov ax, seg DATA
    mov ds, ax
    ret

; Shows TITUS.SQZ (filename at ds:A304h): 16-entry fade-in, hold, then fade out.
; In: none. Out: image on screen; DAC left as the faded palette.
; Notes: ShowMode13PictureFadeIn with FadeEntryCount = 10h. Waits 46h (70) retraces. FadeOutPaletteToBlack
;   runs only when OptionBits bit 0 is set and OptionVByte is 5 (CheckVgaAdapter).
ShowTitusScreen:
    mov ax, seg DATA
    mov ds, ax
    push ds
    mov dx, 0A304h
    push ds
    push es
    call LoadSqzFile
    pop es
    pop ds
    mov word ptr NextFreeSegment, ax
    mov word ptr LevelSegment, ax
    mov cl, 10h
    call ShowMode13PictureFadeIn
    mov cx, 46h
loc_9149:
    call WaitVerticalRetrace
    loop loc_9149
    call FadeOutPaletteToBlack
    pop ds
    ret
FadeEntryCount label byte
; DATA: bound and index bytes
    db 00h
FadeEntryIndex label byte
; DATA: mode-13 fade scratch: DAC entry index of the current pass (0 .. FadeEntryCount-1)
    db 00h

; Shows a planar (mode 0Dh) picture: four 8000-byte planes (plane 0 first; 40 bytes per row,
; 200 rows, bit 7 = leftmost pixel; plane k holds colour bit k) followed by a 16-colour DAC
; palette of 16 x (R,G,B) 6-bit values at +7D00h (MENU2.SQZ is 32048 bytes: 32000 + 48).
; In: DS = picture segment, SI = 0. Out: picture in VRAM; DAC faded in.
; Notes: sets mode through SetLevelVideoMode and clears all DAC entries. Writes planes through map
;   masks 1, 2, 4, 8. The palette is at S:7D00h; S:7D30h..7FFFh is zeroed afterwards. The fade
;   count is whatever FadeEntryCount holds (from the previous ShowMode13PictureFadeIn, 0A0h in RunFrontEnd),
;   so entries 16..159 read zero targets and stay black. Fade rules as ShowMode13PictureFadeIn.
ShowPlanarPicture:
    push ds
    call SetLevelVideoMode
    call WaitVerticalRetrace
    mov dx, 3C8h
    mov al, 0
    out dx, al
    inc dx
    mov cx, 300h
loc_9166:
    out dx, al
    loop loc_9166
    mov ax, 0A000h
    mov es, ax
    mov dx, 3C4h
    mov al, 2
    out dx, al
    inc dx
    mov al, 1
loc_9177:
    out dx, al
    mov cx, 0FA0h
    xor di, di
    rep movsw
    shl al, 1
    cmp al, 10h
    jb loc_9177
    xor bp, bp
    lea di, [si+30h]
    mov ax, ds
    mov es, ax
    mov al, 0
    mov cx, 2D0h
    rep stosb
    mov si, ds
    add si, 7D0h
    mov ds, si
    jmp short loc_91CF

; Shows a mode 13h picture and fades its palette in. Used for the title pictures.
; In: CL = entry count (stored as FadeEntryCount). The picture comes from LevelSegment:
;   0..2FFh = 256 DAC entries x (R,G,B), 6-bit values 0..3Fh; 300h.. = 320x200 chunky pixels,
;   row-major, one palette index per byte (SetPictureCopyPointers); the SQZ block is 10300h
;   bytes, so the last 1536 bytes after the 64000 pixel bytes are never shown. DS is not an input.
; Out: picture on screen; DS restored; BL = green of the last entry read.
; Notes: sets mode 13h (INT 10h), clears all 256 DAC entries, copies 64000 bytes, enables video.
;   Only the first CL entries are faded up; every other entry stays black (pixels using a higher
;   index display black). Callers: CASTLE FFh, THEEND 10h, MENU A0h, PRESENT FFh, TITUS 10h.
;   Fade-in (OptionBits bit 0 set): entries 0..count-1 step each component +2 toward the target
;   while it is <= 3Dh (so the value stops below the target when it is 3Eh or 3Fh). A retrace
;   wait happens every 32 entries; passes repeat until none changes. With bit 0 clear, 160 entries
;   (480 bytes) are written at once and FadeEntryCount is ignored (loc_925E).
ShowMode13PictureFadeIn:
    mov byte ptr cs:FadeEntryCount, cl
    push ds
    mov ax, 13h
    int 10h
    call WaitVerticalRetrace
    mov dx, 3C8h
    mov al, 0
    out dx, al
    inc dx
    mov cx, 300h
loc_91B7:
    out dx, al
    loop loc_91B7
    call SetPictureCopyPointers
    mov cx, 7D00h
    rep movsw
    call WaitVerticalRetrace
    call EnableVideoOutput
    mov si, ds
    sub si, 30h
    mov ds, si
loc_91CF:
    mov byte ptr cs:FadeEntryIndex, 0
    xor si, si
    xor bp, bp
loc_91D9:
    test byte ptr cs:FadeEntryIndex, 1Fh
    jne loc_91E4
    call WaitVerticalRetrace
loc_91E4:
; OptionBits bit 0 is the fade switch: /F clears it (MODULE1 OptionBits comment).
; The MODULE1 comment saying "no reader in R1" is stale: this routine reads it.
    test word ptr cs:OptionBits, 1
    je loc_925E
    mov dx, 3C7h
    mov al, byte ptr cs:FadeEntryIndex
    out dx, al
    mov dl, 0C9h
    jmp short loc_91F9
loc_91F9:
    in al, dx
    and al, 3Fh
    mov ah, al
    jmp short loc_9200
loc_9200:
    in al, dx
    and al, 3Fh
    mov bl, al
    jmp short loc_9207
loc_9207:
    in al, dx
    and al, 3Fh
    mov bh, al
    mov dl, 0C8h
    mov al, byte ptr cs:FadeEntryIndex
    out dx, al
    inc dx
    mov al, ah
    cmp byte ptr [si], al
    jbe loc_9221
    cmp al, 3Dh
    ja loc_9221
    add al, 2
    inc bp
loc_9221:
    out dx, al
    mov al, bl
    cmp byte ptr [si+1], al
    jbe loc_9230
    cmp al, 3Dh
    ja loc_9230
    add al, 2
    inc bp
loc_9230:
    out dx, al
    mov al, bh
    cmp byte ptr [si+2], al
    jbe loc_923F
    cmp al, 3Dh
    ja loc_923F
    add al, 2
    inc bp
loc_923F:
    out dx, al
    add si, 3
    inc byte ptr cs:FadeEntryIndex
    mov al, byte ptr cs:FadeEntryCount
    cmp byte ptr cs:FadeEntryIndex, al
    jae loc_9255
    jmp short loc_91D9
loc_9255:
    or bp, bp
    je loc_925C
    jmp near ptr loc_91CF
loc_925C:
    jmp short loc_926C
loc_925E:
; bit 0 of OptionBits clear: instant palette write of 160 entries (480 bytes) from ds:0,
; ignoring FadeEntryCount. The 1E0h count is a literal, not the entry count.
    mov dx, 3C8h
    mov al, 0
    out dx, al
    inc dx
    mov cx, 1E0h
loc_9268:
    lodsb
    out dx, al
    loop loc_9268
loc_926C:
    pop ds
    ret

; Sets DS to LevelSegment + 300h (picture bytes), SI = 0, ES = A000h, DI = 0.
; Out: DS, SI, ES, DI as above; other registers preserved.
SetPictureCopyPointers:
    mov ax, seg DATA
    mov ds, ax
    mov si, word ptr LevelSegment
    add si, 30h
    mov ds, si
    xor si, si
    mov ax, 0A000h
    mov es, ax
    xor di, di
    ret

; Fades the first FadeEntryCount DAC entries to black by 4 per pass.
; In: FadeEntryCount, FadeEntryIndex (scratch). Out: DAC faded or unchanged.
; Gate: returns at once unless OptionBits bit 0 is set and OptionVByte is 5 (the VGA probe passed).
; Notes: passes start at entry 0 with a retrace wait every 32 entries. Each component drops by
;   4 with saturation at 0. The loop condition ORs the red value read at the start of each entry's
;   pass into BP (AH is never reloaded), so it continues while any red was nonzero or any green
;   or blue was above 4. The final pass therefore ends one step after red reaches 0.
;   Re-invokes itself after a pass that changed something (jmp to the top).
FadeOutPaletteToBlack:
    test word ptr cs:OptionBits, 1
    jne loc_9292
    jmp near ptr loc_932E
loc_9292:
    mov al, byte ptr cs:OptionVByte
    cmp al, 5
    je loc_929B
    ret
loc_929B:
    mov byte ptr cs:FadeEntryIndex, 0
    xor bp, bp
loc_92A3:
    test byte ptr cs:FadeEntryIndex, 1Fh
    jne loc_92AE
    call WaitVerticalRetrace
loc_92AE:
    mov dx, 3C7h
    mov al, byte ptr cs:FadeEntryIndex
    out dx, al
    mov dl, 0C9h
    jmp short loc_92BA
loc_92BA:
    in al, dx
    and al, 3Fh
    mov ah, al
    jmp short loc_92C1
loc_92C1:
    in al, dx
    and al, 3Fh
    mov bl, al
    jmp short loc_92C8
loc_92C8:
    in al, dx
    and al, 3Fh
    mov bh, al
    mov dl, 0C8h
    mov al, byte ptr cs:FadeEntryIndex
    out dx, al
    inc dx
    mov al, ah
    sub al, 1
    adc al, 0
    sub al, 1
    adc al, 0
    sub al, 1
    adc al, 0
    sub al, 1
    adc al, 0
    or bp, ax
    out dx, al
    mov al, bl
    sub al, 1
    adc al, 0
    sub al, 1
    adc al, 0
    sub al, 1
    adc al, 0
    sub al, 1
    adc al, 0
    or bp, ax
    out dx, al
    mov al, bh
    sub al, 1
    adc al, 0
    sub al, 1
    adc al, 0
    sub al, 1
    adc al, 0
    sub al, 1
    adc al, 0
    or bp, ax
    out dx, al
    inc byte ptr cs:FadeEntryIndex
    mov al, byte ptr cs:FadeEntryCount
    cmp byte ptr cs:FadeEntryIndex, al
    jae loc_9327
    jmp near ptr loc_92A3
loc_9327:
    or bp, bp
    je loc_932E
    jmp near ptr FadeOutPaletteToBlack
loc_932E:
    ret

; Returns the 16-bit level code of an index: AX = rol16(((AX xor 55A3h) * BiosSeed) & 0FFFFh,
; CpuClass) (low word of the product).
; In: AX = index: stage + 10 in expert mode (0..12h for the ENTER CODE check; BuildDecorList
;   passes CurrentLevel + 0Ah * ExpertMode). DX preserved. Flags: from the final ROL.
; BiosSeed is computed on the first call (BiosSeedReady = 0): DX = fold of the 16 bytes
;   F000:FFF0..FFFF (dl += b, dh = dh - b - carry of that add); then segments C000h, C400h, ...
;   below F000h: a segment whose first word is 0AA55h has its first 128 bytes folded (dl += b,
;   dh ^= b) and the next segment is + (byte at +2) * 20h paragraphs (its 512-byte length);
;   others advance 400h paragraphs (16 KB). BiosSeed = DX, or 0020h if DX = 0.
; Notes: the code depends on the machine (BIOS reset bytes and date, every option ROM header,
;   always the VGA BIOS on a VGA machine) and on CpuClass (0, 2 or 3 from ProbeCpuClass). With a
;   zero ROM area (the native configuration: seed 0020h) and CpuClass 3 stage 0 is A305h.
;   Quirks: a ROM whose length byte is 0 never advances (infinite loop). Option ROMs off the 16 KB
;   grid are missed unless reached from an earlier ROM's length.
;   Callers: BuildDecorList (MODULE2 411C) for the displayed code; the ENTER CODE validation loop
;   (MODULE4 9A70..9AAA) compares the entered value with ComputePasswordCode(0..12h).
ComputePasswordCode:
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push ax
    mov dx, seg DATA
    mov ds, dx
    cmp byte ptr ds:BiosSeedReady, 0
    jne loc_939B
    xor dx, dx
    mov ax, 0F000h
    mov es, ax
    mov si, 0FFF0h
loc_934D:
    add dl, byte ptr es:[si]
    sbb dh, byte ptr es:[si]
    inc si
    jne loc_934D
    mov ax, 0C000h
loc_9359:
    mov es, ax
    cmp word ptr es:[0], 0AA55h
    jne loc_9384
    xor si, si
    mov cx, 80h
loc_9369:
    add dl, byte ptr es:[si]
    xor dh, byte ptr es:[si]
    inc si
    loop loc_9369
    mov bh, byte ptr es:[2]
    xor bl, bl
    shr bx, 1
    shr bx, 1
    shr bx, 1
    add ax, bx
    sub ah, 4
loc_9384:
    add ah, 4
    cmp ah, 0F0h
    jb loc_9359
    or dx, dx
    jne loc_9392
    mov dl, 20h
loc_9392:
    mov word ptr BiosSeed, dx
    mov byte ptr BiosSeedReady, 1
loc_939B:
    pop ax
    xor ax, 55A3h
    mul word ptr BiosSeed
    mov cl, byte ptr cs:CpuClass
    rol ax, cl
    pop es
    pop ds
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    ret

; Places the boss pose: ComputeBossPose on the op at SI (five frame words), then copies the
; (X, Y, frame) triples named by the op's five pointers into render slots 103..107 (5648h,
; stride 12h; other fields untouched) and records the slots of P4, P3, P2 (pointers 0A41Bh,
; 0A415h, 0A40Fh) in BossStrikePartSlot, BossGuardPartSlot, BossWeakPartSlot.
; In: SI = op (0A571h + 14h * op), BossPart0X/Y = anchor, BossOpByte, BossMirrored.
; Out: slots, part-slot pointers; SI past the op; DS = ES = DATA (ES changed for the caller).
PlaceBossParts:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    call ComputeBossPose
    mov di, 5648h
    mov dx, 5
loc_93C2:
    mov bx, word ptr [si]
    cmp bx, 0A415h
    jne loc_93CE
    mov word ptr ds:BossGuardPartSlot, di
loc_93CE:
    cmp bx, 0A41Bh
    jne loc_93D8
    mov word ptr ds:BossStrikePartSlot, di
loc_93D8:
    cmp bx, 0A40Fh
    jne loc_93E2
    mov word ptr ds:BossWeakPartSlot, di
loc_93E2:
    inc si
    inc si
    mov ax, word ptr [bx]
    stosw
    mov ax, word ptr [bx+2]
    stosw
    mov ax, word ptr [bx+4]
    stosw
    add di, 0Ch
    dec dx
    jne loc_93C2
    ret

; Boss skeleton: P0 = (BossPart0X/Y, frame F0); P1 = P0 + joint(F0, F1); P2..P4 = P1 +
; joint(F1, Fk) (FindBossJointOffset; the X offset is negated when BossMirrored). With
; BossOpByte bit 6 P1.Y += 2 and P2..P4.Y += 1. With BossMirrored every frame word's bit 15 is
; toggled (xor on the high bytes BossPartNFrameHi: pre-mirrored table frames unmirror).
; In: SI = five frame words F0..F4. Out: BossPart0..4 X/Y/Frame; SI += 10. AX BX DX kept.
ComputeBossPose:
    push ax
    push bx
    push dx
    lodsw
    mov word ptr BossPart0Frame, ax
    mov dx, ax
    lodsw
    mov word ptr BossPart1Frame, ax
    call FindBossJointOffset
    mov dl, ah
    cbw
    cmp byte ptr ds:BossMirrored, 0
    je loc_9412
    neg ax
loc_9412:
    add ax, word ptr BossPart0X
    mov word ptr BossPart1X, ax
    mov al, dl
    cbw
    add ax, word ptr BossPart0Y
    mov word ptr BossPart1Y, ax
    mov dx, word ptr BossPart1Frame
    lodsw
    mov word ptr BossPart2Frame, ax
    call FindBossJointOffset
    mov dl, ah
    cbw
    cmp byte ptr ds:BossMirrored, 0
    je loc_943A
    neg ax
loc_943A:
    add ax, word ptr BossPart1X
    mov word ptr BossPart2X, ax
    mov al, dl
    cbw
    add ax, word ptr BossPart1Y
    mov word ptr BossPart2Y, ax
    mov dx, word ptr BossPart1Frame
    lodsw
    mov word ptr BossPart3Frame, ax
    call FindBossJointOffset
    mov dl, ah
    cbw
    cmp byte ptr ds:BossMirrored, 0
    je loc_9462
    neg ax
loc_9462:
    add ax, word ptr BossPart1X
    mov word ptr BossPart3X, ax
    mov al, dl
    cbw
    add ax, word ptr BossPart1Y
    mov word ptr BossPart3Y, ax
    mov dx, word ptr BossPart1Frame
    lodsw
    mov word ptr BossPart4Frame, ax
    call FindBossJointOffset
    mov dl, ah
    cbw
    cmp byte ptr ds:BossMirrored, 0
    je loc_948A
    neg ax
loc_948A:
    add ax, word ptr BossPart1X
    mov word ptr BossPart4X, ax
    mov al, dl
    cbw
    add ax, word ptr BossPart1Y
    mov word ptr BossPart4Y, ax
    test byte ptr BossOpByte, 40h
    je loc_94B3
    add word ptr BossPart1Y, 2
    inc word ptr BossPart2Y
    inc word ptr BossPart4Y
    inc word ptr BossPart3Y
loc_94B3:
    cmp byte ptr ds:BossMirrored, 0
    je loc_94D8
    xor word ptr BossPart0FrameHi, 80h
    xor word ptr BossPart1FrameHi, 80h
    xor word ptr BossPart2FrameHi, 80h
    xor word ptr BossPart3FrameHi, 80h
    xor word ptr BossPart4FrameHi, 80h
loc_94D8:
    pop dx
    pop bx
    pop ax
    ret

; Joint lookup: scans BossJointTable (0A6EDh, 6-byte entries {parent frame, child frame, s8 dx,
; s8 dy}) for DX = parent, AX = child (exact words, mirror bit included).
; Out: AX = the packed offset (AL = dx, AH = dy). BX kept.
; Notes: no bound and no end marker: a missing pair scans past the 46 entries; every pair used
;   by the shipped op table is present.
FindBossJointOffset:
    push bx
    mov bx, 0A6EDh
loc_94E0:
    cmp word ptr [bx], dx
    jne loc_94EE
    cmp word ptr [bx+2], ax
    jne loc_94EE
    mov ax, word ptr [bx+4]
    pop bx
    ret
loc_94EE:
    add bx, 6
    jmp short loc_94E0

; Spawns four debris particles at the origin, with random frames and a fan of velocities.
; In: EffectOriginX/EffectOriginY = origin (set by the caller). Out: up to four pool records.
; Notes: per particle calls RandomDebrisFrame then SpawnEffectBurst (count 1, seeds AX = 20h and
;   DX = FF60h; AX is negated after each particle, and AX and DX are reduced by 10h when the
;   negated AX is not negative).
SpawnFourDebrisParticles:
    push ax
    push dx
    push cx
    mov cx, 4
    mov ax, 20h
    mov dx, 0FF60h
loc_94FF:
    push cx
    mov cx, 1
    push ax
    call RandomDebrisFrame
    mov word ptr EffectFrame, ax
    pop ax
    call SpawnEffectBurst
    neg ax
    js loc_9518
    sub ax, 10h
    sub dx, 10h
loc_9518:
    pop cx
    loop loc_94FF
    pop cx
    pop dx
    pop ax
    ret
CODE ends
DATA segment word public 'DATA'
DATA ends
end
