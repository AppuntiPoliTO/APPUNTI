// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.2cm, ```js
// --- Parametri e stili ---
const ys = [3.10, 1.55, 0.00];
const yMid12 = (ys[0] + ys[1]) / 2;

const xGenStar = 0.00;
const xGen = 0.90;
const rGen = 0.34;
const xVg = 2.05;
const xZl = 3.85;
const xV = 5.45;
const xLoad = 7.05;
const xLoadStar = 8.20;

const boxW = 1.10;
const boxH = 0.44;
const rNode = 0.055;
const vGap = 0.18;

const COL_MAIN = "#000000";
const COL_VOLT = "#8c3824";

const ST_WIRE = { stroke: COL_MAIN, width: 1.0 };
const ST_COMP = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_NODE = { stroke: null, fill: COL_MAIN };
const ST_TERM = { stroke: COL_MAIN, width: 0.85, fill: "white" };
const ST_VOLT = { stroke: COL_VOLT, width: 0.9, head: "end", headSize: 0.16, headAngle: 25 };

// --- Conduttori principali e centri stella ---
for (const y of ys) {
  line(xGenStar, y, xLoadStar, y, ST_WIRE);
}
line(xGenStar, ys[2], xGenStar, ys[0], ST_WIRE);
line(xLoadStar, ys[2], xLoadStar, ys[0], ST_WIRE);

// --- Generatori a stella ---
for (let i = 0; i < 3; i++) {
  const y = ys[i];
  circle(xGen, y, rGen, ST_COMP);
  label("$+$", xGen + rGen + 0.16, y + 0.17, { anchor: "center", size: 8.5, color: COL_MAIN });
  label(`$overline(E)_${i + 1}$`, xGen, y + rGen + 0.12, { anchor: "above", size: 9, color: COL_MAIN });
}

// --- Impedenze di linea e carico equilibrato a stella ---
for (const y of ys) {
  rect(xZl - boxW / 2, y - boxH / 2, boxW, boxH, ST_COMP);
  label("$overline(Z)_l$", xZl, y + boxH / 2 + 0.12, { anchor: "above", size: 9, color: COL_MAIN });

  rect(xLoad - boxW / 2, y - boxH / 2, boxW, boxH, ST_COMP);
  label("$overline(Z)_1$", xLoad, y + boxH / 2 + 0.12, { anchor: "above", size: 9, color: COL_MAIN });
}

// --- Nodi di centro stella e morsetti del carico ---
circle(xGenStar, ys[1], rNode, ST_NODE);
circle(xLoadStar, ys[1], rNode, ST_NODE);
for (const y of ys) {
  circle(xV, y, rNode, ST_TERM);
}

// --- Tensioni concatenate ---
arrow([xVg, ys[1] + vGap], [xVg, ys[0] - vGap], ST_VOLT);
label("$overline(V)_g$", xVg + 0.15, yMid12, { anchor: "right", size: 9, color: COL_VOLT });

arrow([xV, ys[1] + vGap], [xV, ys[0] - vGap], ST_VOLT);
label("$overline(V)$", xV + 0.15, yMid12, { anchor: "right", size: 9, color: COL_VOLT });
```)
