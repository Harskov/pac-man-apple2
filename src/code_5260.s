; reads three-byte entries from the table at A (low) and Y (high), copies each to $0C, $0E and $10, and calls func_5CF0 on it
; a third byte of $FD, or a space typed at the keyboard, ends the table; $FE clears D_001E and $FF sets it to $80, without the call
; sets D_001D to 1 for the walk, restores it at the end, then jumps to func_6F5E
func_5260:
        sta     gPointer_16
        sty     gPointerHi_17
        lda     D_001D
        pha
        lda     #$01
        sta     D_001D
        lda     #$00
        sta     D_001E
        sta     D_000D
        sta     D_000F
@L_5273:
        ldy     #$00
        lda     (gPointer_16),y
        sta     D_000C
        iny
        lda     (gPointer_16),y
        sta     D_000E
        iny
        lda     (gPointer_16),y
        sta     D_0010
        cmp     #$FD
        beq     @L_52A7
        cmp     #$FE
        beq     @L_52AD
        cmp     #$FF
        beq     @L_52B4
        jsr     func_5CF0
        lda     KBD
        cmp     #$A0
        beq     @L_52A7
@L_5299:
        clc
        lda     gPointer_16
        adc     #$03
        sta     gPointer_16
        bcc     @L_52A4
        inc     gPointerHi_17
@L_52A4:
        jmp     @L_5273
@L_52A7:
        pla
        sta     D_001D
        jmp     func_6F5E
@L_52AD:
        lda     #$00
        sta     D_001E
        jmp     @L_5299
@L_52B4:
        lda     #$80
        sta     D_001E
        jmp     @L_5299
func_52BB:
        lda     TXTCLR
        lda     LORES
        lda     MIXCLR
        lda     TXTPAGE2
        lda     #$DD
        ldy     #$00
@L_52CB:
        sta     D_0800,y
        sta     D_0900,y
        sta     D_0A00,y
        sta     D_0B00,y
        iny
        bne     @L_52CB
        jsr     func_6F46
        lda     #<D_4A7A
        ldy     #>D_4A7A
        jsr     func_5260
        jsr     func_6F2F
        ldy     #$0A
@L_52E9:
        ldx     #$FA
        jsr     func_6CE8
        lda     KBD
        cmp     #$A0
        beq     @L_52F9
        dey
        bpl     @L_52E9
        rts
@L_52F9:
        jmp     func_6F5E
func_52FC:
        jsr     func_54D4
        lda     #$00
        sta     D_00F4
func_5303:
        jsr     func_531E
func_5306:
        jsr     func_5659
        jsr     func_5850
        jsr     func_53E6
func_530F:
        jsr     func_7861
        jsr     func_86EA
        jsr     func_6A7C
        jsr     func_570C
        jmp     func_530F
func_531E:
        lda     #$01
        sta     D_0059
        jsr     func_5331
        lda     #$F8
        sta     D_0056
        lda     #$40
        sta     D_0057
        jsr     func_53BE
        rts
; copies the $380 bytes at D_61CA+$3F0 over the $380 bytes at D_61CA+$70, one at a time
func_5331:
        lda     #<(D_61CA+$3F0)
        sta     gPointer_14
        lda     #>(D_61CA+$3F0)
        sta     gPointerHi_15
        lda     #<(D_61CA+$70)
        sta     gPointer_16
        lda     #>(D_61CA+$70)
        sta     gPointerHi_17
        ldy     #$00
@L_5343:
        lda     (gPointer_14),y
        sta     (gPointer_16),y
        inc     gPointer_16
        bne     @L_534D
        inc     gPointerHi_17
@L_534D:
        inc     gPointer_14
        bne     @L_5353
        inc     gPointerHi_15
@L_5353:
        lda     gPointerHi_17
        cmp     #>(D_61CA+$3F0)
        bne     @L_5343
        lda     gPointer_16
        cmp     #<(D_61CA+$3F0)
        bne     @L_5343
        rts
func_5360:
        lda     D_0050
        asl     a
        tax
        lda     func_5394+$1E,x
        sta     gPointer_14
        lda     func_5394+$1F,x
        clc
        adc     #$03
        sta     gPointerHi_15
        lda     #<(D_61CA+$70)
        sta     gPointer_16
        lda     #>(D_61CA+$70)
        clc
        adc     #$03
        sta     gPointerHi_17
; copies $380 bytes from (gPointer_14) to (gPointer_16), the highest address first: the lower $80 bytes
; of the last page, then the three whole pages below it; func_5360 and func_5394 add $300 to both pointers
func_537C:
        ldx     #$03
        ldy     #$7F
@L_5380:
        lda     (gPointer_14),y
        sta     (gPointer_16),y
        dey
        bne     @L_5380
        lda     (gPointer_14),y
        sta     (gPointer_16),y
        dey                             ; $FF: each further page is copied whole
        dec     gPointerHi_17
        dec     gPointerHi_15
        dex
        bpl     @L_5380
        rts
; Loads a pointer from a table of words indexed by D_0050 (adding 3 to its high byte),
; sets a second pointer to D_61CA+$70 plus $300 ($653A), then branches to func_537C (the bne is always taken).
func_5394:
        lda     D_0050
        asl     a
        tax
        lda     func_5394+$1E,x
        sta     gPointer_16
        lda     func_5394+$1F,x
        clc
        adc     #$03
        sta     gPointerHi_17
        lda     #<(D_61CA+$70)
        sta     gPointer_14
        lda     #>(D_61CA+$70)
        clc
        adc     #$03
        sta     gPointerHi_15
        bne     func_537C
        .word   $0666,$0C00,$1000,$1380,$1700,$1A80
func_53BE:
        ldx     D_0050
        ldy     func_53CF+$11,x
        ldx     #$07
@L_53C5:
        lda     D_0052,x
        sta     D_0300,y
        dey
        dex
        bpl     @L_53C5
        rts
func_53CF:
        ldx     D_0050
        ldy     func_53CF+$11,x
        ldx     #$07
@L_53D6:
        lda     D_0300,y
        sta     D_0052,x
        dey
        dex
        bpl     @L_53D6
        rts
        .byte   $00,$07,$0F,$17,$1F,$27
func_53E6:
        jsr     func_5839
        ldx     #$0D
@L_53EB:
        lda     D_5446,x
        sta     D_0060,x
        dex
        bpl     @L_53EB
        ldy     #$53
@L_53F5:
        lda     D_5446+$E,y
        sta     D_0084,y
        dey
        bpl     @L_53F5
        lda     #$00
        ldy     #$06
@L_5402:
        sta     D_0059,y
        dey
        bpl     @L_5402
        jsr     func_6E79
        jsr     func_53CF
        lda     #$01
        sta     D_00E9
        lda     #$A0
        sta     D_00EA
        lda     #$00
        sta     D_00EB
        sta     D_00E4
        sta     D_00E7
        sta     D_001F
        jsr     func_6D1E
        tax
        ldy     #$12
        lda     D_5446+$5E,x
        sta     D_0098,y
        lda     D_5446+$6E,x
        sta     D_00AC,y
        lda     D_5446+$7E,x
        sta     D_00C0,y
        ldy     #$03
@L_543A:
        ldx     #$FF
        jsr     func_6CE8
        dey
        bpl     @L_543A
        jsr     func_6F5E
        rts
