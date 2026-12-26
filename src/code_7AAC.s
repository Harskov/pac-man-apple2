; Clears the byte at (gPointer_16),y and counts it off in D_0056 (and in D_0057 while D_00E8 is zero).
; While D_00E8 is zero, a byte of 2 or more adds 50 in decimal to the three-byte number at D_0052, and a byte of 0 or 1 adds 10
; and plays the tone at $7BE3. The byte is a dot (1) or an energizer (2); when D_0056 reaches zero it jumps to func_6CF4.
func_7AAC:
        clc
        jsr     func_6D1E
        tax
        lda     D_7A8C,x
        adc     D_0059
        sta     D_0059
        lda     D_7A8C+$10,x
        sta     D_00F3
        lda     (gPointer_16),y
        ldx     D_00E8
        bne     @L_7B1F
        clc
        ror     a
        beq     @L_7AF4
        jsr     func_7C45
        lda     gPointer_16
        pha
        lda     gPointerHi_17
        pha
        jsr     func_5743
        pla
        sta     gPointerHi_17
        pla
        sta     gPointer_16
        clc
        sed
        lda     D_0052
        adc     #$50
        sta     D_0052
        lda     D_0053
        adc     #$00
        sta     D_0053
        lda     D_0054
        adc     #$00
        sta     D_0054
        cld
        jsr     func_6D60
        clc
        bcc     @L_7B0C
@L_7AF4:
        clc
        sed
        lda     D_0052
        adc     #$10
        sta     D_0052
        lda     D_0053
        adc     #$00
        sta     D_0053
        lda     D_0054
        adc     #$00
        sta     D_0054
        cld
        jsr     func_7BDC
@L_7B0C:
        lda     #$00
        ldy     #$00
        sta     (gPointer_16),y
        jsr     func_7091
        dec     D_0057
        dec     D_0056
        bne     @L_7B1E
        jmp     func_6CF4
@L_7B1E:
        rts
@L_7B1F:
        clc
        ror     a
        beq     @L_7B26
        jsr     func_6D60
@L_7B26:
        lda     #$00
        ldy     #$00
        sta     (gPointer_16),y
        dec     D_0056
        rts
; Steps D_0060 by two, in the direction bit 0 of D_0062 gives, and copies it to D_000C.
; At the end of the run ($DD going up, $3B going down) it moves D_0065 into D_0064 and restarts D_0060 at the other end.
; The ROR leaves bit 0 in the carry, and the SBC and ADC after it use that carry.
func_7B2F:
        jsr     func_7D80
        jsr     func_699E
        lda     D_0064
        cmp     #$1A
        beq     @L_7B79
        lda     D_0062
        ror     a
        bcc     @L_7B54
        lda     D_0060
        sbc     #$02
        sta     D_0060
        sta     D_000C
@L_7B48:
        lda     D_0061
        sta     D_0010
        inc     D_0066
        jsr     func_79A4
        jmp     func_79FD
@L_7B54:
        clc
        lda     D_0060
        adc     #$02
        sta     D_0060
        sta     D_000C
        cmp     #$DD
        bne     @L_7B48
        lda     D_0065
        sta     D_0064
        lda     #$1D
        sta     D_0065
        lda     #$3D
        sta     D_0060
        sta     D_000C
        lda     #$00
        sta     D_006A
        lda     #$00
        sta     D_006C
        beq     @L_7B48
@L_7B79:
        lda     D_0062
        ror     a
        bcs     @L_7B88
        lda     D_0060
        adc     #$02
        sta     D_0060
        sta     D_000C
        bne     @L_7B48
@L_7B88:
        lda     D_0060
        sbc     #$02
        sta     D_0060
        sta     D_000C
        cmp     #$3B
        bne     @L_7B48
        lda     D_0065
        sta     D_0064
        lda     #$1A
        sta     D_0065
        lda     #$DB
        sta     D_0060
        sta     D_000C
        lda     #$1C
        sta     D_006A
        lda     #$00
        sta     D_006C
        beq     @L_7B48
; clicks the speaker four times, D_0005 delay loops apart: one tone
func_7BAC:
        ldx     #$04
@L_7BAE:
        ldy     D_0005
@L_7BB0:
        dey
        iny
        dey
        bne     @L_7BB0
        bit     SPKR    ; Ctrl-S (func_6F77) switches this to TAPEOUT, which is silent
        dex
        bne     @L_7BAE
        rts
; plays the zero-ended list of tone delays at A (low) and Y (high) through func_7BAC,
; unless D_00E8 is set
func_7BBC:
        sta     @L_7BCD+1
        sty     @L_7BCD+2
        lda     D_00E8
        beq     @L_7BC7
        rts
@L_7BC7:
        ldy     #$00
        sty     D_0006
@L_7BCB:
        ldy     D_0006
@L_7BCD:
        lda     $0666,y    ; the list address from A and Y, stored above
        beq     @L_7BDB
        sta     D_0005
        jsr     func_7BAC
        inc     D_0006
        bne     @L_7BCB
@L_7BDB:
        rts
func_7BDC:
        lda     #<@L_7BE3
        ldy     #>@L_7BE3
        jmp     func_7BBC
@L_7BE3:
        .byte   $30,$1C,$00
func_7BE6:
        lda     #<D_7BED
        ldy     #>D_7BED
        jmp     func_7BBC
