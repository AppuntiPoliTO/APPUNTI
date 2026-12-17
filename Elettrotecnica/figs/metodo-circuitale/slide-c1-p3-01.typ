// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const W = 5.4;
const H = 3.2;
const xLeft = -W / 2;
const xRight = W / 2;
const yBot = -H / 2;
const yTop = H / 2;

const bw = 1.4;
const bh = 0.72;
const xTL = -1.15;
const xTR = 1.15;

const COL_WIRE = "#000000";
const COL_VOLT = "#8c3824";

const ST_WIRE = { stroke: COL_WIRE, width: 1.0, fill: null };
const ST_COMP = { stroke: COL_WIRE, width: 1.0, fill: "white" };
const ST_VOLT = { stroke: COL_VOLT, width: 0.9, headSize: 0.14, headAngle: 25 };
const ST_LOOP = { stroke: COL_WIRE, width: 0.9, headSize: 0.14, headAngle: 25 };

const ARC_R = 1.45;
const ARC_HALF = 32;
const ARC_GAP = 0.14;
const ARC_IN = ARC_R * Math.cos(rad(ARC_HALF)) - (bh / 2 + ARC_GAP);
const APEX_OUT = ARC_R - ARC_IN;
const LBL_GAP = 0.16;
const R_LOOP = 0.65;

// --- Conduttori della maglia ---
rect(xLeft, yBot, W, H, ST_WIRE);

// --- Bipoli rettangolari ---
rect(xTL - bw / 2, yTop - bh / 2, bw, bh, ST_COMP);
rect(xTR - bw / 2, yTop - bh / 2, bw, bh, ST_COMP);
rect(xRight - bh / 2, -bw / 2, bh, bw, ST_COMP);
rect(xLeft - bh / 2, -bw / 2, bh, bw, ST_COMP);
rect(-bw / 2, yBot - bh / 2, bw, bh, ST_COMP);

// --- Frecce curve di tensione ---
arcArrow(xRight - ARC_IN, 0, ARC_R, -ARC_HALF, ARC_HALF, ST_VOLT);
arcArrow(xTR, yTop - ARC_IN, ARC_R, 90 - ARC_HALF, 90 + ARC_HALF, ST_VOLT);
arcArrow(xTL, yTop - ARC_IN, ARC_R, 90 + ARC_HALF, 90 - ARC_HALF, ST_VOLT);
arcArrow(xLeft + ARC_IN, 0, ARC_R, 180 + ARC_HALF, 180 - ARC_HALF, ST_VOLT);
arcArrow(0, yBot + ARC_IN, ARC_R, 270 + ARC_HALF, 270 - ARC_HALF, ST_VOLT);

// --- Verso di percorrenza antiorario ---
arcArrow(0, 0, R_LOOP, 115, 425, ST_LOOP);

// --- Etichette ---
label("$v_1$", xRight + APEX_OUT, 0, { anchor: "right", dx: LBL_GAP, size: 9, color: COL_VOLT });
label("$v_2$", xTR, yTop + APEX_OUT, { anchor: "above", dy: LBL_GAP, size: 9, color: COL_VOLT });
label("$v_3$", xTL, yTop + APEX_OUT, { anchor: "above", dy: LBL_GAP, size: 9, color: COL_VOLT });
label("$v_4$", xLeft - APEX_OUT, 0, { anchor: "left", dx: -LBL_GAP, size: 9, color: COL_VOLT });
label("$v_5$", 0, yBot - APEX_OUT, { anchor: "below", dy: -LBL_GAP, size: 9, color: COL_VOLT });
```)
