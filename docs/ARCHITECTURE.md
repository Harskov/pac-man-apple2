# Architecture

The game is one binary program on a DOS 3.3 disk. DOS loads it at $1000, and a 39-byte loader copies it to the address it runs
at. All of the code after that is the game's own. It calls seven Monitor ROM routines for its text questions and touches the
soft switches listed in [PLATFORM.md](../PLATFORM.md). This page follows the program from start-up to the main loop, then names
the parts and the memory they share. The subsystem pages are [core](core.md), [platform](platform.md) and [audio](audio.md).

## Start-up

1. `RelocateProgram` (`src/code_1000.s`) copies the 113 pages at $0F00-$7FFF to $3F00-$AFFF, last page first. It resets the
   Monitor's input and output routines (SETKBD, SETVID) and jumps to `MainProgramStart`.
2. `MainProgramStart` (`src/code_4027.s`) sets one player, colour mode (D_001D = 1) and the demonstration flag (D_00E8 = 1).
   It points the RESET, NMI and IRQ vectors at `ResetHandler` and writes the power-up byte, so RESET restarts the game instead
   of booting the disk. It then calls `ToChooseKeyboardJoystickMode`, which jumps to `ChooseKeyboardJoystickMode`.
3. `ChooseKeyboardJoystickMode` asks "PACMAN CAN BE PLAYED WITH 1. KEYBOARD 2. APPLE JOYSTICK" on text page 2. After 1,
   `NormalOrCustomizedKeyboard` can store four other keys for left, right, up and down. Each key goes into a compare
   operand of `func_6F77`, the key reader.
4. `MainProgramStart` then jumps to `ResetHandler`.

`BlackWhiteOrColor` asks "BLACK & WHITE OR COLOR? (B / C)" and stores the answer in D_001D. No instruction of the program
calls or jumps to it, so the program always starts in colour mode.

## The title page and the demonstration game

`ResetHandler` (`src/code_43D2.s`) runs on RESET, NMI and IRQ. It shows the hi-res page and draws the title page. The page
has text records drawn glyph by glyph (`func_42D0`), each ghost (`func_88A2`), a dot with "10 Points" and an energizer with
"50 Points". Then `func_4689` (`src/code_467C.s`) plays a chase. The ghosts follow Pac-Man to the left. Pac-Man then turns,
and each ghost he reaches doubles the points value D_0068 (2, 4, 8, 16, in hundreds).

When D_0068 reaches $32, `func_4689` sets D_00E8 and starts the demonstration game at `func_5303`. In this game Pac-Man
takes his moves from the list at D_47DA (`func_7861` reads one byte through gPointer_1B at each junction) instead of from
the player. While D_00E8 is set, the play makes no sound and scores no points, and "GAME OVER" stays on the screen
(`func_5850`, `func_58B3`). Space, read by `func_6F77`, jumps through `ToHowManyPlayers` to `HowManyPlayers`.

`HowManyPlayers` (`src/code_4217.s`) asks "HOW MANY PLAYERS? (1 - 5)". Return then starts a game at `func_52FC`, and Space
goes back to the demonstration. Ctrl-V followed by Ctrl-C opens `RankOrCartoonNumber`. That question sets the starting rank
(1-21, or 0 when "00" is typed) by writing it into an operand of `func_54D4`, or shows one of the three cartoons.

## The main loop

`func_52FC` (`src/code_5260.s`) resets the players through `func_54D4` and runs on into the game's set-up and loop:

- `func_5303` → `func_531E`: the full maze, 248 cells left (D_0056 = $F8), the bonus counter D_0057 = $40.
- `func_5306`: `func_5659` draws the screen for the turn, `func_5850` shows "READY!", and `func_53E6` puts Pac-Man and the
  ghosts at their start.
