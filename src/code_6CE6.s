func_6CE6:
        ldx     #$01
func_6CE8:
        lda     #$8F
@L_6CEA:
        sec
        sbc     #$01
        bcs     @L_6CEA
        dex
        bne     func_6CE8
        rts
func_6CF3:
        rts
func_6CF4:
        jsr     func_58FA
        jsr     func_7D80
        jsr     func_699E
        jsr     func_7D80
        jsr     func_79A4
        ldy     #$0B
@L_6D05:
        ldx     #$FF
        jsr     func_6CE8
        dey
        bne     @L_6D05
        jsr     func_8155
        inc     D_0055
        jsr     func_531E
        jsr     func_5659
        jsr     func_53E6
        jmp     func_530F
func_6D1E:
        lda     D_0055
        cmp     #$0F
        bcc     @L_6D26
        lda     #$0F
@L_6D26:
        rts
func_6D27:
        lda     D_0055
        cmp     #$15
        bcc     @L_6D2F
        lda     #$15
@L_6D2F:
        rts
func_6D30:
        lda     D_00E0
        asl     a
        tax
        lda     @L_6D3F,x
        sta     D_0070
        lda     @L_6D3F+1,x
        sta     D_0071
        rts
@L_6D3F:
        .byte   $00,$00,$8B,$55,$7F,$5D,$8B,$55
        .byte   $99,$5D
func_6D49:
        lda     #$00
        ldx     #$08
        sta     D_0084,x
        sta     D_0098,x
        sta     D_00AC,x
        sta     D_00C0,x
        sta     D_0078
        sta     D_00E4
        sta     D_00E9
        lda     #$02
        sta     D_0068
        rts
func_6D60:
        ldx     D_0055
        cpx     #$15
        bcs     @L_6DA0
        lda     #$04
        sta     D_00E0
@L_6D6A:
        jsr     func_86FC
        lda     D_0079
        bne     @L_6D75
        lda     #$01
        sta     D_0078
@L_6D75:
        jsr     func_8712
        dec     D_00E0
        bne     @L_6D6A
        lda     #$02
        sta     D_0068
        lda     #$01
        sta     D_00E4
        jsr     func_6D27
        asl     a
        tax
        lda     D_6DEE+1,x
        sta     D_00E1
        lda     D_6DEE+2,x
        sta     D_00E2
        lda     #$04
        sta     D_00EA
        sta     D_00EB
        lda     #$01
        sta     D_00E9
        jsr     func_80C1
@L_6DA0:
        rts
; writes seven bytes through gPointer_75 from offset D_0077+1: three bytes chosen by D_00E0 (0,1,0 for 1 or 3; else 1,0, then 2 or 3),
; then 1, 1, 3 and an $FF end mark; then calls func_8712
func_6DA1:
        ldy     D_0077
        iny
        lda     D_00E0
        cmp     #$01
        beq     @L_6DDE
        cmp     #$03
        beq     @L_6DDE
        lda     #$01
        sta     (gPointer_75),y
        iny
        lda     #$00
        sta     (gPointer_75),y
        iny
        lda     D_00E0
        cmp     #$02
        beq     @L_6DC4
        lda     #$03
        sta     (gPointer_75),y
        bne     @L_6DC8
@L_6DC4:
        lda     #$02
        sta     (gPointer_75),y
@L_6DC8:
        iny
        lda     #$01
        sta     (gPointer_75),y
        iny
        sta     (gPointer_75),y
        iny
        lda     #$03
        sta     (gPointer_75),y
        iny
        lda     #$FF
        sta     (gPointer_75),y
        jsr     func_8712
        rts
@L_6DDE:
        lda     #$00
        sta     (gPointer_75),y
        iny
        lda     #$01
        sta     (gPointer_75),y
        iny
        lda     #$00
        sta     (gPointer_75),y
        beq     @L_6DC8
