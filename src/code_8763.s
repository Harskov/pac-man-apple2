; Counts D_0080 down and returns until it reaches zero, then reloads D_0080 from the table at D_8723 and compares
; D_0070 and D_0071 with the bytes at (gPointer_16) that func_75F1 sets for D_0073, then for D_0074.
; Ends in func_8A9C when D_007A is set, else in func_8988 when D_0081 is set, else in func_8874.
func_8763:
        dec     D_0080
        beq     @L_8768
        rts
@L_8768:
        lda     D_00E4
        beq     @L_8780
        lda     D_00E1
        bne     @L_8772
        dec     D_00E2
@L_8772:
        dec     D_00E1
        clc
        lda     D_00E1
        adc     D_00E2
        bne     @L_8780
        bcs     @L_8780
        jsr     func_6D49
@L_8780:
        jsr     func_6D1E
        tax
        lda     D_0078
        bne     @L_8793
        lda     D_0079
        bne     @L_879A
        lda     D_8723,x
        sta     D_0080
        bne     @L_879F
@L_8793:
        lda     D_8723+$20,x
        sta     D_0080
        bne     @L_879F
@L_879A:
        lda     D_8723+$30,x
        sta     D_0080
@L_879F:
        ; the shift moves bit 0 of D_00E0 into the carry, and the add below uses it
        clc
        lda     D_00E0
        ror     a
        tax
        dex
        lda     D_0072
        and     #$02
        beq     @L_87AF
        lda     D_0071
        bne     @L_87B1
@L_87AF:
        lda     D_0070
@L_87B1:
        and     #$02
        bne     @L_87BA
        txa
        adc     D_0080
        sta     D_0080
@L_87BA:
        lda     D_007A
        beq     @L_87C0
        asl     D_0080
@L_87C0:
        lda     D_0073
        tax
        jsr     func_75F1
        ldy     #$00
        lda     (gPointer_16),y
        cmp     D_0070
        bne     @L_87D5
        iny
        lda     (gPointer_16),y
        cmp     D_0071
        beq     @L_87ED
@L_87D5:
        lda     D_0074
        tax
        jsr     func_75F1
        ldy     #$00
        lda     (gPointer_16),y
        cmp     D_0070
        bne     @L_87EA
        iny
        lda     (gPointer_16),y
        cmp     D_0071
        beq     @L_87ED
@L_87EA:
        jmp     @L_8866
@L_87ED:
        stx     D_0073
        jsr     func_8C50
        inc     D_0077
        ldy     D_0077
        lda     (gPointer_75),y
        ; the store keeps the flags of the compare, so the branch tests whether D_0072 changed
        cmp     D_0072
        sta     D_0072
        beq     @L_880B
        lda     D_0079
        bne     @L_880B
        jsr     func_6D1E
        tax
        lda     D_8723+$10,x
        sta     D_0080
@L_880B:
        ldy     D_0072
        iny
        iny
        lda     (gPointer_16),y
        sta     D_0074
        lda     D_0073
        cmp     #$17
        beq     @L_8839
        cmp     #$18
        beq     @L_8839
        cmp     #$1A
        beq     @L_8854
        cmp     #$1D
        bne     @L_8866
        lda     #$15
        sta     D_007B
        lda     #$00
        sta     D_007D
        lda     D_0072
        cmp     #$02
        bne     @L_8862
@L_8833:
        lda     #$01
        sta     D_007A
        bne     @L_8866                 ; always taken: A holds $01
@L_8839:
        lda     D_0079
        beq     @L_8866
        lda     #$00
        sta     D_0079
        lda     #$01
        sta     D_0081
        jsr     func_7D8D
        jsr     func_699E
        jsr     func_6D30
        jsr     func_6DA1
        jmp     @L_8866
@L_8854:
        lda     #$06
        sta     D_007B
        lda     #$00
        sta     D_007D
        lda     D_0072
        cmp     #$03
        beq     @L_8833
@L_8862:
        lda     #$00
        sta     D_007A
@L_8866:
        lda     D_007A
        beq     @L_886D
        jmp     func_8A9C
@L_886D:
        lda     D_0081
        beq     func_8874
        jmp     func_8988
func_8874:
        jsr     func_7D8D
        jsr     func_699E
        clc
        lda     D_0072
        ror     a
        bne     @L_888C
        lda     D_0071
        bcs     @L_8888
        adc     #$02
        bcc     @L_889A
@L_8888:
        sbc     #$02
        bcs     @L_889A
@L_888C:
        lda     D_0070
        bcs     @L_8894
        adc     #$02
        bcc     @L_8896
@L_8894:
        sbc     #$02
@L_8896:
        sta     D_0070
        lda     D_0071
@L_889A:
        sta     D_0071
        sta     D_0010
        lda     D_0070
        sta     D_000C
; picks an entry of the table at D_9E5C from D_00E0, D_0078, D_00E1, D_00E2 and D_0079 and calls func_6A20 with it;
; unless D_0081 is set, steps D_007D or D_007E by 2 in the direction D_0072 gives, carries into D_007B or D_007C,
; and calls func_895F with the neighbouring cell each time the step returns to 0
func_88A2:
        lda     D_00E0
        asl     a
        tax
        lda     D_0078
        beq     @L_88BC
        lda     D_00E2
        bne     @L_88BA
        lda     D_00E1
        cmp     #$80
        bcs     @L_88BA
        ldx     #$06
        and     #$10
        beq     @L_88C2
@L_88BA:
        ldx     #$00
@L_88BC:
        lda     D_0079
        beq     @L_88C2
        ldx     #$0A
