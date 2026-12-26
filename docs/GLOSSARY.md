# Glossary

The game's own words come from its strings; the others name what the code does, with the function that shows it.

| Term | Meaning | Evidence |
|---|---|---|
| rank | the level number, D_0055; 1 at the start (or 1-21 chosen, or 0 typed as 00), plus 1 when a maze is cleared; the speed, bonus and frightened-time tables are read by it | the string "RANK NUMBER? (1-21)"; `func_6CF4`, `func_6D1E` |
| cartoon | a short scene shown between ranks, three in all | the string "CARTOON NUMBER? (1-3)"; `func_8155` |
| demo | the demonstration game the title page plays, with Pac-Man's moves read from D_47DA; D_00E8 is set during it | the string "OR <SPACE> TO GO BACK TO DEMO."; `func_4689`, `func_7861` |
| Points | the word drawn after the dot's and energizer's values on the title page | the picture D_450A; `func_44F1` |
| dot | a maze cell holding 1: 10 points | `func_6113`, `func_7AAC` |
| energizer | a maze cell holding 2, one near each corner: 50 points, and the ghosts become frightened | `func_57BE`, `func_7AAC`, `func_6D60` |
| maze table | 32 bytes for each column of cells, cells 6 pixels apart, at D_61CA+$70 | `func_6113`, `func_7A6B` |
| junction | an 8-byte record at D_760A: a place where a figure can turn, with the junction reached in each direction | `func_75F1`, `func_7861`, `func_8763` |
| direction | 0 down, 1 up, 2 right, 3 left | `func_6F77`, `func_8874` |
| ghost | one of four figures moved by the game, each a 20-byte record; one that reaches Pac-Man kills him unless it is frightened | `func_86EA`, `func_8B34`, `func_8B9D` |
| frightened | a ghost's state after an energizer (D_0078): slower, drawn in another picture, and eaten for 200-1600 points | `func_6D60`, `func_88A2`, `func_8B9D` |
| eyes | a ghost's state after it is eaten (D_0079): it returns to the ghost house on its own way | `func_8B9D`, `func_8C50` |
| ghost house | the box in the middle of the maze that the ghosts leave by the door at x $8B, row $47 | `func_8988`, `func_8A7D` |
| direction list | each ghost's page in $0800-$0BFF holding the directions it takes at the next junctions; a byte with bit 7 set asks for a choice | `func_6E79`, `func_8C50` |
| junction routine | one of 48 routines in `src/code_8E1E.s` that return a ghost's direction at a junction; four serve the 30 corners, and the others each serve one junction and compare the ghost's position with a target | `func_8C50`, D_8CB4, D_8DBE |
| bonus item | the picture shown under the ghost house after 64 dots and energizers and every 96 after; its value grows with the rank | `func_6A7C`, `func_6CB2` |
| colour group | bit 7 of a hi-res byte, which selects one of two pairs of colours | `func_5CF6`, `func_88A2` |
