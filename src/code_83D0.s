; loops until D_0060 drops below $10: every $28 turns it lowers D_0060 by 2,
; and every $21 turns it lowers D_0070 by 2 until D_0070 reaches $71
func_83D0:
        jsr     func_6F46
        jsr     func_6F2F
        jsr     func_8189
@L_83D9:
        dec     D_0059
        bne     @L_840C
        lda     #$28
        sta     D_0059
        lda     #$80
        ldy     #$7C
        ldx     #$81
        jsr     func_8180
        lda     #$81
        ldy     #$7C
        ldx     #$81
        jsr     func_8180
        jsr     func_7D80
        jsr     func_699E
        sec
        lda     D_0060
        sbc     #$02
        sta     D_0060
        cmp     #$10
        bcc     @L_847D
        jsr     func_7D80
        inc     D_0066
        jsr     func_79A4
@L_840C:
        jsr     func_6CE6
        dec     D_0080
        bne     @L_83D9
        lda     #$21
        sta     D_0080
        lda     D_0070
        cmp     #$71
        beq     @L_83D9
        jsr     func_7D8D
        jsr     func_699E
        sec
        lda     D_0070
        sbc     #$02
        sta     D_0070
        jsr     func_7D8D
        jsr     func_88A2
        lda     D_0070
        cmp     #$7B
        bcs     @L_83D9
        cmp     #$71
        beq     @L_844F
        sbc     #$73
        tax
        lda     #$A0
        sta     D_0080
        lda     @L_847E,x
        ldy     @L_847E+1,x
        ldx     #$7F
        jsr     func_8180
        jmp     @L_83D9
@L_844F:
        jsr     func_7D8D
        jsr     func_699E
        jsr     func_7D8D
        clc
        lda     D_000C
        adc     #$0A
        sta     D_000C
        jsr     func_699E
        jsr     func_7D8D
        jsr     func_88A2
        lda     #$74
        ldy     #$7D
        ldx     #$7F
        jsr     func_8180
        lda     #$76
        ldy     #$7E
        ldx     #$7F
        jsr     func_8180
        jmp     @L_83D9
@L_847D:
        rts
; the A and Y arguments for func_8180, one pair for each odd D_0070 from $73 to $79
@L_847E:
        .byte   $79,$7B,$7B,$7C,$7D,$7D,$7F,$7E
; lowers D_0060 by 2 every $26 turns and D_0070 by 2 every $21 turns until D_0060 drops below $20; then pauses,
; resets D_0070, D_0060 and D_0062, and raises D_0060 by 2 every $22 turns and D_0070 by 2 every $27 turns until
; D_0060 reaches $B0, passing func_7E1F the D_854A pointer that bit 1 of D_0066 selects
func_8486:
        jsr     func_6F46
        jsr     func_6F2F
        jsr     func_8189
@L_848F:
        dec     D_0059
        bne     @L_84B0
        lda     #$26
        sta     D_0059
        jsr     func_7D80
        jsr     func_699E
        sec
        lda     D_0060
        sbc     #$02
        sta     D_0060
        cmp     #$20
        bcc     @L_84DD
        jsr     func_7D80
        inc     D_0066
        jsr     func_79A4
@L_84B0:
        jsr     func_6CE6
        dec     D_0080
        bne     @L_848F
        lda     #$21
        sta     D_0080
        jsr     func_7D8D
        jsr     func_699E
        sec
        lda     D_0070
        sbc     #$02
        sta     D_0070
        jsr     func_7D8D
        jsr     func_88A2
        clc
        lda     D_0070
        adc     #$03
        ldy     #$7D
        ldx     #$7F
        jsr     func_8180
        jmp     @L_848F
@L_84DD:
        jsr     func_7D8D
        jsr     func_699E
        ldy     #$08
@L_84E5:
        ldx     #$64
        jsr     func_6CE8
        dey
        bne     @L_84E5
        lda     #$37
        sta     D_0070
        lda     #$10
        sta     D_0060
        lda     #$02
        sta     D_0062
@L_84F9:
        dec     D_0059
        bne     @L_8519
        lda     #$22
        sta     D_0059
        jsr     func_7D80
        jsr     func_699E
        lda     D_0060
        cmp     #$B0
        bcs     @L_8549
        adc     #$02
        sta     D_0060
        jsr     func_7D80
        inc     D_0066
        jsr     func_79A4
@L_8519:
        jsr     func_6CE6
        dec     D_0080
        bne     @L_8546
        lda     #$27
        sta     D_0080
        jsr     func_7D8D
        jsr     func_69E9
        clc
        lda     D_0070
        adc     #$02
        sta     D_0070
        jsr     func_7D8D
        lda     D_0066
        and     #$02
        tax
        lda     D_854A,x
        ldy     D_854A+1,x
        sta     gPointer_16
        sty     gPointerHi_17
        jsr     func_7E1F
@L_8546:
        jmp     @L_84F9
@L_8549:
        rts
