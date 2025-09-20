# Letterboard - Parametric 3D Printed Letter Board System

A fully parametric OpenSCAD-based letterboard system for 3D printing. Create modular letterboard panels and custom letter tiles that fit together with precision interlocking joints.

![Letterboard Panel](figs/letterboard.png)
*Example letterboard panel with horizontal ridges and grooves*

![Letter Tile](figs/A.png)
*Example letter tile with positioning tabs*

## Features

- **Fully Parametric**: Adjust ridge dimensions, gaps, and clearances to match your printer
- **Modular Design**: Connect multiple panels with male/female joints for larger boards *(work in progress - not yet tested)*
- **Precision Fit**: Built-in clearances ensure proper assembly without post-processing
- **Print-Ready**: Letters print flat with tabs extending upward for easy printing
- **Customizable Letters**: Configure tab positions and dimensions per letter

## How It Works

The system consists of two main components:

1. **Letterboard Panels** - Horizontal ridged panels that can be connected together *(modular connection feature not yet tested)*
2. **Letter Tiles** - Individual letters with tabs that fit into the panel grooves

Letters are generated **inverted/mirrored** so they read correctly when assembled into the board. Each letter tile spans exactly 3 ridges vertically and can have customizable tab configurations.

## Quick Start

### Requirements
- OpenSCAD (free download from [openscad.org](https://openscad.org/))
- 3D Printer

### Basic Usage

1. **Create a Letterboard Panel**:
   - Open `src/letterboard_parametrizavel.scad` in OpenSCAD
   - Adjust `BOARD_W` and `TARGET_H` for desired panel size
   - Set `JOIN_*` parameters for connecting to other panels
   - Render (F6) and export as STL

2. **Create Letter Tiles**:
   - Open `src/letras.scad` in OpenSCAD
   - Modify the example letters or create new ones
   - Adjust tab positions in `keys_x` arrays
   - Render (F6) and export as STL

### Key Parameters

**Ridge System** (must match between panels and letters):
```openscad
RIDGE_W   = 3.2;   // Width of each ridge
RIDGE_GAP = 3.2;   // Gap between ridges
RIDGE_H   = 4.0;   // Height of ridges
```

**Panel Connections**:
```openscad
JOIN_NONE  = 0;    // No connection
JOIN_MACHO = +1;   // Male connector (extends outward)
JOIN_FEMEA = -1;   // Female connector (cuts inward)
```

## Customization

### Adjusting for Your Printer
- Modify `KEY_CLR_Y` and `KEY_CLR_Z` in `letras.scad` for tighter/looser letter fits
- Adjust `SIDE_CLR` and `VERT_CLR` in `letterboard_parametrizavel.scad` for panel connections

### Creating Custom Letters
Each letter tile configuration includes:
- `keys_x`: X positions of tabs for each of the 3 grooves
- `keys_len`: Length of each tab
- `key_w`/`key_h`: Width and height of tabs (optional, uses defaults)

Example:
```openscad
letter_tile_with_keys_inverted(
  txt="A",
  keys_x = [[0], [], [-6, 6]],     // Top: 1 tab, Middle: none, Bottom: 2 tabs
  keys_len = [[8], [], [4, 4]]     // Corresponding tab lengths
);
```

## 3D Printing Tips

- **Letters**: Print flat (as generated) with tabs pointing up
- **Panels**: Print flat with ridges pointing up
- **No Supports**: Both components designed to print without supports
- **Layer Height**: 0.2mm recommended for good ridge detail
- **Infill**: 15-20% sufficient for both panels and letters

## Inspiration

This project is based on the excellent [Letter Board (Fully 3D Printed)](https://www.printables.com/model/273-letter-board-fully-3d-printed) by Agustin Arroyo, reimplemented in OpenSCAD for greater parametric flexibility and customization.

## License

This project is open source. Feel free to modify, share, and improve!

## Contributing

Issues and pull requests welcome! Some ideas for contributions:
- Additional letter/symbol templates
- Multi-language character support
- Curved or angled panel variants
- Assembly jigs or tools