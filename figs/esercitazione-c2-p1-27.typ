// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const a = 2.05;
const b = 2.1;
const yF2 = b / 3;
const gap = 0.95;

const w100 = 0.32;
const w150 = 0.48;
const h100 = 0.32;
const wM = 0.5;
const hM = 0.35;

const x1 = w100;
const x2 = x1 + a + gap + w150;
const x3 = x2 + a + gap + wM;

const COL_NT = "#2e6b3e";
const COL_MF = "#1f4e8c";
const COL_FILL = "#d0e1f9";
const COL_BEAM = "#000000";
const FONT_SIZE = 8.5;

const ST_FILL = { fill: COL_FILL, stroke: null };
const ST_BEAM = { width: 1.5, stroke: COL_BEAM, join: "miter", cap: "square" };
const ST_CROSS = { width: 1.1, stroke: COL_BEAM, cap: "round" };
const ST_DIAG_NT = { width: 0.95, stroke: COL_NT, join: "miter" };
const ST_DIAG_MF = { width: 0.95, stroke: COL_MF, join: "round" };

function drawCross(cx, cy, s) {
  line(cx - s, cy - s, cx + s, cy + s, ST_CROSS);
  line(cx - s, cy + s, cx + s, cy - s, ST_CROSS);
}

function drawSign(cx, cy, txt, col, r) {
  circle(cx, cy, r, { fill: "white", stroke: col, width: 0.6 });
  label(txt, cx, cy, { anchor: "center", size: 7.5, color: col });
}

// --- Pannello (a): Diagramma N ---
rect(x1 - w100, 0, w100, b, ST_FILL);
polyline([[x1, 0], [x1 - w100, 0], [x1 - w100, b], [x1, b]], ST_DIAG_NT);
polyline([[x1, b], [x1, 0], [x1 + a, 0]], ST_BEAM);
drawCross(x1 + a / 2, 0, 0.09);
drawSign(x1 - w100 / 2, b / 2, "$+$", COL_NT, 0.105);

label("$N$", x1 + a / 2 - 0.1, b + 0.62, { anchor: "center", size: FONT_SIZE });
label('$100 "N"$', x1 - w100 / 2, b, { anchor: "above", dy: 0.10, size: FONT_SIZE });

// --- Pannello (b): Diagramma T ---
rect(x2 - w150, yF2, w150, b - yF2, ST_FILL);
rect(x2, 0, a / 2, h100, ST_FILL);
rect(x2 + a / 2, -h100, a / 2, h100, ST_FILL);

polyline([[x2, yF2], [x2 - w150, yF2], [x2 - w150, b], [x2, b]], ST_DIAG_NT);
polyline([
  [x2, 0],
  [x2, h100],
  [x2 + a / 2, h100],
  [x2 + a / 2, -h100],
  [x2 + a, -h100],
  [x2 + a, 0]
], ST_DIAG_NT);
polyline([[x2, b], [x2, 0], [x2 + a, 0]], ST_BEAM);

drawSign(x2 - w150 / 2, (yF2 + b) / 2, "$-$", COL_NT, 0.11);
drawSign(x2 + a / 4, h100 / 2, "$+$", COL_NT, 0.10);
drawSign(x2 + 3 * a / 4, -h100 / 2, "$-$", COL_NT, 0.10);

label("$T$", x2 + a / 2 - 0.1, b + 0.62, { anchor: "center", size: FONT_SIZE });
label('$150 "N"$', x2 - w150 / 2, b, { anchor: "above", dy: 0.10, size: FONT_SIZE });
label('$100 "N"$', x2 + a / 4, h100, { anchor: "above", dy: 0.10, size: FONT_SIZE });
label('$100 "N"$', x2 + 3 * a / 4, -h100, { anchor: "below", dy: -0.10, size: FONT_SIZE });

// --- Pannello (c): Diagramma M_f ---
polygon([[x3, yF2], [x3 - wM, b], [x3, b]], ST_FILL);
polygon([[x3, 0], [x3 + a / 2, -hM], [x3 + a, 0]], ST_FILL);

polyline([[x3, yF2], [x3 - wM, b], [x3, b]], ST_DIAG_MF);
polyline([[x3, 0], [x3 + a / 2, -hM], [x3 + a, 0]], ST_DIAG_MF);
polyline([[x3, b], [x3, 0], [x3 + a, 0]], ST_BEAM);

drawCross(x3, yF2 / 2, 0.09);
drawSign(x3 - 0.18, lerp(yF2, b, 0.72), "$+$", COL_MF, 0.10);
drawSign(x3 + a / 2, -hM / 2, "$+$", COL_MF, 0.10);

label("$M_f$", x3 + a / 2 - 0.1, b + 0.62, { anchor: "center", size: FONT_SIZE });
label('$6000 "Nmm"$', x3 - wM / 2, b, { anchor: "above", dy: 0.10, size: FONT_SIZE });
label('$4000 "Nmm"$', x3 + a / 2, -hM, { anchor: "below", dy: -0.10, size: FONT_SIZE });
```)
