ToHowManyPlayers:
        jmp     HowManyPlayers
; asks "RANK OR CARTOON?": on 'C', plays cartoon 1-3 via D_0055 (2, 5, or 9);
; otherwise parses a 1-21 rank and patches func_54D4+$D before returning to HowManyPlayers
RankOrCartoonNumber:
        jsr     func_6F3C
        jsr     func_4868
        lda     #$00
        sta     D_0024
        lda     #$05
        jsr     func_485C
        ldx     #$00
@L_4158:
        lda     D_41DC,x
        jsr     func_4A6A
        inx
        cpx     #$11
        bcc     @L_4158
        jsr     GETLN1
        lda     #$07
        jsr     func_485C
        lda     #$00
        sta     D_0024
        lda     D_0200
        cmp     #$C3            ; 'C' for cartoon
        bne     @L_419F
        ldx     #$00
@L_4178:
        lda     D_41DC+$25,x
        jsr     func_4A6A
        inx
        cpx     #$16
        bcc     @L_4178
        jsr     GETLN1
        ldx     D_0200
        lda     #$02            ; cartoon 1
        cpx     #$B1            ; '1'
        beq     @L_4197
        lda     #$05            ; cartoon 2
        cpx     #$B2            ; '2'
        beq     @L_4197
        lda     #$09            ; cartoon 3
@L_4197:
        sta     D_0055
        jsr     func_8155
        jmp     ToHowManyPlayers
@L_419F:
        ldx     #$00
@L_41A1:
        lda     D_41DC+$11,x
        jsr     func_4A6A
        inx
        cpx     #$14
        bcc     @L_41A1
        jsr     GETLN1
        cpx     #$01
        beq     @L_41D2
        lda     D_0200
        and     #$0F            ; tens digit
        tax
        lda     D_0201
        and     #$0F            ; ones digit
        cpx     #$00
        beq     @L_41C8
@L_41C2:
        clc
        adc     #$0A
        dex
        bne     @L_41C2
@L_41C8:
        cmp     #$16            ; reject ranks above 21
        bcs     @L_41D9
@L_41CC:
        sta     func_54D4+$D    ; overwrites starting rank immediate in func_54D4
        jmp     HowManyPlayers
@L_41D2:
        lda     D_0200
        and     #$0F
        bne     @L_41CC
@L_41D9:
        jmp     ToHowManyPlayers
