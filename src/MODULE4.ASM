; Prehistorik 2 (PRE2.EXE), link module 4 of 4
; module interface (tools/symtab.py)
public RunCallbackMapScreen
public RunGameOverScreen
public ShowWorldMapScrollIn
DATA segment word public 'DATA'
extrn CameraCol:word
extrn CameraRow:word
extrn CodeEntryState:byte
extrn CodeInputCount:word
extrn CurrentLevel:byte
extrn DemoPlayback:byte
extrn DrawPage:word
extrn EndSignal:byte
extrn FineScroll:byte
extrn FontSheetSegment:word
extrn FrameCallback:word
extrn GameOverAnimFrame:word
extrn InputFire:byte
extrn LastScanCode:byte
extrn MapMarkerFrameOffset:word
extrn MapMarkerFrameSegment:word
extrn MapMarkerFrameSize:word
extrn MapNodeTable:word
extrn MapNodeTableY:word
extrn MapScrollX:word
extrn MapScrollY:word
extrn NextFreeSegment:word
extrn PrevMapScrollX:word
extrn PrevMapScrollY:word
extrn PrevScreenStartOffset:word
extrn ScreenExitRequested:byte
extrn ScreenFirstFrame:byte
extrn ScreenStartOffset:word
extrn ShakeRows:word
extrn SlowTickCount:word
extrn SpritePassCounter:byte
extrn TextAdvance:byte
extrn WavePhase:byte
DATA ends
; end module interface
include RECORDS.INC
CODE segment word public 'CODE'
assume cs:CODE, ds:DATA, es:nothing, ss:nothing
; module interface (tools/symtab.py)
extrn ActivateResourceSlot:near
extrn ComputePasswordCode:near
extrn CpuClass:byte
extrn DisableVideoOutput:near
extrn DrawSpriteObjects:near
extrn EnableVideoOutput:near
extrn FadeOutPaletteToBlack:near
extrn NextWindRandom:near
extrn PageInResource:near
extrn PollInputState:near
extrn PresentFrame:near
extrn SetCpuWriteMode:near
extrn SetLatchCopyMode:near
; end module interface

; World map (stage select) scroll-in; called by LevelRestart for CurrentLevel 0..9 only (never
;   0Ah..0Fh),
; also during the attract demo. The castle test (levels 8/9 in beginner mode) runs before it.
; MAP.SQZ (slot 5) is a 640 x 200 EGA picture: 4 planes x 16000 bytes (80-byte rows, MSB left,
;   plane stride 3E80h). The not/and/or loop stamps sprite frame 457 (MapMarkerFrame*, 40 x 34 px:
;   mask block then 4 colour blocks) into that buffer at node MapNodeTable[level]:
; byte column x / 8, row (y - 20h) & FFh. Then MapScrollX runs 8 .. 639 shown, +1 per retrace frame
;   (pel pan =
; MapScrollX & 7, CRTC start = MapScrollX / 8): whenever the old MapScrollX is a multiple of
;   8, byte column
; MapScrollX/8 - 1 (200 rows, all planes) is copied into the 40-byte-pitch VRAM ring (masked
;   1FFFh), so the
; picture slides left through a 312-pixel window: window pixel (p, r) shows map pixel
;   (MapScrollX - 320 + p, r + 1), so the last frame (639) shows columns 319..630.
; Holds 70 retraces, then FadeOutPaletteToBlack.
; In: CurrentLevel (0..9, unchecked). DAC 0..15 from ds:B0E8h; music slot 2 (CARTE.TRK, no-op
;   in demo).
; Out: LastScanCode = 0, EndSignal = 0 (a key pressed during the map is swallowed, also in
;   demo).
; Notes: ends early only when InputFire (button) is set, polled once per frame and per hold
;   iteration.
;   PollInputState records these frames in the demo log. 632 scroll frames (~9 s) + 70 hold
;   (~1 s).
ShowWorldMapScrollIn:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    call DisableVideoOutput
    mov ax, 2
    call ActivateResourceSlot
    mov cx, 5
    call PageInResource
    mov ax, seg DATA
    mov ds, ax
    mov es, word ptr NextFreeSegment
    mov bl, byte ptr CurrentLevel
    xor bh, bh
    shl bx, 1
    shl bx, 1
    mov dx, word ptr [bx+MapNodeTable]
    shr dx, 1
    shr dx, 1
    shr dx, 1
    mov ax, word ptr [bx+MapNodeTableY]
    sub ax, 20h
    mov ah, 50h
    mul ah
    add ax, dx
    mov di, ax
    mov dx, word ptr MapMarkerFrameSize
    shr dl, 1
    shr dl, 1
    shr dl, 1
    mov si, word ptr MapMarkerFrameOffset
    mov ds, word ptr MapMarkerFrameSegment
    mov cl, dl
    xor ch, ch
    mov bp, cx
    neg bp
    add bp, 50h
    mov al, cl
    mul dh
    mov bx, ax
loc_9585:
    mov cl, dl
