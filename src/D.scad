// Letter D - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="D",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[5.6], [-6.7], [5.6]],     // gap0: left tab; gap1: right tab; gap2: right tab
  keys_len = [[3], [3], [3]],
  preview_guides=true
);