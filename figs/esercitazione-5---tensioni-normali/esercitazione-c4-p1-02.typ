// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_STRUCT = "#000000";
const COL_FORCE = "#8c3824";
const COL_SEC_FILL = "#e6e6e6";

const L = 3.4;
const h = 1.56;
const b = 1.05;
const yTop = h / 2;
const yBot = -h / 2;

const wallExt = 0.28;
const wallY0 = yBot - wallExt;
const wallY1 = yTop + wallExt;

const cx = 5.5;
const xLeft = cx - b / 2;
const xRight = cx + b / 2;

const ST_MAIN = { stroke: COL_STRUCT, width: 1.0 };
const ST_WALL = { stroke: COL_STRUCT, width: 1.25, cap: "square" };
const ST_HATCH = { stroke: COL_STRUCT, width: 0.45 };
const ST_AXIS = { stroke: COL_STRUCT, width: 0.65, headSize: 0.14, headAngle: 24 };
const ST_FORCE = { stroke: COL_FORCE, width: 1.1, headSize: 0.17, headAngle: 24 };
const ST_DIM = { stroke: COL_STRUCT, width: 0.48, headSize: 0.12 };

function outOfPlaneAxis(p) {
  circle(p, 0.115, { fill: "white", stroke: COL_STRUCT, width: 0.75 });
  circle(p, 0.042, { fill: COL_STRUCT, stroke: null });
}

// --- Vista laterale (sinistra) ---
rect(0, yBot, L, h, { fill: "white", ...ST_MAIN });

for (let y = wallY0 + 0.14; y <= wallY1 + 0.01; y += 0.20) {
  line([0, y], [-0.20, y - 0.20], ST_HATCH);
}
line([0, wallY0], [0, wallY1], ST_WALL);

// Terna baricentrica vista laterale
arrow([0, 0], [0.95, 0], ST_AXIS);
arrow([0, 0], [0, yTop + 0.60], ST_AXIS);
outOfPlaneAxis([0, 0]);

// Coppia oraria all'estremita destra
const arcCx = L - 0.45;
const arcR = 0.96;
arcArrow(arcCx, 0, arcR, 52, -52, ST_FORCE);

// --- Sezione trasversale (destra) ---
rect(xLeft, yBot, b, h, { fill: COL_SEC_FILL, ...ST_MAIN });

// Terna baricentrica sezione
arrow([cx, yBot - 0.22], [cx, yTop + 0.60], ST_AXIS);
arrow([xRight + 0.22, 0], [xLeft - 0.55, 0], ST_AXIS);
outOfPlaneAxis([cx, 0]);

// Quote sezione
dimension([xLeft, yBot], [xRight, yBot], "$b$", {
  offset: -0.46,
  extension: 0.10,
  gap: 0.05,
  labelOpts: { size: 8.5 },
  ...ST_DIM
});
dimension([xRight, yBot], [xRight, yTop], "$h$", {
  offset: -0.45,
  extension: 0.10,
  gap: 0.05,
  labelOpts: { size: 8.5 },
  ...ST_DIM
});

// Vettore momento a doppia freccia lungo -z
const mX0 = xRight + 0.92;
const mX1 = mX0 + 1.20;
arrow([mX0, 0], [mX1, 0], ST_FORCE);
arrow([mX1 - 0.34, 0], [mX1 - 0.17, 0], ST_FORCE);

// --- Etichette ---
label("$x$", [0.95, 0], { anchor: "above", dy: 0.10, size: 8.5 });
label("$y$", [0, yTop + 0.60], { anchor: "right", dx: 0.12, size: 8.5 });
label("$z$", [0, 0], { anchor: "below-right", dx: 0.14, dy: -0.12, size: 8.5 });
label("$M_z$", polar(arcR, 52, [arcCx, 0]), { anchor: "above", dx: 0.05, dy: 0.10, size: 9, color: COL_FORCE });

label("$B$", [xLeft, yTop], { anchor: "above-left", dx: -0.08, dy: 0.08, size: 8.5 });
label("$A$", [xRight, yTop], { anchor: "above-right", dx: 0.08, dy: 0.08, size: 8.5 });
label("$C$", [xLeft, yBot], { anchor: "below-left", dx: -0.08, dy: -0.08, size: 8.5 });
label("$D$", [xRight, yBot], { anchor: "below-right", dx: 0.08, dy: -0.08, size: 8.5 });

label("$y$", [cx, yTop + 0.60], { anchor: "right", dx: 0.12, size: 8.5 });
label("$z$", [xLeft - 0.55, 0], { anchor: "above", dx: 0.06, dy: 0.10, size: 8.5 });
label("$x$", [cx, 0], { anchor: "above-right", dx: 0.13, dy: 0.10, size: 8.5 });
label("$M_z$", mid([mX0, 0], [mX1, 0]), { anchor: "above", dy: 0.12, size: 9, color: COL_FORCE });
```)