loc_9587:
    mov al, byte ptr [si]
    not al
    and byte ptr es:[di], al
    and byte ptr es:[di+3E80h], al
    and byte ptr es:[di+7D00h], al
    and byte ptr es:[di-4480h], al
    mov al, byte ptr [bx+si]
    or byte ptr es:[di], al
    add si, bx
    mov al, byte ptr [bx+si]
    or byte ptr es:[di+3E80h], al
    add si, bx
    mov al, byte ptr [bx+si]
    or byte ptr es:[di+7D00h], al
    add si, bx
    mov al, byte ptr [bx+si]
    or byte ptr es:[di-4480h], al
    sub si, bx
    sub si, bx
    sub si, bx
    inc si
    inc di
    loop loc_9587
    add di, bp
    dec dh
    jne loc_9585
    mov ax, seg DATA
    mov ds, ax
    mov ax, 0A000h
    mov es, ax
    xor ax, ax
    mov word ptr MapScrollY, ax
    mov word ptr PrevMapScrollX, ax
    mov word ptr PrevMapScrollY, ax
    mov word ptr MapScrollX, 8
    push es
    push ds
    pop es
    mov dx, 0B0E8h
    xor bx, bx
    mov ax, 1012h
    mov cx, 10h
    int 10h
    pop es
    call EnableVideoOutput
    call SetCpuWriteMode
    mov dx, 3D4h
    mov ax, 2411h
    out dx, ax
    mov ax, 0E217h
    out dx, ax
    mov ax, 2601h
    out dx, ax
    mov dl, 0C4h
    mov al, 2
    out dx, al
loc_9613:
    mov ax, 28h
    mul word ptr MapScrollY
    mov bx, word ptr MapScrollX
    shr bx, 1
    shr bx, 1
    shr bx, 1
    add bx, ax
    and bh, 1Fh
    mov dx, 3D4h
    mov al, 0Ch
    mov ah, bh
    out dx, ax
    inc ax
    mov ah, bl
    out dx, ax
    xchg word ptr ScreenStartOffset, bx
    mov word ptr PrevScreenStartOffset, bx
    call SetCpuWriteMode
    sti
    call PollInputState
    call WaitNextVerticalRetrace
    cli
    mov dx, 3C4h
    mov al, 2
    out dx, al
    mov dx, 3C0h
    mov al, 33h
    out dx, al
    mov al, byte ptr MapScrollX
    and al, 7
    out dx, al
    mov dx, word ptr MapScrollX
    inc word ptr MapScrollX
    test dl, 7
    jne loc_969C
    mov bp, 1FFFh
    mov ds, word ptr NextFreeSegment
    shr dx, 1
    shr dx, 1
    shr dx, 1
    dec dx
    mov si, dx
    mov di, si
    mov dx, 3C5h
    mov al, 1
loc_967E:
    out dx, al
    mov cx, 0C8h
loc_9682:
    and di, bp
    movsb
    add si, 4Fh
    add di, 27h
    loop loc_9682
    sub di, 1F40h
    shl al, 1
    cmp al, 10h
    jb loc_967E
    mov ax, seg DATA
    mov ds, ax
loc_969C:
    cmp byte ptr ds:InputFire, 0
    jne loc_96C1
    cmp word ptr ds:MapScrollX, 280h
    jae loc_96AE
    jmp near ptr loc_9613
loc_96AE:
    sti
    mov cx, 46h
loc_96B2:
    call WaitNextVerticalRetrace
    call PollInputState
    cmp byte ptr ds:InputFire, 0
    jne loc_96C1
    loop loc_96B2
loc_96C1:
    mov ax, seg DATA
    mov ds, ax
    sti
    call FadeOutPaletteToBlack
    mov byte ptr LastScanCode, 0
    mov byte ptr EndSignal, 0
    ret

; Scrolling pattern screen with a frame callback; runs until ScreenExitRequested is nonzero.
;   Used for
; the MODE choice (UpdateModeSelectFrame) and ENTER CODE (UpdateCodeEntryFrame).
; In: DX = frame callback (near code offset). Music slot 1 (CODE.TRK); MOTIF.SQZ (slot 6) at
;   NextFreeSegment: its first two 8000-byte planes become VRAM planes 0 and 1 (pattern); eight
;   pixel-phase font tables (1080h bytes each: 43 glyph records of 60h bytes + a blank) are
;   then built
;   over it from the ALLFONTS segment FontSheetSegment offset 1FE0h (0560h words per phase).
; Per retrace frame: CRTC start = (MapScrollY * 40 + MapScrollX / 8) & 1FFFh, pel pan =
;   MapScrollX & 7
;   (skipped on the first frame), callback with interrupts disabled, then one byte column when
;   bit 3 of
;   MapScrollX changed and (MapScrollY - PrevMapScrollY) rows (41 bytes) are copied inside VRAM.
;   CRTC regs 11h/17h/01h = 24h/E2h/26h: 39 visible byte columns (312 px). DAC 0..15 from
;   ds:B118h.
; Out: FadeOutPaletteToBlack at the end (stale FadeEntryCount). The callback leaves the result
;   in
;   CurrentLevel / ExpertFlag. Quirk: the loop relies on BP = 1FFFh left by AdvanceMapFrame.
RunCallbackMapScreen:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov word ptr FrameCallback, dx
    mov ax, 1
    call ActivateResourceSlot
    call DisableVideoOutput
    mov cx, 6
    call PageInResource
    mov ax, 0A000h
    mov es, ax
    mov ds, word ptr NextFreeSegment
    xor si, si
    xor di, di
    call SetCpuWriteMode
    mov dx, 3D4h
    mov ax, 2411h
    out dx, ax
    mov ax, 0E217h
    out dx, ax
    mov ax, 2601h
    out dx, ax
    mov dx, 3C4h
    mov al, 2
    out dx, al
    inc dx
    mov al, 1
