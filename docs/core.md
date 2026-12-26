# core

The core is the game itself: the maze, Pac-Man, the four ghosts, the scores, the bonus item, the cartoons and the drawing
routines they share. [ARCHITECTURE.md](ARCHITECTURE.md) shows how the main loop calls them. Coordinates are hi-res pixels:
x grows to the right and the row grows downward. A direction is a number: 0 down, 1 up, 2 right, 3 left
(`func_6F77`, `func_8874`).

## The maze

The walls are lines. `func_5D53` (`src/code_5CE7.s`) draws 72 horizontal lines (`func_5CF6`) and 70 vertical lines
(`func_5D3D`) from 3-byte entries. One table at D_5DBF serves black and white, and the table after it serves colour.

The dots and energizers are cells. The maze table at D_61CA+$70 has one 32-byte record for each column of cells, and the
cells are 6 pixels apart. A cell holds 1 for a dot, 2 for an energizer and 0 when empty. `func_6113` draws them, and
`func_5331` copies a full maze from D_61CA+$3F0 into the table: 244 dots and 4 energizers, the 248 that D_0056 counts.
`func_570C` makes the four energizers flash by erasing (`func_5743`) and redrawing (`func_57BE`) the ones still in the table.
`func_8A7D` draws the ghost-house door as two short lines in rows $4D and $4E.

The paths are junctions. Each 8-byte record at D_760A holds a junction's x and row, then the junction reached in each of the
four directions; a byte with bit 7 set means that way is a wall (`func_75F1`, `func_7861`). Junctions $1A and $1D are the
two ends of the side tunnel.

## Pac-Man

`func_6F5E` stores the wanted direction in D_0063. It reads a key through `func_6F77` and then the joystick (`func_7041`)
or the BUTN0 input (`func_6FD0`), as D_00F5 selects. `func_7861` moves Pac-Man 2 pixels each time his delay D_0059 runs
out. The delay comes from the rank's entry of D_7843+$E, 9 at rank 1 and 4 from rank 13 on. Eating a dot adds a pause from
D_7A8C (`func_7AAC`).

At a junction, Pac-Man turns to the wanted direction when the junction allows it. Between junctions he can only turn back.
When he faces a wall he stops, drawn at animation step 2. `func_79FD` tracks his cell (D_006A, D_006B), and at each cell's
middle `func_7A5F` eats what the cell holds:

- A dot scores 10 and plays `func_7BDC`.
- An energizer scores 50, plays `func_7C45` and frightens the ghosts through `func_6D60`. From rank 21 on, an energizer
  frightens no ghost.

`func_79A4` draws him from the animation step D_0066 and his direction through the pointer table at D_96E8, and
`func_7B2F` carries him through the tunnel from x $DD to x $3D and back.

## The ghosts

Each ghost is a 20-byte record: D_0084, D_0098, D_00AC and D_00C0. `func_86FC` copies one into D_0070-D_0083, and
`func_8712` copies it back. The record holds the position, the direction (D_0072), the junctions it comes from and goes to
(D_0073, D_0074), its delay (D_0080), and three flags:

- D_0078: the ghost is frightened.
- D_0079: the ghost is eyes going home.
- D_0081: the ghost is inside the ghost house.

`func_8763` moves a ghost when its delay runs out. The delays come from D_8723 by rank: 10 at rank 1 and 4 at rank 15,
longer while frightened, shorter as eyes, and doubled in the side tunnel. A ghost other than eyes that turns at a junction
takes its delay for that step from D_8723+$10. Ghosts 3 and 4 wait one pass longer in the corridors where bit 1 of the
coordinate across their way is 0.

A ghost follows its direction list, one page of $0800-$0BFF each (gPointer_75, D_0077). At a junction whose list byte asks
for a choice, `func_8C50` calls one of the 48 junction routines in `src/code_8E1E.s`. It reads the routine's number from
D_8CB4+$A, which has one byte for each junction and ghost, and the routine's address from D_8DBE:

