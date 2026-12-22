// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const H = 2.5;
const L = 7.0;
const d1 = 0.70;
const d2 = 1.05;
const step = 0.25;

const A = [0, 0];
const B = [0, H];
const C = [L / 2, H];
const D = [L, H];
const E = [L, 0];

const COL_DIAG = "#2e6b3e";
const COL_FILL = "#d0e1f9";
const FS = 8.5;

const ST_FILL = { fill: COL_FILL, fillOpacity: 0.55, stroke: null };
const ST_OUTLINE = { fill: null, stroke: COL_DIAG, width: 0.75 };
const ST_ORD = { stroke: COL_DIAG, width: 0.42 };
const ST_FRAME = { stroke: "black", width: 1.4, cap: "butt", join: "miter" };
const ST_SIGN_CIRCLE = { fill: "white", stroke: COL_DIAG, width: 0.65 };

// --- Livello 1: riempimenti ---
rect(-d1, 0, d1, H, ST_FILL);
rect(0, H - d2, L, d2, ST_FILL);
rect(L - d1, 0, d1, H, ST_FILL);

// --- Livello 2: ordinate e contorni del diagramma ---
for (let y = step; y < H - 1e-6; y += step) {
  line(-d1, y, 0, y, ST_ORD);
  line(L - d1, y, L, y, ST_ORD);
}
for (let x = step; x < L - 1e-6; x += step) {
  line(x, H - d2, x, H, ST_ORD);
}

rect(-d1, 0, d1, H, ST_OUTLINE);
rect(0, H - d2, L, d2, ST_OUTLINE);
rect(L - d1, 0, d1, H, ST_OUTLINE);

// --- Livello 3: portale e cerniera ---
polyline([A, B, D, E], ST_FRAME);
circle(C, 0.075, { fill: "white", stroke: "black", width: 0.8 });

// --- Livello 4: segni ---
const rSign = 0.165;
const pPlus = [-d1 / 2, H / 2];
const pMinusBD = [L / 2, H - d2 / 2];
const pMinusDE = [L - d1 / 2, (H - d2) / 2];

circle(pPlus, rSign, ST_SIGN_CIRCLE);
circle(pMinusBD, rSign, ST_SIGN_CIRCLE);
circle(pMinusDE, rSign, ST_SIGN_CIRCLE);

label("$+$", pPlus, { anchor: "center", size: FS, color: COL_DIAG });
label("$-$", pMinusBD, { anchor: "center", size: FS, color: COL_DIAG });
label("$-$", pMinusDE, { anchor: "center", size: FS, color: COL_DIAG });

// --- Livello 5: etichette ---
label("$N$", [-d1, H], { anchor: "above-left", dx: -0.08, dy: 0.10, size: FS, color: COL_DIAG });

label("$A$", A, { anchor: "above-right", dx: 0.12, dy: 0.04, size: FS });
label("$B$", B, { anchor: "above", dx: 0.06, dy: 0.12, size: FS });
label("$C$", C, { anchor: "above", dy: 0.14, size: FS });
label("$D$", D, { anchor: "above", dx: 0.06, dy: 0.12, size: FS });
label("$E$", E, { anchor: "below-left", dx: -0.06, dy: -0.12, size: FS });

label('$166,7 "N"$', [-d1 / 2 - 0.05, 0], { anchor: "below", dy: -0.12, size: FS });
label('$-250 "N"$', [L / 2, H - d2], { anchor: "below", dy: -0.14, size: FS });
label('$-166,7 "N"$', [L, (H - d2) / 2], { anchor: "right", dx: 0.14, size: FS });
```)
