// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xL = -3.0;
const xR = 3.0;
const yBot = 0.0;
const yTop = 3.2;
const yGen = 1.6;
const yZc = 1.45;

const rGen = 0.45;
const rArcGen = 0.63;
const zLen = 1.15;
const zThick = 0.36;
const xZ = 1.75;
const rTerm = 0.065;

const cxV2 = 1.35;
const cyV2 = 1.62;
const rV2 = 2.05;

const COL_MAIN = "#000000";
const COL_CURR = "#1f4e8c";
const COL_VOLT = "#8c3824";

const ST_WIRE = { stroke: COL_MAIN, width: 1.0 };
const ST_COMP = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_TERM = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_CURR = { stroke: COL_CURR, width: 0.9, headSize: 0.15, headAngle: 24 };
const ST_VOLT = { stroke: COL_VOLT, width: 0.9, headSize: 0.15, headAngle: 24 };

// --- Conduttori ---
polyline([[xL, yBot], [xL, yTop], [xR, yTop], [xR, yBot], [xL, yBot]], ST_WIRE);
line(0, yBot, 0, yTop, ST_WIRE);

// --- Componenti ---
// generatori di tensione
circle(xL, yGen, rGen, ST_COMP);
line(xL, yGen - rGen, xL, yGen + rGen, ST_WIRE);

circle(xR, yGen, rGen, ST_COMP);
line(xR, yGen - rGen, xR, yGen + rGen, ST_WIRE);

// impedenze serie e carico
rect(-xZ - zLen / 2, yTop - zThick / 2, zLen, zThick, ST_COMP);
rect(xZ - zLen / 2, yTop - zThick / 2, zLen, zThick, ST_COMP);
rect(-zThick / 2, yZc - zLen / 2, zThick, zLen, ST_COMP);

// morsetti del ramo di carico
circle(0, yTop, rTerm, ST_TERM);
circle(0, yBot, rTerm, ST_TERM);

// --- Frecce di corrente e tensione ---
arrow([-0.76, yTop], [-0.42, yTop], ST_CURR);
arrow([0.76, yTop], [0.42, yTop], ST_CURR);
arrow([0, 2.82], [0, 2.48], ST_CURR);

arcArrow(xL, yGen, rArcGen, 225, 135, ST_VOLT);
arcArrow(xR, yGen, rArcGen, -45, 45, ST_VOLT);
arcArrow(cxV2, cyV2, rV2, 215, 145, ST_VOLT);

// --- Etichette ---
label('$overline(Z)\'\'_("cc" A)$', [-xZ, yTop + zThick / 2], { anchor: "above", dy: 0.18, size: 9, color: COL_MAIN });
label('$overline(Z)\'\'_("cc" B)$', [xZ, yTop + zThick / 2], { anchor: "above", dy: 0.18, size: 9, color: COL_MAIN });
label("$overline(Z)_c$", [zThick / 2, yZc], { anchor: "right", dx: 0.18, size: 9, color: COL_MAIN });

label("$overline(I)_(2 A)$", [-0.59, yTop], { anchor: "above", dy: 0.22, size: 9, color: COL_CURR });
label("$overline(I)_(2 B)$", [0.59, yTop], { anchor: "above", dy: 0.22, size: 9, color: COL_CURR });
label("$overline(I)_c$", [0, 2.65], { anchor: "right", dx: 0.20, size: 9, color: COL_CURR });

label("$overline(V)_(2 0 A)$", [xL - rArcGen, yGen], { anchor: "left", dx: -0.18, size: 9, color: COL_VOLT });
label("$overline(V)_(2 0 B)$", [xR + rArcGen, yGen], { anchor: "right", dx: 0.18, size: 9, color: COL_VOLT });
label("$overline(V)_2$", [cxV2 - rV2, cyV2], { anchor: "left", dx: -0.18, size: 9, color: COL_VOLT });
```)
