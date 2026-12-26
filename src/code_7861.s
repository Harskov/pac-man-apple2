; Counts down the delay at $59 and returns until it reaches zero. Then it reloads the delay from a table,
; takes the wanted direction (D_0063) as his direction (D_0062) where the junction record at gPointer_16 allows it,
; or between junctions when it is the opposite one, and moves his position (D_0060, D_0061) by 2.
func_7861:
        lda     D_00F5
        bne     @L_7868
        jsr     func_6F5E
@L_7868:
        dec     D_0059
        beq     @L_786D
        rts
@L_786D:
        lda     D_00F5
        beq     @L_7874
        jsr     func_6F5E
@L_7874:
        jsr     func_808C
        jsr     func_6D1E
        tax
        lda     D_7843+$E,x
        clc
        ldx     #$08
        ldy     D_0098,x
        beq     @L_7887
        adc     #$01
@L_7887:
        ldy     D_00C0,x
        beq     @L_788D
        adc     #$01
@L_788D:
        sec
        inx
        ldy     D_0084,x
        beq     @L_7895
        sbc     #$01
@L_7895:
        ldy     D_00AC,x
        beq     @L_789B
        sbc     #$01
@L_789B:
        sta     D_0059
        lda     D_00F3
        beq     @L_78A5
        dec     D_00F3
        inc     D_0059
@L_78A5:
        lda     D_0064
        tax
        jsr     func_75F1
        ldy     #$00
        lda     (gPointer_16),y
        cmp     D_0060
        bne     @L_78BA
        iny
        lda     (gPointer_16),y
        cmp     D_0061
        beq     @L_78D1
@L_78BA:
        lda     D_0065
        bmi     @L_78D7
        tax
        jsr     func_75F1
        ldy     #$00
        lda     (gPointer_16),y
        cmp     D_0060
        bne     @L_78CF
        iny
        lda     (gPointer_16),y
        cmp     D_0061
@L_78CF:
        bne     @L_794B
@L_78D1:
        stx     D_0064
        lda     #$FF
        sta     D_0065
@L_78D7:
        lda     D_00E8
        beq     @L_78E7
        inc     gPointer_1B
        bne     @L_78E1
        inc     gPointerHi_1C
@L_78E1:
        ldy     #$00
        lda     (gPointer_1B),y
        sta     D_0063
@L_78E7:
        ldy     D_0063
        bmi     @L_78FD
        iny
        iny
        lda     (gPointer_16),y
        bpl     @L_78F9
        ldy     D_0062
        iny
        iny
        lda     (gPointer_16),y
        bpl     @L_7915
@L_78F9:
        lda     D_0063
        sta     D_0062
@L_78FD:
        ldy     D_0062
        iny
        iny
        lda     (gPointer_16),y
        bpl     @L_7915
        jsr     func_7D80
        jsr     func_699E
        lda     #$02
        sta     D_0066
        jsr     func_7D80
        jmp     func_79A4
@L_7915:
        sta     D_0065
        lda     D_0064
        cmp     #$1A
        beq     @L_793B
        cmp     #$1D
        bne     @L_795B
        lda     #$15
        sta     D_006A
        lda     #$00
        sta     D_006C
        lda     D_0062
        cmp     #$02
        bne     @L_7935
@L_792F:
        lda     #$01
        sta     D_0069
        bne     @L_795B
@L_7935:
        lda     #$00
        sta     D_0069
        beq     @L_795B
@L_793B:
        lda     #$06
        sta     D_006A
        lda     #$00
        sta     D_006C
        lda     D_0062
        cmp     #$03
        bne     @L_7935
        beq     @L_792F
@L_794B:
        lda     D_0063
        bmi     @L_795B
        eor     D_0062
        clc
        ror     a
        bne     @L_795B
        bcc     @L_795B
        lda     D_0063
        sta     D_0062
@L_795B:
        lda     D_0069
        beq     @L_7962
        jmp     func_7B2F
@L_7962:
        jsr     func_7D80
        jsr     func_699E
        clc
        lda     D_0062
        ror     a
        bne     @L_797A
        lda     D_0061
        bcs     @L_7976
        adc     #$02
        bcc     @L_7988
