// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 1.60;
const xB2 = 2 * L + 1.85;
const xD = xB2 + L;
const rLen = 0.58;
const fLen = 0.68;
const nodeR = 0.045;
const yBot = -rLen - 0.06;

const ST_BAR = { stroke: "#000000", width: 1.2, cap: "round", join: "round" };
const ST_LOAD = { stroke: "#8c3824", width: 1.0, headSize: 0.15, headAngle: 25 };
const ST_REAC = { stroke: "#1f4e8c", width: 1.0, headSize: 0.14, headAngle: 25 };
const ST_NODE = { stroke: "#000000", width: 0.85, fill: "white" };
const ST_PROJ = { stroke: "#444444", width: 0.45, dash: "dotted" };

// --- Linee di proiezione ---
line([L, L - 0.10], [L, yBot - 0.05], ST_PROJ);
line([2 * L, 2 * L - 0.10], [2 * L, yBot - 0.05], ST_PROJ);
line([L - rLen - 0.08, L], [-0.18, L], ST_PROJ);

line([xB2, L - rLen - 0.08], [xB2, yBot - 0.05], ST_PROJ);
line([xB2 + rLen + 0.08, L], [xD + 0.18, L], ST_PROJ);

// --- Quote ---
dimension([0, 0], [0, L], "$l$", {
  offset: 0.60,
  gap: 0.18,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

dimension([0, yBot], [L, yBot], "$l$", {
  offset: -0.45,
  gap: 0.05,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

dimension([L, yBot], [2 * L, yBot], "$l$", {
  offset: -0.45,
  gap: 0.05,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

dimension([xB2, yBot], [xD, yBot], "$l$", {
  offset: -0.45,
  gap: 0.05,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

dimension([xD, L], [xD, 0], "$l$", {
  offset: 0.60,
  gap: 0.18,
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5 }
});

// --- Sottostruttura ABC ---
line([0, 0], [2 * L, 2 * L], ST_BAR);
circle(0, 0, nodeR, ST_NODE);
circle(L, L, nodeR, ST_NODE);
circle(2 * L, 2 * L, nodeR, ST_NODE);

arrow([2 * L, 2 * L + fLen], [2 * L, 2 * L + 0.05], ST_LOAD);
arrow([0.05, 0], [0.65, 0], ST_REAC);
arrow([0, -rLen], [0, -0.05], ST_REAC);
arrow([L - 0.05, L], [L - rLen, L], ST_REAC);
arrow([L, L + 0.05], [L, L + rLen], ST_REAC);

// --- Sottostruttura BD ---
line([xB2, L], [xD, 0], ST_BAR);
circle(xB2, L, nodeR, ST_NODE);
circle(xD, 0, nodeR, ST_NODE);

arrow([xB2 + 0.05, L], [xB2 + rLen, L], ST_REAC);
arrow([xB2, L - 0.05], [xB2, L - rLen], ST_REAC);
arrow([xD - 0.05, 0], [xD - 0.65, 0], ST_REAC);
arrow([xD, -rLen], [xD, -0.05], ST_REAC);

// --- Etichette ---
label("$A$", [0, 0], { anchor: "above-left", dx: -0.09, dy: 0.08, size: 9 });
label("$B$", [L, L], { anchor: "below-right", dx: 0.10, dy: -0.08, size: 9 });
label("$C$", [2 * L, 2 * L], { anchor: "above-left", dx: -0.09, dy: 0.04, size: 9 });
label("$F$", [2 * L, 2 * L + 0.40], { anchor: "right", dx: 0.11, size: 9, color: "#8c3824" });
label("$O_A$", [0.38, 0], { anchor: "above", dy: 0.10, size: 8.5, color: "#1f4e8c" });
label("$V_A$", [0, -0.34], { anchor: "right", dx: 0.11, size: 8.5, color: "#1f4e8c" });
label("$O_B$", [L - 0.36, L], { anchor: "above", dy: 0.09, size: 8.5, color: "#1f4e8c" });
label("$V_B$", [L, L + rLen], { anchor: "above", dy: 0.08, size: 8.5, color: "#1f4e8c" });

label("$B$", [xB2, L], { anchor: "above-left", dx: -0.10, dy: 0.08, size: 9 });
label("$D$", [xD, 0], { anchor: "above-right", dx: 0.10, dy: 0.08, size: 9 });
label("$O_B$", [xB2 + 0.36, L], { anchor: "above", dy: 0.09, size: 8.5, color: "#1f4e8c" });
label("$V_B$", [xB2, L - 0.34], { anchor: "left", dx: -0.11, size: 8.5, color: "#1f4e8c" });
label("$O_D$", [xD - 0.65, 0], { anchor: "left", dx: -0.08, size: 8.5, color: "#1f4e8c" });
label("$V_D$", [xD, -0.34], { anchor: "right", dx: 0.11, size: 8.5, color: "#1f4e8c" });
```)
