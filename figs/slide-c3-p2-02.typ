// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 6.8;
const phi = 35;
const lenR = L * Math.cos(rad(phi));
const lenI = 0.56 * lenR;
const rArc = 1.45;
const sq = 0.42;

const C_BLACK = "#000000";
const C_PHASOR = "#2e6b3e";
const C_CURR = "#1f4e8c";

const ST_PHASOR = { width: 0.9, stroke: C_PHASOR, headSize: 0.17 };
const ST_CURR = { width: 0.9, stroke: C_CURR, headSize: 0.17 };
const ST_AUX = { width: 0.5, stroke: C_BLACK };

// --- Vertici del triangolo fasoriale ---
const O = [0, 0];
const E = [L, 0];
const PR = polar(lenR, phi);
const PI = polar(lenI, phi);

// --- Simbolo angolo retto e arco di fase ---
const uBack = polar(1, 180 + phi);
const uDown = polar(1, phi - 90);
const c1 = vadd(PR, vmul(uBack, sq));
const c2 = vadd(c1, vmul(uDown, sq));
const c3 = vadd(PR, vmul(uDown, sq));
polyline([c1, c2, c3], ST_AUX);

arcArrow(0, 0, rArc, 0, phi, { width: 0.5, stroke: C_BLACK, headSize: 0.14 });

// --- Fasori ---
arrow(O, E, ST_PHASOR);
arrow(O, PR, ST_PHASOR);
arrow(PR, E, ST_PHASOR);
arrow(O, PI, ST_CURR);

// --- Etichette ---
label("$overline(E)$", [L * 0.55, 0], { anchor: "below", dy: -0.22, size: 9, color: C_PHASOR });
label("$overline(I)$", perp(O, PI, 0.20, 0.45), { anchor: "above-left", size: 9, color: C_CURR });
label("$overline(V)_R$", perp(PI, PR, 0.20, 0.45), { anchor: "above-left", size: 9, color: C_PHASOR });
label("$overline(V)_C$", perp(PR, E, 0.20, 0.50), { anchor: "above-right", size: 9, color: C_PHASOR });
label("$phi_I$", polar(rArc + 0.42, phi / 2), { anchor: "center", size: 9, color: C_BLACK });
```)
