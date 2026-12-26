func_7D7B:
        ldx     #$1E
        jmp     func_6CE8
func_7D80:
        lda     D_0060
        sta     D_000C
        lda     D_0061
        sta     D_0010
        lda     #$00
        sta     D_000D
        rts
func_7D8D:
        lda     D_0070
        sta     D_000C
        lda     D_0071
        sta     D_0010
        lda     #$00
        sta     D_000D
        rts
func_7D9A:
        sec
        lda     D_000C
        sbc     #$04
        sta     D_000C
        sec
        lda     D_0010
        sbc     #$04
        sta     D_0010
        rts
func_7DA9:
        sec
        lda     D_000C
        sbc     #$05
        sta     D_000C
        sec
        lda     D_0010
        sbc     #$04
        sta     D_0010
        rts
; picks one of four 30-byte tables by the value of D_0068 (2, 4, 8, or any other value), stores its address in
; gPointer_16, then calls func_7E1F to copy that table, with the position set up from D_0060 and D_0070 around the call
func_7DB8:
        lda     D_0068
        cmp     #$02
        beq     @L_7DCC
        cmp     #$04
        beq     @L_7DD2
        cmp     #$08
        beq     @L_7DD8
        lda     #<(D_7F13+$10E)
        ldy     #>(D_7F13+$10E)
        bne     @L_7DDC
@L_7DCC:
        lda     #<(D_7F13+$B4)
        ldy     #>(D_7F13+$B4)
        bne     @L_7DDC
@L_7DD2:
        lda     #<(D_7F13+$D2)
        ldy     #>(D_7F13+$D2)
        bne     @L_7DDC
@L_7DD8:
        lda     #<(D_7F13+$F0)
        ldy     #>(D_7F13+$F0)
@L_7DDC:
        sta     gPointer_16
        sty     gPointerHi_17
        jsr     func_7D80
        jsr     func_699E
        jsr     func_7D8D
        jsr     func_699E
        jsr     func_7D8D
        jsr     func_7E1F
        lda     D_00E8
        bne     @L_7E0E
        jsr     func_805D
        jsr     func_805D
        jsr     func_7BE6
        jsr     func_805D
        jsr     func_805D
        jsr     func_805D
        jsr     func_805D
        jmp     @L_7E13
@L_7E0E:
        ldx     #$FF
        jsr     func_6CE8
@L_7E13:
        jsr     func_7D8D
        jsr     func_69E9
        jsr     func_7D80
        jmp     func_79A4
; copies 30 bytes from the table at (gPointer_16) into the buffer at D_7E70, runs func_7E4F once per count in D_0003,
; then calls func_6A20 with the buffer address minus the offset func_780A gives, which func_6A20 adds again
func_7E1F:
        jsr     func_7DA9
        jsr     func_5933
        ldy     #$1D
@L_7E27:
        lda     (gPointer_16),y
        sta     D_7E70,y
        dey
        bpl     @L_7E27
        lda     D_0003
        beq     @L_7E3C
        sta     D_000B
@L_7E35:
        jsr     func_7E4F
        dec     D_000B
        bne     @L_7E35
@L_7E3C:
        jsr     func_780A
        jsr     func_804E
        lda     #<D_7E70
        ldy     #>D_7E70
        sec
        sbc     D_0003
        bcs     @L_7E4C
        dey
@L_7E4C:
        jmp     func_6A20
func_7E4F:
        ldx     #$1B
@L_7E51:
        asl     D_7E70,x
        asl     D_7E70,x
        inx
        rol     D_7E70,x
        asl     D_7E70,x
        inx
        rol     D_7E70,x
        dex
        ror     D_7E70,x
        dex
        ror     D_7E70,x
        dex
        dex
        dex
        bpl     @L_7E51
        rts
