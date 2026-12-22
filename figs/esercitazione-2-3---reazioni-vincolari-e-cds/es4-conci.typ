// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const x1 = 1.2;
const yA = 0.0;
const yTop = 2.8;
const xCut = 4.2;
const xD = 7.1;
const yBeam = 1.4;

const rLen = 0.90;
const fLen = 0.85;
const pLen = 1.05;
const axisLen = 1.30;
const mRad = 0.42;
const cutHalf = 0.14;

// --- Stili ---
const ST_FRAME = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_CUT = { stroke: "#000000", width: 0.6, cap: "butt" };
const ST_AXIS = { stroke: "#000000", width: 0.6, headSize: 0.14, headAngle: 24 };
const ST_REACT = { stroke: "#1f4e8c", width: 1.0, headSize: 0.17, headAngle: 24 };
const ST_LOAD = { stroke: "#8c3824", width: 1.0, headSize: 0.17, headAngle: 24 };
const ST_INT = { stroke: "#2d6a4f", width: 0.95, headSize: 0.16, headAngle: 24 };
const ST_NODE = { fill: "#000000", stroke: null };

const LBL_BLACK = { size: 8.5, color: "#000000" };
const LBL_REACT = { size: 8.5, color: "#1f4e8c" };
const LBL_LOAD = { size: 8.5, color: "#8c3824" };
const LBL_INT = { size: 8.5, color: "#2d6a4f" };

// --- Concio sinistro (tratto verticale A-B) ---
line(x1, yA, x1, yTop, ST_FRAME);
line(x1 - cutHalf, yTop, x1 + cutHalf, yTop, ST_CUT);
circle(x1, yA, 0.045, ST_NODE);

arrow([x1 - 0.55, yA], [x1 - 0.55, yA + axisLen], ST_AXIS);

arrow([x1, yA], [x1 + rLen, yA], ST_REACT);
arrow([x1, yA - rLen], [x1, yA], ST_REACT);

arrow([x1, yTop], [x1, yTop + fLen], ST_INT);
arrow([x1, yTop], [x1 + fLen, yTop], ST_INT);
arcArrow(x1, yTop, mRad, 125, 235, ST_INT);

// --- Concio destro (sbalzo D-C) ---
line(xCut, yBeam, xD, yBeam, ST_FRAME);
line(xCut, yBeam - cutHalf, xCut, yBeam + cutHalf, ST_CUT);
circle(xD, yBeam, 0.045, ST_NODE);

arrow([xD, yBeam + 0.52], [xD - axisLen, yBeam + 0.52], ST_AXIS);

arrow([xD, yBeam], [xD, yBeam - pLen], ST_LOAD);

arrow([xCut, yBeam], [xCut - fLen, yBeam], ST_INT);
arrow([xCut, yBeam], [xCut, yBeam + fLen], ST_INT);
arcArrow(xCut, yBeam, mRad, 325, 215, ST_INT);

// --- Etichette concio sinistro ---
label("$A$", [x1, yA], { ...LBL_BLACK, anchor: "above-right", dx: 0.25, dy: 0.25 });
label("$y$", [x1 - 0.55, yA + axisLen / 2], { ...LBL_BLACK, anchor: "left", dx: -0.25 });
label("$O_A$", [x1 + rLen / 2, yA], { ...LBL_REACT, anchor: "below", dy: -0.26 });
label("$V_A$", [x1, yA - rLen / 2], { ...LBL_REACT, anchor: "left", dx: -0.26 });
label("$N$", [x1, yTop + fLen], { ...LBL_INT, anchor: "above", dy: 0.25 });
label("$T$", [x1 + fLen, yTop], { ...LBL_INT, anchor: "right", dx: 0.25 });
label("$M_f$", polar(mRad, 180, [x1, yTop]), { ...LBL_INT, anchor: "left", dx: -0.26 });

// --- Etichette concio destro ---
label("$D$", [xD, yBeam], { ...LBL_BLACK, anchor: "above-right", dx: 0.25, dy: 0.25 });
label("$x'$", [xD - axisLen / 2, yBeam + 0.52], { ...LBL_BLACK, anchor: "above", dy: 0.25 });
label("$P$", [xD, yBeam - pLen / 2], { ...LBL_LOAD, anchor: "right", dx: 0.26 });
label("$N$", [xCut - fLen, yBeam], { ...LBL_INT, anchor: "left", dx: -0.25 });
label("$T$", [xCut, yBeam + fLen], { ...LBL_INT, anchor: "above", dy: 0.25 });
label("$M_f$", polar(mRad, 270, [xCut, yBeam]), { ...LBL_INT, anchor: "below", dy: -0.26 });
```)
