// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const yAxis = 0;
const rShaft = 0.24;

const xO = 0.0;
const xG2 = 2.65;
const wG2 = 0.80;
const r2 = 1.90;
const R2Out = 2.25;

const sDist = 2.35;
const lDist = 7.40;
const bDist = 2.25;

const xA = xG2 + sDist;
const xB = xA + lDist;
const xG3 = xB - bDist;
const wG3 = 0.72;
const r3 = 1.05;
const R3Out = 1.32;

const wBrg = 0.84;
const rIn1 = 0.44;
const rBallC = 0.58;
const rBall = 0.16;
const rOut0 = 0.72;
const rOut1 = 0.92;

const xShaftEnd = xB + 0.96;
const xAxisStart = 1.48;
const xAxisEnd = xShaftEnd + 0.35;

// --- Stili ---
const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";
const COL_HATCH = "#333333";

const ST_MAIN = { stroke: COL_MAIN, width: 1.2 };
const ST_BRG = { stroke: COL_MAIN, width: 0.8 };
const ST_BRG_INNER = { stroke: COL_MAIN, width: 0.65 };
const ST_HATCH = { stroke: COL_HATCH, width: 0.38 };
const ST_AXIS = { stroke: "#333333", width: 0.45, dash: "dash-dotted" };
const ST_LOAD = { stroke: COL_LOAD, width: 1.0, headSize: 0.14 };
const ST_DIM_LINE = { stroke: COL_MAIN, width: 0.55 };
const ST_DIM = {
  extension: 0.10,
  gap: 0.06,
  headSize: 0.11,
  stroke: COL_MAIN,
  width: 0.55,
  labelOpts: { size: 8.5, color: COL_MAIN }
};

// --- Helper geometrici ---
function hatchRect(x, y, w, h, step = 0.11, dir = 1) {
  if (dir === 1) {
    for (let d = -h + step * 0.5; d < w; d += step) {
      const x1 = x + Math.max(0, d);
      const y1 = y + Math.max(0, -d);
      const x2 = x + Math.min(w, d + h);
      const y2 = y + Math.min(h, w - d);
      if (x2 > x1 + 1e-4) line(x1, y1, x2, y2, ST_HATCH);
    }
  } else {
    for (let d = step * 0.5; d < w + h; d += step) {
      const x1 = x + Math.max(0, d - h);
      const y1 = y + Math.min(h, d);
      const x2 = x + Math.min(w, d);
      const y2 = y + Math.max(0, d - w);
      if (x2 > x1 + 1e-4) line(x1, y1, x2, y2, ST_HATCH);
    }
  }
}

function drawBearing(xc) {
  const x0 = xc - wBrg / 2;
  for (const s of [1, -1]) {
    const yIn = s === 1 ? yAxis + rShaft : yAxis - rIn1;
    const hIn = rIn1 - rShaft;
    const yOut = s === 1 ? yAxis + rOut0 : yAxis - rOut1;
    const hOut = rOut1 - rOut0;
    const yBox = s === 1 ? yAxis + rShaft : yAxis - rOut1;
    const hBox = rOut1 - rShaft;

    rect(x0, yBox, wBrg, hBox, { fill: "white", stroke: null });
    hatchRect(x0, yIn, wBrg, hIn, 0.11, 1);
    rect(x0, yIn, wBrg, hIn, { ...ST_BRG_INNER, fill: null });
    hatchRect(x0, yOut, wBrg, hOut, 0.11, 1);
    rect(x0, yOut, wBrg, hOut, { ...ST_BRG_INNER, fill: null });
    circle(xc, yAxis + s * rBallC, rBall, { fill: "white", stroke: COL_MAIN, width: 0.75 });
    rect(x0, yBox, wBrg, hBox, { ...ST_BRG, fill: null });
  }
}

