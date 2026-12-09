// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0.00;
const yTop = 2.00;
const yMid = 1.00;

const xBox0 = 0.00;
const wBox = 2.10;
const hBox = 2.70;
const xBox1 = xBox0 + wBox;

const xTermL = 2.65;
const xLoadL = 3.25;

const xArr0 = 3.85;
const xArr1 = 4.65;

const xSrc = 6.05;
const R = 0.36;

const xRes = 7.05;
const wRes = 0.85;
const hRes = 0.32;

const xTermR = 8.15;
const xLoadR = 8.85;

const wLoad = 0.34;
const hLoad = 0.90;
const rTerm = 0.055;
const HEAD = 0.16;

const ST_WIRE = { stroke: "#000000", width: 1.0 };
const ST_BOX = { stroke: "#000000", width: 1.0, fill: "#e6e6e6" };
const ST_COMP = { stroke: "#000000", width: 1.0, fill: "white" };
const ST_ARR = { stroke: "#000000", width: 1.0, headSize: HEAD };

// --- Rete lineare e carico (sinistra) ---
rect(xBox0, yMid - hBox / 2, wBox, hBox, ST_BOX);

polyline([[xBox1, yTop], [xLoadL, yTop], [xLoadL, yBot], [xBox1, yBot]], ST_WIRE);
rect(xLoadL - wLoad / 2, yMid - hLoad / 2, wLoad, hLoad, ST_BOX);

circle(xTermL, yTop, rTerm, ST_COMP);
circle(xTermL, yBot, rTerm, ST_COMP);

// --- Freccia di equivalenza ---
arrow([xArr0, yMid], [xArr1, yMid], ST_ARR);

// --- Circuito equivalente di Thevenin (destra) ---
polyline([[xSrc, yBot], [xSrc, yTop], [xLoadR, yTop], [xLoadR, yBot], [xSrc, yBot]], ST_WIRE);

circle(xSrc, yMid, R, ST_COMP);
line([xSrc, yMid - R], [xSrc, yMid + R], ST_WIRE);

rect(xRes - wRes / 2, yTop - hRes / 2, wRes, hRes, ST_COMP);
rect(xLoadR - wLoad / 2, yMid - hLoad / 2, wLoad, hLoad, ST_BOX);

circle(xTermR, yTop, rTerm, ST_COMP);
circle(xTermR, yBot, rTerm, ST_COMP);

// --- Etichette ---
label("#align(center)[Rete \\ lineare]", [xBox0 + wBox / 2, yMid], { anchor: "center", size: 9 });
label("$A$", [xTermL, yTop], { anchor: "above", dy: 0.16, size: 9 });
label("$B$", [xTermL, yBot], { anchor: "below", dy: -0.16, size: 9 });

label("*+*", [xSrc - 0.24, yMid + R + 0.16], { anchor: "center", size: 9, color: "#8c3824" });
label('$E_("th")$', [xSrc - R, yMid], { anchor: "left", dx: -0.16, size: 9 });
label('$R_("th")$', [xRes, yTop + hRes / 2], { anchor: "above", dy: 0.16, size: 9 });
label("$A$", [xTermR, yTop], { anchor: "above", dy: 0.16, size: 9 });
label("$B$", [xTermR, yBot], { anchor: "below", dy: -0.16, size: 9 });
```)
