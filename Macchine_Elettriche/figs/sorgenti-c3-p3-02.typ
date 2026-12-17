// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLK = "#000000";
const C_VOLT = "#8c3824";
const C_CURR = "#1f4e8c";

const ST_WIRE = { stroke: C_BLK, width: 1.0 };
const ST_COMP = { stroke: C_BLK, width: 1.0, fill: "white" };
const HEAD = { headSize: 0.15, headAngle: 24 };
const ST_VOLT = { stroke: C_VOLT, width: 0.9, ...HEAD };
const ST_CURR = { stroke: C_CURR, width: 0.9, ...HEAD };
const LBL = { size: 9 };

// --- Quote condivise ---
const yBot = 0.0;
const yTop = 3.6;
const yMid = (yBot + yTop) / 2;

const xIn = 0.0;
const xShunt = 1.45;
const xE1 = 2.95;
const xT1 = 3.35;
const xT2 = 4.25;
const xE2 = 4.65;
const xZcc0 = 5.35;
const wZcc = 1.25;
const hZcc = 0.42;
const xZcc1 = xZcc0 + wZcc;
const xOut = 7.05;
const xLoad = 7.90;

const wVertZ = 0.42;
const hVertZ = 1.15;
const yZ0 = 1.50;
const rTr = 0.60;
const rTerm = 0.075;
const rNode = 0.065;

// --- Conduttori primari ---
line(xIn, yTop, xT1, yTop, ST_WIRE);
line(xIn, yBot, xT1, yBot, ST_WIRE);
line(xShunt, yBot, xShunt, yTop, ST_WIRE);

// --- Trasformatore ideale ---
line(xT1, yTop, xT1, yMid + rTr, ST_WIRE);
line(xT1, yMid - rTr, xT1, yBot, ST_WIRE);
arc(xT1, yMid, rTr, 90, -90, ST_WIRE);

line(xT2, yTop, xT2, yMid + rTr, ST_WIRE);
line(xT2, yMid - rTr, xT2, yBot, ST_WIRE);
arc(xT2, yMid, rTr, 90, 270, ST_WIRE);

// --- Conduttori secondari e carico ---
line(xT2, yTop, xOut, yTop, ST_WIRE);
line(xT2, yBot, xOut, yBot, ST_WIRE);
polyline([
  [xOut, yTop],
  [xLoad, yTop],
  [xLoad, yBot],
  [xOut, yBot],
], ST_WIRE);

// --- Impedenze (rettangoli norma europea) ---
rect(xShunt - wVertZ / 2, yZ0 - hVertZ / 2, wVertZ, hVertZ, ST_COMP);
rect(xZcc0, yTop - hZcc / 2, wZcc, hZcc, ST_COMP);
rect(xLoad - wVertZ / 2, yMid - hVertZ / 2, wVertZ, hVertZ, ST_COMP);

// --- Nodi e morsetti ---
circle(xShunt, yTop, rNode, { fill: C_BLK, stroke: null });
circle(xShunt, yBot, rNode, { fill: C_BLK, stroke: null });

circle(xIn, yTop, rTerm, { fill: "white", stroke: C_BLK, width: 0.9 });
circle(xIn, yBot, rTerm, { fill: "white", stroke: C_BLK, width: 0.9 });
circle(xOut, yTop, rTerm, { fill: "white", stroke: C_BLK, width: 0.9 });
circle(xOut, yBot, rTerm, { fill: "white", stroke: C_BLK, width: 0.9 });

// --- Frecce di corrente ---
arrow(0.45, yTop, 0.85, yTop, ST_CURR);
arrow(xShunt, 3.05, xShunt, 2.65, ST_CURR);
arrow(2.60, yTop, 3.00, yTop, ST_CURR);
arrow(4.60, yTop, 5.00, yTop, ST_CURR);

// --- Frecce di tensione e f.e.m. ---
arrow(xIn, yBot + 0.16, xIn, yTop - 0.16, ST_VOLT);
arrow(xE1, yBot + 0.14, xE1, yTop - 0.14, ST_VOLT);
arrow(xE2, yBot + 0.14, xE2, yTop - 0.14, ST_VOLT);
arrow(xOut, yBot + 0.16, xOut, yTop - 0.16, ST_VOLT);

// --- Etichette ---
label("$overline(I)_1$", 0.65, yTop, { ...LBL, anchor: "above", dy: 0.18, color: C_CURR });
label("$overline(V)_1$", xIn, yMid, { ...LBL, anchor: "right", dx: 0.18, color: C_VOLT });

label("$overline(I)_(1 0)$", xShunt, 2.85, { ...LBL, anchor: "right", dx: 0.18, color: C_CURR });
label("$overline(Z)_0$", xShunt + wVertZ / 2, yZ0, { ...LBL, anchor: "right", dx: 0.16, color: C_BLK });

label("$overline(I)_2'$", 2.80, yTop, { ...LBL, anchor: "above", dy: 0.18, color: C_CURR });
label("$overline(E)_1$", xE1, 0.72, { ...LBL, anchor: "left", dx: -0.16, color: C_VOLT });

label("$t$", (xT1 + xT2) / 2, yBot, { ...LBL, anchor: "center", color: C_BLK });

label("$overline(E)_2$", xE2, yMid, { ...LBL, anchor: "right", dx: 0.16, color: C_VOLT });
label("$overline(I)_2$", 4.80, yTop, { ...LBL, anchor: "above", dy: 0.18, color: C_CURR });
label("$overline(Z)_(\"cc\")''$", xZcc0 + wZcc / 2, yTop + hZcc / 2, { ...LBL, anchor: "above", dy: 0.16, color: C_BLK });

label("$overline(V)_2$", xOut, yMid, { ...LBL, anchor: "left", dx: -0.18, color: C_VOLT });
label("$overline(Z)_c$", xLoad + wVertZ / 2, yMid, { ...LBL, anchor: "right", dx: 0.16, color: C_BLK });
```)
