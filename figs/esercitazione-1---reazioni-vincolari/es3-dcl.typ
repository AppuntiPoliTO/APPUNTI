// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e geometria ---
const l = 1.5;
const A = [0, 0];
const C = [0, 2 * l];
const D = [3 * l, 2 * l];
const B = [3 * l, l];

const colLoad = "#8c3824";
const colReact = "#1f4e8c";

const ST_BEAM = { stroke: "#000000", width: 1.2, join: "miter", cap: "round" };
const ST_LOAD = { stroke: colLoad, width: 1.0, headSize: 0.16 };
const ST_REACT = { stroke: colReact, width: 1.0, headSize: 0.16 };
const ST_DIM = {
  extension: 0.12,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5, color: "#000000" }
};

// --- Struttura portale zoppo ---
polyline([A, C, D, B], ST_BEAM);

// --- Carichi esterni ---
const pF1Start = [-1.05, 2 * l];
const pF1End = [-0.02, 2 * l];
arrow(pF1Start, pF1End, ST_LOAD);

const pF2Start = [1.5 * l, 2 * l + 0.74];
const pF2End = [1.5 * l, 2 * l + 0.02];
arrow(pF2Start, pF2End, ST_LOAD);

// --- Reazioni vincolari ---
const pOAStart = [-0.90, 0];
const pOAEnd = [-0.02, 0];
arrow(pOAStart, pOAEnd, ST_REACT);

const pVAStart = [0, -0.88];
const pVAEnd = [0, -0.02];
arrow(pVAStart, pVAEnd, ST_REACT);

const pVBStart = [3 * l, l - 0.88];
const pVBEnd = [3 * l, l - 0.02];
arrow(pVBStart, pVBEnd, ST_REACT);

// --- Quote ---
dimension(C, D, "$3 l$", { ...ST_DIM, offset: 0.96, gap: 0.10 });
dimension(A, C, "$2 l$", { ...ST_DIM, offset: -0.52, gap: 0.08 });
dimension(B, D, "$l$", { ...ST_DIM, offset: -0.52, gap: 0.10 });

// --- Etichette ---
label("$A$", A, { anchor: "above-right", dx: 0.10, dy: 0.10, size: 8.5, color: "#000000" });
label("$B$", B, { anchor: "above-left", dx: -0.10, dy: 0.10, size: 8.5, color: "#000000" });

label("$F_1$", mid(pF1Start, pF1End), { anchor: "above", dy: 0.10, size: 8.5, color: colLoad });
label("$F_2$", mid(pF2Start, pF2End), { anchor: "right", dx: 0.10, size: 8.5, color: colLoad });

label("$O_A$", mid(pOAStart, pOAEnd), { anchor: "above", dy: 0.10, size: 8.5, color: colReact });
label("$V_A$", mid(pVAStart, pVAEnd), { anchor: "right", dx: 0.10, size: 8.5, color: colReact });
label("$V_B$", mid(pVBStart, pVBEnd), { anchor: "right", dx: 0.10, size: 8.5, color: colReact });
```)
