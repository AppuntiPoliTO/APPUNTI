// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0.0;
const yTop = 2.8;
const yMid = 1.4;

const x0 = 0.0;
const xAB = 0.55;
const x1 = 2.70;
const x2 = 5.80;
const x3 = 8.20;

const rSrc = 0.36;
const rNode = 0.06;
const rTerm = 0.075;

const wR = 0.76;
const hR = 0.28;
const capLen = 0.50;
const capGap = 0.16;
const indN = 4;
const indR = 0.10;
const wL = 2 * indN * indR;

const xR1 = 1.95;
const xR2 = 3.98;
const xL1 = 5.05;
const yR3 = 1.15;
const xC2 = 7.28;
const xL2 = 7.00;

const C_BLACK = "#000000";
const C_CURR = "#1f4e8c";
const C_VOLT = "#8c3824";

const ST_WIRE = { width: 1.0, stroke: C_BLACK };
const ST_COMP = { width: 1.0, stroke: C_BLACK, fill: "white" };
const ST_CURR = { width: 0.9, stroke: C_CURR, headSize: 0.16 };

// --- Helper componenti ---
function resistorH(cx, cy) {
  rect(cx - wR / 2, cy - hR / 2, wR, hR, ST_COMP);
}

function resistorV(cx, cy) {
  rect(cx - hR / 2, cy - wR / 2, hR, wR, ST_COMP);
}

function capacitorH(cx, cy) {
  line(cx - capGap / 2, cy - capLen / 2, cx - capGap / 2, cy + capLen / 2, ST_WIRE);
  line(cx + capGap / 2, cy - capLen / 2, cx + capGap / 2, cy + capLen / 2, ST_WIRE);
}

function capacitorV(cx, cy) {
  line(cx - capLen / 2, cy - capGap / 2, cx + capLen / 2, cy - capGap / 2, ST_WIRE);
  line(cx - capLen / 2, cy + capGap / 2, cx + capLen / 2, cy + capGap / 2, ST_WIRE);
}

function inductorH(cx, cy) {
  const xStart = cx - wL / 2;
  for (let i = 0; i < indN; i++) {
    arc(xStart + (2 * i + 1) * indR, cy, indR, 0, 180, ST_WIRE);
  }
}

function nodeDot(x, y) {
  circle(x, y, rNode, { fill: C_BLACK, stroke: C_BLACK, width: 0.5 });
}

function terminal(x, y) {
  circle(x, y, rTerm, { fill: "white", stroke: C_BLACK, width: 0.9 });
}

// --- Conduttori ---
line(x0, yBot, x0, yMid - rSrc, ST_WIRE);
line(x0, yMid + rSrc, x0, yTop, ST_WIRE);

line(x0, yTop, xR1 - wR / 2, yTop, ST_WIRE);
line(xR1 + wR / 2, yTop, xR2 - wR / 2, yTop, ST_WIRE);
line(xR2 + wR / 2, yTop, xL1 - wL / 2, yTop, ST_WIRE);
line(xL1 + wL / 2, yTop, xC2 - capGap / 2, yTop, ST_WIRE);
line(xC2 + capGap / 2, yTop, x3, yTop, ST_WIRE);

line(x0, yBot, xL2 - wL / 2, yBot, ST_WIRE);
line(xL2 + wL / 2, yBot, x3, yBot, ST_WIRE);

line(x1, yBot, x1, yMid - capGap / 2, ST_WIRE);
line(x1, yMid + capGap / 2, x1, yTop, ST_WIRE);

line(x2, yBot, x2, yR3 - wR / 2, ST_WIRE);
line(x2, yR3 + wR / 2, x2, yTop, ST_WIRE);

line(x3, yBot, x3, yMid - wR / 2, ST_WIRE);
line(x3, yMid + wR / 2, x3, yTop, ST_WIRE);

// --- Componenti ---
circle(x0, yMid, rSrc, ST_COMP);
line(x0, yMid - rSrc, x0, yMid + rSrc, ST_WIRE);
resistorH(xR1, yTop);
capacitorV(x1, yMid);
resistorH(xR2, yTop);
inductorH(xL1, yTop);
resistorV(x2, yR3);
capacitorH(xC2, yTop);
resistorV(x3, yMid);
inductorH(xL2, yBot);

// --- Nodi e morsetti ---
terminal(xAB, yTop);
terminal(xAB, yBot);
nodeDot(x1, yTop);
nodeDot(x1, yBot);
nodeDot(x2, yTop);
nodeDot(x2, yBot);

// --- Correnti ---
arrow([0.90, yTop], [1.30, yTop], ST_CURR);
arrow([2.95, yTop], [3.35, yTop], ST_CURR);
arrow([x2, 2.42], [x2, 2.02], ST_CURR);
arrow([6.08, yTop], [6.48, yTop], ST_CURR);

// --- Etichette ---
label("$overline(V)_s$", [x0 - rSrc - 0.16, yMid], { anchor: "left", size: 9, color: C_VOLT });
label("$+$", [x0 + 0.16, yMid + rSrc + 0.22], { anchor: "right", size: 9, color: C_VOLT });
label("$-$", [x0 + 0.16, yMid - rSrc - 0.22], { anchor: "right", size: 9, color: C_VOLT });

label("$A$", [xAB, yTop], { anchor: "above", dy: 0.20, size: 9, color: C_BLACK });
label("$B$", [xAB, yBot], { anchor: "below", dy: -0.20, size: 9, color: C_BLACK });

label("$overline(I)_s$", [1.10, yTop], { anchor: "above", dy: 0.20, size: 9, color: C_CURR });
label("$R_1$", [xR1, yTop + hR / 2], { anchor: "above", dy: 0.18, size: 9, color: C_BLACK });
label("$j X_(C 1)$", [x1 + capLen / 2 + 0.16, yMid], { anchor: "right", size: 9, color: C_BLACK });

label("$overline(I)_2$", [3.15, yTop], { anchor: "above", dy: 0.20, size: 9, color: C_CURR });
label("$R_2$", [xR2, yTop + hR / 2], { anchor: "above", dy: 0.18, size: 9, color: C_BLACK });
label("$j X_(L 1)$", [xL1, yTop + indR], { anchor: "above", dy: 0.18, size: 9, color: C_BLACK });

label("$overline(I)_3$", [x2 - 0.18, 2.22], { anchor: "left", size: 9, color: C_CURR });
label("$R_3$", [x2 - hR / 2 - 0.16, yR3], { anchor: "left", size: 9, color: C_BLACK });

label("$overline(I)_4$", [6.28, yTop], { anchor: "above", dy: 0.20, size: 9, color: C_CURR });
label("$j X_(C 2)$", [xC2, yTop + capLen / 2], { anchor: "above", dy: 0.18, size: 9, color: C_BLACK });
label("$R_4$", [x3 + hR / 2 + 0.16, yMid], { anchor: "right", size: 9, color: C_BLACK });
label("$j X_(L 2)$", [xL2, yBot], { anchor: "below", dy: -0.22, size: 9, color: C_BLACK });
```)
