# Formats

How the game's data is laid out, as the code reads it. All of it is inside the one program file; the game reads no other
file. A block is named by its address (`D_5DBF`) and listed with its size in `assets/MANIFEST.json`. Addresses are the ones
the program runs at, and every number in a table below is the byte the code reads.

## Save data

None: the game writes nothing to the disk. The only ROM routines the code calls are VTAB, VTABZ, RDKEY, GETLN1, COUT1,
SETKBD and SETVID ([PLATFORM.md](PLATFORM.md)), and no code reaches a disk soft switch or DOS. The high score is three
BCD bytes in RAM, D_0000-D_0002 (`func_7091`); `MainProgramStart` sets it to 0, so it lasts until the program is started
again.

Between turns the game keeps each player's state in RAM:

| What | Where | Written by | Read by |
|---|---|---|---|
| eight values: the score (3 BCD bytes), the rank, the cells left, the bonus counter, the lives with the extra-life flag in bit 7, Pac-Man's delay | page 3, eight bytes per player | `func_53BE` | `func_53CF` |
| the maze table (which dots are left) | the areas the word table after `func_5394` names, $0C00 to $1A80 for players 1-5 | `func_5394` | `func_5360` |

## Level data

There is one maze. Every rank uses it, and the rank changes only the tables read by it.

- **Walls.** D_5DBF holds 142 entries of 3 bytes for black and white, and the 142 after them serve colour (`func_5D53`).
  The first 72 are horizontal lines: start x, end x, row (`func_5CF6`). The other 70 are vertical lines: x, start row,
  end row (`func_5D3D`). The first entry is 60, 137, 5: a line from x 60 to x 137 in row 5.
- **Cells.** The full maze is $380 bytes at D_61CA+$3F0: 28 records of 32 bytes, one record for each column of cells. A
  byte is 0 (empty), 1 (a dot) or 2 (an energizer). It holds 244 dots and 4 energizers. `func_5331` copies it into the
  play table at D_61CA+$70, and `func_6113` draws record r, byte e at x $3B + 6r, row 5 + 6e.
- **Junctions.** D_760A holds 8-byte records: x, row, then the junction reached in each direction 0-3 ($FF for a wall).
  `func_7861` and `func_8763` read the first six bytes; the last two are not read by either. The first record is $41, $0B,
  then 6, $FF, 1, $FF. Junctions $1A and $1D are the ends of the side tunnel, and $17 and $18 are the door of the ghost
  house. The block holds 64 records.
- **Junction routines.** D_8CB4 is 266 bytes. Its first five words give a target for each ghost number, the row and then
  x; word 0 is unused, because the ghosts are numbered 1-4. From D_8CB4+$A there are 4 bytes for each of the 64 junctions,
  one for each ghost: the number of the routine, 0 to $2F, that chooses the ghost's way there. D_8DBE holds the 48
  addresses of those routines (`func_8C50`).
- **Start positions.** D_5446 holds Pac-Man's 14 bytes (D_0060-D_006D) and the four ghosts' 20-byte records
  (`func_53E6`). Pac-Man starts at x $8B, row $8F, and the first ghost at the house door, x $8B, row $47.
- **Tables by rank.** `func_6D1E` caps the rank at 15 for most tables; `func_6D27` caps it at 21, and `func_6F13` at 26.

| Table | Entry | Read by |
|---|---|---|
| D_7843+$E | Pac-Man's delay: 9 at rank 1 down to 4 | `func_7861` |
| D_7A8C, D_7A8C+$10 | the pause after eating a dot | `func_7AAC` |
| D_8723 | a ghost's delay: 10 at rank 1 down to 4 | `func_8763` |
| D_8723+$10, +$20, +$30 | its delay for a step that turns, while frightened, and as eyes | `func_8763` |
| D_6DEE+1 | the frightened time, two bytes a rank | `func_6D60` |
| D_6DEE+$2B | what eating a ghost adds to the frightened time, two bytes a rank | `func_8B9D` |
| D_6AFE | the bonus item: picture address and time, 4 bytes, 27 entries | `func_6A7C`, `func_6F13` |
| D_6CD4 | the bonus item's value in hundreds, BCD: 1, 3, 5, 5, 7, 7, $10, $10, $20, $20, $30, $30, $50 | `func_6CB2` |
| D_5733, D_5903 | the flash times of the energizers and of the player's label | `func_570C`, `func_58B3` |

## Asset formats

- bytes: 41 entries, 15,520 bytes (`assets/MANIFEST.json`)
- fill: 1 entry, 34 bytes (`assets/MANIFEST.json`)
- pointers: 9 entries, 208 bytes (`assets/MANIFEST.json`)
- text: 3 entries, 248 bytes (`assets/MANIFEST.json`)

The code reaches these formats:

- **Hi-res pictures.** A byte holds 7 pixels, bit 0 leftmost, and bit 7 selects the colour group. A figure is 10 rows of 3
  bytes, stored in seven copies, one for each pixel offset, $1E bytes apart (`func_780A`, `func_6A20`). Pac-Man's pictures
  are at D_96FA, through the pointer table D_96E8, and the ghosts' are at D_9E74, through D_9E5C. Digits and the energizer
  are 8 rows of 2 bytes, with 16 bytes for each offset (`func_693A`, D_717D). Words drawn as pictures ("READY!" at D_5890,
  "GAME OVER" at D_811D, "Points" at D_450A) are 5 or 4 bytes wide and 7 rows high (`func_55A6`). The large Pac-Man of the
  first cartoon is 20 rows of 4 bytes, shifted at run time (`func_8259`).
- **Title text.** D_434F holds records: a byte column, a row, then one glyph number a byte until a byte with bit 7 set.
  Each glyph is drawn one column further right than the last, and $20 leaves a column empty. Each glyph is 9 bytes in the
  table at D_450A+$49 (`func_42D0`, `func_4316`).
- **Question text.** The questions are high-bit ASCII, printed a character at a time through COUT1 (`func_4A6A`), for
  instance "HOW MANY PLAYERS?  (1 - 5)" at D_427C.
- **Line pictures.** D_4A7A is a list of 3-byte horizontal lines like the walls, with $FE and $FF switching the colour
  group and $FD ending it (`func_5260`).
- **Sounds.** A sound is a list of delays ended by 0, one 4-click tone each (`func_7BBC`). A tune is pairs of delay and
  length ended by a 0 delay (`func_7D0D`); the opening tune at D_7D3F starts 65, 96.
- **Demonstration moves.** D_47DA holds one direction a byte, read at each junction Pac-Man reaches in the demonstration
  game (`func_7861`).

## Data nothing reads

No instruction of the program reads these bytes:

- the copyright notice in D_4064, which starts "(C) 1983 ATARI, INC.";
- the last entry of D_6AFE, entry 27 at D_6AFE+$6C, because `func_6A7C` and `func_6F13` stop at entry 26;
- the last 792 bytes of D_9E74, $A6E8-$A9FF, which are a copy of the program's own bytes at $6B3C-$6E53.

The black and white walls at the start of D_5DBF have a reader, `func_5D53`, but only while D_001D is 0. The one routine that
can store 0 there is `BlackWhiteOrColor`, which nothing calls.

## Evidence

- `func_5D53` and `func_5CF6` read the wall entries (`src/code_5CE7.s`); `func_6113` reads the cells (`src/code_6113.s`)
- `func_53BE`, `func_53CF`, `func_5360` and `func_5394` write and read the players' saved state (`src/code_5260.s`)
- the block sizes and kinds: `assets/MANIFEST.json`
