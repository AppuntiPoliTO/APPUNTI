// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 2.15;
const h = 1.25;
const A = [0, 0];
const C = [l, 0];
const D = [l, h];
const B = [3 * l, h];
const B0 = [3 * l, 0];

const colLoad = "#8c3824";
const colReact = "#1f4e8c";

const ST_BEAM = { stroke: "#000000", width: 1.2, join: "miter", cap: "butt" };
const ST_GUIDE = { stroke: "#444444", width: 0.45, dash: "dotted" };
const ST_FORCE = { stroke: colLoad, width: 1.0, headSize: 0.16 };
const ST_REACT = { stroke: colReact, width: 1.0, headSize: 0.16 };
const ST_DIM = {
  extension: 0.12,
  gap: 0.06,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5, color: "#000000" }
};

// --- Linee di proiezione e quote ---
line(B, B0, ST_GUIDE);
dimension(A, C, "$l$", { ...ST_DIM, offset: -0.60 });
dimension(C, B0, "$2 l$", { ...ST_DIM, offset: -0.60 });
dimension(C, D, "$h$", { ...ST_DIM, offset: 0.55 });

// --- Struttura a gradino ---
polyline([A, C, D, B], ST_BEAM);

// --- Forza esterna ---
const pFStart = [l + 0.02, 0];
const pFEnd = [l + 1.38, 0];
arrow(pFStart, pFEnd, ST_FORCE);

// --- Reazioni vincolari ---
const pVAStart = [0, 0.02];
const pVAEnd = [0, 0.92];
arrow(pVAStart, pVAEnd, ST_REACT);

const pOBStart = [3 * l + 0.02, h];
const pOBEnd = [3 * l + 0.92, h];
arrow(pOBStart, pOBEnd, ST_REACT);

const pVBStart = [3 * l, h + 0.02];
const pVBEnd = [3 * l, h + 0.92];
arrow(pVBStart, pVBEnd, ST_REACT);

// --- Etichette ---
label("$A$", A, { anchor: "left", dx: -0.12, size: 8.5, color: "#000000" });
label("$B$", B, { anchor: "below-left", dx: -0.10, dy: -0.10, size: 8.5, color: "#000000" });

label("$F$", mid(pFStart, pFEnd), { anchor: "above", dy: 0.10, size: 8.5, color: colLoad });

label("$V_A$", mid(pVAStart, pVAEnd), { anchor: "right", dx: 0.10, size: 8.5, color: colReact });
label("$O_B$", mid(pOBStart, pOBEnd), { anchor: "above", dy: 0.10, size: 8.5, color: colReact });
label("$V_B$", mid(pVBStart, pVBEnd), { anchor: "left", dx: -0.10, size: 8.5, color: colReact });
```)