function drawHousingB(xc) {
  const xL = xc - wBrg / 2 - 0.18;
  const xR = xc + wBrg / 2 + 0.18;
  const hPad = 0.24;
  for (const s of [1, -1]) {
    const yBase = s === 1 ? yAxis + rOut1 : yAxis - rOut1 - hPad;
    hatchRect(xL, yBase, xR - xL, hPad, 0.14, -1);
    const yLine = s === 1 ? yAxis + rOut1 : yAxis - rOut1;
    line(xL, yLine, xR, yLine, { stroke: COL_MAIN, width: 0.9 });
  }
}

function drawHousingA(xc) {
  const x0 = xc - wBrg / 2;
  const x1 = xc + wBrg / 2;
  const xL = x0 - 0.26;
  const xR = x1 + 0.22;
  const stepH = 0.18;
  const hPad = 0.24;
  for (const s of [1, -1]) {
    const yLine = s === 1 ? yAxis + rOut1 : yAxis - rOut1;
    const yStep = s === 1 ? yAxis + rOut1 - stepH : yAxis - rOut1 + stepH;
    const yTopPad = s === 1 ? yLine : yLine - hPad;
    hatchRect(x0, yTopPad, xR - x0, hPad, 0.14, -1);
    hatchRect(xL, s === 1 ? yStep : yStep - hPad, x0 - xL, hPad + (s === 1 ? stepH : 0), 0.14, -1);
    if (s === -1) {
      hatchRect(xL, yLine - hPad, x0 - xL, hPad, 0.14, -1);
    }
    polyline([[xL, yStep], [x0, yStep], [x0, yLine], [xR, yLine]], { stroke: COL_MAIN, width: 0.9, join: "miter" });
  }
}

// --- Albero, ruote dentate e cuscinetti ---
rect(xG2, yAxis - rShaft, xShaftEnd - xG2, 2 * rShaft, { ...ST_MAIN, fill: "white" });

drawBearing(xA);
drawHousingA(xA);

drawBearing(xB);
drawHousingB(xB);

rect(xG2 - wG2 / 2, yAxis - R2Out, wG2, 2 * R2Out, { ...ST_MAIN, fill: "white" });
rect(xG3 - wG3 / 2, yAxis - R3Out, wG3, 2 * R3Out, { ...ST_MAIN, fill: "white" });

// --- Asse di simmetria ---
line(xAxisStart, yAxis, xAxisEnd, yAxis, ST_AXIS);

// --- Terna destrorsa xyz ---
arrow([xO, yAxis], [xO + 1.25, yAxis], { stroke: COL_MAIN, width: 0.9, headSize: 0.14 });
arrow([xO, yAxis], [xO, yAxis + 1.15], { stroke: COL_MAIN, width: 0.9, headSize: 0.14 });
circle(xO, yAxis, 0.065, { fill: COL_MAIN, stroke: null });

// --- Carichi sui denti (ruota 2) ---
const P2 = [xG2, yAxis + r2];
const rSym = 0.095;
circle(P2, rSym, { fill: "white", stroke: COL_LOAD, width: 0.95 });
circle(P2, 0.032, { fill: COL_LOAD, stroke: null });
line([xG2, yAxis + r2 + rSym], [xG2 + 0.18, yAxis + R2Out + 0.34], { stroke: COL_LOAD, width: 0.55 });
arrow([xG2 + rSym, yAxis + r2], [xG2 + 1.02, yAxis + r2], ST_LOAD);
arrow([xG2, yAxis + r2 - rSym], [xG2, yAxis + r2 - 1.15], ST_LOAD);

