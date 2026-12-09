// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_CURR = "#1f4e8c";
const C_VOLT = "#8c3824";

const ST_WIRE = { stroke: C_BLACK, width: 1.0, cap: "round", join: "round" };
const ST_CURR = { stroke: C_CURR, width: 0.9, headSize: 0.13, headAngle: 24 };
const ST_VOLT = { stroke: C_VOLT, width: 0.9, headSize: 0.13, headAngle: 24 };

const yBot = 0.0;
const yTop = 3.2;
const yMid = (yBot + yTop) / 2;

const x1 = 0.0;
const xR1 = 0.88;
const xX1 = 1.78;
const xFe = 2.62;
const xM = 3.38;
const xL = 4.70;
const xR = 5.36;
const xX2 = 6.38;
const xR2 = 7.28;
const x2 = 8.05;
const xZ = 8.95;

const rLen = 0.60;
const rWid = 0.22;
const cLen = 0.68;
const cAmp = 0.14;
const rT = 0.48;
const rTerm = 0.065;
const rNode = 0.055;

// --- Helper geometrici ---
function drawCoilH(xA, xB, y0, amp, nBumps) {
  const ratio = 2.1;
  const span = (2 * nBumps - 1) * Math.PI;
  const k = (xB - xA) / (span + 2 * ratio);
  const rx = ratio * k;
  parametric(
    u => [xA + k * (u + Math.PI / 2) + rx * (Math.sin(u) + 1), y0 + amp * Math.cos(u)],
    -Math.PI / 2,
    span - Math.PI / 2,
    { samples: 200, ...ST_WIRE }
  );
}

function drawCoilV(x0, yTopC, yBotC, amp, nBumps) {
  const ratio = 2.1;
  const span = (2 * nBumps - 1) * Math.PI;
  const k = (yTopC - yBotC) / (span + 2 * ratio);
  const ry = ratio * k;
  parametric(
    u => [x0 + amp * Math.cos(u), yTopC - k * (u + Math.PI / 2) - ry * (Math.sin(u) + 1)],
    -Math.PI / 2,
    span - Math.PI / 2,
    { samples: 200, ...ST_WIRE }
  );
}

function drawDropArc(xMid, yRail) {
  const rArc = 2.05;
  const cyArc = yRail + rArc - 0.42;
  arcArrow(xMid, cyArc, rArc, -71, -109, ST_VOLT);
}

// --- Conduttori primari ---
line(x1, yTop, xX1 - cLen / 2, yTop, ST_WIRE);
line(xX1 + cLen / 2, yTop, xL, yTop, ST_WIRE);
line(x1, yBot, xL, yBot, ST_WIRE);

// --- Conduttori secondari e carico ---
line(xR, yTop, xX2 - cLen / 2, yTop, ST_WIRE);
line(xX2 + cLen / 2, yTop, xZ, yTop, ST_WIRE);
line(xR, yBot, xZ, yBot, ST_WIRE);
line(xZ, yBot, xZ, yTop, ST_WIRE);

// --- Componenti longitudinali: R_1, X_1, X_2, R_2 ---
rect(xR1 - rLen / 2, yTop - rWid / 2, rLen, rWid, { fill: "white", stroke: C_BLACK, width: 1.0 });
drawCoilH(xX1 - cLen / 2, xX1 + cLen / 2, yTop, cAmp, 4);

drawCoilH(xX2 - cLen / 2, xX2 + cLen / 2, yTop, cAmp, 4);
rect(xR2 - rLen / 2, yTop - rWid / 2, rLen, rWid, { fill: "white", stroke: C_BLACK, width: 1.0 });

// --- Ramo trasversale parallelo: R_fe e X_m ---
const yShuntMid = 1.45;
const rFeH = 0.70;
const xMH = 0.90;

line(xFe, yTop, xFe, yBot, ST_WIRE);
rect(xFe - rWid / 2, yShuntMid - rFeH / 2, rWid, rFeH, { fill: "white", stroke: C_BLACK, width: 1.0 });

line(xM, yTop, xM, yShuntMid + xMH / 2, ST_WIRE);
line(xM, yShuntMid - xMH / 2, xM, yBot, ST_WIRE);
drawCoilV(xM, yShuntMid + xMH / 2, yShuntMid - xMH / 2, cAmp, 4);

// --- Trasformatore ideale ---
line(xL, yTop, xL, yMid + rT, ST_WIRE);
line(xL, yMid - rT, xL, yBot, ST_WIRE);
arc(xL, yMid, rT, 90, -90, ST_WIRE);

line(xR, yTop, xR, yMid + rT, ST_WIRE);
line(xR, yMid - rT, xR, yBot, ST_WIRE);
arc(xR, yMid, rT, 90, 270, ST_WIRE);

