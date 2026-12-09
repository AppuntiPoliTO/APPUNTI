// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0.00;
const yTop = 3.60;
const ySrc = 0.72;
const yRes = 2.35;
const yRes4 = 1.60;

const x1 = 0.90;
const x2 = 2.85;
const x3 = 4.80;
const x4 = 6.65;
const xTerm = 7.90;

const R = 0.34;
const wRes = 0.30;
const hRes = 0.80;
const rNode = 0.055;
const rTerm = 0.055;
const HEAD = 0.15;

const rV = 0.85;
const aV = 27;

const ST_WIRE = { stroke: "#000000", width: 1.0 };
const ST_COMP = { stroke: "#000000", width: 1.0, fill: "white" };
const ST_NODE = { fill: "#000000", stroke: null };
const ST_CURR = { stroke: "#1f4e8c", width: 0.9, headSize: HEAD };
const ST_VOLT = { stroke: "#8c3824", width: 0.9, headSize: HEAD };

// --- Conduttori principali ---
line([x1, yTop], [xTerm, yTop], ST_WIRE);
line([x1, yBot], [xTerm, yBot], ST_WIRE);
line([x1, yBot], [x1, yTop], ST_WIRE);
line([x2, yBot], [x2, yTop], ST_WIRE);
line([x3, yBot], [x3, yTop], ST_WIRE);
line([x4, yBot], [x4, yTop], ST_WIRE);

// --- Ramo 1: E1 e R1 ---
circle(x1, ySrc, R, ST_COMP);
line([x1, ySrc - R], [x1, ySrc + R], ST_WIRE);
rect(x1 - wRes / 2, yRes - hRes / 2, wRes, hRes, ST_COMP);
arrow([x1, 2.95], [x1, 3.42], ST_CURR);
arcArrow(x1 + 0.30 - rV * Math.cos(rad(aV)), yRes, rV, aV, -aV, ST_VOLT);

// --- Ramo 2: E2 e R2 ---
circle(x2, ySrc, R, ST_COMP);
line([x2, ySrc - R], [x2, ySrc + R], ST_WIRE);
rect(x2 - wRes / 2, yRes - hRes / 2, wRes, hRes, ST_COMP);
arrow([x2, 3.42], [x2, 2.95], ST_CURR);
arcArrow(x2 + 0.30 - rV * Math.cos(rad(aV)), yRes, rV, -aV, aV, ST_VOLT);

// --- Ramo 3: A3 e R3 ---
circle(x3, ySrc, R, ST_COMP);
line([x3 - R, ySrc], [x3 + R, ySrc], ST_WIRE);
arrow([x3, 1.12], [x3, 1.56], ST_CURR);
rect(x3 - wRes / 2, yRes - hRes / 2, wRes, hRes, ST_COMP);

// --- Ramo 4: R4 ---
rect(x4 - wRes / 2, yRes4 - hRes / 2, wRes, hRes, ST_COMP);
arrow([x4, 3.42], [x4, 2.95], ST_CURR);
arcArrow(x4 - 0.30 + rV * Math.cos(rad(aV)), yRes4, rV, 180 + aV, 180 - aV, ST_VOLT);

// --- Nodi e morsetti ---
for (const xn of [x2, x3, x4]) {
  circle(xn, yTop, rNode, ST_NODE);
  circle(xn, yBot, rNode, ST_NODE);
}
circle(xTerm, yTop, rTerm, ST_COMP);
circle(xTerm, yBot, rTerm, ST_COMP);

// --- Freccia tensione nodale V_AB ---
const Rv = 4.50;
const aAB = deg(Math.asin(1.55 / Rv));
const cxAB = xTerm + 0.25 - Rv * Math.cos(rad(aAB));
const yMid = (yBot + yTop) / 2;
arcArrow(cxAB, yMid, Rv, -aAB, aAB, ST_VOLT);

// --- Etichette ---
label("*+*", [x1 - 0.24, ySrc + R + 0.16], { anchor: "center", size: 9, color: "#8c3824" });
label("$E_1$", [x1 - R, ySrc], { anchor: "left", dx: -0.16, size: 9 });
label("$R_1$", [x1 - wRes / 2, yRes], { anchor: "left", dx: -0.16, size: 9 });
label("$I_1$", [x1, 3.18], { anchor: "left", dx: -0.18, size: 9, color: "#1f4e8c" });

label("*+*", [x2 - 0.24, ySrc - R - 0.16], { anchor: "center", size: 9, color: "#8c3824" });
label("$E_2$", [x2 - R, ySrc], { anchor: "left", dx: -0.16, size: 9 });
label("$R_2$", [x2 - wRes / 2, yRes], { anchor: "left", dx: -0.16, size: 9 });
label("$I_2$", [x2, 3.18], { anchor: "left", dx: -0.18, size: 9, color: "#1f4e8c" });

label("$A_3$", [x3 - R, ySrc], { anchor: "left", dx: -0.16, size: 9 });
label("$R_3$", [x3 - wRes / 2, yRes], { anchor: "left", dx: -0.16, size: 9 });

label("$R_4$", [x4 + wRes / 2, yRes4], { anchor: "right", dx: 0.16, size: 9 });
label("$I_4$", [x4, 3.18], { anchor: "left", dx: -0.18, size: 9, color: "#1f4e8c" });

label("$A$", [xTerm, yTop], { anchor: "above", dy: 0.16, size: 9 });
label("$B$", [xTerm, yBot], { anchor: "below", dy: -0.16, size: 9 });
label("$V_(A B)$", [cxAB + Rv, yMid], { anchor: "right", dx: 0.16, size: 9, color: "#8c3824" });
```)
