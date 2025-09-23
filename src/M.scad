//----------------------------------------------------------
// PARÂMETROS DA LETTERBOARD (use os do seu arquivo)
// (deixe essas linhas apenas se ainda não declarou em outro lugar)
RIDGE_W   = is_undef(RIDGE_W)   ? 3.2 : RIDGE_W;   // largura (Y) de cada ripa
RIDGE_GAP = is_undef(RIDGE_GAP) ? 3.2 : RIDGE_GAP; // vão (Y) entre ripas
RIDGE_H   = is_undef(RIDGE_H)   ? 4.0 : RIDGE_H;   // altura (Z) das ripas

//----------------------------------------------------------
// LETRA TILE (invertida p/ montar na board)
// - Letra 3D em z=0 (deitada na mesa)
// - Linguetas em cima (z >= letter_thick)
// - Ocupa 3 GAPS + 3 RIPAS na vertical (UNIT_H)
//----------------------------------------------------------
KEY_CLR_Y = 0.2;   // folga lateral da lingueta (dentro do VÃO) em Y
KEY_CLR_Z = 0.20;   // folga de altura (Z) da lingueta
$fn = 48;

UNIT_H = 3*RIDGE_GAP + 3*RIDGE_W;

// Helpers p/ gaps (de cima p/ baixo), topo do tile em Y=0 e Y negativo descendo
function gap_offset(i) = (i==0) ? 0
                       : (i==1) ? (RIDGE_GAP + RIDGE_W)
                                : (RIDGE_GAP + RIDGE_W + RIDGE_GAP + RIDGE_W);
function gap_center_y(i) = - ( gap_offset(i) + RIDGE_GAP/2 );

// Helpers seguros p/ listas
function nlen(a) = is_undef(a) ? 0 : len(a);
function idx(n)  = (n <= 0) ? [] : [0 : n-1];

// Texto 2D com topo em y=0 (vamos espelhar em X para ficar “espelhado” de fábrica)
module letter_2d_inverted(txt, size_hint=UNIT_H, font="DejaVu Sans:style=Bold") {
  mirror([1,0,0])  // inverte horizontalmente
    text(txt, size=size_hint, font=font, halign="center", valign="top",
         direction="ltr", language="pt", script="latin");
}

// Guias só no preview (NÃO vão para STL/AMF/3MF)
module guides_frame_preview() {
  if ($preview) {
    // três faixas de ripa como “sombras”
    color([0.2,0.2,0.2,0.25])
    for (i=[0:2]) {
      y_top = - ( gap_offset(i) + RIDGE_GAP ); // topo da ripa i
      translate([-40, y_top - RIDGE_W, 0])
        cube([80, RIDGE_W, 0.1], center=false);
    }
    // contorno do tile (opcional)
    color([0,0,0,0.10])
    translate([-40, -UNIT_H, 0])
      cube([80, UNIT_H, 0.1], center=false);
  }
}

/*
  letter_tile_with_keys_inverted(...)
  txt           : string (uma letra ou mais; cada chamada gera 1 “tile”)
  letter_thick  : espessura da letra (Z) — fica apoiada em z=0
  font          : fonte do sistema
  keys_x        : [[x0,x1], [x0,x1], [x0,x1]] centros das linguetas por gap (0,1,2 por gap)
  keys_len      : [[L0,L1], [L0,L1], [L0,L1]] comprimentos (X) correspondentes
  key_w         : [w0,w1,w2] largura (Y) da(s) lingueta(s) em cada gap (default = RIDGE_GAP - KEY_CLR_Y)
  key_h         : [h0,h1,h2] altura (Z) da(s) lingueta(s) em cada gap (default = RIDGE_H - KEY_CLR_Z)
  key_len_default : comprimento padrão (X) caso não forneça em keys_len
  preview_guides  : mostra guias de ripas/gaps no preview apenas
*/
module letter_tile_with_keys_inverted(
  txt="A",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  keys_x=[[],[],[]],
  keys_len=[[],[],[]],
  key_w=[undef,undef,undef],
  key_h=[undef,undef,undef],
  key_len_default=12,
  preview_guides=true
){
  // dimensões padrão por gap
  kw = [ for(i=[0:2]) is_undef(key_w[i]) ? (RIDGE_GAP - KEY_CLR_Y) : key_w[i] ];
  kh = [ for(i=[0:2]) is_undef(key_h[i]) ? (RIDGE_H   - KEY_CLR_Z) : key_h[i] ];
  max_kh = max(kh[0], kh[1], kh[2]);

  // (A) guias (só no preview)
  if (preview_guides) guides_frame_preview();

  // (B) letra 3D apoiada na mesa (z=0), invertida para depois ler correto ao montar
  linear_extrude(height=letter_thick)
    letter_2d_inverted(txt, size_hint=UNIT_H, font=font);

  // (C) linguetas em CIMA (partindo de z = letter_thick)
  for (gi = [0:2]) {
    y_c = gap_center_y(gi);
    kx  = keys_x[gi];
    kl  = keys_len[gi];
    L   = nlen(kx);
    for (k = idx(L)) {
      x_c = kx[k];
      Lx  = (nlen(kl) > k && !is_undef(kl[k])) ? kl[k] : key_len_default;
      wY  = kw[gi];
      hZ  = kh[gi];
      translate([x_c - Lx/2, y_c - wY/2, letter_thick])
        cube([Lx, wY, hZ], center=false);
    }
  }
}

// -------------------- EXEMPLOS --------------------
// Ajuste RIDGE_* iguais aos da sua letterboard antes de exportar.
// 1) “A” com 1 lingueta no gap de cima e 2 no gap do meio.
letter_tile_with_keys_inverted(
  txt="M",
  letter_thick=2.0,
  font="DejaVu Sans:style=Bold",
  // posições X (mm) das linguetas em cada gap:
  keys_x = [[-6.3,6.3], [],[ -7.5, 7.5 ]],     // gap0: uma lingueta; gap1: duas; gap2: nenhuma
  // comprimentos X correspondentes:
  keys_len = [[4,4], [], [ 2.3, 2.3 ]],
  // key_w/h podem ficar como default (derivados de RIDGE_GAP/RIDGE_H)
  preview_guides=true
);

// 2) “I” com 1 lingueta em cada gap:
// translate([40,0,0])
// letter_tile_with_keys_inverted(
//   txt="I",
//   keys_x   = [[0],[0],[0]],
//   keys_len = [[8],[8],[8]],
//   preview_guides=true
// );