loc_9717:
    out dx, al
    mov cx, 0FA0h
    rep movsw
    xor di, di
    shl al, 1
    cmp al, 4
    jb loc_9717
    mov ax, seg DATA
    mov ds, ax
    mov es, word ptr NextFreeSegment
    mov ds, word ptr FontSheetSegment
    mov dh, 0
    xor di, di
loc_9736:
    mov si, 1FE0h
    mov cx, 560h
loc_973C:
    lodsw
    xchg al, ah
    xor dl, dl
    mov bl, dh
    or bl, bl
    je loc_974F
loc_9747:
    shr ax, 1
    rcr dl, 1
    dec bl
    jne loc_9747
loc_974F:
    xchg al, ah
    stosw
    mov al, dl
    stosb
    loop loc_973C
    mov cx, 30h
    xor ax, ax
    rep stosw
    inc dh
    cmp dh, 8
    jb loc_9736
    mov ax, seg DATA
    mov ds, ax
    mov ax, 0A000h
    mov es, ax
    xor ax, ax
    mov word ptr MapScrollX, ax
    mov word ptr MapScrollY, ax
    mov word ptr PrevMapScrollX, ax
    mov word ptr PrevMapScrollY, ax
    mov word ptr CodeInputCount, ax
    mov byte ptr ScreenExitRequested, al
    mov byte ptr CodeEntryState, 0
    mov byte ptr TextAdvance, 4
    mov byte ptr WavePhase, 2
    mov byte ptr ScreenFirstFrame, 1
    push es
    push ds
    pop es
    mov dx, 0B118h
    xor bx, bx
    mov ax, 1012h
    mov cx, 10h
    int 10h
    pop es
loc_97A8:
    mov ax, 28h
    mul word ptr MapScrollY
    mov bx, word ptr MapScrollX
    shr bx, 1
    shr bx, 1
    shr bx, 1
    add bx, ax
    and bh, 1Fh
    mov dx, 3D4h
    mov al, 0Ch
    mov ah, bh
    out dx, ax
    inc ax
    mov ah, bl
    out dx, ax
    xchg word ptr ScreenStartOffset, bx
    mov word ptr PrevScreenStartOffset, bx
    call SetCpuWriteMode
    sti
    call WaitVerticalRetraceStart
    cli
    mov dx, 3C4h
    mov al, 2
    out dx, al
    cmp byte ptr ds:ScreenFirstFrame, 0
    mov byte ptr ScreenFirstFrame, 0
    jne loc_97F8
    mov dx, 3C0h
    mov al, 33h
    out dx, al
    mov al, byte ptr MapScrollX
    and al, 7
    out dx, al
loc_97F8:
    call word ptr FrameCallback
    mov ax, seg DATA
    mov ds, ax
    call SetLatchCopyMode
    mov al, byte ptr PrevMapScrollX
    mov ah, byte ptr MapScrollX
    and ax, 808h
    cmp al, ah
    je loc_9836
    mov si, word ptr ScreenStartOffset
    add si, 27h
    lea di, [si-28h]
    mov cx, 0C8h
    mov ax, 0A000h
    mov ds, ax
loc_9824:
    and si, bp
    and di, bp
    movsb
    add si, 27h
    add di, 27h
    loop loc_9824
    mov ax, seg DATA
    mov ds, ax
loc_9836:
    mov dx, word ptr MapScrollY
    sub dx, word ptr PrevMapScrollY
    je loc_9877
    js loc_984D
    mov si, word ptr ScreenStartOffset
    dec si
    lea di, [si+1F18h]
    jmp short loc_9860
loc_984D:
    neg dx
    mov si, word ptr ScreenStartOffset
    dec si
    mov al, 28h
    mul dl
    sub si, ax
    mov di, si
    add si, 1F18h
loc_9860:
    mov ax, 0A000h
    mov ds, ax
    mov al, 29h
    mul dl
    mov cx, ax
loc_986B:
    and si, bp
    and di, bp
    movsb
    loop loc_986B
    mov ax, seg DATA
    mov ds, ax
loc_9877:
    cmp byte ptr ds:ScreenExitRequested, 0
    jne loc_9881
    jmp near ptr loc_97A8
loc_9881:
    sti
    call FadeOutPaletteToBlack
    ret

