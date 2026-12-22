// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L_CB = 1.45;
const L_CA = 2.90;
const L_CD = 2.90;

const w_N3000 = 1.00;
const w_T1000 = 0.65;
const h_T3000 = 1.10;
const w_M2000 = 1.35;
const w_M1000 = 0.85;
const h_M3000 = 1.28;

const x_C1 = 0.00;
const x_C2 = 5.90;
const x_C3 = 12.25;
const y_title = 2.15;

const COLOR_NT = "#2e6b3e";
const COLOR_M = "#1f4e8c";
const FILL_DIAG = "#d0e1f9";

const ST_STRUCT = { stroke: "black", width: 1.45, cap: "butt" };
const ST_DIAG_NT = { stroke: COLOR_NT, width: 1.0, fill: FILL_DIAG, fillOpacity: 0.65 };
const ST_DIAG_M = { stroke: COLOR_M, width: 1.0, fill: FILL_DIAG, fillOpacity: 0.60 };
const ST_CROSS = { stroke: COLOR_NT, width: 1.0, cap: "round" };

// --- Helper locali ---
function drawStructure(xc) {
  line([xc, -L_CA], [xc, L_CB], ST_STRUCT);
  line([xc, 0], [xc + L_CD, 0], ST_STRUCT);
}

function drawSign(cx, cy, sign, color) {
  circle(cx, cy, 0.15, { fill: "white", stroke: color, width: 0.75 });
  label(sign, [cx, cy], { anchor: "center", size: 8.5, color });
}

function drawZeroCross(cx, cy) {
  const d = 0.10;
  line([cx - d, cy - d], [cx + d, cy + d], ST_CROSS);
  line([cx - d, cy + d], [cx + d, cy - d], ST_CROSS);
}

// --- Pannello (a): N ---
rect(x_C1, 0, w_N3000, L_CB, ST_DIAG_NT);
drawStructure(x_C1);
drawZeroCross(x_C1, -L_CA / 2);
drawZeroCross(x_C1 + L_CD / 2, 0);
drawSign(x_C1 + w_N3000 / 2, L_CB / 2, "$+$", COLOR_NT);

label("$N$", [x_C1 + L_CD / 2, y_title], { anchor: "above", size: 8.5, color: COLOR_NT });
label('$3000 "N"$', [x_C1 + w_N3000, L_CB], { anchor: "above", dx: -0.10, dy: 0.12, size: 8.5, color: COLOR_NT });

// --- Pannello (b): T ---
rect(x_C2 - w_T1000, -L_CA, w_T1000, L_CB + L_CA, ST_DIAG_NT);
polygon([[x_C2, 0], [x_C2, h_T3000], [x_C2 + L_CD, 0]], ST_DIAG_NT);
drawStructure(x_C2);

drawSign(x_C2 - w_T1000 / 2, L_CB / 2, "$-$", COLOR_NT);
drawSign(x_C2 - w_T1000 / 2, -L_CA / 2, "$-$", COLOR_NT);
drawSign(x_C2 + 0.65, 0.36, "$+$", COLOR_NT);

label("$T$", [x_C2 + (L_CD - w_T1000) / 2, y_title], { anchor: "above", size: 8.5, color: COLOR_NT });
label('$1000 "N"$', [x_C2 - w_T1000 / 2, L_CB], { anchor: "above", dx: -0.12, dy: 0.12, size: 8.5, color: COLOR_NT });
label('$3000 "N"$', [x_C2 + 0.16, h_T3000], { anchor: "above-right", dx: 0.05, dy: 0.08, size: 8.5, color: COLOR_NT });

// --- Pannello (c): M_f ---
polygon([[x_C3, 0], [x_C3 - w_M2000, 0], [x_C3, -L_CA]], ST_DIAG_M);

const parPts = [[x_C3, 0]];
const nSamples = 60;
for (let i = 0; i <= nSamples; i++) {
  const s = i / nSamples;
  parPts.push([x_C3 + s * L_CD, h_M3000 * Math.pow(1 - s, 2)]);
}
polygon(parPts, ST_DIAG_M);
polygon([[x_C3, 0], [x_C3, L_CB], [x_C3 + w_M1000, 0]], ST_DIAG_M);
drawStructure(x_C3);

drawSign(x_C3 - w_M2000 * 0.36, -L_CA * 0.28, "$-$", COLOR_M);
drawSign(x_C3 + 0.28, 0.34, "$+$", COLOR_M);
drawSign(x_C3 + 1.15, 0.22, "$-$", COLOR_M);

const pLeaderEnd = [x_C3 + 1.25, -0.58];
arrow([x_C3 + w_M1000, 0], pLeaderEnd, { stroke: COLOR_M, width: 0.55, headSize: 0.11, headAngle: 25 });

label("$M_f$", [x_C3 + (L_CD - w_M2000) / 2, y_title], { anchor: "above", size: 8.5, color: COLOR_M });
label('$2000 "Nm"$', [x_C3 - w_M2000 * 0.54, 0], { anchor: "above", dy: 0.12, size: 8.5, color: COLOR_M });
label('$3000 "Nm"$', [x_C3 + 0.22, h_M3000], { anchor: "above-right", dx: 0.05, dy: 0.06, size: 8.5, color: COLOR_M });
label('$1000 "Nm"$', pLeaderEnd, { anchor: "below", dy: -0.08, size: 8.5, color: COLOR_M });
```)
