// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 3.0;
const xA = 0.0;
const xB = l;
const xC = 2 * l;
const y0 = 0.0;

const lenOA = 1.25;
const lenVA = 1.80;
const c = 1.80;
const lenF = 1.80;
const yOB = y0 + 0.08;

const pA = [xA, y0];
const pB = [xB, y0];
const pC = [xC, y0];
const pRB = [xB - c, y0 + c];
const pVB = [xB, y0 + c];

const COL_BEAM = "#000000";
const COL_REACT = "#1f4e8c";
const COL_FORCE = "#8c3824";
const COL_DIM = "#222222";

const ST_REACT = { stroke: COL_REACT, width: 1.0, headSize: 0.16 };
const ST_REACT_DASH = { stroke: COL_REACT, width: 1.0, dash: "dashed", headSize: 0.16 };
const ST_GUIDE = { stroke: COL_REACT, width: 0.55, dash: "densely-dotted" };
const ST_DIM = { stroke: COL_DIM, width: 0.5, headSize: 0.12, extension: 0.12, gap: 0.06, labelOpts: { size: 8.5 } };

// --- Trave ---
line(pA, pC, { stroke: COL_BEAM, width: 1.2, cap: "round" });
circle(pA, 0.045, { fill: COL_BEAM, stroke: null });
circle(pB, 0.045, { fill: COL_BEAM, stroke: null });

// --- Linee di scomposizione ---
line(pRB, pVB, ST_GUIDE);
line(pRB, [xB - c, yOB], ST_GUIDE);

// --- Reazioni e forza ---
arrow([xA - lenOA, y0], [xA - 0.05, y0], ST_REACT);
arrow([xA, y0 + 0.04], [xA, y0 + lenVA], ST_REACT);

arrow(pB, pRB, ST_REACT);
arrow([xB, y0 + 0.04], pVB, ST_REACT_DASH);
arrow([xB, yOB], [xB - c, yOB], ST_REACT_DASH);

arrow([xC, y0 + lenF], [xC, y0 + 0.05], { stroke: COL_FORCE, width: 1.0, headSize: 0.16 });

// --- Quote ---
dimension(pA, pB, "$l$", { ...ST_DIM, offset: -0.82 });
dimension(pB, pC, "$l$", { ...ST_DIM, offset: -0.82 });
arcArrow(xB, y0, 0.72, 135, 180, { stroke: COL_DIM, width: 0.5, head: "both", headSize: 0.09 });

// --- Etichette ---
label("$A$", pA, { anchor: "below-left", dx: -0.08, dy: -0.08, size: 8.5 });
label("$B$", pB, { anchor: "below-right", dx: 0.08, dy: -0.08, size: 8.5 });

label("$O_A$", [xA - lenOA * 0.52, y0], { anchor: "above", dy: 0.10, size: 8.5, color: COL_REACT });
label("$V_A$", [xA, y0 + lenVA * 0.62], { anchor: "right", dx: 0.12, size: 8.5, color: COL_REACT });

label("$R_B$", perp(pB, pRB, -0.14, 0.52), { anchor: "above-right", size: 8.5, color: COL_REACT });
label("$V_B$", [xB, y0 + c * 0.62], { anchor: "right", dx: 0.12, size: 8.5, color: COL_REACT });
label("$O_B$", [xB - c * 0.52, y0], { anchor: "below", dy: -0.10, size: 8.5, color: COL_REACT });

label("$F$", [xC, y0 + lenF * 0.58], { anchor: "right", dx: 0.12, size: 8.5, color: COL_FORCE });
label("$45°$", polar(1.02, 157.5, pB), { anchor: "center", size: 8.5 });
```)
