// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const s = 0.52 / 100;
const a = 100 * s;
const b = 400 * s;
const c = 150 * s;
const h = 500 * s;

const dimOff = 0.6;
const dimExt = 0.12;
const dimGap = 0.05;
const dimHead = 0.12;
const extArrowLen = 0.34;
const yExt = 0.90;
const zExt = 1.25;
const lblSize = 8.5;

const ST_SEC = { fill: "#e6e6e6", stroke: "#000000", width: 1.2, join: "miter" };
const ST_AXIS = { stroke: "#000000", width: 0.9, headSize: 0.15 };
const ST_DIM = { stroke: "#000000", width: 0.55 };

// --- Sezione a L (origine nello spigolo inferiore destro) ---
polygon([
  [0, 0],
  [0, h],
  [-c, h],
  [-c, a],
  [-b, a],
  [-b, 0]
], ST_SEC);

// --- Riferimento ausiliario z e y ---
arrow([0, 0], [-b - zExt, 0], ST_AXIS);
arrow([0, 0], [0, h + yExt], ST_AXIS);

// --- Quote esterne ---
dimension([-b, 0], [0, 0], "$b$", {
  ...ST_DIM,
  offset: -dimOff,
  extension: dimExt,
  gap: dimGap,
  headSize: dimHead,
  labelOpts: { size: lblSize }
});

dimension([0, 0], [0, h], "$h$", {
  ...ST_DIM,
  offset: -dimOff,
  extension: dimExt,
  gap: dimGap,
  headSize: dimHead,
  labelOpts: { size: lblSize }
});

// --- Quota a ---
line([-b - dimGap, a], [-b - dimOff - dimExt, a], ST_DIM);
line([-b - dimOff, 0], [-b - dimOff, a], ST_DIM);
arrow([-b - dimOff, a + extArrowLen], [-b - dimOff, a], { ...ST_DIM, headSize: dimHead });
arrow([-b - dimOff, -extArrowLen], [-b - dimOff, 0], { ...ST_DIM, headSize: dimHead });

// --- Quota c ---
line([-c, h + dimGap], [-c, h + dimOff + dimExt], ST_DIM);
line([-c, h + dimOff], [0, h + dimOff], ST_DIM);
arrow([-c - extArrowLen, h + dimOff], [-c, h + dimOff], { ...ST_DIM, headSize: dimHead });
arrow([extArrowLen, h + dimOff], [0, h + dimOff], { ...ST_DIM, headSize: dimHead });

// --- Etichette ---
label("$y$", [0, h + yExt], { anchor: "right", dx: 0.10, dy: -0.05, size: lblSize });
label("$z$", [-b - zExt + 0.08, 0], { anchor: "below", dy: -0.10, size: lblSize });
label("$a$", [-b - dimOff, a + 0.24], { anchor: "left", dx: -0.07, size: lblSize });
label("$c$", [-c - extArrowLen, h + dimOff], { anchor: "above-left", dx: -0.04, dy: 0.04, size: lblSize });

const xText = -b - 0.50;
const yTextTop = h - 0.22;
const lineStep = 0.40;
label('$a = 100 " mm"$', [xText, yTextTop], { anchor: "right", size: lblSize });
label('$b = 400 " mm"$', [xText, yTextTop - lineStep], { anchor: "right", size: lblSize });
label('$c = 150 " mm"$', [xText, yTextTop - 2 * lineStep], { anchor: "right", size: lblSize });
label('$h = 500 " mm"$', [xText, yTextTop - 3 * lineStep], { anchor: "right", size: lblSize });
```)
