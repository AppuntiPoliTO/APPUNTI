// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const s = 0.52 / 100;
const a = 100 * s;
const b = 400 * s;
const c = 120 * s;
const h = 500 * s;

const xSym = -b / 2;
const xStemL = xSym - c / 2;
const xStemR = xSym + c / 2;

const xA = 0.44;
const xH = 0.98;
const yC = h + 0.46;
const dimExt = 0.12;
const dimGap = 0.05;
const dimHead = 0.11;
const extArrowLen = 0.34;
const lblSize = 8.5;

const ST_SEC = { fill: "#e6e6e6", stroke: "#000000", width: 1.2, join: "miter" };
const ST_AXIS = { stroke: "#000000", width: 0.9, headSize: 0.15 };
const ST_SYM = { stroke: "#666666", width: 0.55, dash: "dash-dotted" };
const ST_DIM = { stroke: "#000000", width: 0.55 };

// --- Sezione a T rovesciata ---
polygon([
  [0, 0],
  [0, a],
  [xStemR, a],
  [xStemR, h],
  [xStemL, h],
  [xStemL, a],
  [-b, a],
  [-b, 0]
], ST_SEC);

// --- Asse di simmetria verticale ---
line([xSym, -0.22], [xSym, h + 0.22], ST_SYM);

// --- Riferimento ausiliario z e y ---
const zTip = [-b - 0.90, 0];
const yTip = [0, h + 0.72];
arrow([0, 0], zTip, ST_AXIS);
arrow([0, 0], yTip, ST_AXIS);

// --- Quota b (inferiore) ---
dimension([-b, 0], [0, 0], "$b$", {
  ...ST_DIM,
  offset: -0.58,
  extension: dimExt,
  gap: dimGap,
  headSize: 0.12,
  labelOpts: { size: lblSize }
});

// --- Quote a e h (destra, linea di estensione inferiore condivisa) ---
line([dimGap, 0], [xH + dimExt, 0], ST_DIM);
line([dimGap, a], [xA + dimExt, a], ST_DIM);
line([xStemR + dimGap, h], [xH + dimExt, h], ST_DIM);

line([xA, 0], [xA, a], ST_DIM);
arrow([xA, a + extArrowLen], [xA, a], { ...ST_DIM, headSize: dimHead });
arrow([xA, -extArrowLen], [xA, 0], { ...ST_DIM, headSize: dimHead });

arrow([xH, 0], [xH, h], { ...ST_DIM, head: "both", headSize: 0.12 });

// --- Quota c (superiore) ---
line([xStemL, h + dimGap], [xStemL, yC + dimExt], ST_DIM);
line([xStemR, h + dimGap], [xStemR, yC + dimExt], ST_DIM);
line([xStemL, yC], [xStemR, yC], ST_DIM);
arrow([xStemL - extArrowLen, yC], [xStemL, yC], { ...ST_DIM, headSize: dimHead });
arrow([xStemR + extArrowLen, yC], [xStemR, yC], { ...ST_DIM, headSize: dimHead });

// --- Etichette ---
label("$y$", yTip, { anchor: "right", dx: 0.09, dy: -0.05, size: lblSize });
label("$z$", vadd(zTip, [0.06, 0]), { anchor: "below", dy: -0.09, size: lblSize });
label("$a$", [xA, a + 0.22], { anchor: "right", dx: 0.07, size: lblSize });
label("$h$", [xH, h / 2], { anchor: "right", dx: 0.10, size: lblSize });
label("$c$", [xStemL - extArrowLen, yC], { anchor: "above-left", dx: -0.02, dy: 0.04, size: lblSize });

const xText = -3.10;
const yTextTop = h - 0.12;
const lineStep = 0.39;
label('$a = 100 " mm"$', [xText, yTextTop], { anchor: "right", size: lblSize });
label('$b = 400 " mm"$', [xText, yTextTop - lineStep], { anchor: "right", size: lblSize });
label('$c = 120 " mm"$', [xText, yTextTop - 2 * lineStep], { anchor: "right", size: lblSize });
label('$h = 500 " mm"$', [xText, yTextTop - 3 * lineStep], { anchor: "right", size: lblSize });
```)
