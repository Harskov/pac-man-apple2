func_58B3:
        lda     D_0059
        cmp     #$01
        bne     @L_58C6
        lda     D_00E8
        beq     @L_58C0
        jsr     func_80E3
@L_58C0:
        lda     D_00E5
        beq     @L_58C7
        dec     D_00E5
@L_58C6:
        rts
@L_58C7:
        jsr     func_6D1E
        tax
        lda     D_5903,x
        sta     D_00E5
        lda     D_00E6
        beq     @L_58DF
        jsr     func_58E7
        lda     #$00
        sta     D_00E6
        clc
        ror     D_00E5
        rts
@L_58DF:
        jsr     func_58FA
        lda     #$01
        sta     D_00E6
        rts
func_58E7:
        lda     D_0050
        asl     a
        tax
        lda     func_6978+$1A,x
        sta     D_0004
        lda     func_6978+$1B,x
        sbc     #$0E
        sta     D_0010
        jmp     func_6978
func_58FA:
        lda     D_0050
        asl     a
        asl     a
        asl     a
        tax
        jmp     func_556E
