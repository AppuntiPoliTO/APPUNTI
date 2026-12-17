// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_CURR = "#1f4e8c";
const COL_VOLT = "#8c3824";

const ST_WIRE = { stroke: COL_MAIN, width: 1.0 };
const ST_COMP = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_GEN  = { stroke: COL_MAIN, width: 1.0, fill: null };
const ST_NODE = { fill: COL_MAIN, stroke: COL_MAIN, width: 0.5 };
const ST_CURR = { stroke: COL_CURR, width: 0.9, headSize: 0.17, headAngle: 24 };
const ST_VOLT = { stroke: COL_VOLT, width: 0.9, headSize: 0.17, headAngle: 24 };

const xL = 0.0;
const xGen = 1.45;
const xTerm = 3.25;
const xI1 = 3.85;
const xI2 = 4.45;
const xR1 = 5.65;
const xR2 = 7.75;

const rGen = 0.40;
const rTerm = 0.065;
const rNode = 0.055;
const wZ = 0.36;
const hZ = 0.84;

const dyBranch = 2.15;
const y1 = 2 * dyBranch;
const y2 = dyBranch;
const y3 = 0.0;
const ys = [y1, y2, y3];

// --- Helper per impedenza verticale e tensione concatenata ---
const halfHV = 0.44;
const sagV = 0.17;
const rV = (halfHV * halfHV + sagV * sagV) / (2 * sagV);
const halfAngV = deg(Math.asin(halfHV / rV));

function drawVerticalImpedance(x, y, zLabel, vLabel, upArrow) {
  rect(x - wZ / 2, y - hZ / 2, wZ, hZ, ST_COMP);
  label(zLabel, [x - wZ / 2, y], { anchor: "left", dx: -0.15, size: 9, color: COL_MAIN });

  const xArcEnd = x + wZ / 2 + 0.08;
  const xPeak = xArcEnd + sagV;
  const cxV = xPeak - rV;
  const a1 = upArrow ? -halfAngV : halfAngV;
  const a2 = upArrow ? halfAngV : -halfAngV;
  arcArrow(cxV, y, rV, a1, a2, ST_VOLT);
  label(vLabel, [xPeak, y], { anchor: "right", dx: 0.15, size: 9, color: COL_VOLT });
}

// --- Conduttori principali ---
line(xL, y3, xL, y1, ST_WIRE);
line(xL, y1, xR2, y1, ST_WIRE);
line(xL, y2, xR1, y2, ST_WIRE);
line(xL, y3, xR2, y3, ST_WIRE);
line(xR1, y3, xR1, y1, ST_WIRE);
line(xR2, y3, xR2, y1, ST_WIRE);

// --- Generatori a stella, morsetti e correnti di linea ---
for (let i = 0; i < 3; i++) {
  const y = ys[i];
  const idx = i + 1;

  circle(xGen, y, rGen, ST_GEN);
  label("$+$", [xGen + rGen + 0.14, y + 0.21], { anchor: "center", size: 8.5, color: COL_MAIN });
  label(`$overline(E)_${idx}$`, [xGen, y + rGen], { anchor: "above", dy: 0.16, size: 9, color: COL_MAIN });

  circle(xTerm, y, rTerm, ST_COMP);
  label(`$${idx}$`, [xTerm, y + rTerm], { anchor: "above", dy: 0.16, size: 9, color: COL_MAIN });

  const yCurr = y + 0.15;
  arrow(xI1, yCurr, xI2, yCurr, ST_CURR);
  label(`$overline(I)_${idx}$`, [(xI1 + xI2) / 2, yCurr], { anchor: "above", dy: 0.15, size: 9, color: COL_CURR });
}

// --- Impedenze a triangolo e tensioni concatenate ---
drawVerticalImpedance(xR1, 2.95, "$overline(Z)_1$", "$overline(V)_(1 2)$", true);
drawVerticalImpedance(xR1, 1.35, "$overline(Z)_2$", "$overline(V)_(2 3)$", true);
drawVerticalImpedance(xR2, y2,   "$overline(Z)_3$", "$overline(V)_(3 1)$", false);

// --- Correnti di fase nel triangolo ---
const xI12 = xR1 + 0.18;
arrow(xI12, 4.10, xI12, 3.60, ST_CURR);
label("$overline(I)_(1 2)$", [xI12, 3.85], { anchor: "right", dx: 0.15, size: 9, color: COL_CURR });

const xI23 = xR1 + 0.18;
arrow(xI23, 0.70, xI23, 0.20, ST_CURR);
label("$overline(I)_(2 3)$", [xI23, 0.45], { anchor: "right", dx: 0.15, size: 9, color: COL_CURR });

const xI31 = xR2 + 0.18;
arrow(xI31, 3.25, xI31, 3.75, ST_CURR);
label("$overline(I)_(3 1)$", [xI31, 3.50], { anchor: "right", dx: 0.15, size: 9, color: COL_CURR });

// --- Nodi ---
circle(xL, y2, rNode, ST_NODE);
circle(xR1, y1, rNode, ST_NODE);
circle(xR1, y2, rNode, ST_NODE);
circle(xR1, y3, rNode, ST_NODE);
label("$O$", [xL, y2], { anchor: "left", dx: -0.18, size: 9, color: COL_MAIN });
```)
