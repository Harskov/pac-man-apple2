func_7159:
        asl     a
        tax
        lda     D_717D,x
        sta     func_693A+$17
        sta     func_693A+$20
        lda     D_717D+1,x
        sta     func_693A+$18
        sta     func_693A+$21
        lda     D_000E
        sta     D_000C
        lda     D_000F
        sta     D_000D
        lda     D_0011
        sta     D_0010
        jsr     func_693A
        rts