; Draws a string with the map font. The string at DS:BX ends at the first byte below '0' other
;   than
; space (NUL, '-', ...). Glyph index: space = 2Bh (blank), '0'..'9' = 0..9, other bytes = char
;   - 37h
; ('A' = 10 .. 'Z' = 35, '[' = 36 = empty box; bytes between '9' and 'A' alias).
; In: BX = string offset, ES = A000h, DS = DATA, BP = 1FFFh, TextCursorOffset (word at
;   ds:B1A6h) = origin,
;   TextAdvance = cell advance in bytes, TextFontBank = phase * 1080h, NextFreeSegment = font
;   tables,
;   ScreenStartOffset / PrevScreenStartOffset (ring start now / last frame).
; Out: BX after the terminator; the cursor was advanced by TextAdvance before each glyph is
;   drawn.
; Per glyph: erase 3 bytes x 12 rows in map planes 2,3 at the previous frame's origin, then
;   draw 3 x 12 in
; plane 2 then plane 3 from TextFontBank + index * 60h + 6 (plane 3 data 12 bytes further on).
; Row pitch 40, each row address masked with BP. Clobbers AX, CX, SI, DI, DX, flags.
DrawFontString:
    mov al, byte ptr [bx]
    inc bx
    mov dl, byte ptr ds:[0B1ABh]
    xor dh, dh
    cmp al, 20h
    jne loc_9897
    mov al, 2Bh
    jmp short loc_98A1
loc_9897:
    sub al, 30h
    jb loc_98FF
    cmp al, 9
    jbe loc_98A1
    sub al, 7
loc_98A1:
    mov ah, 60h
    mul ah
    add ax, word ptr ds:[0B1ACh]
    add ax, 6
    mov si, ax
    add word ptr ds:[0B1A6h], dx
    mov ax, word ptr ds:[0B1A6h]
    add ax, 50h
    mov di, ax
    add ax, word ptr ds:[0B1A1h]
    push ax
    add di, word ptr ds:[0B1A3h]
    mov ds, word ptr ds:[2875h]
    mov dx, 3C5h
    mov al, 0Ch
    out dx, al
    mov cx, 0Ch
    xor ax, ax
loc_98D2:
    and di, bp
    stosw
    stosb
    add di, 25h
    loop loc_98D2
    pop di
    mov al, 4
loc_98DE:
    out dx, al
    mov cx, 0Ch
loc_98E2:
    and di, bp
    movsw
    movsb
    add di, 25h
    loop loc_98E2
    add si, 0Ch
    sub di, 1E0h
    shl al, 1
    cmp al, 10h
    jb loc_98DE
    mov ax, seg DATA
    mov ds, ax
    jmp short DrawFontString
loc_98FF:
    ret

; Busy-waits until the vertical retrace bit (port 3DAh bit 3) is set, i.e. a retrace has started.
; In: none. Out: none. Preserves AX and DX.
WaitVerticalRetraceStart:
    push ax
    push dx
    mov dx, 3DAh
loc_9905:
    in al, dx
    test al, 8
    je loc_9905
    pop dx
    pop ax
    ret

; Waits for the current retrace (if any) to end, then for the next one to start.
; In: none. Out: none. Preserves AX and DX. Port 3DAh bit 3 (vertical retrace).
; Notes: if the second read already shows a retrace, it returns at once (race window).
WaitNextVerticalRetrace:
    push ax
    push dx
    mov dx, 3DAh
loc_9912:
    in al, dx
    test al, 8
    jne loc_9912
    in al, dx
    test al, 8
    je loc_9905
    pop dx
    pop ax
    ret

; FrameCallback of the MODE screen: AdvanceMapFrame, draws "MODE" (advance 4, origin 0C38h)
;   and the
; choice "BEGINNER" / " EXPERT " (advance 3, origin 1185h) from ExpertFlag (ds:B197h).
; Input: when LastScanCode is a make code: Space or Enter held (KeyDownSpace | KeyDownEnter) ->
;   ScreenExitRequested++ (scan code left in place); otherwise LastScanCode = 0 and make codes
;   48h/4Bh/
;   4Dh/50h (arrows) toggle ExpertFlag. Break codes are ignored. The flags are levels: a key
;   still held
;   when the screen opens ends it after one frame. ExpertFlag persists between visits (0 at
;   start).
UpdateModeSelectFrame:
    call AdvanceMapFrame
    mov byte ptr ds:[0B1ABh], 4
    mov bx, 0B180h
    mov word ptr ds:[0B1A6h], 0C38h
    call DrawFontString
    mov word ptr ds:[0B1A6h], 1185h
    mov byte ptr ds:[0B1ABh], 3
    mov bx, 0B185h
    cmp byte ptr ds:[0B197h], 0
    je loc_994B
    mov bx, 0B18Eh
loc_994B:
    call DrawFontString
    mov bl, byte ptr ds:[2874h]
    test bl, 80h
    jne loc_9984
    mov al, byte ptr ds:[282Dh]
    or al, byte ptr ds:[2810h]
    jne loc_9980
    mov byte ptr ds:[2874h], 0
    cmp bl, 48h
    je loc_9979
    cmp bl, 4Bh
    je loc_9979
    cmp bl, 4Dh
    je loc_9979
    cmp bl, 50h
    jne loc_9984
