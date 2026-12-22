// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e geometria ---
const L = 2.8;
const A = [0, 0];
const B = [2 * L, 0];
const C = [2 * L, L];
const D = [L, -L / Math.sqrt(3)];

const rH = 0.075;
const rHB = 0.115;
const hSup = 0.24;
const wHalf = 0.18;
const wGround = 0.30;

const rAngle = 1.25;

// --- Stili ---
const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "round", join: "miter" };
const ST_SUP = { stroke: "#000000", width: 0.9, cap: "round", join: "round" };
const ST_HATCH = { stroke: "#000000", width: 0.55 };
const ST_HINGE = { fill: "white", stroke: "#000000", width: 0.9 };
const ST_THIN = { stroke: "#000000", width: 0.55 };
const ST_LOAD = { stroke: "#8c3824", width: 1.0, headSize: 0.16, headAngle: 22 };
const ST_DIM_BASE = {
  extension: 0.12,
  gap: 0.05,
  headSize: 0.12,
  width: 0.55,
  stroke: "#000000",
  labelOpts: { size: 9, color: "#000000" }
};

// --- Vincoli a terra ---
for (const P of [A, D]) {
  polyline([[P[0] - wHalf, P[1] - hSup], P, [P[0] + wHalf, P[1] - hSup]], ST_SUP);
  line(P[0] - wGround, P[1] - hSup, P[0] + wGround, P[1] - hSup, ST_SUP);
  for (let hx = -0.24; hx <= 0.20; hx += 0.11) {
    line(P[0] + hx, P[1] - hSup, P[0] + hx + 0.11, P[1] - hSup - 0.11, ST_HATCH);
  }
}

// --- Struttura principale e cerniere ---
line(D, B, ST_BEAM);
circle(B, rHB, ST_HINGE);
polyline([A, B, C], ST_BEAM);
circle(A, rH, ST_HINGE);
circle(D, rH, ST_HINGE);

// --- Angolo di inclinazione ---
line([D[0] + 0.16, D[1]], [B[0] - 0.18, D[1]], ST_THIN);
arcArrow(D[0], D[1], rAngle, 0, 30, {
  stroke: "#000000",
  width: 0.55,
  head: "both",
  headSize: 0.11,
  headAngle: 25
});

// --- Carico ---
arrow([C[0] - 1.35, C[1]], [C[0] - 0.12, C[1]], ST_LOAD);

// --- Quote ---
dimension([A[0], C[1] + 0.10], [C[0], C[1] + 0.10], "$2 l$", { ...ST_DIM_BASE, offset: 0.48 });
dimension([C[0] + 0.14, B[1]], [C[0] + 0.14, C[1]], "$l$", { ...ST_DIM_BASE, offset: -0.48 });
dimension([D[0], D[1] - 0.42], [B[0], D[1] - 0.42], "$l$", { ...ST_DIM_BASE, offset: -0.45 });

// --- Etichette ---
label("$A$", [A[0] + 0.04, A[1] + 0.14], { anchor: "above", size: 9, color: "#000000" });
label("$B$", [B[0] - 0.14, B[1] + 0.14], { anchor: "above-left", size: 9, color: "#000000" });
label("$C$", [C[0] - 0.14, C[1] - 0.30], { anchor: "left", size: 9, color: "#000000" });
label("$D$", [D[0] - 0.02, D[1] + 0.15], { anchor: "above", size: 9, color: "#000000" });
label("$F$", [C[0] - 0.85, C[1] - 0.12], { anchor: "below", size: 9, color: "#8c3824" });
label("$30°$", polar(rAngle + 0.15, 15, D), { anchor: "right", size: 9, color: "#000000" });
```)
