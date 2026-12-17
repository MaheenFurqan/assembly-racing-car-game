# 🏎️ Racing Car Game — MASM x86 Assembly

A console-based racing game developed in **32-bit x86 Assembly Language (MASM)** using the **Irvine32 library**. The game features two racing environments, four computer-controlled opponents, collectible coins, obstacles, speed boosters, a scoring system, and persistent high-score tracking.

This project was developed as an individual final project for **Computer Organization & Assembly Language (COAL)** at FAST National University of Computer and Emerging Sciences, Islamabad.

---

## 📌 Project Overview

Racing Car Game is a top-down arcade-style racing game in which the player competes against four AI-controlled opponent cars across two different levels.

The objective is to complete three laps, avoid collisions and track boundaries, collect coins and speed boosters, and achieve the highest possible score while competing against other racers.

The game provides a colorful console interface with multiple screens, keyboard controls, real-time racing mechanics, and a persistent scoring system.

## ✨ Features

### 🎮 Game Interface
- Interactive main menu with Start Race, How to Play, and Quit options.
- Player registration screen.
- Countdown before the race begins.
- Colorful console graphics using ASCII and block characters.
- Live race information and scoring display.
- Dedicated race results screen.
- Pause and resume functionality.

### 🏁 Racing System
- One player-controlled car.
- Four computer-controlled opponent cars.
- Three laps per level.
- Individual opponent speeds and race progress.
- Automatic finishing-position calculation.
- Final ranking of all five racers.

### 🌍 Two Racing Levels

| Feature | Level 1 — Grassland | Level 2 — Desert |
|---|---|---|
| Environment | Green grassy surroundings | Sandy desert surroundings |
| Track width | Wider | Narrower |
| Opponent movement | Straight lanes | Random lane changes |
| Coins per lap | 8 | 14 |
| Obstacles per lap | 3 | 6 |
| Speed boosters | 2 | 2 |

Level 2 introduces a more challenging racing environment with a narrower track, additional objects, and opponents that change lanes.

### 🪙 Collectibles and Obstacles
- **Coins:** Collect coins to increase your score.
- **Obstacles:** Hitting barriers results in score penalties and temporary speed reduction.
- **Speed Boosters:** Collect boosters to temporarily increase racing speed.
- **Opponent Collisions:** Collisions with rival cars result in penalties.
- **Track Boundaries:** Touching the track edges results in penalties and temporary speed reduction.

### 📊 Scoring System

| Event | Score |
|---|---:|
| Collecting a coin | +10 |
| Completing a lap | +50 |
| Collision with an opponent | -15 |
| Hitting an obstacle | -10 |
| Touching a track boundary | -5 |
| Finishing 1st | +200 |
| Finishing 2nd | +150 |
| Finishing 3rd | +100 |
| Finishing 4th | +50 |
| Finishing 5th | 0 |

**Note:** The score cannot go below zero.

### 💾 High-Score Management
- Reads previously saved player records when the game starts.
- Displays the highest score and the corresponding player's name.
- Maintains individual player records.
- Updates the saved records when a player's score changes.
- Preserves scores between game sessions using file handling.

The game uses `highscore.txt` to store player names and scores. This file is generated and managed by the program.

---

## 🎹 Keyboard Controls

| Key | Action |
|---|---|
| `A` | Move the car left |
| `D` | Move the car right |
| `W` | Move the car forward |
| `S` | Move the car backward |
| `P` | Pause or resume the race |
| `X` | Quit the current race and return to the main menu |
| `1` | Select Start Race / corresponding menu option |
| `2` | Open How to Play / select corresponding menu option |
| `3` | Quit the game |

---

## 🛠️ Technologies and Tools

| Technology | Purpose |
|---|---|
| MASM | 32-bit x86 Assembly programming |
| Irvine32 Library | Assembly input/output and console operations |
| Visual Studio | Development and compilation environment |
| x86 Architecture | 32-bit instruction set |
| Windows Console | Game interface and rendering |

### Important Assembly Concepts Used
- Registers and memory management.
- Data declarations and arrays.
- Conditional and unconditional jumps.
- Loops and procedure calls.
- Stack operations.
- Arithmetic and logical instructions.
- Keyboard input handling.
- Random number generation.
- File handling.
- Collision detection and game-state management.

---

## ⚙️ Installation and Setup

### Prerequisites

Before running the project, make sure you have:

1. A Windows operating system.
2. Microsoft Visual Studio with **32-bit (x86 / Win32)** build support.
3. MASM (Microsoft Macro Assembler).
4. The Irvine32 library properly installed and configured.

### Step 1: Clone the Repository

Open Command Prompt or Git Bash and run:

```bash
git clone https://github.com/YOUR-USERNAME/assembly-racing-car-game.git
```

Replace `YOUR-USERNAME` with your GitHub username.

Alternatively, download the repository as a ZIP file using the GitHub **Code → Download ZIP** option.

### Step 2: Configure Visual Studio

1. Open Visual Studio.
2. Create a new Empty Project or an appropriate MASM project.
3. Select the **Win32 / x86** platform.
4. Add the downloaded `final project.asm` source file.
5. Configure the MASM build tools.
6. Add the Irvine32 include and library directories to the project settings.
7. Link the Irvine32 library and its required dependencies.
8. Ensure the project is configured for 32-bit execution.

**Important:** This project uses `Irvine32.inc`, so the Irvine32 library must be installed and configured before compilation.

### Step 3: Build and Run

1. Build the project using Visual Studio.
2. Resolve any missing Irvine32 paths or linker configuration issues.
3. Run the compiled program.
4. Enjoy the race!

### Console Configuration

The original project is designed for a Windows console environment with:

- Console dimensions: **120 columns × 30 rows**.
- Console output code page: **437**.
- 32-bit execution environment.

For the intended visual layout, use the recommended console dimensions.

---

## 📁 Project Structure

```text
assembly-racing-car-game/
│
├── final project.asm    # Main Assembly source code
├── highscore.txt        # Generated player score records
└── README.md            # Project documentation
```

**Note:** `highscore.txt` is created and managed by the game. It does not need to be manually created before the first run.

---

## 💡 How to Play

1. Launch the game to open the main menu.
2. Select **How to Play** to review the controls and scoring rules.
3. Select **Start Race** to begin.
4. Enter your player name.
5. Wait for the countdown to finish.
6. Steer your car using the keyboard.
7. Collect coins and speed boosters while avoiding obstacles and opponent cars.
8. Complete three laps and compete for the best finishing position.
9. Review your race statistics on the results screen.
10. Continue to Level 2, race again, or return to the main menu.

---

## 🎯 Project Objectives

This project demonstrates the practical application of low-level programming concepts through an interactive game.

The main learning objectives include:

- Understanding 32-bit x86 Assembly programming.
- Applying control flow and procedural programming.
- Managing game objects using arrays and memory.
- Implementing keyboard-based input.
- Handling real-time game updates.
- Applying collision detection and scoring logic.
- Working with random number generation.
- Implementing persistent file storage.
- Designing a console-based graphical interface.

---

## 👩‍💻 Author

**Maheen Furqan**

BS Artificial Intelligence  
FAST National University of Computer and Emerging Sciences  
Islamabad, Pakistan

---


⭐ If you find this project interesting or useful for learning Assembly Language, consider giving the repository a star!
