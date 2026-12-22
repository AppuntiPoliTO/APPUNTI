// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const yAxis = 0;
const xG2 = 0.0;
const sDist = 2.80;
const lbDist = 5.75;
const bDist = 3.70;

const xA = xG2 + sDist;
const xG3 = xA + lbDist;
const xB = xG3 + bDist;

const r2 = 2.25;
const r3 = 1.25;
const rSym = 0.10;

const triW = 0.48;
const yGround = -0.56;
const wheelR = 0.085;
const gndW = 0.84;
const gndH = 0.20;

// --- Stili ---
const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";

const ST_MAIN = { stroke: COL_MAIN, width: 1.2, cap: "round" };
const ST_SUP = { stroke: COL_MAIN, width: 0.95, join: "miter" };
const ST_HATCH = { stroke: COL_MAIN, width: 0.50 };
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
function drawGround(xc) {
  const x0 = xc - gndW / 2;
  const y0 = yGround - gndH;
  const step = 0.11;
  for (let d = -gndH + step * 0.5; d < gndW; d += step) {
    const x1 = x0 + Math.max(0, d);
    const y1 = y0 + Math.max(0, -d);
    const x2 = x0 + Math.min(gndW, d + gndH);
    const y2 = y0 + Math.min(gndH, gndW - d);
    if (x2 > x1 + 1e-4) line(x1, y1, x2, y2, ST_HATCH);
  }
  line(x0, yGround, x0 + gndW, yGround, { stroke: COL_MAIN, width: 1.0 });
}

function drawPinSupport(xc) {
  polygon([[xc, yAxis], [xc - triW / 2, yGround], [xc + triW / 2, yGround]], { ...ST_SUP, fill: "white" });
  drawGround(xc);
  circle(xc, yAxis, 0.065, { fill: "white", stroke: COL_MAIN, width: 0.9 });
}

function drawRollerSupport(xc) {
  const yTriBase = yGround + 2 * wheelR;
  polygon([[xc, yAxis], [xc - triW / 2, yTriBase], [xc + triW / 2, yTriBase]], { ...ST_SUP, fill: "white" });
  circle(xc - 0.13, yGround + wheelR, wheelR, { fill: "white", stroke: COL_MAIN, width: 0.9 });
  circle(xc + 0.13, yGround + wheelR, wheelR, { fill: "white", stroke: COL_MAIN, width: 0.9 });
  drawGround(xc);
  circle(xc, yAxis, 0.065, { fill: "white", stroke: COL_MAIN, width: 0.9 });
}

// --- Geometria principale ---
line(xG2, yAxis, xB, yAxis, ST_MAIN);
line(xG2, yAxis, xG2, yAxis + r2, ST_MAIN);
line(xG3, yAxis, xG3, yAxis + r3, ST_MAIN);

drawPinSupport(xA);
drawRollerSupport(xB);

// --- Forze sui denti (braccio 2) ---
const P2 = [xG2, yAxis + r2];
circle(P2, rSym, { fill: "white", stroke: COL_LOAD, width: 1.0 });
circle(P2, 0.035, { fill: COL_LOAD, stroke: null });
arrow([xG2, yAxis + r2 + 0.96], [xG2, yAxis + r2 + rSym + 0.02], ST_LOAD);
arrow([xG2 + rSym, yAxis + r2], [xG2 + 1.05, yAxis + r2], ST_LOAD);

// --- Forze sui denti (braccio 3) ---
const P3 = [xG3, yAxis + r3];
const dCross = 0.065;
circle(P3, rSym, { fill: "white", stroke: COL_LOAD, width: 1.0 });
line(xG3 - dCross, yAxis + r3 - dCross, xG3 + dCross, yAxis + r3 + dCross, { stroke: COL_LOAD, width: 0.9 });
line(xG3 - dCross, yAxis + r3 + dCross, xG3 + dCross, yAxis + r3 - dCross, { stroke: COL_LOAD, width: 0.9 });
arrow([xG3, yAxis + r3 + 0.94], [xG3, yAxis + r3 + rSym + 0.02], ST_LOAD);
arrow([xG3 - rSym, yAxis + r3], [xG3 - 1.05, yAxis + r3], ST_LOAD);

// --- Quote ---
const xDimR2 = xG2 + 0.48;
arrow([xDimR2, yAxis], [xDimR2, yAxis + r2 - 0.02], { stroke: COL_MAIN, width: 0.55, headSize: 0.12 });

const xDimR3 = xG3 + 0.90;
arrow([xDimR3, yAxis], [xDimR3, yAxis + r3], { stroke: COL_MAIN, width: 0.55, headSize: 0.12 });

const yExt = -0.92;
line([xG2, yAxis - 0.08], [xG2, yExt], ST_DIM_LINE);
line([xG3, yAxis - 0.08], [xG3, yExt], ST_DIM_LINE);
dimension([xG2, yExt], [xA, yExt], "$s$", { ...ST_DIM, offset: -0.60 });
dimension([xA, yExt], [xG3, yExt], "$l - b$", { ...ST_DIM, offset: -0.60 });
dimension([xG3, yExt], [xB, yExt], "$b$", { ...ST_DIM, offset: -0.60 });

// --- Etichette ---
label("$A$", [xA, yAxis], { anchor: "above", dy: 0.10, size: 8.5 });
label("$B$", [xB, yAxis], { anchor: "above", dy: 0.10, size: 8.5 });

label("$r_2$", [xDimR2, yAxis + r2 / 2], { anchor: "right", dx: 0.09, size: 8.5 });
label("$r_3$", [xDimR3, yAxis + r3 / 2], { anchor: "right", dx: 0.09, size: 8.5 });

label('$F_("t2")$', [xG2 - rSym, yAxis + r2], { anchor: "left", dx: -0.08, dy: -0.04, size: 8.5, color: COL_LOAD });
label('$F_("r2")$', [xG2, yAxis + r2 + 0.72], { anchor: "right", dx: 0.10, size: 8.5, color: COL_LOAD });
label('$F_("a2")$', [xG2 + 1.05, yAxis + r2], { anchor: "right", dx: 0.08, size: 8.5, color: COL_LOAD });

label('$F_("t3")$', [xG3 + rSym, yAxis + r3], { anchor: "right", dx: 0.08, dy: -0.03, size: 8.5, color: COL_LOAD });
label('$F_("r3")$', [xG3, yAxis + r3 + 0.70], { anchor: "right", dx: 0.10, size: 8.5, color: COL_LOAD });
label('$F_("a3")$', [xG3 - 1.05, yAxis + r3], { anchor: "left", dx: -0.08, size: 8.5, color: COL_LOAD });
```)
