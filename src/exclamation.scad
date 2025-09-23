// Exclamation ! - Letterboard tile
include <letterboard_common.scad>

// Punctuation configuration
letter_tile_with_keys_inverted(
  txt="!",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[0], [], [0]],
  keys_len = [[2], [], [2]],
  preview_guides=true
);