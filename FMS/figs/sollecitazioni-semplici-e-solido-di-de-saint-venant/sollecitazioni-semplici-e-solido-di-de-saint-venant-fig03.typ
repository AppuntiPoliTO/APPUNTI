// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const xL = -3.526;
const xR = 2.779;
const l = xR - xL;
const cx = (xL + xR) / 2;

const yB = 0.0;
const yT = 2.47;
const a = yT - yB;
const cy = (yB + yT) / 2;

const dxDef = 0.762;
const dyDef = 0.15;
const xLDef = xL - dxDef;
const xRDef = xR + dxDef;
const yBDef = yB + dyDef;
const yTDef = yT - dyDef;

const arrLen = 1.13;
const xDimA = -1.0;
const xDimADef = 0.51;
const yDimL = -1.07;
const yDimLDef = -2.31;

// --- Stili ---
const ST_BODY = { stroke: "black", width: 1.35, fill: null };
const ST_DEF = { stroke: "black", width: 0.85, dash: [7, 4.5], fill: null };
const ST_STRESS = { stroke: "#2e6b3e", width: 0.9, head: "end", headSize: 0.22, headAngle: 20 };
const ST_DIM = { stroke: "#111111", width: 0.55, head: "both", headSize: 0.21, headAngle: 18 };
const ST_EXT = { stroke: "#222222", width: 0.45 };

// --- Configurazione deformata (tratteggiata) ---
rect(xLDef, yBDef, xRDef - xLDef, yTDef - yBDef, ST_DEF);

// --- Configurazione indeformata (continua) ---
rect(xL, yB, l, a, ST_BODY);

// --- Frecce di tensione uniforme ---
for (const y of linspace(yB, yT, 7)) {
  arrow(xL, y, xL - arrLen, y, ST_STRESS);
  arrow(xR, y, xR + arrLen, y, ST_STRESS);
}

// --- Quote verticali interne (a, a - Delta a) ---
arrow(xDimA, yB, xDimA, yT, ST_DIM);
arrow(xDimADef, yBDef, xDimADef, yTDef, ST_DIM);

// --- Linee di estensione e quote orizzontali inferiori (l, l + Delta l) ---
const extGap = 0.06;
const extOver = 0.22;

line(xL, yB - extGap, xL, yDimL - extOver, ST_EXT);
line(xR, yB - extGap, xR, yDimL - extOver, ST_EXT);
arrow(xL, yDimL, xR, yDimL, ST_DIM);

line(xLDef, yBDef - extGap, xLDef, yDimLDef - extOver, ST_EXT);
line(xRDef, yBDef - extGap, xRDef, yDimLDef - extOver, ST_EXT);
arrow(xLDef, yDimLDef, xRDef, yDimLDef, ST_DIM);

// --- Etichette ---
label('$sigma_("xx")$', [xL - arrLen, yT], { anchor: "above", dy: 0.14, size: 11, color: "#2e6b3e" });
label('$sigma_("xx")$', [xR + arrLen, yT], { anchor: "above", dy: 0.14, size: 11, color: "#2e6b3e" });

label("$a$", [xDimA - 0.26, cy], { anchor: "center", angle: 90, size: 10.5 });
label("$a - Delta a$", [xDimADef - 0.26, cy], { anchor: "center", angle: 90, size: 10.5 });

label("$l$", [cx, yDimL], { anchor: "above", dy: 0.1, size: 10.5 });
label("$l + Delta l$", [cx, yDimLDef], { anchor: "above", dy: 0.1, size: 10.5 });
```)
