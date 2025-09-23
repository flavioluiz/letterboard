// Letter V - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="V",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-6.2, 5.7], [], [-1.85, 1.35]],
  keys_len = [[3, 3], [], [2, 2]],
  preview_guides=true
);