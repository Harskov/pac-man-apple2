; Copies a block of 10 rows of 3 bytes, read from the address in A (low) and Y (high),
; onto the screen: each byte is ORed into the row at gPointer_12 with bit 7 cleared.
; When D_001D and D_001E are both nonzero, func_55A6 copies the block instead.
func_6A20:
        ldx     D_001D
        beq     @L_6A28
        ldx     D_001E
        bne     @L_6A62
@L_6A28:
        sta     @L_6A4A+1          ; the source address becomes the operand of the load below
        sty     @L_6A4A+2
        jsr     func_7D9A
        lda     #$0A               ; 10 rows
        sta     D_0018
        lda     #$03               ; 3 bytes in each row
        sta     D_001A
        jsr     func_5933
        jsr     func_780A
@L_6A3F:
        jsr     func_5B58          ; probably points gPointer_12 at row D_0010
        ldx     D_0003
        ldy     D_0004
        lda     D_001A
        sta     D_0009
@L_6A4A:
        lda     $0666,x            ; the code at func_6A20 stores the source address here
        ora     (gPointer_12),y
        and     #$7F
        sta     (gPointer_12),y
        inx
        iny
        dec     D_0009
        bne     @L_6A4A
        stx     D_0003
        inc     D_0010
        dec     D_0018
        bne     @L_6A3F
        rts
@L_6A62:
        sta     func_55A6+$C       ; func_55A6 reads the block from this operand
        sty     func_55A6+$D
        jsr     func_7D9A
        lda     #$0A               ; 10 rows
        sta     D_0018
        jsr     func_5933
        jsr     func_780A
        lda     #$03               ; 3 bytes in each row
        sta     D_001A
        jmp     func_55A6
; Loads entry D_0055 (26 at most) of the 4-byte table D_6AFE while D_0057 is zero, then counts the 16-bit D_005A/D_005B
; down once per call while D_0059 is 1 and D_00E7 is nonzero. At zero func_6AEB runs; before that, D_00E7 = 1 passes
; the entry's address in D_005C/D_005D to func_6EDA, and any other value draws through func_70F5.
func_6A7C:
        lda     D_0057
        bne     @L_6AA7
        lda     D_0055
        cmp     #$1A               ; the table's last entry
        bcc     @L_6A88
        lda     #$1A
@L_6A88:
        asl     a                  ; 4 bytes in each entry
        asl     a
        tax
        lda     D_6AFE,x
        sta     D_005C
        lda     D_6AFE+1,x
        sta     D_005D
        lda     D_6AFE+2,x
        sta     D_005A
        lda     D_6AFE+3,x
        sta     D_005B
        lda     #$60
        sta     D_0057
        lda     #$01
        sta     D_00E7
@L_6AA7:
        lda     D_0059
        cmp     #$01
        bne     func_6AFA
        lda     D_00E7
        beq     func_6AFA
        lda     D_005A
        bne     @L_6AB7
        dec     D_005B
@L_6AB7:
        dec     D_005A
        clc
        lda     D_005A
        adc     D_005B
        bne     @L_6AC2
        bcc     func_6AEB          ; both bytes are zero: the count is over
@L_6AC2:
        lda     D_00E7
        cmp     #$01
        beq     @L_6AE4
        lda     #$91
        sta     D_000E
        lda     #$00
        sta     D_000F
        sta     D_0005
        sta     D_0007
        lda     #$68
        sta     D_0011
        jsr     func_6D1E
        tax
        lda     D_6CD4,x
        sta     D_0006
        jmp     func_70F5
@L_6AE4:
        lda     D_005C
        ldy     D_005D
        jmp     func_6EDA
func_6AEB:
        lda     #$10
        sta     D_0004
        lda     #$66
        sta     D_0010
        lda     #$00
        sta     D_00E7
        jsr     func_6978
func_6AFA:
        rts
func_6AFB:
        jmp     func_6AEB
