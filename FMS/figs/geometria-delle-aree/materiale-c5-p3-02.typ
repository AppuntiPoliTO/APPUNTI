// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xC = 3.10;
const R = 2.15;
const alpha = 26;
const twoAlpha = 2 * alpha;

const xMin = -0.55;
const xMax = 6.95;
const yTop = 3.25;
const yBot = -2.75;

const C = [xC, 0];
const Peta = [xC - R, 0];
const Pzeta = [xC + R, 0];
const P1 = polar(R, twoAlpha, C);
const P2 = polar(R, 180 + twoAlpha, C);

const Iz = P1[0];
const Iy = P2[0];
const y1 = P1[1];
const y2 = P2[1];

const uZeta = polar(1, alpha);
const uEta = polar(1, 90 + alpha);
const zetaStart = vsub(Peta, vmul(uZeta, 1.85));
const zetaEnd = vadd(P1, vmul(uZeta, 2.35));
const etaStart = vsub(Pzeta, vmul(uEta, 2.15));
const etaEnd = vadd(P1, vmul(uEta, 2.30));

const rAlpha = 1.55;

const HEAD = { headSize: 0.14, headAngle: 24 };
const ST_AXIS = { stroke: "#000000", width: 0.9, ...HEAD };
const ST_CIRCLE = { stroke: "#1f4e8c", width: 1.05 };
const ST_DIAM = { stroke: "#000000", width: 0.6 };
const ST_PROJ = { stroke: "#666666", width: 0.5 };
const ST_PRIN = { stroke: "#1f4e8c", width: 0.6, dash: "dashed", ...HEAD };
const ST_ARC = { stroke: "#1f4e8c", width: 0.5, ...HEAD };
const ST_DOT = { fill: "#000000", stroke: null };

// --- Assi I_i e I_(ij) ---
arrow([xMin, 0], [xMax, 0], ST_AXIS);
arrow([0, yTop], [0, yBot], ST_AXIS);

// --- Proiezioni e diametro ---
line(P1, [0, y1], ST_PROJ);
line(P1, [Iz, 0], ST_PROJ);
line(P2, [0, y2], ST_PROJ);
line(P2, [Iy, 0], ST_PROJ);
line(P2, P1, ST_DIAM);

// --- Cerchio di Mohr ---
circle(C, R, ST_CIRCLE);

// --- Rette delle direzioni principali e angolo alpha ---
arrow(zetaStart, zetaEnd, ST_PRIN);
arrow(etaStart, etaEnd, ST_PRIN);
arcArrow(Peta[0], Peta[1], rAlpha, 0, alpha, ST_ARC);

// --- Punti notevoli ---
circle(Peta, 0.06, ST_DOT);
circle(C, 0.06, ST_DOT);
circle(Pzeta, 0.06, ST_DOT);
circle(P1, 0.06, ST_DOT);
circle(P2, 0.06, ST_DOT);

// --- Etichette ---
label("$I_i$", [xMax, 0], { anchor: "below", dy: -0.18, size: 9, color: "#000000" });
label("$I_(i j)$", [0, yBot], { anchor: "right", dx: 0.16, size: 9, color: "#000000" });
label("$-I_(y z)$", [0, y1], { anchor: "left", dx: -0.16, size: 9, color: "#000000" });
label("$I_(y z)$", [0, y2], { anchor: "left", dx: -0.16, size: 9, color: "#000000" });
label("$I_eta$", Peta, { anchor: "above-left", dx: -0.14, dy: 0.16, size: 9, color: "#000000" });
label("$I_zeta$", Pzeta, { anchor: "above-right", dx: 0.14, dy: 0.16, size: 9, color: "#000000" });
label("$I_y$", [Iy, 0], { anchor: "below-right", dx: 0.14, dy: -0.16, size: 9, color: "#000000" });
label("$I_z$", [Iz, 0], { anchor: "below", dy: -0.16, size: 9, color: "#000000" });
label("$zeta$", zetaEnd, { anchor: "below-right", dx: 0.08, dy: -0.16, size: 9, color: "#1f4e8c" });
label("$eta$", etaEnd, { anchor: "right", dx: 0.16, dy: -0.04, size: 9, color: "#1f4e8c" });
label("$alpha$", polar(rAlpha, alpha / 2, Peta), { anchor: "right", dx: 0.16, size: 9, color: "#1f4e8c" });
label("$P$", [P1[0] + 0.24, P1[1] + 0.20], { anchor: "center", size: 9.5, color: "#000000" });
label("$Q$", [P2[0] - 0.26, P2[1] - 0.20], { anchor: "center", size: 9.5, color: "#000000" });
```)
