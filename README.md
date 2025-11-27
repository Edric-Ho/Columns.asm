# 🎮 Columns.asm 🎮 
Columns.asm is a from-scratch recreation of SEGA’s Columns, built entirely in raw MIPS assembly for the Saturn/MARS simulator.
This project implements a complete falling-gem puzzle engine, including menus, BGM, sprite rendering, matching logic, gravity, collision, and a state-machine architecture, all without high-level libraries. It is a full game written at the bare-metal level.

<img width="700" height="500" alt="Screenshot 2025-11-25 at 17 19 51" src="https://github.com/user-attachments/assets/a3ee14ce-6cd6-4164-90dc-fefe9c3d4530" />

## 🎮 How to Play

You control a vertical stack of three falling gems. Move and rotate the column to match 3+ gems horizontally, vertically, or diagonally.

Controls (Gameplay):
- A — Move left
- D — Move right
- S — Soft-drop
- W — Rotate gems
- P — Pause / Resume
- Q — Quit game
- Enter — Confirm selections / start game

Goal:
Score points by clearing matches and surviving until the board fills up.
Gravity speeds up as the game progresses.


## 🌟 Current Features

✅ Full Game State Machine
- Title → Main Menu → Difficulty → Gameplay → Game Over → Back to Menu
- All transitions implemented via dispatcher (state_dispatch).

✅ Complete Menu System
- Title screen (press Enter to start)
- Main menu: Arcade / Difficulty
- Difficulty menu (Normal / Medium / Hard / Extreme)
- Cursor arrows drawn dynamically (8×8 and 3×3 blitters)
  
<img width="700" height="500" alt="Screenshot 2025-11-25 at 17 20 02" src="https://github.com/user-attachments/assets/626c6321-5e3e-46b0-bd2f-8874db18e70d" />

<img width="700" height="500" alt="Screenshot 2025-11-25 at 17 20 11" src="https://github.com/user-attachments/assets/38877144-fe82-4beb-8ad1-cd5562b145dd" />

✅ Gameplay Core
- Falling 3-gem column
- Preview gem column (next piece)
- Movement, rotation, soft-drop
- Fully fixed horizontal + vertical collision
- Working gravity system (auto-drop)
- Accelerating gravity (speeds up −25ms per piece down to a cap)
  
<img width="700" height="500" alt="Screenshot 2025-11-25 at 17 20 25" src="https://github.com/user-attachments/assets/bca47812-0944-4997-beba-b15fdbbef198" />

✅ Matching + Clearing System
- Scans board for 3-in-a-row:
- Horizontal
- Vertical
- Diagonal ↘
- Diagonal ↙
- Clears gems
- Applies gravity to remaining pieces
- Supports chain reactions (recursive match cycles)
- Updates score (10 pts per gem cleared)

✅ Visual Systems
- Full framebuffer drawing at 0x10008000
- Indexed palette blitting for:
- Title screen
- Main menu
- Difficulty menu
- Game board
- Gem rendering (14×15 sprite blitter)
- Preview gem rendering
- Game Over screen + return to main menu

✅ Audio / BGM
- Virtual-time MIDI engine using SYS_MIDI
- Menu BGM: Coin_Filthy
- Gameplay BGM: melody_events
- Tempo system with adjustable numerator/denominator
- Menus: 5/4 tempo
- Gameplay: 7/2 tempo
- Non-blocking music update every frame

✅ Pause Mode
- Press P to pause the game
- Draws a custom pause “||” overlay
- BGM continues
- Press P to resume

<img width="700" height="500" alt="Screenshot 2025-11-25 at 17 20 49" src="https://github.com/user-attachments/assets/5b1e91ed-0b78-4f13-95f4-3c68ec9d9355" />


✅ Randomized Gameplay
- Uses syscall-based RNG + LCG fallback
- Randomizes current + preview columns


## 🚧 Remaining Work / Known Issues
- Score display is not yet rendered on the screen
- Game Over screen works, but needs polish
- Minor graphic overdraw issues may occur in rare edge cases
- Further optimizations possible for sprite blitting and chain-gravity redraws


## 🧩 Project Structure

Core Engine
- state_dispatch — top-level state machine
- get_key — non-blocking keyboard input
- music_update — virtual-time MIDI driver
- paint_screen_indexed — universal framebuffer blitter

Gameplay
- game_init
- game_loop
- game_update_gravity
- try_gravity_fall
- lock_current_column

Board Logic
- process_matches_and_gravity
- scan_all_matches + check_line_3
- apply_gravity_to_board

Graphics
- Full suite of sprite painters
- Preview and falling gem renderers
- Arrow blitters
- Menu background painters
