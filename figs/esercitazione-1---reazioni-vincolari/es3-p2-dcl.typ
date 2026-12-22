// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const y0 = 0;
const xA = 1.35;
const l = 6.30;
const xB = xA + l;
const a = 2.25;
const c = 1.85;
const x1 = xA + a;
const x2 = xB - c;

const lenV = 1.30;
const lenF2 = 1.35;
const lenH = 1.15;
const rM = 0.50;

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

// --- Trave ---
line([xA, y0], [xB, y0], ST_BEAM);

// --- Carichi attivi ---
arrow([x1 + lenH, y0], [x1, y0], ST_LOAD);
arcArrow(x1, y0, rM, 20, 160, { stroke: C_LOAD, width: 1.0, head: "end", headSize: 0.16 });
arrow([x2, y0 + lenF2], [x2, y0], ST_LOAD);

// --- Reazioni vincolari ---
arrow([xA - lenH, y0], [xA, y0], ST_REACT);
arrow([xA, y0], [xA, y0 + lenV], ST_REACT);
arrow([xB, y0], [xB, y0 + lenV], ST_REACT);

// --- Quote ---
dimension([xA, y0], [x1, y0], "$a$", { ...ST_DIM, offset: -0.85 });
dimension([x2, y0], [xB, y0], "$c$", { ...ST_DIM, offset: -0.85 });
dimension([xA, y0], [xB, y0], "$l$", { ...ST_DIM, offset: -1.55 });

// --- Etichette ---
label("$A$", [xA - 0.14, y0 - 0.14], { anchor: "below-left", size: 8.5, color: C_BEAM });
label("$B$", [xB + 0.14, y0], { anchor: "right", size: 8.5, color: C_BEAM });

label("$F_1$", [x1 + lenH * 0.5, y0 - 0.14], { anchor: "below", size: 8.5, color: C_LOAD });
label('$M_("tr")$', [x1, y0 + rM + 0.12], { anchor: "above", size: 8.5, color: C_LOAD });
label("$F_2$", [x2 + 0.12, y0 + lenF2 * 0.55], { anchor: "right", size: 8.5, color: C_LOAD });

label("$O_A$", [xA - lenH * 0.5, y0 + 0.14], { anchor: "above", size: 8.5, color: C_REACT });
label("$V_A$", [xA + 0.12, y0 + lenV * 0.55], { anchor: "right", size: 8.5, color: C_REACT });
label("$V_B$", [xB + 0.12, y0 + lenV * 0.55], { anchor: "right", size: 8.5, color: C_REACT });
```)
