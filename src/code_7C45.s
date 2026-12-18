func_7C45:
        lda     #<@L_7C4C
        ldy     #>@L_7C4C
        jmp     func_7BBC
@L_7C4C:
        .byte   $40,$40,$40,$30,$00
func_7C51:
        ldy     #$50
        sty     D_0006
@L_7C55:
        lda     #$20
        sta     D_0005
        jsr     func_7BAC
        dec     D_0006
        bne     @L_7C55
        rts
func_7C61:
        lda     #<D_7C68
        ldy     #>D_7C68
        jmp     func_7BBC
