func_5913:
        lda     func_591B+$A,x
        ora     (gPointer_12),y
        sta     (gPointer_12),y
        rts
; @reference func_591B
func_5933:
        lda     D_000D
        beq     @L_594B
        clc
        lda     D_000C
        adc     #$04
        tax
        clc
        lda     D_5958+$100,x
        adc     #$24
        sta     D_0004
        lda     D_5958,x
        sta     D_0003
        rts
@L_594B:
        ldx     D_000C
        lda     D_5958+$100,x
        sta     D_0004
        lda     D_5958,x
        sta     D_0003
        rts
