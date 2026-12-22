// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 6.8;
const a = 3.85;
const A = [0, 0];
const B = [L, 0];

const colLoad = "#8c3824";
const colReact = "#1f4e8c";

const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_MOMENT = { stroke: colLoad, width: 1.0, headSize: 0.14 };
const ST_REACT = { stroke: colReact, width: 1.0, headSize: 0.16 };
const ST_DIM = {
  extension: 0.12,
  gap: 0.08,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5, color: "#000000" }
};

// --- Trave AB ---
line(A, B, ST_BEAM);

// --- Coppia concentrata antioraria ---
arcArrow(a, 0, 0.28, -125, 125, ST_MOMENT);

// --- Reazioni vincolari effettive ---
const pVAStart = [0, 0.02];
const pVAEnd = [0, 1.02];
arrow(pVAStart, pVAEnd, ST_REACT);

const pVBStart = [L, 1.02];
const pVBEnd = [L, 0.02];
arrow(pVBStart, pVBEnd, ST_REACT);

// --- Quota totale ---
dimension(A, B, "$l$", { ...ST_DIM, offset: -0.62 });

// --- Etichette ---
label("$A$", A, { anchor: "left", dx: -0.12, size: 8.5, color: "#000000" });
label("$B$", B, { anchor: "right", dx: 0.12, size: 8.5, color: "#000000" });
label("$C$", [a + 0.02, 0.28], { anchor: "above", dy: 0.08, size: 8.5, color: colLoad });
label("$V_A$", mid(pVAStart, pVAEnd), { anchor: "right", dx: 0.10, size: 8.5, color: colReact });
label("$V_B$", mid(pVBStart, pVBEnd), { anchor: "left", dx: -0.10, size: 8.5, color: colReact });
```)