- 30 junctions are corners with two exits. They share the first four routines (`func_8E1E`, `func_8E28`, `func_8E32`,
  `func_8E3C`), one for each shape of corner. The routine returns the exit the ghost did not come in by and reads no target.
- The other 34 junctions have three or four exits, and each has a routine of its own. The routine compares the ghost's
  position with a target and returns a direction.
- At 10 of those 34 junctions, one ghost has a second routine: ghost 1 at junction $0C, ghost 2 at $08, $1A and $25,
  ghost 3 at $21, $2C and $3E, and ghost 4 at $0A, $14 and $1E.

The target is Pac-Man's position. While the ghost is frightened or D_00E9 is set, the target is the ghost's own point near
a corner of the maze, from the first words of D_8CB4: x $C9, row $19 for ghost 1, x $51, row $19 for ghost 2, x $51, row
$87 for ghost 3 and x $C9, row $87 for ghost 4. `func_808C` switches D_00E9 on a timer (1 for $8C counts, then 0 for $258)
and reverses every ghost outside the house at each switch (`func_80C1`). It counts once each time Pac-Man's delay runs
out. A turn starts with D_00E9 at 1 for $A0 counts (`func_53E6`), and an energizer sets it to 1 for $404 counts
(`func_6D60`). Eyes take their way home from the table at D_9E74+$4EC. Inside the house `func_8988` moves the ghost along
fixed points to the door at x $8B, row $47.

`func_88A2` draws a ghost from the pointer table at D_9E5C: its own picture, the frightened one, or the eyes. Near the end
of the frightened time, the frightened picture flashes. A ghost's picture can cover a dot, so `func_895F` redraws the dot
of each cell a ghost leaves, when the cell that `func_8B13` points at still holds one. `func_8B34` decides a catch when a
ghost and Pac-Man share a column or row less than 6 pixels apart. From rank 5 on, a ghost less than 10 pixels away on the
same column or row also makes Pac-Man's delay one pass longer, where bit 1 of his coordinate across the ghost's way is 0.
`func_8B9D` then either eats the ghost or kills Pac-Man (see ARCHITECTURE).

## Scores, lives and the bonus item

A score is three BCD bytes, six digits. The current player's score is D_0052-D_0054, and the high score is D_0000-D_0002.
`func_7091` copies a higher score to the high score. `func_70F5` draws a number from its last digit leftward and draws no
leading zeros. Eating ghosts after one energizer scores 200, 400, 800 and 1600 (D_0068, doubled by `func_8B9D`), and
`func_7DB8` shows each value at the ghost.

`func_7124` gives one extra life at 10,000 points, once, and the flag is bit 7 of D_0058. The low bits of D_0058 count the
lives, three at the start. `func_56CF` draws the spare ones.

The bonus item appears under the ghost house after 64 dots and energizers, then after each further 96 (`func_6A7C`,
D_0057). Its picture and its time come from the 4-byte table at D_6AFE by rank, at most 26. Its value is the rank's entry
of D_6CD4, at most 15, in hundreds: 100, 300, 500, 500, 700, 700, 1000, 1000, 2000, 2000, 3000, 3000 and 5000 from rank 13
on. `func_79CD` eats it, `func_6CB2` scores it, and `func_6F13` draws the rank's item in the bottom line.

## Cartoons and the title chase

`func_8155` picks a cartoon by rank. All three set up through `func_8189` and draw Pac-Man and one ghost on an empty
screen:

- `func_81AE`: a ghost chases Pac-Man off to the left. A large Pac-Man (`func_8259`, 20 rows of 4 bytes) then follows the
  ghost back.
- `func_83D0`: a ghost following Pac-Man past a small post slows down while its hem stretches back to the post. The hem
  tears and the ghost stops.
- `func_8486`: a ghost with a small patch on its hem chases Pac-Man left. The patch is a 3-pixel line that moves with the
  ghost. A second figure, drawn from D_854A, then runs right ahead of Pac-Man while he chases it back.

