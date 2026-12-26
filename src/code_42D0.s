; Draws a string of glyphs from the record at (gPointer_14),y: the first byte is the
; byte column, which steps by 1 after each glyph, the second the row, then one glyph code
; a byte until a byte with bit 7 set. Leaves the offset past the record in D_000B.
func_42D0:
        lda     (gPointer_14),y
        sta     D_0004
        iny
        lda     (gPointer_14),y
        sta     D_0010
        sta     D_000A
        iny
        sty     D_000B
@L_42DE:
        ldy     D_000B
        lda     (gPointer_14),y
        bmi     @L_4303
        beq     @L_42F6
        cmp     #$20
        beq     @L_42F9
        cmp     #$21
        beq     @L_4306
        cmp     #$03
        bcs     @L_42F6
        ; codes 1 and 2 are drawn two rows lower than the others
        inc     D_0010
        inc     D_0010
@L_42F6:
        jsr     func_4316
@L_42F9:
        lda     D_000A
        sta     D_0010
        inc     D_000B
        inc     D_0004
        bne     @L_42DE
@L_4303:
        inc     D_000B
        rts
@L_4306:
        ; code $21 draws entry 32 of the 9-byte glyph table at D_450A+$49: func_55A6
        ; reads the glyph from the operand these stores write
        lda     #<(D_450A+$169)
        sta     func_55A6+$C
        lda     #>(D_450A+$169)
        sta     func_55A6+$D
        jsr     func_4338
        jmp     @L_42F9
; points the operand of func_55A6 at entry A of the 9-byte glyph table at D_450A+$49,
; then falls into func_4338, which draws it
func_4316:
        sta     D_0009
        asl     a
        asl     a
        asl     a
        adc     D_0009
        sta     func_55A6+$C
        lda     #>(D_450A+$49)
        sta     func_55A6+$D
        bcc     @L_432A
        inc     func_55A6+$D
@L_432A:
        clc
        lda     func_55A6+$C
        adc     #<(D_450A+$49)
        sta     func_55A6+$C
        bcc     func_4338
        inc     func_55A6+$D
func_4338:
        lda     #$01
        sta     D_001A
        lda     #$09
        sta     D_0018
        lda     #$00
        sta     D_0003
        jsr     func_55A6
        jsr     func_6F5E
        ldx     #$50
        jmp     func_6CE8
