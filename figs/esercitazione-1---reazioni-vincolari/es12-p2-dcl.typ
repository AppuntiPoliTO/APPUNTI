// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const l = 3.6;
const gap = 1.2;
const fLen = 0.78;
const fGap = 0.06;

const yB = 0;
const yTop = l;

const xA = 0;
const xC1 = xA + l;
const xC2 = xC1 + (fGap + fLen) + gap + (fLen + fGap);
const xCorner = xC2 + l;

const A = [xA, yTop];
const C1 = [xC1, yTop];
const C2 = [xC2, yTop];
const corner = [xCorner, yTop];
const B = [xCorner, yB];

// --- Stili ---
const COL_BEAM = "#000000";
const COL_REAC = "#1f4e8c";
const COL_COUPLE = "#8c3824";
const COL_DIM = "#222222";

const ST_BEAM = { stroke: COL_BEAM, width: 1.2, join: "miter" };
const ST_NODE = { fill: COL_BEAM, stroke: null };
const ST_REAC = { stroke: COL_REAC, width: 1.0, headSize: 0.14 };
const ST_COUPLE = { stroke: COL_COUPLE, width: 1.0, headSize: 0.13 };
const ST_DIM = {
  extension: 0.10,
  gap: 0.06,
  headSize: 0.11,
  stroke: COL_DIM,
  width: 0.5,
  labelOpts: { size: 8.5, color: COL_DIM }
};

// --- Geometria principale ---
line(A, C1, ST_BEAM);
polyline([C2, corner, B], ST_BEAM);

for (const pt of [A, C1, C2, B]) {
  circle(pt, 0.04, ST_NODE);
}

// --- Reazioni DCL AC (sinistra) ---
arrow([xA - fGap - fLen, yTop], [xA - fGap, yTop], ST_REAC);
arrow([xA, yTop + fGap], [xA, yTop + fGap + fLen], ST_REAC);
arcArrow(xA, yTop, 0.42, 190, 260, { ...ST_REAC, headSize: 0.13 });

arrow([xC1 + fGap + fLen, yTop], [xC1 + fGap, yTop], ST_REAC);
arrow([xC1, yTop + fGap], [xC1, yTop + fGap + fLen], ST_REAC);

// --- Reazioni e coppia DCL CB (destra) ---
arrow([xC2 - fGap - fLen, yTop], [xC2 - fGap, yTop], ST_REAC);
arrow([xC2, yTop - fGap], [xC2, yTop - fGap - fLen], ST_REAC);
arcArrow(xCorner, yTop, 0.38, 76, 14, ST_COUPLE);
arrow([xCorner, yB - fGap - fLen], [xCorner, yB - fGap], ST_REAC);

// --- Quote ---
dimension(A, C1, "$l$", { ...ST_DIM, offset: -0.52 });
dimension(C2, corner, "$l$", { ...ST_DIM, offset: 0.52 });
dimension(corner, B, "$l$", { ...ST_DIM, offset: 0.52 });

// --- Etichette ---
label("$A$", A, { anchor: "below-right", dx: 0.10, dy: -0.10, size: 8.5, color: COL_BEAM });
label("$C$", C1, { anchor: "below-left", dx: -0.10, dy: -0.10, size: 8.5, color: COL_BEAM });
label("$C$", C2, { anchor: "above-right", dx: 0.10, dy: 0.10, size: 8.5, color: COL_BEAM });
label("$B$", B, { anchor: "above-left", dx: -0.10, dy: 0.04, size: 8.5, color: COL_BEAM });

label("$H_A$", [xA - fGap - fLen, yTop], { anchor: "left", dx: -0.08, size: 8.5, color: COL_REAC });
label("$V_A$", [xA, yTop + fGap + 0.60], { anchor: "right", dx: 0.10, size: 8.5, color: COL_REAC });
label("$M_A$", polar(0.52, 225, A), { anchor: "below-left", dx: -0.04, dy: -0.04, size: 8.5, color: COL_REAC });

label("$H_C$", [xC1 + fGap + 0.40, yTop], { anchor: "below", dy: -0.12, size: 8.5, color: COL_REAC });
label("$V_C$", [xC1, yTop + fGap + 0.60], { anchor: "left", dx: -0.10, size: 8.5, color: COL_REAC });

label("$H_C$", [xC2 - fGap - 0.40, yTop], { anchor: "below", dy: -0.12, size: 8.5, color: COL_REAC });
label("$V_C$", [xC2, yTop - fGap - 0.56], { anchor: "right", dx: 0.10, size: 8.5, color: COL_REAC });

label("$M$", polar(0.46, 45, corner), { anchor: "above-right", dx: 0.04, dy: 0.04, size: 8.5, color: COL_COUPLE });
label("$V_B$", [xCorner, yB - fGap - 0.48], { anchor: "right", dx: 0.10, size: 8.5, color: COL_REAC });
```)