// --- Carico Z_c ---
const zW = 0.24;
const zH = 0.80;
rect(xZ - zW / 2, yMid - zH / 2, zW, zH, { fill: "white", stroke: C_BLACK, width: 1.0 });

// --- Nodi e morsetti ---
for (const pt of [[xFe, yTop], [xFe, yBot], [xM, yTop], [xM, yBot]]) {
  circle(pt, rNode, { fill: C_BLACK, stroke: C_BLACK, width: 0.8 });
}
for (const pt of [[x1, yTop], [x1, yBot], [x2, yTop], [x2, yBot]]) {
  circle(pt, rTerm, { fill: "white", stroke: C_BLACK, width: 1.0 });
}

// --- Frecce di corrente ---
arrow(0.14, yTop, 0.46, yTop, ST_CURR);
arrow(xFe, 2.86, xFe, 2.46, ST_CURR);
arrow(xM, 2.86, xM, 2.46, ST_CURR);
const xI2p = (xM + xL) / 2;
arrow(xI2p - 0.18, yTop, xI2p + 0.18, yTop, ST_CURR);
const xI2a = (xR + (xX2 - cLen / 2)) / 2;
arrow(xI2a - 0.16, yTop, xI2a + 0.16, yTop, ST_CURR);
const xI2b = (x2 + xZ) / 2;
arrow(xI2b - 0.16, yTop, xI2b + 0.16, yTop, ST_CURR);

// --- Frecce di tensione e cadute ---
const vPad = 0.20;
const xE1 = xL - 0.28;
const xE2 = xR + 0.28;
arrow(x1, yBot + vPad, x1, yTop - vPad, ST_VOLT);
arrow(xE1, yBot + vPad, xE1, yTop - vPad, ST_VOLT);
arrow(xE2, yBot + vPad, xE2, yTop - vPad, ST_VOLT);
arrow(x2, yBot + vPad, x2, yTop - vPad, ST_VOLT);

const xDV1 = (xR1 + xX1) / 2;
const xDV2 = (xX2 + xR2) / 2;
drawDropArc(xDV1, yTop);
drawDropArc(xDV2, yTop);

// --- Etichette ---
label("$overline(I)_1$", [0.30, yTop], { anchor: "above", dy: 0.16, size: 9, color: C_CURR });
label('$overline(I)_("fe")$', [xFe, 2.66], { anchor: "left", dx: -0.15, size: 9, color: C_CURR });
label("$overline(I)_m$", [xM, 2.66], { anchor: "right", dx: 0.15, size: 9, color: C_CURR });
label("$overline(I)'_2$", [xI2p, yTop], { anchor: "above", dy: 0.16, size: 9, color: C_CURR });
label("$overline(I)_2$", [xI2a, yTop], { anchor: "above", dy: 0.16, size: 9, color: C_CURR });
label("$overline(I)_2$", [xI2b, yTop], { anchor: "above", dy: 0.16, size: 9, color: C_CURR });

label("$overline(V)_1$", [x1, yMid], { anchor: "right", dx: 0.15, size: 9, color: C_VOLT });
label("$Delta overline(V)_1$", [xDV1, yTop - 0.42], { anchor: "below", dy: -0.14, size: 9, color: C_VOLT });
label("$overline(E)_1$", [xE1, 0.68], { anchor: "left", dx: -0.14, size: 9, color: C_VOLT });
label("$overline(E)_2$", [xE2, 0.68], { anchor: "right", dx: 0.14, size: 9, color: C_VOLT });
label("$Delta overline(V)_2$", [xDV2, yTop - 0.42], { anchor: "below", dy: -0.14, size: 9, color: C_VOLT });
label("$overline(V)_2$", [x2, yMid], { anchor: "right", dx: 0.14, size: 9, color: C_VOLT });

label("$R_1$", [xR1, yTop + rWid / 2], { anchor: "above", dy: 0.14, size: 9, color: C_BLACK });
label("$X_1$", [xX1, yTop + cAmp], { anchor: "above", dy: 0.14, size: 9, color: C_BLACK });
label('$R_("fe")$', [xFe - rWid / 2, yShuntMid], { anchor: "left", dx: -0.14, size: 9, color: C_BLACK });
label("$X_m$", [xM + cAmp, yShuntMid], { anchor: "right", dx: 0.14, size: 9, color: C_BLACK });
label("$t$", [(xL + xR) / 2, yBot], { anchor: "center", size: 9, color: C_BLACK });
label("$X_2$", [xX2, yTop + cAmp], { anchor: "above", dy: 0.14, size: 9, color: C_BLACK });
label("$R_2$", [xR2, yTop + rWid / 2], { anchor: "above", dy: 0.14, size: 9, color: C_BLACK });
label("$overline(Z)_c$", [xZ + zW / 2, yMid], { anchor: "right", dx: 0.14, size: 9, color: C_BLACK });
```)
