# Pac-Man — Game Design Document

| | |
|---|---|
| **Document** | Game Design Document (GDD), retrospective |
| **Game** | Pac-Man (Apple II) |
| **Version** | 1.2, 2026-12-26 |
| **Status** | Final |
| **Coverage** | 234 of 234 game functions matched; last name pass 2026-12-26T07:26:15Z |
| **Source of truth** | The matched source in `src/` and the original's records. Where this document and the source disagree, the source wins |

| Version | Date | Change |
|---|---|---|
| 0.1 | 2026-12-19 | Skeleton |
| 0.2 | 2026-12-19 | First full Draft covering all 17 sections from 229 of 233 matched functions, decoded tables, and unmarked art renders |
| 1.0 | 2026-12-20 | all 233 functions read; real speeds, frightened and release times, the demo's fixed course and the junction routines measured on a processor model; cartoons, splash logo, READY! and bonus screens corrected |
| 1.1 | 2026-12-26 | Audited again by three readers: corrected the flash, the bonus item's time and loss, the scripted routes, the tunnel, the speeds of 10.3 and the death burst; added the popup that shows more than it pays, the leftover bytes and rank 15's counter |
| 1.2 | 2026-12-26 | Coverage of all 234 functions, with func_803F as unused code; after three independent readers: the joystick's slower game, the demo's leftover score slots, the routes that the end of the frightened time leaves alone, the junction figure counted both ways, the lo-res screen before the logo and the colour groups |

