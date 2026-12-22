// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const a = 5.0;
const b = 3.6;

const COL_BLACK = "#000000";
const COL_FORCE = "#8c3824";
const FONT_SIZE = 9;

const ST_STRUCT = { width: 1.2, stroke: COL_BLACK, cap: "butt", join: "miter" };
const ST_DIM = { width: 0.6, stroke: COL_BLACK, headSize: 0.14 };
const ST_FORCE = { width: 1.0, stroke: COL_FORCE, headSize: 0.18 };
const ST_SUPP = { width: 0.85, stroke: COL_BLACK, fill: "white", join: "round" };

const f1YTop = 1.12;
const f2XStart = -1.25;

// --- Quote ---
dimension([0, 0], [0, b], "$b$", {
  ...ST_DIM,
  offset: 1.65,
  extension: 0.12,
  gap: 0.10,
  labelOpts: { size: FONT_SIZE }
});

dimension([0, 0], [0, b / 3], "$b/3$", {
  ...ST_DIM,
  offset: 0.75,
  extension: 0.08,
  gap: 0.10,
  labelOpts: { size: FONT_SIZE }
});

dimension([a, 0], [0, 0], "$a$", {
  ...ST_DIM,
  offset: 1.05,
  extension: 0.12,
  gap: 0.10,
  labelOpts: { size: FONT_SIZE }
});

dimension([a / 2, f1YTop], [a, f1YTop], "$a/2$", {
  ...ST_DIM,
  offset: 0.24,
  extension: 0.10,
  gap: 0.05,
  labelOpts: { size: FONT_SIZE }
});
line(a, 0.10, a, f1YTop + 0.05, { width: 0.6, stroke: COL_BLACK });

// --- Struttura ---
line(0, 0, 0, b, ST_STRUCT);
line(0, 0, a, 0, ST_STRUCT);

// --- Incastro superiore in A ---
const incW = 0.76;
const incH = 0.28;
const incX0 = -incW / 2;
const incX1 = incW / 2;
rect(incX0, b, incW, incH, { fill: "#eaeaea", stroke: null });
for (let s = -incH; s <= incW; s += 0.08) {
  const xa = clamp(incX0 + s, incX0, incX1);
  const ya = b + (xa - (incX0 + s));
  const xb = clamp(incX0 + s + incH, incX0, incX1);
  const yb = b + (xb - (incX0 + s));
  if (xb > xa) {
    line(xa, ya, xb, yb, { width: 0.38, stroke: "#444444" });
  }
}
line(incX0, b, incX1, b, { width: 1.35, stroke: COL_BLACK });

// --- Carrello in C ---
const rWheel = 0.085;
const yTriBot = -0.38;
polygon([[a, 0], [a - 0.21, yTriBot], [a + 0.21, yTriBot]], ST_SUPP);
circle(a - 0.11, yTriBot - rWheel, rWheel, ST_SUPP);
circle(a + 0.11, yTriBot - rWheel, rWheel, ST_SUPP);
line(a - 0.28, yTriBot - 2 * rWheel, a + 0.28, yTriBot - 2 * rWheel, { width: 0.85, stroke: COL_BLACK });

// --- Cerniere in B e C ---
circle(0, 0, 0.075, ST_SUPP);
circle(a, 0, 0.075, ST_SUPP);

// --- Forze applicate ---
arrow(f2XStart, b / 3, -0.04, b / 3, ST_FORCE);
arrow(a / 2, f1YTop, a / 2, 0.04, ST_FORCE);

// --- Etichette ---
label("$A$", 0, b, { anchor: "below-right", dx: 0.12, dy: -0.10, size: FONT_SIZE });
label("$B$", 0, 0, { anchor: "above-right", dx: 0.12, dy: 0.12, size: FONT_SIZE });
label("$C$", a, 0, { anchor: "above-left", dx: -0.10, dy: 0.12, size: FONT_SIZE });
label("$F_2$", -0.58, b / 3, { anchor: "above", dy: 0.12, size: FONT_SIZE, color: COL_FORCE });
label("$F_1$", a / 2, 0.58, { anchor: "left", dx: -0.12, size: FONT_SIZE, color: COL_FORCE });
```)
