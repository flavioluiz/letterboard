////////////////////////////////////////////////////////////
// LETTERBOARD — TOP/BOTTOM internos; LATERAIS macho fora / fêmea dentro
// Dimensões do conjunto = soma das dimensões base das placas
// echo() imprime dimensões efetivas (ignorando “macho” externo)
// Unidades: mm
////////////////////////////////////////////////////////////

// ===== Base
BOARD_W   = 150;   // largura (X)
TARGET_H  = 250;   // altura alvo (Y) — truncada p/ terminar em ripa
BOARD_T   = 2;     // espessura da placa (Z)

// ===== Ripas
RIDGE_W   = 3.2;   // largura (Y) de cada ripa
RIDGE_GAP = 3.2;   // vão (Y) entre ripas
RIDGE_H   = 4.0;   // altura (Z) das ripas
TRIANGULAR = false;
TRI_FLIP   = false;

// ===== Junções
JOIN_NONE  = 0;
JOIN_MACHO = +1;   // macho
JOIN_FEMEA = -1;   // fêmea

// — escolha por lado
JOIN_TOP    = JOIN_NONE;   // internos (não alteram bounding box)
JOIN_BOTTOM = JOIN_NONE;   // internos (não alteram bounding box)
JOIN_LEFT   = JOIN_NONE;   // macho lateral sai pra fora
JOIN_RIGHT  = JOIN_NONE;   // fêmea lateral fica dentro

// ===== Parâmetros
SIDE_LEN = 8;     // comprimento lingueta lateral (X) (macho)
SIDE_CLR = 0.20;  // folga lateral
VERT_CLR = 0.20;  // folga vertical para fêmea

$fn = 48;

// ===== Altura efetiva (truncada p/ terminar em ripa)
PITCH     = RIDGE_W + RIDGE_GAP;
NUMRIDGES = max(2, floor((TARGET_H + RIDGE_GAP)/PITCH));
BOARD_H   = NUMRIDGES*RIDGE_W + (NUMRIDGES-1)*RIDGE_GAP;


// ===== Altura “tile” (contribuição para soma no painel)
// Regra: FÊMEA vertical não “traz” ripa da borda ⇒ desconta RIDGE_W.
// MACHO vertical “traz” ripa ⇒ não desconta.
H_TILE = BOARD_H
       - ((JOIN_TOP    == JOIN_FEMEA) ? RIDGE_W : 0)
       - ((JOIN_BOTTOM == JOIN_FEMEA) ? RIDGE_W : 0);

// ===== Largura “tile” (ignorando MACHO lateral externo, se houver)
W_TILE = BOARD_W;

// ===== Echo para o usuário somar
echo("LETTERBOARD bbox (mm):    W=", BOARD_W, ", H=", BOARD_H);
echo("LETTERBOARD tile (mm):    W=", W_TILE,  ", H=", H_TILE);
echo("  Note: H_tile subtrai RIDGE_W por borda vertical FÊMEA.");

// ===== Echo dimensões efetivas (ignora macho externo)
echo("LETTERBOARD effective size (mm):");
echo("  width  (W) =", BOARD_W);
echo("  height (H) =", BOARD_H);

