; prints the keyboard/joystick prompt on text page 2, waits for 1 or 2,
; stores 0 (keyboard) or 1 (joystick) in D_00F5, and enters keyboard setup on 1
ChooseKeyboardJoystickMode:
        jsr     func_6F3C
        jsr     func_4868
        lda     #$00
        sta     D_0024
        sta     D_0025
        jsr     func_485C
        ldx     #$00
@L_48B7:
        lda     D_48D9,x
        beq     @L_48C2
        jsr     func_4A6A
        inx
        bne     @L_48B7
@L_48C2:
        jsr     RDKEY
        cmp     #$B1            ; '1' (keyboard)
        beq     @L_48D2
        cmp     #$B2            ; '2' (joystick)
        bne     @L_48C2
        lda     #$01
        sta     D_00F5
        rts
@L_48D2:
        lda     #$00
        sta     D_00F5
        jmp     NormalOrCustomizedKeyboard
