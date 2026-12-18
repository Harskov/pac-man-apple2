func_8E1E:
        cmp     #$01
        beq     @L_8E25
        lda     #$00
        rts
@L_8E25:
        lda     #$02
        rts
func_8E28:
        cmp     #$01
        beq     @L_8E2F
        lda     #$00
        rts
@L_8E2F:
        lda     #$03
        rts
func_8E32:
        cmp     #$00
        beq     @L_8E39
        lda     #$01
        rts
@L_8E39:
        lda     #$02
        rts
func_8E3C:
        cmp     #$00
        beq     @L_8E43
        lda     #$01
        rts
@L_8E43:
        lda     #$03
        rts
func_8E46:
        cmp     #$01
        beq     @L_8E62
        cpy     #$22
        bcs     @L_8E5F
        cmp     #$02
        beq     @L_8E59
        cpx     D_0070
        bcs     @L_8E5F
@L_8E56:
        lda     #$03
        rts
@L_8E59:
        cpx     D_0070
        beq     @L_8E5F
        bcs     @L_8E68
@L_8E5F:
        lda     #$00
        rts
@L_8E62:
        cpx     D_0070
        beq     @L_8E56
        bcc     @L_8E56
@L_8E68:
        lda     #$02
        rts
func_8E6B:
        cmp     #$01
        beq     @L_8E89
        cpy     #$22
        bcs     @L_8E86
        cmp     #$03
        beq     @L_8E80
        cpx     D_0070
        beq     @L_8E86
        bcc     @L_8E86
@L_8E7D:
        lda     #$02
        rts
@L_8E80:
        cpx     D_0070
        beq     @L_8E86
        bcc     @L_8E8D
@L_8E86:
        lda     #$00
        rts
@L_8E89:
        cpx     D_0070
        bcs     @L_8E7D
@L_8E8D:
        lda     #$03
        rts
func_8E90:
        cmp     #$03
        beq     @L_8EAC
        cpx     #$5F
        bcs     @L_8EA2
        cmp     #$01
        beq     @L_8EA5
        cpy     D_0071
        beq     @L_8EA2
        bcs     @L_8EB0
@L_8EA2:
        lda     #$02
        rts
@L_8EA5:
        cpy     D_0071
        bcs     @L_8EA2
@L_8EA9:
        lda     #$01
        rts
@L_8EAC:
        cpy     D_0071
        bcc     @L_8EA9
@L_8EB0:
        lda     #$00
        rts
func_8EB3:
        cmp     #$02
        beq     @L_8ECF
        cpx     #$BB
        bcc     @L_8EC5
        cmp     #$01
        beq     @L_8EC8
        cpy     D_0071
        beq     @L_8EC5
        bcs     @L_8ED3
@L_8EC5:
        lda     #$03
        rts
@L_8EC8:
        cpy     D_0071
        bcs     @L_8EC5
@L_8ECC:
        lda     #$01
        rts
@L_8ECF:
        cpy     D_0071
        bcc     @L_8ECC
@L_8ED3:
        lda     #$00
        rts
func_8ED6:
        cmp     #$01
        beq     @L_8EEF
        cpy     #$58
        bcs     @L_8F15
        cmp     #$02
        beq     @L_8EF8
        cmp     #$03
        beq     @L_8F0B
        cpx     D_0070
        beq     @L_8F15
        bcs     @L_8F02
@L_8EEC:
        lda     #$03
        rts
@L_8EEF:
        cpx     D_0070
        bcc     @L_8EEC
        bne     @L_8F02
@L_8EF5:
        lda     #$01
        rts
@L_8EF8:
        cpx     D_0070
        bcc     @L_8F05
        beq     @L_8F05
        cpy     D_0071
        bcc     @L_8EF5
@L_8F02:
        lda     #$02
        rts
@L_8F05:
        cpy     D_0071
        bcc     @L_8EF5
        bcs     @L_8F15
@L_8F0B:
        cpx     D_0070
        bcc     @L_8F18
        cpy     D_0071
        bcc     @L_8EF5
        beq     @L_8EF5
@L_8F15:
        lda     #$00
        rts
@L_8F18:
        cpy     D_0071
        beq     @L_8EEC
        bcc     @L_8EF5
        bcs     @L_8F15
