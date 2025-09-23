// Letter W - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="W",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-10.5, 10], [], [-7.3, 6.8]],     // gap0: two wide tabs; gap1: none; gap2: two wide tabs
  keys_len = [[2.5, 2.5], [], [2.5, 2.5]],
  preview_guides=true
);