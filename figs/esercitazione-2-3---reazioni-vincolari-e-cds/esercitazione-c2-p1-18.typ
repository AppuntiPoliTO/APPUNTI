// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const l = 2.1;
const h = 1.35;
const xD = 0.60;
const xA = xD + l;
const xE = xD + 3 * l;
const xB = xD + 4 * l;
const xH = xD + 5 * l;

const yBeam = 1.75;
const yG = yBeam + h;
const yDim = yBeam - 1.35;
const xDimH = xH + 1.35;

const f1Len = 1.95;
const f2Len = 2.00;

// --- Palette e stili ---
const COL_STRUCT = "#000000";
const COL_FORCE = "#8c3824";
const W_MAIN = 1.2;
const W_THIN = 0.6;
const W_FORCE = 1.0;
const FONT_SIZE = 9;

// --- Helper vincoli e tratteggio ---
function drawGroundHatch(xCenter, yLine, halfSpan) {
  line(xCenter - halfSpan, yLine, xCenter + halfSpan, yLine, {
    stroke: COL_STRUCT, width: W_MAIN
  });
  const step = 0.14;
  for (let x = xCenter - halfSpan + 0.06; x <= xCenter + halfSpan - 0.02; x += step) {
    line(x, yLine, x - 0.13, yLine - 0.13, { stroke: COL_STRUCT, width: W_THIN });
  }
}

function drawPinSupport(x, y) {
  const triW = 0.62;
  const triH = 0.44;
  polygon(
    [[x, y], [x - triW / 2, y - triH], [x + triW / 2, y - triH]],
    { fill: "white", stroke: COL_STRUCT, width: W_MAIN, join: "miter" }
  );
  drawGroundHatch(x, y - triH, 0.40);
}

function drawRollerSupport(x, y) {
  const triW = 0.62;
  const triH = 0.40;
  const r = 0.08;
  const yBase = y - triH;
  const yRoller = yBase - r;
  polygon(
    [[x, y], [x - triW / 2, yBase], [x + triW / 2, yBase]],
    { fill: "white", stroke: COL_STRUCT, width: W_MAIN, join: "miter" }
  );
  circle(x - 0.13, yRoller, r, { fill: "white", stroke: COL_STRUCT, width: W_MAIN * 0.85 });
  circle(x + 0.13, yRoller, r, { fill: "white", stroke: COL_STRUCT, width: W_MAIN * 0.85 });
  drawGroundHatch(x, yRoller - r, 0.40);
}

// --- Linee di proiezione quote ---
for (const x of [xD, xA, xE, xB, xH]) {
  line(x, yBeam, x, yDim - 0.08, { stroke: COL_STRUCT, width: W_THIN, dash: "dotted" });
}
line(xE, yG, xDimH + 0.08, yG, { stroke: COL_STRUCT, width: W_THIN, dash: "dotted" });
line(xH, yBeam, xDimH + 0.08, yBeam, { stroke: COL_STRUCT, width: W_THIN, dash: "dotted" });

// --- Vincoli ---
drawPinSupport(xA, yBeam);
drawRollerSupport(xB, yBeam);

// --- Struttura principale ---
line(xD, yBeam, xH, yBeam, { stroke: COL_STRUCT, width: W_MAIN, cap: "square" });
line(xE, yBeam, xE, yG, { stroke: COL_STRUCT, width: W_MAIN, cap: "square" });

// --- Cerniere ---
circle(xA, yBeam, 0.055, { fill: "white", stroke: COL_STRUCT, width: 1.0 });
circle(xB, yBeam, 0.055, { fill: "white", stroke: COL_STRUCT, width: 1.0 });

// --- Forze applicate ---
arrow([xD, yBeam], [xD, yBeam + f1Len], {
  stroke: COL_FORCE, width: W_FORCE, headSize: 0.16, headAngle: 24
});
arrow([xE, yG], [xE - f2Len, yG], {
  stroke: COL_FORCE, width: W_FORCE, headSize: 0.16, headAngle: 24
});

// --- Quote ---
const segs = [
  [xD, xA, "$l$"],
  [xA, xE, "$2l$"],
  [xE, xB, "$l$"],
  [xB, xH, "$l$"]
];
for (const [x1, x2, txt] of segs) {
  arrow([x1, yDim], [x2, yDim], {
    head: "both", headSize: 0.13, headAngle: 25, stroke: COL_STRUCT, width: W_THIN
  });
  label(txt, (x1 + x2) / 2, yDim + 0.08, { anchor: "above", size: FONT_SIZE });
}

arrow([xDimH, yBeam], [xDimH, yG], {
  head: "both", headSize: 0.13, headAngle: 25, stroke: COL_STRUCT, width: W_THIN
});
label("$h$", xDimH + 0.10, (yBeam + yG) / 2, { anchor: "right", size: FONT_SIZE });

// --- Etichette nodi e forze ---
label("$D$", xD, yBeam, { anchor: "below-left", dx: -0.07, dy: -0.07, size: FONT_SIZE });
label("$A$", xA, yBeam, { anchor: "above", dy: 0.10, size: FONT_SIZE });
label("$E$", xE, yBeam, { anchor: "above-right", dx: 0.08, dy: 0.08, size: FONT_SIZE });
label("$G$", xE, yG, { anchor: "above-right", dx: 0.08, dy: 0.06, size: FONT_SIZE });
label("$B$", xB, yBeam, { anchor: "above", dy: 0.10, size: FONT_SIZE });

label("$F_1$", xD, yBeam + f1Len * 0.52, { anchor: "right", dx: 0.10, size: FONT_SIZE, color: COL_FORCE });
label("$F_2$", xE - f2Len * 0.50, yG, { anchor: "above", dy: 0.10, size: FONT_SIZE, color: COL_FORCE });
```)
