// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const y0 = 0;
const xA = 1.45;
const l = 6.45;
const xB = xA + l;
const a = 2.45;
const xP = xB - a;

const lenH = 1.15;
const lenV = 1.45;
const lenF = 1.45;
const rM = 0.42;
const rC = 0.42;

const C_BEAM = "#000000";
const C_LOAD = "#8c3824";
const C_REACT = "#1f4e8c";

const ST_BEAM = { stroke: C_BEAM, width: 1.2 };
const ST_LOAD = { stroke: C_LOAD, width: 1.0, head: "end", headSize: 0.17 };
const ST_REACT = { stroke: C_REACT, width: 1.0, head: "end", headSize: 0.17 };
const ST_DIM = {
  stroke: C_BEAM,
  width: 0.55,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.12,
  labelOpts: { size: 8.5, color: C_BEAM }
};

// --- Asta ---
line([xA, y0], [xB, y0], ST_BEAM);

// --- Quote ---
dimension([xA, y0], [xP, y0], "$l - a$", { ...ST_DIM, offset: 0.78 });
dimension([xP, y0], [xB, y0], "$a$", { ...ST_DIM, offset: 0.78 });

// --- Reazioni di incastro ---
arrow([xA - lenH, y0], [xA, y0], ST_REACT);
arrow([xA, y0 - lenV], [xA, y0], ST_REACT);
arcArrow(xA, y0, rM, -78, 108, { stroke: C_REACT, width: 1.0, head: "end", headSize: 0.16 });

// --- Carichi attivi ---
arrow([xP, y0 - lenF], [xP, y0], ST_LOAD);
arcArrow(xP, y0, rC, -78, 108, { stroke: C_LOAD, width: 1.0, head: "end", headSize: 0.16 });

// --- Etichette ---
label("$A$", [xA - 0.14, y0 - 0.14], { anchor: "below-left", size: 8.5, color: C_BEAM });
label("$P$", [xP - 0.14, y0 - 0.14], { anchor: "below-left", size: 8.5, color: C_BEAM });

label("$O_A$", [xA - lenH * 0.52, y0 + 0.14], { anchor: "above", size: 8.5, color: C_REACT });
label("$V_A$", [xA - 0.14, y0 - lenV * 0.62], { anchor: "left", size: 8.5, color: C_REACT });
label("$M_A$", [xA + rM + 0.10, y0 - 0.24], { anchor: "right", size: 8.5, color: C_REACT });

label("$F$", [xP - 0.14, y0 - lenF * 0.62], { anchor: "left", size: 8.5, color: C_LOAD });
label("$C$", [xP + rC + 0.10, y0 - 0.24], { anchor: "right", size: 8.5, color: C_LOAD });
```)
