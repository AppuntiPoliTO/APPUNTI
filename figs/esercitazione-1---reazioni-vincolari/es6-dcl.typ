// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 3.8;
const qH = 0.36;
const QLen = 0.58;
const fLen = 0.54;
const vLen = 0.58;
const oLen = 0.68;
const nodeR = 0.045;
const yDimBottom = -vLen - 0.06;

const ST_FRAME = { stroke: "#000000", width: 1.2, join: "miter" };
const ST_LOAD = { stroke: "#8c3824", width: 0.9, headSize: 0.15, headAngle: 25 };
const ST_PROFILE = { stroke: "#8c3824", width: 0.65, dash: "dashed" };
const ST_REAC = { stroke: "#1f4e8c", width: 1.0, headSize: 0.15, headAngle: 25 };
const ST_NODE = { stroke: "#000000", width: 0.85, fill: "white" };

// --- Quote ---
dimension([0, 0], [0, L], "$l$", {
  offset: 0.65,
  gap: 0.16,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

dimension([0, yDimBottom], [L, yDimBottom], "$l$", {
  offset: -0.45,
  gap: 0.06,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

dimension([L, L], [L, L / 2], "$l/2$", {
  offset: 0.65,
  gap: 0.14,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

// --- Profilo carico distribuito ---
polyline([[0, L], [0, L + qH], [L, L + qH], [L, L]], ST_PROFILE);

// --- Portale e nodi ---
polyline([[0, 0], [0, L], [L, L], [L, L / 2]], ST_FRAME);
circle(0, 0, nodeR, ST_NODE);
circle(L, L / 2, nodeR, ST_NODE);

// --- Carichi ---
arrow([L / 2, L + QLen], [L / 2, L + 0.03], ST_LOAD);
arrow([L + fLen, L], [L + 0.04, L], ST_LOAD);

// --- Reazioni vincolari ---
arrow([0.05, 0], [oLen, 0], ST_REAC);
arrow([0, -vLen], [0, -0.05], ST_REAC);
arrow([L, L / 2 - vLen], [L, L / 2 - 0.05], ST_REAC);

// --- Etichette ---
label("$A$", [0, 0], { anchor: "above-left", dx: -0.10, dy: 0.08, size: 9 });
label("$B$", [L, L / 2], { anchor: "above-left", dx: -0.12, dy: 0.06, size: 9 });
label("$Q = q l$", [L / 2, L + QLen], { anchor: "above", dy: 0.08, size: 8.5, color: "#8c3824" });
label("$F$", [L + 0.30, L], { anchor: "above", dy: 0.12, size: 8.5, color: "#8c3824" });
label("$O_A$", [0.40, 0], { anchor: "above", dy: 0.10, size: 8.5, color: "#1f4e8c" });
label("$V_A$", [0, -0.34], { anchor: "right", dx: 0.12, size: 8.5, color: "#1f4e8c" });
label("$V_B$", [L, L / 2 - 0.34], { anchor: "left", dx: -0.12, size: 8.5, color: "#1f4e8c" });
```)
