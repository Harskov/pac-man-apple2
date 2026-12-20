; points gPointer_12 at the first byte of hi-res row D_0010 on page 1: D_5B67 holds the low bytes
; of the 192 row addresses, and D_5B67+$C0 holds their high bytes counted from the page's start
func_5B58:
        ldx     D_0010
        lda     D_5B67,x
        sta     gPointer_12
        lda     D_5B67+$C0,x
        ora     #$20                    ; page 1 starts at $2000
        sta     gPointerHi_13
        rts
