// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 3.4;
const pA = [0.0, l];
const pC = [l, l];
const pD = [2 * l, l];
const pB = [2 * l, 0.0];

const rHinge = 0.085;
const hWall = 0.36;
const hHatch = 0.13;

const hTri = 0.28;
const wTri = 0.21;
const rWheel = 0.065;
const wGround = 0.36;
const rM = 0.40;

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";

const ST_FRAME = { stroke: COL_MAIN, width: 1.2, cap: "round", join: "round" };
const ST_HINGE = { fill: "white", stroke: COL_MAIN, width: 1.1 };
const ST_SUPP = { fill: "white", stroke: COL_MAIN, width: 1.0, join: "round" };
const ST_HATCH = { stroke: COL_MAIN, width: 0.55 };
const ST_LOAD = { stroke: COL_LOAD, width: 1.0, headSize: 0.15 };
const ST_DIM = { stroke: COL_MAIN, width: 0.55, headSize: 0.12, extension: 0.12, gap: 0.12, labelOpts: { size: 9 } };

// --- Helper vincoli ---
function fixedWall(x, y) {
  line([x, y - hWall], [x, y + hWall], { stroke: COL_MAIN, width: 1.2, cap: "round" });
  for (let yy = y - hWall + 0.08; yy <= y + hWall + 0.01; yy += 0.09) {
    line([x, yy], [x - hHatch, yy - hHatch], ST_HATCH);
  }
}

function rollerSupport(cx, cy) {
  const yBase = cy - hTri;
  const yWheel = yBase - rWheel;
  const yGround = yBase - 2 * rWheel;

  polygon([[cx, cy], [cx - wTri, yBase], [cx + wTri, yBase]], ST_SUPP);
  circle([cx - 0.11, yWheel], rWheel, ST_SUPP);
  circle([cx + 0.11, yWheel], rWheel, ST_SUPP);
  line([cx - wGround, yGround], [cx + wGround, yGround], { stroke: COL_MAIN, width: 1.0, cap: "round" });
  for (let x = cx - wGround + 0.09; x <= cx + wGround + 0.01; x += 0.09) {
    line([x, yGround], [x - 0.12, yGround - 0.12], ST_HATCH);
  }
  circle([cx, cy], rHinge, ST_HINGE);
}

// --- Struttura e vincoli ---
polyline([pA, pD, pB], ST_FRAME);
fixedWall(pA[0], pA[1]);
circle(pC, rHinge, ST_HINGE);
rollerSupport(pB[0], pB[1]);

// --- Coppia concentrata ---
arcArrow(pD[0], pD[1], rM, 78, -112, ST_LOAD);

// --- Quote ---
dimension(pA, pC, "$l$", { ...ST_DIM, offset: 0.78 });
dimension(pC, pD, "$l$", { ...ST_DIM, offset: 0.78 });
dimension(pB, pD, "$l$", { ...ST_DIM, offset: -0.95 });

// --- Etichette ---
label("$A$", pA, { anchor: "above-right", dx: 0.12, dy: 0.10, size: 9 });
label("$C$", pC, { anchor: "below", dy: -0.14, size: 9 });
label("$B$", pB, { anchor: "above-left", dx: -0.14, dy: 0.10, size: 9 });
label("$M$", polar(0.50, 45, pD), { anchor: "above-right", size: 9, color: COL_LOAD });
```)
