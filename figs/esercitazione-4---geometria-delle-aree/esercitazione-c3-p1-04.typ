// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const scale = 0.024;
const s = 10 * scale;
const H = 60 * scale;
const L = 120 * scale;

const xLeft = -2 * H + s;
const xWebL = -H;
const xWebR = -H + s;

const xS = xLeft - 0.44;
const xL = 0.48;
const dimExt = 0.12;
const dimGap = 0.05;
const dimHead = 0.11;
const extArrowLen = 0.34;
const lblSize = 8.5;

const ST_SEC = { fill: "#e6e6e6", stroke: "#000000", width: 1.2, join: "miter" };
const ST_AXIS = { stroke: "#000000", width: 0.9, headSize: 0.14 };
const ST_DIM = { stroke: "#000000", width: 0.55 };

// --- Sezione a Z ---
polygon([
  [0, 0],
  [0, s],
  [xWebR, s],
  [xWebR, L],
  [xLeft, L],
  [xLeft, L - s],
  [xWebL, L - s],
  [xWebL, 0]
], ST_SEC);

// --- Riferimento ausiliario z e y ---
const zTip = [xLeft - 0.65, 0];
const yTip = [0, L + 0.68];
arrow([0, 0], zTip, ST_AXIS);
arrow([0, 0], yTip, ST_AXIS);

// --- Quote H (ala superiore e ala inferiore) ---
dimension([xLeft, L], [xWebR, L], "$H$", {
  ...ST_DIM,
  offset: 0.48,
  extension: dimExt,
  gap: dimGap,
  headSize: 0.12,
  labelOpts: { size: lblSize }
});

dimension([xWebL, 0], [0, 0], "$H$", {
  ...ST_DIM,
  offset: -0.48,
  extension: dimExt,
  gap: dimGap,
  headSize: 0.12,
  labelOpts: { size: lblSize }
});

// --- Quota s (spessore ala superiore a sinistra) ---
line([xLeft - dimGap, L], [xS - dimExt, L], ST_DIM);
line([xLeft - dimGap, L - s], [xS - dimExt, L - s], ST_DIM);
line([xS, L - s], [xS, L], ST_DIM);
arrow([xS, L + extArrowLen], [xS, L], { ...ST_DIM, headSize: dimHead });
arrow([xS, L - s - extArrowLen], [xS, L - s], { ...ST_DIM, headSize: dimHead });

// --- Quota L (altezza totale a destra) ---
line([xWebR + dimGap, L], [xL + dimExt, L], ST_DIM);
line([dimGap, 0], [xL + dimExt, 0], ST_DIM);
arrow([xL, 0], [xL, L], { ...ST_DIM, head: "both", headSize: 0.12 });

// --- Etichette ---
label("$y$", yTip, { anchor: "right", dx: 0.09, dy: -0.04, size: lblSize });
label("$z$", vadd(zTip, [0.06, 0]), { anchor: "below", dy: -0.09, size: lblSize });
label("$s$", [xS, L + 0.22], { anchor: "left", dx: -0.07, size: lblSize });
label("$L$", [xL, L / 2], { anchor: "right", dx: 0.10, size: lblSize });
```)