func_8F20:
        cmp     #$01
        beq     @L_8F39
        cpy     #$58
        bcs     @L_8F61
        cmp     #$03
        beq     @L_8F42
        cmp     #$02
        beq     @L_8F55
        cpx     D_0070
        beq     @L_8F61
        bcc     @L_8F3F
@L_8F36:
        lda     #$02
        rts
@L_8F39:
        cpx     D_0070
        beq     @L_8F4C
        bcs     @L_8F36
@L_8F3F:
        lda     #$03
        rts
@L_8F42:
        cpx     D_0070
        bcs     @L_8F4F
        cpy     D_0071
        beq     @L_8F3F
        bcc     @L_8F3F
@L_8F4C:
        lda     #$01
        rts
@L_8F4F:
        cpy     D_0071
        bcc     @L_8F4C
        bcs     @L_8F61
@L_8F55:
        cpx     D_0070
        beq     @L_8F5B
        bcs     @L_8F64
@L_8F5B:
        cpy     D_0071
        bcc     @L_8F4C
        beq     @L_8F4C
@L_8F61:
        lda     #$00
        rts
@L_8F64:
        cpy     D_0071
        beq     @L_8F36
        bcc     @L_8F4C
        bcs     @L_8F61
func_8F6C:
        cmp     #$01
        beq     @L_8F8A
        cmp     #$02
        beq     @L_8F81
        cpx     #$60
        bcc     @L_8F92
        cpy     D_0071
        bcc     @L_8F92
        beq     @L_8F92
@L_8F7E:
        lda     #$00
        rts
@L_8F81:
        cpy     D_0071
        beq     @L_8F87
        bcs     @L_8F7E
@L_8F87:
        lda     #$02
        rts
@L_8F8A:
        cpy     #$37
        bcs     @L_8F92
        cpx     D_0070
        bcs     @L_8F87
@L_8F92:
        lda     #$03
        rts
func_8F95:
        cmp     #$01
        beq     @L_8FB3
        cmp     #$03
        beq     @L_8FAA
        cpx     #$B9
        bcs     @L_8FBB
        cpy     D_0071
        bcc     @L_8FBB
        beq     @L_8FBB
@L_8FA7:
        lda     #$00
        rts
@L_8FAA:
        cpy     D_0071
        beq     @L_8FB0
        bcs     @L_8FA7
@L_8FB0:
        lda     #$03
        rts
@L_8FB3:
        cpy     #$37
        bcs     @L_8FBB
        cpx     D_0070
        bcc     @L_8FB0
@L_8FBB:
        lda     #$02
        rts
func_8FBE:
        cmp     #$00
        beq     @L_8FE5
        cmp     #$02
        beq     @L_8FD8
        cpx     #$85
        bcc     @L_8FCD
@L_8FCA:
        lda     #$03
        rts
@L_8FCD:
        cpx     #$61
        bcc     @L_8FCA
        cpy     D_0071
        bcs     @L_8FCA
@L_8FD5:
        lda     #$01
        rts
@L_8FD8:
        cpx     #$85
        bcc     @L_8FDF
@L_8FDC:
        lda     #$02
        rts
@L_8FDF:
        cpy     #$37
        bcc     @L_8FD5
        bcs     @L_8FDC
@L_8FE5:
        cpx     D_0070
        bcc     @L_8FCA
        beq     @L_8FCA
        bcs     @L_8FDC
func_8FED:
        cmp     #$00
        beq     @L_9014
        cmp     #$03
        beq     @L_9007
        cpx     #$93
        bcs     @L_8FFC
@L_8FF9:
        lda     #$02
        rts
@L_8FFC:
        cpx     #$B9
        bcs     @L_8FF9
        cpy     D_0071
        bcs     @L_8FF9
@L_9004:
        lda     #$01
        rts
@L_9007:
        cpx     #$93
        bcs     @L_900E
@L_900B:
        lda     #$03
        rts
@L_900E:
        cpy     #$37
        bcc     @L_9004
        bcs     @L_900B
@L_9014:
        cpx     D_0070
        bcs     @L_8FF9
        bcc     @L_900B
func_901A:
        cmp     #$02
        beq     @L_9032
        cmp     #$00
        beq     @L_9029
        cpx     D_0070
        bcc     @L_902F
@L_9026:
        lda     #$01
        rts
