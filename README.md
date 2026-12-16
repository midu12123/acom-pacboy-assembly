# PacBoy: a game in PEPE-16 assembly

Project for the **Computer Architecture** course of the BSc in Electronics Engineering at Instituto Superior Técnico (IST, Taguspark), 2023/2024. Group project.

A Pac-Man style game written from scratch in **assembly for the PEPE-16 processor**. It runs on the **SEPE** simulator, with a pixel screen, hexadecimal keypad, 7-segment displays and sound. About 2,000 lines of code.

## Features

- PacBoy moves in 8 directions with an animated mouth, always facing the way it moves
- Up to 4 ghosts that chase PacBoy, with optional random movement
- Candies that must be eaten completely (pixel by pixel) to win
- Collision detection between PacBoy, ghosts, walls and candies, done by reading the screen directly
- Optional side tunnels to cross from one side of the screen to the other
- Game time shown on the 7-segment displays
- Menu, pause, win and game-over screens, with sound effects
- Everything is driven by **interrupts**: the 4 available clocks control the ghosts, the game time, the explosions and PacBoy's movement, so the game runs without delays

## Controls

| Key | Action |
|---|---|
| `C` | Start the game (from the menu) |
| `D` | Pause / resume |
| `E` | Back to the menu |
| `1` `9` `4` `6` | Up, down, left, right |
| `0` `2` `8` `A` | Diagonals |

## Configuration

Constants at the start of [`src/grupo06.asm`](src/grupo06.asm) change the game:

```asm
NUM_MAX_GHOST        EQU 4   ; number of ghosts (0 to 4)
PACMAN_TELEPORTA     EQU 1   ; side tunnels on
PACMAN_CHEWS         EQU 1   ; chewing sound
RANDOMINA_MOVIMENTO  EQU 0   ; partly random ghost movement
FANTASMAS_COLORIDOS  EQU 1   ; coloured or green ghosts
```

## Structure

```
src/grupo06.asm          Assembly code (final version)
circuito/projeto06.cir   Circuit for the SEPE simulator
versao-intermedia/       Intermediate submission
```

## How to run

1. Open `circuito/projeto06.cir` in the SEPE simulator.
2. Load `src/grupo06.asm` into the PEPE and start the simulation.

The game's background images and sounds are **not included** in this repository, because they use the original Pac-Man artwork and sounds, which are copyrighted. The game still works, without backgrounds or sound. To add them, put `.jpg` images and `.wav` sounds in `circuito/` with the names the circuit expects (`mc_pic0_menu.jpg`, `mc_snd1_chomp.wav`, etc.).

## Team

Group project, developed by three students.
