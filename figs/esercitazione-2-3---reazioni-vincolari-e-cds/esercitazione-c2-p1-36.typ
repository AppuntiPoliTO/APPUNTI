// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xA = 0.0;
const xD = 2.0;
const xB = 6.0;
const yAxis = 0.0;
const R = 0.90;
const bevel = 0.12;

const hTri = 0.38;
const wTri = 0.22;
const gndExt = 0.08;
const rRoll = 0.065;

const xT = -1.45;
const yT = 0.0;
const rZ = 0.08;
const lenT = 0.90;

const yDim1 = -1.25;
const yDim2 = -1.85;
const FS = 9;

const ST_SHAFT = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_GEAR = { stroke: "#000000", width: 1.15, cap: "round" };
const ST_SUP = { stroke: "#000000", width: 0.75, fill: "white", join: "round" };
const ST_THIN = { stroke: "#000000", width: 0.6 };
const ST_DIM = { stroke: "#000000", width: 0.6, head: "both", headSize: 0.13 };
const ST_EXT = { stroke: "#000000", width: 0.55, dash: "dotted" };
const ST_FORCE = { stroke: "#8c3824", width: 1.0 };

// --- Helper tratteggio appoggio ---
function drawGround(cx, yGnd, halfW) {
  line([cx - halfW, yGnd], [cx + halfW, yGnd], { stroke: "#000000", width: 0.9 });
  const n = 5;
  const step = (2 * halfW - 0.12) / (n - 1);
  for (let i = 0; i < n; i++) {
    const x0 = cx - halfW + 0.10 + i * step;
    line([x0, yGnd], [x0 - 0.11, yGnd - 0.12], ST_THIN);
  }
}

// --- Terna destrorsa (x, y, z) ---
circle([xT, yT], rZ, { fill: "white", stroke: "#000000", width: 0.7 });
circle([xT, yT], 0.026, { fill: "#000000", stroke: null });
arrow([xT + rZ, yT], [xT + lenT, yT], { stroke: "#000000", width: 0.65, headSize: 0.13 });
arrow([xT, yT + rZ], [xT, yT + lenT], { stroke: "#000000", width: 0.65, headSize: 0.13 });

// --- Albero e ruota dentata conica ---
line([xA, yAxis], [xB, yAxis], ST_SHAFT);
line([xD, -R], [xD, R], ST_GEAR);
line([xD - bevel, R + bevel], [xD + bevel, R - bevel], ST_GEAR);
line([xD - bevel, -R - bevel], [xD + bevel, -R + bevel], ST_GEAR);

// --- Vincoli: cerniera in A e carrello in B ---
polygon([[xA, yAxis], [xA - wTri, -hTri], [xA + wTri, -hTri]], ST_SUP);
drawGround(xA, -hTri, wTri + gndExt);
circle([xA, yAxis], 0.055, { fill: "#000000", stroke: null });

const yRoll = -hTri - rRoll;
const yGndB = -hTri - 2 * rRoll;
polygon([[xB, yAxis], [xB - wTri, -hTri], [xB + wTri, -hTri]], ST_SUP);
circle([xB - 0.10, yRoll], rRoll, { stroke: "#000000", width: 0.7, fill: "white" });
circle([xB + 0.10, yRoll], rRoll, { stroke: "#000000", width: 0.7, fill: "white" });
drawGround(xB, yGndB, wTri + gndExt);
circle([xB, yAxis], 0.055, { fill: "#000000", stroke: null });

// --- Forze sul dente superiore e coppia C ---
const pFt = [xD + 0.14, R + 0.18];
circle(pFt, 0.11, { stroke: "#8c3824", width: 1.0, fill: "white" });
circle(pFt, 0.035, { fill: "#8c3824", stroke: null });

const pFaStart = [xD + 1.00, R + 0.02];
const pFaEnd = [xD + 0.20, R + 0.02];
arrow(pFaStart, pFaEnd, { ...ST_FORCE, headSize: 0.15 });

const pFrStart = [xD + 0.14, R + 0.01];
const pFrEnd = [xD + 0.14, 0.12];
arrow(pFrStart, pFrEnd, { ...ST_FORCE, headSize: 0.15 });

const cxC = xB + 0.36;
const rxC = 0.15;
const ryC = 0.40;
const t0 = -70;
const t1 = 112;
parametric(
  t => [cxC + rxC * Math.cos(rad(t)), ryC * Math.sin(rad(t))],
  t0, t1 - 6,
  { ...ST_FORCE, samples: 40 }
);
const pCPrev = [cxC + rxC * Math.cos(rad(t1 - 8)), ryC * Math.sin(rad(t1 - 8))];
const pCEnd = [cxC + rxC * Math.cos(rad(t1)), ryC * Math.sin(rad(t1))];
arrow(pCPrev, pCEnd, { ...ST_FORCE, headSize: 0.14 });

// --- Quote a, b, l ---
line([xA, -hTri - 0.16], [xA, yDim2 - 0.10], ST_EXT);
line([xD, -R - bevel - 0.05], [xD, yDim1 - 0.12], ST_EXT);
line([xB, yGndB - 0.16], [xB, yDim2 - 0.10], ST_EXT);

arrow([xA, yDim1], [xD, yDim1], ST_DIM);
arrow([xD, yDim1], [xB, yDim1], ST_DIM);
arrow([xA, yDim2], [xB, yDim2], ST_DIM);

// --- Etichette ---
label("$x$", [xT + lenT, yT], { anchor: "below", dy: -0.10, size: FS });
label("$y$", [xT, yT + lenT], { anchor: "right", dx: 0.10, size: FS });
label("$z$", [xT, yT], { anchor: "below-left", dx: -0.10, dy: -0.10, size: FS });

label("$A$", [xA, yAxis], { anchor: "above", dy: 0.12, size: FS });
label("$B$", [xB, yAxis], { anchor: "above", dy: 0.12, size: FS });
label("$D$", [xD, yAxis], { anchor: "above-left", dx: -0.10, dy: 0.10, size: FS });

label("$F_t$", pFt, { anchor: "above-left", dx: -0.13, dy: 0.10, size: FS, color: "#8c3824" });
label("$F_a$", mid(pFaStart, pFaEnd), { anchor: "above", dy: 0.12, size: FS, color: "#8c3824" });
label("$F_r$", mid(pFrStart, pFrEnd), { anchor: "right", dx: 0.14, size: FS, color: "#8c3824" });
label("$C$", pCEnd, { anchor: "above-right", dx: 0.08, dy: 0.08, size: FS, color: "#8c3824" });

label("$a$", [(xA + xD) / 2, yDim1], { anchor: "above", dy: 0.10, size: FS });
label("$b$", [(xD + xB) / 2, yDim1], { anchor: "above", dy: 0.10, size: FS });
label("$l$", [(xA + xB) / 2, yDim2], { anchor: "above", dy: 0.10, size: FS });
```)
