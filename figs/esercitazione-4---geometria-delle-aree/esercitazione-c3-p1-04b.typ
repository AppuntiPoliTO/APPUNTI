// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const S = 0.029;
const L = 120 * S;
const H = 60 * S;
const s = 10 * S;
const W = 2 * H - s;
const alphaDeg = 22.3;

const COL_BG = "#e6e6e6";
const COL_OUTLINE = "#000000";
const COL_G = "#8c3824";
const COL_CENTROIDAL = "#666666";
const COL_PRINCIPAL = "#1f4e8c";
const COL_EMPTY = "#555555";

const ST_PROFILE = { fill: COL_BG, stroke: COL_OUTLINE, width: 0.95, join: "miter" };
const ST_EMPTY = { fill: null, stroke: COL_EMPTY, width: 0.55, dash: [2.8, 1.8] };
const ST_AXIS_DASH = { stroke: COL_CENTROIDAL, width: 0.65, dash: [4.2, 2.2] };
const ST_AXIS_HEAD = { stroke: COL_CENTROIDAL, width: 0.65, head: "end", headSize: 0.14 };
const ST_PRINCIPAL = { stroke: COL_PRINCIPAL, width: 0.9, head: "end", headSize: 0.15 };

// --- Geometria del profilo e rettangoli vuoti ---
const zPts = [
  [W / 2, -L / 2],
  [W / 2, -L / 2 + s],
  [s / 2, -L / 2 + s],
  [s / 2, L / 2],
  [-W / 2, L / 2],
  [-W / 2, L / 2 - s],
  [-s / 2, L / 2 - s],
  [-s / 2, -L / 2]
];

rect(s / 2, -L / 2 + s, H - s, L - s, ST_EMPTY);
rect(-W / 2, -L / 2, H - s, L - s, ST_EMPTY);
polygon(zPts, ST_PROFILE);

// --- Assi baricentrici z_G e y_G ---
const zTail = [2.2, 0];
const zTip = [-2.48, 0];
const zHeadStart = [-2.32, 0];
line(zTail, zHeadStart, ST_AXIS_DASH);
arrow(zHeadStart, zTip, ST_AXIS_HEAD);

const yTail = [0, -2.08];
const yTip = [0, 2.18];
const yHeadStart = [0, 2.02];
line(yTail, yHeadStart, ST_AXIS_DASH);
arrow(yHeadStart, yTip, ST_AXIS_HEAD);

// --- Assi principali d'inerzia zeta, eta e angolo alpha ---
const rArc = 1.35;
arc(0, 0, rArc, 180, 180 + alphaDeg, { mode: "pie", fill: "#1f4e8c1a", stroke: null });
arcArrow(0, 0, rArc, 180, 180 + alphaDeg, { stroke: COL_PRINCIPAL, width: 0.65, headSize: 0.11 });

const zetaTail = polar(2.15, alphaDeg);
const zetaTip = polar(2.45, 180 + alphaDeg);
arrow(zetaTail, zetaTip, ST_PRINCIPAL);

const etaTail = polar(2.05, 270 + alphaDeg);
const etaTip = polar(2.15, 90 + alphaDeg);
arrow(etaTail, etaTip, ST_PRINCIPAL);

// --- Baricentro G e richiamo ---
const gElbow = [1.72, 1.05];
const gEnd = [1.95, 1.05];
polyline([[0, 0], gElbow, gEnd], { stroke: COL_G, width: 0.55 });
circle(0, 0, 0.065, { fill: COL_G, stroke: "white", width: 0.65 });

// --- Etichette ---
label("$z_G$", zTip, { anchor: "left", dx: -0.09, size: 8.5, color: COL_CENTROIDAL });
label("$y_G$", yTip, { anchor: "right", dx: 0.09, dy: -0.04, size: 8.5, color: COL_CENTROIDAL });
label("$zeta$", zetaTip, { anchor: "below-left", dx: -0.06, dy: -0.04, size: 9, color: COL_PRINCIPAL });
label("$eta$", etaTip, { anchor: "left", dx: -0.09, dy: 0.03, size: 9, color: COL_PRINCIPAL });
label("$alpha = 22.3°$", [-1.68, -0.32], { anchor: "left", dx: -0.04, size: 8.5, color: COL_PRINCIPAL });
label('$G(55, 60) "mm"$', gEnd, { anchor: "right", dx: 0.08, size: 8.5, color: COL_G });
label("$2$", [0.92, 1.18], { anchor: "center", size: 8.5, color: COL_EMPTY });
label("$3$", [-0.92, -1.18], { anchor: "center", size: 8.5, color: COL_EMPTY });
```)
