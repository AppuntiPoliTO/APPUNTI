// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 3.0;
const halfL = l / 2;
const twoL = 2 * l;
const gap = 1.4;

const xA = 0.0;
const xC1 = halfL;
const xC2 = xC1 + gap;
const xB = xC2 + halfL;

const y0 = 0.0;
const yMid = l;
const yTop = twoL;

const rPin = 0.075;
const rDot = 0.045;
const lenF = 1.25;
const lenR = 1.15;
const lenV = 1.15;
const lenHc = 0.62;
const lenVc = 1.15;

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";
const COL_REACT = "#1f4e8c";
const COL_DIM = "#222222";

const ST_FRAME = { stroke: COL_MAIN, width: 1.2, cap: "round", join: "round" };
const ST_PIN = { fill: "white", stroke: COL_MAIN, width: 1.0 };
const ST_DOT = { fill: COL_MAIN, stroke: null };
const ST_LOAD = { stroke: COL_LOAD, width: 1.0, headSize: 0.16 };
const ST_REACT = { stroke: COL_REACT, width: 1.0, headSize: 0.15 };
const ST_DIM = { stroke: COL_DIM, width: 0.55, headSize: 0.12, extension: 0.12, gap: 0.06, labelOpts: { size: 8.5 } };

// --- Semitelaio sinistro AC ---
polyline([[xA, y0], [xA, yTop], [xC1, yTop]], ST_FRAME);
circle([xA, y0], rDot, ST_DOT);
circle([xC1, yTop], rPin, ST_PIN);

// --- Semitelaio destro BC ---
polyline([[xC2, yTop], [xB, yTop], [xB, y0]], ST_FRAME);
circle([xC2, yTop], rDot, ST_DOT);
circle([xB, y0], rDot, ST_DOT);

// --- Carichi su AC ---
arrow([xA - lenF, yMid], [xA - 0.05, yMid], ST_LOAD);
arrow([xC1, yTop + lenF], [xC1, yTop + rPin + 0.04], ST_LOAD);

// --- Reazioni su AC ---
arrow([xA - 0.05, y0], [xA - lenR, y0], ST_REACT);
arrow([xA, y0 - lenV], [xA, y0 - 0.05], ST_REACT);
arrow([xC1 + lenHc, yTop], [xC1 + rPin + 0.04, yTop], ST_REACT);
arrow([xC1, yTop - lenVc], [xC1, yTop - rPin - 0.04], ST_REACT);

// --- Reazioni su BC ---
arrow([xB - 0.05, y0], [xB - lenR, y0], ST_REACT);
arrow([xB, y0 - lenV], [xB, y0 - 0.05], ST_REACT);
arrow([xC2 - lenHc, yTop], [xC2 - 0.05, yTop], ST_REACT);
arrow([xC2, yTop - 0.05], [xC2, yTop - lenVc], ST_REACT);

// --- Quote ---
dimension([xC2, yTop], [xB, yTop], "$l / 2$", { ...ST_DIM, offset: 0.65 });
dimension([xB, y0], [xB, yMid], "$l$", { ...ST_DIM, offset: -0.90 });
dimension([xB, yMid], [xB, yTop], "$l$", { ...ST_DIM, offset: -0.90 });

// --- Etichette ---
label("$A$", [xA, y0], { anchor: "above-right", dx: 0.10, dy: 0.10, size: 8.5 });
label("$B$", [xB, y0], { anchor: "above-right", dx: 0.12, dy: 0.10, size: 8.5 });
label("$C$", [xC1, yTop], { anchor: "above-right", dx: 0.10, dy: 0.10, size: 8.5 });
label("$C$", [xC2, yTop], { anchor: "below-left", dx: -0.10, dy: -0.10, size: 8.5 });

label("$F$", [xA - lenF * 0.52, yMid], { anchor: "above", dy: 0.10, size: 8.5, color: COL_LOAD });
label("$F$", [xC1, yTop + lenF * 0.58], { anchor: "left", dx: -0.11, size: 8.5, color: COL_LOAD });

label("$H_A$", [xA - lenR * 0.54, y0], { anchor: "above", dy: 0.10, size: 8.5, color: COL_REACT });
label("$V_A$", [xA, y0 - lenV * 0.58], { anchor: "right", dx: 0.11, size: 8.5, color: COL_REACT });

label("$H_C$", [xC1 + 0.36, yTop], { anchor: "below", dy: -0.10, size: 8.5, color: COL_REACT });
label("$V_C$", [xC1, yTop - lenVc * 0.60], { anchor: "left", dx: -0.11, size: 8.5, color: COL_REACT });

label("$H_B$", [xB - lenR * 0.54, y0], { anchor: "above", dy: 0.10, size: 8.5, color: COL_REACT });
label("$V_B$", [xB, y0 - lenV * 0.58], { anchor: "right", dx: 0.11, size: 8.5, color: COL_REACT });

label("$H_C$", [xC2 - 0.36, yTop], { anchor: "above", dy: 0.10, size: 8.5, color: COL_REACT });
label("$V_C$", [xC2, yTop - lenVc * 0.60], { anchor: "right", dx: 0.11, size: 8.5, color: COL_REACT });
```)
