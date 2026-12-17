// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R = 0.38;
const hHalf = 0.95;
const gapHalf = 0.42;

const yTop = 2.60;
const yBot = 0.00;

const xTextL = 0.85;
const xSrc = 3.15;
const xArr0 = 4.00;
const xArr1 = 4.85;
const xEq = 5.05;
const xOut = 6.75;

const HEAD = 0.16;

const ST_WIRE = { stroke: "#000000", width: 1.0 };
const ST_CIRC = { stroke: "#000000", width: 1.0, fill: "white" };
const ST_ARR = { stroke: "#000000", width: 1.0, headSize: HEAD };
const ST_CURR = { stroke: "#1f4e8c", width: 0.9, headSize: HEAD };

// --- Riga superiore: Generatore ideale di tensione -> Cortocircuito ---
circle(xSrc, yTop, R, ST_CIRC);
line([xSrc, yTop - hHalf], [xSrc, yTop + hHalf], ST_WIRE);

arrow([xArr0, yTop], [xArr1, yTop], ST_ARR);

line([xOut, yTop - hHalf], [xOut, yTop + hHalf], ST_WIRE);

// --- Riga inferiore: Generatore ideale di corrente -> Circuito aperto ---
line([xSrc, yBot - hHalf], [xSrc, yBot - R], ST_WIRE);
line([xSrc, yBot + R], [xSrc, yBot + hHalf], ST_WIRE);
circle(xSrc, yBot, R, ST_CIRC);
line([xSrc - R, yBot], [xSrc + R, yBot], ST_WIRE);
arrow([xSrc, yBot + R + 0.04], [xSrc, yBot + R + 0.36], ST_CURR);

arrow([xArr0, yBot], [xArr1, yBot], ST_ARR);

line([xOut, yBot + gapHalf], [xOut, yBot + hHalf], ST_WIRE);
line([xOut, yBot - hHalf], [xOut, yBot - gapHalf], ST_WIRE);

// --- Etichette ---
label("#align(center)[Generatore \\ ideale di \\ tensione]", [xTextL, yTop], { anchor: "center", size: 9 });
label("*+*", [xSrc - 0.24, yTop + R + 0.16], { anchor: "center", size: 9, color: "#8c3824" });
label("$e(t)$", [xSrc - R, yTop], { anchor: "left", dx: -0.16, size: 9 });
label("$e(t) = 0$", [xEq, yTop], { anchor: "right", dx: 0.12, size: 9 });
label("Cortocircuito", [xOut, yTop], { anchor: "right", dx: 0.35, size: 9 });

label("#align(center)[Generatore \\ ideale di \\ corrente]", [xTextL, yBot], { anchor: "center", size: 9 });
label("$a(t)$", [xSrc - R, yBot], { anchor: "left", dx: -0.16, size: 9 });
label("$a(t) = 0$", [xEq, yBot], { anchor: "right", dx: 0.12, size: 9 });
label("Circuito aperto", [xOut, yBot], { anchor: "right", dx: 0.35, size: 9 });
```)
