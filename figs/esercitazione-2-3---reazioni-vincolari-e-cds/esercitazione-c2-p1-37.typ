// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xA = 0.0;
const xD = 2.0;
const xB = 6.0;
const xTitle = 6.40;
const FS = 8.5;
const FS_T = 9.0;

const y1 = 8.20;
const y2 = 7.05;
const y3 = 5.20;
const y4 = 3.35;
const y5 = 2.85;
const y6 = 0.70;

const ST_BASE = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_GUIDE = { stroke: "#cccccc", width: 0.45, dash: "dotted" };
const ST_CROSS = { stroke: "#000000", width: 1.1, cap: "round" };

// --- Helper geometrici ---
function hatchedRect(x0, y0, w, h, strokeCol, fillCol) {
  rect(x0, y0, w, h, { stroke: strokeCol, width: 0.95, fill: fillCol });
  const step = 0.33;
  for (let x = x0 + step; x < x0 + w - 0.08; x += step) {
    line([x, y0], [x, y0 + h], { stroke: strokeCol, width: 0.4, strokeOpacity: 0.45 });
  }
}

function signBadge(cx, cy, kind, color, r = 0.095) {
  circle([cx, cy], r, { fill: "white", stroke: color, width: 0.65 });
  const d = r * 0.55;
  line([cx - d, cy], [cx + d, cy], { stroke: color, width: 0.75 });
  if (kind === "+") {
    line([cx, cy - d], [cx, cy + d], { stroke: color, width: 0.75 });
  }
}

function nullCross(cx, cy) {
  const d = 0.10;
  line([cx - d, cy - d], [cx + d, cy + d], ST_CROSS);
  line([cx - d, cy + d], [cx + d, cy - d], ST_CROSS);
}

// --- Guide verticali tra i diagrammi ---
for (const x of [xA, xD, xB]) {
  line([x, y6 - 0.15], [x, y1 + 0.60], ST_GUIDE);
}

// --- 1. Diagramma N ---
const hN = 0.55;
hatchedRect(xA, y1, xD - xA, hN, "#2e6b3e", "#d0e1f9");
signBadge((xA + xD) / 2, y1 + hN / 2, "-", "#2e6b3e");
line([xA, y1], [xB, y1], ST_BASE);
nullCross((xD + xB) / 2, y1);

// --- 2. Diagramma T piano xy ---
const hTxy1 = 0.72;
const hTxy2 = 0.28;
hatchedRect(xA, y2 - hTxy1, xD - xA, hTxy1, "#8c3824", "#fae5df");
hatchedRect(xD, y2, xB - xD, hTxy2, "#8c3824", "#fae5df");
signBadge((xA + xD) / 2, y2 - hTxy1 / 2, "+", "#8c3824");
signBadge((xD + xB) / 2, y2 + hTxy2 / 2, "-", "#8c3824", 0.088);
line([xA, y2], [xB, y2], ST_BASE);

// --- 3. Diagramma T piano xz ---
const hTxz1 = 0.68;
const hTxz2 = 0.34;
hatchedRect(xA, y3, xD - xA, hTxz1, "#8c3824", "#fae5df");
hatchedRect(xD, y3 - hTxz2, xB - xD, hTxz2, "#8c3824", "#fae5df");
signBadge((xA + xD) / 2, y3 + hTxz1 / 2, "-", "#8c3824");
signBadge((xD + xB) / 2, y3 - hTxz2 / 2, "+", "#8c3824", 0.09);
line([xA, y3], [xB, y3], ST_BASE);

// --- 4. Diagramma Mf piano xz ---
const hMxz = 0.78;
polygon(
  [[xA, y4], [xD, y4 + hMxz], [xB, y4]],
  { stroke: "#1f4e8c", width: 0.95, fill: "#d0e1f9", join: "miter" }
);
signBadge(1.30, y4 + 0.22, "-", "#1f4e8c");
signBadge(3.10, y4 + 0.22, "-", "#1f4e8c");
line([xA, y4], [xB, y4], ST_BASE);

// --- 5. Diagramma Mf piano xy ---
const hMxy1 = 0.76;
const hMxy2 = 0.37;
polygon(
  [[xA, y5], [xD, y5 - hMxy1], [xD, y5 - hMxy2], [xB, y5]],
  { stroke: "#1f4e8c", width: 0.95, fill: "#d0e1f9", join: "miter" }
);
line([xD, y5], [xD, y5 - hMxy2], { stroke: "#1f4e8c", width: 0.85 });
signBadge(1.38, y5 - 0.26, "+", "#1f4e8c", 0.09);
signBadge(2.45, y5 - 0.16, "+", "#1f4e8c", 0.085);
line([xA, y5], [xB, y5], ST_BASE);

// --- 6. Diagramma Mt ---
const hMt = 0.58;
rect(xD, y6, xB - xD, hMt, { stroke: "#1f4e8c", width: 0.95, fill: "#d0e1f9" });
line([xA, y6], [xB, y6], ST_BASE);
nullCross((xA + xD) / 2, y6);

// --- Etichette valori e titoli ---
label('$-1000 "N"$', [xD, y1 + hN], { anchor: "above", dy: 0.08, size: FS });
label("$N$", [xTitle, y1 + 0.25], { anchor: "right", size: FS_T });

label('$116.67 "N"$', [xD, y2 + hTxy2], { anchor: "above-left", dx: -0.12, dy: 0.04, size: FS });
label('$483.33 "N"$', [xD, y2 - hTxy1], { anchor: "above-right", dx: 0.14, dy: 0.02, size: FS });
label('$T_("piano " x y)$', [xTitle, y2], { anchor: "right", size: FS_T });

label('$1333.33 "N"$', [xD, y3 + hTxz1], { anchor: "below-right", dx: 0.14, dy: -0.02, size: FS });
label('$666.67 "N"$', [xD, y3 - hTxz2], { anchor: "above-left", dx: -0.12, dy: 0.02, size: FS });
label('$T_("piano " x z)$', [xTitle, y3], { anchor: "right", size: FS_T });

label('$533.33 "Nm"$', [xD, y4 + hMxz], { anchor: "above", dy: 0.08, size: FS });
label('$M_(f, "piano " x z)$', [xTitle, y4 + 0.30], { anchor: "right", size: FS_T });

label('$193.33 "Nm"$', [xD, y5 - hMxy1], { anchor: "below", dy: -0.08, size: FS });
label('$93.33 "Nm"$', [xD, y5 - hMxy2], { anchor: "below-right", dx: 0.12, dy: -0.08, size: FS });
label('$M_(f, "piano " x y)$', [xTitle, y5 - 0.28], { anchor: "right", size: FS_T });

label('$200 "Nm"$', [xD, y6 + hMt], { anchor: "above-left", dx: -0.12, dy: 0.04, size: FS });
label("$M_t$", [xTitle, y6 + 0.28], { anchor: "right", size: FS_T });

label("$A$", [xA, y6 - 0.22], { anchor: "below", size: FS });
label("$D$", [xD, y6 - 0.22], { anchor: "below", size: FS });
label("$B$", [xB, y6 - 0.22], { anchor: "below", size: FS });
```)
