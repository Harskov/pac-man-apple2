func_5659:
        jsr     func_6F46
        sta     KBDSTRB
        jsr     func_6F2F
        jsr     func_5D53
        jsr     func_8A7D
        lda     D_0050
        sta     D_00F1
        jsr     func_53CF
        jsr     func_6113
        jsr     func_550A
        lda     D_00F1
        sta     D_0050
        jsr     func_53CF
        jsr     func_5692
        jsr     func_56CF
        lda     D_00E8
        bne     @L_5691
        lda     D_00F4
        bne     @L_5691
        jsr     func_7D38
        lda     #$01
        sta     D_00F4
@L_5691:
        rts
func_5692:
        jmp     func_6F13
func_5695:
        lda     #$E1
        sta     D_000E
        lda     #$00
        sta     D_000F
        lda     #$B0
        sta     D_0011
        lda     D_0055
        jsr     func_56C3
        sta     D_0019
        and     #$F0
        beq     @L_56B3
        ror     a
        ror     a
        ror     a
        ror     a
        jsr     func_7159
@L_56B3:
        lda     #$E7
        sta     D_000E
        lda     #$B0
        sta     D_0011
        lda     D_0019
        and     #$0F
        jsr     func_7159
        rts
func_56C3:
        tax
        lda     #$00
        sed
        clc
@L_56C8:
        adc     #$01
        dex
        bne     @L_56C8
        cld
        rts
func_56CF:
        lda     D_0058
        and     #$7F
        sta     D_0019
        lda     D_00E8
        bne     @L_56FC
        lda     #$09
        sta     D_000E
        lda     #$00
        sta     D_000D
        lda     #$B2
        sta     D_0011
        lda     D_0019
        bne     @L_56EA
        rts
@L_56EA:
        dec     D_0019
        beq     @L_56FC
@L_56EE:
        jsr     func_56FD
        clc
        lda     D_000E
        adc     #$0C
        sta     D_000E
        dec     D_0019
        bne     @L_56EE
@L_56FC:
        rts
func_56FD:
        lda     D_000E
        sta     D_000C
        lda     D_0011
        sta     D_0010
        lda     #<(D_96FA+$5BE)
        ldy     #>(D_96FA+$5BE)
        jmp     func_6A20
func_570C:
        jsr     func_58B3
        lda     D_005E
        beq     @L_5716
        dec     D_005E
        rts
@L_5716:
        jsr     func_6D1E
        tax
        lda     D_5733,x
        sta     D_005E
        lda     D_005F
        beq     @L_572B
        jsr     func_5743
        lda     #$00
        sta     D_005F
        rts
@L_572B:
        jsr     func_57BE
        lda     #$01
        sta     D_005F
        rts
