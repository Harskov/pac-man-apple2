; ORs eight rows of two pattern bytes into the screen through (gPointer_12), from the table whose
; address func_61B6 or func_7159 stores in both operands; D_0003, times 16, picks the entry.
; Probably a sprite or tile draw (not confirmed).
func_693A:
        lda     #$F8
        sta     D_0018
        jsr     func_5933
        lda     D_0003
        asl     a
        asl     a
        asl     a
        asl     a
        sta     D_0003
@L_6949:
        jsr     func_5B58
        ldx     D_0003
        ldy     D_0004
        lda     $0666,x    ; the table address the caller stores
        ora     (gPointer_12),y
        sta     (gPointer_12),y
        iny
        inx
        lda     $0666,x    ; the table address the caller stores
        ora     (gPointer_12),y
        sta     (gPointer_12),y
        inx
        stx     D_0003
        inc     D_0010
        inc     D_0018
        bne     @L_6949
        rts
func_696A:
        lda     D_0050
        asl     a
        tax
        lda     func_6978+$1A,x
        sta     D_0004
        lda     func_6978+$1B,x
        sta     D_0010
; fills 12 rows of 8 bytes of $80 each, starting at the column in D_0004 and the row in D_0010; probably blanks a block of the hi-res screen
func_6978:
        lda     #$0C
        sta     D_0018
@L_697C:
        jsr     func_5B58
        ldy     D_0004
        ldx     #$08
        lda     #$80
@L_6985:
        sta     (gPointer_12),y
        iny
        dex
        bne     @L_6985
        inc     D_0010
        dec     D_0018
        bne     @L_697C
        rts
        .byte   $00,$5E,$00,$10,$20,$10,$00,$33
        .byte   $20,$33,$20,$5E
func_699E:
        jsr     func_7D9A
; Runs ten passes. Each pass ANDs three table bytes into the bytes at (gPointer_12),y and sets bit 7 of each; what it draws is not known.
func_69A1:
        lda     #$F6
        sta     D_0018
        jsr     func_5933
        asl     D_0003
        asl     D_0003
@L_69AC:
        jsr     func_5B58
        lda     #$03
        sta     D_0009
        ldx     D_0003
        ldy     D_0004
@L_69B7:
        lda     D_69CD,x    ; func_69E9 points this at D_6A04 for one call
        and     (gPointer_12),y
        ora     #$80
        sta     (gPointer_12),y
        iny
        inx
        dec     D_0009
        bne     @L_69B7
        inc     D_0010
        inc     D_0018
        bne     @L_69AC
        rts
