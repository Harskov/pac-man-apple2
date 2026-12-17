; triggers PTRIG and counts up to 99 ($63) loop turns while PADDL0 (X) and
; PADDL1 (Y) remain high; nop pairs keep both branches at equal cycle counts
func_701E:
        lda     PTRIG           ; start analog paddle timers
        sec
        lda     #$63
        ldx     #$00
        ldy     #$00
@L_7028:
        bit     PADDL0          ; bit 7 stays set until paddle 0 timer expires
        bpl     @L_7030
        inx
        bne     @L_7032
@L_7030:
        nop
        nop
@L_7032:
        bit     PADDL1          ; bit 7 stays set until paddle 1 timer expires
        bpl     @L_703A
        iny
        bne     @L_703C
@L_703A:
        nop
        nop
@L_703C:
        sbc     #$01
        bne     @L_7028
        rts
; @reference func_7041
; @reference func_7091
; @reference func_70CC
; @reference func_70D8
; @reference func_70F5
; @reference func_7124
