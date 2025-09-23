// Letter O - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="O",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[0], [], [-5.6, 5.6]],
  keys_len = [[3], [], [2.5, 2.5]],
  preview_guides=true
);