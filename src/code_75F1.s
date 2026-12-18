; points gPointer_16 at record A of the 8-byte records at D_760A
func_75F1:
        sta     gPointer_16
        lda     #>D_760A
        sta     gPointerHi_17
        lda     gPointer_16
        asl     a
        asl     a
        asl     a
        bcc     @L_7600
        inc     gPointerHi_17
@L_7600:
        clc
        adc     #<D_760A
        sta     gPointer_16
        bcc     @L_7609
        inc     gPointerHi_17
@L_7609:
        rts
