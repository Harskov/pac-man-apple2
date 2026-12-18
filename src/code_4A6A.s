func_4A6A:
        cmp     #$8D
        bne     @L_4A77
        inc     D_0025
        lda     #$00
        sta     D_0024
        jmp     func_485C
@L_4A77:
        jmp     COUT1
