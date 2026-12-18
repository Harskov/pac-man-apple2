func_8155:
        lda     D_0055
@L_8157:
        cmp     #$02
        bne     @L_815E
        jmp     func_81AE
@L_815E:
        cmp     #$05
        bne     @L_8165
        jmp     func_83D0
@L_8165:
        cmp     #$09
        bne     @L_816C
        jmp     func_8486
@L_816C:
        bcc     @L_8172
        sbc     #$0D
        bcs     @L_8157
@L_8172:
        rts
func_8173:
        sta     D_000C
        sty     D_000E
        stx     D_0010
        lda     #$80
        sta     D_001E
        jmp     func_5CF0
func_8180:
        sta     D_000C
        sty     D_0010
        stx     D_0011
        jmp     func_5D3D
func_8189:
        lda     #$C1
        sta     D_0060
        lda     #$7A
        sta     D_0061
        sta     D_0071
        lda     #$E5
        sta     D_0070
        lda     #$00
        sta     D_0079
        sta     D_0078
        sta     D_0066
        lda     #$01
        sta     D_00E0
        sta     D_0081
        sta     D_0059
        sta     D_0080
        lda     #$03
        sta     D_0062
        rts
; Calls func_8189 to set the start positions, then moves D_0060 left 2 every 32 turns and D_0070 left 2 every 29 turns until D_0060 is below $21.
; Then waits 8 delays of func_6CE8, puts D_0060 at 0 and D_0070 at $38, and moves them right 2 every 6 and 7 turns until D_0060 reaches $A0.
; Probably an intermission scene: func_8155 jumps here when D_0055 is 2; func_8259 draws the image at D_0060 on the way back.
func_81AE:
        jsr     func_6F46
        jsr     func_6F2F
        jsr     func_8189
@L_81B7:
        dec     D_0059
        bne     @L_81DB
        lda     #$20
        sta     D_0059
        jsr     func_7D80
        jsr     func_699E
        sec
        lda     D_0060
        sbc     #$02
        sta     D_0060
        sta     D_000C
        cmp     #$21
        bcc     @L_81FC
        lda     D_0061
        sta     D_0010
        inc     D_0066
        jsr     func_79A4
@L_81DB:
        jsr     func_6CE6
        dec     D_0080
        bne     @L_81F9
        lda     #$1D
        sta     D_0080
        jsr     func_7D8D
        jsr     func_699E
        sec
        lda     D_0070
        sbc     #$02
        sta     D_0070
        jsr     func_7D8D
        jsr     func_88A2
@L_81F9:
        jmp     @L_81B7
@L_81FC:
        jsr     func_7D80
        jsr     func_699E
        jsr     func_7D8D
        jsr     func_699E
        ldy     #$08
@L_820A:
        ldx     #$64
        jsr     func_6CE8
        dey
        bne     @L_820A
        lda     #$00
        sta     D_0060
        sec
        lda     D_0061
        sbc     #$0E
        sta     D_0061
        lda     #$38
        sta     D_0070
@L_8221:
        dec     D_0059
        bne     @L_8237
        lda     #$06
        sta     D_0059
        clc
        lda     D_0060
        adc     #$02
        sta     D_0060
        cmp     #$A0
        bcs     @L_8258
        jsr     func_8259
@L_8237:
        jsr     func_6CE6
        dec     D_0080
        bne     @L_8255
        lda     #$07
        sta     D_0080
        jsr     func_7D8D
        jsr     func_699E
        clc
        lda     D_0070
        adc     #$02
        sta     D_0070
        jsr     func_7D8D
        jsr     func_88A2
@L_8255:
        jmp     @L_8221
@L_8258:
        rts
; Copies one of four 80-byte images, chosen by the low two bits of D_0066 after stepping it, into D_7E70.
; Shifts that copy right D_0003 times through func_82B1, then stores it 4 bytes a row
; for 20 rows through gPointer_12, with func_5B58 setting up each row at D_000C, D_0010.
func_8259:
        inc     D_0066
        lda     D_0066
        and     #$03
        asl     a
        tax
        lda     D_82D8,x
        ldy     D_82D8+1,x
        sta     @L_827A+1
        sty     @L_827A+2
        lda     D_0061
        sta     D_0010
        lda     D_0060
        sta     D_000C
        jsr     func_5933
        ldy     #$4F
@L_827A:
        ; the two stores above replace $0666 with the image's address from D_82D8
        lda     $0666,y
        sta     D_7E70,y
        dey
        bpl     @L_827A
        lda     #$14
        sta     D_0018
        lda     D_0003
        beq     @L_8292
@L_828B:
        jsr     func_82B1
        dec     D_0003
        bne     @L_828B
@L_8292:
        jsr     func_5B58
        ldx     D_0003
        ldy     D_0004
        lda     #$04
        sta     D_0009
@L_829D:
        lda     D_7E70,x
        sta     (gPointer_12),y
        inx
        iny
        dec     D_0009
        bne     @L_829D
        stx     D_0003
        inc     D_0010
        dec     D_0018
        bne     @L_8292
        rts
func_82B1:
        ldx     #$4C
@L_82B3:
        asl     D_7E70,x
        asl     D_7E70,x
        rol     D_7E70+1,x
        asl     D_7E70+1,x
        rol     D_7E70+2,x
        asl     D_7E70+2,x
        rol     D_7E70+3,x
        ror     D_7E70+2,x
        ror     D_7E70+1,x
        ror     D_7E70,x
        dex
        dex
        dex
        dex
        bpl     @L_82B3
        rts