loc_9979:
    xor byte ptr ds:[0B197h], 1
    jmp short loc_9984
loc_9980:
    inc byte ptr ds:[0B1B2h]
loc_9984:
    ret

; FrameCallback for the ENTER CODE screen: 4 hex digits. Advances the map and draws the prompt
; and the 4 input boxes (ds:B170h). Input is read only in CodeEntryState 0.
; In: CurrentLevel = 0FFh (set by the caller; stays 0FFh if the entry is cancelled).
; Out: on acceptance CurrentLevel = level mod 10 and ExpertFlag = level >= 10.
;      ScreenExitRequested is incremented at once on cancel, one frame after acceptance.
; States: 0 typing; 1 wrong code: CodeErrorTimer counts 8Ch (140) frames, then the boxes reset
;   (keys typed meanwhile stay in LastScanCode); 2 accepted, next frame exits.
; Input (state 0, once per frame): KeyDownSpace or KeyDownEnter held cancels. Otherwise a make
;   code in LastScanCode (break codes ignored) is consumed and looked up in the scan table
;   ds:B068h: '0'..'9' from keys 02h..0Bh, 'A' from 10h and 1Eh (Q/A, so both AZERTY and QWERTY
;   'A' work), 'B' 30h, 'C' 2Eh, 'D' 20h, 'E' 12h, 'F' 21h, '-' (ignored) for all others incl.
;   code 0 (no key). CodeValue = (CodeValue << 4) | nibble: after 4 digits it is the code.
; Check: (a) cheat: the last three rejected codes, oldest first CodeHistory0, 1, 2, hash to
;   (AX, BX, DX) = (36C8h, 8BD1h, 8E71h) - only DEAD C0DE F00D and ADDE C0DE F00D do - and
;   CodeValue - 1 <= 13h: level = CodeValue - 1 (0001h..0014h select index 0..13h; 0014h is
;   expert stage 9, which has no table code). (b) CodeValue == ComputePasswordCode(i) for the
;   first i in 0..12h: level = i. Otherwise rejected: the history shifts (CodeHistory0 <- 1 <-
;   2 <- CodeValue), state 1. Accepted codes and cancels leave the history unchanged.
; Notes: the history is never reset; before three rejections it holds the uninitialised bytes
;   beyond the file image. Quirk: the key that opened the screen ('2', 03h) is still the last
;   make code if it was not released before the first frame, and is then typed as a '2'.
UpdateCodeEntryFrame:
    call AdvanceMapFrame
    mov byte ptr ds:[0B1ABh], 3
    mov bx, 0B175h
    mov word ptr ds:[0B1A6h], 0AF2h
    call DrawFontString
    mov byte ptr ds:[0B1ABh], 4
    mov bx, 0B170h
    mov word ptr ds:[0B1A6h], 12C9h
    call DrawFontString
    cmp byte ptr ds:[0B1AAh], 1
    jne loc_99B4
    jmp near ptr loc_9AB4
loc_99B4:
    cmp byte ptr ds:[0B1AAh], 2
    jne loc_99BE
    jmp near ptr loc_9AC4
loc_99BE:
    mov bl, byte ptr ds:[2874h]
    test bl, 80h
    je loc_99CA
    jmp near ptr loc_9ADF
loc_99CA:
    mov al, byte ptr ds:[282Dh]
    or al, byte ptr ds:[2810h]
    je loc_99D6
    jmp near ptr loc_9AC4
loc_99D6:
    mov byte ptr ds:[2874h], 0
    xor bh, bh
    mov al, byte ptr [bx-4F98h]
    cmp al, 2Dh
    jne loc_99E8
    jmp near ptr loc_9ADF
loc_99E8:
    mov ah, al
    sub ah, 30h
    cmp ah, 9
    jbe loc_99F5
    sub ah, 7
loc_99F5:
    mov dx, word ptr ds:[0B1B9h]
    mov cl, 4
    shl ah, cl
    shl ah, 1
    rcl dx, 1
    shl ah, 1
    rcl dx, 1
    shl ah, 1
    rcl dx, 1
    shl ah, 1
    rcl dx, 1
    mov word ptr ds:[0B1B9h], dx
    mov bx, word ptr ds:[0B1A8h]
    mov byte ptr [bx-4E90h], al
    inc word ptr ds:[0B1A8h]
    inc bl
    cmp bl, 4
    jae loc_9A27
    jmp near ptr loc_9ADF
loc_9A27:
    push bp
    mov word ptr ds:[0B1B0h], 0
    mov di, word ptr ds:[0B1B3h]
    mov si, word ptr ds:[0B1B5h]
    mov bp, word ptr ds:[0B1B7h]
    mov ax, di
    rol ax, 1
    rol ax, 1
    mul ah
    xor ax, si
    mul bp
    mov bx, ax
    add bx, si
    ror bx, 1
    rol bl, 1
    xor bl, bh
    xor bx, bp
    pop bp
    cmp ax, 36C8h
    jne loc_9A6E
    cmp bx, 8BD1h
    jne loc_9A6E
    cmp dx, 8E71h
    jne loc_9A6E
    mov dx, word ptr ds:[0B1B9h]
    dec dx
    cmp dx, 13h
    jbe loc_9A9B
