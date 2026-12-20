ToChooseKeyboardJoystickMode:
        jmp     ChooseKeyboardJoystickMode
; prints "BLACK & WHITE OR COLOR? (B / C) " on text page 2, waits for B or C,
; stores 0 (B) or 1 (C) in D_001D, and jumps to ChooseKeyboardJoystickMode
BlackWhiteOrColor:
        jsr     func_6F3C
        jsr     func_4868
        lda     #$0A
        sta     D_0025
        jsr     func_485C
        lda     #$00
        sta     D_0024
        ldx     #$00
@L_4837:
        lda     D_4886,x
        jsr     func_4A6A
        inx
        cpx     #$20
        bne     @L_4837
@L_4842:
        jsr     RDKEY
        cmp     #$C2            ; 'B' (high-bit ASCII)
        bcc     @L_4842
        cmp     #$C4            ; past 'C'
        bcs     @L_4842
        and     #$01            ; 0 for 'B', 1 for 'C'
        sta     D_001D
        jmp     ChooseKeyboardJoystickMode
; loads row D_0025 into A for Monitor VTABZ and jumps to func_485F to redirect
; the row base pointer onto text page 2 ($0800-$0BFF)
func_4854:
        lda     D_0025
        jsr     VTABZ
        jmp     func_485F
; computes the text row base address via Monitor VTAB and falls through to
; func_485F to redirect the row pointer onto text page 2 ($0800-$0BFF)
func_485C:
        jsr     VTAB
func_485F:
        lda     D_0029
        and     #$03
        ora     #$08
        sta     D_0029
        rts
; fills text page 2 ($0800-$0BFF) with spaces and sets D_0024 and D_0025 to 0
func_4868:
        lda     #$00
        sta     D_0025
        sta     D_0024
        ldx     #$04
        ldy     #$00
@L_4872:
        lda     #$A0
@L_4874:
        sta     D_0800,y   ; the inc below steps the high byte from $08 to $0B, then it is set back to $08
        iny
        bne     @L_4874
        inc     @L_4874+2
        dex
        bne     @L_4872
        lda     #$08
        sta     @L_4874+2
        rts
