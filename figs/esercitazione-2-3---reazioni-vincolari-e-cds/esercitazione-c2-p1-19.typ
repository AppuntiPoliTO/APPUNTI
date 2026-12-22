// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici condivisi ---
const l = 2.15;
const h = 0.95;
const xD = 0.30;
const xA = xD + l;
const xE = xD + 3 * l;
const xB = xD + 4 * l;
const xH = xD + 5 * l;

const yM = 1.85;
const yT = 4.35;
const yN = 6.55;

// --- Palette e stili ---
const COL_GREEN = "#2e6b3e";
const COL_BLUE = "#1f4e8c";
const COL_FILL = "#d0e1f9";
const COL_FRAME = "#1a1a1a";
const FONT_SIZE = 8.5;
const HATCH_STEP = 0.12;

// --- Helper grafici ---
function drawTStructure(yBase) {
  line(xD, yBase, xH, yBase, { stroke: COL_FRAME, width: 1.3, cap: "square" });
  line(xE, yBase, xE, yBase + h, { stroke: COL_FRAME, width: 1.3, cap: "square" });
}

function drawZeroCross(x, y, color) {
  const r = 0.115;
  line(x - r, y - r, x + r, y + r, { stroke: color, width: 1.0, cap: "round" });
  line(x - r, y + r, x + r, y - r, { stroke: color, width: 1.0, cap: "round" });
}

function signBadge(x, y, sym, color, radius) {
  const r = radius || 0.135;
  circle(x, y, r, { fill: "white", stroke: color, width: 0.6 });
  label("$" + sym + "$", x, y, { anchor: "center", size: 7.2, color });
}

function hatchVert(x0, x1, yBotFn, yTopFn, color) {
  const n = Math.floor((x1 - x0) / HATCH_STEP);
  for (let i = 1; i < n; i++) {
    const x = x0 + i * HATCH_STEP;
    const yb = yBotFn(x);
    const yt = yTopFn(x);
    if (Math.abs(yt - yb) > 0.02) {
      line(x, yb, x, yt, { stroke: color, width: 0.35, strokeOpacity: 0.45 });
    }
  }
}

function hatchHoriz(xLeftFn, xRightFn, y0, y1, color) {
  const n = Math.floor((y1 - y0) / HATCH_STEP);
  for (let i = 1; i < n; i++) {
    const y = y0 + i * HATCH_STEP;
    const xl = xLeftFn(y);
    const xr = xRightFn(y);
    if (Math.abs(xr - xl) > 0.02) {
      line(xl, y, xr, y, { stroke: color, width: 0.35, strokeOpacity: 0.45 });
    }
  }
}

// --- Diagramma superiore: Sforzo Normale N ---
const hN = 0.52;
const nPts = [
  [xA, yN],
  [xA, yN + hN],
  [xE, yN + hN],
  [xE, yN]
];

polygon(nPts, { fill: COL_FILL, stroke: null });
hatchVert(xA, xE, () => yN, () => yN + hN, COL_GREEN);
polyline(nPts, { stroke: COL_GREEN, width: 0.85 });
drawTStructure(yN);

drawZeroCross((xD + xA) / 2, yN, COL_GREEN);
drawZeroCross(xE, yN + h * 0.55, COL_GREEN);
drawZeroCross((xE + xH) / 2, yN, COL_GREEN);
signBadge((xA + xE) / 2, yN + hN / 2, "-", COL_GREEN);

label('$-120 "N"$', (xA + xE) / 2, yN + hN + 0.08, { anchor: "above", size: FONT_SIZE });
label("$N$", xH + 0.65, yN, { anchor: "right", size: FONT_SIZE + 0.5 });

// --- Diagramma centrale: Taglio T ---
const hT_DA = 0.68;
const hT_AB = 0.42;
const wT_GE = 0.85;

const tDAPts = [[xD, yT], [xD, yT + hT_DA], [xA, yT + hT_DA], [xA, yT]];
const tABPts = [[xA, yT], [xA, yT - hT_AB], [xB, yT - hT_AB], [xB, yT]];
const tGEPts = [[xE, yT], [xE + wT_GE, yT], [xE + wT_GE, yT + h], [xE, yT + h]];

polygon(tDAPts, { fill: COL_FILL, stroke: null });
polygon(tABPts, { fill: COL_FILL, stroke: null });
polygon(tGEPts, { fill: COL_FILL, stroke: null });

