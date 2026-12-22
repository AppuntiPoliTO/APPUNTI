// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const xA = 0.0;
const xF1 = 2.2;
const xB = 4.25;
const xC = 5.3;
const xF2 = 7.0;
const xD = 8.8;

const scaleY = 0.025;
const h1 = 25 * scaleY;
const h2 = 25 * scaleY;
const h3 = 32.5 * scaleY;
const h4 = 17.5 * scaleY;

const COL_LINE = "#2e6b3e";
const COL_FILL = "#d0e1f9";
const COL_AXIS = "#222222";
const FONT_SIZE = 8.5;
const R_SIGN = 0.14;

const ST_FILL = { fill: COL_FILL, stroke: null };
const ST_DIAG = { width: 1.0, stroke: COL_LINE, join: "miter" };
const ST_AXIS = { width: 0.75, stroke: COL_AXIS };
const ST_SIGN = { fill: "white", stroke: COL_LINE, width: 0.65 };

// --- Riempimento diagramma ---
rect(xA, 0, xF1 - xA, h1, ST_FILL);
rect(xF1, -h2, xC - xF1, h2, ST_FILL);
rect(xC, 0, xF2 - xC, h3, ST_FILL);
rect(xF2, -h4, xD - xF2, h4, ST_FILL);

// --- Linea di riferimento e contorno ---
line(xA, 0, xD, 0, ST_AXIS);
polyline([
  [xA, 0],
  [xA, h1],
  [xF1, h1],
  [xF1, -h2],
  [xC, -h2],
  [xC, h3],
  [xF2, h3],
  [xF2, -h4],
  [xD, -h4],
  [xD, 0]
], ST_DIAG);

// --- Cerniera in B ---
circle(xB, 0, 0.055, { fill: "white", stroke: COL_AXIS, width: 0.75 });

// --- Segni nei tratti ---
const signs = [
  [(xA + xF1) / 2, h1 / 2, "$+$"],
  [(xF1 + xC) / 2, -h2 / 2, "$-$"],
  [(xC + xF2) / 2, h3 / 2, "$+$"],
  [(xF2 + xD) / 2, -h4 / 2, "$-$"]
];

for (const [cx, cy, txt] of signs) {
  circle(cx, cy, R_SIGN, ST_SIGN);
  label(txt, cx, cy, { anchor: "center", size: FONT_SIZE, color: COL_LINE });
}

// --- Etichette ---
label("$T$", xA - 0.35, 0, { anchor: "left", dx: -0.08, size: FONT_SIZE });
label("$A$", xA, 0, { anchor: "below", dy: -0.12, size: FONT_SIZE });
label("$B$", xB, 0, { anchor: "above-right", dx: 0.05, dy: 0.10, size: FONT_SIZE });
label("$C$", xC, -h2, { anchor: "below", dy: -0.12, size: FONT_SIZE });
label("$D$", xD, 0, { anchor: "right", dx: 0.12, size: FONT_SIZE });

label('$25 "N"$', (xA + xF1) / 2, h1, { anchor: "above", dy: 0.12, size: FONT_SIZE });
label('$-25 "N"$', (xF1 + xC) / 2, -h2, { anchor: "below", dy: -0.12, size: FONT_SIZE });
label('$32,5 "N"$', (xC + xF2) / 2, h3, { anchor: "above", dy: 0.12, size: FONT_SIZE });
label('$-17,5 "N"$', (xF2 + xD) / 2, -h4, { anchor: "below", dy: -0.12, size: FONT_SIZE });
```)
