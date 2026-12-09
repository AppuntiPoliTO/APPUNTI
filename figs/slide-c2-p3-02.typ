// figura jsdraw (niente @preview/cetz: qui)
#import "_helpers.typ": circuit-draw
#circuit-draw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0;
const yTop = 3.2;
const yMid = (yBot + yTop) / 2;

const x1 = 0.0;
const x2 = 1.8;
const x3 = 4.1;
const x4 = 6.1;

const rSrc = 0.36;
const rw = 0.36;
const rh = 1.05;
const cw = 0.72;
const cg = 0.24;

const ySwBot = 1.15;
const ySwTop = 1.95;

// --- Conduttori principali (binari superiore e inferiore) ---
line(x1, yTop, x4, yTop, ST_WIRE);
line(x1, yBot, x4, yBot, ST_WIRE);

// --- Ramo 1: generatore ideale di corrente A ---
line(x1, yBot, x1, yTop, ST_WIRE);
isource(x1, yMid, rSrc, true);

// --- Ramo 2: interruttore S (si apre a t = 0) ---
line(x2, yBot, x2, ySwBot, ST_WIRE);
line(x2, ySwTop, x2, yTop, ST_WIRE);
line(x2, ySwTop, x2 + 0.44, ySwTop, ST_WIRE);
line(x2, ySwBot, x2 + 0.40, ySwTop + 0.14, ST_WIRE);
arcArrow(x2, ySwBot, 0.54, 96, 30, ST_SW_ARR);

// --- Ramo 3: resistore R ---
line(x3, yBot, x3, yMid - rh / 2, ST_WIRE);
line(x3, yMid + rh / 2, x3, yTop, ST_WIRE);
rect(x3 - rw / 2, yMid - rh / 2, rw, rh, ST_COMP);

// --- Ramo 4: condensatore C ---
line(x4, yBot, x4, yMid - cg / 2, ST_WIRE);
line(x4, yMid + cg / 2, x4, yTop, ST_WIRE);
line(x4 - cw / 2, yMid - cg / 2, x4 + cw / 2, yMid - cg / 2, ST_WIRE);
line(x4 - cw / 2, yMid + cg / 2, x4 + cw / 2, yMid + cg / 2, ST_WIRE);

// --- Nodi ---
for (const x of [x2, x3]) {
  circle(x, yTop, 0.055, ST_NODE);
  circle(x, yBot, 0.055, ST_NODE);
}

// --- Correnti e tensione ---
arrow([x3, 2.86], [x3, 2.44], ST_CURR);
arrow([4.88, yTop], [5.32, yTop], ST_CURR);

const vCx = x4 - 1.9;
const vR = 2.65;
arcArrow(vCx, yMid, vR, -28, 28, ST_VOLT);

// --- Etichette ---
label("$A$", [x1 - rSrc, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$S$", [x2 - 0.12, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$t = 0$", [x2 + 0.25, ySwBot - 0.14], { anchor: "below-right", dx: 0.05, dy: -0.04, size: 9 });
label("$R$", [x3 - rw / 2, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$C$", [x4 - cw / 2, yMid], { anchor: "left", dx: -0.16, size: 9 });

label("$i_R$", [x3, 2.65], { anchor: "right", dx: 0.18, size: 9, color: "#1f4e8c" });
label("$i_C$", [5.10, yTop], { anchor: "above", dy: 0.16, size: 9, color: "#1f4e8c" });
label("$v$", [vCx + vR, yMid], { anchor: "right", dx: 0.16, size: 9, color: "#8c3824" });
```)