`func_858C` draws a fourth scene, a crossing with all four ghosts closing in on Pac-Man. No instruction of the program
calls or jumps to it. The title chase is `func_4689`.

## Drawing

Everything is drawn on hi-res page 1 by ORing bytes into place:

- `func_5933` turns an x into a byte column and a bit position, because a hi-res byte holds 7 pixels.
- `func_5B58` gives a row's address in gPointer_12, from the table of 192 row addresses at D_5B67.
- `func_5913` sets one pixel of a line with a mask from the table after `func_591B`. `func_591B` itself would clear a pixel,
  but no instruction calls or jumps to it.
- Figures are 10 rows of 3 bytes, kept in seven copies, one for each bit position, $1E bytes apart (`func_780A`,
  `func_6A20`). `func_7E1F` shifts a single copy at run time instead.
- Digits and the energizer are 8 rows of 2 bytes (`func_693A`).
- `func_69A1` and `func_7819` erase by ANDing masks.
- `func_7D9A`, `func_7DA9` and `func_804E` move the position in D_000C and D_0010 between a figure's centre and its picture's
  corner. `func_803F` is the reverse of `func_7DA9`, but no instruction calls or jumps to it.
- Bit 7 of each byte selects the colour group: D_001E sets it for a line. `func_6A20` clears it for a figure
  drawn with D_001E at 0, and in colour keeps it set for one drawn with D_001E set.

What is not known: why ten junctions have a second routine for one ghost; and what the cartoons show beyond the
positions and pictures named here.

## Functions

- `ToHowManyPlayers`
- `func_42D0`
- `func_4316`
- `func_4338`
- `func_44E8`
- `func_44F1`
- `func_467C`
- `func_4689`
- `ToChooseKeyboardJoystickMode`
- `func_485F`
- `func_4868`
- `func_52FC`
- `func_5303`
- `func_5306`
- `func_530F`
- `func_531E`
- `func_5331`
- `func_5360`
- `func_5394`
- `func_53BE`
- `func_53CF`
- `func_53E6`
- `func_54D4`
- `func_550A`
- `func_556E`
- `func_55A6`
- `func_5692`
- `func_5695`
- `func_56C3`
- `func_56CF`
- `func_56FD`
- `func_570C`
- `func_5743`
- `func_57BE`
- `func_5839`
- `func_5850`
- `func_58B3`
- `func_58E7`
- `func_58FA`
- `func_5913`
- `func_5933`
- `func_5CE7`
- `func_5CF0`
- `func_5CF6`
- `func_5D3D`
- `func_5D53`
- `func_6113`
- `func_6172`
- `func_61B6`
- `func_693A`
- `func_696A`
- `func_6978`
- `func_699E`
- `func_69A1`
- `func_69E9`
- `func_6A20`
- `func_6A7C`
- `func_6AEB`
- `func_6AFA`
- `func_6AFB`
- … and 152 more: [functions.tsv](functions.tsv), label `core`

## Evidence

- the maze table and its full copy: `func_5331` and `func_6113` in `src/code_5260.s` and `src/code_6113.s`; 248 non-zero
  cells, 244 of them 1 and 4 of them 2
- the strings "READY!" and "GAME OVER" are pictures (D_5890, D_811D in `assets/MANIFEST.json`), drawn by `func_5850` and
  `func_80E3`
- the ghost records and their copy: `func_86FC` and `func_8712` in `src/code_858C.s`
- the junction routines: `func_8C50` in `src/code_8A7D.s` reads D_8CB4 (266 bytes: five words, then 64 junctions of 4
  bytes) and D_8DBE (48 addresses)
- the delays by rank: D_7843 and D_8723 in `assets/MANIFEST.json`, read by `func_7861` and `func_8763`
- the bonus values: D_6CD4, read by `func_6CB2` in `src/code_6CB2.s`