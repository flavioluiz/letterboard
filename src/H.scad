// Letter H - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="H",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-6, 6], [], [-6, 6]],     // gap0: two side tabs; gap1: none; gap2: two side tabs
  keys_len = [[3, 3], [], [3, 3]],
  preview_guides=true
);