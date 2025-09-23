//
// Wall-mounted Soap Holder with Honeycomb Drain
// Author: ChatGPT (parametric, no external libs)
// Units: millimeters
//
use_front_lip = true;
lip_radius    = 6;     // quarter-round radius
lip_bridge    = 1.6;   // overlap into the front wall (≤ wall_thk)
lip_fn        = 76;    // smoothness


// --- Drain/Honeycomb params ---
drain_margin = 2;      // borda sem furo
honey_f2f    = 9;      // tamanho do furo (face-a-face do hexágono)
honey_web    = 3;    // “parede” entre os furos
// ======= Main parameters (tune these) =======
soap_len      = 160;   // bar length (X)
soap_wid      = 100;   // bar width  (Y)
clearance     = 2;    // free space around the bar (each side)

wall_thk      = 3;    // side wall thickness
wall_h        = 10;   // wall height above bottom
bottom_thk    = 3;    // bottom solid thickness

back_thk      = 4;    // back plate thickness
back_extra_h  = 20;   // how much the backplate rises above the tray

// Honeycomb drain (bottom)
//honey_flat   = 1;     // tamanho do furo (face-a-face)
//honey_strut  = 1.6;   // espessura entre furos (as “paredes” do favo)

// Mount holes (round + countersink) --- set use_keyhole=true to switch style
use_keyhole   = false; // true -> keyhole slots; false -> round holes + countersink

// Round/countersunk hole style
screw_d       = 4;     // screw shank diameter
cs_d          = 8;     // countersink head diameter (cone)
cs_depth      = 2.5;   // countersink depth (<= back_thk)
hole_spacing  = 143.9;    // horizontal spacing between centers (set 0 to use margins)
hole_margin_x = 15;    // left/right margin if hole_spacing=0
hole_z        = 20;    // vertical position of holes on backplate (from base)

// Keyhole style (if use_keyhole = true)
key_head_d    = 9;     // big round entry (screw head diameter + clearance)
key_shank_d   = 5;     // slot width (screw shank diameter + clearance)
key_slot_len  = 10;    // vertical slot length (how far you can drop to lock)

// ======= Derived dimensions (do not edit) =======
inner_w = soap_len + 2*clearance;
inner_d = soap_wid + 2*clearance;

w_out   = inner_w + 2*wall_thk;
d_out   = inner_d + 2*wall_thk;

back_h  = wall_h + back_extra_h;


// Quarter-round lip at the FRONT (y=0), tangent to the top of the wall.
// It bulges outward (−y) and downward (−z) with radius = lip_radius,
// and overlaps the wall by 'lip_bridge' to avoid non-manifold unions.

// ======= Helpers =======
module hex_prism(flat=8, h=3) {
    // Regular hex prism defined by flat-to-flat distance
    a = flat / sqrt(3);           // circumradius = side length
    cylinder(h=h, r=a, $fn=6);
}

// Gera furos hexagonais (pointy-top) só quando a célula cabe inteira no retângulo.
module honeycomb_drain(size=[60,40], f2f=8, web=1.6, margin=5, h=3) {
    // raios equivalentes
    R_h = f2f / sqrt(3);          // “furo” (raio até o vértice)
    R_p = (f2f + web) / sqrt(3);  // “passo” (furo + parede)

    dx = sqrt(3)*R_p;  // passo X
    dy = 1.5*R_p;      // passo Y (fileiras alternadas)

    W = size[0];
    D = size[1];

    // laços “folgados”; filtramos por dentro do if
    for (c = [0 : ceil((W-2*margin)/dx) + 2])
      for (r = [0 : ceil((D-2*margin)/dy) + 2]) {
        x = margin + R_p + c*dx;
        y = margin + R_p + r*dy + ((c%2) ? dy/2 : 0);
        // só coloca se a célula cabe inteira dentro da área útil
        if (x >= margin + R_p && x <= W - margin - R_p &&
            y >= margin + R_p && y <= D - margin - R_p)
          translate([x, y, 0]) cylinder(h=h, r=R_h, $fn=6);
      }
}


