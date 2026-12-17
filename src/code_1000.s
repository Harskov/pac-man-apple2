; copies $71 pages down from $7F00 to $AF00 (+$3000 relocation to run addresses),
; restores Monitor ROM keyboard and video hooks, and jumps to MainProgramStart
RelocateProgram:
        lda     #$AF
        sta     gPointerHi_17
        lda     #$7F
        sta     gPointerHi_15
        ldy     #$00
        sty     gPointer_16
        sty     gPointer_14
        ldx     #$70
@L_1010:
        lda     (gPointer_14),y
        sta     (gPointer_16),y
        iny
        bne     @L_1010
        dec     gPointerHi_17
        dec     gPointerHi_15
        dex
        bpl     @L_1010
        jsr     SETKBD
        jsr     SETVID
        jmp     MainProgramStart
