// figura jsdraw (niente @preview/cetz: qui)
#import "../_helpers.typ": circuit-draw
#circuit-draw(unit: 1cm, ```js
const x0 = 0.9;
const x1 = 5.3;
const yBot = 0.0;
const yTop = 2.3;
const yMid = (yBot + yTop) / 2;

const rSrc = 0.36;
const wZh = 0.84;
const hZh = 0.34;
const wZv = 0.34;
const hZv = 0.84;
const xZl = 3.25;

// --- Maglia circuito monofase equivalente ---
line(x0, yBot, x1, yBot, ST_WIRE);
line(x0, yTop, x1, yTop, ST_WIRE);
line(x0, yBot, x0, yTop, ST_WIRE);
line(x1, yBot, x1, yTop, ST_WIRE);

vsource(x0, yMid, rSrc, true);
rect(xZl - wZh / 2, yTop - hZh / 2, wZh, hZh, ST_COMP);
rect(x1 - wZv / 2, yMid - hZv / 2, wZv, hZv, ST_COMP);

// --- Corrente I_1 ---
arrow([1.65, yTop + 0.16], [2.25, yTop + 0.16], ST_CURR);

// --- Nodi di riferimento O equiv O' ---
circle(x0, yBot, 0.055, ST_NODE);
circle(x1, yBot, 0.055, ST_NODE);

// --- Etichette ---
label("$overline(E)_1$", [x0 - rSrc, yMid], { anchor: "left", dx: -0.16, size: 9 });
label("$overline(I)_1$", [1.95, yTop + 0.16], { anchor: "above", dy: 0.14, size: 9, color: COL_I });
label("$overline(Z)_l$", [xZl, yTop + hZh / 2], { anchor: "above", dy: 0.14, size: 9 });
label("$overline(Z)_Y$", [x1 + wZv / 2, yMid], { anchor: "right", dx: 0.16, size: 9 });
label("$O equiv O'$", [(x0 + x1) / 2, yBot], { anchor: "below", dy: -0.16, size: 9 });
```)