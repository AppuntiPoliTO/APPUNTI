// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R = 1.1;
const yTop = 2.6;
const yBot = -2.6;
const rTerm = 0.11;

const xI = 0.38;
const yI0 = R + 0.35;
const yI1 = yTop - 0.12;

const arcCx = -2.8;
const arcR = 4.75;
const arcSpan = 26;

const COL_MAIN = "#000000";
const COL_I = "#1f4e8c";
const COL_V = "#8c3824";

const ST_WIRE = { width: 1.0, stroke: COL_MAIN };
const ST_TERM = { width: 1.0, stroke: COL_MAIN, fill: "white" };
const ST_I = { width: 0.9, stroke: COL_I, headSize: 0.16, headAngle: 25 };
const ST_V = { width: 0.9, stroke: COL_V, headSize: 0.16, headAngle: 25 };

// --- Generatore ideale di tensione ---
circle([0, 0], R, { width: 1.0, stroke: COL_MAIN, fill: "white" });
line([0, yBot], [0, yTop], ST_WIRE);

// --- Morsetti ---
circle([0, yTop], rTerm, ST_TERM);
circle([0, yBot], rTerm, ST_TERM);

// --- Freccia di corrente i ---
arrow([xI, yI0], [xI, yI1], ST_I);

// --- Freccia curva di tensione v ---
arcArrow(arcCx, 0, arcR, -arcSpan, arcSpan, ST_V);

// --- Etichette ---
label("$+$", [-0.52, R + 0.28], { anchor: "center", size: 10, color: COL_MAIN });
label("$e(t)$", [-R, 0], { anchor: "left", dx: -0.24, size: 9, color: COL_MAIN });
label("$i$", [xI, (yI0 + yI1) / 2], { anchor: "right", dx: 0.18, size: 9, color: COL_I });
label("$v$", [arcCx + arcR, 0], { anchor: "right", dx: 0.22, size: 9, color: COL_V });
```)