module honeycomb_cut(area=[60,40], flat=8, margin=5, h=5) {
    // Pointy-top hex grid covering a rectangle (X by Y) with safe margins
    a  = flat / sqrt(3);
    dx = sqrt(3)*a;               // column spacing
    dy = 1.5*a;                   // row spacing

    marg = max(margin, a + 0.3);  // keep a safe rim
    usable_w = area[0] - 2*marg;
    usable_d = area[1] - 2*marg;

    ncol = (usable_w > 0) ? floor(usable_w/dx) + 1 : 0;
    nrow = (usable_d > 0) ? floor(usable_d/dy) + 1 : 0;

    translate([marg + a, marg + a, 0])  // first cell center
    for (col = [0 : ncol-1]) {
        for (row = [0 : nrow-1]) {
            xc = col*dx;
            yc = row*dy + (col%2)* (0.75*a);  // staggered rows
            // Keep inside usable area (+tiny slack)
            if (xc <= usable_w + 1e-3 && yc <= usable_d + 1e-3)
                translate([xc, yc, 0]) hex_prism(flat=flat, h=h);
        }
    }
}

module round_mount_hole(xc, zc) {
    // Through-hole along Y + countersink from tray side (front of backplate)
    // Through-hole
    translate([xc, d_out - back_thk/2, zc])
        rotate([90,0,0]) cylinder(h=back_thk + 2, r=screw_d/2, center=true, $fn=48);
    // Countersink (cone, from inner/tray side into the backplate)
    translate([xc, d_out - back_thk, zc])
        rotate([90,0,0]) cylinder(h=min(cs_depth, back_thk), r1=cs_d/2, r2=screw_d/2, center=false, $fn=48);
}

module keyhole_slot(xc, zc) {
    // 2D keyhole in XZ plane extruded through the backplate (along Y)
    translate([xc, d_out - back_thk - 0.5, 0])  // small extra to fully cut
    linear_extrude(height = back_thk + 1) {
        translate([0, zc]) union() {
            // Big round head
            circle(d=key_head_d, $fn=64);
            // Narrow slot dropping down from the circle
            translate([0, -(key_head_d/2 + key_slot_len/2)])
                square([key_shank_d, key_slot_len], center=true);
        }
    }
}

// ======= Main body =======
module soap_holder() {
    difference() {
        union() {
            // Tray (outer minus inner cavity)
            difference() {
                // outer block (tray walls + bottom)
                cube([w_out, d_out, bottom_thk + wall_h], center=false);
                // inner cavity (leaves walls and bottom)
                translate([wall_thk, wall_thk, bottom_thk])
                    cube([inner_w, inner_d, wall_h + 0.2], center=false);
            }

            // Backplate (mounted on the rear, rises above tray)
            translate([0, d_out - back_thk, 0])
                cube([w_out, back_thk, back_h], center=false);
        }


        // Honeycomb drain: cut through bottom only
        translate([wall_thk, wall_thk, -0.1])
  honeycomb_drain(
    size=[inner_w, inner_d],
    f2f = honey_f2f,
    web = honey_web,
    margin = drain_margin,
    h = bottom_thk + 0.5
  );

        // Mounting geometry on backplate
        // Compute hole X positions (either spacing or margins)
        hole_x1 = (hole_spacing > 0) ? (w_out - hole_spacing)/2 : hole_margin_x;
        hole_x2 = (hole_spacing > 0) ? (w_out + hole_spacing)/2 : (w_out - hole_margin_x);

        if (!use_keyhole) {
            round_mount_hole(hole_x1, hole_z);
            round_mount_hole(hole_x2, hole_z);
        } else {
            keyhole_slot(hole_x1, hole_z);
            keyhole_slot(hole_x2, hole_z);
        }
    }
}

// ======= Render =======
soap_holder();