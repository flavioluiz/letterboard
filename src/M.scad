// Letter M - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="M",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-6.3, 6.3], [], [-7.5, 7.5]],
  keys_len = [[4, 4], [], [2.3, 2.3]],
  preview_guides=true
);