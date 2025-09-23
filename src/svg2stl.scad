//----------------------------------------------------------
// PARAMS herdados da sua letterboard (mantenha seus valores)
RIDGE_W   = is_undef(RIDGE_W)   ? 3.2 : RIDGE_W;   // largura (Y) de cada ripa
RIDGE_GAP = is_undef(RIDGE_GAP) ? 3.2 : RIDGE_GAP; // vão (Y) entre ripas
RIDGE_H   = is_undef(RIDGE_H)   ? 4.0 : RIDGE_H;   // altura (Z) das ripas

// Folgas para linguetas
KEY_CLR_Y = 0.20;  // folga lateral (Y) dentro do vão
KEY_CLR_Z = 0.20;  // folga de altura (Z)

// Altura do "tile" (3 gaps + 3 ripas)
UNIT_H = 3*RIDGE_GAP + 3*RIDGE_W;

$fn = 48;

//-------------------- helpers de gaps (topo→baixo) --------------------
function gap_offset(i) = (i==0) ? 0
                       : (i==1) ? (RIDGE_GAP + RIDGE_W)
                                : (RIDGE_GAP + RIDGE_W + RIDGE_GAP + RIDGE_W);

// Convenção: topo do tile em Y=0 e a peça cresce para Y negativo
function gap_center_y(i) = - ( gap_offset(i) + RIDGE_GAP/2 );

// helpers de lista seguros
function nlen(a) = is_undef(a) ? 0 : len(a);
function idx(n)  = (n <= 0) ? [] : [0 : n-1];

//-------------------- guias (só no preview) --------------------
module guides_frame_preview() {
  if ($preview) {
    // ripas (sombras finas)
    color([0.2,0.2,0.2,0.25])
    for (i=[0:2]) {
      y_top = - ( gap_offset(i) + RIDGE_GAP ); // topo da ripa i
      translate([-40, y_top - RIDGE_W, 0])
        cube([80, RIDGE_W, 0.1], center=false);
    }
    // contorno do tile
    color([0,0,0,0.1])
    translate([-40, -UNIT_H, 0])
      cube([80, UNIT_H, 0.1], center=false);
  }
}

//----------------------------------------------------------
// SVG TILE com linguetas (invertido opcionalmente)
// svg_file        : caminho do .svg
// svg_h_nominal   : altura "nominal" do desenho no SVG (mm) para escalar até UNIT_H
// svg_thick       : espessura (Z) da peça (extrusão do SVG), apoiada em z=0
// mirror_x        : espelha o SVG em X (útil se você vai virar a peça para colar)
// svg_x_center    : X (no sistema original do SVG) que você quer alinhar em x=0 (tipicamente metade da largura)
// svg_y_top       : Y do topo (no sistema original do SVG) que você quer alinhar em y=0 (tipicamente 0)
// convexity       : parâmetro do OpenSCAD para visualização de sólidos complexos
//
// keys_x/keys_len : [[...],[...],[...]] para 3 gaps (topo, meio, base).
//                   Cada sublista tem 0/1/2 centros X e comprimentos X correspondentes.
// key_w/key_h     : [w0,w1,w2] e [h0,h1,h2] (opcionais por gap); defaults usam RIDGE_GAP/RIDGE_H.
// key_len_default : comprimento padrão (X) caso keys_len[gi] esteja vazio para aquele índice.
// preview_guides  : mostra guias das ripas/gaps no preview (não sai no STL).
//----------------------------------------------------------
module svg_tile_with_keys(
  svg_file,
  svg_h_nominal,
  svg_thick      = 2.0,
  mirror_x       = true,
  svg_x_center   = 0,       // ajuste conforme seu SVG (ex.: metade da viewBox width)
  svg_y_top      = 0,       // ajuste conforme seu SVG (ex.: 0)
  convexity      = 10,
  keys_x         = [[],[],[]],
  keys_len       = [[],[],[]],
  key_w          = [undef,undef,undef],
  key_h          = [undef,undef,undef],
  key_len_default= 12,
  preview_guides = true
){
  // dimensões padrão por gap
  kw = [ for(i=[0:2]) is_undef(key_w[i]) ? (RIDGE_GAP - KEY_CLR_Y) : key_w[i] ];
  kh = [ for(i=[0:2]) is_undef(key_h[i]) ? (RIDGE_H   - KEY_CLR_Z) : key_h[i] ];

  // escala para caber exatamente na altura do tile
  S = UNIT_H / svg_h_nominal;

  // (A) guias (apenas no preview)
  if (preview_guides) guides_frame_preview();

  // (B) SVG extrudado apoiado na mesa, com topo em y=0 e crescendo para y negativo
  //     - translada topo e centro em função dos parâmetros
  //     - espelha em X se necessário (para “virar” depois e ler correto na board)
  translate([0, 0, 0])
    linear_extrude(height = svg_thick, convexity = convexity)
      multmatrix(
        mirror_x ? [[-1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]] : // espelho em X
                   [[ 1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]
      )
        translate([-svg_x_center, -svg_y_top, 0])   // alinha topo/centro conforme fornecido
          scale([S, S, 1])
            import(svg_file, center=false, convexity=convexity);

  // (C) linguetas em cima (partindo de z = svg_thick)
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

      translate([x_c - Lx/2, y_c - wY/2, svg_thick])
        cube([Lx, wY, hZ], center=false);
    }
  }
}

//-------------------- EXEMPLOS --------------------
// 1) Um ícone “estrela.svg” ajustado para ocupar 3 gaps + 3 ripas,
//    com 1 lingueta no gap de cima e 2 no gap do meio.
svg_tile_with_keys(
  svg_file      = "svgs/heart.svg",
  svg_h_nominal = (3*RIDGE_GAP + 3*RIDGE)/10,                 // altura do desenho no arquivo (mm) → ajuste pro seu SVG
  svg_thick     = 2.0,
  mirror_x      = true,               // se quer virar depois para colar mantendo orientação “certa”
  svg_x_center  = 12,                 // metade da largura do desenho (exemplo)
  svg_y_top     = 0,                  // topo do desenho (geralmente 0)
  keys_x        = [[-6], [ -12, 12 ], []],  // topo, meio, base
  keys_len      = [[12], [ 10, 10 ],  []],
  // key_w/h podem ficar como default: (RIDGE_GAP - 0.2) e (RIDGE_H - 0.2)
  preview_guides = true
);

// 2) Outro SVG “coração.svg” com uma lingueta em cada gap:
// translate([40,0,0])
// svg_tile_with_keys(
//   svg_file      = "coracao.svg",
//   svg_h_nominal = 30,
//   svg_thick     = 2.0,
//   mirror_x      = true,
//   svg_x_center  = 15,
//   svg_y_top     = 0,
//   keys_x        = [[0],[0],[0]],
///  keys_len      = [[8],[8],[8]],
//   preview_guides = true
// );