# COLUMNS.ASM — Project Checklist

A full breakdown of all required and optional components for building a Columns-style falling-gem puzzle game in **MIPS Assembly** (Saturn/MARS environment).

Weights indicate importance:

- **CORE** — required for a functional game  
- **PLUS** — polish / higher marks  
- **BONUS** — Sega-level features  


## A. Engine / Framework Setup — 25% (CORE)

### A1. Title Screen Logic — 5% (CORE)
- [X] Draw first screen (`First_Screen_PIXELS` + palette)
- [X] Wait for Enter only
- [X] On Enter → `STATE_MAIN_MENU`

### A2. Keyboard Input System — 5% (CORE)
- [X] Implement `get_key` using MMIO (`0xffff0000`)
- [X] Return ASCII for keys, 0 if no key
- [X] Detect: Enter, q (quit), Up/Down/Left/Right
    - [X] Rotate

### A3. Global State Machine — 5% (CORE)
Define and use:
`STATE_TITLE`, `STATE_MAIN_MENU`, `STATE_DIFF_MENU`, `STATE_PLAY`, `STATE_GAME_OVER`, `STATE_GAME_WIN`
- [X] Main loop branches by `game_state`

### A4. Screen Drawing / Blitters — 5% (CORE)
- [X] Working `paint_screen_indexed`
- [X] Implement:
  - `draw_first_screen`
  - `draw_menu_screen`
  - `draw_diff_menu_screen`
  - `draw_game_screen`
  
- [X] `draw_game_over_screen`
- [X] `draw_game_win_screen`

### A5. Menu Arrow / Cursor — 5% (CORE)
- [X] Arrow on menu
- [X] Moves with Up/Down
- [X] Only redraw arrow region


## B. Menu System — 15% (CORE)

### B1. Main Menu Logic — 5% (CORE)
- [X] `main_menu_sel`: 0 = Arcade, 1 = Difficulty
- [X] Arcade → Easy → `STATE_PLAY`
- [X] Difficulty → `STATE_DIFF_MENU`

### B2. Difficulty Menu Logic — 5% (CORE)
- [X] `diff_menu_sel`: 0 = Easy, 1 = Medium, 2 = Hard, 3 = Extremely Hard
- [X] Enter sets `gravity_ms` and enters play

### B3. Difficulty Settings — 5% (CORE)
- Easy: 400 ms  
- Medium: 200 ms  
- Hard: 150 ms  

## C. Board + Falling Columns — 35% (CORE)

### C1. Board Data Structure — 5% (CORE)
- [X] Board = 6×13 bytes
- [X] `0 = empty`, nonzero = color index

### C2. Falling & Next Column Data — 5% (CORE)
- [X] Track `current_x`, `current_y`, 3 gem colors
- [X] Next preview: `next_col0/1/2`
- [X] `game_init` resets board and score

### C3. Gravity Timer — 5% (CORE)
- [X] Track `last_drop_time`
- [X] Drop when Δt ≥ `gravity_ms`

### C4. Movement & Permute — 10% (CORE)
- [X] Left/right movement + collision
- [X] Down = soft drop
- [X] Rotate = cycle 3 gems

### C5. Collision & Locking — 5% (CORE)
- [X] If cannot fall → lock gems
- [X] Trigger match/clear
- [X] Spawn next column

### C6. Rendering Columns & Board — 5% (CORE)
- [X] Draw board
- [X] Draw falling column
- [X] Draw next preview
- [X] Draw score


## D. Matching, Clearing, End Conditions — 15% (PLUS/CORE-ish)

### D1. Match Detection (3+ in a row) — 7% (PLUS)
- [X] Detect vertical, horizontal, `/` diagonal, `\` diagonal

### D2. Clearing & Gravity — 5% (PLUS)
- [X] Clear matched cells
- [X] Drop gems downward
- [X] Allow chains

### D3. Score & Win Condition — 3% (CORE-ish)
- [ ] Score increments per gem
- [ ] Win if board cleared or score threshold reached


## E. Polish, States, Audio — 15% (PLUS/BONUS)

### E1. Game Over State — 5% (PLUS)
- [ ] Triggered when new column cannot spawn
- [ ] Draw game-over screen

### E2. Game Win State — 4% (BONUS)
- [ ] Draw win screen
- [ ] Wait for Enter or q

### E3. Global Quit Key — 3% (PLUS)
- [ ] `'q'` exits in any state

### E4. BGM System — 3% (BONUS)
- [ ] Implement `music_init` and `music_step`
- [ ] Non-blocking MIDI-style playback


## Summary

**To pass:**  
- Complete all items in **A + B + C**  
- Include basic match or clean game-over logic  

**To achieve full Sega-style fidelity:**  
- Full match logic  
- Chain clearing  
- Smooth rotation  
- Win/lose screens  
- Background music  
