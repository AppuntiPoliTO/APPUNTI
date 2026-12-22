// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 7.2;
const hWall = 0.75;
const wHatch = 0.25;
const hatchStep = 0.16;

const dySym = 0.34;
const rSym = 0.14;
const dCross = rSym * Math.SQRT1_2;

const COL_MAIN = "#000000";
const COL_COUPLE = "#8c3824";
const FS = 9;

const ST_MAIN = { stroke: COL_MAIN, width: 1.2, cap: "butt" };
const ST_THIN = { stroke: COL_MAIN, width: 0.6 };
const ST_COUPLE_CIRCLE = { fill: "white", stroke: COL_COUPLE, width: 0.9 };
const ST_COUPLE_LINE = { stroke: COL_COUPLE, width: 0.85, cap: "round" };

// --- Livello 1: incastro a parete sinistra e albero ---
for (let y = -hWall + hatchStep; y <= hWall + 1e-6; y += hatchStep) {
  line(0, y, -wHatch, y - wHatch, ST_THIN);
}
line(0, -hWall, 0, hWall, ST_MAIN);
line(0, 0, L, 0, ST_MAIN);

// --- Livello 2: coppie torcenti (punto sopra, croce sotto) ---
for (const x of [L / 2, L]) {
  circle(x, dySym, rSym, ST_COUPLE_CIRCLE);
  circle(x, dySym, 0.048, { fill: COL_COUPLE, stroke: null });

  circle(x, -dySym, rSym, ST_COUPLE_CIRCLE);
  line(x - dCross, -dySym - dCross, x + dCross, -dySym + dCross, ST_COUPLE_LINE);
  line(x - dCross, -dySym + dCross, x + dCross, -dySym - dCross, ST_COUPLE_LINE);
}

// --- Livello 3: quote ---
dimension([0, 0], [L / 2, 0], "$l/2$", {
  offset: 1.38,
  gap: 1.15,
  extension: 0.10,
  headSize: 0.14,
  stroke: COL_MAIN,
  width: 0.6,
  labelOpts: { size: FS }
});

dimension([0, 0], [L, 0], "$l$", {
  offset: -1.05,
  gap: 0.68,
  extension: 0.10,
  headSize: 0.14,
  stroke: COL_MAIN,
  width: 0.6,
  labelOpts: { size: FS }
});

// --- Livello 4: etichette ---
label("$A$", [0, 0], { anchor: "above-right", dx: 0.24, dy: 0.14, size: FS });
label("$2 M_t$", [L / 2, dySym + rSym], { anchor: "above", dy: 0.12, size: FS, color: COL_COUPLE });
label("$M_t$", [L, dySym + rSym], { anchor: "above", dy: 0.12, size: FS, color: COL_COUPLE });
```)