////////////////////////////////////////////////////////////
// Construção
////////////////////////////////////////////////////////////
module letterboard() {
  difference() {
    // (A) positivos: placa + ripas + macho LATERAL (fora)
    union() {
      // placa
      color("dimgray")
      cube([BOARD_W, BOARD_H, BOARD_T], center=false);

      // ripas (0 → topo; termina em ripa)
      for (y = [0 : PITCH : (BOARD_H - RIDGE_W)])
        translate([0, y, BOARD_T]) ridge_one();

      // macho lateral (linguetas externas por ripa)
      if (JOIN_LEFT  == JOIN_MACHO) add_male_side(left=true);
      if (JOIN_RIGHT == JOIN_MACHO) add_male_side(left=false);
    }

    // (B) negativos: TOP/BOTTOM internos + fêmea lateral (dentro)
    // --- TOP (interno)
    if (JOIN_TOP == JOIN_MACHO) {
      // remove metade inferior da placa na faixa da ripa terminal
      translate([0, BOARD_H - RIDGE_W, 0])
        cube([BOARD_W, RIDGE_W, BOARD_T/2 + VERT_CLR], center=false);
    } else if (JOIN_TOP == JOIN_FEMEA) {
      // remove ripa terminal
      translate([-VERT_CLR, BOARD_H - RIDGE_W - VERT_CLR, BOARD_T - VERT_CLR])
        cube([BOARD_W + 2*VERT_CLR, RIDGE_W + 2*VERT_CLR, RIDGE_H + 2*VERT_CLR], center=false);
      // rebaixa placa para BOARD_T/2
      translate([-VERT_CLR, BOARD_H - RIDGE_W - VERT_CLR, BOARD_T/2 - VERT_CLR])
        cube([BOARD_W + 2*VERT_CLR, RIDGE_W + 2*VERT_CLR, BOARD_T/2 + 2*VERT_CLR], center=false);
    }

    // --- BOTTOM (interno)
    if (JOIN_BOTTOM == JOIN_MACHO) {
      translate([0, 0, 0])
        cube([BOARD_W, RIDGE_W, BOARD_T/2 + VERT_CLR], center=false);
    } else if (JOIN_BOTTOM == JOIN_FEMEA) {
      translate([-VERT_CLR, -VERT_CLR, BOARD_T - VERT_CLR])
        cube([BOARD_W + 2*VERT_CLR, RIDGE_W + 2*VERT_CLR, RIDGE_H + 2*VERT_CLR], center=false);
      translate([-VERT_CLR, -VERT_CLR, BOARD_T/2 - VERT_CLR])
        cube([BOARD_W + 2*VERT_CLR, RIDGE_W + 2*VERT_CLR, BOARD_T/2 + 2*VERT_CLR], center=false);
    }

    // --- LATERAIS (fêmea dentro)
    if (JOIN_LEFT == JOIN_FEMEA)  cut_female_side(left=true);
    if (JOIN_RIGHT== JOIN_FEMEA)  cut_female_side(left=false);
  }
}

////////////////////////////////////////////////////////////
// Ripa unitária
////////////////////////////////////////////////////////////
module ridge_one() {
  if (TRIANGULAR) {
    color("lightgray")
    rotate([0,90,0])
    linear_extrude(height = BOARD_W)
      polygon(points = TRI_FLIP ? [[0,0],[RIDGE_W,0],[RIDGE_W,RIDGE_H]]
                                : [[0,0],[RIDGE_W,0],[0,RIDGE_H]]);
  } else {
    color("lightgray")
    cube([BOARD_W, RIDGE_W, RIDGE_H], center=false);
  }
}

////////////////////////////////////////////////////////////
// LATERAL — MACHO: linguetas externas por ripa
////////////////////////////////////////////////////////////
module add_male_side(left=true) {
  x = left ? -SIDE_LEN : BOARD_W;
  for (y = [0 : PITCH : (BOARD_H - RIDGE_W)]) {
    translate([x, y - SIDE_CLR, BOARD_T/2])  // lingueta desde BOARD_T/2
      cube([SIDE_LEN, RIDGE_W + 2*SIDE_CLR, RIDGE_H + BOARD_T/2], center=false);
  }
}

////////////////////////////////////////////////////////////
// LATERAL — FÊMEA: remove ripa + rebaixa placa p/ BOARD_T/2 (apenas nas faixas de ripa)
////////////////////////////////////////////////////////////
module cut_female_side(left=true) {
  x0 = left ? 0 : (BOARD_W - SIDE_LEN);
  for (y = [0 : PITCH : (BOARD_H - RIDGE_W)]) {
    translate([x0 - SIDE_CLR, y - SIDE_CLR, BOARD_T - SIDE_CLR])
      cube([SIDE_LEN + 2*SIDE_CLR, RIDGE_W + 2*SIDE_CLR, RIDGE_H + 2*SIDE_CLR], center=false);
    translate([x0 - SIDE_CLR, y - SIDE_CLR, BOARD_T/2 - SIDE_CLR])
      cube([SIDE_LEN + 2*SIDE_CLR, RIDGE_W + 2*SIDE_CLR, BOARD_T/2 + 2*SIDE_CLR], center=false);
  }
}

////////////////////////////////////////////////////////////
letterboard();