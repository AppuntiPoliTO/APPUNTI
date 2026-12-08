// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 2.15;
const H = 2.25;
const k = 1.65 / 7000;

const COL_INK = "#000000";
const COL_DIAG = "#2e6b3e";
const COL_FILL = "#d0e1f9";
const COL_AUX = "#666666";

const ST_FILL = { fill: COL_FILL, fillOpacity: 0.48, stroke: null };
const ST_DIAG = { stroke: COL_DIAG, width: 1.0, join: "round" };
const ST_AUX = { stroke: COL_AUX, width: 0.55, dash: "dashed" };

// --- Campioni delle curve paraboliche ---
const ptsBC = linspace(0, 2, 40).map((xi) => {
  const x = L + (xi / 2) * L;
  const M = -7000 + 4500 * xi - 500 * xi * xi;
  return [x, H - M * k];
});

const ptsCD = linspace(0, 4, 60).map((xi) => {
  const x = 2 * L + (xi / 2) * L;
  const M = 2500 * xi - 500 * xi * xi;
  return [x, H - M * k];
});

const ptsDE = linspace(0, 2, 40).map((s) => {
  const y = (s / 2) * H;
  const M = 500 * s * s;
  return [4 * L - M * k, y];
});

const xZeroFB = (4 / 11) * L;
const xMaxCD = 3.25 * L;
const yMaxCD = H - 3125 * k;

// --- Livello 1: riempimenti diagramma Mf ---
polygon([[0, 0], [4000 * k, H], [0, H]], ST_FILL);
polygon([[0, H], [0, H - 4000 * k], [xZeroFB, H]], ST_FILL);
polygon([[xZeroFB, H], [L, H + 7000 * k], [L, H]], ST_FILL);
polygon([[L, H], ...ptsBC, [2 * L, H]], ST_FILL);
polygon([[2 * L, H], ...ptsCD, [4 * L, H]], ST_FILL);
polygon([[4 * L, 0], ...ptsDE, [4 * L, H]], ST_FILL);

// --- Livello 2: contorni diagramma Mf ---
line(0, 0, 4000 * k, H, ST_DIAG);
line(0, H - 4000 * k, L, H + 7000 * k, ST_DIAG);
polyline(ptsBC, ST_DIAG);
polyline(ptsCD, ST_DIAG);
polyline(ptsDE, ST_DIAG);

// Linee ausiliarie di riferimento (valori notevoli e massimo su CD)
line(xMaxCD, H, xMaxCD, yMaxCD, ST_AUX);
line(L, H, L, H + 7000 * k, ST_AUX);

// --- Livello 3: portale A-F-B-C-D-E e punti notevoli ---
polyline([
  [0, 0],
  [0, H],
  [4 * L, H],
  [4 * L, 0]
], { stroke: COL_INK, width: 1.3, join: "miter" });

circle(2 * L, H, 0.08, { stroke: COL_INK, width: 0.9, fill: "white" });
circle(xMaxCD, yMaxCD, 0.05, { fill: COL_DIAG, stroke: "white", width: 0.5 });
circle(4000 * k, H, 0.045, { fill: COL_DIAG, stroke: "white", width: 0.4 });
circle(0, H - 4000 * k, 0.045, { fill: COL_DIAG, stroke: "white", width: 0.4 });
circle(4 * L - 2000 * k, H, 0.045, { fill: COL_DIAG, stroke: "white", width: 0.4 });
circle(4 * L, H - 2000 * k, 0.045, { fill: COL_DIAG, stroke: "white", width: 0.4 });

// --- Livello 4: segni cerchiati e simbolo Mf ---
// --- Livello 4: segni cerchiati e simbolo Mf ---
function signBadge(x, y, sign, r, sz = 8) {
  circle(x, y, r, { stroke: COL_DIAG, width: 0.55, fill: "white" });
  label(sign, [x, y], { anchor: "center", size: sz, color: COL_DIAG });
}

signBadge(0.24, H * 0.44, "$+$", 0.125);
signBadge(0.26, H - 0.30, "$+$", 0.115);
signBadge(L + 0.16, H + 0.72, "$-$", 0.13);
signBadge(2.90 * L, H - 0.34, "$+$", 0.13);
signBadge(4 * L - 0.22, H - 0.26, "$+$", 0.10, 7);

circle(2 * L, 0.62, 0.38, { stroke: COL_INK, width: 0.75, fill: "white" });
label("$M_f$", [2 * L, 0.62], { anchor: "center", size: 9.5, color: COL_INK });

// --- Livello 5: etichette nodi ---
label("$A$", [0, 0], { anchor: "left", dx: -0.18, size: 9, color: COL_INK });
// --- Livello 5: etichette nodi ---
label("$A$", [0, 0], { anchor: "left", dx: -0.18, size: 9, color: COL_INK });
label("$F$", [0, H], { anchor: "above-left", dx: -0.14, dy: 0.14, size: 9, color: COL_INK });
label("$B$", [L, H], { anchor: "below-right", dx: 0.10, dy: -0.18, size: 9, color: COL_INK });
label("$C$", [2 * L, H], { anchor: "below-left", dx: -0.12, dy: -0.18, size: 9, color: COL_INK });
label("$D$", [4 * L, H], { anchor: "above-right", dx: 0.16, dy: 0.14, size: 9, color: COL_INK });
label("$E$", [4 * L, 0], { anchor: "right", dx: 0.18, size: 9, color: COL_INK });

// --- Livello 6: valori notevoli (posizionati sui rispettivi vertici senza sovrapposizioni) ---
label('$4000 "N m"$', [0, H - 4000 * k], { anchor: "left", dx: -0.18, size: 8.5, color: COL_DIAG });
label('$4000 "N m"$', [4000 * k, H - 0.34], { anchor: "right", dx: 0.04, size: 8.5, color: COL_DIAG });
label('$-7000 "N m"$', [L, H + 7000 * k], { anchor: "above", dy: 0.16, size: 8.5, color: COL_DIAG });
label('$0$', [2 * L + 0.12, H], { anchor: "above-right", dx: 0.08, dy: 0.14, size: 8.5, color: COL_DIAG });
label('$3125 "N m"$', [xMaxCD, yMaxCD], { anchor: "below", dy: -0.18, size: 8.5, color: COL_DIAG });
label('$2000 "N m"$', [4 * L - 2000 * k, H], { anchor: "above-left", dx: -0.04, dy: 0.16, size: 8.5, color: COL_DIAG });
label('$2000 "N m"$', [4 * L, H - 2000 * k], { anchor: "right", dx: 0.18, size: 8.5, color: COL_DIAG });
```)