// --- Carichi sui denti (ruota 3) ---
const P3 = [xG3, yAxis + r3];
const dCross = 0.062;
circle(P3, rSym, { fill: "white", stroke: COL_LOAD, width: 0.95 });
line(xG3 - dCross, yAxis + r3 - dCross, xG3 + dCross, yAxis + r3 + dCross, { stroke: COL_LOAD, width: 0.85 });
line(xG3 - dCross, yAxis + r3 + dCross, xG3 + dCross, yAxis + r3 - dCross, { stroke: COL_LOAD, width: 0.85 });
line([xG3, yAxis + r3 + rSym], [xG3 + 0.16, yAxis + R3Out + 0.34], { stroke: COL_LOAD, width: 0.55 });
arrow([xG3 - rSym, yAxis + r3], [xG3 - 1.02, yAxis + r3], ST_LOAD);
arrow([xG3, yAxis + r3 - rSym], [xG3, yAxis + 0.36], ST_LOAD);

// --- Quote ---
const xDimR2 = 1.84;
line([xG2 - wG2 / 2 - 0.06, yAxis + r2], [xDimR2 - 0.10, yAxis + r2], ST_DIM_LINE);
arrow([xDimR2, yAxis], [xDimR2, yAxis + r2], { stroke: COL_MAIN, width: 0.55, headSize: 0.12 });

const xDimR3 = 11.24;
line([xG3 + wG3 / 2 + 0.06, yAxis + r3], [xDimR3 + 0.10, yAxis + r3], ST_DIM_LINE);
arrow([xDimR3, yAxis], [xDimR3, yAxis + r3], { stroke: COL_MAIN, width: 0.55, headSize: 0.12 });

const yExtB = -1.68;
line([xG3, yAxis - R3Out - 0.06], [xG3, yExtB], ST_DIM_LINE);
dimension([xG3, yExtB], [xB, yExtB], "$b$", { ...ST_DIM, offset: -0.46 });

const yExtSL = -2.31;
line([xA, yExtB], [xA, yExtSL], ST_DIM_LINE);
line([xB, -2.20], [xB, yExtSL], ST_DIM_LINE);
dimension([xG2, yExtSL], [xA, yExtSL], "$s$", { ...ST_DIM, offset: -0.56 });
dimension([xA, yExtSL], [xB, yExtSL], "$l$", { ...ST_DIM, offset: -0.56 });

// --- Etichette ---
label("$x$", [xO + 1.10, yAxis], { anchor: "above", dy: 0.09, size: 8.5 });
label("$y$", [xO, yAxis + 1.00], { anchor: "right", dx: 0.10, size: 8.5 });
label("$z$", [xO, yAxis], { anchor: "below", dy: -0.11, size: 8.5 });

label("$A$", [xA, yAxis - 1.24], { anchor: "below", dy: -0.06, size: 8.5 });
label("$B$", [xB, yAxis - 1.24], { anchor: "below", dy: -0.06, size: 8.5 });

label("$r_2$", [xDimR2, yAxis + r2 / 2], { anchor: "left", dx: -0.09, size: 8.5 });
label("$r_3$", [xDimR3, yAxis + r3 / 2], { anchor: "right", dx: 0.09, size: 8.5 });

label('$F_("t2")$', [xG2 + 0.18, yAxis + R2Out + 0.34], { anchor: "above-right", dx: 0.03, dy: 0.03, size: 8.5, color: COL_LOAD });
label('$F_("a2")$', [xG2 + 0.74, yAxis + r2], { anchor: "above", dy: 0.09, size: 8.5, color: COL_LOAD });
label('$F_("r2")$', [xG2, yAxis + r2 - 1.15], { anchor: "below", dy: -0.09, size: 8.5, color: COL_LOAD });

label('$F_("t3")$', [xG3 + 0.16, yAxis + R3Out + 0.34], { anchor: "above-right", dx: 0.03, dy: 0.03, size: 8.5, color: COL_LOAD });
label('$F_("a3")$', [xG3 - 0.68, yAxis + r3], { anchor: "below", dy: -0.09, size: 8.5, color: COL_LOAD });
label('$F_("r3")$', [xG3 + wG3 / 2, yAxis + 0.54], { anchor: "right", dx: 0.07, size: 8.5, color: COL_LOAD });
```)
