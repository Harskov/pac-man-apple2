; asks for normal or customized keys; on C, reads the keys for left, right, up and down into
; the compare operands of func_6F77, refusing a key chosen already
NormalOrCustomizedKeyboard:
        jsr     func_4868
        jsr     func_6F3C
        lda     #$00
        sta     D_0024
        sta     D_0025
        jsr     func_485C
        ldx     #$00
@L_4940:
        lda     D_4A01,x
        jsr     func_4A6A
        inx
        cpx     #$26
        bcc     @L_4940
        jsr     RDKEY
        cmp     #$C3            ; 'C': customized keys
        beq     @L_4955
        jmp     @L_4A00
@L_4955:
        jsr     func_4A6A
        lda     #$04
        sta     D_0025
        lda     #$00
        sta     D_0024
        jsr     func_485C
        ldx     #$00
@L_4965:
        lda     D_4A01+$25,x
        jsr     func_4A6A
        inx
        cpx     #$14
        bcc     @L_4965
        lda     #$16
        sta     D_0024
        lda     #$06
        sta     D_0025
        jsr     func_485C
        ldx     #$00
@L_497D:
        lda     D_4A01+$39,x
        jsr     func_4A6A
        inx
        cpx     #$0C
        bcc     @L_497D
        jsr     RDKEY
        sta     func_6F77+$43   ; the left key
        inc     D_0025
        lda     #$16
        sta     D_0024
        jsr     func_485C
        ldx     #$00
@L_4999:
        lda     D_4A01+$45,x
        jsr     func_4A6A
        inx
        cpx     #$0C
        bcc     @L_4999
@L_49A4:
        jsr     RDKEY
        cmp     func_6F77+$43
        beq     @L_49A4
        sta     func_6F77+$3F   ; the right key
        inc     D_0025
        lda     #$16
        sta     D_0024
        jsr     func_485C
        ldx     #$00
@L_49BA:
        lda     D_4A01+$51,x
        jsr     func_4A6A
        inx
        cpx     #$0C
        bcc     @L_49BA
@L_49C5:
        jsr     RDKEY
        cmp     func_6F77+$43
        beq     @L_49C5
        cmp     func_6F77+$3F
        beq     @L_49C5
        sta     func_6F77+$3B   ; the up key
        inc     D_0025
        lda     #$16
        sta     D_0024
        jsr     func_485C
        ldx     #$00
@L_49E0:
        lda     D_4A01+$5D,x
        jsr     func_4A6A
        inx
        cpx     #$0C
        bcc     @L_49E0
@L_49EB:
        jsr     RDKEY
        cmp     func_6F77+$43
        beq     @L_49EB
        cmp     func_6F77+$3F
        beq     @L_49EB
        cmp     func_6F77+$3B
        beq     @L_49EB
        sta     func_6F77+$47   ; the down key
@L_4A00:
        rts
