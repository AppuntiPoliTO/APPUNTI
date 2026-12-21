// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e geometria ---
const L = 1.5;
const gap = 1.2;
const rH = 0.075;
const lenF = 0.60;
const rCouple = 0.34;

const D1 = [0, 0];
const M1 = [L, 0];
const E1 = [2 * L, 0];

const x2 = E1[0] + rH + lenF + gap + lenF + rH;
const E2 = [x2, 0];
const F2 = [x2 + L, L];

const yDimH1 = -0.22;
const yDimH2 = -0.76;
const xDimV2 = F2[0] + rH + lenF + 0.12;

// --- Stili ---
const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_HINGE = { fill: "white", stroke: "#000000", width: 1.0 };
const ST_REAC = { stroke: "#1f4e8c", width: 1.0, headSize: 0.14, headAngle: 25 };
const ST_LOAD = { stroke: "#8c3824", width: 1.0, headSize: 0.14, headAngle: 25 };
const ST_DIM_H1 = {
  offset: -0.48,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.11,
  width: 0.55,
  stroke: "#000000",
  labelOpts: { size: 8.5, color: "#000000" }
};
const ST_DIM_H2 = {
  offset: -0.38,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.11,
  width: 0.55,
  stroke: "#000000",
  labelOpts: { size: 8.5, color: "#000000" }
};
const ST_DIM_V2 = {
  offset: -0.45,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.11,
  width: 0.55,
  stroke: "#000000",
  labelOpts: { size: 8.5, color: "#000000" }
};

// --- Sottostruttura I (DE) ---
line(D1, E1, ST_BEAM);
circle(D1, rH, ST_HINGE);
circle(E1, rH, ST_HINGE);

arrow([D1[0] - rH - lenF, D1[1]], [D1[0] - rH, D1[1]], ST_REAC);
arrow([D1[0], D1[1] + rH], [D1[0], D1[1] + rH + lenF], ST_REAC);
arrow([E1[0] + rH, E1[1]], [E1[0] + rH + lenF, E1[1]], ST_REAC);
arrow([E1[0], E1[1] + rH], [E1[0], E1[1] + rH + lenF], ST_REAC);
arrow([M1[0], 0.80], [M1[0], 0.06], ST_LOAD);

dimension([D1[0], yDimH1], [M1[0], yDimH1], "$l$", ST_DIM_H1);
dimension([M1[0], yDimH1], [E1[0], yDimH1], "$l$", ST_DIM_H1);

label("$D$", [D1[0] - 0.14, D1[1] + 0.14], { anchor: "above-left", size: 8.5, color: "#000000" });
label("$E$", [E1[0] - 0.14, E1[1] + 0.14], { anchor: "above-left", size: 8.5, color: "#000000" });
label("$O_D$", [D1[0] - rH - lenF * 0.5, D1[1] - 0.10], { anchor: "below", size: 8.5, color: "#1f4e8c" });
label("$V_D$", [D1[0] + 0.10, D1[1] + rH + lenF * 0.6], { anchor: "right", size: 8.5, color: "#1f4e8c" });
label("$O_E$", [E1[0] + rH + lenF * 0.55, E1[1] - 0.10], { anchor: "below", size: 8.5, color: "#1f4e8c" });
label("$V_E$", [E1[0] + 0.10, E1[1] + rH + lenF * 0.6], { anchor: "right", size: 8.5, color: "#1f4e8c" });
label("$2 p l$", [M1[0], 0.88], { anchor: "above", size: 8.5, color: "#8c3824" });

// --- Sottostruttura II (EF) ---
line(E2, F2, ST_BEAM);
circle(E2, rH, ST_HINGE);
circle(F2, rH, ST_HINGE);

arrow([E2[0] - rH, E2[1]], [E2[0] - rH - lenF, E2[1]], ST_REAC);
arrow([E2[0], E2[1] - rH], [E2[0], E2[1] - rH - lenF], ST_REAC);
arrow([F2[0] + rH, F2[1]], [F2[0] + rH + lenF, F2[1]], ST_REAC);
arrow([F2[0], F2[1] + rH], [F2[0], F2[1] + rH + lenF], ST_REAC);
arcArrow(F2[0], F2[1], rCouple, 125, 255, ST_LOAD);

dimension([E2[0], yDimH2], [F2[0], yDimH2], "$l$", ST_DIM_H2);
dimension([xDimV2, E2[1]], [xDimV2, F2[1]], "$l$", ST_DIM_V2);

label("$E$", [E2[0] + 0.12, E2[1] - 0.10], { anchor: "below-right", size: 8.5, color: "#000000" });
label("$F$", [F2[0] + 0.12, F2[1] + 0.12], { anchor: "above-right", size: 8.5, color: "#000000" });
label("$O_E$", [E2[0] - rH - lenF * 0.5, E2[1] + 0.10], { anchor: "above", size: 8.5, color: "#1f4e8c" });
label("$V_E$", [E2[0] - 0.10, E2[1] - rH - lenF * 0.55], { anchor: "left", size: 8.5, color: "#1f4e8c" });
label("$O_F$", [F2[0] + rH + lenF * 0.5, F2[1] - 0.10], { anchor: "below", size: 8.5, color: "#1f4e8c" });
label("$V_F$", [F2[0] - 0.10, F2[1] + rH + lenF * 0.7], { anchor: "left", size: 8.5, color: "#1f4e8c" });
label("$C$", polar(rCouple + 0.10, 165, F2), { anchor: "left", size: 8.5, color: "#8c3824" });
```)
