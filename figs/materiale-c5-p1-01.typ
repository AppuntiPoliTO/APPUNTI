// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xG = 2.65;
const yG = 2.85;
const yPend = 0.35;

const xDA = 3.75;
const yDA = 3.25;
const wDA = 0.72;
const hDA = 0.40;

const x1 = 6.30;
const x2 = 7.35;

const yBot = 0.20;
const yDimBot = 1.35;
const yB1 = 4.90;
const y1Top = 5.25;
const yB2 = 5.75;
const yTop = 6.10;

const gap = 0.08;

const ST_BODY = { stroke: "#000000", width: 1.0, fill: "#e6e6e6" };
const ST_AXIS = { stroke: "#000000", width: 0.75, dash: [4.5, 2.8] };
const ST_FORCE = { stroke: "#8c3824", width: 0.9, head: "end", headSize: 0.14, headAngle: 22 };
const ST_DIM = { stroke: "#000000", width: 0.5, head: "both", headSize: 0.14, headAngle: 22 };
const ST_PROJ = { stroke: "#000000", width: 0.5 };

// --- Contorno chiuso della sezione A ---
const sec = path(ST_BODY);
sec
  .moveTo(2.40, 4.32)
  .curveTo(3.45, 4.30, 5.22, 3.82, 5.22, 2.95)
  .curveTo(5.22, 2.15, 3.35, 1.72, 2.05, 1.65)
  .curveTo(0.95, 1.59, 0.45, 2.15, 0.45, 3.02)
  .curveTo(0.45, 3.85, 1.40, 4.34, 2.40, 4.32)
  .close();

// --- Elemento infinitesimo dA e proiezione ---
const daX0 = xDA - wDA / 2;
const daX1 = xDA + wDA / 2;
const daY0 = yDA - hDA / 2;
const daY1 = yDA + hDA / 2;

rect(daX0, daY0, wDA, hDA, { fill: "#d0e1f9", stroke: null });
line(daX0, daY0, daX0, daY1, { stroke: "#000000", width: 0.55 });
line(daX1, daY0, daX1, daY1, { stroke: "#000000", width: 0.55 });
line(daX0, daY0, daX1, daY0, { stroke: "#000000", width: 0.55, dash: [2.4, 1.6] });
line(daX0, daY1, daX1, daY1, { stroke: "#000000", width: 0.55, dash: [2.4, 1.6] });

line(xDA, yDA, xDA, yDimBot - 0.25, ST_PROJ);

// --- Retta baricentrica e assi paralleli y1, y2 ---
line(xG, yTop, xG, yG, ST_AXIS);
line(x1, y1Top, x1, yBot, ST_AXIS);
line(x2, yTop, x2, yBot, ST_AXIS);

// --- Vettore risultante P ---
arrow([xG, yG], [xG, yPend], ST_FORCE);

// --- Quote ---
arrow([xDA + gap, yDimBot], [x1 - gap, yDimBot], ST_DIM);
arrow([x1 + gap, yDimBot], [x2 - gap, yDimBot], ST_DIM);
arrow([xG + gap, yB1], [x1 - gap, yB1], ST_DIM);
arrow([xG + gap, yB2], [x2 - gap, yB2], ST_DIM);

// --- Etichette ---
label("$A$", [0.76, 4.10], { anchor: "above-left", dx: -0.05, dy: 0.05, size: 9 });
label("$dif A$", [daX1, yDA + 0.06], { anchor: "right", dx: 0.15, size: 9, color: "#1f4e8c" });
label("$P$", [xG, yPend + 0.30], { anchor: "left", dx: -0.18, size: 9, color: "#8c3824" });

label("$z_1$", [(xDA + x1) / 2, yDimBot], { anchor: "below", dy: -0.16, size: 9 });
label("$d$", [(x1 + x2) / 2, yDimBot], { anchor: "below", dy: -0.16, size: 9 });
label("$b_1$", [(xG + x1) / 2, yB1], { anchor: "above", dy: 0.16, size: 9 });
label("$b_2 = b_1 + d$", [(xG + x2) / 2, yB2], { anchor: "above", dy: 0.16, size: 9 });

label("$y_1$", [x1, yBot], { anchor: "below", dy: -0.16, size: 9 });
label("$y_2$", [x2, yBot], { anchor: "below", dy: -0.16, size: 9 });
```)
