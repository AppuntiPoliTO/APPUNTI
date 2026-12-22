// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const W = 7.8;
const H = 4.8;
const L = 5.4;
const yTop = 2.75;
const yBot = 0.20;
const rNode = 0.065;
const lForce = 0.78;
const rM = 0.34;
const yDimOff = 0.46;

const C_MAIN = "#000000";
const C_REAC = "#1f4e8c";
const C_SHEAR = "#2e6b3e";
const C_MF = "#1f4e8c";
const C_AXIS = "#444444";

const ST_BEAM = { stroke: C_MAIN, width: 1.2, cap: "butt" };
const ST_CUT = { stroke: C_AXIS, width: 0.65 };
const ST_NODE = { fill: "white", stroke: C_MAIN, width: 0.9 };
const ST_REAC = { stroke: C_REAC, width: 1.0, headSize: 0.16 };
const ST_SHEAR = { stroke: C_SHEAR, width: 1.0, headSize: 0.16 };
const ST_MF = { stroke: C_MF, width: 1.0, headSize: 0.14 };
const ST_EXT = { stroke: C_AXIS, width: 0.5 };
const ST_XAXIS = { stroke: C_AXIS, width: 0.55, headSize: 0.11 };

// --- Cornice invisibile (dimensioni target 7.8 x 4.8 cm, padding >= 0.25 cm) ---
rect(-1.20, -0.88, W, H, { stroke: null, fill: null });

// --- Concio superiore: tratto sinistro lungo x da A ---
const A = [0, yTop];
const S1 = [L, yTop];

line(A, S1, ST_BEAM);
line(L, yTop - 0.16, L, yTop + 0.16, ST_CUT);
circle(A, rNode, ST_NODE);

line(0, yTop + 0.18, 0, yTop + yDimOff + 0.10, ST_EXT);
line(L, yTop + 0.18, L, yTop + yDimOff + 0.10, ST_EXT);
arrow(0, yTop + yDimOff, L, yTop + yDimOff, ST_XAXIS);

arrow(0, yTop - lForce, 0, yTop - rNode - 0.01, ST_REAC);
arrow(L, yTop - 0.04, L, yTop - lForce, ST_SHEAR);
arcArrow(L, yTop, rM, -65, 65, ST_MF);

// --- Concio inferiore: tratto destro lungo x' da C ---
const S2 = [0, yBot];
const C = [L, yBot];

line(S2, C, ST_BEAM);
line(0, yBot - 0.16, 0, yBot + 0.16, ST_CUT);
circle(C, rNode, ST_NODE);

line(0, yBot + 0.18, 0, yBot + yDimOff + 0.10, ST_EXT);
line(L, yBot + 0.18, L, yBot + yDimOff + 0.10, ST_EXT);
arrow(L, yBot + yDimOff, 0, yBot + yDimOff, ST_XAXIS);

arrow(0, yBot - lForce, 0, yBot - 0.04, ST_SHEAR);
arcArrow(0, yBot, rM, 245, 115, ST_MF);
arrow(L, yBot - rNode - 0.01, L, yBot - lForce, ST_REAC);

// --- Etichette ---
label("$A$", A, { anchor: "above-left", dx: -0.10, dy: 0.10, size: 8.5, color: C_MAIN });
label("$x$", [L / 2, yTop + yDimOff], { anchor: "above", dy: 0.08, size: 8.5, color: C_MAIN });
label("$V_A$", [0, yTop - 0.45], { anchor: "left", dx: -0.12, size: 8.5, color: C_REAC });
label("$T$", [L, yTop - 0.45], { anchor: "left", dx: -0.12, size: 8.5, color: C_SHEAR });
label("$M_f$", [L + rM, yTop], { anchor: "right", dx: 0.10, size: 8.5, color: C_MF });

label("$C$", C, { anchor: "above-right", dx: 0.10, dy: 0.10, size: 8.5, color: C_MAIN });
label("$x'$", [L / 2, yBot + yDimOff], { anchor: "above", dy: 0.08, size: 8.5, color: C_MAIN });
label("$T$", [0, yBot - 0.45], { anchor: "right", dx: 0.12, size: 8.5, color: C_SHEAR });
label("$M_f$", [-rM, yBot], { anchor: "left", dx: -0.10, size: 8.5, color: C_MF });
label("$V_C$", [L, yBot - 0.45], { anchor: "right", dx: 0.12, size: 8.5, color: C_REAC });
```)
