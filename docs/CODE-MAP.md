# Code map

The program PACMAN in the order of its file: $1000-$1026 (byte $0000 of the file); $4027-$A9FF (byte $0027 of the file). Each code unit's functions and each data block.
A function starts where DOS or the loader enters the program, at a JSR target, a page-3 vector the code sets, an added entry or another
function's branch target; a data block is bytes no path of the trace reached.

| Address | Name | Kind | Size (bytes) | File |
|---|---|---|---|---|
| $1000 | RelocateProgram | function | 39 | src/code_1000.s |
| $4027 | MainProgramStart | function | 61 | src/code_4027.s |
| $4064 | D_4064 | data (bytes) | 224 | — |
| $4144 | ToHowManyPlayers | function | 3 | src/code_4144.s |
| $4147 | RankOrCartoonNumber | function | 149 | src/code_4144.s |
| $41DC | D_41DC | data (text) | 59 | — |
| $4217 | HowManyPlayers | function | 101 | src/code_4217.s |
| $427C | D_427C | data (text) | 84 | — |
| $42D0 | func_42D0 | function | 70 | src/code_42D0.s |
| $4316 | func_4316 | function | 34 | src/code_42D0.s |
| $4338 | func_4338 | function | 23 | src/code_42D0.s |
| $434F | D_434F | data (bytes) | 131 | — |
| $43D2 | ResetHandler | function | 278 | src/code_43D2.s |
| $44E8 | func_44E8 | function | 9 | src/code_43D2.s |
| $44F1 | func_44F1 | function | 25 | src/code_43D2.s |
| $450A | D_450A | data (bytes) | 370 | — |
| $467C | func_467C | function | 13 | src/code_467C.s |
| $4689 | func_4689 | function | 337 | src/code_467C.s |
| $47DA | D_47DA | data (bytes) | 71 | — |
| $4821 | ToChooseKeyboardJoystickMode | function | 3 | src/code_4821.s |
| $4824 | BlackWhiteOrColor | function | 48 | src/code_4821.s |
| $4854 | func_4854 | function | 8 | src/code_4821.s |
| $485C | func_485C | function | 3 | src/code_4821.s |
| $485F | func_485F | function | 9 | src/code_4821.s |
| $4868 | func_4868 | function | 30 | src/code_4821.s |
| $4886 | D_4886 | data (bytes) | 32 | — |
| $48A6 | ChooseKeyboardJoystickMode | function | 51 | src/code_48A6.s |
| $48D9 | D_48D9 | data (bytes) | 86 | — |
| $492F | NormalOrCustomizedKeyboard | function | 210 | src/code_492F.s |
| $4A01 | D_4A01 | data (text) | 105 | — |
| $4A6A | func_4A6A | function | 16 | src/code_4A6A.s |
| $4A7A | D_4A7A | data (bytes) | 2022 | — |
| $5260 | func_5260 | function | 91 | src/code_5260.s |
| $52BB | func_52BB | function | 65 | src/code_5260.s |
| $52FC | func_52FC | function | 7 | src/code_5260.s |
| $5303 | func_5303 | function | 3 | src/code_5260.s |
| $5306 | func_5306 | function | 9 | src/code_5260.s |
| $530F | func_530F | function | 15 | src/code_5260.s |
| $531E | func_531E | function | 19 | src/code_5260.s |
| $5331 | func_5331 | function | 47 | src/code_5260.s |
| $5360 | func_5360 | function | 28 | src/code_5260.s |
| $537C | func_537C | function | 24 | src/code_5260.s |
| $5394 | func_5394 | function | 42 | src/code_5260.s |
| $53BE | func_53BE | function | 17 | src/code_5260.s |
| $53CF | func_53CF | function | 23 | src/code_5260.s |
| $53E6 | func_53E6 | function | 96 | src/code_5260.s |
| $5446 | D_5446 | data (bytes) | 142 | — |
| $54D4 | func_54D4 | function | 54 | src/code_54D4.s |
| $550A | func_550A | function | 100 | src/code_54D4.s |
| $556E | func_556E | function | 56 | src/code_54D4.s |
| $55A6 | func_55A6 | function | 33 | src/code_54D4.s |
| $55C7 | D_55C7 | data (bytes) | 146 | — |
| $5659 | func_5659 | function | 57 | src/code_5659.s |
| $5692 | func_5692 | function | 3 | src/code_5659.s |
| $5695 | func_5695 | function | 46 | src/code_5659.s |
| $56C3 | func_56C3 | function | 12 | src/code_5659.s |
| $56CF | func_56CF | function | 46 | src/code_5659.s |
| $56FD | func_56FD | function | 15 | src/code_5659.s |
| $570C | func_570C | function | 39 | src/code_5659.s |
| $5733 | D_5733 | data (bytes) | 16 | — |
| $5743 | func_5743 | function | 123 | src/code_5743.s |
| $57BE | func_57BE | function | 123 | src/code_5743.s |
| $5839 | func_5839 | function | 23 | src/code_5743.s |
| $5850 | func_5850 | function | 64 | src/code_5743.s |
| $5890 | D_5890 | data (bytes) | 35 | — |
| $58B3 | func_58B3 | function | 52 | src/code_58B3.s |
| $58E7 | func_58E7 | function | 19 | src/code_58B3.s |
| $58FA | func_58FA | function | 9 | src/code_58B3.s |
| $5903 | D_5903 | data (bytes) | 16 | — |
| $5913 | func_5913 | function | 8 | src/code_5913.s |
| $591B | func_591B | function | 24 | src/code_5913.s |
| $5933 | func_5933 | function | 37 | src/code_5913.s |
| $5958 | D_5958 | data (bytes) | 512 | — |
| $5B58 | func_5B58 | function | 15 | src/code_5B58.s |
| $5B67 | D_5B67 | data (bytes) | 384 | — |
| $5CE7 | func_5CE7 | function | 9 | src/code_5CE7.s |
| $5CF0 | func_5CF0 | function | 6 | src/code_5CE7.s |
| $5CF6 | func_5CF6 | function | 71 | src/code_5CE7.s |
| $5D3D | func_5D3D | function | 22 | src/code_5CE7.s |
| $5D53 | func_5D53 | function | 108 | src/code_5CE7.s |
| $5DBF | D_5DBF | data (bytes) | 852 | — |
| $6113 | func_6113 | function | 95 | src/code_6113.s |
| $6172 | func_6172 | function | 68 | src/code_6113.s |
| $61B6 | func_61B6 | function | 20 | src/code_6113.s |
| $61CA | D_61CA | data (bytes) | 1870 | — |
| $6918 | D_6918 | data (fill) | 34 | — |
| $693A | func_693A | function | 48 | src/code_693A.s |
| $696A | func_696A | function | 14 | src/code_693A.s |
| $6978 | func_6978 | function | 38 | src/code_693A.s |
| $699E | func_699E | function | 3 | src/code_693A.s |
| $69A1 | func_69A1 | function | 44 | src/code_693A.s |
| $69CD | D_69CD | data (bytes) | 28 | — |
| $69E9 | func_69E9 | function | 27 | src/code_69E9.s |
| $6A04 | D_6A04 | data (bytes) | 28 | — |
| $6A20 | func_6A20 | function | 92 | src/code_6A20.s |
| $6A7C | func_6A7C | function | 111 | src/code_6A20.s |
| $6AEB | func_6AEB | function | 15 | src/code_6A20.s |
| $6AFA | func_6AFA | function | 1 | src/code_6A20.s |
| $6AFB | func_6AFB | function | 3 | src/code_6A20.s |
| $6AFE | D_6AFE | data (bytes) | 436 | — |
| $6CB2 | func_6CB2 | function | 34 | src/code_6CB2.s |
| $6CD4 | D_6CD4 | data (bytes) | 18 | — |
| $6CE6 | func_6CE6 | function | 2 | src/code_6CE6.s |
| $6CE8 | func_6CE8 | function | 11 | src/code_6CE6.s |
| $6CF3 | func_6CF3 | function | 1 | src/code_6CE6.s |
| $6CF4 | func_6CF4 | function | 42 | src/code_6CE6.s |
| $6D1E | func_6D1E | function | 9 | src/code_6CE6.s |
| $6D27 | func_6D27 | function | 9 | src/code_6CE6.s |
| $6D30 | func_6D30 | function | 25 | src/code_6CE6.s |
| $6D49 | func_6D49 | function | 23 | src/code_6CE6.s |
| $6D60 | func_6D60 | function | 65 | src/code_6CE6.s |
| $6DA1 | func_6DA1 | function | 77 | src/code_6CE6.s |
| $6DEE | D_6DEE | data (bytes) | 139 | — |
| $6E79 | func_6E79 | function | 44 | src/code_6E79.s |
| $6EA5 | func_6EA5 | function | 30 | src/code_6E79.s |
| $6EC3 | func_6EC3 | function | 23 | src/code_6E79.s |
| $6EDA | func_6EDA | function | 8 | src/code_6E79.s |
| $6EE2 | func_6EE2 | function | 49 | src/code_6E79.s |
| $6F13 | func_6F13 | function | 28 | src/code_6E79.s |
| $6F2F | func_6F2F | function | 13 | src/code_6E79.s |
| $6F3C | func_6F3C | function | 10 | src/code_6E79.s |
| $6F46 | func_6F46 | function | 24 | src/code_6E79.s |
| $6F5E | func_6F5E | function | 25 | src/code_6E79.s |
| $6F77 | func_6F77 | function | 89 | src/code_6E79.s |
| $6FD0 | func_6FD0 | function | 62 | src/code_6E79.s |
| $700E | D_700E | data (bytes) | 16 | — |
| $701E | func_701E | function | 35 | src/code_701E.s |
| $7041 | func_7041 | function | 80 | src/code_701E.s |
| $7091 | func_7091 | function | 59 | src/code_701E.s |
| $70CC | func_70CC | function | 12 | src/code_701E.s |
| $70D8 | func_70D8 | function | 29 | src/code_701E.s |
| $70F5 | func_70F5 | function | 47 | src/code_701E.s |
| $7124 | func_7124 | function | 29 | src/code_701E.s |
| $7141 | D_7141 | data (bytes) | 24 | — |
| $7159 | func_7159 | function | 36 | src/code_7159.s |
| $717D | D_717D | data (pointers) | 20 | — |
| $7191 | D_7191 | data (bytes) | 1120 | — |
| $75F1 | func_75F1 | function | 25 | src/code_75F1.s |
| $760A | D_760A | data (bytes) | 512 | — |
| $780A | func_780A | function | 15 | src/code_780A.s |
| $7819 | func_7819 | function | 42 | src/code_780A.s |
| $7843 | D_7843 | data (bytes) | 30 | — |
| $7861 | func_7861 | function | 323 | src/code_7861.s |
| $79A4 | func_79A4 | function | 41 | src/code_7861.s |
| $79CD | func_79CD | function | 48 | src/code_7861.s |
| $79FD | func_79FD | function | 33 | src/code_7861.s |
| $7A1E | func_7A1E | function | 1 | src/code_7861.s |
| $7A1F | func_7A1F | function | 18 | src/code_7861.s |
| $7A31 | func_7A31 | function | 46 | src/code_7861.s |
| $7A5F | func_7A5F | function | 12 | src/code_7861.s |
| $7A6B | func_7A6B | function | 33 | src/code_7861.s |
| $7A8C | D_7A8C | data (bytes) | 32 | — |
| $7AAC | func_7AAC | function | 131 | src/code_7AAC.s |
| $7B2F | func_7B2F | function | 125 | src/code_7AAC.s |
| $7BAC | func_7BAC | function | 16 | src/code_7AAC.s |
| $7BBC | func_7BBC | function | 32 | src/code_7AAC.s |
| $7BDC | func_7BDC | function | 10 | src/code_7AAC.s |
| $7BE6 | func_7BE6 | function | 7 | src/code_7AAC.s |
| $7BED | D_7BED | data (bytes) | 88 | — |
| $7C45 | func_7C45 | function | 12 | src/code_7C45.s |
| $7C51 | func_7C51 | function | 16 | src/code_7C45.s |
| $7C61 | func_7C61 | function | 7 | src/code_7C45.s |
| $7C68 | D_7C68 | data (bytes) | 26 | — |
| $7C82 | func_7C82 | function | 13 | src/code_7C82.s |
| $7C8F | D_7C8F | data (pointers) | 14 | — |
| $7C9D | D_7C9D | data (bytes) | 83 | — |
| $7CF0 | func_7CF0 | function | 7 | src/code_7CF0.s |
| $7CF7 | func_7CF7 | function | 22 | src/code_7CF0.s |
| $7D0D | func_7D0D | function | 43 | src/code_7CF0.s |
| $7D38 | func_7D38 | function | 7 | src/code_7CF0.s |
| $7D3F | D_7D3F | data (bytes) | 60 | — |
| $7D7B | func_7D7B | function | 5 | src/code_7D7B.s |
| $7D80 | func_7D80 | function | 13 | src/code_7D7B.s |
| $7D8D | func_7D8D | function | 13 | src/code_7D7B.s |
| $7D9A | func_7D9A | function | 15 | src/code_7D7B.s |
| $7DA9 | func_7DA9 | function | 15 | src/code_7D7B.s |
| $7DB8 | func_7DB8 | function | 103 | src/code_7D7B.s |
| $7E1F | func_7E1F | function | 48 | src/code_7D7B.s |
| $7E4F | func_7E4F | function | 33 | src/code_7D7B.s |
| $7E70 | D_7E70 | data (bytes) | 80 | — |
| $7EC0 | func_7EC0 | function | 69 | src/code_7EC0.s |
| $7F05 | D_7F05 | data (pointers) | 14 | — |
| $7F13 | D_7F13 | data (bytes) | 300 | — |
| $803F | func_803F | function | 15 | src/code_803F.s |
| $804E | func_804E | function | 15 | src/code_803F.s |
| $805D | func_805D | function | 47 | src/code_803F.s |
| $808C | func_808C | function | 53 | src/code_803F.s |
| $80C1 | func_80C1 | function | 34 | src/code_803F.s |
| $80E3 | func_80E3 | function | 36 | src/code_803F.s |
| $8107 | func_8107 | function | 11 | src/code_803F.s |
| $8112 | func_8112 | function | 11 | src/code_803F.s |
| $811D | D_811D | data (bytes) | 56 | — |
| $8155 | func_8155 | function | 30 | src/code_8155.s |
| $8173 | func_8173 | function | 13 | src/code_8155.s |
| $8180 | func_8180 | function | 9 | src/code_8155.s |
| $8189 | func_8189 | function | 37 | src/code_8155.s |
| $81AE | func_81AE | function | 171 | src/code_8155.s |
| $8259 | func_8259 | function | 88 | src/code_8155.s |
| $82B1 | func_82B1 | function | 39 | src/code_8155.s |
| $82D8 | D_82D8 | data (pointers) | 8 | — |
| $82E0 | D_82E0 | data (bytes) | 240 | — |
| $83D0 | func_83D0 | function | 182 | src/code_83D0.s |
| $8486 | func_8486 | function | 196 | src/code_83D0.s |
| $854A | D_854A | data (pointers) | 4 | — |
| $854E | D_854E | data (bytes) | 62 | — |
| $858C | func_858C | function | 350 | src/code_858C.s |
| $86EA | func_86EA | function | 18 | src/code_858C.s |
| $86FC | func_86FC | function | 22 | src/code_858C.s |
| $8712 | func_8712 | function | 17 | src/code_858C.s |
| $8723 | D_8723 | data (bytes) | 64 | — |
| $8763 | func_8763 | function | 273 | src/code_8763.s |
| $8874 | func_8874 | function | 46 | src/code_8763.s |
| $88A2 | func_88A2 | function | 189 | src/code_8763.s |
| $895F | func_895F | function | 34 | src/code_8763.s |
| $8981 | func_8981 | function | 7 | src/code_8763.s |
| $8988 | func_8988 | function | 178 | src/code_8763.s |
| $8A3A | D_8A3A | data (pointers) | 10 | — |
| $8A44 | D_8A44 | data (bytes) | 57 | — |
| $8A7D | func_8A7D | function | 31 | src/code_8A7D.s |
| $8A9C | func_8A9C | function | 119 | src/code_8A7D.s |
| $8B13 | func_8B13 | function | 33 | src/code_8A7D.s |
| $8B34 | func_8B34 | function | 79 | src/code_8A7D.s |
| $8B83 | func_8B83 | function | 26 | src/code_8A7D.s |
| $8B9D | func_8B9D | function | 179 | src/code_8A7D.s |
| $8C50 | func_8C50 | function | 100 | src/code_8A7D.s |
| $8CB4 | D_8CB4 | data (bytes) | 266 | — |
| $8DBE | D_8DBE | data (pointers) | 96 | — |
| $8E1E | func_8E1E | function | 10 | src/code_8E1E.s |
| $8E28 | func_8E28 | function | 10 | src/code_8E1E.s |
| $8E32 | func_8E32 | function | 10 | src/code_8E1E.s |
| $8E3C | func_8E3C | function | 10 | src/code_8E1E.s |
| $8E46 | func_8E46 | function | 37 | src/code_8E1E.s |
| $8E6B | func_8E6B | function | 37 | src/code_8E1E.s |
| $8E90 | func_8E90 | function | 35 | src/code_8E1E.s |
| $8EB3 | func_8EB3 | function | 35 | src/code_8E1E.s |
| $8ED6 | func_8ED6 | function | 74 | src/code_8E1E.s |
| $8F20 | func_8F20 | function | 76 | src/code_8E1E.s |
| $8F6C | func_8F6C | function | 41 | src/code_8E1E.s |
| $8F95 | func_8F95 | function | 41 | src/code_8E1E.s |
| $8FBE | func_8FBE | function | 47 | src/code_8E1E.s |
| $8FED | func_8FED | function | 45 | src/code_8E1E.s |
| $901A | func_901A | function | 33 | src/code_8E1E.s |
| $903B | func_903B | function | 35 | src/code_8E1E.s |
| $905E | func_905E | function | 1 | src/code_8E1E.s |
| $905F | func_905F | function | 20 | src/code_8E1E.s |
| $9073 | func_9073 | function | 68 | src/code_8E1E.s |
| $90B7 | func_90B7 | function | 24 | src/code_8E1E.s |
| $90CF | func_90CF | function | 33 | src/code_8E1E.s |
| $90F0 | func_90F0 | function | 33 | src/code_8E1E.s |
| $9111 | func_9111 | function | 37 | src/code_8E1E.s |
| $9136 | func_9136 | function | 39 | src/code_8E1E.s |
| $915D | func_915D | function | 8 | src/code_8E1E.s |
| $9165 | func_9165 | function | 3 | src/code_8E1E.s |
| $9168 | func_9168 | function | 16 | src/code_8E1E.s |
| $9178 | func_9178 | function | 3 | src/code_8E1E.s |
| $917B | func_917B | function | 3 | src/code_8E1E.s |
| $917E | func_917E | function | 10 | src/code_8E1E.s |
| $9188 | func_9188 | function | 3 | src/code_8E1E.s |
| $918B | func_918B | function | 18 | src/code_8E1E.s |
| $919D | func_919D | function | 6 | src/code_8E1E.s |
| $91A3 | func_91A3 | function | 32 | src/code_8E1E.s |
| $91C3 | func_91C3 | function | 104 | src/code_8E1E.s |
| $922B | func_922B | function | 59 | src/code_8E1E.s |
| $9266 | func_9266 | function | 61 | src/code_8E1E.s |
| $92A3 | func_92A3 | function | 79 | src/code_8E1E.s |
| $92F2 | func_92F2 | function | 75 | src/code_8E1E.s |
| $933D | func_933D | function | 45 | src/code_8E1E.s |
| $936A | func_936A | function | 47 | src/code_8E1E.s |
| $9399 | func_9399 | function | 69 | src/code_8E1E.s |
| $93DE | func_93DE | function | 63 | src/code_8E1E.s |
| $941D | func_941D | function | 59 | src/code_8E1E.s |
| $9458 | func_9458 | function | 59 | src/code_8E1E.s |
| $9493 | func_9493 | function | 51 | src/code_8E1E.s |
| $94C6 | func_94C6 | function | 49 | src/code_8E1E.s |
| $94F7 | func_94F7 | function | 40 | src/code_8E1E.s |
| $951F | func_951F | function | 43 | src/code_8E1E.s |
| $954A | func_954A | function | 33 | src/code_8E1E.s |
| $956B | func_956B | function | 37 | src/code_8E1E.s |
| $9590 | func_9590 | function | 90 | src/code_8E1E.s |
| $95EA | func_95EA | function | 61 | src/code_8E1E.s |
| $9627 | func_9627 | function | 69 | src/code_8E1E.s |
| $966C | func_966C | function | 49 | src/code_8E1E.s |
| $969D | func_969D | function | 35 | src/code_8E1E.s |
| $96C0 | func_96C0 | function | 40 | src/code_8E1E.s |
| $96E8 | D_96E8 | data (pointers) | 18 | — |
| $96FA | D_96FA | data (bytes) | 1890 | — |
| $9E5C | D_9E5C | data (pointers) | 24 | — |
| $9E74 | D_9E74 | data (bytes) | 2956 | — |
