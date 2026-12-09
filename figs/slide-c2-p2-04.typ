// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0.00;
const yTop = 2.60;
const yMid = 1.30;

const xA1 = 0.85;
const xR1 = 2.25;
const xR2 = 3.15;
const xE1 = 4.65;
const xR3 = 5.80;
const xR4 = 6.95;
const xA2 = 8.35;

const R = 0.34;
const wResV = 0.30;
const hResV = 0.84;
const wResH = 0.84;
const hResH = 0.30;
const rNode = 0.055;
const HEAD = 0.15;

const rV = 0.85;
const aV = 28;

const ST_WIRE = { stroke: "#000000", width: 1.0 };
const ST_COMP = { stroke: "#000000", width: 1.0, fill: "white" };
const ST_NODE = { fill: "#000000", stroke: null };
const ST_CURR = { stroke: "#1f4e8c", width: 0.9, headSize: HEAD };
const ST_VOLT = { stroke: "#8c3824", width: 0.9, headSize: HEAD };

// --- Conduttori principali ---
line([xA1, yTop], [xA2, yTop], ST_WIRE);
line([xA1, yBot], [xA2, yBot], ST_WIRE);
for (const xv of [xA1, xR1, xE1, xR4, xA2]) {
  line([xv, yBot], [xv, yTop], ST_WIRE);
}

// --- Ramo A1 (sinistra) ---
circle(xA1, yMid, R, ST_COMP);
line([xA1 - R, yMid], [xA1 + R, yMid], ST_WIRE);
arrow([xA1, yMid + R + 0.08], [xA1, yMid + R + 0.54], ST_CURR);

// --- Ramo R1 e tensione V1 ---
rect(xR1 - wResV / 2, yMid - hResV / 2, wResV, hResV, ST_COMP);
const cxV1 = xR1 + 0.30 - rV * Math.cos(rad(aV));
arcArrow(cxV1, yMid, rV, -aV, aV, ST_VOLT);

// --- Ramo superiore R2 e corrente I2 ---
rect(xR2 - wResH / 2, yTop - hResH / 2, wResH, hResH, ST_COMP);
arrow([3.85, yTop], [4.35, yTop], ST_CURR);

// --- Ramo centrale E1 ---
circle(xE1, yMid, R, ST_COMP);
line([xE1, yMid - R], [xE1, yMid + R], ST_WIRE);

// --- Ramo superiore R3 ---
rect(xR3 - wResH / 2, yTop - hResH / 2, wResH, hResH, ST_COMP);

// --- Ramo R4 ---
rect(xR4 - wResV / 2, yMid - hResV / 2, wResV, hResV, ST_COMP);

// --- Ramo A2 (destra) ---
circle(xA2, yMid, R, ST_COMP);
line([xA2 - R, yMid], [xA2 + R, yMid], ST_WIRE);
arrow([xA2, yMid + R + 0.08], [xA2, yMid + R + 0.54], ST_CURR);

// --- Nodi ---
for (const xn of [xR1, xE1, xR4]) {
  circle(xn, yTop, rNode, ST_NODE);
  circle(xn, yBot, rNode, ST_NODE);
}

// --- Etichette ---
label("$A_1$", [xA1 - R, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$R_1$", [xR1 - wResV / 2, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$V_1$", [cxV1 + rV, yMid], { anchor: "right", dx: 0.15, size: 9, color: "#8c3824" });

label("$R_2$", [xR2, yTop + hResH / 2], { anchor: "above", dy: 0.16, size: 9 });
label("$I_2$", [4.10, yTop], { anchor: "above", dy: 0.16, size: 9, color: "#1f4e8c" });

label("*+*", [xE1 - 0.24, yMid + R + 0.16], { anchor: "center", size: 9, color: "#8c3824" });
label("$E_1$", [xE1 - R, yMid], { anchor: "left", dx: -0.16, size: 9 });

label("$R_3$", [xR3, yTop + hResH / 2], { anchor: "above", dy: 0.16, size: 9 });
label("$R_4$", [xR4 - wResV / 2, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$A_2$", [xA2 + R, yMid], { anchor: "right", dx: 0.16, size: 9 });
```)
