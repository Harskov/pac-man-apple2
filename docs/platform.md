# platform

The platform functions are the ones that reach the machine: the relocation at start-up, the questions on text page 2,
the display switches and the input. [PLATFORM.md](../PLATFORM.md) lists every soft switch and ROM routine they use.

## Start-up

`RelocateProgram` (`src/code_1000.s`) moves the program to $3F00-$AFFF and resets the Monitor's input and output routines.
`MainProgramStart` (`src/code_4027.s`) writes `ResetHandler`'s address into SOFTEVEC, NMIVEC and IRQADDR, and writes
SOFTEVEC's high byte exclusive-or $A5 into PWREDUP, so that RESET runs `ResetHandler`. `ResetHandler` first calls
`func_52BB`. That routine shows a low-resolution page 2 filled with $DD while it draws the picture at D_4A7A on hi-res
page 1, then shows the picture and waits for about 11 pauses or for Space.

## The questions

The questions use the Monitor's text routines, redirected to text page 2. `func_485C` and `func_4854` set the row through
VTAB or VTABZ. `func_485F` then moves the row's address from page 1 ($0400) to page 2 ($0800) by changing the high byte.
`func_4868` fills page 2 with spaces, and `func_4A6A` prints one character through COUT1, with Return moving to the next row.
Each question prints its text from a data block (D_4886, D_48D9, D_4A01, D_41DC, D_427C), then waits for a key with RDKEY or
reads a line with GETLN1.

| Function | Question | Result |
|---|---|---|
| `ChooseKeyboardJoystickMode` | "PACMAN CAN BE PLAYED WITH 1. KEYBOARD 2. APPLE JOYSTICK CHOOSE A MODE (1 - 2)" | D_00F5: 0 keyboard, 1 joystick |
| `NormalOrCustomizedKeyboard` | "NORMAL OR CUSTOMIZED KEYBOARD (N/C)?" | after C, four keys in `func_6F77`'s compare operands |
| `BlackWhiteOrColor` | "BLACK & WHITE OR COLOR? (B / C)" | D_001D: 0 black and white, 1 colour; nothing calls it |
| `HowManyPlayers` | "HOW MANY PLAYERS?  (1 - 5)" | D_0051; Return starts, Space goes back to the demonstration |
| `RankOrCartoonNumber` | "RANK OR CARTOON?" | the starting rank in `func_54D4`, or a cartoon |

The normal keys are A (up), Z (down), and the left and right arrow keys, which send Ctrl-H and Ctrl-U (`func_6F77`).
`NormalOrCustomizedKeyboard` refuses a key that it has stored for another direction already. `HowManyPlayers` opens
`RankOrCartoonNumber` after Ctrl-V and then Ctrl-C.

## Display

`func_6F2F` shows full-screen hi-res page 1, which the game is drawn on. `func_6F3C` shows full-screen text page 2, which the
questions use. `func_6F46` clears hi-res page 1 to $80.

## Input

- **Keyboard.** `func_6F77` reads KBD and clears the strobe. It returns direction 0-3 for the four keys. Ctrl-S
  switches the sound between the speaker and the silent cassette output (see [audio](audio.md)). Esc waits for the next
  key, which pauses the game.
- **Joystick.** `func_701E` strobes PTRIG and counts how long PADDL0 and PADDL1 stay high. `func_7041` turns the two counts
  into a direction: below $1C or from $44 up on an axis. Nearer the middle, it returns $80, no direction.
- **Keyboard mode.** `func_6FD0` also reads BUTN0 under four settings of the annunciators AN0-AN2 and looks the 4-bit
  result up in D_700E. What device this reads is not known from the code.

## Functions

- `BlackWhiteOrColor`
- `ChooseKeyboardJoystickMode`
- `HowManyPlayers`
- `MainProgramStart`
- `NormalOrCustomizedKeyboard`
- `RankOrCartoonNumber`
- `RelocateProgram`
- `ResetHandler`
- `func_4854`
- `func_485C`
- `func_4A6A`
- `func_5260`
- `func_52BB`
- `func_5659`
- `func_6F2F`
- `func_6F3C`
- `func_6F77`
- `func_6FD0`
- `func_701E`

## Evidence

- the question strings, for instance "HOW MANY PLAYERS?  (1 - 5)" in D_427C and "BLACK & WHITE OR COLOR? (B / C)" in D_4886 (`assets/MANIFEST.json`), printed by `HowManyPlayers` and `BlackWhiteOrColor`
- the vectors: `MainProgramStart` stores `ResetHandler` in SOFTEVEC, NMIVEC and IRQADDR (`src/code_4027.s`)
- the keys: the compares in `func_6F77` (`src/code_6E79.s`) against $C1 (A), $DA (Z), $88 and $95
