func_467C:
        jsr     func_7DB8
        clc
        sed
        lda     D_0068
        adc     D_0068
        sta     D_0068
        cld
        rts
; Moves the objects at $60 and $70 left two pixels per step until $60 falls below $4F.
; Then moves them right, and stops when $70 comes within 5 of $60 and $68 reaches $32.
; Probably a cartoon between levels; the evidence for that is only the shape of the two loops.
func_4689:
        lda     #$70
        sta     D_005E
        lda     #$20
        sta     D_0059
        lda     #$18
        sta     D_0080
        lda     #$03
        sta     D_0062
        lda     #$00
        sta     D_0066
        sta     D_0078
        sta     D_0079
        lda     #$01
        sta     D_0081
        sta     D_005F
        lda     #$8D
        sta     D_0060
        lda     #$68
        sta     D_0071
        sta     D_0061
        lda     #$04
        sta     D_00E0
@L_46B5:
        jsr     func_8712
        dec     D_00E0
        bne     @L_46B5
        lda     #$B1
        sta     D_0084
        lda     #$C1
        sta     D_0098
        lda     #$D1
        sta     D_00AC
        lda     #$E1
        sta     D_00C0
@L_46CC:
        dec     D_0059
        bne     @L_46EC
        jsr     func_6F5E
        lda     #$20
        sta     D_0059
        jsr     func_7D80
        jsr     func_699E
        sec
        lda     D_0060
        sbc     #$02
        sta     D_0060
        jsr     func_7D80
        inc     D_0066
        jsr     func_79A4
@L_46EC:
        jsr     func_6CF3
        lda     #$04
        sta     D_00E0
@L_46F3:
        jsr     func_86FC
        dec     D_0080
        bne     @L_4711
        lda     #$18
        sta     D_0080
        jsr     func_7D8D
        jsr     func_699E
        sec
        lda     D_0070
        sbc     #$02
        sta     D_0070
        jsr     func_7D8D
        jsr     func_88A2
@L_4711:
        jsr     func_8712
        dec     D_00E0
        bne     @L_46F3
        dec     D_005E
        bne     @L_4742
        lda     #$60
        sta     D_005E
        lda     D_005F
        beq     @L_4733
        lda     #$67
        sta     D_0010
        lda     #$4B
        sta     D_000C
        jsr     func_61B6
        lda     #$00
        beq     @L_4740
@L_4733:
        lda     #$66
        sta     D_0010
        lda     #$4A
        sta     D_000C
        jsr     func_7819
        lda     #$01
@L_4740:
        sta     D_005F
@L_4742:
        lda     D_0060
        cmp     #$4F
        bcc     @L_474B
        jmp     @L_46CC
@L_474B:
        lda     #$01
        sta     D_008C
        sta     D_00A0
        sta     D_00B4
        sta     D_00C8
        lda     #$FF
        sta     D_00E2
        lda     #$02
        sta     D_0068
        sta     D_0062
@L_475F:
        dec     D_0059
        bne     @L_477F
        jsr     func_6F5E
        lda     #$20
        sta     D_0059
        jsr     func_7D80
        jsr     func_699E
        clc
        lda     D_0060
        adc     #$02
        sta     D_0060
        jsr     func_7D80
        inc     D_0066
        jsr     func_79A4
@L_477F:
        jsr     func_6CF3
        lda     #$04
        sta     D_00E0
@L_4786:
        jsr     func_86FC
        dec     D_0080
        bne     @L_47C0
        lda     #$40
        sta     D_0080
        lda     D_0079
        bne     @L_47C0
        sec
        lda     D_0070
        sbc     D_0060
        cmp     #$05
        bcs     @L_47AD
        jsr     func_467C
        lda     D_0068
        cmp     #$32
        beq     @L_47C9
        lda     #$01
        sta     D_0079
        bne     @L_47C0
@L_47AD:
        jsr     func_7D8D
        jsr     func_699E
        clc
        lda     D_0070
        adc     #$02
        sta     D_0070
        jsr     func_7D8D
        jsr     func_88A2
@L_47C0:
        jsr     func_8712
        dec     D_00E0
        bne     @L_4786
        beq     @L_475F
@L_47C9:
        lda     #<D_47DA
        ldy     #>D_47DA
        sta     gPointer_1B
        sty     gPointerHi_1C
        lda     #$01
        sta     D_00E8
        sta     D_0055
        jmp     func_5303
