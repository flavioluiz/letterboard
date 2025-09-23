// Number 3 - Letterboard tile
include <letterboard_common.scad>

// Number configuration
letter_tile_with_keys_inverted(
  txt="3",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[2.8], [], [-4.5,4.5]],
  keys_len = [[2.2], [], [2.8,2.5]],
  preview_guides=true
);