@L_9029:
        cpy     D_0071
        beq     @L_902F
        bcs     @L_9038
@L_902F:
        lda     #$03
        rts
@L_9032:
        cpy     D_0071
        bcc     @L_9026
        beq     @L_9026
@L_9038:
        lda     #$00
        rts
func_903B:
        cmp     #$03
        beq     @L_9055
        cmp     #$00
        beq     @L_904C
        cpx     D_0070
        beq     @L_9049
        bcs     @L_9052
@L_9049:
        lda     #$01
        rts
@L_904C:
        cpy     D_0071
        beq     @L_9052
        bcs     @L_905B
@L_9052:
        lda     #$02
        rts
@L_9055:
        cpy     D_0071
        bcc     @L_9049
        beq     @L_9049
@L_905B:
        lda     #$00
        rts
; D_8DBE lists $905E and $905F as two entries: this one runs a NOP, then func_905F
func_905E:
        nop
func_905F:
        cmp     #$00
        beq     @L_906D
        cmp     #$02
        beq     @L_906A
@L_9067:
        lda     #$03
        rts
@L_906A:
        lda     #$02
        rts
@L_906D:
        cpx     D_0070
        bcc     @L_9067
        bcs     @L_906A
func_9073:
        cmp     #$02
        beq     @L_90A3
        lda     D_0069
        beq     @L_907E
        lda     #$03
        rts
@L_907E:
        lda     D_0072
        cmp     #$03
        beq     @L_90B1
        cmp     #$01
        beq     @L_9098
        cpy     D_0071
        beq     @L_908E
        bcs     @L_9091
@L_908E:
        lda     #$02
        rts
@L_9091:
        cpy     #$6C
        bcc     @L_908E
@L_9095:
        lda     #$00
        rts
@L_9098:
        cpy     D_0071
        bcs     @L_908E
        cpy     #$46
        bcs     @L_908E
@L_90A0:
        lda     #$01
        rts
@L_90A3:
        cpx     D_0070
        beq     @L_90B1
        cpy     #$46
        bcc     @L_90A0
        cpy     #$6C
        bcs     @L_9095
        bcc     @L_908E
@L_90B1:
        cpy     D_0071
        bcc     @L_90A0
        bcs     @L_9095
func_90B7:
        pha
        cmp     #$02
        bcc     @L_90BE
        eor     #$01
@L_90BE:
        sta     D_0072
        jsr     func_9073
        cmp     #$02
        bcc     @L_90C9
        eor     #$01
@L_90C9:
        tax
        pla
        sta     D_0072
        txa
        rts
func_90CF:
        cmp     #$02
        beq     @L_90E9
        cpx     #$60
        bcc     @L_90E6
        cmp     #$01
        beq     @L_90E2
        cpy     #$36
        bcc     @L_90E6
@L_90DF:
        lda     #$00
        rts
@L_90E2:
        cpy     #$7C
        bcc     @L_90ED
@L_90E6:
        lda     #$03
        rts
@L_90E9:
        cpy     D_0071
        bcs     @L_90DF
@L_90ED:
        lda     #$01
        rts
func_90F0:
        cmp     #$03
        beq     @L_910A
        cpx     #$B9
        bcs     @L_9107
        cmp     #$01
        beq     @L_9103
        cpy     #$36
        bcc     @L_9107
@L_9100:
        lda     #$00
        rts
@L_9103:
        cpy     #$7C
        bcc     @L_910E
@L_9107:
        lda     #$02
        rts
@L_910A:
        cpy     D_0071
        bcs     @L_9100
@L_910E:
        lda     #$01
        rts
func_9111:
        cmp     #$03
        beq     @L_9130
        cmp     #$01
        beq     @L_9129
        cpx     D_0070
        bcs     @L_9120
@L_911D:
        lda     #$00
        rts
@L_9120:
        cpy     D_0071
        beq     @L_9126
        bcs     @L_911D
@L_9126:
        lda     #$02
        rts
@L_9129:
        cpy     D_0071
        beq     @L_9126
@L_912D:
        lda     #$01
        rts
@L_9130:
        cpy     D_0071
        bcc     @L_912D
        bcs     @L_911D
func_9136:
        cmp     #$02
        beq     @L_9157
        cmp     #$01
        beq     @L_9150
        cpx     D_0070
        bcc     @L_9147
        beq     @L_9147
