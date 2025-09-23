// Letter B - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="B",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-4.1,5.2], [], [5.2]],     // gap0: left tab; gap1: none; gap2: right tab
  keys_len = [[3,3], [], [3]],
  preview_guides=true
);