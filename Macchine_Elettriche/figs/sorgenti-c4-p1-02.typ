// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const O = [0, 0];
const L1 = 4.4;
const L2 = 3.5;
const deg1 = 90;
const deg2 = 120;
const rArc = 1.25;

const P1 = polar(L1, deg1, O);
const P2 = polar(L2, deg2, O);

// --- Stili e palette ---
const C_BLACK = "#000000";
const C_BLUE = "#1f4e8c";
const C_RED = "#8c3824";
const C_GRAY = "#666666";

const ARROW_HEAD = { head: "end", headSize: 0.14, headAngle: 24 };

// --- Livello 1: Arco orario da V'_12 a V''_12 (330 gradi) ---
arcArrow(0, 0, rArc, 90, -234, {
  stroke: C_GRAY,
  width: 0.75,
  ...ARROW_HEAD
});

// --- Livello 2: Fasori ---
arrow(O, P1, { stroke: C_BLUE, width: 1.0, ...ARROW_HEAD });
arrow(O, P2, { stroke: C_RED, width: 1.0, ...ARROW_HEAD });

// --- Livello 3: Etichette ---
label("$overline(V)'_(1 2)$", P1, {
  anchor: "above",
  dy: 0.18,
  size: 9,
  color: C_BLUE
});

label("$overline(V)''_(1 2)$", P2, {
  anchor: "above-left",
  dx: -0.16,
  dy: 0.10,
  size: 9,
  color: C_RED
});

label("$330 degree$", polar(rArc + 0.24, 145), {
  anchor: "left",
  dx: -0.10,
  size: 9,
  color: C_BLACK
});

label("$beta$", polar(rArc + 0.22, -45), {
  anchor: "below-right",
  dx: 0.04,
  dy: -0.04,
  size: 9,
  color: C_BLACK
});
```)
