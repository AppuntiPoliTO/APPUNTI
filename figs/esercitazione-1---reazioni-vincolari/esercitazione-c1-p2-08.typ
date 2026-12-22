// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e geometria ---
const L = 4.6;
const A = [0, 0];
const B = [L, 0];
const C = [L / 2, L];

const rH = 0.09;
const rRoll = 0.075;
const hTriB = 0.24;
const yGround = -hTriB - 2 * rRoll;
const wHalf = 0.22;
const wGround = 0.42;

// --- Stili ---
const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "round", join: "round" };
const ST_SUP = { stroke: "#000000", width: 0.9, cap: "round", join: "round", fill: "white" };
const ST_HATCH = { stroke: "#000000", width: 0.55 };
const ST_HINGE = { fill: "white", stroke: "#000000", width: 1.0 };
const ST_LOAD = { stroke: "#8c3824", width: 1.0, headSize: 0.16, headAngle: 22 };
const ST_DIM = {
  offset: -0.70,
  extension: 0.12,
  headSize: 0.12,
  width: 0.55,
  stroke: "#000000",
  labelOpts: { size: 8.5, color: "#000000" }
};

// --- Vincoli a terra ---
polyline([[A[0] - wHalf, yGround], A, [A[0] + wHalf, yGround]], {
  stroke: "#000000",
  width: 0.9,
  cap: "round",
  join: "round"
});
line(A[0] - wGround, yGround, A[0] + wGround, yGround, { stroke: "#000000", width: 0.9 });

polygon([[B[0] - wHalf, -hTriB], B, [B[0] + wHalf, -hTriB]], ST_SUP);
circle(B[0] - 0.12, -hTriB - rRoll, rRoll, ST_SUP);
circle(B[0] + 0.12, -hTriB - rRoll, rRoll, ST_SUP);
line(B[0] - wGround, yGround, B[0] + wGround, yGround, { stroke: "#000000", width: 0.9 });

for (const P of [A, B]) {
  for (let hx = -0.32; hx <= 0.36; hx += 0.11) {
    line(P[0] + hx, yGround, P[0] + hx - 0.12, yGround - 0.12, ST_HATCH);
  }
}

// --- Struttura principale e cerniere ---
polygon([A, B, C], ST_BEAM);
circle(A, rH, ST_HINGE);
circle(B, rH, ST_HINGE);
circle(C, rH, ST_HINGE);

// --- Carico ---
arrow([C[0], C[1] + 0.95], [C[0], C[1] + rH + 0.05], ST_LOAD);

// --- Quote ---
dimension([A[0], yGround], [B[0], yGround], "$l$", { ...ST_DIM, gap: 0.18 });
dimension([B[0] + wGround, B[1]], [B[0] + wGround, C[1]], "$l$", { ...ST_DIM, gap: 0.10 });

// --- Etichette ---
label("$A$", [A[0] - 0.15, A[1] + 0.16], { anchor: "above-left", size: 8.5, color: "#000000" });
label("$B$", [B[0] + 0.15, B[1] + 0.16], { anchor: "above-right", size: 8.5, color: "#000000" });
label("$C$", [C[0] - 0.16, C[1] + 0.04], { anchor: "left", size: 8.5, color: "#000000" });
label("$F$", [C[0] + 0.12, C[1] + 0.58], { anchor: "right", size: 8.5, color: "#8c3824" });
```)
