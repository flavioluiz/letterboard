// Letter Y - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="Y",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-5.3, 5.3], [], [0]],
  keys_len = [[3, 3], [], [4]],
  preview_guides=true
);