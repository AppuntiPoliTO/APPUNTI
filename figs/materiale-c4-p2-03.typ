// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 1.60;
const H = 1.75;
const k = 1.45 / 7000;

const COL_INK = "#000000";
const COL_DIAG = "#2e6b3e";
const COL_FILL = "#d0e1f9";
const COL_AUX = "#666666";

const ST_FILL = { fill: COL_FILL, fillOpacity: 0.70, stroke: null };
const ST_DIAG = { stroke: COL_DIAG, width: 0.9, join: "round" };
const ST_AUX = { stroke: COL_AUX, width: 0.5, dash: "dashed" };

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

// Proiezione massimo locale su CD
line(xMaxCD, H, xMaxCD, yMaxCD, ST_AUX);

// --- Livello 3: portale A-F-B-C-D-E e cerniera interna ---
polyline([
  [0, 0],
  [0, H],
  [4 * L, H],
  [4 * L, 0]
], { stroke: COL_INK, width: 1.2, join: "miter" });

circle(2 * L, H, 0.075, { stroke: COL_INK, width: 0.9, fill: "white" });
circle(xMaxCD, yMaxCD, 0.045, { fill: COL_DIAG, stroke: "white", width: 0.5 });

// --- Livello 4: segni cerchiati e simbolo Mf ---
function signBadge(x, y, sign, r) {
  circle(x, y, r, { stroke: COL_DIAG, width: 0.55, fill: "white" });
  label(sign, [x, y], { anchor: "center", size: 8, color: COL_DIAG });
}

signBadge(0.18, H - 0.22, "$+$", 0.115);
signBadge(0.32, H - 0.64, "$+$", 0.115);
signBadge(L + 0.12, H + 0.62, "$-$", 0.125);
signBadge(2.72 * L, H - 0.27, "$+$", 0.125);
signBadge(4 * L - 0.18, H - 0.22, "$+$", 0.115);

circle(2 * L, 0.52, 0.36, { stroke: COL_INK, width: 0.7, fill: "white" });
label("$M_f$", [2 * L, 0.52], { anchor: "center", size: 9, color: COL_INK });

// --- Livello 5: etichette nodi e valori notevoli ---
label("$A$", [0, 0], { anchor: "left", dx: -0.16, size: 9, color: COL_INK });
label("$F$", [0, H], { anchor: "above-left", dx: -0.12, dy: 0.12, size: 9, color: COL_INK });
label("$B$", [L, H], { anchor: "above", dy: 0.15, size: 9, color: COL_INK });
label("$C$", [2 * L, H], { anchor: "below-left", dx: -0.10, dy: -0.16, size: 9, color: COL_INK });
label("$D$", [4 * L, H], { anchor: "right", dx: 0.16, size: 9, color: COL_INK });
label("$E$", [4 * L, 0], { anchor: "right", dx: 0.16, size: 9, color: COL_INK });

label('$4000 "N m"$', [0, H - 4000 * k], { anchor: "left", dx: -0.15, size: 9, color: COL_DIAG });
label('$4000 "N m"$', [4000 * k, H - 0.24], { anchor: "right", dx: 0.12, size: 9, color: COL_DIAG });
label('$-7000 "N m"$', [L, H + 7000 * k], { anchor: "above", dy: 0.15, size: 9, color: COL_DIAG });
label('$0 "N m"$', [2 * L, H], { anchor: "above-right", dx: 0.10, dy: 0.15, size: 9, color: COL_DIAG });
label('$3125 "N m"$', [xMaxCD, yMaxCD], { anchor: "below", dy: -0.16, size: 9, color: COL_DIAG });
label('$2000 "N m"$', [4 * L - 0.15, H], { anchor: "above", dy: 0.15, size: 9, color: COL_DIAG });
label('$2000 "N m"$', [4 * L, H - 2000 * k], { anchor: "right", dx: 0.16, size: 9, color: COL_DIAG });
```)
