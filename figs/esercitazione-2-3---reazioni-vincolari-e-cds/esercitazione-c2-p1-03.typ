// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const L = 3.8;

const A = [0, 0];
const B = [L, 0];
const C = [2 * L, 0];
const D = [L / 2, L / 2];
const E = [L, L];
const pF = [1.5 * L, L / 2];

const rNode = 0.075;
const yGround = -0.35;
const wGround = 0.38;
const rWheel = 0.065;
const yTriBase = yGround + 2 * rWheel;

const ST_BEAM = { stroke: "#000000", width: 1.2 };
const ST_SUP = { stroke: "#000000", width: 0.75, fill: "white" };
const ST_HATCH = { stroke: "#000000", width: 0.45 };
const ST_DIM = { stroke: "#000000", width: 0.6 };
const ST_FORCE = { stroke: "#8c3824", width: 1.0 };

function drawGround(cx) {
  line([cx - wGround, yGround], [cx + wGround, yGround], { stroke: "#000000", width: 0.85 });
  for (let i = 0; i < 7; i++) {
    const x = cx - 0.31 + i * 0.105;
    line([x, yGround], [x - 0.13, yGround - 0.13], ST_HATCH);
  }
}

polygon([A, [A[0] - 0.20, yGround], [A[0] + 0.20, yGround]], ST_SUP);
drawGround(A[0]);

polygon([C, [C[0] - 0.19, yTriBase], [C[0] + 0.19, yTriBase]], ST_SUP);
circle(C[0] - 0.11, yGround + rWheel, rWheel, ST_SUP);
circle(C[0] + 0.11, yGround + rWheel, rWheel, ST_SUP);
drawGround(C[0]);

line(A, B, ST_BEAM);
line(B, C, ST_BEAM);
line(A, E, ST_BEAM);
line(C, E, ST_BEAM);
line(B, E, ST_BEAM);
line(B, D, ST_BEAM);
line(B, pF, ST_BEAM);

arc(A[0], A[1], 0.58, 0, 45, ST_DIM);
arc(E[0], E[1], 0.58, 225, 270, ST_DIM);

arrow([B[0], -rNode], [B[0], -0.56], {
  ...ST_FORCE,
  headSize: 0.16,
  headAngle: 24
});

dimension(A, B, "", {
  ...ST_DIM,
  offset: -0.7,
  gap: 0.58,
  extension: 0.12,
  headSize: 0.13
});
dimension(B, C, "", {
  ...ST_DIM,
  offset: -0.7,
  gap: 0.58,
  extension: 0.12,
  headSize: 0.13
});
dimension([C[0], 0], [C[0], L], "", {
  ...ST_DIM,
  offset: -0.80,
  gap: 0.50,
  extension: 0.12,
  headSize: 0.13
});

for (const pt of [A, B, C, D, E, pF]) {
  circle(pt, rNode, { fill: "white", stroke: "#000000", width: 0.9 });
}

label("$A$", A, { anchor: "above-left", dx: -0.24, dy: 0.24, size: 9, color: "#000000" });
label("$B$", B, { anchor: "below-left", dx: -0.26, dy: -0.24, size: 9, color: "#000000" });
label("$C$", C, { anchor: "above-right", dx: 0.24, dy: 0.24, size: 9, color: "#000000" });
label("$D$", D, { anchor: "above-left", dx: -0.24, dy: 0.24, size: 9, color: "#000000" });
label("$E$", E, { anchor: "above", dy: 0.33, size: 9, color: "#000000" });
label("$F$", pF, { anchor: "above-right", dx: 0.24, dy: 0.24, size: 9, color: "#000000" });

label("$alpha$", polar(1.02, 22.5, A), { anchor: "center", size: 9, color: "#000000" });
label("$alpha$", polar(1.02, 247.5, E), { anchor: "center", size: 9, color: "#000000" });

label("$F$", [B[0], -0.32], { anchor: "right", dx: 0.27, size: 9, color: "#8c3824" });

label("$l$", [L / 2, -0.7], { anchor: "above", dy: 0.26, size: 9, color: "#000000" });
label("$l$", [1.5 * L, -0.7], { anchor: "above", dy: 0.26, size: 9, color: "#000000" });
label("$l$", [C[0] + 0.80, L / 2], { anchor: "right", dx: 0.26, size: 9, color: "#000000" });
```)
