// Letter N - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="N",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-6, 5.6], [], [-6, 5.6]],
  keys_len = [[3, 3], [], [3, 3]],
  preview_guides=true
);