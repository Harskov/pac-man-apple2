func_5913:
        lda     func_591B+$A,x
        ora     (gPointer_12),y
        sta     (gPointer_12),y
        rts
; clears the pixel at bit X of the byte at (gPointer_12),y and ORs in D_001E;
; no instruction of the program calls or jumps to it
func_591B:
        lda     @L_592C,x
        and     (gPointer_12),y
        ora     D_001E
        sta     (gPointer_12),y
        rts
; the mask that sets each of a byte's seven pixels, which func_5913 reads
        .byte   $01,$02,$04,$08,$10,$20,$40
; the mask that clears each of them
@L_592C:
        .byte   $FE,$FD,$FB,$F7,$EF,$DF,$BF
func_5933:
        lda     D_000D
        beq     @L_594B
        clc
        lda     D_000C
        adc     #$04
        tax
        clc
        lda     D_5958+$100,x
        adc     #$24
        sta     D_0004
        lda     D_5958,x
        sta     D_0003
        rts
@L_594B:
        ldx     D_000C
        lda     D_5958+$100,x
        sta     D_0004
        lda     D_5958,x
        sta     D_0003
        rts
