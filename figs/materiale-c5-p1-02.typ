// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const s = 0.15;
const W = 30 * s;
const W2 = 15 * s;
const H1 = 10 * s;
const H2 = 20 * s;

const xLeft = 0;
const xMid = W - W2;
const xRight = W;

const yBot = 0;
const y10 = H1;
const yTop = H1 + H2;

const xDimL = xLeft - 0.45;
const yDimT = yTop + 0.72;
const yDimB = yBot - 0.75;
const gap = 0.05;

const ST_BODY = { stroke: "#000000", width: 1.0, fill: "#e6e6e6", join: "miter" };
const ST_SEP = { stroke: "#000000", width: 0.75, dash: [4.2, 2.6] };
const ST_AXIS = { stroke: "#000000", width: 0.7, head: "end", headSize: 0.14, headAngle: 22 };
const ST_DIM = { stroke: "#000000", width: 0.5, head: "both", headSize: 0.14, headAngle: 22 };
const ST_EXT = { stroke: "#000000", width: 0.5 };

// --- Sezione a L ---
polygon(
  [
    [xLeft, yBot],
    [xRight, yBot],
    [xRight, yTop],
    [xMid, yTop],
    [xMid, y10],
    [xLeft, y10],
  ],
  ST_BODY
);

// --- Linea tratteggiata di separazione tra A1 e A2 ---
line(xMid, y10, xRight, y10, ST_SEP);

// --- Assi y e z con origine nello spigolo inferiore destro ---
arrow([xRight, yBot], [xRight, yTop + 1.45], ST_AXIS);
arrow([xRight, yBot], [xLeft - 1.50, yBot], ST_AXIS);

// --- Quote altezze (sinistra) ---
line(xDimL - 0.26, y10, xLeft - 0.10, y10, ST_EXT);
line(xDimL - 0.26, yTop, xLeft - 0.10, yTop, ST_EXT);
arrow([xDimL, yBot + gap], [xDimL, y10 - gap], ST_DIM);
arrow([xDimL, y10 + gap], [xDimL, yTop - gap], ST_DIM);

// --- Quote larghezze superiori ---
line(xLeft, yTop + 0.20, xLeft, yDimT + 0.26, ST_EXT);
line(xMid, yDimT - 0.24, xMid, yDimT + 0.26, ST_EXT);
arrow([xLeft + gap, yDimT], [xMid - gap, yDimT], ST_DIM);
arrow([xMid + gap, yDimT], [xRight - gap, yDimT], ST_DIM);

// --- Quota base inferiore ---
arrow([xLeft, yDimB], [xRight, yDimB], ST_DIM);

// --- Etichette ---
label("$y$", [xRight, yTop + 1.40], { anchor: "right", dx: 0.18, size: 9 });
label("$z$", [xLeft - 1.42, yBot], { anchor: "below", dy: -0.18, size: 9 });

label("$A_1$", [W / 2, H1 / 2], { anchor: "center", size: 9 });
label("$A_2$", [xMid + W2 / 2, y10 + H2 / 2], { anchor: "center", size: 9 });

label("$10$", [xDimL, H1 / 2], { anchor: "left", dx: -0.18, size: 9 });
label("$20$", [xDimL, y10 + H2 / 2], { anchor: "left", dx: -0.18, size: 9 });
label("$15$", [(xLeft + xMid) / 2, yDimT], { anchor: "above", dy: 0.16, size: 9 });
label("$15$", [(xMid + xRight) / 2, yDimT], { anchor: "above", dy: 0.16, size: 9 });
label("$30$", [W / 2, yDimB], { anchor: "above", dy: 0.16, size: 9 });
```)
