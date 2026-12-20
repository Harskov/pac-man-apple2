func_8A7D:
        lda     #$87
        sta     D_000C
        lda     #$93
        sta     D_000E
        lda     #$4D
        sta     D_0010
        jsr     func_5CF0
        lda     #$87
        sta     D_000C
        lda     #$93
        sta     D_000E
        lda     #$4E
        sta     D_0010
        jsr     func_5CF0
        rts
; Moves D_0070 two steps in the direction that bit 0 of D_0072 gives, copies it to D_000C and D_0071 to D_0010,
; then jumps to func_88A2. When D_0070 reaches $DD going up it restarts at $3D, and at $3B going down at $DB;
; either restart copies D_0074 to D_0073 and sets D_0074 and D_007B anew.
func_8A9C:
        jsr     func_7D8D
        jsr     func_699E
        lda     D_0070
        cmp     #$60
        bcc     @L_8AE0
        lda     D_0072
        ror     a               ; bit 0 into the carry: clear for adc, set for sbc, so no clc or sec follows
        bcc     @L_8ABC
        lda     D_0070
        sbc     #$02
        sta     D_0070
        sta     D_000C
@L_8AB5:
        lda     D_0071
        sta     D_0010
        jmp     func_88A2
@L_8ABC:
        lda     D_0070
        adc     #$02
        sta     D_0070
        sta     D_000C
        cmp     #$DD
        bne     @L_8AB5
        lda     D_0074
        sta     D_0073
        lda     #$1D
        sta     D_0074
        lda     #$3D
        sta     D_0070
        sta     D_000C
        lda     #$00
        sta     D_007B
        lda     #$00
        sta     D_007D
        beq     @L_8AB5
@L_8AE0:
        lda     D_0072
        ror     a
        bcs     @L_8AEF
        lda     D_0070
        adc     #$02
        sta     D_0070
        sta     D_000C
        bne     @L_8AB5
@L_8AEF:
        lda     D_0070
        sbc     #$02
        sta     D_0070
        sta     D_000C
        cmp     #$3B
        bne     @L_8AB5
        lda     D_0074
        sta     D_0073
        lda     #$1A
        sta     D_0074
        lda     #$DB
        sta     D_0070
        sta     D_000C
        lda     #$1C
        sta     D_007B
        lda     #$00
        sta     D_007D
        beq     @L_8AB5
; points gPointer_16 at row D_007C of column D_007B in the maze table at D_61CA+$70, 32 bytes a column
func_8B13:
        lda     #>(D_61CA+$70)
        sta     gPointerHi_17
        lda     D_007B
        asl     a
        asl     a
        asl     a
        asl     a
        bcc     @L_8B23
        inc     gPointerHi_17           ; bit 4 of the column is worth two pages
        inc     gPointerHi_17
@L_8B23:
        asl     a
        bcc     @L_8B28
        inc     gPointerHi_17           ; bit 3 is worth one
@L_8B28:
        clc
        adc     D_007C
        adc     #<(D_61CA+$70)
        bcc     @L_8B31
        inc     gPointerHi_17
@L_8B31:
        sta     gPointer_16
        rts
func_8B34:
        lda     D_0060
        cmp     D_0070
        bne     @L_8B6F
        sec
        lda     D_0061
        sbc     D_0071
@L_8B3F:
        bcs     @L_8B45
        eor     #$FF
        adc     #$01
@L_8B45:
        cmp     #$0A
        bcs     @L_8B7D
        tax
        lda     D_0055
        cmp     #$05
        bcc     @L_8B67
        lda     D_0072
        and     #$02
        beq     @L_8B5A
        lda     D_0061
        bne     @L_8B5C
@L_8B5A:
        lda     D_0060
@L_8B5C:
        and     #$02
        bne     @L_8B67
        clc
        lda     D_0059
        adc     #$01
        sta     D_0059
@L_8B67:
        txa
        cmp     #$06
        bcs     @L_8B7D
        jmp     @L_8B7E
@L_8B6F:
        lda     D_0061
        cmp     D_0071
        bne     @L_8B7D
        sec
        lda     D_0060
        sbc     D_0070
        jmp     @L_8B3F
@L_8B7D:
        rts
@L_8B7E:
        lda     D_0067
        jmp     func_8B9D
