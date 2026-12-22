// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 1.85;
const gap = 2.60;
const yBeam = 0;

const xA = 0;
const xP1 = xA + 2 * l;
const xP2 = xP1 + gap;
const xB = xP2 + l;
const xM = xB + l;
const xC = xM + l;

const Lh = 0.85;
const yGapH = 0.05;
const yVertBot = 0.06;
const yVertTop = 1.00;
const yDim = -0.75;

const BLACK = "#000000";
const RED = "#8c3824";
const BLUE = "#1f4e8c";
const FONT_SIZE = 8.5;

const ST_BEAM = { stroke: BLACK, width: 1.2 };
const ST_LOAD = { stroke: RED, width: 1.0, headSize: 0.16 };
const ST_REAC = { stroke: BLUE, width: 1.0, headSize: 0.16 };
const ST_DIM = {
  offset: yDim,
  extension: 0.12,
  gap: 0.08,
  headSize: 0.12,
  stroke: BLACK,
  width: 0.55,
  labelOpts: { size: FONT_SIZE, color: BLACK }
};

// --- Strutture principali ---
line([xA, yBeam], [xP1, yBeam], ST_BEAM);
line([xP2, yBeam], [xC, yBeam], ST_BEAM);

for (const xNode of [xA, xP1, xP2, xB, xC]) {
  circle([xNode, yBeam], 0.042, { fill: BLACK, stroke: null });
}
circle([xM, yBeam], 0.032, { fill: BLACK, stroke: null });

// --- Forze orizzontali ---
arrow([xA - yGapH, yBeam], [xA - yGapH - Lh, yBeam], ST_LOAD);
label("$2 F$", [xA - yGapH - Lh, yBeam], { anchor: "left", dx: -0.10, size: FONT_SIZE, color: RED });

arrow([xP1 + yGapH, yBeam], [xP1 + yGapH + Lh, yBeam], ST_REAC);
label("$O_P$", [xP1 + yGapH + 0.58 * Lh, yBeam], { anchor: "above", dy: 0.10, size: FONT_SIZE, color: BLUE });

arrow([xP2 - yGapH, yBeam], [xP2 - yGapH - Lh, yBeam], ST_REAC);
label("$O_P$", [xP2 - yGapH - 0.58 * Lh, yBeam], { anchor: "above", dy: 0.10, size: FONT_SIZE, color: BLUE });

arrow([xC + yGapH, yBeam], [xC + yGapH + Lh, yBeam], ST_REAC);
label("$O_C$", [xC + yGapH + Lh, yBeam], { anchor: "right", dx: 0.10, size: FONT_SIZE, color: BLUE });

// --- Coppia antioraria M ---
const mCx = xP1 - 0.62;
const mR = 0.33;
arcArrow(mCx, yBeam, mR, -110, 110, ST_LOAD);
label("$M$", [mCx, yBeam + mR], { anchor: "above", dy: 0.08, size: FONT_SIZE, color: RED });

// --- Forze verticali ---
const vertForces = [
  { x: xA,  dir:  1, text: "$V_A$", color: BLUE, opts: ST_REAC },
  { x: xP1, dir: -1, text: "$V_P$", color: BLUE, opts: ST_REAC },
  { x: xP2, dir:  1, text: "$V_P$", color: BLUE, opts: ST_REAC },
  { x: xB,  dir:  1, text: "$V_B$", color: BLUE, opts: ST_REAC },
  { x: xM,  dir: -1, text: "$F$",   color: RED,  opts: ST_LOAD },
  { x: xC,  dir:  1, text: "$V_C$", color: BLUE, opts: ST_REAC }
];

for (const vf of vertForces) {
  const pStart = vf.dir > 0 ? [vf.x, yVertBot] : [vf.x, yVertTop];
  const pEnd   = vf.dir > 0 ? [vf.x, yVertTop] : [vf.x, yVertBot];
  arrow(pStart, pEnd, vf.opts);
  label(vf.text, [vf.x, yVertTop], { anchor: "above", dy: 0.08, size: FONT_SIZE, color: vf.color });
}

// --- Quote ---
const dims = [
  [xA,  xP1, "$2 l$"],
  [xP2, xB,  "$l$"],
  [xB,  xM,  "$l$"],
  [xM,  xC,  "$l$"]
];

for (const [x1, x2, text] of dims) {
  dimension([x1, yBeam], [x2, yBeam], text, ST_DIM);
}

// --- Etichette nodi ---
const nodes = [
  { x: xA,  text: "$A$", anchor: "below-right", dx:  0.10 },
  { x: xP1, text: "$P$", anchor: "below-right", dx:  0.10 },
  { x: xP2, text: "$P$", anchor: "below-left",  dx: -0.10 },
  { x: xB,  text: "$B$", anchor: "below-right", dx:  0.10 },
  { x: xC,  text: "$C$", anchor: "below-left",  dx: -0.10 }
];

for (const n of nodes) {
  label(n.text, [n.x, yBeam], { anchor: n.anchor, dx: n.dx, dy: -0.10, size: FONT_SIZE, color: BLACK });
}
```)
