func_7CF0:
        lda     #<D_7C9D
        ldy     #>D_7C9D
        jmp     func_7BBC
func_7CF7:
        ldx     #$04    ; func_7D0D stores each note's length here, and 4 after the tune
@L_7CF9:
        ldy     D_0005
@L_7CFB:
        dey
        iny
        pha
        pla
        pha
        pla
        pha
        pla
        dey
        bne     @L_7CFB
        bit     SPKR    ; Ctrl-S (func_6F77) switches this to TAPEOUT, which is silent
        dex
        bne     @L_7CF9
        rts
; plays a list of tones: reads byte pairs from the table at (A=low, Y=high) until a zero first byte,
; stores the first byte in D_0005 and patches the second into func_7CF7's ldx operand, then calls
; func_7CF7, func_6F5E and func_7D7B for each pair; restores that operand to 4 at the end
func_7D0D:
        sta     gPointer_14
        sty     gPointerHi_15
        lda     #$00
        sta     D_0006
@L_7D15:
        ldy     D_0006
        lda     (gPointer_14),y
        beq     @L_7D32
        sta     D_0005
        iny
        lda     (gPointer_14),y
        sta     func_7CF7+1
        jsr     func_7CF7
        jsr     func_6F5E
        jsr     func_7D7B
        inc     D_0006
        inc     D_0006
        bne     @L_7D15
@L_7D32:
        lda     #$04
        sta     func_7CF7+1
        rts
func_7D38:
        lda     #<D_7D3F
        ldy     #>D_7D3F
        jmp     func_7D0D
