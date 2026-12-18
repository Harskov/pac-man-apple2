func_780A:
        ldx     D_0003
        lda     @L_7812,x
        sta     D_0003
        rts
@L_7812:
        .byte   $00,$1E,$3C,$5A,$78,$96,$B4
; masks two bytes from the table at D_7843 (indexed by D_0003 doubled) into the bytes at (gPointer_12),y, setting bit 7 of each, for 8 rows
func_7819:
        lda     #$F8
        sta     D_0018
        jsr     func_5933
        asl     D_0003
@L_7822:
        jsr     func_5B58
        ldx     D_0003
        ldy     D_0004
        lda     D_7843,x
        and     (gPointer_12),y
        ora     #$80
        sta     (gPointer_12),y
        iny
        lda     D_7843+1,x
        and     (gPointer_12),y
        ora     #$80
        sta     (gPointer_12),y
        inc     D_0010
        inc     D_0018
        bne     @L_7822
        rts
