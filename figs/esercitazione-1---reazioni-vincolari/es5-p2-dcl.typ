// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const y0 = 0;
const l = 1.65;
const xP = 1.00;
const xQ = xP + 2 * l;
const xR = xQ + l;
const xQS = 9.00;
const yS = y0 + l;

const lenH = 0.80;
const lenV = 0.95;
const rC = 0.30;

const C_BEAM = "#000000";
const C_LOAD = "#8c3824";
const C_REACT = "#1f4e8c";

const ST_BEAM = { stroke: C_BEAM, width: 1.2 };
const ST_LOAD = { stroke: C_LOAD, width: 1.0, head: "end", headSize: 0.15 };
const ST_REACT = { stroke: C_REACT, width: 1.0, head: "end", headSize: 0.15 };
const ST_DIM = {
  stroke: C_BEAM,
  width: 0.55,
  extension: 0.12,
  gap: 0.06,
  headSize: 0.11,
  labelOpts: { size: 8.5, color: C_BEAM }
};

// --- Sottostruttura sinistra: asta PQR ---
line([xP, y0], [xR, y0], ST_BEAM);

dimension([xP, y0], [xQ, y0], "$2 l$", { ...ST_DIM, offset: -0.70 });
dimension([xQ, y0], [xR, y0], "$l$", { ...ST_DIM, offset: -0.70 });

arcArrow(xR, y0, rC, 85, -100, ST_LOAD);

arrow([xP - lenH, y0], [xP, y0], ST_REACT);
arrow([xP, y0], [xP, y0 + lenV], ST_REACT);
arrow([xQ - lenH, y0], [xQ, y0], ST_REACT);
arrow([xQ, y0], [xQ, y0 + lenV], ST_REACT);

label("$P$", [xP - 0.12, y0 - 0.12], { anchor: "below-left", size: 8.5, color: C_BEAM });
label("$Q$", [xQ + 0.12, y0 - 0.12], { anchor: "below-right", size: 8.5, color: C_BEAM });
label("$R$", [xR - 0.10, y0 + 0.14], { anchor: "above-left", size: 8.5, color: C_BEAM });
label("$C$", [xR + rC + 0.10, y0], { anchor: "right", size: 8.5, color: C_LOAD });

label("$O_P$", [xP - lenH * 0.52, y0 + 0.12], { anchor: "above", size: 8.5, color: C_REACT });
label("$V_P$", [xP + 0.12, y0 + lenV * 0.58], { anchor: "right", size: 8.5, color: C_REACT });
label("$O_Q$", [xQ - lenH * 0.52, y0 + 0.12], { anchor: "above", size: 8.5, color: C_REACT });
label("$V_Q$", [xQ + 0.12, y0 + lenV * 0.58], { anchor: "right", size: 8.5, color: C_REACT });

// --- Sottostruttura destra: asta QS ---
dimension([xQS, y0], [xQS, yS], "$l$", { ...ST_DIM, offset: -0.90 });

line([xQS, y0], [xQS, yS], ST_BEAM);

arcArrow(xQS, yS, rC, 200, 380, ST_LOAD);

arrow([xQS, y0], [xQS - lenH, y0], ST_REACT);
arrow([xQS, y0], [xQS, y0 - lenV], ST_REACT);
arrow([xQS - lenH, yS], [xQS, yS], ST_REACT);
arrow([xQS, yS], [xQS, yS + lenV], ST_REACT);

label("$Q$", [xQS + 0.12, y0 + 0.14], { anchor: "above-right", size: 8.5, color: C_BEAM });
label("$S$", [xQS - 0.12, yS + 0.14], { anchor: "above-left", size: 8.5, color: C_BEAM });
label("$C$", [xQS + rC + 0.10, yS - 0.20], { anchor: "right", size: 8.5, color: C_LOAD });

label("$O_Q$", [xQS - lenH * 0.52, y0 + 0.12], { anchor: "above", size: 8.5, color: C_REACT });
label("$V_Q$", [xQS + 0.12, y0 - lenV * 0.55], { anchor: "right", size: 8.5, color: C_REACT });
label("$O_S$", [xQS - lenH - 0.08, yS], { anchor: "left", size: 8.5, color: C_REACT });
label("$V_S$", [xQS + 0.12, yS + lenV * 0.58], { anchor: "right", size: 8.5, color: C_REACT });
```)
