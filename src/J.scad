// Letter J - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="J",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[0], [-3.7], [4.5]],     // gap0: right tab; gap1: none; gap2: right tab
  keys_len = [[3], [3], [3]],
  preview_guides=true
);