@L_9144:
        lda     #$00
        rts
@L_9147:
        cpy     D_0071
        beq     @L_914D
        bcs     @L_9144
@L_914D:
        lda     #$03
        rts
@L_9150:
        cpy     D_0071
        beq     @L_914D
@L_9154:
        lda     #$01
        rts
@L_9157:
        cpy     D_0071
        bcc     @L_9154
        bcs     @L_9144
func_915D:
        cmp     #$00
        beq     func_91A3
        cpy     #$36
        bcs     func_9168
func_9165:
        lda     #$01
        rts
func_9168:
        cpx     D_0070
        beq     func_9165
        cmp     #$01
        beq     func_919D
        cmp     #$02
        beq     func_917E
        cpx     D_0070
        bcc     func_917B
func_9178:
        lda     #$00
        rts
func_917B:
        lda     #$03
        rts
func_917E:
        cpx     D_0070
        beq     func_9178
        bcc     func_9178
        cpx     #$8D
        bcc     func_918B
func_9188:
        lda     #$02
        rts
func_918B:
        cpy     D_0071
        beq     func_9188
        bcs     @L_9197
        cpy     #$5A
        bcc     func_9165
        bcs     func_9188
@L_9197:
        cpy     #$8F
        bcs     func_9178
        bcc     func_9188
func_919D:
        cpx     D_0070
        bcc     func_917B
        bcs     func_9188
func_91A3:
        cpy     D_0071
        bcc     func_9188
        bne     @L_91AF
        cpx     D_0070
        bcc     func_917B
        bcs     func_9188
@L_91AF:
        cpx     D_0070
        beq     func_9178
        bcs     @L_91BB
        cpy     #$A1
        bcs     func_9178
        bcc     func_917B
@L_91BB:
        lda     D_0062
        cmp     #$03
        beq     func_9178
        bne     func_9188
func_91C3:
        cmp     #$00
        beq     @L_920B
        cpy     #$36
        bcs     @L_91CE
@L_91CB:
        lda     #$01
        rts
@L_91CE:
        cpx     D_0070
        beq     @L_91CB
        cmp     #$01
        beq     @L_9205
        cmp     #$03
        beq     @L_91E6
        cpx     D_0070
        beq     @L_91E0
        bcs     func_917B
@L_91E0:
        lda     #$00
        rts
@L_91E3:
        lda     #$02
        rts
@L_91E6:
        cpx     D_0070
        bcs     @L_91E0
        cpx     #$8D
        beq     @L_91F0
        bcs     @L_91F3
@L_91F0:
        lda     #$03
        rts
@L_91F3:
        cpy     D_0071
        beq     @L_91F0
        bcs     @L_91FF
        cpy     #$5A
        bcc     @L_91CB
        bcs     @L_91F0
@L_91FF:
        cpy     #$8F
        bcs     @L_91E0
        bcc     @L_91F0
@L_9205:
        cpx     D_0070
        bcs     @L_91E3
        bcc     @L_91F0
@L_920B:
        cpy     D_0071
        bcc     @L_91F0
        bne     @L_9217
        cpx     D_0070
        bcs     @L_91E3
        bcc     @L_91F0
@L_9217:
        cpx     D_0070
        beq     @L_91E0
        bcc     @L_9223
        cpy     #$A1
        bcs     @L_91E0
        bcc     @L_91E3
@L_9223:
        lda     D_0062
        cmp     #$02
        beq     @L_91E0
        bne     @L_91F0
func_922B:
        cmp     #$00
        beq     @L_9258
        cmp     #$02
        beq     @L_924D
        cpy     #$36
        bcs     @L_923A
@L_9237:
        lda     #$03
        rts
@L_923A:
        cpy     D_0071
        bcs     @L_9237
        cpx     D_0070
        bcc     @L_9245
@L_9242:
        lda     #$01
        rts
@L_9245:
        lda     D_0062
        cmp     #$02
        beq     @L_9242
        bne     @L_9237
@L_924D:
        cpy     #$36
        bcc     @L_9242
        cpy     D_0071
        bcc     @L_9242
@L_9255:
        lda     #$02
        rts
@L_9258:
        cpy     D_0071
        bcc     @L_9237
        beq     @L_9260
        bcs     @L_9255