loc_9A6E:
    xor dx, dx
loc_9A70:
    mov ax, dx
    call ComputePasswordCode
    cmp word ptr ds:[0B1B9h], ax
    je loc_9A9B
    inc dx
    cmp dx, 12h
    jbe loc_9A70
    mov si, 0B1B5h
    mov ax, word ptr [si]
    mov word ptr [si-2], ax
    mov ax, word ptr [si+2]
    mov word ptr [si], ax
    mov ax, word ptr [si+4]
    mov word ptr [si+2], ax
    mov byte ptr ds:[0B1AAh], 1
    jmp short loc_9ADF
loc_9A9B:
    mov al, 0
    cmp dl, 0Ah
    jb loc_9AA6
    sub dl, 0Ah
    inc ax
loc_9AA6:
    mov byte ptr ds:[2D8Ah], dl
    mov byte ptr ds:[0B197h], al
    mov byte ptr ds:[0B1AAh], 2
    jmp short loc_9ADF
loc_9AB4:
    inc word ptr ds:[0B1B0h]
    mov bx, word ptr ds:[0B1B0h]
    sub bx, 8Ch
    jb loc_9ADF
    jmp short loc_9AC8
loc_9AC4:
    inc byte ptr ds:[0B1B2h]
loc_9AC8:
    mov bx, 0B170h
    mov word ptr [bx], 5B5Bh
    mov word ptr [bx+2], 5B5Bh
    mov byte ptr ds:[0B1AAh], 0
    mov word ptr ds:[0B1A8h], 0
loc_9ADF:
    ret

; Per-frame scroll update shared by both callbacks. PrevMapScrollX = MapScrollX; MapScrollX -=
;   4;
; WavePhase += 1; if CpuClass != 0: PrevMapScrollY = MapScrollY and MapScrollY +=
;   SineTable[WavePhase]
; sar 4 (signed bytes, so -4..+4 rows per frame, period 256 frames); TextFontBank = (old
;   MapScrollX & 7)
; * 1080h (selects the pixel-phase font table; only phases 0 and 4 occur).
; In: DS = DATA. Out: BP = 1FFFh (callers and the loop rely on it), AX, BX, CL, SI, flags.
AdvanceMapFrame:
    mov bp, 1FFFh
    mov ax, word ptr ds:[0B19Dh]
    sub ax, 4
    xchg word ptr ds:[0B19Dh], ax
    mov word ptr ds:[0B199h], ax
    add byte ptr ds:[0B1A5h], 1
    cmp byte ptr cs:CpuClass, 0
    je loc_9B14
    mov al, byte ptr ds:[0B1A5h]
    mov bx, 6F90h
    xlat
    cbw
    mov cl, 4
    sar ax, cl
    add ax, word ptr ds:[0B19Fh]
    xchg word ptr ds:[0B19Fh], ax
    mov word ptr ds:[0B19Bh], ax
loc_9B14:
    mov al, byte ptr ds:[0B199h]
    and ax, 7
    mov si, 1080h
    mul si
    mov word ptr ds:[0B1ACh], ax
    ret

