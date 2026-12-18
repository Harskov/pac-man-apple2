func_6CB2:
        ldx     D_00E8
        bne     @L_6CD3
        jsr     func_6D1E
        tax
        clc
        sed
        lda     D_0053
        adc     D_6CD4,x
        sta     D_0053
        lda     D_0054
        adc     #$00
        sta     D_0054
        cld
        jsr     func_696A
        jsr     func_7091
        jsr     func_7C61
@L_6CD3:
        rts
