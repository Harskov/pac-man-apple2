; initializes game state, installs ResetHandler in SOFTEVEC, NMIVEC, and IRQADDR
; with its PWREDUP check byte, calls input mode selection, and enters ResetHandler
MainProgramStart:
        lda     #$01
        sta     D_0051
        jsr     func_54D4
        lda     #$00
        sta     D_0000
        sta     D_0001
        sta     D_0002
        sta     D_0058
        lda     #$01
        sta     D_001D
        sta     D_00E8
        lda     #<ResetHandler
        sta     SOFTEVEC
        sta     NMIVEC+1
        sta     IRQADDR
        lda     #>ResetHandler
        sta     SOFTEVEC+1
        sta     NMIVEC+2
        sta     IRQADDR+1
        eor     #$A5            ; Apple II power-up validation byte for SOFTEVEC
        sta     PWREDUP
        lda     #$4C            ; JMP opcode for NMIVEC
        sta     NMIVEC
        jsr     ToChooseKeyboardJoystickMode
        jmp     ResetHandler
