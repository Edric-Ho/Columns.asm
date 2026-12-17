# Columns.asm

A falling-gem puzzle game written in MIPS assembly for the University of Toronto's CSC258 final project. Inspired by SEGA's *Columns*, the game includes a framebuffer renderer, keyboard input, match detection, cascading gravity, and MIDI background music.

![Title screen](images/homeScreen.png)

## Gameplay

Move a vertical column of three gems across the board and cycle their order to line up three or more matching gems horizontally, vertically, or diagonally. Cleared gems leave gaps that are filled by gravity, which can trigger additional matches. The game ends when the board can no longer accommodate a new column.

![Gameplay](images/inGame.png)

### Controls

| Key | Menus | Gameplay |
| --- | --- | --- |
| **W** | Move selection up | Cycle the gems in the falling column |
| **S** | Move selection down | Move the column down |
| **A** | — | Move left |
| **D** | — | Move right |
| **Enter** | Confirm selection | — |
| **P** | — | Pause or resume |
| **Q** | Quit | Quit |

The main menu offers arcade play and a difficulty selection. Difficulty changes the falling speed, and the speed increases as play progresses.

| Main menu | Difficulty selection |
| --- | --- |
| ![Main menu](images/mainMenu.png) | ![Difficulty selection](images/diffMenu.png) |

## Implementation

The game is organized into routines in a single assembly source file.

| Area | Routines and behavior |
| --- | --- |
| Game states | `state_dispatch` routes execution to the title, menus, gameplay, and game-over loops. |
| Input | `get_key` polls the memory-mapped keyboard. |
| Movement | `game_update_gravity`, `try_gravity_fall`, and `lock_current_column` manage falling and placement. |
| Board logic | `scan_all_matches` finds lines of gems. `process_matches_and_gravity` clears matches and repeats after `apply_gravity_to_board`. |
| Graphics | Palette-based blitting draws screens, the 6-column by 13-row board, and gem sprites to the framebuffer. |
| Audio | `music_update` advances MIDI events using a virtual clock. |

## Running the project

1. Open the assembly source in the course's Saturn/MARS-compatible simulator environment. The source filename in this repository has a trailing space after `.asm`.
2. Configure the bitmap display for a 320 × 240 framebuffer at `0x10008000` and connect the memory-mapped keyboard. The simulator must support the MIPS time, MIDI, sleep, and random-number syscalls used by the program.
3. Assemble and run the source, then press **Enter** on the title screen. Use **W** and **S** to navigate the menus.

The source assumes the memory layout and simulator services used during development. Other MIPS simulators may require configuration changes.

## Repository contents

- [`Columns_v1.asm `](./Columns_v1.asm%20) contains the game, sprite data, and music events.
- `images/` contains screenshots of the title screen, menus, gameplay, and pause overlay.

## Known limitations

- The score is tracked internally, and the on-screen score display remains unfinished.
- The game-over screen and occasional graphical overdraw may need polish.

## Copyright and academic use

Copyright © 2025 Edric-Ho. All rights reserved for the original code and original project assets.

This project is published for portfolio and educational viewing. No license to reuse or redistribute the original work is granted unless explicitly stated. Follow your institution's academic integrity rules when referring to this source.

*Columns* and associated trademarks belong to their respective owners. Third-party artwork and music, where present, remain subject to their respective rights. This project is unaffiliated with SEGA.
