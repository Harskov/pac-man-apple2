; Draws a fixed set of segments with func_8173 and func_8180, then steps four 20-byte records at $84.
; Each pass copies a record to $70 and back. Every 18th pass, the code moves the record by 2.
; The loop repeats until $85 reaches $43. Then the code draws a short line on each side of
; Pac-Man and turns him between the lines.
func_858C:
        jsr     func_6F46
        jsr     func_6F2F
        lda     #$80
        sta     D_001E
        lda     #$00
        ldy     #$7A
        ldx     #$51
        jsr     func_8173
        lda     #$00
        ldy     #$7A
        ldx     #$5E
        jsr     func_8173
        lda     #$88
        ldy     #$FC
        ldx     #$51
        jsr     func_8173
        lda     #$88
        ldy     #$FC
        ldx     #$5E
        jsr     func_8173
        lda     #$7A
        ldy     #$00
        ldx     #$51
        jsr     func_8180
        lda     #$88
        ldy     #$00
        ldx     #$51
        jsr     func_8180
        lda     #$7A
        ldy     #$5E
        ldx     #$BE
        jsr     func_8180
        lda     #$88
        ldy     #$5E
        ldx     #$BE
        jsr     func_8180
        jsr     func_8189
        lda     #$02
        sta     D_0066
        lda     #$04
        sta     D_00E0
@L_85E9:
        jsr     func_8712
        dec     D_00E0
        bne     @L_85E9
        lda     #$81
        sta     D_0060
        sta     D_0084
        sta     D_0098
        lda     #$31
        sta     D_00AC
        lda     #$D1
        sta     D_00C0
        lda     #$57
        sta     D_0061
        sta     D_00AD
        sta     D_00C1
        lda     #$07
        sta     D_0085
        lda     #$A7
        sta     D_0099
        jsr     func_7D80
        jsr     func_79A4
@L_8616:
        lda     #$04
        sta     D_00E0
@L_861A:
        jsr     func_86FC
        dec     D_0080
        bne     @L_8662
        lda     #$12
        sta     D_0080
        jsr     func_7D8D
        jsr     func_699E
        lda     D_00E0
        cmp     #$03
        bcs     @L_8649
        cmp     #$02
        beq     @L_863F
        clc
        lda     D_0071
        adc     #$02
        sta     D_0071
        jmp     @L_865C
@L_863F:
        lda     D_0071
        sec
        sbc     #$02
        sta     D_0071
        jmp     @L_865C
@L_8649:
        beq     @L_8655
        sec
        lda     D_0070
        sbc     #$02
        sta     D_0070
        jmp     @L_865C
@L_8655:
        clc
        lda     D_0070
        adc     #$02
        sta     D_0070
@L_865C:
        jsr     func_7D8D
        jsr     func_88A2
@L_8662:
        jsr     func_8712
        dec     D_00E0
        bne     @L_861A
        lda     D_0085
        cmp     #$43
        bcc     @L_8616
        jsr     func_7CF0
        lda     #$8D
        ldy     #$8F
        ldx     #$57
        jsr     func_8173
        ldx     #$50
        jsr     func_6CE8
        jsr     func_7D80
        jsr     func_699E
        lda     #$01
        sta     D_0062
        jsr     func_7D80
        jsr     func_79A4
        jsr     func_7CF0
        lda     #$81
        ldy     #$49
        ldx     #$4C
        jsr     func_8180
        ldx     #$50
        jsr     func_6CE8
        jsr     func_7D80
        jsr     func_699E
        lda     #$03
        sta     D_0062
        jsr     func_7D80
        jsr     func_79A4
        jsr     func_7CF0
        lda     #$73
        ldy     #$75
        ldx     #$57
        jsr     func_8173
        ldx     #$50
        jsr     func_6CE8
        lda     #$00
        sta     D_0062
        jsr     func_7D80
        jsr     func_699E
        jsr     func_7D80
        jsr     func_79A4
        jsr     func_7CF0
        lda     #$81
        ldy     #$63
        ldx     #$66
        jsr     func_8180
        ldy     #$19
@L_86E0:
        nop
        ldx     #$64
        jsr     func_6CE8
        dey
        bne     @L_86E0
        rts
func_86EA:
        lda     #$04
        sta     D_00E0
@L_86EE:
        jsr     func_86FC
        jsr     func_8763
        jsr     func_8712
        dec     D_00E0
        bne     @L_86EE
        rts
func_86FC:
        ldy     D_00E0
        ldx     func_86FC+$11,y
        ldy     #$13
@L_8703:
        lda     D_0084,x
        sta     D_0070,y
        dex
        dey
        bpl     @L_8703
        rts
        .byte   $00,$13,$27,$3B,$4F
func_8712:
        ldy     D_00E0
        ldx     func_86FC+$11,y
        ldy     #$13
@L_8719:
        lda     D_0070,y
        sta     D_0084,x
        dex
        dey
        bpl     @L_8719
        rts
