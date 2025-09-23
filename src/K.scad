// Letter K - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="K",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-4.5, 5.6], [], [-4.5, 5.6]],     // gap0: two tabs; gap1: none; gap2: two tabs
  keys_len = [[2.5, 2.5], [], [2.5, 2.5]],
  preview_guides=true
);