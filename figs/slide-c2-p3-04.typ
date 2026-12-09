// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0.0;
const yTop = 2.8;
const yMid = (yBot + yTop) / 2;

const x1 = 0.0;
const x2 = 2.5;
const x3 = 5.6;
const x4 = 7.9;

const rSrc = 0.40;
const r1W = 0.95;
const r1H = 0.34;
const r2W = 0.34;
const r2H = 0.95;
const cW = 0.66;
const cG = 0.22;

const xR1 = (x1 + x2) / 2;
const xSwL = 3.60;
const xSwR = 4.50;
const xSwMid = (xSwL + xSwR) / 2;

const ST_WIRE = { stroke: "#000000", width: 1.0 };
const ST_COMP = { stroke: "#000000", width: 1.0, fill: "white" };
const ST_NODE = { fill: "#000000", stroke: null };
const ST_VOLT = { stroke: "#8c3824", width: 0.9, headSize: 0.14 };
const ST_SW_ARR = { stroke: "#000000", width: 0.5, headSize: 0.14 };

// --- Conduttore inferiore comune ---
line(x1, yBot, x4, yBot, ST_WIRE);

// --- Conduttore superiore con R1 e interruttore ---
line(x1, yTop, xR1 - r1W / 2, yTop, ST_WIRE);
line(xR1 + r1W / 2, yTop, xSwL, yTop, ST_WIRE);
line(xSwR, yTop, x4, yTop, ST_WIRE);

// --- Resistore orizzontale R1 ---
rect(xR1 - r1W / 2, yTop - r1H / 2, r1W, r1H, ST_COMP);

// --- Interruttore orizzontale (si apre a t = 0) ---
line(xSwL, yTop, xSwR - 0.06, yTop + 0.44, ST_WIRE);
circle(xSwL, yTop, 0.045, ST_NODE);
circle(xSwR, yTop, 0.045, ST_NODE);
arcArrow(xSwL, yTop, 0.58, 6, 44, ST_SW_ARR);

// --- Ramo 1: generatore ideale di tensione E ---
line(x1, yBot, x1, yMid - rSrc, ST_WIRE);
line(x1, yMid + rSrc, x1, yTop, ST_WIRE);
circle(x1, yMid, rSrc, ST_COMP);
label("$+$", [x1, yMid + 0.17], { anchor: "center", size: 8 });
label("$-$", [x1, yMid - 0.17], { anchor: "center", size: 8 });

// --- Ramo 2: condensatore C1 ---
line(x2, yBot, x2, yMid - cG / 2, ST_WIRE);
line(x2, yMid + cG / 2, x2, yTop, ST_WIRE);
line(x2 - cW / 2, yMid - cG / 2, x2 + cW / 2, yMid - cG / 2, ST_WIRE);
line(x2 - cW / 2, yMid + cG / 2, x2 + cW / 2, yMid + cG / 2, ST_WIRE);

// --- Ramo 3: condensatore C2 ---
line(x3, yBot, x3, yMid - cG / 2, ST_WIRE);
line(x3, yMid + cG / 2, x3, yTop, ST_WIRE);
line(x3 - cW / 2, yMid - cG / 2, x3 + cW / 2, yMid - cG / 2, ST_WIRE);
line(x3 - cW / 2, yMid + cG / 2, x3 + cW / 2, yMid + cG / 2, ST_WIRE);

// --- Ramo 4: resistore R2 ---
line(x4, yBot, x4, yMid - r2H / 2, ST_WIRE);
line(x4, yMid + r2H / 2, x4, yTop, ST_WIRE);
rect(x4 - r2W / 2, yMid - r2H / 2, r2W, r2H, ST_COMP);

// --- Nodi ---
for (const x of [x2, x3]) {
  circle(x, yTop, 0.055, ST_NODE);
  circle(x, yBot, 0.055, ST_NODE);
}

// --- Frecce di tensione ---
const v1Cx = x2 - 1.6;
const v1Cy = yMid - 0.1;
const v1R = 2.2;
arcArrow(v1Cx, v1Cy, v1R, -22, 22, ST_VOLT);

arrow([xSwR + 0.04, yTop - 0.34], [xSwL - 0.04, yTop - 0.34], ST_VOLT);

const v2Cx = x3 - 1.6;
const v2R = 2.2;
arcArrow(v2Cx, yMid, v2R, -24, 24, ST_VOLT);

// --- Etichette ---
label("$E$", [x1 - rSrc, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$R_1$", [xR1, yTop + r1H / 2], { anchor: "above", dy: 0.16, size: 9 });
label("$t = 0$", [xSwMid, yTop + 0.56], { anchor: "above", dy: 0.08, size: 9 });
label("$C_1$", [x2 - cW / 2, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$C_2$", [x3 - cW / 2, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$R_2$", [x4 + r2W / 2, yMid], { anchor: "right", dx: 0.16, size: 9 });

label("$v_1(t)$", [v1Cx + v1R, v1Cy], { anchor: "right", dx: 0.15, size: 9, color: "#8c3824" });
label("$v_S(t)$", [xSwMid, yTop - 0.34], { anchor: "below", dy: -0.15, size: 9, color: "#8c3824" });
label("$v_2(t)$", [v2Cx + v2R, yMid], { anchor: "right", dx: 0.15, size: 9, color: "#8c3824" });
```)
