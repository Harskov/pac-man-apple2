func_5CE7:
        inx
        cpx     #$07
        bcc     @L_5CEF
        ldx     #$00
        iny
@L_5CEF:
        rts
func_5CF0:
        lda     #$00
        sta     D_000D
        sta     D_000F
; Steps X (0-6) and Y one or two places per pass through func_5CE7, and counts
; the 16-bit D_000C/D_000D up to D_000E/D_000F. Each pass clears bit 7 of the byte
; at (gPointer_12),y and ORs in D_001E. It draws a horizontal line; D_001D picks the step.
func_5CF6:
        jsr     func_5B58
        jsr     func_5933
        ldx     D_0003
        ldy     D_0004
@L_5D00:
        jsr     func_5913
        lda     (gPointer_12),y
        and     #$7F
        ora     D_001E
        sta     (gPointer_12),y
        lda     D_001D
        beq     @L_5D31
        jsr     func_5CE7
        jsr     func_5CE7
        clc
        lda     D_000C
        adc     #$02
        sta     D_000C
        bcc     @L_5D20
        inc     D_000D
@L_5D20:
        lda     D_000D
        cmp     D_000F
        bcc     @L_5D00
        beq     @L_5D2A
        bcs     @L_5D30
@L_5D2A:
        lda     D_000E
        cmp     D_000C
        bcs     @L_5D00
@L_5D30:
        rts
@L_5D31:
        jsr     func_5CE7
        inc     D_000C
        bne     @L_5D20
        inc     D_000D
        jmp     @L_5D20
func_5D3D:
        jsr     func_5933
@L_5D40:
        jsr     func_5B58
        ldx     D_0003
        ldy     D_0004
        jsr     func_5913
        inc     D_0010
        lda     D_0011
        cmp     D_0010
        bcs     @L_5D40
        rts
; Picks one of two tables of 3-byte entries by D_001D, then walks it: 72 entries go to func_5CF0
; (D_000C, D_000E, D_0010), then 70 entries go to func_5D3D (D_000C, D_0010, D_0011).
func_5D53:
        lda     #$80
        sta     D_001E
        lda     D_001D
        beq     @L_5D66
; the second table starts right after the first one ends: (72 + 70) entries of 3 bytes = $01AA bytes
        lda     #<(D_5DBF+$01AA)
        sta     gPointer_16
        lda     #>(D_5DBF+$01AA)
        sta     gPointerHi_17
        jmp     @L_5D6E
@L_5D66:
        lda     #<D_5DBF
        sta     gPointer_16
        lda     #>D_5DBF
        sta     gPointerHi_17
@L_5D6E:
        lda     #$00
        sta     D_000D
        lda     #$48
        sta     D_0008
@L_5D76:
        ldy     #$00
        lda     (gPointer_16),y
        sta     D_000C
        iny
        lda     (gPointer_16),y
        sta     D_000E
        iny
        lda     (gPointer_16),y
        sta     D_0010
        jsr     func_5CF0
        clc
        lda     #$03
        adc     gPointer_16
        sta     gPointer_16
        bcc     @L_5D94
        inc     gPointerHi_17
@L_5D94:
        dec     D_0008
        bne     @L_5D76
        lda     #$46
        sta     D_0008
@L_5D9C:
        ldy     #$00
        lda     (gPointer_16),y
        sta     D_000C
        iny
        lda     (gPointer_16),y
        sta     D_0010
        iny
        lda     (gPointer_16),y
        sta     D_0011
        jsr     func_5D3D
        clc
        lda     gPointer_16
        adc     #$03
        sta     gPointer_16
        bcc     @L_5DBA
        inc     gPointerHi_17
@L_5DBA:
        dec     D_0008
        bne     @L_5D9C
        rts
