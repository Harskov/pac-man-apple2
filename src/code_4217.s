; asks for the player count (1-5) into D_0051 and waits for Return to start
; or Space to return to the demo; Ctrl-V followed by Ctrl-C opens RankOrCartoonNumber
HowManyPlayers:
        jsr     func_6F3C
        jsr     func_4868
        lda     #$00
        sta     D_0024
        lda     #$06
        jsr     func_485C
        ldx     #$00
@L_4228:
        lda     D_427C,x
        jsr     func_4A6A
        inx
        cpx     #$1D
        bne     @L_4228
@L_4233:
        jsr     RDKEY
        cmp     #$96            ; Ctrl-V: first key of the rank/cartoon shortcut
        beq     @L_4272
        cmp     #$B1            ; '1'
        bcc     @L_4233
        cmp     #$B6            ; past '5'
        bcs     @L_4233
        jsr     func_4A6A
        and     #$07
        sta     D_0051
        lda     #$00
        sta     D_0024
        lda     #$0B
        sta     D_0025
        jsr     func_485C
        ldx     #$00
@L_4256:
        lda     D_427C+$1D,x
        jsr     func_4A6A
        inx
        cpx     #$37
        bne     @L_4256
@L_4261:
        jsr     RDKEY
        cmp     #$A0            ; Space: return to demo
        bne     @L_426B
        jmp     ResetHandler
@L_426B:
        cmp     #$8D            ; Return: start game
        bne     @L_4261
        jmp     func_52FC
@L_4272:
        jsr     RDKEY
        cmp     #$83            ; Ctrl-C: confirm shortcut
        bne     @L_4233
        jmp     RankOrCartoonNumber
