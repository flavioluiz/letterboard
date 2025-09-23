// Letter G - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="G",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[0], [], [-6.5, 5.5]],     // gap0: center tab; gap1: none; gap2: two side tabs
  keys_len = [[3], [], [2.5, 2.5]],
  preview_guides=true
);