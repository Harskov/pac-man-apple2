; triggers PTRIG and counts up to 99 ($63) loop turns while PADDL0 (X) and
; PADDL1 (Y) remain high; nop pairs keep both branches at equal cycle counts
func_701E:
        lda     PTRIG           ; start analog paddle timers
        sec
        lda     #$63
        ldx     #$00
        ldy     #$00
@L_7028:
        bit     PADDL0          ; bit 7 stays set until paddle 0 timer expires
        bpl     @L_7030
        inx
        bne     @L_7032
@L_7030:
        nop
        nop
@L_7032:
        bit     PADDL1          ; bit 7 stays set until paddle 1 timer expires
        bpl     @L_703A
        iny
        bne     @L_703C
@L_703A:
        nop
        nop
@L_703C:
        sbc     #$01
        bne     @L_7028
        rts
func_7041:
        lda     D_00E8
        bne     @L_708D
        jsr     func_701E
        lda     D_0062
        lsr     a
        bne     @L_7065
        bcs     @L_705E
        cpy     #$1C
        bcc     @L_7081
@L_7053:
        cpx     #$1C
        bcc     @L_7089
        cpx     #$44
        bcs     @L_7085
        lda     #$80
        rts
@L_705E:
        cpy     #$44
        bcs     @L_707D
        jmp     @L_7053
@L_7065:
        bcs     @L_7076
        cpx     #$1C
        bcc     @L_7089
@L_706B:
        cpy     #$1C
        bcc     @L_7081
        cpy     #$44
        bcs     @L_707D
        lda     #$80
        rts
@L_7076:
        cpx     #$44
        bcs     @L_7085
        jmp     @L_706B
@L_707D:
        clc
        lda     #$00
        rts
@L_7081:
        clc
        lda     #$01
        rts
@L_7085:
        clc
        lda     #$02
        rts
@L_7089:
        clc
        lda     #$03
        rts
@L_708D:
        clc
        lda     #$80
        rts
func_7091:
        lda     D_0054
        cmp     D_0002
        beq     @L_709B
        bcc     func_70CC
        bcs     @L_70AB
@L_709B:
        lda     D_0053
        cmp     D_0001
        beq     @L_70A5
        bcc     func_70CC
        bcs     @L_70AB
@L_70A5:
        lda     D_0052
        cmp     D_0000
        bcc     func_70CC
@L_70AB:
        lda     D_0052
        sta     D_0000
        sta     D_0005
        lda     D_0053
        sta     D_0001
        sta     D_0006
        lda     D_0054
        sta     D_0002
        sta     D_0007
        lda     D_0050
        sta     D_00F0
        lda     #$00
        sta     D_0050
        jsr     func_70D8
        lda     D_00F0
        sta     D_0050
func_70CC:
        lda     D_0052
        sta     D_0005
        lda     D_0053
        sta     D_0006
        lda     D_0054
        sta     D_0007
func_70D8:
        jsr     func_696A
        lda     D_0050
        asl     a
        asl     a
        tax
        lda     D_7141,x
        sta     D_000E
        lda     D_7141+1,x
        sta     D_000F
        lda     D_7141+2,x
        sta     D_0011
        jsr     func_70F5
        jmp     func_7124
func_70F5:
        lda     #$00
        ldy     #$04
@L_70F9:
        clc
        ror     D_0007
        ror     D_0006
        ror     D_0005
        ror     a
        dey
        bne     @L_70F9
        clc
        ror     a
        ror     a
        ror     a
        ror     a
        jsr     func_7159
        sec
        lda     D_000E
        sbc     #$06
        sta     D_000E
        bcs     @L_7117
        dec     D_000F
@L_7117:
        lda     D_0007
        bne     func_70F5
        lda     D_0006
        bne     func_70F5
        lda     D_0005
        bne     func_70F5
        rts
func_7124:
        lda     D_0050
        beq     @L_7140
        bit     D_0058
        bpl     @L_7140
        lda     D_0054
        cmp     #$01
        bcc     @L_7140
        jsr     func_7C51
        inc     D_0058
        lda     D_0058
        and     #$7F
        sta     D_0058
        jsr     func_56CF
@L_7140:
        rts
