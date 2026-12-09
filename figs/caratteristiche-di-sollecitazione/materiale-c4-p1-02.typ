// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_BLACK = "#000000";
const C_FORCE = "#8c3824";
const C_AXIS = "#666666";
const C_FILL = "#e6e6e6";

const W_BODY = 1.0;
const W_VEC = 0.9;
const W_THIN = 0.5;
const HEAD_SIZE = 0.15;
const HEAD_ANGLE = 24;
const LABEL_SIZE = 9;

// Geometria del concio (cm)
const W = 4.4;
const H = 1.6;
const xL = -W / 2;
const xR = W / 2;
const yB = -H / 2;
const yT = H / 2;

// Posizioni delle caratteristiche di sollecitazione
const gap = 0.12;
const xFL = xL - gap;
const xFR = xR + gap;
const lenN = 1.65;
const lenT = 1.55;
const rM = 0.46;
const cxML = xFL - 0.62;
const cxMR = xFR + 0.62;

// --- Livello 1: Corpo del concio ---
rect(xL, yB, W, H, { fill: C_FILL, stroke: C_BLACK, width: W_BODY });

// --- Livello 2: Asse longitudinale ---
line(xL, 0, xR, 0, { stroke: C_AXIS, width: W_THIN, dash: "dash-dotted" });

// --- Livello 3: Simboli facce "-" e "+" ---
const rSign = 0.25;
const ySign = 0.42;
const xSignOff = 0.38;

circle(xL + xSignOff, ySign, rSign, { fill: "white", stroke: C_BLACK, width: W_THIN });
circle(xR - xSignOff, ySign, rSign, { fill: "white", stroke: C_BLACK, width: W_THIN });
label("$-$", [xL + xSignOff, ySign], { anchor: "center", size: LABEL_SIZE, color: C_BLACK });
label("$+$", [xR - xSignOff, ySign], { anchor: "center", size: LABEL_SIZE, color: C_BLACK });

// --- Livello 4: Coordinata x ---
const yX = yB - 0.58;
const lenX = 1.15;
line(xL, yX - 0.16, xL, yX + 0.16, { stroke: C_BLACK, width: W_THIN });
arrow([xL, yX], [xL + lenX, yX], {
  stroke: C_BLACK,
  width: W_THIN,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});
label("$x$", [xL + lenX / 2, yX], { anchor: "above", dy: 0.12, size: LABEL_SIZE, color: C_BLACK });

// --- Livello 5: Caratteristiche di sollecitazione (faccia sinistra "-") ---
arrow([xFL, 0], [xFL - lenN, 0], {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});
arrow([xFL, 0], [xFL, lenT], {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});
arcArrow(cxML, 0, rM, 305, 55, {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});

// --- Livello 5: Caratteristiche di sollecitazione (faccia destra "+") ---
arrow([xFR, 0], [xFR + lenN, 0], {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});
arrow([xFR, 0], [xFR, -lenT], {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});
arcArrow(cxMR, 0, rM, -125, 125, {
  stroke: C_FORCE,
  width: W_VEC,
  headSize: HEAD_SIZE,
  headAngle: HEAD_ANGLE
});

// --- Livello 6: Etichette delle sollecitazioni ---
label("$N$", [xFL - lenN + 0.10, 0], { anchor: "below", dy: -0.18, size: LABEL_SIZE, color: C_FORCE });
label("$T$", [xFL, lenT - 0.08], { anchor: "right", dx: 0.18, size: LABEL_SIZE, color: C_FORCE });
label("$M_f$", [cxML - 0.25, rM], { anchor: "above-left", dx: -0.05, dy: 0.12, size: LABEL_SIZE, color: C_FORCE });

label("$N$", [xFR + lenN - 0.10, 0], { anchor: "below", dy: -0.18, size: LABEL_SIZE, color: C_FORCE });
label("$T$", [xFR, -lenT + 0.28], { anchor: "right", dx: 0.18, size: LABEL_SIZE, color: C_FORCE });
label("$M_f$", [cxMR + 0.12, rM], { anchor: "above-right", dx: 0.05, dy: 0.12, size: LABEL_SIZE, color: C_FORCE });
```)
