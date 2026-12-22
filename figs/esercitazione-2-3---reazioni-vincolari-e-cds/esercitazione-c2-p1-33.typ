// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const H = 2.2;
const L = 5.8;
const d500 = 0.60;
const d1000 = 1.20;
const nXHalf = 12;
const nY = 10;
const stepX = (L / 2) / nXHalf;
const stepY = H / nY;

const A = [0, 0];
const B = [0, H];
const C = [L / 2, H];
const D = [L, H];
const E = [L, 0];

const COL_DIAG = "#1f4e8c";
const COL_FILL = "#d0e1f9";
const FS = 8.5;

const ST_FILL = { fill: COL_FILL, fillOpacity: 0.60, stroke: null };
const ST_OUTLINE = { fill: null, stroke: COL_DIAG, width: 0.75, join: "miter" };
const ST_ORD = { stroke: COL_DIAG, width: 0.42 };
const ST_FRAME = { stroke: "black", width: 1.4, cap: "butt", join: "miter" };
const ST_SIGN_CIRCLE = { fill: "white", stroke: COL_DIAG, width: 0.65 };

// --- Livello 1: riempimenti ---
polygon([[0, 0], [0, H], [-d500, H]], ST_FILL);
polygon([[0, H], [L / 2, H], [L / 2, H + d1000], [0, H + d500]], ST_FILL);
polygon([[L / 2, H], [L, H], [L, H + d500]], ST_FILL);
polygon([[L, 0], [L, H], [L + d500, H]], ST_FILL);

// --- Livello 2: ordinate e contorni del diagramma ---
for (let i = 1; i < nY; i++) {
  const y = i * stepY;
  const w = d500 * (y / H);
  line(0, y, -w, y, ST_ORD);
  line(L, y, L + w, y, ST_ORD);
}

for (let i = 1; i < nXHalf; i++) {
  const xBC = i * stepX;
  const hBC = lerp(d500, d1000, i / nXHalf);
  line(xBC, H, xBC, H + hBC, ST_ORD);

  const xCD = L / 2 + i * stepX;
  const hCD = d500 * (i / nXHalf);
  line(xCD, H, xCD, H + hCD, ST_ORD);
}

polygon([[0, 0], [0, H], [-d500, H]], ST_OUTLINE);
polygon([[0, H], [L / 2, H], [L / 2, H + d1000], [0, H + d500]], ST_OUTLINE);
polygon([[L / 2, H], [L, H], [L, H + d500]], ST_OUTLINE);
polygon([[L, 0], [L, H], [L + d500, H]], ST_OUTLINE);

// --- Livello 3: portale e cerniera ---
polyline([A, B, D, E], ST_FRAME);
circle(C, 0.075, { fill: "white", stroke: "black", width: 0.8 });

// --- Livello 4: segni ---
const rSign = 0.14;
const pSignAB = [-0.24, 0.82 * H];
const pSignBC = [L / 4, H + 0.5 * ((d500 + d1000) / 2)];
const pSignCD = [L - 0.46, H + 0.245];
const pSignDE = [L + 0.24, 0.82 * H];

circle(pSignAB, rSign, ST_SIGN_CIRCLE);
circle(pSignBC, rSign, ST_SIGN_CIRCLE);
circle(pSignCD, rSign, ST_SIGN_CIRCLE);
circle(pSignDE, rSign, ST_SIGN_CIRCLE);

label("$-$", pSignAB, { anchor: "center", size: FS, color: COL_DIAG });
label("$-$", pSignBC, { anchor: "center", size: FS, color: COL_DIAG });
label("$-$", pSignCD, { anchor: "center", size: FS, color: COL_DIAG });
label("$-$", pSignDE, { anchor: "center", size: FS, color: COL_DIAG });

// --- Livello 5: etichette ---
label("$M_f$", [-d500, H + d1000], { anchor: "center", size: FS, color: COL_DIAG });

label("$A$", A, { anchor: "above-right", dx: 0.12, dy: 0.04, size: FS });
label("$B$", B, { anchor: "below-right", dx: 0.12, dy: -0.10, size: FS });
label("$C$", C, { anchor: "above-right", dx: 0.08, dy: 0.14, size: FS });
label("$D$", D, { anchor: "below-left", dx: -0.12, dy: -0.10, size: FS });
label("$E$", E, { anchor: "above-left", dx: -0.12, dy: 0.04, size: FS });

label('$0 "Nm"$', A, { anchor: "left", dx: -0.14, dy: -0.04, size: FS });
label('$-500 "Nm"$', [-d500, 0.82 * H], { anchor: "left", dx: -0.14, size: FS });
label('$-500 "Nm"$', [0, H + d500], { anchor: "left", dx: -0.14, size: FS });
label('$-1000 "Nm"$', [L / 2, H + d1000], { anchor: "right", dx: 0.14, dy: -0.04, size: FS });
label('$0 "Nm"$', C, { anchor: "below", dy: -0.14, size: FS });
label('$-500 "Nm"$', [L, H + d500], { anchor: "right", dx: 0.14, size: FS });
label('$-500 "Nm"$', [L + d500, 0.82 * H], { anchor: "right", dx: 0.14, size: FS });
label('$0 "Nm"$', E, { anchor: "right", dx: 0.14, dy: -0.04, size: FS });
```)
