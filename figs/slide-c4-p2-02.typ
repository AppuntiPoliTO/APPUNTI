// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0.0;
const yTop = 3.6;
const yMid = (yBot + yTop) / 2;

const xIn = 0.0;
const xSec = 0.8;
const xA = 1.95;
const xZL = 3.95;
const xV1 = 5.2;
const xR1 = 6.2;
const xL1 = 7.45;

const wA = 1.15;
const hA = 1.4;
const yA = 1.45;

const wZL = 1.15;
const hZL = 0.54;

const wR = 0.46;
const nCoils = 4;
const rCoil = 0.17;
const hRL = nCoils * 2 * rCoil;

const rNode = 0.055;
const rTerm = 0.07;
const HEAD = 0.14;

const COL_INK = "#000000";
const COL_I = "#1f4e8c";
const COL_V = "#8c3824";
const COL_AUX = "#666666";

const ST_WIRE = { stroke: COL_INK, width: 1.0, cap: "round", join: "miter" };
const ST_COMP = { stroke: COL_INK, width: 1.0, fill: "white" };
const ST_NODE = { stroke: COL_INK, width: 1.0, fill: COL_INK };
const ST_TERM = { stroke: COL_INK, width: 1.0, fill: "white" };
const ST_DASH = { stroke: COL_AUX, width: 0.5, dash: "dashed" };
const ST_I = { stroke: COL_I, width: 0.9, headSize: HEAD };
const ST_V = { stroke: COL_V, width: 0.9, headSize: HEAD };

// --- Helper freccia di tensione curva verso l'alto ---
function voltArrowUp(x, y1, y2, bulge) {
  const hc = (y2 - y1) / 2;
  const ym = (y1 + y2) / 2;
  const R = (hc * hc + bulge * bulge) / (2 * bulge);
  const cx = x + R - bulge;
  const alpha = deg(Math.asin(hc / R));
  arcArrow(cx, ym, R, 180 + alpha, 180 - alpha, ST_V);
}

// --- Sezione di ingresso ---
line([xSec, yBot - 0.3], [xSec, yTop + 0.35], ST_DASH);

// --- Conduttori principali ---
line([xIn, yTop], [xZL - wZL / 2, yTop], ST_WIRE);
line([xZL + wZL / 2, yTop], [xL1, yTop], ST_WIRE);
line([xIn, yBot], [xL1, yBot], ST_WIRE);

// --- Rami verticali ---
line([xA, yTop], [xA, yA + hA / 2], ST_WIRE);
line([xA, yA - hA / 2], [xA, yBot], ST_WIRE);

line([xR1, yTop], [xR1, yMid + hRL / 2], ST_WIRE);
line([xR1, yMid - hRL / 2], [xR1, yBot], ST_WIRE);

line([xL1, yTop], [xL1, yMid + hRL / 2], ST_WIRE);
line([xL1, yMid - hRL / 2], [xL1, yBot], ST_WIRE);

// --- Componenti ---
rect(xA - wA / 2, yA - hA / 2, wA, hA, ST_COMP);
rect(xZL - wZL / 2, yTop - hZL / 2, wZL, hZL, ST_COMP);
rect(xR1 - wR / 2, yMid - hRL / 2, wR, hRL, ST_COMP);

for (let i = 0; i < nCoils; i++) {
  const cy = (yMid - hRL / 2) + (2 * i + 1) * rCoil;
  arc(xL1, cy, rCoil, -90, 90, ST_WIRE);
}

// --- Nodi e morsetti ---
circle([xA, yTop], rNode, ST_NODE);
circle([xA, yBot], rNode, ST_NODE);
circle([xR1, yTop], rNode, ST_NODE);
circle([xR1, yBot], rNode, ST_NODE);

circle([xIn, yTop], rTerm, ST_TERM);
circle([xIn, yBot], rTerm, ST_TERM);

// --- Correnti e tensioni ---
voltArrowUp(xIn - 0.22, yBot + 0.35, yTop - 0.35, 0.18);
voltArrowUp(xV1, yBot + 0.35, yTop - 0.35, 0.18);

arrow([xA, 3.25], [xA, 2.55], ST_I);
arrow([2.3, yTop], [3.05, yTop], ST_I);

// --- Etichette ---
label('$V_("in")$', [xIn - 0.56, yMid], { anchor: "left", size: 9, color: COL_V });
label('$P_("in")$', [xSec, yTop + 0.84], { anchor: "above", dy: 0.08, size: 9, color: COL_INK });
label('$cos phi_("in")$', [xSec, yTop + 0.4], { anchor: "above", dy: 0.08, size: 9, color: COL_INK });

label("$I_A$", [xA, 2.9], { anchor: "right", dx: 0.18, size: 9, color: COL_I });
label("$P_A$", [xA, yA + 0.24], { anchor: "center", size: 9, color: COL_INK });
label("$Q_A$", [xA, yA - 0.24], { anchor: "center", size: 9, color: COL_INK });

label("$I_1$", [2.675, yTop], { anchor: "above", dy: 0.18, size: 9, color: COL_I });
label("$overline(Z)_L$", [xZL, yTop + hZL / 2], { anchor: "above", dy: 0.18, size: 9, color: COL_INK });

label("$V_1$", [xV1 - 0.35, yMid], { anchor: "left", size: 9, color: COL_V });
label("$R_1$", [xR1 + wR / 2, yMid], { anchor: "right", dx: 0.16, size: 9, color: COL_INK });
label("$L_1$", [xL1 + rCoil, yMid], { anchor: "right", dx: 0.18, size: 9, color: COL_INK });
```)
