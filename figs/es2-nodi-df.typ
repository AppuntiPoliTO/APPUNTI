// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const W = 7.0;
const H = 4.2;
const rNode = 0.075;
const lAlign = 2.15;
const lOrtho = 2.00;
const lXiPos = 2.58;
const lXiNeg = 2.48;
const lEta = 2.38;
const sRight = 0.28;

const C_ORTHO = "#2e6b3e";
const C_AXIS = "#666666";
const C_MAIN = "black";

const ST_AXIS = { stroke: C_AXIS, width: 0.55, dash: "dashed" };
const ST_AXIS_HEAD = { stroke: C_AXIS, width: 0.55, headSize: 0.12 };
const ST_FORCE = { stroke: C_MAIN, width: 1.0, headSize: 0.18 };
const ST_ORTHO = { stroke: C_ORTHO, width: 1.0, headSize: 0.18 };

const O = [0, 0];
const pAD = polar(lAlign, -135);
const pDE = polar(lAlign, 45);
const pBD = polar(lOrtho, -45);
const pXiNeg = polar(lXiNeg, -135);
const pXiPos = polar(lXiPos, 45);
const pEtaNeg = polar(lEta, -45);
const pEtaPos = polar(lEta, 135);

// --- Cornice invisibile (dimensioni target 7.0 x 4.2 cm, padding >= 0.25 cm) ---
rect(-W / 2, -H / 2, W, H, { stroke: null, fill: null });

// --- Assi locali tratteggiati e simbolo di angolo retto ---
line(pXiNeg, polar(lXiPos - 0.06, 45), ST_AXIS);
arrow(polar(lXiPos - 0.14, 45), pXiPos, ST_AXIS_HEAD);

line(pEtaNeg, polar(lEta - 0.06, 135), ST_AXIS);
arrow(polar(lEta - 0.14, 135), pEtaPos, ST_AXIS_HEAD);

const uXi = polar(1, 45);
const uEta = polar(1, 135);
polyline(
  [vmul(uXi, sRight), vadd(vmul(uXi, sRight), vmul(uEta, sRight)), vmul(uEta, sRight)],
  { stroke: C_AXIS, width: 0.55 }
);

// --- Aste / forze sul nodo D ---
arrow(O, pAD, ST_FORCE);
arrow(O, pDE, ST_FORCE);
arrow(O, pBD, ST_ORTHO);

// --- Nodo D ---
circle(O, rNode, { fill: "white", stroke: C_MAIN, width: 0.95 });

// --- Etichette ---
label("$D$", O, { anchor: "left", dx: -0.15, size: 8.5, color: C_MAIN });
label("$F_(A D)$", perp(O, pAD, -0.20, 0.62), { anchor: "above-left", size: 8.5, color: C_MAIN });
label("$F_(D E)$", perp(O, pDE, -0.20, 0.62), { anchor: "below-right", size: 8.5, color: C_MAIN });
label("$F_(B D)$", perp(O, pBD, 0.20, 0.62), { anchor: "above-right", size: 8.5, color: C_ORTHO });
label("$xi$", pXiPos, { anchor: "right", dx: 0.10, size: 8.5, color: C_AXIS });
label("$eta$", pEtaPos, { anchor: "left", dx: -0.10, size: 8.5, color: C_AXIS });
```)
