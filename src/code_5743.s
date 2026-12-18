; Tests four bytes: $625D, $6271, $657D and $6591.
; For each nonzero byte, sets the position in D_000C/D_0010 and calls func_7819.
; The positions are pairs of $3F or $D6 with $15 or $8D, probably the four corners of the maze.
func_5743:
        lda     #$00
        sta     D_000D
        lda     #>(D_61CA+$70)
        sta     gPointerHi_17
        clc
        lda     #<(D_61CA+$70)
        adc     #$23
        sta     gPointer_16
        bcc     @L_5756
        inc     gPointerHi_17
@L_5756:
        ldy     #$00
        lda     (gPointer_16),y
        beq     @L_5767
        lda     #$3F
        sta     D_000C
        lda     #$15
        sta     D_0010
        jsr     func_7819
@L_5767:
        clc
        lda     gPointer_16
        adc     #$14
        sta     gPointer_16
        bcc     @L_5772
        inc     gPointerHi_17
@L_5772:
        ldy     #$00
        lda     (gPointer_16),y
        beq     @L_5783
        lda     #$3F
        sta     D_000C
        lda     #$8D
        sta     D_0010
        jsr     func_7819
@L_5783:
        clc
        lda     #<(D_61CA+$70)
        adc     #$43
        sta     gPointer_16
        lda     #>(D_61CA+$70)
        adc     #$03
        sta     gPointerHi_17
        ldy     #$00
        lda     (gPointer_16),y
        beq     @L_57A1
        lda     #$D6
        sta     D_000C
        lda     #$15
        sta     D_0010
        jsr     func_7819
@L_57A1:
        clc
        lda     gPointer_16
        adc     #$14
        sta     gPointer_16
        bcc     @L_57AC
        inc     gPointerHi_17
@L_57AC:
        ldy     #$00
        lda     (gPointer_16),y
        beq     @L_57BD
        lda     #$D6
        sta     D_000C
        lda     #$8D
        sta     D_0010
        jsr     func_7819
@L_57BD:
        rts
; Calls func_61B6 once for each of four table bytes at $625D, $6271, $657D and $6591 that is nonzero.
; Before each call it sets D_000C and D_0010 to one of four corner pairs: $40 or $D6 with $16 or $8E.
; The pairs are probably screen positions, and func_61B6 probably draws the item kept in that byte.
func_57BE:
        lda     #$00
        sta     D_000D
        lda     #>(D_61CA+$70)
        sta     gPointerHi_17
        clc
        lda     #<(D_61CA+$70)
        adc     #$23
        sta     gPointer_16
        bcc     @L_57D1
        inc     gPointerHi_17
@L_57D1:
        ldy     #$00
        lda     (gPointer_16),y
        beq     @L_57E2
        lda     #$40
        sta     D_000C
        lda     #$16
        sta     D_0010
        jsr     func_61B6
@L_57E2:
        clc
        lda     gPointer_16
        adc     #$14
        sta     gPointer_16
        bcc     @L_57ED
        inc     gPointerHi_17
@L_57ED:
        ldy     #$00
        lda     (gPointer_16),y
        beq     @L_57FE
        lda     #$40
        sta     D_000C
        lda     #$8E
        sta     D_0010
        jsr     func_61B6
@L_57FE:
        clc
        lda     #<(D_61CA+$70)
        adc     #$43
        sta     gPointer_16
        lda     #>(D_61CA+$70)
        adc     #$03
        sta     gPointerHi_17
        ldy     #$00
        lda     (gPointer_16),y
        beq     @L_581C
        lda     #$D6
        sta     D_000C
        lda     #$16
        sta     D_0010
        jsr     func_61B6
@L_581C:
        clc
        lda     gPointer_16
        adc     #$14
        sta     gPointer_16
        bcc     @L_5827
        inc     gPointerHi_17
@L_5827:
        ldy     #$00
        lda     (gPointer_16),y
        beq     @L_5838
        lda     #$D6
        sta     D_000C
        lda     #$8E
        sta     D_0010
        jsr     func_61B6
@L_5838:
        rts
func_5839:
        lda     #$8B
        sta     D_000C
        lda     #$8F
        sta     D_0010
        lda     #$00
        sta     D_000D
        lda     #$00
        sta     D_001E
        lda     #<D_96FA
        ldy     #>D_96FA
        jmp     func_6A20
func_5850:
        jsr     func_5839
        lda     D_00E8
        beq     @L_585A
        jmp     func_80E3
@L_585A:
        lda     #$68
        sta     D_0010
        lda     #$00
        sta     D_0003
        lda     #$05
        sta     D_001A
        lda     #$07
        sta     D_0018
        lda     #$11
        sta     D_0004
        lda     #<D_5890
        sta     func_55A6+$C
        lda     #>D_5890
        sta     func_55A6+$D
        jsr     func_55A6
        ldy     #$08
@L_587D:
        ldx     #$FF
        jsr     func_6CE8
        dey
        bne     @L_587D
        lda     #$10
        sta     D_0004
        lda     #$66
        sta     D_0010
        jmp     func_6978
