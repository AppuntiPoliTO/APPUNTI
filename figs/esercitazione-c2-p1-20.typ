// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const L = 5.40;
const s = 4.60;
const xCol = 1.90;
const xD = xCol + s;

const yA = 0.45;
const yB = yA + L;
const yC = yB - L / 3;

const hQ = 0.56;
const xDimL = 0.65;
const xDimR = xD + 0.75;
const yDimS = yC - 0.85;

// --- Palette e stili ---
const COL_STRUCT = "#000000";
const COL_LOAD = "#8c3824";
const W_MAIN = 1.2;
const W_THIN = 0.6;
const W_LOAD = 0.9;
const FONT_SIZE = 9;

// --- Helper vincoli a parete sinistra ---
function drawLeftWallHatch(xWall, yCenter, halfSpan) {
  line(xWall, yCenter - halfSpan, xWall, yCenter + halfSpan, {
    stroke: COL_STRUCT, width: W_MAIN
  });
  const step = 0.13;
  for (let y = yCenter - halfSpan + 0.08; y <= yCenter + halfSpan - 0.02; y += step) {
    line(xWall, y, xWall - 0.12, y - 0.12, { stroke: COL_STRUCT, width: W_THIN });
  }
}

function drawLeftPinSupport(x, y) {
  const triW = 0.56;
  const triH = 0.42;
  const xWall = x - triH;
  polygon(
    [[x, y], [xWall, y + triW / 2], [xWall, y - triW / 2]],
    { fill: "white", stroke: COL_STRUCT, width: W_MAIN, join: "miter" }
  );
  drawLeftWallHatch(xWall, y, 0.36);
}

function drawLeftRollerSupport(x, y) {
  const triW = 0.56;
  const triH = 0.38;
  const r = 0.075;
  const xBase = x - triH;
  const xRoller = xBase - r;
  const xWall = xBase - 2 * r;
  polygon(
    [[x, y], [xBase, y + triW / 2], [xBase, y - triW / 2]],
    { fill: "white", stroke: COL_STRUCT, width: W_MAIN, join: "miter" }
  );
  circle(xRoller, y + 0.12, r, { fill: "white", stroke: COL_STRUCT, width: W_MAIN * 0.85 });
  circle(xRoller, y - 0.12, r, { fill: "white", stroke: COL_STRUCT, width: W_MAIN * 0.85 });
  drawLeftWallHatch(xWall, y, 0.36);
}

// --- Struttura principale ---
line(xCol, yA, xCol, yB, { stroke: COL_STRUCT, width: W_MAIN, cap: "square" });
line(xCol, yC, xD, yC, { stroke: COL_STRUCT, width: W_MAIN, cap: "square" });

// --- Vincoli ---
drawLeftRollerSupport(xCol, yA);
drawLeftPinSupport(xCol, yB);
circle(xCol, yA, 0.055, { fill: "white", stroke: COL_STRUCT, width: 1.0 });
circle(xCol, yB, 0.055, { fill: "white", stroke: COL_STRUCT, width: 1.0 });

// --- Carico distribuito uniforme q ---
const xQ0 = xCol + 0.10;
const xQ1 = xD;
const nArrows = 15;
line(xQ0, yC + hQ, xQ1, yC + hQ, { stroke: COL_LOAD, width: W_LOAD, cap: "square" });
for (let i = 0; i < nArrows; i++) {
  const x = lerp(xQ0, xQ1, i / (nArrows - 1));
  arrow([x, yC + hQ], [x, yC + 0.04], {
    stroke: COL_LOAD, width: W_LOAD * 0.8, headSize: 0.11, headAngle: 23
  });
}

// --- Quote ---
// Quota L a sinistra
line(xCol - 0.85, yA, xDimL - 0.08, yA, { stroke: COL_STRUCT, width: W_THIN });
line(xCol - 0.85, yB, xDimL - 0.08, yB, { stroke: COL_STRUCT, width: W_THIN });
arrow([xDimL, yA], [xDimL, yB], {
  head: "both", headSize: 0.13, headAngle: 24, stroke: COL_STRUCT, width: W_THIN
});

// Quota L/3 a destra
line(xCol + 0.08, yB, xDimR + 0.08, yB, { stroke: COL_STRUCT, width: W_THIN });
line(xD + 0.08, yC, xDimR + 0.08, yC, { stroke: COL_STRUCT, width: W_THIN });
arrow([xDimR, yC], [xDimR, yB], {
  head: "both", headSize: 0.13, headAngle: 24, stroke: COL_STRUCT, width: W_THIN
});

// Quota s sotto CD
line(xD, yC - 0.08, xD, yDimS - 0.08, { stroke: COL_STRUCT, width: W_THIN });
arrow([xCol, yDimS], [xD, yDimS], {
  head: "both", headSize: 0.13, headAngle: 24, stroke: COL_STRUCT, width: W_THIN
});

// --- Etichette ---
label("$A$", xCol, yA, { anchor: "right", dx: 0.10, size: FONT_SIZE });
label("$B$", xCol, yB, { anchor: "above-right", dx: 0.08, dy: 0.08, size: FONT_SIZE });
label("$C$", xCol, yC, { anchor: "left", dx: -0.10, size: FONT_SIZE });
label("$D$", xD, yC, { anchor: "below-right", dx: 0.08, dy: -0.08, size: FONT_SIZE });

label("$L$", xDimL - 0.10, (yA + yB) / 2, { anchor: "left", size: FONT_SIZE });
label("$L/3$", xDimR + 0.10, (yC + yB) / 2, { anchor: "right", size: FONT_SIZE });
label("$s$", (xCol + xD) / 2, yDimS + 0.08, { anchor: "above", size: FONT_SIZE });
label("$q$", (xQ0 + xQ1) / 2, yC + hQ + 0.10, { anchor: "above", size: FONT_SIZE, color: COL_LOAD });
```)