@L_9260:
        cpx     D_0070
        bcc     @L_9237
        bcs     @L_9255
func_9266:
        cmp     #$00
        beq     @L_9295
        cmp     #$03
        beq     @L_928A
        cpy     #$36
        bcs     @L_9275
@L_9272:
        lda     #$02
        rts
@L_9275:
        cpy     D_0071
        bcs     @L_9272
        cpx     D_0070
        beq     @L_927F
        bcs     @L_9282
@L_927F:
        lda     #$01
        rts
@L_9282:
        lda     D_0062
        cmp     #$03
        beq     @L_927F
        bne     @L_9272
@L_928A:
        cpy     #$36
        bcc     @L_927F
        cpy     D_0071
        bcc     @L_927F
@L_9292:
        lda     #$03
        rts
@L_9295:
        cpy     D_0071
        bcc     @L_9272
        beq     @L_929D
        bcs     @L_9292
@L_929D:
        cpx     D_0070
        bcs     @L_9272
        bcc     @L_9292
func_92A3:
        cmp     #$03
        beq     @L_92EC
        cmp     #$01
        beq     @L_92CB
        cpy     #$5A
        bcc     @L_92BC
        cpx     D_0070
        beq     @L_92B5
        bcs     @L_92B8
@L_92B5:
        lda     #$00
        rts
@L_92B8:
        cpx     #$83
        bcc     @L_92BF
@L_92BC:
        lda     #$02
        rts
@L_92BF:
        cpy     #$B3
        bcc     @L_92BC
        lda     D_0062
        cmp     #$02
        beq     @L_92BC
        bne     @L_92B5
@L_92CB:
        cpy     #$7D
        bcs     @L_92D2
@L_92CF:
        lda     #$01
        rts
@L_92D2:
        cpx     #$83
        bcs     @L_92BC
        cpx     D_0070
        beq     @L_92CF
        bcc     @L_92CF
        cpy     D_0071
        bcs     @L_92BC
        lda     D_0062
        cmp     #$03
        beq     @L_92CF
        cmp     #$01
        beq     @L_92CF
        bne     @L_92BC
@L_92EC:
        cpy     D_0071
        bcc     @L_92CF
        bcs     @L_92B5
func_92F2:
        cmp     #$02
        beq     @L_9337
        cmp     #$01
        beq     @L_9318
        cpy     #$5A
        bcc     @L_9309
        cpx     D_0070
        bcc     @L_9305
@L_9302:
        lda     #$00
        rts
@L_9305:
        cpx     #$96
        bcs     @L_930C
@L_9309:
        lda     #$03
        rts
@L_930C:
        cpy     #$B3
        bcc     @L_9309
        lda     D_0062
        cmp     #$03
        beq     @L_9309
        bne     @L_9302
@L_9318:
        cpy     #$7D
        bcs     @L_931F
@L_931C:
        lda     #$01
        rts
@L_931F:
        cpx     #$96
        bcc     @L_9309
        cpx     D_0070
        bcs     @L_931C
        cpy     D_0071
        bcs     @L_9309
        lda     D_0062
        cmp     #$02
        beq     @L_931C
        cmp     #$01
        beq     @L_931C
        bne     @L_9309
@L_9337:
        cpy     D_0071
        bcc     @L_931C
        bcs     @L_9302
func_933D:
        cmp     #$01
        beq     @L_9364
        cmp     #$02
        beq     @L_9355
        cpx     D_0070
        bcc     @L_9352
        cpy     D_0071
        bcc     @L_9352
        beq     @L_9352
@L_934F:
        lda     #$00
        rts
@L_9352:
        lda     #$03
        rts
@L_9355:
        cpy     D_0071
        beq     @L_935B
        bcs     @L_935E
@L_935B:
        lda     #$02
        rts
@L_935E:
        cpx     #$84
        bcc     @L_934F
        bcs     @L_935B
@L_9364:
        cpx     D_0070
        bcc     @L_9352
        bcs     @L_935B
func_936A:
        cmp     #$01
        beq     @L_9393
        cmp     #$03
        beq     @L_9384
        cpx     D_0070
        beq     @L_9378
        bcs     @L_9381
@L_9378:
        cpy     D_0071
        bcc     @L_9381
        beq     @L_9381
@L_937E:
        lda     #$00
        rts
@L_9381:
        lda     #$02
        rts
