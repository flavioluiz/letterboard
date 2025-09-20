# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a **OpenSCAD-based letterboard system** for 3D printing. The project generates parametric letterboard panels and letter tiles that fit together with a precise interlocking system.

**Inspiration**: Based on the [Letter Board (Fully 3D Printed)](https://www.printables.com/model/273-letter-board-fully-3d-printed) by Agustin Arroyo, reimplemented with parametric OpenSCAD for greater customization.

## Architecture

### Core Components

1. **letterboard_parametrizavel.scad** (`src/`) - Main letterboard panel generator
   - Creates modular letterboard panels with horizontal ridges/grooves
   - Supports multiple connection types (none, male, female) for top/bottom/left/right sides
   - Parametric system allows panels to be tiled together into larger boards
   - Calculates effective dimensions automatically, accounting for interlocking joints

2. **letras.scad** (`src/`) - Letter tile generator
   - Creates individual letter tiles that fit into the letterboard grooves
   - Letters are generated **inverted/mirrored** for correct reading when assembled
   - Each tile spans exactly 3 ridges vertically (UNIT_H)
   - Configurable tab system with customizable positions and dimensions per groove

### Key Design Principles

- **Parametric Design**: All dimensions driven by ridge width, gap, and height parameters
- **Modular System**: Individual panels can be connected via male/female joints
- **Precision Fitting**: Built-in clearances (KEY_CLR_Y, KEY_CLR_Z, etc.) for proper assembly
- **Print-Ready**: Letters generated flat (z=0) with tabs extending upward for easy printing

### Parameters & Dimensions

**Ridge System** (shared between both files):
- `RIDGE_W`: Width of each ridge (default: 3.2mm)
- `RIDGE_GAP`: Gap between ridges (default: 3.2mm)
- `RIDGE_H`: Height of ridges (default: 4.0mm)

**Letter Tiles**:
- `UNIT_H`: Vertical span = 3×RIDGE_GAP + 3×RIDGE_W
- Tab positions defined via `keys_x` arrays per groove
- Tab dimensions controlled by `keys_len`, `key_w`, `key_h`

**Letterboard Panels**:
- `BOARD_W`/`TARGET_H`: Base panel dimensions
- `JOIN_*`: Connection types (NONE=0, MACHO=+1, FEMEA=-1)
- Effective dimensions calculated to ensure ridge alignment

## Development Workflow

### Viewing/Testing
- Open `.scad` files in OpenSCAD
- Use preview mode (F5) to see ridge guides and alignment
- Adjust parameters at top of files before rendering

### 3D Printing
- Render (F6) and export as STL/3MF
- Letters print flat with tabs pointing up
- Letterboards print as complete panels

### Customization
- Modify ridge parameters to match your printer tolerances
- Adjust clearances for tighter/looser fits
- Add new letter configurations in `letras.scad` examples section
- Create panel layouts by setting appropriate `JOIN_*` values

## File Structure
```
src/
├── letterboard_parametrizavel.scad  # Panel generator
└── letras.scad                      # Letter tile generator
figs/
├── A.png                           # Example letter tile
└── letterboard.png                 # Example letterboard panel
```