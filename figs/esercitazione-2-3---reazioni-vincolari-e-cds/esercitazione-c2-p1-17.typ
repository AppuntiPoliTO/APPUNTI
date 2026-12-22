// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri di layout e geometria del telaio ---
const yBot = 0.75;
const yMid = 2.65;
const yTop = 4.55;
const LBeam = 2.75;

const xColA = 1.15;
const xColB = 6.15;
const xColC = 11.30;

// --- Palette e stili ---
const COL_GREEN = "#2e6b3e";
const COL_BLUE = "#1f4e8c";
const COL_FILL = "#d0e1f9";
const COL_FRAME = "#1a1a1a";
const FONT_SIZE = 8.5;
const HATCH_STEP = 0.10;

// --- Helper grafici ---
function drawFrame(xCol) {
  polyline(
    [[xCol, yBot], [xCol, yTop], [xCol + LBeam, yTop]],
    { stroke: COL_FRAME, width: 1.35, cap: "square", join: "miter" }
  );
}

function drawZeroCross(x, y, color) {
  const r = 0.12;
  line(x - r, y - r, x + r, y + r, { stroke: color, width: 1.0, cap: "round" });
  line(x - r, y + r, x + r, y - r, { stroke: color, width: 1.0, cap: "round" });
}

function signBadge(x, y, sym, color) {
  circle(x, y, 0.145, { fill: "white", stroke: color, width: 0.6 });
  label("$" + sym + "$", x, y, { anchor: "center", size: 7.5, color });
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

// --- Pannello (a): Sforzo Normale N ---
const wNCol = 0.85;
const hNBeam = 0.48;

const nColPts = [
  [xColA, yBot],
  [xColA - wNCol, yBot],
  [xColA - wNCol, yTop],
  [xColA, yTop]
];
const nBeamPts = [
  [xColA, yTop],
  [xColA, yTop + hNBeam],
  [xColA + LBeam, yTop + hNBeam],
  [xColA + LBeam, yTop]
];

polygon(nColPts, { fill: COL_FILL, stroke: null });
polygon(nBeamPts, { fill: COL_FILL, stroke: null });
hatchHoriz(() => xColA - wNCol, () => xColA, yBot, yTop, COL_GREEN);
hatchVert(xColA, xColA + LBeam, () => yTop, () => yTop + hNBeam, COL_GREEN);
polyline(nColPts.slice(0, 4), { stroke: COL_GREEN, width: 0.85 });
polyline(nBeamPts.slice(0, 4), { stroke: COL_GREEN, width: 0.85 });
drawFrame(xColA);

signBadge(xColA - wNCol / 2, yMid, "-", COL_GREEN);
signBadge(xColA + LBeam / 2, yTop + hNBeam / 2, "-", COL_GREEN);

label('$-29343 "N"$', xColA - wNCol / 2, yBot - 0.08, { anchor: "below", size: FONT_SIZE });
label('$-1000 "N"$', xColA + LBeam * 0.65, yTop + hNBeam + 0.08, { anchor: "above", size: FONT_SIZE });
label("$N$", xColA + 0.95, 0.12, { anchor: "center", size: FONT_SIZE + 0.5 });

// --- Pannello (b): Taglio T ---
const wTCol = 0.80;
const hTLeft = 0.85;
const hTRight = 0.77;
const uZeroT = 29343 / (29343 + 26657);
const xZeroT = xColB + uZeroT * LBeam;

const tColPts = [
  [xColB, yMid],
  [xColB - wTCol, yMid],
  [xColB - wTCol, yTop],
  [xColB, yTop]
];
const tPosPts = [
  [xColB, yTop],
  [xColB, yTop + hTLeft],
  [xZeroT, yTop]
];
const tNegPts = [
  [xZeroT, yTop],
  [xColB + LBeam, yTop - hTRight],
  [xColB + LBeam, yTop]
];

polygon(tColPts, { fill: COL_FILL, stroke: null });
polygon(tPosPts, { fill: COL_FILL, stroke: null });
polygon(tNegPts, { fill: COL_FILL, stroke: null });
hatchHoriz(() => xColB - wTCol, () => xColB, yMid, yTop, COL_GREEN);
hatchVert(
  xColB, xZeroT,
  () => yTop,
  x => yTop + hTLeft * (1 - (x - xColB) / (xZeroT - xColB)),
  COL_GREEN
);
hatchVert(
  xZeroT, xColB + LBeam,
  x => yTop - hTRight * ((x - xZeroT) / (xColB + LBeam - xZeroT)),
  () => yTop,
  COL_GREEN
);
polyline(tColPts, { stroke: COL_GREEN, width: 0.85 });
polyline([[xColB, yTop], [xColB, yTop + hTLeft], [xColB + LBeam, yTop - hTRight], [xColB + LBeam, yTop]], { stroke: COL_GREEN, width: 0.85 });
drawFrame(xColB);
drawZeroCross(xColB, (yBot + yMid) / 2, COL_GREEN);

signBadge(xColB - wTCol / 2, (yMid + yTop) / 2, "-", COL_GREEN);
signBadge(xColB + (xZeroT - xColB) * 0.30, yTop + hTLeft * 0.34, "+", COL_GREEN);
signBadge(xZeroT + (xColB + LBeam - xZeroT) * 0.68, yTop - hTRight * 0.34, "-", COL_GREEN);

label('$-1000 "N"$', xColB - wTCol / 2, yMid - 0.08, { anchor: "below", size: FONT_SIZE });
label('$+29343 "N"$', xColB + 0.04, yTop + hTLeft + 0.08, { anchor: "above", size: FONT_SIZE });
label('$-26657 "N"$', xColB + LBeam, yTop - hTRight - 0.08, { anchor: "below", size: FONT_SIZE });
label("$T$", xColB + 0.95, 0.12, { anchor: "center", size: FONT_SIZE + 0.5 });

// --- Pannello (c): Momento Flettente M_f ---
const wMCol = 0.95;
const hMNeg = 0.65;
const uZeroM = 0.12;
const cM = hMNeg / uZeroM;
function mBeamOffset(u) {
  return (1 - u) * (hMNeg - cM * u);
}
const uPeakM = 0.5 * (1 + uZeroM);
const xPeakM = xColC + uPeakM * LBeam;
const yPeakM = yTop + mBeamOffset(uPeakM);

const mColPts = [
  [xColC, yMid],
  [xColC - wMCol, yTop],
  [xColC, yTop]
];

const samplesM = 100;
const mNegPoly = [[xColC, yTop]];
for (let i = 0; i <= 20; i++) {
  const u = uZeroM * (i / 20);
  mNegPoly.push([xColC + u * LBeam, yTop + mBeamOffset(u)]);
}
const mPosPoly = [[xColC + uZeroM * LBeam, yTop]];
for (let i = 0; i <= samplesM; i++) {
  const u = uZeroM + (1 - uZeroM) * (i / samplesM);
  mPosPoly.push([xColC + u * LBeam, yTop + mBeamOffset(u)]);
}

const mCurvePts = [];
for (let i = 0; i <= samplesM; i++) {
  const u = i / samplesM;
  mCurvePts.push([xColC + u * LBeam, yTop + mBeamOffset(u)]);
}

polygon(mColPts, { fill: COL_FILL, stroke: null });
polygon(mNegPoly, { fill: COL_FILL, stroke: null });
polygon(mPosPoly, { fill: COL_FILL, stroke: null });

hatchHoriz(
  y => xColC - wMCol * ((y - yMid) / (yTop - yMid)),
  () => xColC,
  yMid, yTop, COL_BLUE
);
hatchVert(
  xColC, xColC + uZeroM * LBeam,
  () => yTop,
  x => yTop + mBeamOffset((x - xColC) / LBeam),
  COL_BLUE
);
hatchVert(
  xColC + uZeroM * LBeam, xColC + LBeam,
  x => yTop + mBeamOffset((x - xColC) / LBeam),
  () => yTop,
  COL_BLUE
);

line(xPeakM, yTop, xPeakM, yPeakM, { stroke: COL_BLUE, width: 0.6 });
polyline(mColPts, { stroke: COL_BLUE, width: 0.85 });
polyline([[xColC, yTop], ...mCurvePts], { stroke: COL_BLUE, width: 0.85 });
drawFrame(xColC);
drawZeroCross(xColC, (yBot + yMid) / 2, COL_BLUE);

signBadge(xColC - 0.34, yMid + (yTop - yMid) * 0.72, "-", COL_BLUE);
signBadge(xColC + 0.34, yTop + 0.36, "-", COL_BLUE);
signBadge(xColC + LBeam * 0.73, yTop - 0.45, "+", COL_BLUE);

label('$-10000 "Nm"$', xColC - 0.16, yTop + 0.08, { anchor: "above-left", size: FONT_SIZE });
label('$-9400 "Nm"$', xColC + 0.06, yTop + hMNeg + 0.02, { anchor: "above-right", size: FONT_SIZE });
label('$+44413 "Nm"$', xPeakM, yPeakM - 0.08, { anchor: "below", size: FONT_SIZE });
label("$0$", xColC + LBeam + 0.06, yTop + 0.06, { anchor: "above-right", size: FONT_SIZE });
label("$M_f$", xColC + 0.95, 0.12, { anchor: "center", size: FONT_SIZE + 0.5 });
```)
