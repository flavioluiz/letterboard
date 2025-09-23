// Letter X - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="X",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-5, 4.5], [], [-4.6, 4.2]],     // gap0: two side tabs; gap1: none; gap2: two side tabs
  keys_len = [[2.3, 2.3], [], [2.3, 2.3]],
  preview_guides=true
);