hatchVert(xD, xA, () => yT, () => yT + hT_DA, COL_GREEN);
hatchVert(xA, xB, () => yT - hT_AB, () => yT, COL_GREEN);
hatchHoriz(() => xE, () => xE + wT_GE, yT, yT + h, COL_GREEN);

polyline(tDAPts, { stroke: COL_GREEN, width: 0.85 });
polyline(tABPts, { stroke: COL_GREEN, width: 0.85 });
polyline(tGEPts, { stroke: COL_GREEN, width: 0.85 });
drawTStructure(yT);

drawZeroCross((xB + xH) / 2, yT, COL_GREEN);
signBadge((xD + xA) / 2, yT + hT_DA / 2, "+", COL_GREEN);
signBadge((xA + xB) / 2, yT - hT_AB / 2, "-", COL_GREEN);
signBadge(xE + wT_GE / 2, yT + h / 2, "-", COL_GREEN);

label('$80 "N"$', (xD + xA) / 2, yT + hT_DA + 0.08, { anchor: "above", size: FONT_SIZE });
label('$-11,67 "N"$', xB, yT - hT_AB - 0.08, { anchor: "below", size: FONT_SIZE });
label('$-120 "N"$', xE + wT_GE / 2, yT + h + 0.08, { anchor: "above", size: FONT_SIZE });
label("$T$", xH + 0.65, yT, { anchor: "right", size: FONT_SIZE + 0.5 });

// --- Diagramma inferiore: Momento Flettente M_f ---
const dA = 1.15;
const dEm = 0.85;
const dEp = 0.28;
const wM_GE = 0.68;

const mDAPts = [[xD, yM], [xA, yM - dA], [xA, yM]];
const mAEPts = [[xA, yM], [xA, yM - dA], [xE, yM - dEm], [xE, yM]];
const mEBPts = [[xE, yM], [xE, yM - dEp], [xB, yM]];
const mGEPts = [[xE, yM], [xE + wM_GE, yM], [xE, yM + h]];

polygon(mDAPts, { fill: COL_FILL, stroke: null });
polygon(mAEPts, { fill: COL_FILL, stroke: null });
polygon(mEBPts, { fill: COL_FILL, stroke: null });
polygon(mGEPts, { fill: COL_FILL, stroke: null });

hatchVert(xD, xA, x => yM - dA * ((x - xD) / (xA - xD)), () => yM, COL_BLUE);
hatchVert(xA, xE, x => yM - (dA + (dEm - dA) * ((x - xA) / (xE - xA))), () => yM, COL_BLUE);
hatchVert(xE, xB, x => yM - dEp * (1 - (x - xE) / (xB - xE)), () => yM, COL_BLUE);
hatchHoriz(() => xE, y => xE + wM_GE * (1 - (y - yM) / h), yM, yM + h, COL_BLUE);

polyline([[xD, yM], [xA, yM - dA], [xE, yM - dEm], [xE, yM]], { stroke: COL_BLUE, width: 0.85 });
line(xA, yM, xA, yM - dA, { stroke: COL_BLUE, width: 0.7 });
polyline([[xE, yM], [xE, yM - dEp], [xB, yM]], { stroke: COL_BLUE, width: 0.85 });
polyline(mGEPts, { stroke: COL_BLUE, width: 0.85 });
drawTStructure(yM);

drawZeroCross((xB + xH) / 2, yM, COL_BLUE);
signBadge(xD + (xA - xD) * 0.65, yM - dA * 0.34, "+", COL_BLUE);
signBadge((xA + xE) / 2, yM - (dA + dEm) * 0.25, "+", COL_BLUE);
signBadge(xE + 0.22, yM + 0.26, "+", COL_BLUE, 0.12);

label('$32 "Nm"$', xA, yM - dA - 0.08, { anchor: "below", size: FONT_SIZE });
label('$22,67 "Nm"$', xE - 0.05, yM - dEm - 0.08, { anchor: "below", size: FONT_SIZE });
label('$4,67 "Nm"$', xE + 0.08, yM - dEp - 0.08, { anchor: "below-right", size: FONT_SIZE });
label('$18 "Nm"$', xE + 0.56, yM + 0.34, { anchor: "right", size: FONT_SIZE });
label("$M_f$", xH + 0.65, yM, { anchor: "right", size: FONT_SIZE + 0.5 });
```)