@L_9384:
        cpy     D_0071
        beq     @L_938A
        bcs     @L_938D
@L_938A:
        lda     #$03
        rts
@L_938D:
        cpx     #$94
        bcs     @L_937E
        bcc     @L_938A
@L_9393:
        cpx     D_0070
        bcs     @L_9381
        bcc     @L_938A
func_9399:
        cmp     #$00
        beq     @L_93CA
        cmp     #$02
        beq     @L_93B1
        cpy     #$7D
        bcc     @L_93AE
        cpx     D_0070
        beq     @L_93AB
        bcs     @L_93AE
@L_93AB:
        lda     #$03
        rts
@L_93AE:
        lda     #$01
        rts
@L_93B1:
        cpy     #$B3
        bcs     @L_93BF
        cpy     #$6B
        beq     @L_93C2
        cpx     D_0070
        bcc     @L_93AE
        beq     @L_93AE
@L_93BF:
        lda     #$02
        rts
@L_93C2:
        lda     D_0062
        cmp     #$02
        beq     @L_93BF
        bne     @L_93AE
@L_93CA:
        cpy     #$B3
        bcc     @L_93D6
        lda     D_0062
        cmp     #$02
        beq     @L_93BF
        bne     @L_93AB
@L_93D6:
        cpx     D_0070
        bcc     @L_93AB
        beq     @L_93AB
        bcs     @L_93BF
func_93DE:
        cmp     #$00
        beq     @L_940B
        cmp     #$03
        beq     @L_93F4
        cpy     #$7D
        bcc     @L_93F1
        cpx     D_0070
        bcc     @L_93F1
@L_93EE:
        lda     #$02
        rts
@L_93F1:
        lda     #$01
        rts
@L_93F4:
        cpy     #$B3
        bcs     @L_9400
        cpy     #$6B
        beq     @L_9403
        cpx     D_0070
        bcs     @L_93F1
@L_9400:
        lda     #$03
        rts
@L_9403:
        lda     D_0062
        cmp     #$03
        beq     @L_9400
        bne     @L_93F1
@L_940B:
        cpy     #$B3
        bcc     @L_9417
        lda     D_0062
        cmp     #$03
        beq     @L_9400
        bne     @L_93EE
@L_9417:
        cpx     D_0070
        bcs     @L_93EE
        bcc     @L_9400
func_941D:
        cmp     #$00
        beq     @L_943E
        cmp     #$02
        beq     @L_942C
        cpy     D_0071
        bcc     @L_9438
@L_9429:
        lda     #$03
        rts
@L_942C:
        cpy     #$7D
        bcc     @L_943B
        cpy     D_0071
        bcs     @L_943B
        cpx     #$5F
        bcs     @L_943B
@L_9438:
        lda     #$01
        rts
@L_943B:
        lda     #$02
        rts
@L_943E:
        cpy     #$B3
        bne     @L_944E
        lda     D_0062
        cmp     #$02
        bne     @L_9429
        cpx     D_0070
        bcc     @L_9429
        bcs     @L_943B
@L_944E:
        cpx     D_0070
        bcs     @L_943B
        cpy     D_0071
        bcs     @L_9429
        bcc     @L_943B
func_9458:
        cmp     #$00
        beq     @L_9479
        cmp     #$03
        beq     @L_9467
        cpy     D_0071
        bcc     @L_9473
@L_9464:
        lda     #$02
        rts
@L_9467:
        cpy     #$7D
        bcc     @L_9476
        cpy     D_0071
        bcs     @L_9476
        cpx     #$BA
        bcc     @L_9476
@L_9473:
        lda     #$01
        rts
@L_9476:
        lda     #$03
        rts
@L_9479:
        cpy     #$B3
        bne     @L_9489
        lda     D_0062
        cmp     #$03
        bne     @L_9464
        cpx     D_0070
        bcc     @L_9476
        bcs     @L_9464
@L_9489:
        cpx     D_0070
        bcc     @L_9476
        cpy     D_0071
        bcs     @L_9464
        bcc     @L_9476
func_9493:
        cmp     #$00
        beq     @L_94BC
        cmp     #$02
        beq     @L_94AF
        cpy     #$B3
        beq     @L_94A9
        cpx     #$5F
        bcs     @L_94AC
        lda     D_0062
        cmp     #$00
        bne     @L_94AC
