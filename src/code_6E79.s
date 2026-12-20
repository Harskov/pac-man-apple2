func_6E79:
        ldy     #$0E
@L_6E7B:
        lda     D_8A44,y
        sta     D_0800,y
        dey
        bpl     @L_6E7B
        ldy     #$00
        ldx     #$01
@L_6E88:
        lda     #$00
        sta     D_0A00,y
        sta     D_0900,x
        sta     D_0B00,x
        inx
        iny
        lda     #$01
        sta     D_0A00,y
        sta     D_0900,x
        sta     D_0B00,x
        inx
        iny
        bne     @L_6E88
        rts
func_6EA5:
        lda     D_00E0
        asl     a
        tax
        lda     D_8A3A,x
        sta     @L_6EB7+1
        lda     D_8A3A+1,x
        sta     @L_6EB7+2
        ldx     #$00
@L_6EB7:
        lda     $0666,x    ; the address from D_8A3A, stored above
        sta     (gPointer_75),y
        iny
        inx
        cpx     #$10
        bne     @L_6EB7
        rts
func_6EC3:
        jsr     func_6AFB
        jsr     func_80E3
        lda     #$01
        sta     D_00E8
        ldy     #$30
@L_6ECF:
        ldx     #$64
        jsr     func_6CE8
        dey
        bne     @L_6ECF
        jmp     ResetHandler
func_6EDA:
        ldx     #$66
        stx     D_0010
        ldx     #$13
        stx     D_0004
; ORs 12 rows of 3 bytes from a table into the bytes gPointer_12 points to, clearing bit 7 first;
; A and Y hold the table's low and high address, which the code writes into the ora operand
func_6EE2:
        sta     @L_6EFF+1
        sty     @L_6EFF+2
        lda     #$0C
        sta     D_0018
        lda     #$00
        sta     D_0003
@L_6EF0:
        jsr     func_5B58
        ldx     D_0003
        ldy     D_0004
        lda     #$03
        sta     D_0009
@L_6EFB:
        lda     (gPointer_12),y
        and     #$7F
@L_6EFF:
        ora     $0666,x    ; the game changes this operand while it runs
        sta     (gPointer_12),y
        inx
        iny
        dec     D_0009
        bne     @L_6EFB
        stx     D_0003
        inc     D_0010
        dec     D_0018
        bne     @L_6EF0
        rts
func_6F13:
        lda     D_0055
        cmp     #$1A
        bcc     @L_6F1B
        lda     #$1A
@L_6F1B:
        asl     a
        asl     a
        tax
        lda     #$B0
        sta     D_0010
        lda     #$21
        sta     D_0004
        lda     D_6AFE,x
        ldy     D_6AFE+1,x
        jmp     func_6EE2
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
; fills hi-res page 1 ($2000-$3FFF) with $80: every pixel off, palette bit set
func_6F46:
        lda     #$20
        sta     gPointerHi_17
        ldy     #$00
        sty     gPointer_16
@L_6F4E:
        lda     #$80
@L_6F50:
        sta     (gPointer_16),y
        iny
        bne     @L_6F50
        inc     gPointerHi_17
        lda     gPointerHi_17
        cmp     #$40
        bne     @L_6F4E
        rts
func_6F5E:
        jsr     func_6F77
        bcs     @L_6F65
        sta     D_0063
@L_6F65:
        lda     D_00F5
        bne     @L_6F6F
        jsr     func_6FD0
        jmp     @L_6F72
@L_6F6F:
        jsr     func_7041
@L_6F72:
        bcs     @L_6F76
        sta     D_0063
@L_6F76:
        rts
; reads a waiting key: returns its direction (0 down, 1 up, 2 right, 3 left) with the carry clear,
; else the carry set; Ctrl-S and Esc act here, and Space jumps to ToHowManyPlayers while D_00E8 is set
func_6F77:
        lda     KBD
        bpl     @L_6FCE
        sta     KBDSTRB
        cmp     #$93            ; Ctrl-S: switch the tone routines between SPKR and TAPEOUT
        bne     @L_6F96
        lda     func_7BAC+$A
        eor     #$10
        sta     func_7BAC+$A
        lda     func_7CF7+$10
        eor     #$10
        sta     func_7CF7+$10
        jmp     @L_6FCE
@L_6F96:
        cmp     #$9B            ; Esc: wait for the next key
        bne     @L_6FA2
@L_6F9A:
        lda     KBD
        bpl     @L_6F9A
        sta     KBDSTRB
@L_6FA2:
        ldx     D_00E8
        beq     @L_6FB1
        cmp     #$A0
        beq     @L_6FAE
        cmp     #$A0
        bne     @L_6FCE
@L_6FAE:
        jmp     ToHowManyPlayers
@L_6FB1:
        cmp     #$C1    ; 'A', the up key until NormalOrCustomizedKeyboard stores another
        beq     @L_6FCA
        cmp     #$95    ; right arrow, the right key
        beq     @L_6FC7
        cmp     #$88    ; left arrow, the left key
        beq     @L_6FC4
        cmp     #$DA    ; 'Z', the down key
        bne     @L_6FCE
        lda     #$00
        .byte   $2C    ; a BIT opcode: its operand is the next instruction, which this skips
@L_6FC4:
        lda     #$03
        .byte   $2C    ; a BIT opcode: its operand is the next instruction, which this skips
@L_6FC7:
        lda     #$02
        .byte   $2C    ; a BIT opcode: its operand is the next instruction, which this skips
@L_6FCA:
        lda     #$01
        clc
        rts
@L_6FCE:
        sec
        rts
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
