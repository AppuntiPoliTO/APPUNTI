// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 7.9;
const a = 4.4;
const rNode = 0.075;
const hSup = 0.36;
const wSup = 0.22;
const wGround = 0.28;
const rWheel = 0.062;
const rM = 0.40;

const C_MAIN = "#000000";
const C_COUPLE = "#8c3824";

const ST_BEAM = { stroke: C_MAIN, width: 1.2, cap: "butt" };
const ST_SUP = { stroke: C_MAIN, width: 0.65, join: "round" };
const ST_HATCH = { stroke: C_MAIN, width: 0.5 };
const ST_NODE = { fill: "white", stroke: C_MAIN, width: 0.85 };
const ST_COUPLE = { stroke: C_COUPLE, width: 1.0, headSize: 0.15 };
const ST_DIM_A = { offset: -1.05, gap: 0.56, extension: 0.12, headSize: 0.12, stroke: C_MAIN, width: 0.6, labelOpts: { size: 9 } };
const ST_DIM_L = { offset: -1.78, gap: 0.56, extension: 0.12, headSize: 0.12, stroke: C_MAIN, width: 0.6, labelOpts: { size: 9 } };

const A = [0, 0];
const B = [a, 0];
const C = [l, 0];

// --- Livello 1: Vincoli ---
polygon([A, [-wSup, -hSup], [wSup, -hSup]], ST_SUP);
line(-wGround, -hSup, wGround, -hSup, { stroke: C_MAIN, width: 0.75 });
for (const xh of linspace(-wGround + 0.07, wGround - 0.02, 5)) {
  line(xh, -hSup, xh - 0.10, -hSup - 0.11, ST_HATCH);
}

polygon([C, [l - wSup, -hSup], [l + wSup, -hSup]], ST_SUP);
circle(l - 0.12, -hSup - rWheel, rWheel, ST_SUP);
circle(l + 0.12, -hSup - rWheel, rWheel, ST_SUP);

// --- Livello 2: Trave e nodi ---
line(A, C, ST_BEAM);
circle(A, rNode, ST_NODE);
circle(C, rNode, ST_NODE);
circle(B, 0.045, { fill: C_MAIN, stroke: null });

// --- Livello 3: Coppia concentrata M in B ---
arcArrow(B[0], B[1], rM, -105, 105, ST_COUPLE);

// --- Livello 4: Quote ---
dimension(A, B, "$a$", ST_DIM_A);
dimension(B, C, "$b$", ST_DIM_A);
dimension(A, C, "$l$", ST_DIM_L);

// --- Livello 5: Etichette ---
label("$A$", A, { anchor: "above", dy: 0.14, size: 9, color: C_MAIN });
label("$B$", B, { anchor: "above-left", dx: -0.22, dy: 0.08, size: 9, color: C_MAIN });
label("$C$", C, { anchor: "above", dy: 0.14, size: 9, color: C_MAIN });
label("$M$", polar(rM, 60, B), { anchor: "above-right", dx: 0.06, dy: 0.06, size: 9, color: C_COUPLE });
```)
