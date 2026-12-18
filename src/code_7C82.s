func_7C82:
        lda     D_000A
        asl     a
        tax
        lda     D_7C8F,x
        ldy     D_7C8F+1,x
        jmp     func_7BBC
