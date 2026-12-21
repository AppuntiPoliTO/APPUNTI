// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e geometria ---
const L = 1.60;
const rH = 0.075;
const lenF1 = 0.58;
const gap = 1.20;

const A1 = [0, 0];
const B1 = [2 * L, 0];
const C1 = [2 * L, L];
const xDimV1 = B1[0] + rH + lenF1 + 0.12;
const rightExtent1 = xDimV1 + 0.65;

const lenAxStart = 0.23;
const lenAxEnd = 0.83;
const fx = 0.58;
const fy = 0.34;
const rAngle = 1.05;

const xD2 = rightExtent1 + gap + lenAxEnd * Math.cos(rad(30));
const yD2 = 0.25;
const D2 = [xD2, yD2];
const B2 = [xD2 + L, yD2 + L / Math.sqrt(3)];

// --- Stili ---
const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "round", join: "miter" };
const ST_HINGE = { fill: "white", stroke: "#000000", width: 0.9 };
const ST_THIN = { stroke: "#000000", width: 0.55 };
const ST_REAC = { stroke: "#1f4e8c", width: 1.0, headSize: 0.12, headAngle: 25 };
const ST_LOAD = { stroke: "#8c3824", width: 1.0, headSize: 0.15, headAngle: 22 };
const ST_DIM_BASE = {
  extension: 0.12,
  gap: 0.05,
  headSize: 0.11,
  width: 0.55,
  stroke: "#000000",
  labelOpts: { size: 8.5, color: "#000000" }
};

// --- Sottostruttura sinistra: elemento a L ABC ---
polyline([A1, B1, C1], ST_BEAM);
circle(A1, rH, ST_HINGE);
circle(B1, rH, ST_HINGE);

arrow([A1[0] - rH - lenF1, A1[1]], [A1[0] - rH, A1[1]], ST_REAC);
arrow([A1[0], A1[1] + rH], [A1[0], A1[1] + rH + lenF1], ST_REAC);
arrow([B1[0] + rH, B1[1]], [B1[0] + rH + lenF1, B1[1]], ST_REAC);
arrow([B1[0], B1[1] - rH - lenF1], [B1[0], B1[1] - rH], ST_REAC);
arrow([C1[0] - 0.95, C1[1]], [C1[0] - 0.08, C1[1]], ST_LOAD);

dimension([A1[0], C1[1] + 0.12], [C1[0], C1[1] + 0.12], "$2 l$", { ...ST_DIM_BASE, offset: 0.44 });
dimension([xDimV1, B1[1]], [xDimV1, C1[1]], "$l$", { ...ST_DIM_BASE, offset: -0.40 });

label("$A$", [A1[0] - 0.14, A1[1] + 0.14], { anchor: "above-left", size: 8.5, color: "#000000" });
label("$B$", [B1[0] - 0.14, B1[1] + 0.14], { anchor: "above-left", size: 8.5, color: "#000000" });
label("$C$", [C1[0] - 0.14, C1[1] - 0.35], { anchor: "left", size: 8.5, color: "#000000" });
label("$F$", [C1[0] - 0.58, C1[1] - 0.12], { anchor: "below", size: 8.5, color: "#8c3824" });
label("$O_A$", [A1[0] - rH - lenF1 * 0.5, A1[1] - 0.10], { anchor: "below", size: 8.5, color: "#1f4e8c" });
label("$V_A$", [A1[0] + 0.10, A1[1] + rH + lenF1 * 0.6], { anchor: "right", size: 8.5, color: "#1f4e8c" });
label("$O_B$", [B1[0] + rH + lenF1 * 0.5, B1[1] - 0.10], { anchor: "below", size: 8.5, color: "#1f4e8c" });
label("$V_B$", [B1[0] - 0.10, B1[1] - rH - lenF1 * 0.6], { anchor: "left", size: 8.5, color: "#1f4e8c" });

// --- Sottostruttura destra: biella scarica DB ---
line(D2, B2, ST_BEAM);
circle(D2, rH, ST_HINGE);
circle(B2, rH, ST_HINGE);

line([D2[0] + 0.16, D2[1]], [B2[0] - 0.08, D2[1]], ST_THIN);
arcArrow(D2[0], D2[1], rAngle, 0, 30, {
  stroke: "#000000",
  width: 0.55,
  head: "both",
  headSize: 0.10,
  headAngle: 25
});

arrow([D2[0] - rH - fx, D2[1]], [D2[0] - rH, D2[1]], ST_REAC);
arrow([D2[0], D2[1] - rH - fy], [D2[0], D2[1] - rH], ST_REAC);
arrow(polar(lenAxEnd, 210, D2), polar(lenAxStart, 210, D2), ST_REAC);

arrow([B2[0] + rH + fx, B2[1]], [B2[0] + rH, B2[1]], ST_REAC);
arrow([B2[0], B2[1] + rH + fy], [B2[0], B2[1] + rH], ST_REAC);
arrow(polar(lenAxEnd, 30, B2), polar(lenAxStart, 30, B2), ST_REAC);

label("$D$", [D2[0] - 0.02, D2[1] + 0.15], { anchor: "above", size: 8.5, color: "#000000" });
label("$B$", [B2[0] - 0.12, B2[1] + 0.15], { anchor: "above-left", size: 8.5, color: "#000000" });
label("$30°$", polar(rAngle + 0.13, 15, D2), { anchor: "right", size: 8.5, color: "#000000" });
label("$O_D$", [D2[0] - rH - fx * 0.55, D2[1] + 0.10], { anchor: "above", size: 8.5, color: "#1f4e8c" });
label("$V_D$", [D2[0] + 0.10, D2[1] - rH - fy * 0.65], { anchor: "right", size: 8.5, color: "#1f4e8c" });
label("$O_B$", [B2[0] + rH + fx * 0.55, B2[1] - 0.10], { anchor: "below", size: 8.5, color: "#1f4e8c" });
label("$V_B$", [B2[0], B2[1] + rH + fy + 0.08], { anchor: "above", size: 8.5, color: "#1f4e8c" });
```)
