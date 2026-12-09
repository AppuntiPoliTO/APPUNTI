// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const O = [0, 4.45];
const alpha = 25.3;
const thL = -90 - alpha;
const thR = -90 + alpha;

const R_in = 7.43;
const R_cd = 7.98;
const R_n = 8.45;
const R_out = 9.47;
const R_ext = R_out + 0.55;

const uL = polar(1, thL);
const uR = polar(1, thR);
const uT = polar(1, thR + 90);

const ptL = r => vadd(O, vmul(uL, r));
const ptR = r => vadd(O, vmul(uR, r));

const A_pt = ptL(R_n);
const C_pt = ptL(R_cd);
const B_pt = ptR(R_n);
const D_pt = ptR(R_cd);

// --- Stili ---
const COL_BLUE = "#1f4e8c";
const ST_BEAM = { stroke: "black", width: 1.35, cap: "round", join: "round" };
const ST_AXIS = { stroke: "#333333", width: 0.55, dash: [10, 4, 1.5, 4] };
const ST_FIBER = { stroke: "#333333", width: 0.55, dash: [6, 4] };
const ST_THIN = { stroke: "#222222", width: 0.55 };
const ST_DIM = { stroke: "#222222", width: 0.55, headSize: 0.14, headAngle: 22 };
const ST_BLUE_AX = { stroke: COL_BLUE, width: 0.9, headSize: 0.16, headAngle: 24 };

// --- Raggi dal centro di curvatura O ---
line(O, ptL(R_in), ST_AXIS);
line(O, ptR(R_in), ST_AXIS);

// Prolungamenti sottili oltre il bordo inferiore
line(ptL(R_out), ptL(R_ext), ST_THIN);
line(ptR(R_out), ptR(R_ext), ST_THIN);

// --- Contorno del concio di trave ---
arc(O[0], O[1], R_in, thL, thR, ST_BEAM);
arc(O[0], O[1], R_out, thL, thR, ST_BEAM);
line(ptL(R_in), ptL(R_out), ST_BEAM);
line(ptR(R_in), ptR(R_out), ST_BEAM);

// --- Asse neutro AB (lunghezza l) e fibra compressa CD (lunghezza l + Delta l) ---
arc(O[0], O[1], R_n, thL - 2.2, thR, ST_AXIS);
arc(O[0], O[1], R_cd, thL - 2.2, thR, ST_FIBER);

// Maschere bianche dietro le etichette l e l + Delta l
rect(-0.35, O[1] - R_n - 0.22, 0.70, 0.44, { fill: "white", stroke: null });
rect(-0.82, O[1] - R_cd - 0.26, 1.64, 0.48, { fill: "white", stroke: null });

// --- Sistema di riferimento locale (x, y) ---
const th0 = -90 + 3.4;
const P0 = vadd(O, polar(R_n, th0));
const phi = 15.5;
const Lx = 1.90;
const Ly = 1.85;
const Px = vadd(P0, polar(Lx, phi));
const Py = vadd(P0, polar(Ly, phi + 90));

arrow(P0, Px, ST_BLUE_AX);
arrow(P0, Py, ST_BLUE_AX);

// --- Quote R e y sul lato destro ---
const dDim = 0.85;
const dExt = 1.15;

line(O, vadd(O, vmul(uT, dExt)), ST_THIN);
line(B_pt, vadd(B_pt, vmul(uT, dExt)), ST_THIN);
line(D_pt, vadd(D_pt, vmul(uT, dExt)), ST_THIN);

const O_dim = vadd(O, vmul(uT, dDim));
const B_dim = vadd(B_pt, vmul(uT, dDim));
const D_dim = vadd(D_pt, vmul(uT, dDim));
const D_tail = vadd(D_dim, vmul(uR, -0.72));

arrow(O_dim, B_dim, { ...ST_DIM, head: "both" });
line(D_dim, B_dim, ST_THIN);
arrow(D_tail, D_dim, { ...ST_DIM, head: "end" });

// --- Etichette ---
label("O", O, { anchor: "above-left", dx: -0.12, dy: 0.08, size: 12 });
label("A", A_pt, { anchor: "left", dx: -0.16, dy: -0.02, size: 11 });
label("C", C_pt, { anchor: "above-left", dx: -0.08, dy: 0.06, size: 11 });
label("B", B_pt, { anchor: "below-left", dx: -0.16, dy: -0.02, size: 11 });
label("D", D_pt, { anchor: "above-left", dx: -0.16, dy: 0.04, size: 11 });

label("$l$", [0, O[1] - R_n], { anchor: "center", size: 10.5 });
label("$l + Delta l$", [0, O[1] - R_cd], { anchor: "center", size: 10.5 });

label("$x$", vadd(P0, polar(Lx - 0.18, phi)), { anchor: "above", dy: 0.14, size: 10.5, color: COL_BLUE });
label("$y$", vadd(P0, polar(Ly - 0.12, phi + 90)), { anchor: "left", dx: -0.14, size: 10.5, color: COL_BLUE });

label("$R$", vadd(mid(O_dim, B_dim, 0.44), vmul(uT, 0.28)), { anchor: "right", size: 12 });
label("$y$", vadd(mid(D_dim, B_dim), vmul(uT, 0.42)), { anchor: "right", size: 11 });
```)
