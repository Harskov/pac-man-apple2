; Calls func_6A20 with D_96FA+$4EC in Y:A and func_6CE8 three times with X = $FF (probably a pause).
; Then it walks the word table D_7F05 from entry 6 down to entry 1, setting the pointer at $16-$17 to each word before func_7E1F draws it.
func_7EC0:
        jsr     func_7D80
        lda     #<(D_96FA+$4EC)
        ldy     #>(D_96FA+$4EC)
        jsr     func_6A20
        ldy     #$03
@L_7ECC:
        ldx     #$FF
        jsr     func_6CE8
        dey
        bne     @L_7ECC
        jsr     func_7D80
        jsr     func_699E
        lda     #$06
        sta     D_000A
@L_7EDE:
        lda     D_000A
        asl     a
        tax
        jsr     func_7D80
        lda     D_7F05,x
        ldy     D_7F05+1,x
        sta     gPointer_16
        sty     gPointerHi_17
        jsr     func_7E1F
        jsr     func_7C82
        ldx     #$80
        jsr     func_6CE8
        jsr     func_7D80
        jsr     func_69E9
        dec     D_000A
        bne     @L_7EDE
        rts
