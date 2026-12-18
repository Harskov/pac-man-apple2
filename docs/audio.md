# audio

The game makes sound with the speaker alone. Each sound is a run of clicks: each read of SPKR toggles the speaker, and the time
between two reads sets the pitch.

`func_7BAC` (`src/code_7AAC.s`) plays one tone: four clicks, D_0005 delay loops apart. `func_7BBC` plays a list of such
delays, ended by 0, and plays nothing in the demonstration game. The game's short sounds are lists:

| Routine | List | Plays when |
|---|---|---|
| `func_7BDC` | $30, $1C | a dot is eaten |
| `func_7C45` | $40, $40, $40, $30 | an energizer is eaten |
| `func_7BE6` | D_7BED | a ghost is eaten |
| `func_7C61` | D_7C68 | the bonus item is eaten |
| `func_7C82` | one of D_7C8F | each picture of Pac-Man's death |
| `func_7CF0` | D_7C9D | the scene of `func_858C` |
| `func_7C51` | 80 tones of delay $20 | the extra life |

`func_7CF7` (`src/code_7CF0.s`) plays one note of a tune: a number of clicks that the caller stores in its own operand,
with a longer wait between clicks. `func_7D0D` plays a tune as pairs of delay and length, and reads the input between
notes. `func_7D38` plays the opening tune at D_7D3F before the first turn of a game.

The key Ctrl-S turns the sound off and on. `func_6F77` flips bit 4 of the address in `func_7BAC`'s and `func_7CF7`'s
`bit SPKR` instructions. That changes $C030 (SPKR) to $C020 (TAPEOUT), the cassette output, which the speaker does not
play, and back.

## Functions

- `func_7BAC`
- `func_7CF7`

## Evidence

- `bit SPKR` in `func_7BAC` and `func_7CF7`, and the Ctrl-S ($93) compare in `func_6F77` that changes both operands (`src/code_6E79.s`)
- the callers: `func_7AAC` calls `func_7BDC` and `func_7C45`; `func_7124` calls `func_7C51`; `func_5659` calls `func_7D38`
