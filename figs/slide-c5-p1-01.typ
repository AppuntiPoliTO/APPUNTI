// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const x0 = 0.0;
const xGen = 1.6;
const xT = 3.6;
const y3 = 0.0;
const y2 = 2.0;
const y1 = 4.0;
const ys = [y1, y2, y3];

const rGen = 0.42;
const rNode = 0.065;

const COL_WIRE = "#000000";
const COL_VOLT = "#8c3824";

const ST_WIRE = { stroke: COL_WIRE, width: 1.0 };
const ST_GEN = { stroke: COL_WIRE, width: 1.0, fill: "white" };
const ST_NODE = { stroke: COL_WIRE, width: 0.8, fill: COL_WIRE };
const ST_TERM = { stroke: COL_WIRE, width: 1.0, fill: "white" };
const ST_VARROW = { stroke: COL_VOLT, width: 0.9, head: "end", headSize: 0.14, headAngle: 24 };

// --- Helper arco circolare tra due ordinate ---
function drawVoltageArc(xChord, yMid, halfH, sagitta, upward) {
  const r = (halfH * halfH + sagitta * sagitta) / (2 * sagitta);
  const cx = xChord + sagitta - r;
  const alpha = deg(Math.asin(halfH / r));
  const startDeg = upward ? -alpha : alpha;
  const endDeg = upward ? alpha : -alpha;
  arcArrow(cx, yMid, r, startDeg, endDeg, ST_VARROW);
  return [xChord + sagitta, yMid];
}

// --- Generatori di tensione ---
for (const y of ys) {
  circle(xGen, y, rGen, ST_GEN);
}

// --- Conduttori (stella) ---
line(x0, y3, x0, y1, ST_WIRE);
for (const y of ys) {
  line(x0, y, xT, y, ST_WIRE);
}

// --- Centro stella O e morsetti 1, 2, 3 ---
circle(x0, y2, rNode, ST_NODE);
for (const y of ys) {
  circle(xT, y, rNode, ST_TERM);
}

// --- Frecce tensioni concatenate ---
const pV12 = drawVoltageArc(xT + 0.18, (y1 + y2) / 2, 0.84, 0.30, true);
const pV23 = drawVoltageArc(xT + 0.18, (y2 + y3) / 2, 0.84, 0.30, true);
const pV31 = drawVoltageArc(xT + 0.60, y2, 1.88, 1.40, false);

// --- Etichette ---
label("$O$", [x0, y2], { anchor: "left", dx: -0.18, size: 9, color: COL_WIRE });

const termLabels = ["$1$", "$2$", "$3$"];
const genLabels = ["$overline(E)_1$", "$overline(E)_2$", "$overline(E)_3$"];

for (let i = 0; i < 3; i++) {
  const y = ys[i];
  label(termLabels[i], [xT, y], { anchor: "above", dy: 0.16, size: 9, color: COL_WIRE });
  label(genLabels[i], [xGen, y + rGen], { anchor: "above", dy: 0.16, size: 9, color: COL_WIRE });
  label("$+$", [xGen + rGen, y], { anchor: "above-right", dx: 0.10, dy: 0.15, size: 9, color: COL_VOLT });
}

label("$overline(V)_(1 2)$", pV12, { anchor: "right", dx: 0.16, size: 9, color: COL_VOLT });
label("$overline(V)_(2 3)$", pV23, { anchor: "right", dx: 0.16, size: 9, color: COL_VOLT });
label("$overline(V)_(3 1)$", pV31, { anchor: "right", dx: 0.16, size: 9, color: COL_VOLT });
```)
