; Walks the table at D_61CA+$70 ($623A), 32 bytes for each of 27 columns of cells, and reads entries 1 to 30 of each.
; A nonzero entry with bit 0 set calls func_6172 at the cell's coordinates (D_000E, D_0011).
; Any other nonzero entry calls func_61B6 one pixel further left and up. Both coordinates step by 6.
func_6113:
        lda     #<(D_61CA+$70)
        sta     gPointer_16
        lda     #>(D_61CA+$70)
        sta     gPointerHi_17
        lda     #$3B
        sta     D_000E
@L_611F:
        lda     #$01
        sta     D_0019
        lda     #$0B
        sta     D_0011
@L_6127:
        ldy     D_0019
        lda     (gPointer_16),y
        beq     @L_614D
        ror     a
        bcs     @L_6142
        lda     D_000E
        sta     D_000C
        dec     D_000C
        lda     D_0011
        sta     D_0010
        dec     D_0010
        jsr     func_61B6
        clc
        bcc     @L_614D
@L_6142:
        lda     D_000E
        sta     D_000C
        lda     D_0011
        sta     D_0010
        jsr     func_6172
@L_614D:
        clc
        lda     D_0011
        adc     #$06
        sta     D_0011
        inc     D_0019
        lda     D_0019
        cmp     #$1F
        bcc     @L_6127
; the loop leaves the carry set, so this adds 32: the next column of cells
        lda     gPointer_16
        adc     #$1F
        sta     gPointer_16
        bcc     @L_6166
        inc     gPointerHi_17
@L_6166:
        clc
        lda     D_000E
        adc     #$06
        sta     D_000E
        cmp     #$DD
        bcc     @L_611F
        rts
; ORs a two-pixel mask from the table below into two screen rows at D_000C/D_0010; D_0003,
; doubled, picks the mask for the pixel position. It draws a dot of the maze.
func_6172:
        jsr     func_5933
        asl     D_0003
        jsr     func_5B58
        ldx     D_0003
        ldy     D_0004
        lda     @L_61A8,x
        ora     (gPointer_12),y
        sta     (gPointer_12),y
        inx
        iny
        lda     @L_61A8,x
        ora     (gPointer_12),y
        sta     (gPointer_12),y
        inc     D_0010
        jsr     func_5B58
        ldx     D_0003
        ldy     D_0004
        lda     @L_61A8,x
        ora     (gPointer_12),y
        sta     (gPointer_12),y
        inx
        iny
        lda     @L_61A8,x
        ora     (gPointer_12),y
        sta     (gPointer_12),y
        rts
@L_61A8:
        .byte   $03,$00,$06,$00,$0C,$00,$18,$00
        .byte   $30,$00,$60,$00,$40,$01
func_61B6:
        lda     #<D_61CA
        sta     func_693A+$17
        sta     func_693A+$20
        lda     #>D_61CA
        sta     func_693A+$18
        sta     func_693A+$21
        jsr     func_693A
        rts
