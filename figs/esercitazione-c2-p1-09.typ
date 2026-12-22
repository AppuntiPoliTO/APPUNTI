// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const L = 7.8;
const l = 3.1;
const qH = 0.92;
const wallHalf = 0.44;
const hatchDepth = 0.20;
const nArrows = 7;

// --- Stili ---
const ST_FRAME = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_HATCH = { stroke: "#000000", width: 0.6, cap: "round" };
const ST_LOAD_BAR = { stroke: "#8c3824", width: 0.9, cap: "round" };
const ST_LOAD_ARROW = { stroke: "#8c3824", width: 0.9, headSize: 0.16, headAngle: 24 };
const ST_DIM = { stroke: "#000000", width: 0.6, extension: 0.12, gap: 0.08, headSize: 0.13 };

const LBL_BLACK = { size: 9, color: "#000000" };
const LBL_LOAD = { size: 9, color: "#8c3824" };

// --- Incastro in A e trave ---
for (const y of linspace(-wallHalf + 0.05, wallHalf - 0.05, 6)) {
  line(0, y, -hatchDepth, y - hatchDepth, ST_HATCH);
}
line(0, -wallHalf, 0, wallHalf, ST_FRAME);
line(0, 0, L, 0, ST_FRAME);

// --- Carico distribuito q ---
line(l, qH, L, qH, ST_LOAD_BAR);
for (const x of linspace(l, L, nArrows)) {
  arrow([x, qH], [x, 0], ST_LOAD_ARROW);
}

// --- Quote ---
dimension([0, 0], [l, 0], "$l$", { ...ST_DIM, offset: -0.78, labelOpts: LBL_BLACK });
dimension([0, 0], [L, 0], "$L$", { ...ST_DIM, offset: -1.48, labelOpts: LBL_BLACK });

// --- Etichette ---
label("$A$", [0, 0], { ...LBL_BLACK, anchor: "above-right", dx: 0.25, dy: 0.25 });
label("$q$", [(l + L) / 2, qH], { ...LBL_LOAD, anchor: "above", dy: 0.25 });
```)
