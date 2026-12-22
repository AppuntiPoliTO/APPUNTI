// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const s = 0.46 / 100;
const a = 100 * s;
const b = 400 * s;
const c = 100 * s;
const h = 400 * s;
const H = h + 2 * a;

const xSym = -b / 2;
const ySym = H / 2;
const xHoleL = xSym - c / 2;
const xHoleR = xSym + c / 2;
const yHoleB = a;
const yHoleT = a + h;

const xR = 0.58;
const yC = H + 0.44;
const dimExt = 0.12;
const dimGap = 0.05;
const dimHead = 0.11;
const extArrowLen = 0.34;
const lblSize = 8.5;

const ST_SEC = { fill: "#e6e6e6", stroke: "#000000", width: 1.2, join: "miter" };
const ST_HOLE = { fill: "white", stroke: "#000000", width: 1.2, join: "miter" };
const ST_AXIS = { stroke: "#000000", width: 0.9, headSize: 0.15 };
const ST_SYM = { stroke: "#666666", width: 0.55, dash: "dash-dotted" };
const ST_DIM = { stroke: "#000000", width: 0.55 };

// --- Sezione rettangolare con foro centrale ---
rect(-b, 0, b, H, ST_SEC);
rect(xHoleL, yHoleB, c, h, ST_HOLE);

// --- Assi di simmetria ---
line([xSym, -0.22], [xSym, H + 0.22], ST_SYM);
line([-b - 0.22, ySym], [0.22, ySym], ST_SYM);

// --- Riferimento ausiliario z e y ---
const zTip = [-b - 0.90, 0];
const yTip = [0, H + 0.65];
arrow([0, 0], zTip, ST_AXIS);
arrow([0, 0], yTip, ST_AXIS);

// --- Quota b (inferiore) ---
dimension([-b, 0], [0, 0], "$b$", {
  ...ST_DIM,
  offset: -0.56,
  extension: dimExt,
  gap: dimGap,
  headSize: 0.12,
  labelOpts: { size: lblSize }
});

// --- Quote a, h, a (destra) ---
line([dimGap, 0], [xR + dimExt, 0], ST_DIM);
line([xHoleR + dimGap, yHoleB], [xR + dimExt, yHoleB], ST_DIM);
line([xHoleR + dimGap, yHoleT], [xR + dimExt, yHoleT], ST_DIM);
line([dimGap, H], [xR + dimExt, H], ST_DIM);

arrow([xR, 0], [xR, yHoleB], { ...ST_DIM, head: "both", headSize: 0.10 });
arrow([xR, yHoleB], [xR, yHoleT], { ...ST_DIM, head: "both", headSize: 0.12 });
arrow([xR, yHoleT], [xR, H], { ...ST_DIM, head: "both", headSize: 0.10 });

// --- Quota c (superiore) ---
line([xHoleL, yHoleT + dimGap], [xHoleL, yC + dimExt], ST_DIM);
line([xHoleR, yHoleT + dimGap], [xHoleR, yC + dimExt], ST_DIM);
line([xHoleL, yC], [xHoleR, yC], ST_DIM);
arrow([xHoleL - extArrowLen, yC], [xHoleL, yC], { ...ST_DIM, headSize: dimHead });
arrow([xHoleR + extArrowLen, yC], [xHoleR, yC], { ...ST_DIM, headSize: dimHead });

// --- Etichette ---
label("$y$", yTip, { anchor: "right", dx: 0.09, dy: -0.04, size: lblSize });
label("$z$", vadd(zTip, [0.06, 0]), { anchor: "below", dy: -0.09, size: lblSize });

label("$a$", [xR, a / 2], { anchor: "right", dx: 0.10, size: lblSize });
label("$h$", [xR, ySym], { anchor: "right", dx: 0.10, size: lblSize });
label("$a$", [xR, yHoleT + a / 2], { anchor: "right", dx: 0.10, size: lblSize });
label("$c$", [xHoleL - extArrowLen, yC], { anchor: "above-left", dx: -0.02, dy: 0.04, size: lblSize });

const xText = -b - 1.98;
const lineStep = 0.39;
label('$a = 100 " mm"$', [xText, ySym + 1.5 * lineStep], { anchor: "right", size: lblSize });
label('$b = 400 " mm"$', [xText, ySym + 0.5 * lineStep], { anchor: "right", size: lblSize });
label('$c = 100 " mm"$', [xText, ySym - 0.5 * lineStep], { anchor: "right", size: lblSize });
label('$h = 400 " mm"$', [xText, ySym - 1.5 * lineStep], { anchor: "right", size: lblSize });
```)