; GAME OVER screen. Returns at once (no fade) when DemoPlayback != 0 (attract demo).
; Setup: PageInResource(0Bh) GAMEOVER.SQZ (4 planes x 8000 bytes); 8000 zero bytes are written
;   at VRAM
; 3F40h..5E7Fh, then each plane is copied to 5E80h (DI is not reset after the clear: quirk,
;   the picture sits
; below the black block). DAC 0..15 from ds:AFE8h. Render slots 0..115: frame = FFFFh. Slots
;   1..8 = the
; letters of "GAMEOVER" (ds:B018h): X = 2Ch + 18h*i (+30h after the 4th), Y = 0E0h, frame =
;   ASCII + 0B0h,
; velocity (+0Eh) = NextWindRandom & 7 (first four forced to 1 when 0). Slots 19..22 = static
;   decor
; (X 150, Y 309/264/289/281, frames 64h/1C4h/68h/62h; slot 21's frame is GameOverAnimFrame).
;   Slots 31..33 =
; three orbiting creatures (phase +8 = 0, 55h, 0AAh; paths B020h, B032h, B054h). Slots 11, 12
;   receive the
; front-half copies (see UpdateGameOverSprites).
; Loop (one PresentFrame = 3 timer ticks per frame): UpdateGameOverSprites, CopyBackdropStrip,
;   DrawSpriteObjects, PresentFrame, PollInputState, WaitNextVerticalRetrace. Exit when
;   SlowTickCount >= 276h
;   (630 ticks, 34.6 s) or InputFire (button; no release wait, so a button held from play ends
;   it after
;   one frame). Then FadeOutPaletteToBlack. SlowTickCount is zeroed at the start.
; Callers: GameOverPath, after TryShowIntroKeyed and ActivateResourceSlot(11h); the caller
;   then resets
;   CurrentLevel, score, ExtraLifeBlocks and returns AX = 1 to LevelRestart (front end).
RunGameOverScreen:
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    xor ax, ax
    cmp byte ptr DemoPlayback, al
    je loc_9B35
    jmp near ptr loc_9C86
loc_9B35:
    mov word ptr CameraCol, ax
    mov word ptr CameraRow, ax
    mov word ptr ShakeRows, ax
    mov byte ptr FineScroll, al
    mov cx, 0Bh
    call PageInResource
    mov ax, 0A000h
    mov es, ax
    mov di, 3F40h
    mov ds, word ptr NextFreeSegment
    xor si, si
    mov dx, 3C4h
    mov al, 2
    out dx, al
    inc dx
    mov al, 0Fh
    out dx, al
    xor ax, ax
    mov cx, 0FA0h
    rep stosw
    mov al, 1
loc_9B68:
    out dx, al
    mov cx, 0FA0h
    rep movsw
    sub di, 1F40h
    shl al, 1
    cmp al, 10h
    jb loc_9B68
    mov ax, seg DATA
    mov ds, ax
    mov es, ax
    mov dx, 0AFE8h
    xor bx, bx
    mov ax, 1012h
    mov cx, 10h
    int 10h
    mov di, 4F0Ah
    mov ax, 0FFFFh
    mov cx, 74h
loc_9B95:
    mov word ptr [di+4], ax
    add di, 12h
    loop loc_9B95
    mov di, 4F1Ch
    mov cx, 4
    mov si, 0B018h
    mov dx, 2Ch
    mov bx, 0E0h
loc_9BAC:
    lodsb
    xor ah, ah
    add ax, 0B0h
    mov word ptr [di+4], ax
    mov word ptr [di], dx
    mov word ptr [di+2], bx
    call NextWindRandom
    and ax, 7
    jne loc_9BC3
    inc ax
loc_9BC3:
    mov word ptr [di+0Eh], ax
    add dx, 18h
    add di, 12h
    loop loc_9BAC
    mov cx, 4
    add dx, 30h
loc_9BD4:
    lodsb
    xor ah, ah
    add ax, 0B0h
    mov word ptr [di+4], ax
    mov word ptr [di], dx
    mov word ptr [di+2], bx
    call NextWindRandom
    and ax, 7
    mov word ptr [di+0Eh], ax
    add dx, 18h
    add di, 12h
    loop loc_9BD4
    add di, 0B4h
    mov ax, 96h
    mov word ptr [di], ax
    mov word ptr [di+2], 135h
    mov word ptr [di+4], 64h
    add di, 12h
    mov word ptr [di], ax
    inc word ptr [di]
    mov word ptr [di+2], 108h
    mov word ptr [di+4], 1C4h
    add di, 12h
    mov word ptr [di], ax
    mov word ptr [di+2], 121h
    mov word ptr [di+4], 68h
    add di, 12h
    mov word ptr [di], ax
    mov word ptr [di+2], 119h
    mov word ptr [di+4], 62h
    mov di, 5138h
    mov byte ptr [di+8], 0
    mov word ptr [di+0Ch], 0B020h
    add di, 12h
    mov byte ptr [di+8], 55h
    mov word ptr [di+0Ch], 0B032h
    add di, 12h
    mov byte ptr [di+8], 0AAh
    mov word ptr [di+0Ch], 0B054h
    add di, 12h
    mov word ptr SlowTickCount, 0
loc_9C62:
; The frame loop: FineScroll, sprites, the copy, the input sample, the retrace wait; ends
; on the 630-tick timeout or InputFire (see RunGameOverScreen).
    call UpdateGameOverSprites
    call CopyBackdropStrip
    call DrawSpriteObjects
    call PresentFrame
    call PollInputState
    call WaitNextVerticalRetrace
    cmp word ptr ds:SlowTickCount, 276h
    jae loc_9C83
    cmp byte ptr ds:InputFire, 0
    je loc_9C62
loc_9C83:
    call FadeOutPaletteToBlack
loc_9C86:
    ret

; Copies 1B80h bytes (176 rows x 40) inside VRAM, all four planes at once (latch copy), from
; 3F40h + 28h * FineScroll to DrawPage. All registers are preserved.
; Notes: leaves write mode 1 set. The source starts in the black block (3F40h..5E7Fh) and runs
;   into the
;   picture (5E80h..7DBFh); FineScroll 0..185 therefore scrolls the picture up from black. At
;   185 the
;   strip shows 15 black rows then picture rows 0..160. The old text naming DrawPage is wrong.
CopyBackdropStrip:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    push ds
    push es
    push bp
    call SetLatchCopyMode
    mov ax, 0A000h
    mov es, ax
    mov di, word ptr ds:DrawPage
    mov dx, 3C4h
    mov ax, 0F02h
    out dx, ax
    mov al, 28h
    mul byte ptr FineScroll
    mov si, ax
    add si, 3F40h
    mov cx, 1B80h
    push es
    pop ds
    rep movsb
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

; One GAME OVER animation step. FineScroll += 1 up to 0B9h. Every 4th frame (SpritePassCounter & 3
;   == 0)
; GameOverAnimFrame cycles 68h..6Dh. Letters (slots 1..8): v = v + 1, if signed v >= 8 then v
;   = 1 - v
; (8 -> -7), Y += v (period 15, a 28 px hop). Creatures (slots 31..33): slot(n - 164h).frame =
;   FFFFh
; (clears the archive slots 11, 12, 13); X = 150 + (SineTable[ph] * 41h >> 6); dy =
;   CosineTable[ph] * 0Ah >> 6;
; Y = 135h + dy; +6 = dy; ph += 2; frame = path script word + 138h (negative script word =
;   relative jump back)
; with the mirror bit set when dy < 0.
; Depth sort: bubble sort of the three records into strictly decreasing Y (slot 31 largest):
;   if next.Y >=
; current.Y swap and restart. Equal Y would never terminate (swap test is >=), but the three
;   phases 0, 55h,
; 0AAh (+2 per frame) never give equal Y with the shipped CosineTable.
; Archive: for the first two sorted records with Y >= 135h (front half of the orbit, dy >= 0)
;   the record is
; copied to 4FD0h / 4FE2h and the original gets frame FFFFh. DrawSpriteObjects draws high
;   addresses first, so
; back creatures (31..33) are behind the decor (19..22), front copies (11, 12) in front,
;   letters last.
; In: records as set up by RunGameOverScreen. Out: records and FineScroll updated. Preserves
;   registers.
UpdateGameOverSprites:
    push ax
    push bx
    push cx
    push dx
    push di
    push si
    cmp byte ptr ds:FineScroll, 0B9h
    jae loc_9CD1
    inc byte ptr FineScroll
loc_9CD1:
    test byte ptr SpritePassCounter, 3
    jne loc_9CEA
    mov ax, word ptr GameOverAnimFrame
    and ah, 1Fh
    inc ax
    cmp ax, 6Eh
    jb loc_9CE7
    mov ax, 68h
loc_9CE7:
    mov word ptr GameOverAnimFrame, ax
loc_9CEA:
    mov si, 4F1Ch
    mov cx, 8
loc_9CF0:
    mov ax, word ptr [si+0Eh]
    inc ax
    cmp al, 8
    jl loc_9CFB
    neg ax
    inc ax
loc_9CFB:
    mov word ptr [si+0Eh], ax
    add word ptr [si+2], ax
    add si, 12h
    loop loc_9CF0
    mov si, 5138h
    mov cx, 3
loc_9D0C:
    mov word ptr [si-164h], 0FFFFh
    mov al, byte ptr [si+8]
    mov bx, 6F90h
    xlat
    cbw
    mov dx, 41h
    imul dx
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    add ax, 96h
    mov word ptr [si], ax
    mov al, byte ptr [si+8]
    mov bx, 7090h
    xlat
    cbw
    mov dx, 0Ah
    imul dx
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    sar dx, 1
    rcr ax, 1
    mov word ptr [si+6], ax
    add ax, 135h
    mov word ptr [si+2], ax
    add byte ptr [si+8], 2
    mov bx, word ptr [si+0Ch]
loc_9D71:
    mov ax, word ptr [bx]
    or ax, ax
    jns loc_9D7B
    add bx, ax
    jmp short loc_9D71
loc_9D7B:
    add ax, 138h
    mov dx, word ptr [si+6]
    and dx, 8000h
    or ax, dx
    mov word ptr [si+4], ax
    inc bx
    inc bx
    mov word ptr [si+0Ch], bx
    add si, 12h
    dec cx
    je loc_9D98
    jmp near ptr loc_9D0C
loc_9D98:
    mov cx, 2
    mov si, 5138h
loc_9D9E:
    lea di, [si+12h]
    mov ax, word ptr [si+2]
    cmp word ptr [di+2], ax
    jl loc_9DAE
    call SwapSpriteRecords
    jmp short loc_9D98
loc_9DAE:
    add si, 12h
    loop loc_9D9E
    mov di, 4FD0h
    mov si, 5138h
    mov cx, 2
loc_9DBC:
    cmp word ptr [si+2], 135h
    jl loc_9DCB
    call CopySpriteRecord
    mov word ptr [si+4], 0FFFFh
loc_9DCB:
    add si, 12h
    add di, 12h
    loop loc_9DBC
    pop si
    pop di
    pop dx
    pop cx
    pop bx
    pop ax
    ret

; Exchanges the 18-byte records at DS:SI and DS:DI.
; In: SI, DI. Out: records swapped. Preserves AX, CX, SI, DI.
SwapSpriteRecords:
    push ax
    push cx
    push si
    push di
    mov cx, 12h
loc_9DE1:
    mov al, byte ptr [si]
    xchg byte ptr [di], al
    mov byte ptr [si], al
    inc si
    inc di
    loop loc_9DE1
    pop di
    pop si
    pop cx
    pop ax
    ret

; Copies the 18-byte record at DS:SI to ES:DI (ES = DATA in RunGameOverScreen).
; In: SI, DI. Out: destination record set. Preserves CX, SI, DI.
CopySpriteRecord:
    push cx
    push si
    push di
    mov cx, 12h
    rep movsb
    pop di
    pop si
    pop cx
    ret
CODE ends
DATA segment word public 'DATA'
DATA ends
end
