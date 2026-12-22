// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 5.1;
const h = 3.05;
const gap = 2.7;

const xA = 0;
const xM1 = xA + l / 2;
const xC1 = xA + l;
const xC2 = xC1 + gap;
const xM2 = xC2 + l / 2;
const xE = xC2 + l;

const yBase = 0;
const yTop = h;

const Lh = 0.85;
const Lv = 0.76;
const yLoadTop = yTop + 0.85;

const BLACK = "#000000";
const RED = "#8c3824";
const BLUE = "#1f4e8c";
const FONT_SIZE = 8.5;

const ST_FRAME = { stroke: BLACK, width: 1.2 };
const ST_LOAD = { stroke: RED, width: 1.0, headSize: 0.16 };
const ST_REAC = { stroke: BLUE, width: 1.0, headSize: 0.16 };
const ST_DIM = {
  extension: 0.12,
  headSize: 0.12,
  stroke: BLACK,
  width: 0.55,
  labelOpts: { size: FONT_SIZE, color: BLACK }
};

// --- Semitelai ABC e CDE ---
polyline([[xA, yBase], [xA, yTop], [xC1, yTop]], ST_FRAME);
polyline([[xC2, yTop], [xE, yTop], [xE, yBase]], ST_FRAME);

for (const pt of [[xA, yBase], [xC1, yTop], [xC2, yTop], [xE, yBase]]) {
  circle(pt, 0.042, { fill: BLACK, stroke: null });
}

// --- Carichi risultanti ql ---
for (const xM of [xM1, xM2]) {
  arrow([xM, yLoadTop], [xM, yTop + 0.05], ST_LOAD);
  label("$q l$", [xM, yLoadTop], { anchor: "above", dy: 0.08, size: FONT_SIZE, color: RED });
}

// --- Reazioni esterne in A ed E ---
arrow([xA + 0.06, yBase], [xA + 0.06 + Lh, yBase], ST_REAC);
label("$O_A$", [xA + 0.06 + Lh, yBase], { anchor: "right", dx: 0.08, size: FONT_SIZE, color: BLUE });

arrow([xA, yBase - 0.06 - Lv], [xA, yBase - 0.06], ST_REAC);
label("$V_A$", [xA, yBase - 0.06 - Lv / 2], { anchor: "left", dx: -0.10, size: FONT_SIZE, color: BLUE });

arrow([xE - 0.06, yBase], [xE - 0.06 - Lh, yBase], ST_REAC);
label("$O_E$", [xE - 0.06 - Lh, yBase], { anchor: "left", dx: -0.08, size: FONT_SIZE, color: BLUE });

arrow([xE, yBase - 0.06 - Lv], [xE, yBase - 0.06], ST_REAC);
label("$V_E$", [xE, yBase - 0.06 - Lv / 2], { anchor: "right", dx: 0.10, size: FONT_SIZE, color: BLUE });

// --- Reazioni interne in C ---
arrow([xC1 + 0.06 + Lh, yTop], [xC1 + 0.06, yTop], ST_REAC);
label("$O_C$", [xC1 + 0.06 + 0.52 * Lh, yTop], { anchor: "above", dy: 0.10, size: FONT_SIZE, color: BLUE });

arrow([xC2 - 0.06 - Lh, yTop], [xC2 - 0.06, yTop], ST_REAC);
label("$O_C$", [xC2 - 0.06 - 0.52 * Lh, yTop], { anchor: "above", dy: 0.10, size: FONT_SIZE, color: BLUE });

// --- Quote ---
dimension([xA, yBase], [xA, yTop], "$h$", {
  ...ST_DIM,
  offset: 0.70,
  gap: 0.08
});
dimension([xA, yBase], [xM1, yBase], "$l/2$", {
  ...ST_DIM,
  offset: -1.10,
  gap: 0.90
});
dimension([xC2, yBase], [xE, yBase], "$l$", {
  ...ST_DIM,
  offset: -1.10,
  gap: 0.90
});

// --- Etichette nodi ---
label("$A$", [xA, yBase], { anchor: "above-right", dx: 0.12, dy: 0.12, size: FONT_SIZE, color: BLACK });
label("$B$", [xA, yTop], { anchor: "below-right", dx: 0.12, dy: -0.12, size: FONT_SIZE, color: BLACK });
label("$C$", [xC1, yTop], { anchor: "below", dy: -0.12, size: FONT_SIZE, color: BLACK });
label("$C$", [xC2, yTop], { anchor: "below", dy: -0.12, size: FONT_SIZE, color: BLACK });
label("$D$", [xE, yTop], { anchor: "below-left", dx: -0.12, dy: -0.12, size: FONT_SIZE, color: BLACK });
label("$E$", [xE, yBase], { anchor: "above-left", dx: -0.12, dy: 0.12, size: FONT_SIZE, color: BLACK });
```)
