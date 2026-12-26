# Names and their evidence — Pac-Man

Every name in this repository that is not a placeholder, with the facts it stands on. A name is written only after a script has checked each cited fact against the code and every word of the name against those facts; this page lets anyone check them again. A placeholder (`func_00123456`, `unk_1C`, `D_00123456`) is a thing no checked fact names yet: it is better unnamed than named wrongly. Generated from the ledger at each publication; never edited by hand.

Classes of evidence:

- anchored — a fact in the artifact that carries the name (a string, an SDK prototype, a library symbol)
- propagated — a neighbour's checked name (a caller, a callee, a member assigned from another)
- behavioural — what the matched code demonstrably does (a mask test, a loop bound, a self-pointer); descriptive words only
- original — an identifier the artifact kept

| Named with checked evidence | Count |
|---|---|
| Game functions | 10 of 234 (224 placeholders, 0 awaiting evidence) |
| Functions, library included | 10 of 234 (224 placeholders, 0 awaiting evidence) |
| Types | 0 of 0 (0 placeholders, 0 awaiting evidence) |
| Members the matched code reaches | 0 of 0 (0 placeholders, 0 awaiting evidence) |
| Globals the matched code reaches | 9 of 193 (184 placeholders, 0 awaiting evidence) |

## Functions

| Function | Address or script | Class | Evidence |
|---|---|---|---|
| `RelocateProgram` | 0x1000 | anchored | DOS enters the program at this routine, which copies the rest of the program to its run address — checked: DOS enters the program there |
| `MainProgramStart` | 0x4027 | anchored | the loader jumps here when it has copied the program — checked: the loader hands over to it |
| `ToHowManyPlayers` | 0x4144 | propagated | its whole body is one instruction, a jump to HowManyPlayers — checked: calls HowManyPlayers |
| `RankOrCartoonNumber` | 0x4147 | anchored | prints "RANK OR CARTOON?", then asks for the number of the one the player chose — checked: references the string 'RANK OR CARTOON? RANK NUMBER? (1-21)…' |
| `HowManyPlayers` | 0x4217 | anchored | prints "HOW MANY PLAYERS?" and reads the number, 1 to 5 — checked: references the string 'HOW MANY PLAYERS? (1 - 5) PRESS' |
| `ResetHandler` | 0x43D2 | anchored | MainProgramStart stores this routine's address in SOFTEVEC, the RESET vector, and in IRQADDR and NMIVEC — checked: its address is stored to SOFTEVEC |
| `ToChooseKeyboardJoystickMode` | 0x4821 | propagated | its whole body is one instruction, a jump to ChooseKeyboardJoystickMode — checked: calls ChooseKeyboardJoystickMode |
| `BlackWhiteOrColor` | 0x4824 | anchored | prints "BLACK & WHITE OR COLOR? (B / C)"; no code in the program calls it — checked: references the string 'BLACK & WHITE OR COLOR? (B / C)' |
| `ChooseKeyboardJoystickMode` | 0x48A6 | anchored | prints "PACMAN CAN BE PLAYED WITH 1. KEYBOAR…", reads 1 or 2 into D_00F5, and jumps to NormalOrCustomizedKeyboard on 1 — checked: references the string 'PACMAN CAN BE PLAYED WITH 1. KEYBOAR…' |
| `NormalOrCustomizedKeyboard` | 0x492F | anchored | prints "NORMAL OR CUSTOMIZED KEYBOARD (N/C)?", then reads the four movement keys — checked: references the string 'NORMAL OR CUSTOMIZED KEYBOARD (N/C)?…' |

## Globals

| Global | Address | Class | Evidence |
|---|---|---|---|
| `gPointerHi_13` | 0x0013 | behavioural | func_55A6 reads or writes memory through it: the high byte of a zero-page pointer — checked: func_55A6 at $55B4 reads through it (hi byte of a zero-page pointer) |
| `gPointerHi_15` | 0x0015 | behavioural | func_42D0 reads or writes memory through it: the high byte of a zero-page pointer — checked: func_42D0 at $42D0 reads through it (hi byte of a zero-page pointer) |
| `gPointerHi_17` | 0x0017 | behavioural | func_5260 reads or writes memory through it: the high byte of a zero-page pointer — checked: func_5260 at $5275 reads through it (hi byte of a zero-page pointer) |
| `gPointerHi_1C` | 0x001C | behavioural | func_7861 reads or writes memory through it: the high byte of a zero-page pointer — checked: func_7861 at $78E3 reads through it (hi byte of a zero-page pointer) |
| `gPointer_12` | 0x0012 | behavioural | func_55A6 reads or writes memory through it: the low byte of a zero-page pointer — checked: func_55A6 at $55B4 reads through it (lo byte of a zero-page pointer) |
| `gPointer_14` | 0x0014 | behavioural | func_42D0 reads or writes memory through it: the low byte of a zero-page pointer — checked: func_42D0 at $42D0 reads through it (lo byte of a zero-page pointer) |
| `gPointer_16` | 0x0016 | behavioural | func_5260 reads or writes memory through it: the low byte of a zero-page pointer — checked: func_5260 at $5275 reads through it (lo byte of a zero-page pointer) |
| `gPointer_1B` | 0x001B | behavioural | func_7861 reads or writes memory through it: the low byte of a zero-page pointer — checked: func_7861 at $78E3 reads through it (lo byte of a zero-page pointer) |
| `gPointer_75` | 0x0075 | behavioural | func_6DA1 reads or writes memory through it: the low byte of a zero-page pointer — checked: func_6DA1 at $6DB0 reads through it (lo byte of a zero-page pointer) |
