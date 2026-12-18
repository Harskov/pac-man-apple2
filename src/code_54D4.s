func_54D4:
        lda     #$00
        sta     D_0052
        sta     D_0053
        sta     D_0054
        sta     D_00E8
        sta     D_00F3
        lda     #$01    ; RankOrCartoonNumber stores the chosen starting rank here
        sta     D_0055
        lda     #$01
        sta     D_0059
        lda     #$83
        sta     D_0058
        lda     #$F8
        sta     D_0056
        lda     #$40
        sta     D_0057
        lda     D_0051
        sta     D_0050
        jsr     func_5331
@L_54FB:
        jsr     func_53BE
        jsr     func_5394
        dec     D_0050
        bne     @L_54FB
        lda     #$01
        sta     D_0050
        rts
func_550A:
        lda     D_0051
        sta     D_0050
@L_550E:
        lda     D_0050
        asl     a
        asl     a
        asl     a
        tax
        lda     D_55C7+5,x
        sta     D_000B
        lda     D_55C7+6,x
        sta     D_000A
        jsr     func_556E
        lda     #$00
        sta     D_000D
        sta     D_000F
        lda     D_000B
        sta     D_000C
        clc
        adc     #$31
        sta     D_000E
        bcc     @L_5534
        inc     D_000F
@L_5534:
        jsr     func_5CF6
        lda     D_0050
        beq     @L_553E
        jsr     func_53CF
@L_553E:
        jsr     func_70CC
        dec     D_0050
        bmi     @L_5563
        beq     @L_554A
        jmp     @L_550E
@L_554A:
        lda     #<(D_55C7+$61)
        sta     func_556E+$24
        lda     #>(D_55C7+$61)
        sta     func_556E+$29
        lda     D_0000
        sta     D_0052
        lda     D_0001
        sta     D_0053
        lda     D_0002
        sta     D_0054
        jmp     @L_550E
@L_5563:
        lda     #<(D_55C7+$30)
        sta     func_556E+$24
        lda     #>(D_55C7+$30)
        sta     func_556E+$29
        rts
func_556E:
        lda     D_55C7,x
        sta     D_0004
        lda     D_55C7+1,x
        sta     D_0010
        lda     D_55C7+2,x
        sta     D_000E
        lda     D_55C7+3,x
        sta     D_000F
        lda     D_55C7+4,x
        sta     D_0011
        lda     #$00
        sta     D_0003
        lda     #$07
        sta     D_0018
        sta     D_001A
        lda     #<(D_55C7+$30)    ; func_550A switches this pair to D_55C7+$61 and back
        sta     func_55A6+$C
        lda     #>(D_55C7+$30)
        sta     func_55A6+$D
        jsr     func_55A6
        lda     D_0050
        beq     @L_55A5
        jsr     func_7159
@L_55A5:
        rts
func_55A6:
        jsr     func_5B58
        ldx     D_0003
        ldy     D_0004
        lda     D_001A
        sta     D_0009
@L_55B1:
        lda     $0666,x    ; each caller stores the address of the glyph bytes here first
        ora     (gPointer_12),y
        sta     (gPointer_12),y
        inx
        iny
        dec     D_0009
        bne     @L_55B1
        stx     D_0003
        inc     D_0010
        dec     D_0018
        bne     func_55A6
        rts
