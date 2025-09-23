// Number 4 - Letterboard tile
include <letterboard_common.scad>

// Number configuration
letter_tile_with_keys_inverted(
  txt="4",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-3.5], [3.5], [-3.5]],
  keys_len = [[2.5], [2], [2.5]],
  preview_guides=true
);