@L_88C2:
        lda     D_001D
        beq     @L_88D3
        ; X is even here, so the shift leaves the carry clear for the add
        clc
        txa
        ror     a
        tay
        lda     @L_88E1,y
        sta     D_001E
        txa
        adc     #$0C
        tax
@L_88D3:
        lda     D_9E5C,x
        ldy     D_9E5C+1,x
        jsr     func_6A20
        lda     D_0081
        beq     @L_88E6
        rts
; the value for D_001E, one byte for each table pair
@L_88E1:
        .byte   $01,$01,$00,$00,$00
@L_88E6:
        lda     D_0079
        bne     @L_88ED
        jsr     func_8B34
@L_88ED:
        clc
        lda     D_0072
        ror     a
        beq     @L_8929
        bcs     @L_890F
        lda     #$02
        adc     D_007D
        cmp     #$06
        bne     @L_8901
        lda     #$00
        inc     D_007B
@L_8901:
        sta     D_007D
        cmp     #$00
        bne     @L_890E
        dec     D_007B
        jsr     func_895F
        inc     D_007B
@L_890E:
        rts
@L_890F:
        lda     D_007D
        sbc     #$02
        cmp     #$FE
        bne     @L_891B
        lda     #$04
        dec     D_007B
@L_891B:
        sta     D_007D
        cmp     #$00
        bne     @L_890E
        inc     D_007B
        jsr     func_895F
        dec     D_007B
        rts
@L_8929:
        bcs     @L_8945
        lda     D_007E
        adc     #$02
        cmp     #$06
        bne     @L_8937
        lda     #$00
        inc     D_007C
@L_8937:
        sta     D_007E
        cmp     #$00
        bne     @L_890E
        dec     D_007C
        jsr     func_895F
        inc     D_007C
        rts
@L_8945:
        lda     D_007E
        sbc     #$02
        cmp     #$FE
        bne     @L_8951
        lda     #$04
        dec     D_007C
@L_8951:
        sta     D_007E
        cmp     #$00
        bne     @L_890E
        inc     D_007C
        jsr     func_895F
        dec     D_007C
        rts
; calls func_8B13, then, if bit 0 of the byte at (gPointer_16) is set, scales D_007B and D_007C
; with func_8981 (x3), adds $3B and $05, stores them in D_000C and D_0010 and calls func_6172
func_895F:
        jsr     func_8B13
        ldy     #$00
        lda     (gPointer_16),y
        ror     a
        bcc     @L_8980
        lda     D_007B
        jsr     func_8981
        clc
        adc     #$3B
        sta     D_000C
        lda     D_007C
        jsr     func_8981
        clc
        adc     #$05
        sta     D_0010
        jsr     func_6172
@L_8980:
        rts
func_8981:
        asl     a
        sta     D_000B
        asl     a
        adc     D_000B
        rts
; Counts D_0082 down. When it reaches zero, writes a short run of bytes through (gPointer_75) after index D_0077,
; ending with $03 and $FF unless D_00E9 is set. Then compares D_0070 and D_0071 with fixed values. On a match it
; steps D_0077 and loads the next byte of that list into D_0072. Every path ends in func_8874.
func_8988:
        dec     D_0082
        bne     @L_89DA
        ldy     D_0077
        lda     D_00E0
        ror     a
        bcc     @L_89A6
        lda     D_0072
        cmp     #$00
        bne     @L_899E
@L_8999:
        lda     #$01
        iny
        sta     (gPointer_75),y
@L_899E:
        lda     #$01
        iny
        sta     (gPointer_75),y
        jmp     @L_89C7
@L_89A6:
        lda     D_0072
        cmp     #$01
        bne     @L_89B1
        iny
        lda     #$00
        sta     (gPointer_75),y
@L_89B1:
        lda     D_00E0
        cmp     #$02
        bne     @L_89BF
        lda     #$02
        iny
        sta     (gPointer_75),y
        jmp     @L_8999
@L_89BF:
        lda     #$03
        iny
        sta     (gPointer_75),y
        jmp     @L_8999
@L_89C7:
        iny
        lda     D_00E9
        bne     @L_89D7
        lda     #$03
        sta     (gPointer_75),y
        iny
        lda     #$FF
        sta     (gPointer_75),y
        bne     @L_89DA                 ; always taken: A holds $FF
@L_89D7:
        jsr     func_6EA5
@L_89DA:
        lda     D_00E0
        ror     a
        bcc     @L_89E1
        bcs     @L_8A05                 ; always taken: carry is set here
@L_89E1:
        ror     a
        bcc     @L_89E8
        lda     #$7F
        bne     @L_89EA                 ; always taken: A holds $7F
@L_89E8:
        lda     #$99
@L_89EA:
        cmp     D_0070
        bne     @L_8A05
        lda     D_0071
        cmp     #$55
        bne     @L_89FF
@L_89F4:
        inc     D_0077
        ldy     D_0077
        lda     (gPointer_75),y
        sta     D_0072
@L_89FC:
        jmp     func_8874
@L_89FF:
        cmp     #$5D
        beq     @L_89F4
        bne     @L_89FC
@L_8A05:
        lda     D_0070
        cmp     #$8B
        bne     @L_89FC
        lda     D_0071
        cmp     #$5D
        beq     @L_89F4
        cmp     #$55
        beq     @L_89F4
        cmp     #$47
        bne     @L_89FC
        jsr     func_8A7D
        lda     #$17
        sta     D_0073
        lda     #$18
        sta     D_0074
        lda     #$0D
        sta     D_007B
        lda     #$0B
        sta     D_007C
        lda     #$02
        sta     D_007D
        lda     #$00
        sta     D_007E
        lda     #$00
        sta     D_0081
        beq     @L_89F4                 ; always taken: A holds $00
