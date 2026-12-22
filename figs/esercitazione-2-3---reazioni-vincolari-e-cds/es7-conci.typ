// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const H = 3.2;
const X = 2.8;

const A = [0, 0];
const C = [0, H];
const S = [X, H];

const COL_MAIN = "#000000";
const COL_REACT = "#1f4e8c";
const COL_LOAD = "#8c3824";
const COL_INT = "#2a7b4f";

const ST_FRAME = { stroke: COL_MAIN, width: 1.2, join: "miter", cap: "round" };
const ST_DIM = { stroke: COL_MAIN, width: 0.6, extension: 0.12, headSize: 0.12 };

const PAD = 0.26;
const LBL_MAIN = { size: 8.5, color: COL_MAIN };
const LBL_REACT = { size: 8.5, color: COL_REACT };
const LBL_LOAD = { size: 8.5, color: COL_LOAD };
const LBL_INT = { size: 8.5, color: COL_INT };

// --- Struttura (concio AC + tratto x di CD) ---
polyline([A, C, S], ST_FRAME);

// --- Reazioni vincolari in A ---
arrow(-1.05, 0, -0.06, 0, { stroke: COL_REACT, width: 1.0, headSize: 0.16, headAngle: 25 });
arrow(0, -0.95, 0, -0.06, { stroke: COL_REACT, width: 1.0, headSize: 0.16, headAngle: 25 });

// --- Carico distribuito q su lunghezza x ---
const qTop = H + 0.50;
const qTip = H + 0.04;
for (const xPos of linspace(0, X, 10)) {
  arrow(xPos, qTop, xPos, qTip, { stroke: COL_LOAD, width: 0.9, headSize: 0.13, headAngle: 24 });
}

// --- Azioni interne sulla sezione x ---
arrow(X + 0.06, H, X + 1.05, H, { stroke: COL_INT, width: 1.0, headSize: 0.16, headAngle: 25 });
arrow(X, H - 0.06, X, H - 0.98, { stroke: COL_INT, width: 1.0, headSize: 0.16, headAngle: 25 });
arcArrow(X, H, 0.52, 196, 256, { stroke: COL_INT, width: 0.95, headSize: 0.13, headAngle: 25 });

// --- Quota lunghezza x ---
dimension(C, S, "", { ...ST_DIM, offset: 1.32, gap: 0.65 });

// --- Etichette ---
label("$A$", A, { ...LBL_MAIN, anchor: "above-right", dx: PAD, dy: PAD });
label("$C$", C, { ...LBL_MAIN, anchor: "below-right", dx: PAD, dy: -PAD });
label("$x$", [X / 2, H + 1.32], { ...LBL_MAIN, anchor: "above", dy: PAD });

label("$O_A$", [-1.05, 0], { ...LBL_REACT, anchor: "left", dx: -PAD });
label("$V_A$", [0, -0.52], { ...LBL_REACT, anchor: "right", dx: PAD });

label("$q$", [X / 2, qTop], { ...LBL_LOAD, anchor: "above", dy: 0.25 });

label("$N$", [X + 1.05, H], { ...LBL_INT, anchor: "right", dx: PAD });
label("$T$", [X, H - 0.54], { ...LBL_INT, anchor: "right", dx: PAD });
label("$M_f$", polar(0.52, 226, S), { ...LBL_INT, anchor: "below-left", dx: -0.25, dy: -0.25 });
```)
