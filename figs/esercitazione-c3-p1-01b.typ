// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const s = 0.68 / 100;
const a = 100 * s;
const b = 400 * s;
const c = 150 * s;
const h = 500 * s;

const G = [-125 * s, 200 * s];
const alpha = -24.42;
const angZeta = 180 + alpha;
const angEta = 90 + alpha;
const rArc = 1.35;
const lblSize = 8.5;

const ST_SEC = { fill: "#e6e6e6", stroke: "#000000", width: 1.15, join: "miter" };
const ST_AUX = { stroke: "#000000", width: 0.75, headSize: 0.14 };
const ST_CEN_LINE = { stroke: "#666666", width: 0.75, dash: "dashed" };
const ST_CEN_HEAD = { stroke: "#666666", width: 0.75, headSize: 0.13 };
const ST_PRIN = { stroke: "#1f4e8c", width: 0.95, headSize: 0.15 };

// --- Sezione a L ---
polygon([
  [0, 0],
  [0, h],
  [-c, h],
  [-c, a],
  [-b, a],
  [-b, 0]
], ST_SEC);

// --- Settore arco angolo ---
arc(G[0], G[1], rArc, angZeta, 180, { mode: "pie", fill: "#1f4e8c18", stroke: null });

// --- Assi ausiliari z, y ---
const zTip = [-b - 0.73, 0];
const yTip = [0, h + 0.55];
arrow([0, 0], zTip, ST_AUX);
arrow([0, 0], yTip, ST_AUX);

// --- Assi baricentrici z_G, y_G ---
const zGStart = [0.50, G[1]];
const zGTip = [-b - 0.58, G[1]];
line(zGStart, vadd(zGTip, [0.14, 0]), ST_CEN_LINE);
arrow(vadd(zGTip, [0.18, 0]), zGTip, ST_CEN_HEAD);

const yGStart = [G[0], -0.35];
const yGTip = [G[0], h + 0.48];
line(yGStart, vadd(yGTip, [0, -0.14]), ST_CEN_LINE);
arrow(vadd(yGTip, [0, -0.18]), yGTip, ST_CEN_HEAD);

// --- Assi principali d'inerzia zeta, eta ---
const zetaTail = polar(1.45, angZeta - 180, G);
const zetaTip = polar(2.35, angZeta, G);
line(zetaTail, G, { stroke: "#1f4e8c", width: 0.95 });
arrow(G, zetaTip, ST_PRIN);

const etaTail = polar(1.70, angEta - 180, G);
const etaTip = polar(2.55, angEta, G);
line(etaTail, G, { stroke: "#1f4e8c", width: 0.95 });
arrow(G, etaTip, ST_PRIN);

// --- Arco quota angolo alpha ---
arcArrow(G[0], G[1], rArc, 180, angZeta, { stroke: "#1f4e8c", width: 0.75, headSize: 0.12 });

// --- Baricentro G ---
circle(G, 0.068, { fill: "#8c3824", stroke: "white", width: 0.7 });

// --- Etichette ---
label("$z$", vadd(zTip, [0.05, 0]), { anchor: "below", dy: -0.09, size: lblSize });
label("$y$", vadd(yTip, [0, -0.07]), { anchor: "left", dx: -0.09, size: lblSize });

label("$z_G$", vadd(zGTip, [0.05, 0]), { anchor: "below", dy: -0.09, size: lblSize, color: "#444444" });
label("$y_G$", vadd(yGTip, [0, -0.04]), { anchor: "left", dx: -0.09, size: lblSize, color: "#444444" });

label("$zeta$", zetaTip, { anchor: "above-left", dx: -0.05, dy: 0.04, size: 9, color: "#1f4e8c" });
label("$eta$", etaTip, { anchor: "above-right", dx: 0.05, dy: 0.02, size: 9, color: "#1f4e8c" });
label("$alpha = -24.42 degree$", [-2.32, 1.70], { anchor: "left", size: lblSize, color: "#1f4e8c" });

label("$G$", polar(0.20, -62, G), { anchor: "below-right", dx: 0.02, dy: -0.02, size: 9, color: "#8c3824" });
label('$G(125, 200) " mm"$', [-2.90, 3.15], { anchor: "right", size: lblSize, color: "#8c3824" });
```)
