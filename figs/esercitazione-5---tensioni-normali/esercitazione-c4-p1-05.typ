// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_STRUCT = "#000000";
const COL_FORCE = "#8c3824";
const COL_FILL = "#e6e6e6";
const COL_SEP = "#666666";

const L1 = 1.8;
const L2 = 2.7;
const x1 = -L2 / 2;
const x2 = L2 / 2;
const xLeft = x1 - L1;
const xRight = x2 + L1;
const Ltot = xRight - xLeft;

const hBar = 0.64;
const yBot = -hBar / 2;
const yTop = hBar / 2;

const fLenQ = 1.05;
const fLenP = 0.85;

const ST_MAIN = { stroke: COL_STRUCT, width: 1.0 };
const ST_SEP = { stroke: COL_SEP, width: 0.75, dash: "dashed" };
const ST_FORCE = { stroke: COL_FORCE, width: 1.1, headSize: 0.17, headAngle: 24 };
const ST_DIM = { stroke: COL_STRUCT, width: 0.48, headSize: 0.12 };

// --- Asta e linee di separazione ---
rect(xLeft, yBot, Ltot, hBar, { fill: COL_FILL, stroke: null });
line([x1, yBot], [x1, yTop + 0.42], ST_SEP);
line([x2, yBot], [x2, yTop + 0.42], ST_SEP);
rect(xLeft, yBot, Ltot, hBar, { fill: null, ...ST_MAIN });

// --- Forze assiali ---
arrow([xLeft, 0], [xLeft - fLenQ, 0], ST_FORCE);
arrow([xRight, 0], [xRight + fLenQ, 0], ST_FORCE);
arrow([x1, 0], [x1 + fLenP, 0], ST_FORCE);
arrow([x2, 0], [x2 - fLenP, 0], ST_FORCE);

// --- Quote ---
const dimOpts = {
  offset: -0.56,
  extension: 0.10,
  gap: 0.05,
  labelOpts: { size: 8.5 },
  ...ST_DIM
};
dimension([xLeft, yBot], [x1, yBot], "$L_1$", dimOpts);
dimension([x1, yBot], [x2, yBot], "$L_2$", dimOpts);
dimension([x2, yBot], [xRight, yBot], "$L_1$", dimOpts);

// --- Etichette ---
label("$Q$", [xLeft - fLenQ / 2, yTop], { anchor: "above", dy: 0.12, size: 9, color: COL_FORCE });
label("$Q$", [xRight + fLenQ / 2, yTop], { anchor: "above", dy: 0.12, size: 9, color: COL_FORCE });
label("$P$", [x1 + fLenP / 2, yTop], { anchor: "above", dy: 0.12, size: 9, color: COL_FORCE });
label("$P$", [x2 - fLenP / 2, yTop], { anchor: "above", dy: 0.12, size: 9, color: COL_FORCE });
```)