**Contents.** [1 About this document](#1-about-this-document) · [2 One-page design](#2-one-page-design) · [3 Game concept](#3-game-concept) · [4 Core gameplay](#4-core-gameplay) ·
[5 Player character and controls](#5-player-character-and-controls) · [6 Systems](#6-systems) · [7 Gameplay elements](#7-gameplay-elements) · [8 Bosses](#8-bosses) ·
[9 Story](#9-story) · [10 Level design](#10-level-design) · [11 User interface](#11-user-interface) · [12 Art direction](#12-art-direction) ·
[13 Audio](#13-audio) · [14 Technical summary](#14-technical-summary) · [15 Design analysis](#15-design-analysis) · [16 Open questions](#16-open-questions) ·
[17 References](#17-references)

---

## 1. About this document

This document records the finished design of the 1983 Atari Apple II release of Pac-Man from the matched source in `src/`
and the original data blocks listed in `assets/MANIFEST.json`. It is written for designers, porters and students of the
game who need exact rules, timings, layouts and quirks without reading 6502 assembly first. All 234 functions are matched.

Every statement carries one of four certainty levels:

| Label | Meaning | Where it comes from |
|---|---|---|
| **Implemented** | The game does this. Unlabelled statements are at this level | The matched source in `src/` and the original's data blocks |
| **Stated** | The game's own text says this; the code may or may not do it | Prompts, title text and embedded strings |
| **Derived** | Calculated from implemented values; nobody has measured it | Arithmetic shown with its inputs |
| **Inferred** | A reading of intent by the writer of this document | Rules, tables and layout patterns |

**Not play-tested.** Nobody has played the game for this document, on an Apple II or in an emulator. Timings and audio
pitches are Derived from 6502 instruction cycle counts. Where a figure says "counted on a processor model", the
program's own instructions were executed on a model of the 6502 alone, with no player at the controls, and their cycles
were added up at 1.022727 MHz. These counts are for keyboard mode unless the text names the joystick, which changes the
speed of the game (§10.3). Routes are read from the maze and junction tables. Difficulty is reported as speeds, timers
and release counts rather than measured feel.

**Left out on purpose.** Market analysis, budget, schedule, team and monetisation sections belong to a studio proposal; no
record of them exists on the disk, so none is invented. No screenshots or pixel art copies appear here, because this
repository publishes no game assets. Diagrams are Mermaid source and plain-text mock-ups, not rendered images.

**Companion pages.** Each technical subject keeps one home and is linked here rather than repeated.

| Subject | Page |
|---|---|
| Boot, memory map, main loop | [ARCHITECTURE.md](../ARCHITECTURE.md) |
| Data blocks and binary formats | [FORMATS.md](../../FORMATS.md) |
| Soft switches, ROM calls and vectors | [PLATFORM.md](../../PLATFORM.md) |
| Terms and definitions | [GLOSSARY.md](../GLOSSARY.md) |
| Each function's purpose | [functions.tsv](../functions.tsv) |
| Core gameplay routines | [core.md](../core.md) |
| Platform and input routines | [platform.md](../platform.md) |
| Speaker audio routines | [audio.md](../audio.md) |

---

## 2. One-page design

**Hook.** Guide Pac-Man through a single wrap-around maze to eat all 248 dots and energizers while avoiding four pursuing
ghosts, turning the tables with corner energizers across up to five hot-seat players and escalating ranks.

| Fact | Value |
|---|---|
| Platform | Apple II (6502, DOS 3.3 disk, hi-res page 1 graphics, text page 2 menus, 1-bit speaker) |
| Genre | Maze chase arcade action |
| Players | 1 to 5 alternating hot-seat turns (`HowManyPlayers`, `D_0051`) |
| Controls | Keyboard (default A/Z/Left/Right, or four custom keys), Apple II analog joystick (`PADDL0`/`PADDL1`), or annunciator/button adapter (`func_6FD0`) |
| Maze size | 1 maze layout: 244 dots, 4 corner energizers (248 cells), 64 junctions, 1 horizontal side tunnel |
| Progression | Ranks starting at 1 (secret menu selects 1–21); speed tables cap at rank 15, energizers stop working at rank 21, bonus table caps at rank 26; 3 intermission cartoons |
| Lives | 3 starting lives per player; 1 extra life awarded once at 10,000 points (`func_7124`) |
| Win / lose | Endless score chase; clearing all 248 cells advances to the next rank (`func_6CF4`); losing all lives across all players ends the game (`func_6EC3`) |
| Save / high score | RAM only; 6-digit BCD high score resets to 0 when the program reloads (`MainProgramStart`) |

```mermaid
flowchart TD
    A["Splash screen and Title screen"] --> B["Title chase and Demo game"]
    S["Keyboard or joystick prompt, once after loading"] --> A
    B -->|Demo Pac-Man caught| A
        A -->|Space| C
    B -->|Space| C["How Many Players 1-5"]
    C -->|Digit, then Space| A
    C -->|Ctrl-V then Ctrl-C| D["Rank 1-21 or Cartoon 1-3"]
    D --> C
    C -->|Digit, then Return| E["Draw maze and Opening tune"]
    E --> F["Play turn: eat dots, evade or eat ghosts"]
    F -->|All 248 cells eaten| G["Cartoon after ranks 2, 5, 9, +13"]
    G --> H["Advance rank and refill maze"]
    H --> F
    F -->|Caught by unfrightened ghost| I["Death animation and lose 1 life"]
    I -->|Any player has lives| J["Switch to next live player"]
    J --> F
    I -->|No lives left| K["GAME OVER"]
    K --> A
```

**Design pillars (Inferred).**

1. **Tight one-screen maze readability.** Every turn takes place on one hi-res screen with the maze centred between five
   player score slots and the high score, keeping all four ghosts, all remaining dots and the bonus item visible at once.
2. **Escalating tempo without changing the arena.** The maze geometry never changes; instead, rising ranks shorten
   Pac-Man's and the ghosts' delays and, with a few exceptions, the ghost-house release timers, and raise the bonus
   value. The frightened time falls unevenly: it rises again at ranks 7, 11, 15, 18 and 20 (§10.2).
3. **Predictable ghost pursuit with corner relief.** Ghosts switch between timed scatter phases (targeting four distinct
   corners) and chase phases (targeting Pac-Man through per-junction decision routines), rewarding memorized routes and
   timed energizer use.

---

## 3. Game concept

This section summarises what the game is, how a turn plays from the player's side, its defining features, and its platform
context.

### 3.1 Introduction

Pac-Man on the Apple II is a single-binary home conversion of the maze-chase arcade game, carrying the title-screen notice
"1983 Atari Inc." (`ResetHandler`, `D_434F`) and an unreferenced copyright string for Atari, Inc. dated 1983 in `D_4064`.
The program moves itself into RAM at $4027, asks the player to choose keyboard or joystick input once at start-up
(`ChooseKeyboardJoystickMode`), and then loops between a striped logo splash screen, a character introduction and chase
sequence, an automated demonstration game, and active play for one to five players.

### 3.2 Description

You guide Pac-Man, a white circle with an opening and closing mouth, around a blue-walled maze filled with 244 small white
dots and 4 flashing corner energizers. Your goal on every rank is to eat every dot and energizer in the maze while staying
out of reach of four colour-coded ghosts: orange Shadow, violet Speedy, white Bashful and green Pokey.

A new game opens with a short melody. Before each turn READY! appears below the central ghost house. Pac-Man starts directly
below the house facing left, Shadow starts just outside the house door, and the other three ghosts bounce inside the box
before stepping out one by one. You steer Pac-Man along the corridors, turning at any of 64 junctions or reversing direction
mid-corridor at any time. On the keyboard you can press a direction early: Pac-Man remembers the last key and takes the turn
when he reaches a junction that allows it. Passing through the open side tunnel halfway down the maze wraps you across from
one edge to the other at full speed, while a ghost in it moves at about half speed.

Eating a dot scores 10 points and pauses Pac-Man slightly; eating one of the four flashing energizers scores 50 points and,
on ranks 1 through 20, turns every ghost blue except a pair of eyes, and reverses those outside the house. While the ghosts
are blue, they slow down and head toward their corner targets; catching one freezes the maze briefly, displays 200, 400, 800
or 1600 points in place, and sends the ghost back to the house as a pair of fast-moving eyes. Before the blue state expires,
the ghosts flash white to warn you. On the ranks where it is short, the first white comes within 0.3 s, and on some of them
the ghosts are white before they are blue (Derived, §6.3).

After you eat 64 dots and energizers, and a second time after 96 more (160 eaten in total), a rank-specific bonus item
appears below the ghost house for about 10 to 13 seconds, or 15 to 17 from rank 23 on (Derived, §6.2). Eating it scores
between 100 and 5,000 points. Clearing all 248 dots and energizers pauses the maze, plays one of three short animated
cartoons after ranks 2, 5 and 9 (and every 13 ranks thereafter), and starts the next rank, usually with faster movement or
tighter timers. If an unfrightened ghost comes nearer than 6 pixels to you along the same row or column, you are caught:
Pac-Man's mouth opens upward until he folds away, a small burst marks the spot, and you lose one of your three lives (a
fourth is awarded at 10,000 points). In a multi-player game, your remaining dots and score are saved in RAM and play passes
to the next player with lives remaining.

### 3.3 Key features

- **One to five hot-seat players** (`HowManyPlayers`), each keeping an independent score, rank, life count, bonus counter
  and 896-byte dot layout in RAM (`func_53BE`, `func_5394`).
- **Customizable keyboard or analog joystick** (`ChooseKeyboardJoystickMode`, `NormalOrCustomizedKeyboard`), plus silent
  toggle via Ctrl-S and pause via Esc (`func_6F77`).
- **Three animated intermission cartoons** (`func_8155`: `func_81AE`, `func_83D0`, `func_8486`) shown between ranks.
- **Hidden operator/cheat menu** (`RankOrCartoonNumber`), opened from the player-count screen with Ctrl-V followed by
  Ctrl-C, letting the player start at any rank from 1 to 21 or watch any of the three cartoons directly.
- **Automated title chase and demonstration mode** (`func_4689`, `D_47DA`) that plays the maze silently while showing
  GAME OVER until Space is pressed.
- **A bonus sprite that interrupts the key** (`D_6AFE` entry 23 at $6C8E), displaying "HAL" over four small box-like
  glyphs for 5,000 points on rank 23, between the keys of ranks 13–22 and of rank 24 on.

### 3.4 Genre, platform and audience

Pac-Man is a single-screen arcade maze-chase game built for the Apple II family running DOS 3.3. It uses only built-in Apple
II hardware — hi-res graphics page 1 ($2000–$3FFF), text and lo-res page 2 ($0800–$0BFF), the keyboard, the speaker, the
paddles, one button and three annunciators of the game port, the cassette output (the silent stand-in for the speaker, §13)
and the Monitor ROM's text routines — and it writes nothing to disk. No target audience statement is recorded on the disk.

---

## 4. Core gameplay

This section traces the player's objectives at each scale, the exact win and lose conditions, the screen-to-screen flow,
and the title-screen and demonstration attract sequence.

### 4.1 Objectives

- **Immediate:** Navigate corridors, collect nearby dots (10 points) and energizers (50 points), and avoid unfrightened
  ghosts.
- **Tactical:** Time corner energizers to turn ghosts frightened (200, 400, 800 and 1,600 points, 3,000 for all four) and
  intercept the bonus item under the ghost house before its timer expires, a ghost catches Pac-Man or the last dot is eaten
  (100–5,000 points).
- **Rank goal:** Eat all 248 items in the maze (244 dots plus 4 energizers, counted down in `D_0056`) to trigger rank
  advancement (`func_6CF4`).
- **Session goal:** Reach 10,000 points for the single extra life (`func_7124`) and set the highest 6-digit BCD score in
  RAM (`D_0000`–`D_0002`, `func_7091`).

### 4.2 Win and lose states

- **No final victory screen exists.** Clearing rank N increments the 8-bit rank byte `D_0055` (`func_6CF4`), refills all
  248 cells (`func_531E`), redraws the screen (`func_5659`), resets actor positions (`func_53E6`), and re-enters the
  main loop (`func_530F`) without showing READY!. From the last dot to the first step of the next rank that takes about
  4.2 s at rank 1, of which 2.8 s is a pause in which Pac-Man and the ghosts stand still in the eaten maze (Derived:
  4,320,200 cycles counted on a processor model; 11 × 255 × 1,014 of them are the pause); a cartoon adds its own length
  (§6.5). After rank 255, `D_0055` wraps to 0.
- **Losing a life:** When an unfrightened, non-eyes ghost comes nearer than 6 pixels to Pac-Man on the same x or y coordinate
  (`func_8B34`), `func_8B9D` erases all four ghosts, plays the six-frame death animation (`func_7EC0`), and decrements the
  active player's life counter (the low 7 bits of `D_0058`). If the player's low 7 bits reach 0, `D_0058` is cleared to 0
  (discarding any unused extra-life flag in bit 7).
- **Turn rotation and Game Over:** After a death, `func_8B9D` saves the player's maze (`func_5394`) and 8-byte state
  (`func_53BE`), then searches forward cyclically from player `D_0050 + 1` (wrapping past `D_0051` to 1) for the next player
  with `D_0058` nonzero. If found, that player's maze (`func_5360`) and state (`func_53CF`) are restored and play resumes at
  `func_5306`. A single player moves again about 5.9 s after the catch (Derived: 6,035,100 cycles counted on a processor
  model: 0.75 s until the ghosts are erased, 0.76 s with Pac-Man alone and still, 0.93 s of animation, then the redrawn maze,
  READY! and the wait of §11.3). If no player has lives left, `func_6EC3` clears any active bonus item, draws GAME OVER
  (`func_80E3`), sets the demo flag `D_00E8` to 1, pauses for 48 calls to `func_6CE8` with X = 100 (Derived: 48 × 100 ×
  1,014 = 4,867,200 cycles, ~4.76 s at 1.022727 MHz), and jumps to `ResetHandler`.

### 4.3 Game flow

1. **Boot (`RelocateProgram`, `MainProgramStart`):** Relocates the program by +$3000 to $4027, clears high score to 0,
   sets colour mode (`D_001D` = 1) and demo flag (`D_00E8` = 1), installs `ResetHandler` on `SOFTEVEC`, `NMIVEC` and
   `IRQADDR`, and calls `ToChooseKeyboardJoystickMode`, which jumps to `ChooseKeyboardJoystickMode`.
2. **Input setup (`ChooseKeyboardJoystickMode`, `NormalOrCustomizedKeyboard`):** Runs once at program start (not
   repeated on Reset or Game Over). Prompts for keyboard (1) or Apple joystick (2), storing 0 or 1 in `D_00F5`. Choosing
   keyboard prompts for normal or customized keys; pressing C lets the player assign four distinct keys for left, right,
   up and down by patching `func_6F77`'s compare immediates. The prompt refuses only a key that is already chosen. It
   accepts Ctrl-S and Esc, but `func_6F77` acts on these two first: Ctrl-S only switches the sound, and Esc pauses the
   game and steers only when Esc is also the key that ends the pause. Any key other than C keeps the default keys.
3. **Splash screen (`ResetHandler` → `func_52BB`):** Displays a plain lo-res page 2 filled with $DD (colour 13, yellow)
   while it draws the giant two-line PAC / MAN logo (`D_4A7A`) onto hi-res page 1, which takes about 1.9 s (Derived:
   counted on a processor model), switches to hi-res page 1, and waits 11 delays of `func_6CE8` with X = 250 (Derived:
   11 × 250 × 1,014 = 2,788,500 cycles, ~2.73 s at 1.022727 MHz) unless Space is pressed.
4. **Title screen (`ResetHandler`) and title chase (`func_4689`):** Draws the cast table, point values, title, copyright
   and "Press Space bar" prompt, then runs the automated chase scene. Pressing Space at any point during the splash screen,
   title glyph draw (`func_4338`), title chase (`func_4689`) or demo game jumps from `func_6F77` through `ToHowManyPlayers`
   to `HowManyPlayers`.
5. **Player select (`HowManyPlayers`):** Prompts for 1–5 players (`D_0051`). Before a digit is typed, Ctrl-V followed by
   Ctrl-C opens `RankOrCartoonNumber`. After a digit, only Return and Space act: Return starts a new game (`func_52FC`)
   and Space goes to `ResetHandler`. The count cannot be changed once typed.
6. **Active play (`func_52FC` → `func_530F`):** Resets all players (`func_54D4`), plays the opening tune once (`func_7D38`),
   shows READY! (`func_5850`), places Pac-Man and ghosts (`func_53E6`), and loops `func_530F` (`func_7861`, `func_86EA`,
   `func_6A7C`, `func_570C`).

### 4.4 Attract mode and demonstration

The attract loop has three phases and repeats until Space is pressed. One full loop lasts about 62 s (Derived: 63,189,700
cycles counted on a processor model from one `ResetHandler` to the next, at 1.022727 MHz):

1. **Logo splash (`func_52BB`):** Displays the striped PAC / MAN graphic for ~2.73 s (Derived) or until Space.
2. **Title cast and chase (`ResetHandler`, `func_4689`):** Reveals the four ghosts beside their names, dot/energizer
   values and copyright line, then starts a horizontal chase at row $68. Pac-Man (`D_0060` = $8D, delay 32) moves left
   ahead of all four ghosts (`D_0084`–`D_00C0` at x = $B1, $C1, $D1, $E1; delay 24) while a flashing energizer blinks at
   ($4B, $67). When Pac-Man crosses x < $4F, all four ghosts turn frightened (`D_008C`/`D_00A0`/`D_00B4`/`D_00C8` = 1),
   their delay slows to 64, and Pac-Man reverses right (`D_0062` = 2) to eat them in sequence, displaying 200, 400, 800 and
   1600 (`D_0068` doubling in BCD: 2 → 4 → 8 → $16 → $32). When `D_0068` reaches $32, `func_4689` initializes `gPointer_1B`
   to `D_47DA`, sets `D_00E8` = 1 and `D_0055` = 1, and launches the demo maze (`func_5303`).
3. **Demo game (`func_5303` with `D_00E8` = 1):** Draws the full rank-1 maze with GAME OVER displayed under the ghost
   house (redrawn each Pac-Man step by `func_58B3` so ghosts do not leave holes in it). No opening tune or sound effects
   play (`func_5659`, `func_7BBC`; one exception stands below), no points are added, and no bonus item spawns
   (`func_7AAC` skips `D_0057`). At every junction, `func_7861` increments `gPointer_1B` and reads the next scripted
   direction from the 71-byte table `D_47DA` (starting at offset +1 because `inc gPointer_1B` runs before the load).
   When a ghost catches Pac-Man, `func_8B9D` runs the death animation and jumps back to `ResetHandler`. A ghost eaten in
   the demo always shows 200, because `func_8B9D` leaves before it doubles `D_0068`. The demo normally plays out the
   same way every time: Pac-Man eats 127 cells, two of them energizers, and one ghost, and is caught about 36 s after
   play starts (Derived: 36,873,000 cycles counted on a processor model in three successive loops, each with the same
   result; drawing the maze and the wait before play take another 1.4 s). With the joystick chosen he takes the same
   course in 35.6 s, and the full loop lasts 61.3 s (Derived: counted the same way). The screen shows the scores that
   stand in memory, since only a new game clears them (`func_54D4`), in as many slots as the last digit typed at the
   player prompt, which counts even when Space follows it (`D_0051`). A slot beyond the last game's number of players
   shows an older game's score. When no game since loading has had that many players, it shows whatever the memory held
   before ($0308–$0327); if those bytes read as an unused extra life and 10,000 points, the extra-life tone sounds once
   (`func_550A`, `func_7124`). The header that flashes is that of the player who moved last (`D_0050`), even when his
   slot is not drawn. One leftover can change the course: `func_54D4` clears the pending eat pause `D_00F3`, and the
   demo does not call it. When a game ends, when Reset is pressed, or when Space leaves the demo within two steps of
   eating a dot, `D_00F3` carries over into the next demo unless a new game comes between. A value of 2 puts Pac-Man out
   of step, and he is caught after about 20.5 s with 88 cells eaten (Derived: counted the same way).

---

## 5. Player character and controls

Pac-Man has a single playable form (`D_0060`–`D_006D`). This section documents all input sources, control bindings, and
movement figures.

### 5.1 Player form and states

Pac-Man is a 10×10-pixel lit figure stored in a 3-byte × 10-row hi-res sprite block (`func_6A20`, drawn offset by -4, -4
from centre `(D_0060, D_0061)`). He has no alternate forms or power-ups beyond the global frightened state of the
ghosts. While moving, `D_0066` advances once per 2-pixel step and selects a 4-step mouth cycle (`func_79A4`: step 0 =
closed circle, steps 1 and 3 = half-open, step 2 = wide-open) oriented in his current direction `D_0062` (0 = down, 1 =
up, 2 = right, 3 = left). When stopped against a wall at a junction, `func_7861` forces `D_0066` = 2 (wide-open mouth)
and turns him to face the wanted direction, even when that way is a wall too. With the joystick centred there is no
wanted direction (`D_0063` = $80), and he keeps the way he faces.

### 5.2 Controls

`func_6F5E` polls keyboard input (`func_6F77`) first on every call regardless of mode, then polls either the annunciator
adapter (`func_6FD0`) when `D_00F5` = 0 or the analog joystick (`func_7041`) when `D_00F5` = 1. Because `func_7041` always
returns with the carry clear, in joystick mode its result ($80 when centred) immediately overwrites `D_0063` on every poll;
direction keys therefore have no effect in joystick mode, and only Ctrl-S, Esc and Space act from the keyboard. In keyboard
mode (`D_00F5` = 0), `func_7861` polls input on every pass of the main loop (`func_530F`); in joystick mode (`D_00F5` = 1),
`func_7861` polls input only when Pac-Man's delay `D_0059` reaches 0 (once per delay expiry), keeping the 99-iteration
paddle timing loop (`func_701E`) from slowing every idle pass.

The two modes also differ in memory. In keyboard mode `D_0063` keeps the last direction key until another is pressed, so
a key pressed between junctions is used at the next junction that allows it, or at a later one. In joystick mode a turn
depends only on where the stick stands at the junction. Between junctions the stick is read before every step, and the
opposite way reverses him at once. `func_53E6` resets the wanted direction to left at the start of every turn and then
reads the input once, so in joystick mode the stick replaces it at once.

| Input | Source | Default binding | Action |
|---|---|---|---|
| Move up | `func_6F77` (`KBD`) | A ($C1), customizable | Sets wanted direction `D_0063` = 1 |
| Move down | `func_6F77` (`KBD`) | Z ($DA), customizable | Sets wanted direction `D_0063` = 0 |
| Move left | `func_6F77` (`KBD`) | Left arrow / Ctrl-H ($88), customizable | Sets wanted direction `D_0063` = 3 |
| Move right | `func_6F77` (`KBD`) | Right arrow / Ctrl-U ($95), customizable | Sets wanted direction `D_0063` = 2 |
| Toggle sound | `func_6F77` (`KBD`) | Ctrl-S ($93) | Flips bit 4 of `SPKR` ($C030 ↔ $C020 `TAPEOUT`) in `func_7BAC` and `func_7CF7` |
| Pause / resume | `func_6F77` (`KBD`) | Esc ($9B) | Waits in a tight loop until any key is pressed; that resuming key is also checked as Space/direction |
| Start / exit attract | `func_6F77` (`KBD`) | Space ($A0) | During attract/demo (`D_00E8` ≠ 0), jumps to `HowManyPlayers` |
| Analog joystick | `func_701E`, `func_7041` | `PADDL0` (X), `PADDL1` (Y), range 0–99 | Below 28 ($1C) = left/up; 68 ($44) or above = right/down; 28–67 = centre ($80, no turn). Checks the opposite direction on the current axis first, then both directions on the perpendicular axis; never checks the current direction (holding the stick in the current direction returns $80) |
| Switch adapter | `func_6FD0` | `BUTN0` across 4 `AN0`–`AN2` states, lookup `D_700E` | Single active bit maps mask 1 → down (0), 2 → up (1), 4 → right (2), 8 → left (3); any other mask returns invalid |
| Menu confirm / back | `HowManyPlayers` (`RDKEY`) | 1–5, Return ($8D), Space ($A0) | Selects player count, starts game, or returns to splash/demo |
| Secret menu | `HowManyPlayers` (`RDKEY`) | Ctrl-V ($96) then Ctrl-C ($83) | Opens `RankOrCartoonNumber` (choose C + 1–3 for cartoon, or any other line + 1–21 for starting rank) |

### 5.3 Movement figures

- **Step size:** 2 hi-res pixels per move (`func_7861`, `func_7B2F`). Cells are spaced 6 pixels apart (3 steps per cell).
- **Base delay (`D_7843`+$E):** Indexed by rank capped at 15 (`func_6D1E`): 9 passes at rank 1; 8 at rank 2; 7 at ranks
  3–4; 6 at ranks 5–8; 5 at ranks 9–12; 4 at ranks 13+.
- **Ghost-state delay compensation (`func_7861`):** Before storing `D_0059`, `func_7861` adds +1 if ghost 2 (`D_0098`+8)
  is frightened, +1 if ghost 4 (`D_00C0`+8) is frightened, -1 if ghost 1 (`D_0084`+9) is eyes, and -1 if ghost 3
  (`D_00AC`+9) is eyes. (Inferred: compensates for changes in main-loop duration when frightened ghosts move less often and
  eyes move more often on a timerless 6502.)
- **Dot-eating pause (`func_7AAC`, `D_7A8C`):** Eating any dot or energizer adds `D_7A8C`[rank] passes immediately to
  `D_0059` and loads `D_00F3` from `D_7A8C`+$10[rank] (2 at ranks 1–6, 1 at ranks 7–14, 0 at ranks 15+), which adds +1 pass
  to each of the next `D_00F3` steps. Because `func_7AAC` executes `clc` before calling `func_6D1E` rather than after,
  `cmp #$0F` inside `func_6D1E` leaves the carry set for ranks 15 and above, so `adc D_0059` adds 1 instead of 0. The
  effective immediate pause is therefore 2 at ranks 1–4, 1 at ranks 5–10, 0 at ranks 11–14, and 1 at ranks 15+; every rank
  therefore has an eat pause (ranks 11–14 still apply the 1-step `D_00F3` pause, and ranks 15+ apply the 1-pass carry
  pause).
- **Close-ghost slowdown (`func_8B34`):** From rank 5 on (`D_0055` ≥ 5), whenever an active ghost (normal or frightened)
  moves while it is on the same x or y as Pac-Man and nearer than 10 pixels, `func_8B34` uses the ghost's direction
  (`D_0072`) to check bit 1 of Pac-Man's coordinate perpendicular to the ghost's travel (`D_0061` when the ghost moves
  horizontally, `D_0060` when it moves vertically). When that bit is 0, `func_8B34` adds +1 to `D_0059`; because this runs
  on each move of each qualifying ghost, it can add more than 1 pass during a single Pac-Man delay cycle.
- **Cornering and reversing:** Between junctions, entering the exact opposite of `D_0062` (`D_0063` XOR `D_0062` = 1)
  reverses Pac-Man immediately (`func_7861`). Perpendicular turns occur only on exact junction coordinates (`D_760A`). If
  the wanted direction is blocked by a wall ($FF in the junction record), Pac-Man continues straight if open, or stops.
- **Side tunnel (`func_7B2F`):** Entering left from junction $1A (`x` = $5F, `y` = $59) or right from junction $1D (`x` =
  $B9, `y` = $59) sets `D_0069` = 1. Pac-Man wraps from `x` = $DD to $3D (moving right) and from `x` = $3B to $DB (moving
  left) with no speed penalty.

---

## 6. Systems

This section details the game's core rules: main-loop pacing, maze consumption and bonus spawning, ghost AI and timers,
scoring and turn management, cartoons, and the hurt matrix.

### 6.1 Loop timing without a hardware clock

The main loop `func_530F` has no vertical-blank sync or hardware timer. Each pass calls `func_7861` (Pac-Man), `func_86EA`
(all four ghosts), `func_6A7C` (bonus item) and `func_570C` (energizer and player-label flash). Every mover keeps a 1-byte
countdown (`D_0059` for Pac-Man, `D_0080` per ghost) decremented by 1 per pass; action occurs only when a countdown hits 0.
Secondary clocks (`func_6A7C` bonus duration, `func_58B3` player-label flash) tick once per expiry of Pac-Man's delay
`D_0059` (by testing `D_0059` = 1), and `func_808C` (scatter/chase mode timer) ticks inside `func_7861` at the same rate;
all three keep running even while Pac-Man stands stopped against a wall, because `func_7861` still calls `func_808C` and
reloads `D_0059`. The frightened countdown (`D_00E1`/`D_00E2`) is a single shared counter inside `func_8763` decremented
whenever any of the four ghosts' delays reaches 0 (including ghosts inside the house and eyes).

Because nothing waits for a clock, a pass takes longer when more figures move in it. So the game's real speed depends on the
rank's delays and on the cost of a pass, which §10.3 gives in seconds and pixels.

### 6.2 Maze cells, energizers and bonus items

- **Maze table (`D_61CA`+$70):** 28 columns × 32 rows ($380 = 896 bytes), copied from the master table `D_61CA`+$3F0 by
  `func_5331`. `func_6113` draws 27 columns, 0–26 (x = $3B to $D7, stepping by 6 while x < $DD), and rows 1–30 (stepping by
  6 from $0B). No cell in column 27 is nonzero: the 244 dots (value 1) and 4 energizers (value 2) occupy columns 1–26 and
  rows 1–29.
- **Eating cells (`func_79FD`, `func_7A5F`, `func_7AAC`):** Pac-Man tracks his current cell `(D_006A, D_006B)` and sub-cell
  pixel offset `(D_006C, D_006D)` in {0, 2, 4}. Eating triggers at offset 2 moving right/down (checking `cell + 1`) and
  offset 4 moving left/up. Clearing a cell decrements `D_0056` (248 down to 0) and `D_0057` (bonus counter).
- **Energizer flashing (`func_570C`):** Every 81 passes (`D_5733` = 80 for all ranks 0–15; `func_570C` tests for 0
  before decrementing, so 80 decrements plus the reload pass equal 81 passes), `func_570C` alternates erasing
  (`func_5743`) and redrawing (`func_57BE`) whichever of the four corner cells ($625D, $6271, $657D, $6591) remain
  nonzero. Eating an energizer in a game calls `func_5743` immediately, which erases every energizer still in the maze,
  so the others go dark too until a later flash draws them again.
- **Bonus item (`func_6A7C`, `func_79CD`, `func_6CB2`):** `D_0057` starts at 64 ($40) at the beginning of each maze
  (`func_531E`, `func_54D4`). When `D_0057` reaches 0 (after 64 eaten dots/energizers), `func_6A7C` loads the rank's
  sprite address and duration from `D_6AFE` (rank capped at 26), reloads `D_0057` to 96 ($60) so a second bonus spawns
  after 160 eaten items, and sets `D_00E7` = 1. (Because a maze holds 248 items and 64 + 96 + 96 = 256 > 248, at most
  **two** bonus items appear per rank.) The code does not test whether the first item is still there: 96 cells take at
  least 288 Pac-Man steps, and from rank 7 on an item stays for 304 expiries or more, so the second can come due while
  the first is showing, and then takes its place with a full timer. While `D_00E7` = 1, the bonus item is drawn at
  column $13, row $66 (`func_6EDA`) and counts down 16-bit timer `D_005A`/`D_005B` (256 to 512 Pac-Man delay expiries by
  rank). That is about 11 s at rank 1 (Derived: 256 × 9 passes × 4,924 cycles ÷ 1,022,727, with the pass costs of
  §10.3), about 10 s at rank 13 (352 × 4 × 7,130) and about 15 s from rank 23 on (512 × 4 × 7,715), for a Pac-Man who
  eats nothing meanwhile and with no ghost frightened, since frightened Ghosts 2 and 4 lengthen his delay (§5.3). Each
  dot adds its eat pause and its sound: along the demo's route, without sound, an item that appeared after 64 cells and
  was not picked up stayed 12.4 s at rank 1, 10.9 s at rank 13 and 17.0 s at rank 23 (Derived: counted on a processor
  model, with 32 to 63 cells eaten meanwhile). Pac-Man eats it (`func_79CD`) when `D_0061` = $6B and `D_0060` is in
  $8A–$8D; `D_00E7` changes to 2, the timer resets to 48 ($30) Pac-Man delay expiries to display the score value
  (`D_6CD4`[rank] × 100) at ($91, $68), and `func_6CB2` awards the points and plays `func_7C61`. When the timer hits 0,
  `func_6AEB` erases the area and clears `D_00E7`. A bonus item is lost when a ghost catches Pac-Man or the maze is
  cleared while it is showing: `func_53E6` clears `D_00E7` in both cases. After a catch `D_0057` keeps its count towards
  the second item; a new maze starts it at 64 again.

### 6.3 Ghost AI, modes and house release

Four ghosts (`D_0084`, `D_0098`, `D_00AC`, `D_00C0`, indexed `D_00E0` = 1–4) are updated in reverse order (4 down to 1) on
every pass of `func_86EA`.

- **Ghost identities (`ResetHandler`, `D_434F`, `func_88A2`):**

| Record (`D_00E0`) | Title-screen name / nickname | Colour (odd x) | Start position | Scatter/fright target (`D_8CB4`) |
|---|---|---|---|---|
| 1 (`D_0084`) | Shadow / Inky | Orange | ($8B, $47), outside door | ($C9, $19) upper right |
| 2 (`D_0098`) | Speedy / Pinky | Violet | ($7F, $5D), house left | ($51, $19) upper left |
| 3 (`D_00AC`) | Bashful / Blinky | White | ($8B, $55), house middle | ($51, $87) lower left |
| 4 (`D_00C0`) | Pokey / Clyde | Green | ($99, $5D), house right | ($C9, $87) lower right |

- **House release (`func_53E6`, `func_8988`):** Ghost 1 starts outside the house facing left on a 14-step scripted
  opening route copied from `D_8A44` (`func_6E79`). Ghosts 2, 3 and 4 start inside (`D_0081` = 1), bouncing between rows
  $55 and $5D until their per-rank release countdown `D_0082` (loaded from `D_5446`+$5E, +$6E, +$7E) reaches 0. The
  countdowns are 48 moves for Ghost 3 at rank 1 and 4 at ranks 14–15, 112 down to 8 for Ghost 2, and 144 down to 4–10
  for Ghost 4. Ghost 3 passes the door first, then Ghost 2, then Ghost 4, at rank 13 too, where Ghost 4's countdown ends
  first. With Pac-Man left idle, they reach the spot above the door, ($8B, $47), about 2.7, 6.1 and 8.4 s after the turn
  starts at rank 1, and all three within 1 s at rank 15 (Derived: cycles counted on a processor model). When `D_0082`
  reaches 0 inside the house, `func_8988` writes the exit path and immediately checks `D_00E9` at that moment: if it is
  set, in scatter mode or while the ghosts are frightened, it appends the ghost's 13-step scripted exit route, found
  through `D_8A3A` (`func_6EA5` copies 16 bytes, and the $FF after step 13 ends the route); if it is 0, in chase mode,
  it appends a left turn (`3, $FF`) into live AI. When the ghost later reaches ($8B, $47), `func_8988` redraws the house
  door (`func_8A7D`), initializes its junction and cell state, and clears `D_0081`. Every switch that the mode timer
  makes (`func_808C`) and every energizer on ranks 1–20 cuts a scripted route short: `func_80C1` writes the reversed
  direction and an $FF over the rest of the list of each ghost outside the house, and live AI takes over at its next
  junction. The end of the frightened time switches to chase too, but `func_6D49` reverses no ghost and leaves the
  routes as they are. In a rank 1 turn with Pac-Man idle, the first switch still finds 1, 10 and 4 steps waiting for
  Ghosts 1, 2 and 3 (Derived: read on a processor model).
- **Scatter and chase alternation (`func_808C`, `func_80C1`):** Turn start sets scatter (`D_00E9` = 1) for 160 ($A0) Pac-Man
  delay expiries (`func_53E6`). Each time the 16-bit timer `D_00EA`/`D_00EB` hits 0, `func_808C` reverses every outside
  ghost (`func_80C1`) and flips `D_00E9`: normal chase (`D_00E9` = 0) lasts 600 ($0258) Pac-Man delay expiries, and
  subsequent scatter phases (`D_00E9` = 1) last 140 ($008C) expiries. However, because `func_6D60` reloads `D_00EA`/`D_00EB`
  to 1,028 ($0404) on an energizer and `func_6D49` switches `D_00E9` to 0 (chase) without reloading the timer when
  frightened mode expires, the chase phase that follows a frightened period lasts whatever remains of those 1,028 expiries
  rather than 600. At rank 1, with Pac-Man idle and no ghost eaten, that was about 37 s (Derived: counted on a processor
  model). The timer also runs while ghosts are frightened, which shows at rank 15 (§15.3). At rank 1 the three lengths are
  about 6.9 s, 26 s and 6.1 s (Derived: 160, 600 and 140 × 9 passes × 4,924 cycles ÷ 1,022,727), and at rank 15 about 4.8 s,
  18 s and 4.2 s (× 4 passes × 7,715 cycles). These hold while Pac-Man eats nothing. Eating stretches them, because the
  timer counts his steps: along the demo's route, without sound, the first scatter lasted 7.9 s at rank 1 and 5.2 s at rank
  15 (Derived: counted on a processor model).
- **Junction AI (`func_8C50`, `src/code_8E1E.s`):** When a ghost's direction list reaches an $FF sentinel at a junction,
  `func_8C50` looks up a routine index in `D_8CB4`+$A (`junction × 4 + (D_00E0 - 1)`) and calls the routine in `D_8DBE`
  with current direction in A and target `(X, Y)` — either Pac-Man's `(D_0060, D_0061)` in chase mode, or the ghost's
  corner from `D_8CB4` in scatter or frightened mode. There are 48 routines. The 30 junctions with two exits are
  corners, and four routines serve them: each returns the exit the ghost did not come in by and reads no target. The
  other 34 junctions have three or four exits, and each has a routine of its own (those of $17 and $18 run the same
  code), which compares the target with the ghost's position and with fixed coordinates of the maze. Of the exits other
  than the one the ghost came in by, such a routine picks the one whose next step ends nearest to the target in 94% of
  the cases. Counted against every exit, it does so in 83%. It never picks a wall (Derived: each shared routine executed
  on a processor model for every way in and a grid of 754 target points, 81,432 cases, with Pac-Man facing left and
  outside the tunnel; distance is columns plus rows).
- **Pac-Man's direction and the tunnel (`func_9073`, `func_90B7`):** At 12 junctions ($21, $22, $25, $26, $2A, $2C, $2D,
  $2F, $33, $3A, $3D, $3E) the answer also depends on the way Pac-Man faces (`D_0062`), in a few percent of the cases. While
  Pac-Man is in the side tunnel (`D_0069` = 1), a ghost that comes to a tunnel junction, $1A or $1D, from the maze side goes
  into the tunnel after him, whatever its target. This holds in scatter and frightened mode too, but not for a pair of eyes,
  which turns up at both junctions on its way home, nor for a ghost with steps of a scripted route left, which follows them.
- **Ten junctions with an odd ghost out (`D_8CB4`+$A):** At 10 of those 34 junctions one ghost has a second routine:
  Ghost 1 at $0C; Ghost 2 at $08, $1A, $25; Ghost 3 at $21, $2C, $3E; Ghost 4 at $0A, $14, $1E. At $1E, $25, $2C and $3E
  the second routine never returns what the shared one does, so that ghost always leaves by another exit than the others
  would. At $3E that is often the way it came: Ghost 3, coming down, turns back up in 494 of the 754 cases. Ghost 4's
  routine at $14 turns it back in 145, and the shared routine at $26 turns any ghost back in 105. At $0A and $14 it
  differs in 89% and 76% of the cases, and at the other four in 9% to 28% (Derived: the same count). So ghosts that
  chase in a line separate at these points. That this is their purpose is Inferred.
- **Frightened state (`func_6D60`, `func_8763`, `func_88A2`, `func_8B9D`):** Eating an energizer on ranks 1–20 sets `D_0078`
  = 1 on every non-eyes ghost, resets the ghost-eat value `D_0068` to 2 (200 points), sets `D_00E4` = 1, loads the shared
  frightened counter `D_00E1`/`D_00E2` from `D_6DEE`+1 (total moves across all four ghosts combined, including in-house
  ghosts and eyes — e.g. 352 at rank 1 is roughly 88 moves per ghost), sets the mode timer `D_00EA`/`D_00EB` to $0404
  (1,028) and `D_00E9` = 1, and reverses outside ghosts (`func_80C1`). On ranks 21 and above, `func_6D60` returns
  immediately with no effect. While frightened, ghosts use their slower delay (`D_8723`+$20) and target their `D_8CB4`
  scatter corners; no routine of the game reads a random number. When `D_00E2` = 0 and `D_00E1` < $80 (the final 128 shared
  ghost moves), `func_88A2` flashes the ghost white whenever bit 4 of `D_00E1` is 0 (alternating every 16 shared ghost
  moves). At rank 1 the count falls below 128 about 2.5 s before the end of the 6.8 s, but its first 16 moves are still
  blue, so the first white comes 2.2 s before the end. At ranks 6, 8, 9, 10, 12, 13, 14, 17, 18 and 19 the count starts
  below 128. At ranks 6, 10, 12, 13 and 14 the ghosts are blue for 16 shared moves and turn white 0.2 to 0.3 s after the
  energizer. At ranks 8, 9, 18 and 19 they are white from their first move and blue only after 16. At rank 17 every move
  is white, so a ghost never shows blue there unless another is eaten, which adds 16 moves (all Derived: counted on a
  processor model). The white picture is Bashful's own (`$A616`), so in a white phase all four ghosts look like Bashful, and
  a Bashful that has come back from being eaten looks like a flashing ghost while he can catch Pac-Man. Eating a frightened
  ghost adds a rank-indexed extension (`D_6DEE`+$2B: 48 shared ghost moves at rank 1 down to 16 at ranks 8–15) to
  `D_00E1`/`D_00E2`, freezes the maze for about 0.2 s to show the score popup (`func_7DB8`; Derived: 0.21 s, or 0.25, 0.29
  and 0.33 s with one, two and three pairs of eyes out, counted on a processor model) while still advancing any existing
  eyes (`func_805D`), and turns the eaten ghost into eyes (`D_0079` = 1, `D_0078` = 0). When `D_00E1`/`D_00E2` reaches 0,
  `func_6D49` ends frightened mode for all ghosts and sets `D_00E9` = 0 (chase).
- **Eyes returning home (`func_8C50`, `func_8763`):** Eyes use the fast delay table `D_8723`+$30 (4 down to 1) and
  follow the fixed 64-byte homing table at `D_9E74`+$4EC. Upon reaching junction $17 or $18 above the door, the ghost
  clears `D_0079`, sets `D_0081` = 1, teleports inside the house (`func_6D30`), and receives a short exit path
  (`func_6DA1`) to re-enter the maze without waiting for a release timer. It comes back as a normal ghost, even while
  the others are still blue: only another energizer turns it blue again.
- **Ghost speed quirks (`func_8763`):** Turning to a new direction at a junction (when not eyes) replaces `D_0080` with
  `D_8723`+$10 (19 at rank 1 down to 5 at rank 15). For a normal ghost this is slower than straight travel (10 down to 4),
  but the same replacement applies to a frightened ghost, where from rank 2 on `D_8723`+$10 is shorter than the frightened
  delay `D_8723`+$20 (e.g. rank 2: 17 vs 18; rank 5: 13 vs 16; rank 15: 5 vs 7; both are 19 at rank 1), so turning speeds a
  frightened ghost up. This replacement also overwrites both the per-ghost +1 offset and the tunnel doubling computed just
  before the junction check. Entering the side tunnel (`D_007A` = 1) otherwise doubles `D_0080` (`asl D_0080`). On
  corridors where bit 1 of the ghost's perpendicular coordinate is 0, `func_8763` adds 0 to Ghosts 1 and 2 and +1 to Ghosts
  3 and 4, making Ghosts 1 and 2 slightly faster than Ghosts 3 and 4.
- **Dot restoration (`func_895F`):** Because ghost sprites are erased with a 3-byte × 10-row mask (`func_699E`), `func_88A2`
  calls `func_895F` whenever a ghost finishes leaving a cell to redraw any remaining dot (value 1) in that cell. It does not
  redraw an energizer (value 2): one that a ghost has walked over stays dark until the next flash draws it (§6.2).

### 6.4 Scoring, lives and multiplayer turns

Scores are stored as three BCD bytes (up to 999,999, after which the score starts again from 0 because nothing reads the
last carry; `D_0052`–`D_0054` active player, `D_0000`–`D_0002` high score) and drawn right-to-left without leading zeros
(`func_70F5`), so a new score shows a single 0. `func_7091` updates the high score whenever the active player's score is
greater than or equal to `D_0000`–`D_0002` and then calls `func_7124`, which awards 1 extra life once when `D_0054` ≥ $01
(10,000 points) and bit 7 of `D_0058` is set, playing the extra-life tone (`func_7C51`). Each player starts with `D_0058` =
$83 (3 lives, extra-life flag set).

| Action | Points | Source |
|---|---|---|
| Eat dot | 10 | `func_7AAC` |
| Eat energizer | 50 | `func_7AAC` |
| Eat 1st / 2nd / 3rd / 4th ghost per energizer | 200 / 400 / 800 / 1,600 (one exception: §15.3, item 12) | `func_8B9D`, `D_0068` doubled in BCD |
| Eat bonus item (ranks 1–13+) | 100, 300, 500, 500, 700, 700, 1,000, 1,000, 2,000, 2,000, 3,000, 3,000, 5,000 | `func_6CB2`, `D_6CD4` |

### 6.5 Cartoons

After clearing a maze, `func_6CF4` calls `func_8155`, which checks `D_0055` before incrementing it: rank 2 plays Cartoon 1
(`func_81AE`), rank 5 plays Cartoon 2 (`func_83D0`), and rank 9 plays Cartoon 3 (`func_8486`). Above rank 9, `func_8155`
repeatedly subtracts 13 (`$0D`), so the three cartoons repeat after ranks 15, 18, 22, 28, 31, 35, and so on (every 13
ranks). All three cartoons are silent and use Ghost 1 on a blank screen (`func_8189`). They last about 5.5, 4.2 and 8.0 s
(Derived: 5,586,000, 4,336,000 and 8,200,600 cycles counted on a processor model):

1. **Cartoon 1 (`func_81AE`):** Orange Ghost 1 (delay 29) chases Pac-Man (delay 32) left across row $7A until Pac-Man
   crosses x < $21. After a short pause (8 calls to `func_6CE8` with X = 100, Derived: 8 × 100 × 1,014 = 811,200 cycles,
   ~0.79 s at 1.022727 MHz), a 19×19-pixel lit giant Pac-Man (in a 4-byte × 20-row block, `func_8259`, `D_82D8`, delay
   6, starting at x = 0) chases Ghost 1 (delay 7, starting at x = $38) back to the right until giant Pac-Man reaches x =
   $A0, without catching it. The ghost has its ordinary picture but shows blue, because it now stands on even columns
   instead of odd ones (§12.1).
2. **Cartoon 2 (`func_83D0`):** Orange Ghost 1 (delay 33) chases Pac-Man (delay 40) left past a 2×6-pixel white vertical
   peg at x = $80–$81, y = $7C–$81. From x = $79 to $73, Ghost 1 slows to delay 160, and each step adds a short vertical
   bar (`func_83D0`), so the orange hem of the ghost stretches back to the peg. At x = $71 the stretched hem disappears,
   two short lines at x = $74 and $76 leave a white torn corner on the ghost, and an orange scrap stays at the peg until
   the peg is next drawn. The ghost stands still while Pac-Man exits left at x < $10.
3. **Cartoon 3 (`func_8486`):** Orange Ghost 1 (delay 33) chases Pac-Man (delay 38) left with a white patch at the lower
   right corner of its hem. The patch is a 3-pixel line at `D_0070` + 3, y = $7D–$7F, which the code draws anew after
   each step and erases with the ghost, so nothing stays behind on the screen. Both figures disappear when Pac-Man
   passes x = $20. After a pause (8 calls to `func_6CE8` with X = 100, Derived: 811,200 cycles, ~0.79 s at 1.022727
   MHz), Pac-Man (starting at x = $10, delay 34) chases a small undulating ribbon-like figure (`D_854A`, two alternating
   3-byte × 10-row frames starting ahead at x = $37, delay 39) to the right until Pac-Man reaches x = $B0. He does not
   catch it.

### 6.6 Who can be hurt by what

Collision detection (`func_8B34`, called from `func_88A2` for each non-eyes ghost) triggers when a ghost and Pac-Man share
either exact x (`D_0060` = `D_0070`) or exact y (`D_0061` = `D_0071`) and differ by less than 6 pixels on the other axis.
The test runs each time a ghost moves, not when Pac-Man does. All figures stand on odd columns and rows and move by 2, so it
fires at a distance of 0, 2 or 4 pixels. No other hazard exists in the maze.

| Threat / object | Pac-Man (normal) | Ghost (normal) | Ghost (frightened) | Ghost (eyes) | Ghost (in house) |
|---|---|---|---|---|---|
| Ghost (normal, outside) | Kills Pac-Man (`func_8B9D` → `func_7EC0`); loses 1 life | No effect | No effect | No effect | Cannot meet |
| Ghost (frightened, outside) | Safe; Pac-Man eats ghost for 200–1,600 pts (`func_8B9D`) | No effect | No effect | No effect | Cannot meet |
| Ghost (eyes) | Safe; `func_88A2` skips `func_8B34` when `D_0079` ≠ 0 | No effect | No effect | No effect | No effect |
| Ghost (inside house) | Safe; `func_88A2` returns before `func_8B34` when `D_0081` ≠ 0 | No effect | No effect | No effect | No effect |
| Maze walls / ghost door | Blocks movement (`func_7861`); no damage | Blocks via junction table | Blocks via junction table | No door opens; eyes erased at $17/$18 and placed inside house (`func_6D30`) | Passes it on its way out; door redrawn when it reaches ($8B, $47) |
| Side tunnel wrap | Safe; wraps horizontally (`func_7B2F`) | Safe; slows to half speed (`func_8763`) | Safe; slows to half speed | Safe; slows to half speed | Cannot reach |

---

## 7. Gameplay elements

Every interactive element in the maze is present from rank 1, except the rank-specific bonus item graphics that unlock as
ranks rise.

| Element | First rank | Count per maze | Behaviour | Source |
|---|---|---|---|---|
| Maze walls | Rank 1 | 142 lines (72 H, 70 V) | Drawn once per turn in blue (`D_5DBF`+$1AA); movement is constrained by the 64-junction graph `D_760A` | `func_5D53`, `func_75F1` |
| Ghost-house door | Rank 1 | 1 (2 horizontal lines, rows $4D–$4E, x $87–$93) | Orange above white when the turn starts; redrawn whenever a ghost leaves the house, in orange or green (§15.3); impassable to Pac-Man | `func_8A7D`, `func_8988` |
| Dot | Rank 1 | 244 | 2×2 white square; awards 10 points, plays 2-tone chirp, adds eat pause on every rank, counts toward bonus and rank clear | `func_6172`, `func_7AAC` |
| Energizer | Rank 1 | 4 (corners: cells (1,3), (1,23), (26,3), (26,23)) | 4×4-pixel lit white blob (in a 2-byte × 8-row block) flashing every 81 loop passes; awards 50 points and triggers frightened mode on ranks 1–20 | `func_570C`, `func_6D60` |
| Side tunnel | Rank 1 | 1 (row $59, junctions $1A and $1D) | Wraps Pac-Man and ghosts between x = $3B/$3D and $DB/$DD; doubles a ghost's delay | `func_7B2F`, `func_8A9C` |
| Bonus item | Rank 1 | Up to 2 spawns (after 64 and 160 cells eaten) | Appears below ghost house for 256–512 Pac-Man delay expiries, or until Pac-Man is caught or the maze is cleared (§6.2); 9 distinct sprites across ranks 1–26; worth 100–5,000 points | `func_6A7C`, `D_6AFE`, `D_6CD4` |
| Shadow / Inky (Ghost 1) | Rank 1 | 1 | Orange; starts outside house door; targets Pac-Man in chase, upper-right ($C9,$19) in scatter/fright; unique AI at junction $0C | `D_0084`, `D_8CB4` |
| Speedy / Pinky (Ghost 2) | Rank 1 | 1 | Violet; starts left side of house (2nd out); targets upper-left ($51,$19) in scatter/fright; unique AI at junctions $08, $1A, $25 | `D_0098`, `D_8CB4` |
| Bashful / Blinky (Ghost 3) | Rank 1 | 1 | White; starts centre of house (1st out); targets lower-left ($51,$87) in scatter/fright; unique AI at junctions $21, $2C, $3E | `D_00AC`, `D_8CB4` |
| Pokey / Clyde (Ghost 4) | Rank 1 | 1 | Green; starts right side of house (3rd out); targets lower-right ($C9,$87) in scatter/fright; unique AI at junctions $0A, $14, $1E | `D_00C0`, `D_8CB4` |

---

## 8. Bosses

Not applicable: Pac-Man has no boss encounters or set-piece stages. Every rank uses the same four ghosts and the same
maze, scaling difficulty through speed, frightened duration, release timers and bonus-item tables.

---

## 9. Story

This game has no written narrative or ending. Its entire cast and framing appear on the title screen (`ResetHandler`,
`D_434F`), which introduces the four antagonists under the heading "Character / Nickname": Shadow (Inky), Bashful (Blinky),
Speedy (Pinky) and Pokey (Clyde). The three wordless cartoons between ranks (`func_8155`) provide brief slapstick beats: a
giant Pac-Man turning the chase back on the ghost; the ghost catching its hem on a small peg and tearing it; and the ghost,
with a white patch on its hem, chasing Pac-Man off before Pac-Man chases a small wiggly ribbon back across the screen. No
text story, dialogue or credits roll exists on the disk.

---

## 10. Level design

The Apple II binary holds no structured level record format, so every table in
this section is written directly from the matched loaders (`func_5331`, `func_5D53`, `func_6A7C`, `func_6D60`, `func_7861`,
`func_8763`, `func_53E6`, `func_8155`) and their rank-indexed data blocks.

### 10.1 Structure

Every rank plays inside one identical symmetrical maze (`D_5DBF`+$1AA walls spanning x = $38–$E2, y = $05–$BA;
`D_61CA`+$3F0 cell grid of 244 dots and 4 energizers; `D_760A` graph of 64 junctions spanning x = $41–$D7, y = $0B–$B3).
Player entry is identical on every rank (`D_5446`, `func_53E6`): Pac-Man enters at x = $8B (139), y = $8F (143), cell
column 13, row 23, facing left, directly beneath the central T-block and ghost house. Rank (`D_0055`, starting at 1, or
at the rank chosen in `RankOrCartoonNumber`: 1–21, or 0 when "00" is typed, §15.1) changes seven sets of parameters:
Pac-Man's delay and eat pause, the ghosts' four speed delays, ghost-house release timers, frightened duration and
eat-ghost extension, bonus-item sprite/duration/value, the close-ghost slowdown threshold (rank 5+), and intermission
cartoon triggers.

### 10.2 Beat chart

Because ranks 1 through 26 span all distinct table entries (speed caps at 15, frightened ends at 21, bonus caps at 26), the
beat chart lists every rank where at least one parameter or event changes. Frightened time and its eat-ghost extension are
in shared ghost moves across all four ghosts combined (`D_00E1`/`D_00E2`, §6.3); bonus duration is in Pac-Man delay
expiries (`D_005A`/`D_005B`).

| Rank | Bonus item (value, duration) | Pac-Man / Ghost normal delay | Frightened time, shared moves (+eat ext.) | Ghost release (G3 / G2 / G4) | What is new / event after clear |
|---|---|---|---|---|---|
| 1 | Cherries (100, 256) | 9 / 10 | 352 (+48) | 48 / 112 / 144 | Baseline speed; eat pause 2 + 2 |
| 2 | Strawberry (300, 256) | 8 / 9 | 256 (+32) | 40 / 80 / 112 | Faster actors; Cartoon 1 after clear |
| 3 | Peach/Orange (500, 256) | 7 / 8 | 256 (+32) | 32 / 48 / 64 | Faster actors; faster ghost release |
| 4 | Peach/Orange (500, 256) | 7 / 8 | 192 (+24) | 32 / 48 / 64 | Shorter frightened time; eyes delay drops from 4 to 3 |
| 5 | Apple (700, 288) | 6 / 7 | 192 (+24) | 16 / 20 / 24 | Close-ghost slowdown activates (`func_8B34`); eat pause 1 + 2; Cartoon 2 after clear |
| 6 | Apple (700, 288) | 6 / 7 | 64 (+24) | 16 / 20 / 24 | Sharp drop in frightened time |
| 7 | Melon/Grapes (1,000, 304) | 6 / 7 | 256 (+24) | 8 / 16 / 20 | Longer frightened reprieve; eat pause 1 + 1 |
| 8 | Melon/Grapes (1,000, 304) | 6 / 7 | 80 (+16) | 8 / 16 / 20 | Shorter frightened time and eat extension |
| 9 | Galaxian (2,000, 320) | 5 / 6 | 80 (+16) | 5 / 14 / 18 | Faster actors; eyes delay drops to 2; Cartoon 3 after clear |
| 10 | Galaxian (2,000, 320) | 5 / 6 | 64 (+16) | 5 / 14 / 18 | Shorter frightened time |
| 11 | Bell (3,000, 352) | 5 / 6 | 192 (+16) | 8 / 16 / 16 | Immediate eat pause drops to 0 (0 + 1); longer frightened reprieve |
| 12 | Bell (3,000, 352) | 5 / 6 | 64 (+16) | 8 / 16 / 18 | Shorter frightened time; Ghost 4 release rises to 18 |
| 13 | Key (5,000, 352) | 4 / 5 | 64 (+16) | 8 / 8 / 4 | Pac-Man's shortest delay (4), and his top real speed (§10.3); Ghost 4 release drops to 4 |
| 14 | Key (5,000, 352) | 4 / 5 | 64 (+16) | 4 / 8 / 10 | Eyes reach top speed (1); Ghost 3 release 4 |
| 15 | Key (5,000, 352) | 4 / 4 | 65,535 (+16) | 4 / 8 / 9 | Ghosts match Pac-Man's delay (4); eat pause 1 + 0 (carry quirk, §5.3); anomalous $FFFF fright timer; Cartoon 1 repeats |
| 16 | Key (5,000, 352) | 4 / 4 | 176 (+16) | 4 / 8 / 9 | Frightened time is 176 |
| 17 | Key (5,000, 352) | 4 / 4 | 16 (+16) | 4 / 8 / 9 | Shortest non-zero frightened time (16 moves) |
| 18–19 | Key (5,000, 352) | 4 / 4 | 48 (+16) | 4 / 8 / 9 | Short frightened time (48); Cartoon 2 repeats after rank 18 |
| 20 | Key (5,000, 352) | 4 / 4 | 176 (+16) | 4 / 8 / 9 | Last rank with frightened ghosts |
| 21–22 | Key (5,000, 352) | 4 / 4 | None (0) | 4 / 8 / 9 | Energizers score 50 pts only; Cartoon 3 repeats after rank 22 |
| 23 | "HAL" sprite (5,000, 512) | 4 / 4 | None (0) | 4 / 8 / 9 | Bonus sprite of this rank only (`$6C8E`); bonus duration rises to 512 |
| 24–26+ | Key (5,000, 512) | 4 / 4 | None (0) | 4 / 8 / 9 | Returns to Key sprite at duration 512; caps at rank 26 (`func_6A7C`) |

### 10.3 Pacing

A lower delay moves a figure more often (each moves 2 pixels every N passes of `func_530F`). Pac-Man begins
slightly faster than the ghosts (delay 9 vs 10), maintains a 1-pass advantage from rank 1 through rank 14, and reaches
parity (4 vs 4) at rank 15, while ghost turning delay falls from 19 down to 5 and ghost-house release intervals collapse
from 48–144 moves to 4–9 moves.

The delays overstate the rise in real speed, because a pass costs more cycles when the figures move in it more often.
The table gives both. Its fastest Pac-Man is at ranks 13 and 14: at rank 15 his delay is the same, the ghosts move more
often, and he is about 7% slower while the ghosts are about 16% faster.

| Rank | Cycles per pass | Pac-Man, pixels per second | Ghosts, pixels per second | Frightened time, seconds |
|---|---:|---:|---:|---:|
| 1 | 4,924 | 46 | 42 | 6.8 |
| 2 | 5,117 | 50 | 44 | 4.7 |
| 3 | 5,426 | 54 | 47 | 4.6 |
| 5 | 5,828 | 58 | 50 | 3.3 |
| 7 | 5,871 | 58 | 50 | 4.2 |
| 9 | 6,403 | 64 | 53 | 1.2 |
| 11 | 6,435 | 64 | 53 | 2.8 |
| 13 | 7,130 | 72 | 57 | 0.8 |
| 14 | 7,160 | 71 | 57 | 0.8 |
| 15 | 7,715 | 66 | 66 | 649 |

All four columns are Derived. The cycles per pass are the mean over 25 s of the demo's route, counted on a processor
model in keyboard mode with catches and frightened mode switched off. A speed is 2 pixels × 1,022,727 ÷ (cycles per pass
× delay), without the eat pauses, the turning delays and the extra pass that Ghosts 3 and 4 get in some corridors
(§6.3). On the demo's route Pac-Man eats 109 to 127 cells in the 25 s and GAME OVER is drawn again at each of his steps,
and both make a pass longer. With both switched off, a pass takes 4% to 7% fewer cycles and every figure is 4% to 8%
faster: 48 pixels per second for Pac-Man at rank 1, 77 at rank 13 and 71 at rank 15. A game on the keyboard also asks
the switch adapter on every pass, which the demo does not, and that makes a pass about 1% longer (`func_6FD0`).

The joystick makes the whole game slower, because `func_701E` counts through its full range before each of Pac-Man's
steps. With little eaten, a pass takes 5% more cycles than on the keyboard at rank 1, 7% at rank 5 and 9% to 10% from
rank 13 on, so Pac-Man makes 45 pixels per second instead of 48 at rank 1 and 70 instead of 77 at rank 13 (Derived:
counted on a processor model in a game with no key pressed and the stick centred). The times that §6.2, §6.3 and §15.3
give for play grow in the same measure.

The frightened time is counted the same way, with Pac-Man standing still and no ghost eaten. A second count of the
cycles per pass, with catches switched off in another routine, gave values within 1% of these, so the last digit of a
speed is not certain. At ranks 16 and 20 the frightened time is 1.7 s, at ranks 18 and 19 0.5 s, and at rank 17 about
0.15 s.

```mermaid
xychart-beta
    title "Movement delay by rank (lower moves more often)"
    x-axis ["R1", "R2", "R3", "R4", "R5", "R6", "R7", "R8", "R9", "R10", "R11", "R12", "R13", "R14", "R15"]
    y-axis "Loop passes per 2-pixel step" 0 --> 12
    line [9, 8, 7, 7, 6, 6, 6, 6, 5, 5, 5, 5, 4, 4, 4]
    line [10, 9, 8, 8, 7, 7, 7, 7, 6, 6, 6, 6, 5, 5, 4]
```

### 10.4 Element schedule

All maze elements (244 dots, 4 energizers, 1 side tunnel, 4 ghosts) are introduced on rank 1. Only bonus-item graphics, the
close-ghost slowdown rule, and cartoons unlock at higher ranks (first appearance in **bold**):

| Rank band | Bonus item | Close-ghost slowdown | Energizer fright | Cartoon after clear |
|---|---|---|---|---|
| 1 | **Cherries** (100) | Off | Active | None |
| 2 | **Strawberry** (300) | Off | Active | **Cartoon 1** |
| 3–4 | **Peach/Orange** (500) | Off | Active | None |
| 5–6 | **Apple** (700) | **Active** (`D_0055` ≥ 5) | Active | **Cartoon 2** (rank 5) |
| 7–8 | **Melon/Grapes** (1,000) | Active | Active | None |
| 9–10 | **Galaxian** (2,000) | Active | Active | **Cartoon 3** (rank 9) |
| 11–12 | **Bell** (3,000) | Active | Active | None |
| 13–20 | **Key** (5,000) | Active | Active (rank 15 anomalous $FFFF) | Repeats every 13 ranks (15, 18) |
| 21–22 | Key (5,000) | Active | **Disabled** (`D_0055` ≥ 21) | Cartoon 3 (rank 22) |
| 23 | **"HAL" sprite** (5,000) | Active | Disabled | None |
| 24+ | Key (5,000) | Active | Disabled | Repeats every 13 ranks |

### 10.5 Level seeds

Because every rank uses the single maze in `D_61CA`+$3F0 and `D_760A`, there is one spatial seed:

- **The Maze (all ranks):** Player starts at ($8B, $8F) below the central ghost house; four energizers sit near the corners
  at pixel coordinates (65, 23), (65, 143), (215, 23) and (215, 143); Ghost 1 starts outside the ghost-house door at ($8B,
  $47) and Ghosts 2–4 start inside at ($7F, $5D), ($8B, $55) and ($99, $5D); the bonus item spawns beneath the house at
  column $13, row $66 (eaten at y = $6B, x = $8A–$8D); the single wrap-around side tunnel links junctions $1A ($5F, $59) and
  $1D ($B9, $59). The idea (Inferred): a symmetric network of loops, where the corner energizers are the places to turn on
  the ghosts and the tunnel at mid-height is an escape route that slows the ghosts, although most that reach its mouths
  follow him in (§6.3).

---

## 11. User interface

The game alternates between full-screen Apple II text page 2 for setup prompts (`func_6F3C`) and full-screen hi-res
graphics page 1 for the splash screen, title screen, cartoons and gameplay (`func_6F2F`). A plain yellow lo-res page 2
covers the time in which the splash logo is drawn (`func_52BB`).

### 11.1 Screens

| Screen | Display mode | Shown by | Inputs and exits |
|---|---|---|---|
| Control mode prompt | Text page 2 | `ChooseKeyboardJoystickMode` | 1 → keyboard prompt; 2 → splash screen (`ResetHandler`) |
| Keyboard customization | Text page 2 | `NormalOrCustomizedKeyboard` | C → assign Left, Right, Up, Down (rejects duplicates) → splash screen; any other key → keep defaults → splash screen |
| PAC / MAN splash | Lo-res page 2, then hi-res page 1 | `func_52BB` | About 1.9 s of plain yellow, then the logo with a ~2.73 s timeout (both Derived), or Space at any time → title screen / `HowManyPlayers` |
| Title & chase | Hi-res page 1 | `ResetHandler`, `func_4689` | Automatic transition to demo after 4 ghosts eaten; Space → `HowManyPlayers` |
| Demo maze | Hi-res page 1 | `func_5303` (`D_00E8` = 1) | Plays until Pac-Man dies → `ResetHandler`; Space → `HowManyPlayers` |
| Player count prompt | Text page 2 | `HowManyPlayers` | 1–5 selects count, then Return → new game (`func_52FC`) or Space → `ResetHandler`; before a digit, Ctrl-V then Ctrl-C → `RankOrCartoonNumber` |
| Rank / cartoon prompt | Text page 2 | `RankOrCartoonNumber` | Line starting with C → 1/2/other plays Cartoon 1/2/3 → `HowManyPlayers`; any other line → 1–21, or "00" for 0 (§15.1), patches starting rank → `HowManyPlayers` |
| Gameplay HUD & maze | Hi-res page 1 | `func_5659` | Play controls, Ctrl-S (mute), Esc (pause), Reset → `ResetHandler` |
| Cartoons 1–3 | Hi-res page 1 | `func_8155` | Automatic return to next rank (or `HowManyPlayers` if invoked from `RankOrCartoonNumber`) |

### 11.2 Play-screen layout mock-up

```text
+--------------------------------------------+
| PLAYER #1   +----------------+  PLAYER #2  |
|         0   | . . . .  . . . |         0   |
|             | o +--+    +--+ o             |
| PLAYER #3   | . . . .  . . . |  PLAYER #4  |
|         0   +---+ .      . +---+       0   |
| HISCORE         . +-door-+ .    PLAYER #5  |
|         0   <     |G2G3G4|     >       0   |
|             +---+ . READY! +---+           |
|             | o . . . P  . . o |           |
| [P] [P]     +----------------+    [Bonus]  |
+--------------------------------------------+
```

### 11.3 In-game display and feedback

- **Score slots (`func_550A`, `D_55C7`, `D_7141`):** Only the active number of players (`1..D_0051`) plus HISCORE (slot 0,
  left middle) are drawn, each with an underlined header and a score of up to six digits directly below. During play,
  `func_58B3` flashes the active player's header on for 9 Pac-Man delay expiries (`D_5903` = 8, toggled on the tick after
  reaching 0) and off for 5 expiries (`ror D_00E5` = 4, toggled on the tick after reaching 0).
- **Spare lives (`func_56CF`):** Drawn in the bottom-left margin at row $B2, starting at x = 9 and stepping right by 12
  pixels (`D_96FA`+$5BE, Pac-Man with his mouth wide open to the right). Because `func_56CF` decrements the life count once
  before drawing, 3 lives show 2 spare icons; none are drawn during demo mode.
- **Current rank indicator (`func_6F13`):** Draws the current rank's bonus item icon at column $21, row $B0 in the
  bottom-right margin (one icon, not a multi-icon history bar).
- **Status messages:** `READY!` (`D_5890`, slanted letters) appears under the ghost house at the start of a game and after
  each death, but not when a cleared maze leads to the next rank (`func_6CF4`). It stays for 8 calls to `func_6CE8` with X =
  255 (Derived: 8 × 255 × 1,014 = 2,068,560 cycles, ~2.02 s at 1.022727 MHz) and is then erased (`func_5850`). `func_53E6`
  then makes 4 such calls more (Derived: 1,034,280 cycles, ~1.01 s) before play starts. A ghost becomes visible only when it
  first moves. `GAME OVER` (`D_811D`) appears in the same spot during demo mode and when all players run out of lives
  (`func_6EC3`).
- **Score popups:** Eating a frightened ghost draws `200`, `400`, `800` or `1600` (stacked two digits over two digits for
  `1600`) at the ghost's position (`func_7DB8`). Eating a bonus item displays its numeric score below the ghost house for
  48 Pac-Man delay expiries (`func_6A7C`).

---

## 12. Art direction

All visuals are drawn on Apple II hi-res graphics page 1 (280×192 pixels, 40 bytes per row, 7 pixels plus 1 colour-group
bit per byte) against a black background cleared to $80 (`func_6F46`). Appearance descriptions below come from unmarked
hi-res renders of the data blocks in `assets/MANIFEST.json`.

### 12.1 Style and colour treatment

- **Splash logo (`D_4A7A`):** Blocky two-line "PAC" / "MAN" lettering filling nearly the whole screen, with the C shaped
  like a right-facing Pac-Man silhouette. Each letter changes its colour group from row to row ($FE and $FF switch it),
  so the letters are filled with thin horizontal stripes of green and orange. In the lower line the stripes of the N are
  one row out of step with those of the M and the A.
- **Maze (`D_5DBF`+$1AA):** Thin single-pixel blue outlines drawn from 72 horizontal and 70 vertical segments on even x
  columns with bit 7 set. Dots are crisp 2×2 white squares (`func_6172`); energizers are 4×4-pixel lit white blobs
  stored in 2-byte × 8-row blocks (`D_61CA`). At first the house door is an orange line above a white one: both are
  drawn in orange, but the lower one lies over the blue top wall of the house, and lit pixels side by side show white
  (§15.3). A violet, green or white ghost clears the colour group of every byte it touches (`func_6A20` with `D_001E` =
  0), so a wall beside it can turn from blue to violet until the ghost moves on. Pac-Man, Shadow, a blue ghost and a
  pair of eyes leave the group as it is, and take the other ghost's group where they share a byte with one.
- **Pac-Man (`D_96E8`, `D_96FA`):** Solid white 10×10-pixel circle and wedge-mouth sprites (stored in 3-byte × 10-row
  blocks, 7 pre-shifted bit alignments). Adjacent lit bits keep Pac-Man white at every horizontal position. When he dies
  (`func_7EC0`), his mouth faces up and widens over the frames until only an upright sliver is left, and the last frame is a
  small burst. The burst takes the colour group of the ghost that caught him (`D_001E`): orange and blue after Shadow, green
  and violet after the other three.
- **Ghosts (`D_9E5C`, `D_9E74`):** Because ghosts start on odd x coordinates and step by 2, alternating vertical pixel
  stripes hold a steady NTSC colour: Shadow is orange (`$A472`, palette 1), Speedy is violet (`$A544`, palette 0), Bashful
  is solid white (`$A616`), Pokey is green (`$A472`, palette 0), and frightened ghosts are blue (`$A3A0`, palette 1) flashing
  solid white (`$A616`). Eaten ghosts shrink to two small white eyes (`$A28E`). An unreachable black-and-white sprite set
  (`D_9E5C` entries 0–4) gives each of the four ghosts a distinct monochrome silhouette instead of colour stripes.
- **Bonus items (`D_6AFE`):** Nine sprites stored in 3-byte × 12-row blocks (lit extents from 5×12 for the key up to 21×12
  for cherries) using both hi-res colour palettes: cherries (orange fruit, green stem), strawberry (orange speckled body,
  green leaves), peach/orange (orange/green striped fruit), apple (orange/blue body with green stem), melon/grapes (green
  rounded fruit with stem), Galaxian flagship (white/orange/blue vertical ship), bell (white body with orange at the top,
  the right edge and the clapper), key (white/blue notched key), and on rank 23 only, a 13×9-pixel lit text sprite
  displaying "HAL" over four small box-like digits/glyphs (`$6C8E`). In colour, fringes turn the letters violet and the
  glyphs green and white, which hides the word.
- **Title font (`D_450A`+$49):** Custom 7×9-pixel proportional-looking glyph set with mixed upper- and lower-case
  letters (glyphs 1 and 2, y and p, drop 2 pixels as descenders in `func_42D0`). Its one-pixel strokes pick up blue and
  orange fringes.

### 12.2 Asset budget

<!-- gdd:resource-summary -->
| Kind | Count | Frames |
|---|---:|---:|
| bytes | 41 |  |
| fill | 1 |  |
| pointers | 9 |  |
| text | 3 |  |
<!-- gdd:end -->

---

## 13. Audio

The game produces all sound by toggling the Apple II 1-bit speaker (`SPKR`, $C030) in busy-wait loops (`func_7BAC` and
`func_7CF7`), with no background siren during gameplay. Pressing Ctrl-S toggles sound on and off by flipping bit 4 of
the speaker operand in both routines ($C030 ↔ $C020 `TAPEOUT`, `func_6F77`). No sound plays during the three
intermission cartoons or the demonstration game (`D_00E8` ≠ 0), apart from the leftover score slot of §4.4.

Pitch derivations below use the Apple II 6502 clock of 1.022727 MHz:
- `func_7BAC` plays 4 clicks per delay byte N (`D_0005`), with half-period = 9×N + 11 cycles (inner loop
  `dey`/`iny`/`dey`/`bne` = 9×N - 1 cycles plus `ldy` 3, `bit SPKR` 4, `dex` 2, `bne` 3) and Derived frequency =
  1,022,727 / (18×N + 22) Hz.
- `func_7CF7` plays L clicks per note (N, L) with half-period = 31×N + 11 cycles and Derived frequency = 1,022,727 / (62×N +
  22) Hz. The inner loop adds three `pha`/`pla` pairs (21 cycles), and both of its branches jump back across a page
  boundary, which costs one cycle more each time.

| Sound / tune | Routine & data | Trigger | Stop condition | Pitch / loop parameters (Derived at 1.022727 MHz) |
|---|---|---|---|---|
| Opening tune | `func_7D38` → `func_7D0D`, `D_7D3F` | Once per new game, before the first turn (`func_5659`, `D_00F4` = 0) | Ends after 29 note pairs (zero terminator) | Delays 46–87 (~356 down to ~189 Hz), lengths 32–160 clicks, 30-unit pause (`func_7D7B`) per note; Derived total ~5.03 s (4,265,628 cycles of clicks, the sum of length × (31×N + 11), + 29 × 30 × 1,014 of pauses); 5.11 s with the joystick, which `func_7D0D` reads after each note |
| Eat dot | `func_7BDC` (`@L_7BE3`) | Each dot eaten in active play (`func_7AAC`) | Ends after 2 entries ($30, $1C) | Two 4-click chirps: ~1,154 Hz ($30) then ~1,944 Hz ($1C) |
| Eat energizer | `func_7C45` (`@L_7C4C`) | Each energizer eaten in active play (`func_7AAC`) | Ends after 4 entries ($40, $40, $40, $30) | Three ~871 Hz tones ($40) rising to ~1,154 Hz ($30) |
| Eat ghost | `func_7BE6`, `D_7BED` | Each frightened ghost eaten (`func_7DB8`) | Ends after 87 entries | Rising sweep from delay $50 (~700 Hz) down to $10 (~3,299 Hz) |
| Eat bonus item | `func_7C61`, `D_7C68` | Bonus item eaten (`func_6CB2`) | Ends after 25 entries | Rising 3-step tone from $70 (~502 Hz) through $69 and $60 to $50 (~700 Hz) |
| Extra life | `func_7C51` | Reaching 10,000 points (`func_7124`) | Ends after 80 repeats of delay $20 | Steady ~1,710 Hz tone (80 × 4 = 320 clicks) |
| Pac-Man death | `func_7C82`, `D_7C8F` (entries 6 down to 1) | Each of the 6 death animation frames (`func_7EC0`) | Ends after frame 1 sound finishes | Six lists in turn, $7C9D up to $7CE4: the first rises in pitch, the next four fall, and the last is a short high burst (delays $20 down to $03) |
| Unused scene tone | `func_7CF0`, `D_7C9D` | Called only by unreachable `func_858C` (shares data with death frame 6) | Ends after 18 entries ($20 down to $12) | Rising chirp ~1,710 Hz to ~2,956 Hz |

---

## 14. Technical summary

Full memory maps, soft-switch tables and binary formats live in [ARCHITECTURE.md](../ARCHITECTURE.md),
[FORMATS.md](../../FORMATS.md) and [PLATFORM.md](../../PLATFORM.md).

| Aspect | Fact |
|---|---|
| Target media | Single 5.25-inch DOS 3.3 disk (volume 100); Applesoft greeting RUNNER runs BNPACMAN (custom DOS abbreviation BN for BRUN) |
| Program footprint | 27,136 bytes loaded at $1000; 39-byte loader (`RelocateProgram`) copies 113 pages by +$3000 and enters `MainProgramStart` at $4027 |
| Code inventory | 234 functions (5,429 instructions, 11,126 bytes), all matched, 54 data blocks, 21 self-modifying operands |
| Display | Hi-res page 1 ($2000–$3FFF, 280×192) for play and title; text page 2 ($0800–$0BFF) for setup prompts (reused during play for the four ghosts' direction lists) |
| Timing | No hardware timer or VBL sync; software delay loops (`func_6CE8`, `func_7BAC`, `func_7CF7`) and main-loop pass counters (`D_0059`, `D_0080`) |
| Input | Keyboard (`KBD`/`KBDSTRB`, Monitor `RDKEY`/`GETLN1`), analog joystick (`PTRIG`, `PADDL0`, `PADDL1`), and 4-state `AN0`–`AN2`/`BUTN0` switch reader (`func_6FD0`) |
| Persistence | None; high score and per-player mazes live in RAM only |
| Reset behaviour | `SOFTEVEC`, `NMIVEC` and `IRQADDR` all point to `ResetHandler` with `PWREDUP` check byte set, restarting the splash/title loop without rebooting DOS |

---

## 15. Design analysis

This section compares the game's own prompts against its code, catalogues dead code and unread data on the disk, highlights
subtle behaviours a port should preserve, and offers an inferred design assessment.

### 15.1 Stated against implemented

| Game text (Stated) | Implemented behaviour |
|---|---|
| Title screen pairs **Shadow / Inky** (Ghost 1) and **Bashful / Blinky** (Ghost 3) (`D_434F`, `ResetHandler`) | Ghost 1 (orange, outside house) is labelled Shadow / Inky and Ghost 3 (white, inside house) is labelled Bashful / Blinky — swapping the traditional arcade nicknames Blinky and Inky between Shadow and Bashful |
| `NormalOrCustomizedKeyboard`: "NORMAL OR CUSTOMIZED KEYBOARD (N/C)?" (`D_4A01`) | Checks only for C ($C3); pressing **any** key other than C accepts the normal defaults without validating for N |
| `RankOrCartoonNumber`: "RANK OR CARTOON?" / "RANK NUMBER? (1-21)" / "CARTOON NUMBER? (1-3)" (`D_41DC`) | Any input whose first byte is not C enters rank selection, which reads only the low four bits of the first two keys: a letter counts as a digit (a single O gives rank 15), "123" gives rank 12, and a number above 21 leaves the rank as it was; inside cartoon selection, 1 plays Cartoon 1, 2 plays Cartoon 2, and **any other character** plays Cartoon 3; inside rank selection, typing a single "0" is rejected, but typing two digits "00" passes the `< 22` check and patches the starting rank to 0 (reading index 0 of all rank tables, including bonus sprite address `$0000` with table duration 0, which wraps on decrement to 65,536 ticks). §15.3, item 7, gives the rest of rank 0 |
| `BlackWhiteOrColor`: "BLACK & WHITE OR COLOR? (B / C)" (`D_4886`) | The prompt and full black-and-white rendering path (`D_5DBF` B&W walls, `D_9E5C` B&W ghost sprites, `D_001D` = 0) are implemented, but `ToChooseKeyboardJoystickMode` jumps directly over `BlackWhiteOrColor` to `ChooseKeyboardJoystickMode`, locking the game into colour mode (`D_001D` = 1) |
| `HowManyPlayers`: "OR <SPACE> TO GO BACK TO DEMO." (`D_427C`) | Space does not resume the demo: it jumps to `ResetHandler`, which shows the splash, the title page and the chase again before a new demo starts, about 22 s later (Derived: 12.0 s to the chase and 10.0 s of chase, counted on a processor model) |

### 15.2 Content that exists but is not used

- **Black-and-white display mode (`BlackWhiteOrColor`, `D_4886`, B&W tables):** Unreachable because
  `ToChooseKeyboardJoystickMode` jumps past `BlackWhiteOrColor` (`src/code_4821.s`). Leaves unused the B&W prompt text
  (`D_4886`), the 142-line B&W wall table (`D_5DBF` first 426 bytes), and five monochrome ghost pictures, one frightened and
  one for each ghost (`D_9E5C` entries 0–4; entry 5 is the pair of eyes that the colour game draws as well).
- **Fourth intermission cartoon (`func_858C`, `func_7CF0`, `func_8173`):** Unreachable (`func_8155` dispatches only to
  Cartoons 1–3). Draws an empty crossroads of eight blue wall lines with Pac-Man at the centre ($81, $57) and all four
  ghosts closing in from north, south, west and east; when they reach 20 pixels away, Pac-Man draws a short 3–4 pixel bar
  to the right, up, left and down in turn while playing `func_7CF0` (`D_7C9D`), facing left (from `func_8189`), up, left
  and down (never facing right).
- **Numeric rank display (`func_5695`, `func_56C3`):** Bypassed by `func_5692` (`jmp func_6F13`). Would convert `D_0055`
  to BCD and draw the rank in row $B0 instead of the bonus-item icon: one digit at x = $E7, and from rank 10 on another
  at x = $E1.
- **Collision grace / near-miss routine (`func_8B83`):** Bypassed by `jmp func_8B9D` at the end of `func_8B34`
  (`src/code_8A7D.s`). Would have checked `D_0067` and `D_001F` (every 64 Pac-Man steps, or 251 if frightened) to grant a
  4-call grace window (`D_0067` = 4) before settling a catch.
- **Unused helper routines:** `func_4854` (which sets the text row through the Monitor's `VTABZ`) and the code of
  `func_591B`, which would clear one pixel and is called by nothing. `func_5913` reads the first of the two mask tables
  behind that code; the second, the clearing masks, has no other reader.
- **Unread copyright block (`D_4064`):** 224 bytes at $4064 containing a high-bit ASCII 1983 Atari, Inc. copyright and
  all-rights-reserved notice followed by 9 trailing bytes; no traced instruction reads it.
- **Unused 64-byte direction table (`D_6DEE`+$4B to +$8A):** 64 bytes of values 0–3 immediately following the frightened
  extension table; no function reads them (they differ in 44 of 64 entries from the active eyes-home table `D_9E74`+$4EC).
- **Trailing bytes in `D_4A7A` ($525A):** Six ASCII bytes ("THIS W") after the `$FD` terminators at the end of the
  splash logo line table; never read by `func_5260`. (Two other candidate ASCII runs inside `D_5DBF`, at $5EE6 and
  $6090, are wall coordinates, not text: the first belongs to the unused black-and-white table, the second to the colour
  table in use.)
- **A second copy of part of the program (`D_9E74`+$874, $A6E8–$A9FF):** the last 792 bytes of the program, after the
  last ghost picture, are the same bytes as $6B3C–$6E53: the end of the bonus table, the bonus pictures and the code
  after them. Nothing reads or runs the copy.
- **Unused position routine (`func_803F`):** 15 bytes of code that add 5 to `D_000C` and 4 to `D_0010`, so a drawing
  position moves 5 pixels right and 4 down. It is the reverse of `func_7DA9`, and nothing calls it.
- **Small unread values:** the last two bytes of each 8-byte junction record in `D_760A`, the last two entries of the
  bonus-value table `D_6CD4`, which `func_6CB2` reads only up to rank 15, and entry 27 of the bonus table `D_6AFE` (the key
  again), since the rank is capped at 26.

### 15.3 Behaviours worth knowing

A faithful port should preserve these non-obvious rules found in the matched source:

1. **Rank 15 anomalous frightened timer (`D_6DEE`):** Rank 15's entry is $FFFF (65,535 ghost moves — 186 times rank 1's
   352), which `func_8763` counts down like any other value. That would last about 649 s (Derived, §10.3), so on this rank
   an energizer leaves a ghost frightened until it is eaten or the turn or rank ends. From about 34 s after the energizer
   on, the mode timer runs out again and again and reverses the ghosts while they are still frightened. Whether $FFFF was
   meant to switch frightened mode off is not recorded (§16). Eating a frightened ghost within the first 14 moves, while the
   count is still $FFF1 or more, adds $0010 (`D_6DEE`+$2B), wraps the 16-bit counter past 0 and ends frightened mode within
   0.2 s. At exactly $FFF0 the sum is 0, and `func_8763` counts down before it tests, so a whole new period begins (Derived:
   both cases run on a processor model).
2. **Frightened ghosts are deterministic, not random (`func_8C50`):** Frightened ghosts route toward their four fixed
   scatter corners (`D_8CB4`) using the same junction routines as scatter mode.
3. **Eating a ghost extends frightened time and advances eyes (`func_8B9D`, `func_7DB8`, `func_805D`):** Each eaten ghost
   adds 16–48 moves to `D_00E1`/`D_00E2`, and during the score-popup freeze, any already-eaten eyes continue stepping toward
   the ghost house (12 steps per popup; in the demo they stand still, because `func_7DB8` only waits there). Each of those
   steps also takes 1 from the frightened count. From rank 8 on, where a ghost adds only 16 moves, eating one while two
   pairs of eyes are out shortens the frightened time; from rank 2 on, eating the fourth ghost while three pairs are out
   does so too (Derived: 3 × 12 = 36 moves used against 32, 24 or 16 added).
4. **Demo mode ignores maze completion (`func_7AAC`):** While `D_00E8` ≠ 0, `func_7AAC` decrements `D_0056` without testing
   for zero, so the demo cannot advance ranks even if it cleared the board.
5. **Esc resume key is consumed as input (`func_6F77`):** Pressing a direction key to unpause immediately registers that
   direction as `D_0063` (and pressing Space in demo mode jumps straight to `HowManyPlayers`).
6. **Eyes colour-group read past table end (`func_88A2`):** In colour mode, drawing eyes (`X` = $0A, `Y` = 5) reads one
   byte past the 5-byte table `@L_88E1`, picking up the $A5 opcode of the next instruction (`lda D_0079`), which happens to
   be nonzero and preserves bit 7.
7. **Rank byte wrap at 256 (`func_6CF4`):** Clearing rank 255 wraps `D_0055` to 0; rank 0 indexes slot 0 of `D_6AFE`
   (sprite address $0000, table duration 0). Because `func_6A7C` decrements the 16-bit timer before checking for zero,
   duration 0 wraps to $FFFF and keeps the garbage zero-page sprite on screen for up to 65,536 Pac-Man delay expiries.
   It goes earlier when Pac-Man eats it, for 0 points, when he is caught or when the maze is cleared, and the second
   item takes its place after 96 cells more (§6.2). The same garbage stands in the bottom-right corner as the rank's
   icon all through the turn (`func_6F13`). The other zeros of rank 0 wrap in the same way: an energizer frightens the
   ghosts for 65,536 shared moves, and the three ghosts in the house wait 256 moves each, so the first leaves after
   about 12 s (Derived: counted on a processor model).
8. **Per-ghost speed asymmetry (`func_8763`):** On corridors where bit 1 of the perpendicular coordinate is 0, Ghosts 3 and
   4 receive +1 delay while Ghosts 1 and 2 receive +0.
9. **The house door changes colour (`func_8A7D`, `func_8988`):** The door is orange when a turn starts. A ghost that
   leaves the house has it redrawn with the byte that the last drawn figure left in `D_001E`: orange after Pac-Man
   ($80), green after a ghost ($00 or $01), orange with stray pixels after a pair of eyes ($A5, item 6). The $01 of
   Ghost 1 and of a frightened ghost also adds one stray pixel to each byte of the door. So the door turns green and
   back during play.
10. **The chosen starting rank persists (`RankOrCartoonNumber`, `func_54D4`):** The number is written into an instruction of
    `func_54D4`. Every later new game starts at that rank until another is chosen or the program is loaded again. The sound
    switch and the customized keys persist the same way.
11. **Nothing is random:** no routine reads a random number or a clock. The same inputs at the same passes give the same
    game, which is why the demo repeats (§4.4).
12. **A popup can show more than it pays (`func_7DB8`, `func_6D49`, `func_8B9D`):** The popup picks its picture from
    `D_0068` before the eyes take their steps, and `func_8B9D` adds the points after them. When those steps use up the
    frightened count, `func_6D49` sets `D_0068` back to 2, so a popup of 400, 800 or 1600 adds only 200 points. This needs
    12 or fewer shared moves left for one pair of eyes, 24 for two and 36 for three (Derived: 12 steps a pair; on a
    processor model the score rose by 200 under a 400 popup at 5, 11 and 12 moves left, and by 400 at 13).

### 15.4 Strengths and follow-up opportunities (Inferred)

- **What works well:** Fitting full 5-player hot-seat state (including five independent 896-byte dot maps), customizable
  keys, analog joystick support, three cartoons and 64-junction ghost routing into a single 27 KB Apple II binary with no
  disk access after boot is remarkably economical. Using odd-x alignment and pre-shifted 7-copy sprites solves Apple II
  hi-res colour fringing cleanly without runtime bit-shifting for the five main actors.
- **What a follow-up would address:** Restoring the bypassed `BlackWhiteOrColor` prompt (or offering a toggle key) would
  make the already-completed monochrome art accessible to monochrome monitor users; fixing Rank 15's $FFFF frightened entry
  and refusing "00" in `RankOrCartoonNumber` would remove two traps for the player; and pacing the main loop by a clock would
  stop Pac-Man from slowing down at rank 15.

---

## 16. Open questions

1. **What hardware adapter does `func_6FD0` target?** In keyboard mode (`D_00F5` = 0), `func_6FD0` polls `BUTN0` across four
   combinations of annunciators `AN0`–`AN2` and decodes single-bit masks through `D_700E` into directions 0–3. Identifying
   the exact Apple II digital joystick or game-port multiplexer that uses this protocol matters for hardware-accurate
   emulation.
2. **What is the intended meaning of the Rank 23 bonus sprite (`$6C8E`)?** The sprite clearly renders "HAL" above four
   box-like glyphs (the last two reading `00`), appearing on rank 23 alone. Whether it is an in-joke reference or a
   developer mark cannot be established from the binary alone.
3. **Why were `BlackWhiteOrColor`, `func_5695`, `func_858C` and `func_8B83` left bypassed in the shipped binary?** Each is
   complete enough to run (`BlackWhiteOrColor` and `func_858C` include dedicated data blocks), and knowing whether they
   were cut for QA, memory or release timing cannot be determined from the disk.
4. **Is rank 15's frightened time of $FFFF a mistake?** Ranks 14 and 16 have 64 and 176. The value could be a typing
   error, a marker for "no frightened mode" that the code never tests, or a deliberate reward. A port has to decide
   whether to keep it.
5. **Why do ten junctions give one ghost a routine of its own?** What each routine returns is known (§6.3). Whether the
   author meant to separate the ghosts, to give each a character, or to repair a bad path is not recorded, and it
   matters to anyone who wants to replace the 48 routines with one rule.

---

## 17. References

There is no formal industry standard for a GDD, and studios adapt the form to the project. This document combines the
parts of the established guidance that apply to a finished game.

| Used for | Source |
|---|---|
| Concept layout: introduction, second-person description, key features, genre, platform | Tim Ryan, [The Anatomy of a Design Document, Part 1](https://www.gamedeveloper.com/design/the-anatomy-of-a-design-document-part-1-documentation-guidelines-for-the-game-concept-and-proposal), Gamasutra, 1999 |
| Functional layout: mechanics, elements, interface, art, sound, story, level diagram, asset revelation schedule, level seeds; a summary at the start of each section | Tim Ryan, [The Anatomy of a Design Document, Part 2](https://www.gamedeveloper.com/design/the-anatomy-of-a-design-document-part-2-documentation-guidelines-for-the-functional-and-technical-specifications), Gamasutra, 1999 |
| The one-page design, the flow chart, the timing diagram and the matrix of relationships | Stone Librande, [One-Page Designs](https://www.stonetronix.com/gdc-2010/), GDC 2010 |
| The beat chart | Scott Rogers, *Level Up! The Guide to Great Video Game Design*, Wiley; Nick Filatov, [Beat-chart: game designer's best friend](https://www.gamedeveloper.com/design/beat-chart-game-designer-s-best-friend), 2015 |
| A design document as reference material: a table of contents, a summary before each section, no back-story tome, no overkill, kept current | Richard Rouse III, [Game Design: Theory & Practice, 2nd ed., chapter 19](https://www.gamedeveloper.com/design/game-design-theory-practice-second-edition-not-all-game-design-documents-are-created-equal-) (excerpt) |

**Evidence.** The matched source in `src/`, the original's data blocks listed in `assets/MANIFEST.json`, and the companion
pages in `docs/`, `FORMATS.md` and `PLATFORM.md`. Nothing from the game's pictures is reproduced, and its text is
paraphrased with short quotations.
