// Number 7 - Letterboard tile
include <letterboard_common.scad>

// Number configuration
letter_tile_with_keys_inverted(
  txt="7",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-4.5, 5], [], [1.3]],
  keys_len = [[2.5, 2.5], [], [2.5]],
  preview_guides=true
);