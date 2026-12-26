; moves the position in D_000C and D_0010 5 pixels right and 4 down, the reverse of func_7DA9
; nothing in the program calls it
func_803F:
        clc
        lda     D_000C
        adc     #$05
        sta     D_000C
        clc
        lda     D_0010
        adc     #$04
        sta     D_0010
        rts
func_804E:
        clc
        lda     D_000C
        adc     #$04
        sta     D_000C
        clc
        lda     D_0010
        adc     #$04
        sta     D_0010
        rts
func_805D:
        lda     D_00E0
        sta     D_00F1
        jsr     func_8712
        lda     #$04
        sta     D_00E0
@L_8068:
        jsr     func_86FC
        lda     D_0079
        beq     @L_807D
        lda     #$01
        sta     D_0080
        jsr     func_8763
        lda     #$01
        sta     D_0080
        jsr     func_8763
@L_807D:
        jsr     func_8712
        dec     D_00E0
        bne     @L_8068
        lda     D_00F1
        sta     D_00E0
        jsr     func_86FC
        rts
func_808C:
        lda     D_00EA
        bne     @L_8092
        dec     D_00EB
@L_8092:
        dec     D_00EA
        clc
        lda     D_00EA
        adc     D_00EB
        bcs     @L_80C0
        bne     @L_80C0
        lda     D_00E9
        bne     @L_80B1
        jsr     func_80C1
        lda     #$01
        sta     D_00E9
        lda     #$8C
        sta     D_00EA
        lda     #$00
        sta     D_00EB
        rts
@L_80B1:
        jsr     func_80C1
        lda     #$00
        sta     D_00E9
        lda     #$02
        sta     D_00EB
        lda     #$58
        sta     D_00EA
@L_80C0:
        rts
; Runs four rounds of func_86FC then func_8712. In a round where D_0081 is zero, it flips bit 0 of D_0072
; and stores that value, then $FF, through the pointer at gPointer_75 at offset D_0077.
func_80C1:
        lda     #$04
        sta     D_00E0
@L_80C5:
        jsr     func_86FC
        lda     D_0081
        bne     @L_80DB
        lda     D_0072
        eor     #$01
        sta     D_0072
        ldy     D_0077
        sta     (gPointer_75),y
        lda     #$FF
        iny
        sta     (gPointer_75),y
@L_80DB:
        jsr     func_8712
        dec     D_00E0
        bne     @L_80C5
        rts
func_80E3:
        lda     #$69
        ldx     #$04
        ldy     #$0F
        jsr     func_8107
        ldx     #$07
        lda     #<D_811D
        ldy     #>D_811D
        jsr     func_8112
        lda     #$69
        ldx     #$04
        ldy     #$15
        jsr     func_8107
        ldx     #$07
        lda     #<(D_811D+$1C)
        ldy     #>(D_811D+$1C)
        jmp     func_8112
func_8107:
        sta     D_0010
        stx     D_001A
        sty     D_0004
        lda     #$00
        sta     D_0003
        rts
func_8112:
        stx     D_0018
        sta     func_55A6+$C
        sty     func_55A6+$D
        jmp     func_55A6