@L_94A9:
        lda     #$03
        rts
@L_94AC:
        lda     #$01
        rts
@L_94AF:
        cpy     #$B3
        beq     @L_94B9
        cpx     D_0070
        bcc     @L_94AC
        beq     @L_94AC
@L_94B9:
        lda     #$02
        rts
@L_94BC:
        cpy     #$7D
        bcc     @L_94B9
        cpx     D_0070
        bcc     @L_94A9
        bcs     @L_94B9
func_94C6:
        cmp     #$00
        beq     @L_94ED
        cmp     #$03
        beq     @L_94E2
        cpy     #$B3
        beq     @L_94DC
        cpx     #$BA
        bcc     @L_94DF
        lda     D_0062
        cmp     #$00
        bne     @L_94DF
@L_94DC:
        lda     #$02
        rts
@L_94DF:
        lda     #$01
        rts
@L_94E2:
        cpy     #$B3
        beq     @L_94EA
        cpx     D_0070
        bcs     @L_94DF
@L_94EA:
        lda     #$03
        rts
@L_94ED:
        cpy     #$7D
        bcc     @L_94EA
        cpx     D_0070
        bcs     @L_94DC
        bcc     @L_94EA
func_94F7:
        pha
        txa
        sec
        sbc     D_0070
        bcs     @L_9500
        eor     #$FF
@L_9500:
        cmp     #$20
        bcs     @L_951B
        tya
        sec
        sbc     D_0071
        bcs     @L_950C
        eor     #$FF
@L_950C:
        cmp     #$20
        bcs     @L_951B
        pla
        cmp     #$02
        beq     @L_9518
        lda     #$03
        rts
@L_9518:
        lda     #$01
        rts
@L_951B:
        pla
        jmp     func_8F20
func_951F:
        cmp     #$00
        beq     @L_9544
        cmp     #$03
        beq     @L_9539
        cpx     #$93
        bcs     @L_952E
@L_952B:
        lda     #$01
        rts
@L_952E:
        cpx     #$B9
        bcs     @L_952B
        cpy     D_0071
        bcs     @L_952B
@L_9536:
        lda     #$02
        rts
@L_9539:
        cpx     #$93
        bcc     @L_952B
        cpx     #$37
        bcc     @L_952B
@L_9541:
        lda     #$03
        rts
@L_9544:
        cpx     D_0070
        bcs     @L_9541
        bcc     @L_9536
func_954A:
        cmp     #$03
        beq     @L_9564
        cmp     #$00
        beq     @L_955B
        cpx     D_0070
        beq     @L_9558
        bcs     @L_9568
@L_9558:
        lda     #$02
        rts
@L_955B:
        cpy     D_0071
        beq     @L_9561
        bcs     @L_9558
@L_9561:
        lda     #$00
        rts
@L_9564:
        cpy     D_0071
        bcs     @L_9561
@L_9568:
        lda     #$00
        rts
func_956B:
        cmp     #$03
        beq     @L_958A
        cmp     #$01
        beq     @L_9583
        cpx     D_0070
        bcs     @L_957A
@L_9577:
        lda     #$02
        rts
@L_957A:
        cpy     D_0071
        beq     @L_9580
        bcs     @L_9577
@L_9580:
        lda     #$00
        rts
@L_9583:
        cpy     D_0071
        bne     @L_9577
@L_9587:
        lda     #$01
        rts
@L_958A:
        cpy     D_0071
        bcc     @L_9580
        bcs     @L_9587
func_9590:
        cmp     #$00
        beq     @L_95CA
        cpy     #$36
        bcs     @L_959B
@L_9598:
        lda     #$01
        rts
@L_959B:
        cmp     #$01
        beq     @L_95C4
        cmp     #$02
        beq     @L_95AD
        cpx     D_0070
        bcc     @L_95AA
@L_95A7:
        lda     #$00
        rts
@L_95AA:
        lda     #$03
        rts
@L_95AD:
        cpx     D_0070
        beq     @L_9598
        bcc     @L_9598
        cpx     #$8D
        bcs     @L_9598
        cpy     D_0071
        bcs     @L_9598
        cpy     #$5A
        bcc     @L_95A7
        bcs     @L_9598
@L_95C1:
        lda     #$02
        rts
