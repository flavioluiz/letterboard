// Number 2 - Letterboard tile
include <letterboard_common.scad>

// Number configuration
letter_tile_with_keys_inverted(
  txt="2",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-3, 2.8], [], [3.2]],
  keys_len = [[2., 2.], [], [2.5]],
  preview_guides=true
);