- `func_530F` is the loop. It calls four routines on every pass and never returns:
  - `func_7861` reads the input and moves Pac-Man when his delay D_0059 runs out. Moving can eat a dot, an energizer or
    the bonus item.
  - `func_86EA` moves the four ghosts. Each ghost's 20-byte record is copied into D_0070-D_0083, moved by `func_8763`, and
    copied back. Moving a ghost also checks whether it has caught Pac-Man (`func_8B34`).
  - `func_6A7C` shows, times and removes the bonus item.
  - `func_570C` makes the energizers flash and, through `func_58B3`, flashes the current player's label throughout the turn (once per Pac-Man movement step, when `D_0059` reaches 1).

The loop has no frame clock. Each mover counts its own delay down once per pass. The delays come from tables indexed by the
rank (`func_6D1E` returns the rank, at most 15), so Pac-Man and the ghosts speed up as the rank rises.

## How a turn ends

- **The last dot.** `func_7AAC` counts every eaten cell off D_0056. At zero it jumps to `func_6CF4`. That routine plays
  the cartoon due after the rank (`func_8155`: after ranks 2, 5 and 9, then again every 13 ranks), adds 1 to the rank, fills the maze again and
  re-enters `func_530F`.
- **A catch.** `func_8B9D` (`src/code_8A7D.s`) handles a ghost that reaches Pac-Man. A frightened ghost is eaten: the
  player scores D_0068 hundred points and D_0068 doubles. Otherwise Pac-Man dies (`func_7EC0`), and the player loses a
  life. The turn passes to the next player with lives left. That player's maze and values are restored (`func_5360`,
  `func_53CF`), and the loop starts again at `func_5306`. With no lives left, `func_6EC3` shows "GAME OVER" and jumps to
  `ResetHandler`.

## The parts

| Part | What it does | Where |
|---|---|---|
| Start-up and questions | relocation, vectors, the text-page questions | `src/code_1000.s`-`src/code_492F.s` |
| Drawing | lines, dots, pictures, digits on hi-res page 1 | `func_5933`, `func_55A6`, `func_6A20`, `func_693A`, `func_5CF6` |
| The maze | walls from line tables, dots from the cell table | `func_5D53`, `func_6113` |
| Pac-Man | input, movement, eating, the side tunnel | `func_6F5E`, `func_7861`, `func_7AAC`, `func_7B2F` |
| Ghosts | records, speeds, direction lists, junction routines | `func_86EA`, `func_8763`, `func_8C50`, `src/code_8E1E.s` |
| Scores and lives | BCD scores, high score, extra life at 10,000 | `func_7091`, `func_70F5`, `func_7124` |
| Players | up to five players, each with a saved maze | `func_53BE`, `func_53CF`, `func_5360`, `func_5394` |
| Cartoons | three scenes between ranks | `func_8155`, `func_81AE`, `func_83D0`, `func_8486` |
| Sound | speaker clicks, tone lists, tunes | `func_7BAC`, `func_7BBC`, `func_7CF7`, `func_7D0D` |

## Memory

- **Hi-res page 1** ($2000-$3FFF) shows the game. `func_6F46` clears it to $80, and `func_6F2F` shows it.
- **Text page 2** ($0800-$0BFF) shows the questions. During play, the game uses its four pages for the four ghosts'
  direction lists (gPointer_75 in each ghost record; `func_6E79` fills them).
- **Zero page** holds the game state. Pac-Man is D_0060-D_006D, the loaded ghost D_0070-D_0083, and the four ghost records
  D_0084, D_0098, D_00AC and D_00C0. The current player's values are D_0052-D_0059: the score, the rank, the lives and the
  counters. The high score is D_0000-D_0002.
- **Page 3** keeps each player's eight values (`func_53BE`, `func_53CF`).
- **$0C00-$1DFF**, below the relocated program, holds each player's saved maze. The word table after `func_5394` gives
  the areas: $0C00, $1000, $1380, $1700 and $1A80 for players 1-5.

What is not known: the device that `func_6FD0` reads through BUTN0 (see [platform](platform.md)). `ResetHandler` pairs ghost records 1–4 with the title-screen names Shadow/Inky (1), Speedy/Pinky (2), Bashful/Blinky (3) and Pokey/Clyde (4).
