// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const L = 4.2;
const h = 3.9;
const s = 1.25;
const yC = h + s;
const pLen = 1.25;

const hingeW = 0.34;
const hingeH = 0.21;
const triW = 0.28;
const triH = 0.19;
const rRoll = 0.07;
const xRoll = -triW - rRoll;
const xRollWall = -triW - 2 * rRoll;
const hatchDepth = 0.13;

const dimOffLR = 0.92;
const dimOffTop = 0.78;

// --- Stili ---
const ST_FRAME = { stroke: "#000000", width: 1.2, join: "miter", cap: "round" };
const ST_SUPPORT = { stroke: "#000000", width: 0.6, fill: "white", join: "miter" };
const ST_WALL = { stroke: "#000000", width: 0.6, cap: "butt" };
const ST_HATCH = { stroke: "#000000", width: 0.45, cap: "butt" };
const ST_DIM = { stroke: "#000000", width: 0.6, extension: 0.12, gap: 0.08, headSize: 0.13 };
const ST_FORCE = { stroke: "#8c3824", width: 1.0, headSize: 0.18, headAngle: 24 };
const LBL_MAIN = { size: 9, color: "#000000" };
const LBL_FORCE = { size: 9, color: "#8c3824" };

// --- Helper parete ---
function wallLeft(xWall, yCenter, halfLen) {
  line(xWall, yCenter - halfLen, xWall, yCenter + halfLen, ST_WALL);
  for (const y of linspace(yCenter - halfLen + 0.04, yCenter + halfLen - 0.04, 7)) {
    line(xWall, y, xWall - hatchDepth, y - hatchDepth, ST_HATCH);
  }
}

// --- Vincoli a parete sinistra ---
wallLeft(-hingeW, 0, hingeH + 0.08);
polygon([[0, 0], [-hingeW, hingeH], [-hingeW, -hingeH]], ST_SUPPORT);

wallLeft(xRollWall, h, triH + 0.08);
circle(xRoll, h + 0.095, rRoll, ST_SUPPORT);
circle(xRoll, h - 0.095, rRoll, ST_SUPPORT);
polygon([[0, h], [-triW, h + triH], [-triW, h - triH]], ST_SUPPORT);

// --- Struttura a L ---
polyline([[0, 0], [0, yC], [L, yC]], ST_FRAME);

// --- Forza concentrata P ---
arrow([L, yC], [L, yC - pLen], ST_FORCE);

// --- Quote ---
dimension([0, h], [0, 0], "$h$", { ...ST_DIM, offset: dimOffLR, labelOpts: LBL_MAIN });
dimension([0, yC], [0, h], "$s$", { ...ST_DIM, offset: dimOffLR, labelOpts: LBL_MAIN });
dimension([0, yC], [L, yC], "$L$", { ...ST_DIM, offset: dimOffTop, labelOpts: LBL_MAIN });

// --- Etichette ---
label("$A$", [0, 0], { ...LBL_MAIN, anchor: "below-right", dx: 0.25, dy: -0.25 });
label("$B$", [0, h], { ...LBL_MAIN, anchor: "right", dx: 0.28 });
label("$C$", [0, yC], { ...LBL_MAIN, anchor: "above-left", dx: -0.26, dy: 0.26 });
label("$D$", [L, yC], { ...LBL_MAIN, anchor: "right", dx: 0.28, dy: 0.04 });
label("$P$", [L, yC - pLen / 2], { ...LBL_FORCE, anchor: "right", dx: 0.28 });
```)
