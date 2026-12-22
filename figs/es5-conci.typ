// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const xA = 1.35;
const xCut1 = 6.35;
const y1 = 3.15;

const xCut2 = 1.55;
const xC = 6.55;
const y2 = 0.85;

const rLen = 0.80;
const fLen = 0.80;
const mRad = 0.36;
const axisLen = 1.50;
const qH = 0.56;
const cutHalf = 0.13;

// --- Stili ---
const ST_FRAME = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_CUT = { stroke: "#000000", width: 0.6, cap: "butt" };
const ST_AXIS = { stroke: "#000000", width: 0.6, headSize: 0.14, headAngle: 24 };
const ST_REACT = { stroke: "#1f4e8c", width: 1.0, headSize: 0.17, headAngle: 24 };
const ST_LOAD_BAR = { stroke: "#8c3824", width: 0.9, cap: "round" };
const ST_LOAD_ARROW = { stroke: "#8c3824", width: 0.9, headSize: 0.15, headAngle: 24 };
const ST_INT = { stroke: "#2e6b3e", width: 0.95, headSize: 0.16, headAngle: 24 };
const ST_NODE = { fill: "#000000", stroke: null };

const LBL_BLACK = { size: 8.5, color: "#000000" };
const LBL_REACT = { size: 8.5, color: "#1f4e8c" };
const LBL_LOAD = { size: 8.5, color: "#8c3824" };
const LBL_INT = { size: 8.5, color: "#2e6b3e" };

// --- Tratto I (sopra, da incastro A lungo x) ---
line(xA, y1, xCut1, y1, ST_FRAME);
line(xCut1, y1 - cutHalf, xCut1, y1 + cutHalf, ST_CUT);
circle(xA, y1, 0.045, ST_NODE);

arrow([xA, y1 + 0.78], [xA + axisLen, y1 + 0.78], ST_AXIS);

arrow([xA, y1 - rLen], [xA, y1], ST_REACT);
arcArrow(xA, y1, mRad, 120, 240, ST_REACT);

arrow([xCut1, y1], [xCut1, y1 - fLen], ST_INT);
arcArrow(xCut1, y1, mRad, -55, 55, ST_INT);

// --- Tratto II (sotto, da estremo libero C lungo x') ---
line(xCut2, y2, xC, y2, ST_FRAME);
line(xCut2, y2 - cutHalf, xCut2, y2 + cutHalf, ST_CUT);
circle(xC, y2, 0.045, ST_NODE);

line(xCut2 + 0.12, y2 + qH, xC, y2 + qH, ST_LOAD_BAR);
for (const x of linspace(xCut2 + 0.42, xC, 6)) {
  arrow([x, y2 + qH], [x, y2], ST_LOAD_ARROW);
}

arrow([xC, y2 - 0.42], [xC - axisLen, y2 - 0.42], ST_AXIS);

arrow([xCut2, y2], [xCut2, y2 + fLen], ST_INT);
arcArrow(xCut2, y2, mRad, 325, 215, ST_INT);

// --- Etichette tratto I ---
label("$A$", [xA, y1], { ...LBL_BLACK, anchor: "above-right", dx: 0.25, dy: 0.25 });
label("$x$", [xA + axisLen / 2, y1 + 0.78], { ...LBL_BLACK, anchor: "above", dy: 0.25 });
label("$V_A$", [xA, y1 - rLen / 2], { ...LBL_REACT, anchor: "right", dx: 0.25 });
label("$M_A$", polar(mRad, 180, [xA, y1]), { ...LBL_REACT, anchor: "left", dx: -0.25 });
label("$T$", [xCut1, y1 - fLen / 2], { ...LBL_INT, anchor: "left", dx: -0.25 });
label("$M_f$", polar(mRad, 0, [xCut1, y1]), { ...LBL_INT, anchor: "right", dx: 0.25 });

// --- Etichette tratto II ---
label("$C$", [xC, y2], { ...LBL_BLACK, anchor: "right", dx: 0.26 });
label("$q$", [(xCut2 + 0.12 + xC) / 2, y2 + qH], { ...LBL_LOAD, anchor: "above", dy: 0.25 });
label("$x'$", [xC - axisLen / 2, y2 - 0.42], { ...LBL_BLACK, anchor: "below", dy: -0.25 });
label("$T$", [xCut2, y2 + fLen / 2], { ...LBL_INT, anchor: "left", dx: -0.25 });
label("$M_f$", polar(mRad, 270, [xCut2, y2]), { ...LBL_INT, anchor: "below", dy: -0.25 });
```)
