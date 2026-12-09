// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_CURR = "#1f4e8c";
const C_VOLT = "#8c3824";

const ST_WIRE = { stroke: C_BLACK, width: 1.0, cap: "round", join: "round" };
const ST_CURR = { stroke: C_CURR, width: 0.9, headSize: 0.15, headAngle: 24 };
const ST_VOLT = { stroke: C_VOLT, width: 0.9, headSize: 0.15, headAngle: 24 };

const yBot = 0.0;
const yTop = 3.8;
const yMid = (yTop + yBot) / 2;

const x1 = 0.0;
const xM = 1.4;
const xL = 3.3;
const xR = 4.2;
const x2 = 6.6;

const rTerm = 0.075;
const rNode = 0.065;
const rT = 0.65;

const yCoilTop = 2.55;
const yCoilBot = 1.05;
const Hc = yCoilTop - yCoilBot;
const Rx = 0.21;
const ratioRy = 2.2;
const kCoil = Hc / (9 * Math.PI + 2 * ratioRy);
const Ry = ratioRy * kCoil;

// --- Conduttori primari e secondari ---
line(x1, yTop, xL, yTop, ST_WIRE);
line(x1, yBot, xL, yBot, ST_WIRE);
line(xR, yTop, x2, yTop, ST_WIRE);
line(xR, yBot, x2, yBot, ST_WIRE);

// --- Ramo di magnetizzazione X_m ---
line(xM, yTop, xM, yCoilTop, ST_WIRE);
line(xM, yCoilBot, xM, yBot, ST_WIRE);
parametric(
  u => [
    xM + Rx * Math.cos(u),
    yCoilTop - kCoil * (u + Math.PI / 2) - Ry * (Math.sin(u) + 1)
  ],
  -Math.PI / 2,
  8.5 * Math.PI,
  { samples: 240, ...ST_WIRE }
);

// --- Trasformatore ideale ---
line(xL, yTop, xL, yMid + rT, ST_WIRE);
line(xL, yMid - rT, xL, yBot, ST_WIRE);
arc(xL, yMid, rT, 90, -90, ST_WIRE);

line(xR, yTop, xR, yMid + rT, ST_WIRE);
line(xR, yMid - rT, xR, yBot, ST_WIRE);
arc(xR, yMid, rT, 90, 270, ST_WIRE);

// --- Nodi e morsetti ---
circle(xM, yTop, rNode, { fill: C_BLACK, stroke: C_BLACK, width: 0.8 });
circle(xM, yBot, rNode, { fill: C_BLACK, stroke: C_BLACK, width: 0.8 });

for (const pt of [[x1, yTop], [x1, yBot], [x2, yTop], [x2, yBot]]) {
  circle(pt, rTerm, { fill: "white", stroke: C_BLACK, width: 1.0 });
}

// --- Frecce di corrente ---
arrow(x1 - 0.62, yTop, x1 - 0.16, yTop, ST_CURR);
arrow(xM, 3.45, xM, 2.95, ST_CURR);
const xI2p = (xM + xL) / 2;
arrow(xI2p - 0.25, yTop, xI2p + 0.25, yTop, ST_CURR);
const xI2 = (xR + x2) / 2;
arrow(xI2 - 0.25, yTop, xI2 + 0.25, yTop, ST_CURR);

// --- Frecce di tensione e f.e.m. ---
const vPad = 0.24;
const xE1 = xL - 0.36;
const xE2 = xR + 0.52;
arrow(x1, yBot + vPad, x1, yTop - vPad, ST_VOLT);
arrow(xE1, yBot + vPad, xE1, yTop - vPad, ST_VOLT);
arrow(xE2, yBot + vPad, xE2, yTop - vPad, ST_VOLT);
arrow(x2, yBot + vPad, x2, yTop - vPad, ST_VOLT);

// --- Etichette ---
label("$overline(I)_1$", [x1 - 0.62, yTop], { anchor: "left", dx: -0.15, size: 9, color: C_CURR });
label("$overline(I)_m$", [xM, 3.20], { anchor: "left", dx: -0.16, size: 9, color: C_CURR });
label("$overline(I)'_2$", [xI2p, yTop], { anchor: "above", dy: 0.16, size: 9, color: C_CURR });
label("$overline(I)_2$", [xI2, yTop], { anchor: "above", dy: 0.16, size: 9, color: C_CURR });

label("$overline(V)_1$", [x1, yMid], { anchor: "left", dx: -0.18, size: 9, color: C_VOLT });
label("$overline(E)_1$", [xE1, 0.95], { anchor: "left", dx: -0.16, size: 9, color: C_VOLT });
label("$overline(E)_2$", [xE2, yMid], { anchor: "right", dx: 0.18, size: 9, color: C_VOLT });
label("$overline(V)_2$", [x2, yMid], { anchor: "right", dx: 0.18, size: 9, color: C_VOLT });

label("$X_m$", [xM + Rx, (yCoilTop + yCoilBot) / 2], { anchor: "right", dx: 0.16, size: 9, color: C_BLACK });
label("$t$", [(xL + xR) / 2, yBot], { anchor: "center", size: 9, color: C_BLACK });
```)
