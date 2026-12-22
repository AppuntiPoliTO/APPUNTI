// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri di layout ---
const xE = 3.70;
const yE = 1.85;
const Lstub = 1.80;
const Hstub = 1.45;

const xLeft = xE - Lstub;
const xRight = xE + Lstub;
const yTop = yE + Hstub;

// --- Palette e stili ---
const COL_STRUCT = "#000000";
const COL_FORCE = "#2e6b3e";
const COL_MOM = "#1f4e8c";
const FONT_SIZE = 8.5;

// --- Monconi del nodo a T ---
line(xLeft, yE, xRight, yE, { stroke: COL_STRUCT, width: 1.4, cap: "butt" });
line(xE, yE, xE, yTop, { stroke: COL_STRUCT, width: 1.4, cap: "butt" });
circle(xE, yE, 0.065, { fill: COL_STRUCT, stroke: null });

// --- Azioni interne trasmesse al nodo (N, T in verde) ---
arrow([xLeft - 1.15, yE], [xLeft - 0.10, yE], {
  stroke: COL_FORCE, width: 1.0, headSize: 0.15, headAngle: 24
});
arrow([xLeft, yE - 0.06], [xLeft, yE - 1.05], {
  stroke: COL_FORCE, width: 1.0, headSize: 0.15, headAngle: 24
});
arrow([xE, yTop + 0.06], [xE - 1.15, yTop + 0.06], {
  stroke: COL_FORCE, width: 1.0, headSize: 0.15, headAngle: 24
});
arrow([xRight + 0.06, yE], [xRight + 0.06, yE + 1.05], {
  stroke: COL_FORCE, width: 1.0, headSize: 0.15, headAngle: 24
});

// --- Momenti flettenti trasmessi al nodo (blu) ---
arcArrow(xLeft + 0.25, yE, 0.48, 155, 85, {
  stroke: COL_MOM, width: 0.95, headSize: 0.14, headAngle: 24
});
arcArrow(xE, yTop - 0.25, 0.48, -35, 45, {
  stroke: COL_MOM, width: 0.95, headSize: 0.14, headAngle: 24
});
arcArrow(xRight - 0.25, yE, 0.48, -100, -25, {
  stroke: COL_MOM, width: 0.95, headSize: 0.14, headAngle: 24
});

// --- Etichette ---
label("$E$", xE, yE, { anchor: "below", dy: -0.14, size: FONT_SIZE, color: COL_STRUCT });

label('$N = 120 "N"$', xLeft - 0.65, yE - 0.12, { anchor: "below", size: FONT_SIZE, color: COL_FORCE });
label('$T = 11,67 "N"$', xLeft + 0.10, yE - 0.60, { anchor: "right", size: FONT_SIZE, color: COL_FORCE });
label('$T = 120 "N"$', xE - 0.60, yTop + 0.16, { anchor: "above", size: FONT_SIZE, color: COL_FORCE });
label('$T = 11,67 "N"$', xRight + 0.16, yE + 0.52, { anchor: "right", size: FONT_SIZE, color: COL_FORCE });

label('$22,67 "Nm"$', xLeft + 0.05, yE + 0.56, { anchor: "above", size: FONT_SIZE, color: COL_MOM });
label('$18 "Nm"$', xE + 0.54, yTop - 0.22, { anchor: "right", size: FONT_SIZE, color: COL_MOM });
label('$4,67 "Nm"$', xRight - 0.05, yE - 0.56, { anchor: "below", size: FONT_SIZE, color: COL_MOM });
```)