@L_95C4:
        cpx     D_0070
        bcc     @L_95AA
        bcs     @L_95C1
@L_95CA:
        cpy     D_0071
        bcc     @L_95C1
        bne     @L_95D6
        cpx     D_0070
        bcc     @L_95AA
        bcs     @L_95C1
@L_95D6:
        cpx     D_0070
        beq     @L_95A7
        bcs     @L_95E2
        cpy     #$A1
        bcs     @L_95A7
        bcc     @L_95AA
@L_95E2:
        lda     D_0062
        cmp     #$03
        beq     @L_95A7
        bne     @L_95C1
func_95EA:
        cmp     #$00
        beq     @L_9619
        cmp     #$03
        beq     @L_960E
        cpy     #$36
        bcs     @L_95F9
@L_95F6:
        lda     #$01
        rts
@L_95F9:
        cpy     D_0071
        bcs     @L_95F6
        cpx     D_0070
        beq     @L_9603
        bcs     @L_9606
@L_9603:
        lda     #$02
        rts
@L_9606:
        lda     D_0062
        cmp     #$03
        beq     @L_9603
        bne     @L_95F6
@L_960E:
        cpy     #$36
        bcc     @L_9616
        cpy     D_0071
        bcs     @L_95F6
@L_9616:
        lda     #$03
        rts
@L_9619:
        cpy     D_0071
        bcc     @L_9616
        beq     @L_9621
        bcs     @L_9603
@L_9621:
        cpx     D_0070
        bcs     @L_9616
        bcc     @L_9603
func_9627:
        cmp     #$00
        beq     @L_9658
        cmp     #$02
        beq     @L_963F
        cpy     #$7D
        bcc     @L_9639
        cpx     D_0070
        beq     @L_963C
        bcc     @L_963C
@L_9639:
        lda     #$03
        rts
@L_963C:
        lda     #$01
        rts
@L_963F:
        cpy     #$B3
        bcs     @L_963C
        cpy     #$6B
        beq     @L_9650
        cpx     D_0070
        beq     @L_964D
        bcs     @L_963C
@L_964D:
        lda     #$02
        rts
@L_9650:
        lda     D_0062
        cmp     #$02
        beq     @L_963C
        bne     @L_964D
@L_9658:
        cpy     #$B3
        bcc     @L_9664
        lda     D_0062
        cmp     #$02
        beq     @L_9639
        bne     @L_964D
@L_9664:
        cpx     D_0070
        bcc     @L_964D
        beq     @L_964D
        bcs     @L_9639
func_966C:
        cmp     #$00
        beq     @L_9693
        cmp     #$03
        beq     @L_9688
        cpy     #$B3
        beq     @L_9682
        cpx     #$BA
        bcc     @L_9685
        lda     D_0062
        cmp     #$00
        bne     @L_9685
@L_9682:
        lda     #$01
        rts
@L_9685:
        lda     #$02
        rts
@L_9688:
        cpy     #$B3
        beq     @L_9682
        cpx     D_0070
        bcc     @L_9682
@L_9690:
        lda     #$03
        rts
@L_9693:
        cpy     #$7D
        bcc     @L_9682
        cpx     D_0070
        bcs     @L_9690
        bcc     @L_9685
func_969D:
        cmp     #$01
        beq     @L_96B5
        cmp     #$02
        beq     @L_96B2
        cpx     #$60
        bcc     @L_96BD
        cpy     D_0071
        bcc     @L_96BD
        beq     @L_96BD
        lda     #$00
        rts
@L_96B2:
        lda     #$02
        rts
@L_96B5:
        cpy     #$37
        bcs     @L_96BD
        cpx     D_0070
        bcs     @L_96B2
@L_96BD:
        lda     #$03
        rts
func_96C0:
        pha
        txa
        sec
        sbc     D_0070
        bcs     @L_96C9
        eor     #$FF
@L_96C9:
        cmp     #$20
        bcs     @L_96E4
        tya
        sec
        sbc     D_0071
        bcs     @L_96D5
        eor     #$FF
@L_96D5:
        cmp     #$20
        bcs     @L_96E4
        pla
        cmp     #$02
        beq     @L_96E1
        lda     #$03
        rts
@L_96E1:
        lda     #$02
        rts
@L_96E4:
        pla
        jmp     func_9073
