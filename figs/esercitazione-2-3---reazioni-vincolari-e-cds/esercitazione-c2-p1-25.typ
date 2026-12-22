// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const scaleX = 0.88;
const xA = 0.0;
const xF1 = 2.4 * scaleX;
const xB = 4.8 * scaleX;
const xC = 6.0 * scaleX;
const xZ = (6.0 + 30 / 32.5) * scaleX;
const xF2 = 8.0 * scaleX;
const xD = 10.0 * scaleX;

const scaleY = 0.02;
const yF1 = -60 * scaleY;
const yC = 30 * scaleY;
const yF2 = -35 * scaleY;

const COL_LINE = "#1f4e8c";
const COL_FILL = "#d0e1f9";
const COL_AXIS = "#222222";
const FONT_SIZE = 8.5;
const R_SIGN = 0.115;

const ST_FILL = { fill: COL_FILL, stroke: null };
const ST_ORD = { width: 0.55, stroke: COL_LINE, strokeOpacity: 0.55 };
const ST_DIAG = { width: 1.0, stroke: COL_LINE, join: "round" };
const ST_AXIS = { width: 0.75, stroke: COL_AXIS };
const ST_SIGN = { fill: "white", stroke: COL_LINE, width: 0.65 };

// --- Riempimento diagramma ---
polygon([[xA, 0], [xF1, yF1], [xB, 0]], ST_FILL);
polygon([[xB, 0], [xC, yC], [xZ, 0]], ST_FILL);
polygon([[xZ, 0], [xF2, yF2], [xD, 0]], ST_FILL);

// --- Ordinate ai picchi ---
line(xF1, 0, xF1, yF1, ST_ORD);
line(xC, 0, xC, yC, ST_ORD);
line(xF2, 0, xF2, yF2, ST_ORD);

// --- Linea di riferimento e contorno ---
line(xA, 0, xD, 0, ST_AXIS);
polyline([
  [xA, 0],
  [xF1, yF1],
  [xB, 0],
  [xC, yC],
  [xZ, 0],
  [xF2, yF2],
  [xD, 0]
], ST_DIAG);

// --- Cerniera in B ---
circle(xB, 0, 0.055, { fill: "white", stroke: COL_AXIS, width: 0.75 });

// --- Segni nei tratti ---
const signs = [
  [lerp(xA, xF1, 0.62), 0.32 * yF1, "$+$"],
  [lerp(xB, xF1, 0.62), 0.32 * yF1, "$+$"],
  [lerp(xB, xC, 0.68), 0.35 * yC, "$-$"],
  [lerp(xZ, xC, 0.70), 0.35 * yC, "$-$"],
  [lerp(xZ, xF2, 0.70), 0.35 * yF2, "$+$"],
  [lerp(xD, xF2, 0.65), 0.33 * yF2, "$+$"]
];

for (const [cx, cy, txt] of signs) {
  circle(cx, cy, R_SIGN, ST_SIGN);
  label(txt, cx, cy, { anchor: "center", size: 8, color: COL_LINE });
}

// --- Etichette ---
label("$M_f$", xA - 0.35, 0, { anchor: "left", dx: -0.08, size: FONT_SIZE });
label("$A$", xA, 0, { anchor: "below", dy: -0.14, size: FONT_SIZE });
label("$B$", xB, 0, { anchor: "below-right", dx: 0.06, dy: -0.12, size: FONT_SIZE });
label("$C$", xC, 0, { anchor: "below", dy: -0.14, size: FONT_SIZE });
label("$D$", xD, 0, { anchor: "below", dy: -0.14, size: FONT_SIZE });

label('$0 "Nm"$', xA, 0, { anchor: "above", dy: 0.14, size: FONT_SIZE });
label('$60 "Nm"$', xF1, yF1, { anchor: "below", dy: -0.12, size: FONT_SIZE });
label('$0 "Nm"$', xB, 0, { anchor: "above-left", dx: -0.08, dy: 0.12, size: FONT_SIZE });
label('$-30 "Nm"$', xC, yC, { anchor: "above", dy: 0.12, size: FONT_SIZE });
label('$0 "Nm"$', xZ, 0, { anchor: "above-right", dx: 0.08, dy: 0.12, size: FONT_SIZE });
label('$35 "Nm"$', xF2, yF2, { anchor: "below", dy: -0.12, size: FONT_SIZE });
label('$0 "Nm"$', xD, 0, { anchor: "above", dy: 0.14, size: FONT_SIZE });
```)
