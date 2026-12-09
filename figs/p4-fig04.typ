// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e vertici ---
const A = [-4.76, -2.84];
const B = [-2.68,  2.07];
const C = [ 0.50, -2.13];
const D = [ 4.00,  4.17];

// --- Stili condivisi ---
const ST_ELEM = { stroke: "black", width: 1.55, cap: "round", headSize: 0.38, headAngle: 18 };
const ST_DISP = { stroke: "black", width: 0.72, cap: "round", headSize: 0.34, headAngle: 18 };
const LABEL_SIZE = 11;

// --- Vettori spostamento (tratto sottile) ---
arrow(A, B, ST_DISP);
arrow(C, D, ST_DISP);

// --- Elementi di linea materiale e spaziale (tratto marcato) ---
arrow(A, C, ST_ELEM);
arrow(B, D, ST_ELEM);

// --- Etichette ---
label("$arrow(U)$", perp(A, B, 0.28, 0.48), { anchor: "left", size: LABEL_SIZE });
label("$arrow(d X)$", perp(A, C, -0.26, 0.55), { anchor: "below", size: LABEL_SIZE });
label("$arrow(d x)$", perp(B, D, 0.26, 0.42), { anchor: "above", size: LABEL_SIZE });
label("$arrow(U) + arrow(d U)$", perp(C, D, -0.26, 0.40), { anchor: "right", size: LABEL_SIZE });
```)
