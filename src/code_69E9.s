func_69E9:
        jsr     func_7DA9
        lda     #<D_6A04
        ldy     #>D_6A04
        sta     func_69A1+$17
        sty     func_69A1+$18
        jsr     func_69A1
        lda     #<D_69CD
        ldy     #>D_69CD
        sta     func_69A1+$17
        sty     func_69A1+$18
        rts
