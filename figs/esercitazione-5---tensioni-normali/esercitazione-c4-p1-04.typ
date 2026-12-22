// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_STRUCT = "#000000";
const COL_FORCE = "#8c3824";
const COL_SEC_FILL = "#e6e6e6";

const b = 1.5;
const h = 1.7;
const xLeft = -b / 2;
const xRight = b / 2;
const yTop = h / 2;
const yBot = -h / 2;

const ST_MAIN = { stroke: COL_STRUCT, width: 1.0 };
const ST_AXIS = { stroke: COL_STRUCT, width: 0.65, headSize: 0.14, headAngle: 24 };
const ST_FORCE = { stroke: COL_FORCE, width: 1.1, headSize: 0.17, headAngle: 24 };
const ST_DIM = { stroke: COL_STRUCT, width: 0.48, headSize: 0.12 };

// --- Sezione trasversale ---
rect(xLeft, yBot, b, h, { fill: COL_SEC_FILL, ...ST_MAIN });

// --- Terna baricentrica ---
const yAxisTop = yTop + 0.65;
const zAxisTip = xLeft - 1.25;
arrow([0, yBot - 0.22], [0, yAxisTop], ST_AXIS);
arrow([xRight + 0.25, 0], [zAxisTip, 0], ST_AXIS);

// Simbolo x e N uscenti al baricentro
circle([0, 0], 0.13, { fill: "white", stroke: COL_STRUCT, width: 0.8 });
circle([0, 0], 0.048, { fill: COL_FORCE, stroke: null });

// --- Vettori momento a doppia freccia ---
const myY0 = yAxisTop + 0.22;
const myY1 = myY0 + 1.05;
arrow([0, myY0], [0, myY1], ST_FORCE);
arrow([0, myY1 - 0.34], [0, myY1 - 0.17], ST_FORCE);

const mzX0 = zAxisTip - 0.80;
const mzX1 = mzX0 - 1.65;
arrow([mzX0, 0], [mzX1, 0], ST_FORCE);
arrow([mzX1 + 0.34, 0], [mzX1 + 0.17, 0], ST_FORCE);

// --- Quote ---
dimension([xLeft, yBot], [xRight, yBot], "$b$", {
  offset: -0.46,
  extension: 0.10,
  gap: 0.05,
  labelOpts: { size: 8.5 },
  ...ST_DIM
});
dimension([xRight, yBot], [xRight, yTop], "$h$", {
  offset: -0.58,
  extension: 0.10,
  gap: 0.05,
  labelOpts: { size: 8.5 },
  ...ST_DIM
});

// --- Etichette ---
label("$A$", [xLeft, yTop], { anchor: "above-left", dx: -0.08, dy: 0.08, size: 8.5 });
label("$B$", [xRight, yTop], { anchor: "above-right", dx: 0.08, dy: 0.08, size: 8.5 });
label("$C$", [xRight, yBot], { anchor: "below-right", dx: 0.08, dy: -0.08, size: 8.5 });
label("$D$", [xLeft, yBot], { anchor: "below-left", dx: -0.08, dy: -0.08, size: 8.5 });

label("$y$", [0, yAxisTop], { anchor: "right", dx: 0.12, size: 8.5 });
label("$z$", [zAxisTip, 0], { anchor: "below", dx: 0.12, dy: -0.10, size: 8.5 });
label("$x$", [0, 0], { anchor: "above-right", dx: 0.14, dy: 0.11, size: 8.5 });
label("$N$", [0, 0], { anchor: "below-right", dx: 0.14, dy: -0.11, size: 8.5, color: COL_FORCE });

label("$M_y$", mid([0, myY0], [0, myY1]), { anchor: "right", dx: 0.14, dy: 0.10, size: 9, color: COL_FORCE });
label("$M_z$", mid([mzX0, 0], [mzX1, 0]), { anchor: "above", dy: 0.12, size: 9, color: COL_FORCE });
```)
