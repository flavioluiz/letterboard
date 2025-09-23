// Letter I - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="I",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[0], [], [0]],     // gap0: right tab; gap1: none; gap2: right tab
  keys_len = [[3], [], [3]],
  preview_guides=true
);