func_8B83:
        beq     @L_8B8A
        dec     D_0067
        beq     func_8B9D
        rts
@L_8B8A:
        lda     D_001F
        ldx     D_0078
        bne     @L_8B92
        and     #$3F
@L_8B92:
        cmp     #$00
        bne     func_8B9D
        lda     #$04
        sta     D_0067
        sta     D_0066
        rts
func_8B9D:
        lda     D_0078
        beq     @L_8BDD
        jsr     func_7DB8
        jsr     func_6D1E
        asl     a
        tax
        lda     D_00E1
        adc     D_6DEE+$2B,x
        sta     D_00E1
        lda     D_00E2
        adc     D_6DEE+$2C,x
        sta     D_00E2
        lda     #$01
        sta     D_0079
        lda     #$00
        sta     D_0078
        ldx     D_00E8
        bne     @L_8BDC
        clc
        sed
        lda     D_0068
        adc     D_0053
        sta     D_0053
        lda     D_0054
        adc     #$00
        sta     D_0054
        clc
        lda     D_0068
        adc     D_0068
        sta     D_0068
        cld
        jsr     func_7091
@L_8BDC:
        rts
@L_8BDD:
        jsr     func_8712
        jsr     func_58FA
        ldy     #$03
@L_8BE5:
        ldx     #$FA
        jsr     func_6CE8
        dey
        bne     @L_8BE5
        lda     #$04
        sta     D_00E0
@L_8BF1:
        jsr     func_86FC
        jsr     func_7D8D
        jsr     func_699E
        dec     D_00E0
        bne     @L_8BF1
        jsr     func_7D80
        jsr     func_699E
        jsr     func_7EC0
        lda     D_00E8
        beq     @L_8C0E
        jmp     ResetHandler
@L_8C0E:
        dec     D_0058
        lda     D_0058
        and     #$7F
        bne     @L_8C1A
        lda     #$00
        sta     D_0058
@L_8C1A:
        jsr     func_5394
        jsr     func_53BE
        lda     D_0050
        sta     D_000B
        jmp     @L_8C2E
@L_8C27:
        jsr     func_53CF
        lda     D_0058
        bne     @L_8C4A
@L_8C2E:
        inc     D_0050
        lda     D_0051
        cmp     D_0050
        bcs     @L_8C3A
        lda     #$01
        sta     D_0050
@L_8C3A:
        lda     D_0050
        cmp     D_000B
        bne     @L_8C27
        jsr     func_53CF
        lda     D_0058
        bne     @L_8C4A
        jmp     func_6EC3
@L_8C4A:
        jsr     func_5360
        jmp     func_5306
; Stores a value, then $FF, in the two bytes after offset D_0077 of the record at gPointer_75.
; With D_0079 set the value comes from the table at D_9E74+$4EC. Otherwise, when bit 7 of the
; first byte is set, a routine picked from the table at D_8DBE computes it.
func_8C50:
        lda     D_0079
        beq     @L_8C64
        ldy     D_0077
        ldx     D_0073
        lda     D_9E74+$4EC,x
        iny
        sta     (gPointer_75),y
        iny
        lda     #$FF
        sta     (gPointer_75),y
        rts
@L_8C64:
        ldy     D_0077
        iny
        lda     (gPointer_75),y
        bmi     @L_8C6C
        rts
@L_8C6C:
        lda     D_0073
        asl     a
        asl     a
        adc     D_00E0
        sec
        sbc     #$01
        tax
        lda     D_8CB4+$A,x
        asl     a
        tax
        lda     D_8DBE,x
        sta     @L_8CA6+1
        lda     D_8DBE+1,x
        sta     @L_8CA6+2
        lda     D_0078
        bne     @L_8C8F
        lda     D_00E9
        beq     @L_8CA0
@L_8C8F:
        lda     D_00E0
        asl     a
        tax
        lda     D_8CB4,x
        tay
        lda     D_8CB4+1,x
        tax
        lda     D_0072
        jmp     @L_8CA6
@L_8CA0:
        lda     D_0072
        ldx     D_0060
        ldy     D_0061
@L_8CA6:
        jsr     $0666    ; the code above stores a routine's address from D_8DBE here
        ldy     D_0077
        iny
        sta     (gPointer_75),y
        iny
        lda     #$FF
        sta     (gPointer_75),y
        rts
