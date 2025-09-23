// Letter P - Letterboard tile
include <letterboard_common.scad>

// Letter configuration
letter_tile_with_keys_inverted(
  txt="P",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x = [[-1, 5.5], [-4.8], [5.5]],
  keys_len = [[3, 3], [3], [3]],
  preview_guides=true
);