@L_7976:
        sbc     #$02
        bcs     @L_7988
@L_797A:
        lda     D_0060
        bcs     @L_7982
        adc     #$02
        bcc     @L_7984
@L_7982:
        sbc     #$02
@L_7984:
        sta     D_0060
        lda     D_0061
@L_7988:
        sta     D_0061
        sta     D_0010
        lda     D_0060
        sta     D_000C
        inc     D_0066
        inc     D_001F
        lda     D_001F
        cmp     #$FB
        bne     @L_799E
        lda     #$00
        sta     D_001F
@L_799E:
        jsr     func_79A4
        jmp     func_79CD
func_79A4:
        lda     D_0066
        and     #$0F
        sta     D_0066
        and     #$03
        beq     @L_79BE
        cmp     #$03
        bne     @L_79B4
        lda     #$01
@L_79B4:
        ror     a
        lda     D_0062
        bcs     @L_79BC
        adc     #$04
        sec
@L_79BC:
        adc     #$00
@L_79BE:
        asl     a
        tax
        lda     #$80
        sta     D_001E
        lda     D_96E8,x
        ldy     D_96E8+1,x
        jmp     func_6A20
func_79CD:
        lda     D_0061
        cmp     #$6B
        bne     func_79FD
        lda     D_0060
        cmp     #$8A
        bcc     func_79FD
        cmp     #$8E
        bcs     func_79FD
        lda     D_00E7
        cmp     #$01
        bne     func_79FD
        lda     #$30
        sta     D_005A
        lda     #$00
        sta     D_005B
        lda     #$02
        sta     D_00E7
        lda     #$10
        sta     D_0004
        lda     #$66
        sta     D_0010
        jsr     func_6978
        jsr     func_6CB2
func_79FD:
        clc
        lda     D_0062
        ror     a
        beq     func_7A31
        lda     D_006C
        bcs     func_7A1F
        adc     #$02
        cmp     #$06
        bne     @L_7A11
        lda     #$00
        inc     D_006A
@L_7A11:
        sta     D_006C
        cmp     #$02
        bne     func_7A1E
        inc     D_006A
        jsr     func_7A5F
        dec     D_006A
func_7A1E:
        rts
func_7A1F:
        sbc     #$02
        cmp     #$FE
        bne     @L_7A29
        lda     #$04
        dec     D_006A
@L_7A29:
        sta     D_006C
        cmp     #$04
        bne     func_7A1E
        beq     func_7A5F
func_7A31:
        lda     D_006D
        bcs     @L_7A4D
        adc     #$02
        cmp     #$06
        bne     @L_7A3F
        lda     #$00
        inc     D_006B
@L_7A3F:
        sta     D_006D
        cmp     #$02
        bne     func_7A1E
        inc     D_006B
        jsr     func_7A5F
        dec     D_006B
        rts
@L_7A4D:
        sbc     #$02
        cmp     #$FE
        bne     @L_7A57
        lda     #$04
        dec     D_006B
@L_7A57:
        sta     D_006D
        cmp     #$04
        bne     func_7A1E
        beq     func_7A5F
func_7A5F:
        jsr     func_7A6B
        ldy     #$00
        lda     (gPointer_16),y
        beq     func_7A1E
        jmp     func_7AAC
; points gPointer_16 at row D_006B of column D_006A in the maze table at D_61CA+$70, 32 bytes a column
func_7A6B:
        lda     #>(D_61CA+$70)
        sta     gPointerHi_17
        lda     D_006A
        asl     a
        asl     a
        asl     a
        asl     a
        bcc     @L_7A7B
        inc     gPointerHi_17
        inc     gPointerHi_17
@L_7A7B:
        asl     a
        bcc     @L_7A80
        inc     gPointerHi_17
@L_7A80:
        clc
        adc     D_006B
        adc     #<(D_61CA+$70)
        bcc     @L_7A89
        inc     gPointerHi_17
@L_7A89:
        sta     gPointer_16
        rts
