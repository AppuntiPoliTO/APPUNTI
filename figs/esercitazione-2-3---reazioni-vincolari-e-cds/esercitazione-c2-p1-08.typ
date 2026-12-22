// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const h = 3.0;
const s = 0.95;
const yC = h + s;
const L = 2.6;

const wN = 1.15;
const wT = 1.10;
const hT = 1.00;
const wM = 1.05;

const x1 = 1.20;
const x2 = 6.35;
const x3 = 12.25;
const yTitle = yC + hT + 0.90;

// --- Stili ---
const ST_FRAME = { stroke: "#000000", width: 1.2, join: "miter", cap: "round" };
const ST_DIAG_NT = { stroke: "#2e6b3e", width: 0.9, fill: "#d0e1f9", join: "miter" };
const ST_DIAG_M = { stroke: "#1f4e8c", width: 0.9, fill: "#d0e1f9", join: "miter" };
const ST_SEP_NT = { stroke: "#2e6b3e", width: 0.55 };
const ST_SEP_M = { stroke: "#1f4e8c", width: 0.55 };
const ST_ARC_M = { stroke: "#1f4e8c", width: 0.7 };
const ST_ZERO = { stroke: "#2e6b3e", width: 0.85, cap: "round" };

const C_NT = "#2e6b3e";
const C_M = "#1f4e8c";

// --- Helper ---
function drawFrame(x0) {
  polyline([[x0, 0], [x0, yC], [x0 + L, yC]], ST_FRAME);
}

function drawCross(cx, cy) {
  const r = 0.11;
  line(cx - r, cy - r, cx + r, cy + r, ST_ZERO);
  line(cx - r, cy + r, cx + r, cy - r, ST_ZERO);
}

function drawBadge(cx, cy, sign, color) {
  circle(cx, cy, 0.17, { fill: "white", stroke: color, width: 0.65 });
  label(sign, [cx, cy], { anchor: "center", size: 8.5, color });
}

// --- Pannello (a): Diagramma N ---
polygon([[x1, 0], [x1 - wN, 0], [x1 - wN, yC], [x1, yC]], ST_DIAG_NT);
line(x1 - wN, h, x1, h, ST_SEP_NT);
drawFrame(x1);
drawCross(x1 + L / 2, yC);
drawBadge(x1 - wN / 2, h / 2, "$-$", C_NT);
drawBadge(x1 - wN / 2, h + s / 2, "$-$", C_NT);
label('$1500 "N"$', [x1 - wN / 2, yC], { anchor: "above", dy: 0.25, size: 8.5, color: C_NT });
label("$N$", [x1 + (L - wN) / 2, yTitle], { anchor: "center", size: 8.5, color: C_NT });

// --- Pannello (b): Diagramma T ---
polygon([[x2, 0], [x2 - wT, 0], [x2 - wT, h], [x2, h]], ST_DIAG_NT);
polygon([[x2, yC], [x2 + L, yC], [x2 + L, yC + hT], [x2, yC + hT]], ST_DIAG_NT);
drawFrame(x2);
drawCross(x2, h + s / 2);
drawBadge(x2 - wT / 2, h / 2, "$-$", C_NT);
drawBadge(x2 + L / 2, yC + hT / 2, "$+$", C_NT);
label('$600 "N"$', [x2 - wT * 0.65, h], { anchor: "above", dy: 0.25, size: 8.5, color: C_NT });
label('$1500 "N"$', [x2, yC + hT], { anchor: "above-left", dx: -0.25, dy: 0.25, size: 8.5, color: C_NT });
label("$T$", [x2 + (L - wT) / 2, yTitle], { anchor: "center", size: 8.5, color: C_NT });

// --- Pannello (c): Diagramma M_f ---
polygon([[x3, 0], [x3 - wM, h], [x3 - wM, yC], [x3, yC]], ST_DIAG_M);
polygon([[x3, yC], [x3, yC + wM], [x3 + L, yC]], ST_DIAG_M);
line(x3 - wM, h, x3, h, ST_SEP_M);
arc(x3, yC, wM, 90, 180, ST_ARC_M);
drawFrame(x3);

drawBadge(x3 - wM * 0.42, h * 0.58, "$-$", C_M);
drawBadge(x3 - wM * 0.50, h + s * 0.50, "$-$", C_M);
drawBadge(x3 + L * 0.22, yC + wM * 0.34, "$-$", C_M);

label('$600 "Nm"$', [x3 - wM, yC], { anchor: "left", dx: -0.25, size: 8.5, color: C_M });
label('$600 "Nm"$', [x3, yC + wM], { anchor: "above", dy: 0.25, size: 8.5, color: C_M });
label("$M_f$", [x3 + (L - wM) / 2, yTitle], { anchor: "center", size: 8.5, color: C_M });

// --- Concio di riferimento verticale ---
const cX = x3 + L * 0.72;
const cY0 = 0.28;
const cW = 0.34;
const cH = 0.80;
const cY1 = cY0 + cH;
const ST_CONCIO = { stroke: "#1f4e8c", width: 0.65, headSize: 0.09, headAngle: 24 };

rect(cX - cW / 2, cY0, cW, cH, { stroke: "#000000", width: 0.55, fill: "white" });
line(cX, cY0 - 0.08, cX, cY1 + 0.08, { stroke: "#333333", width: 0.4, dash: "dash-dotted" });

arrow([cX, cY1], [cX, cY1 + 0.30], ST_CONCIO);
arrow([cX + cW / 2, cY1], [cX + cW / 2 + 0.28, cY1], ST_CONCIO);
arcArrow(cX, cY1, 0.19, 20, 160, ST_CONCIO);

arrow([cX, cY0], [cX, cY0 - 0.30], ST_CONCIO);
arrow([cX - cW / 2, cY0], [cX - cW / 2 - 0.28, cY0], ST_CONCIO);
arcArrow(cX, cY0, 0.19, 340, 200, ST_CONCIO);
```)
