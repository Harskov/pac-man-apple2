; @reference func_6E79
; @reference func_6EA5
; @reference func_6EC3
; @reference func_6EDA
; @reference func_6EE2
; @reference func_6F13
; switches the display to full-screen hi-res graphics page 1
func_6F2F:
        lda     TXTCLR          ; select graphics mode
        lda     MIXCLR          ; full screen (no mixed mode)
        lda     HIRES           ; select hi-res graphics
        lda     TXTPAGE1        ; display page 1 ($2000-$3FFF)
        rts
; switches the display to full-screen text page 2 (soft switches act on the read)
func_6F3C:
        lda     TXTSET          ; select text mode
        lda     TXTPAGE2        ; display page 2 ($0800-$0BFF)
        lda     MIXCLR          ; full screen (no mixed mode)
        rts
; @reference func_6F46
; @reference func_6F5E
; @reference func_6F77
; polls BUTN0 across four AN0-AN2 annunciator states into a 4-bit mask and maps
; it through D_700E; returns direction 0-3 with carry clear, or carry set if invalid
func_6FD0:
        lda     D_00E8
        bne     @L_700A
        lda     #$00
        bit     SETAN0          ; annunciator 0 off
        bit     SETAN1          ; annunciator 1 off
        bit     SETAN2          ; annunciator 2 off
        ldx     BUTN0
        bpl     @L_6FE6
        ora     #$04
@L_6FE6:
        bit     CLRAN0          ; annunciator 0 on
        ldx     BUTN0
        bpl     @L_6FF0
        ora     #$08
@L_6FF0:
        bit     CLRAN1          ; annunciator 1 on
        ldx     BUTN0
        bpl     @L_6FFA
        ora     #$02
@L_6FFA:
        bit     SETAN0          ; annunciator 0 off
        ldx     BUTN0
        bpl     @L_7004
        ora     #$01
@L_7004:
        tax
        lda     D_700E,x
        bpl     @L_700C
@L_700A:
        sec
        rts
@L_700C:
        clc
        rts
