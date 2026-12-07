// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const phi = 25;
const phiRad = rad(phi);
const Rp = 2.75;
const Rb = Rp * Math.cos(phiRad);

const O = [0, 0];
const P = [0, Rp];
const T = polar(Rb, 90 - phi);

const ST_BASE = { stroke: "#222222", width: 0.65 };
const ST_PITCH = { stroke: "#222222", width: 0.55, dash: [13, 3.2, 4.5, 3.2] };
const ST_AXIS = { stroke: "#222222", width: 0.48, dash: [18, 3.0, 3.5, 3.0] };
const ST_LINE = { stroke: "#222222", width: 0.6 };
const ST_ARROW = { stroke: "#222222", width: 0.55, headSize: 0.13 };

// --- Circonferenze primitiva e di base ---
const arcStart = -10;
const arcEnd = 190;
arc(0, 0, Rp, arcStart, arcEnd, ST_PITCH);
arc(0, 0, Rb, arcStart, arcEnd, ST_BASE);

// --- Assi di centro ---
line(-Rp - 0.50, 0, Rp + 0.50, 0, ST_AXIS);
line(0, -0.58, 0, Rp + 0.55, ST_AXIS);

// --- Tangente orizzontale e linea di pressione ---
line(-Rp - 0.22, Rp, Rp + 0.22, Rp, ST_LINE);

const pressLeft = vadd(P, polar(1.75, 180 - phi));
const pressRight = vadd(P, polar(3.60, -phi));
line(pressLeft, pressRight, ST_LINE);

// --- Raggi r e r_B ---
const thetaR = 144;
line(polar(0.15, thetaR), polar(0.42 * Rp, thetaR), ST_LINE);
arrow(polar(0.55 * Rp, thetaR), polar(Rp, thetaR), { stroke: "#222222", width: 0.58, headSize: 0.15 });

const thetaRB = 90 - phi;
line(polar(0.15, thetaRB), polar(0.49 * Rb, thetaRB), ST_LINE);
line(polar(0.65 * Rb, thetaRB), T, ST_LINE);

// --- Arco angolo di pressione phi ---
const rPhi = 1.52;
arcArrow(P[0], P[1], rPhi, 180 - phi, 180, {
  head: "both",
  stroke: "#222222",
  width: 0.52,
  headSize: 0.14
});

// --- Supporto a cerniera in O ---
rect(-0.30, -0.31, 0.60, 0.13, { fill: "#cccccc", stroke: null });
const clevis = path({ fill: "white", stroke: "black", width: 0.9 });
clevis
  .moveTo(-0.15, -0.18)
  .lineTo(-0.15, 0)
  .arc(0, 0, 0.15, 180, 0)
  .lineTo(0.15, -0.18)
  .close();
line(-0.30, -0.18, 0.30, -0.18, { stroke: "black", width: 1.0 });
circle(0, 0, 0.065, { fill: "white", stroke: "black", width: 0.85 });
line(-0.04, 0, 0.04, 0, { stroke: "black", width: 0.45 });
line(0, -0.04, 0, 0.04, { stroke: "black", width: 0.45 });

// --- Linee di richiamo ---
const tPitch = polar(Rp, 46);
const sPitch = vadd(tPitch, polar(0.62, 24));
arrow(sPitch, tPitch, ST_ARROW);

const tPress = vadd(P, polar(2.95, -phi));
const sPress = vadd(tPress, polar(0.50, 26));
arrow(sPress, tPress, ST_ARROW);

const tBase = polar(Rb, 12);
const sBase = [Rp + 0.55, 0.48];
arrow(sBase, tBase, ST_ARROW);

// --- Etichette ---
label("$O$", [-0.34, -0.20], { anchor: "left", size: 9 });
label("$P$", P, { anchor: "above-right", dx: 0.08, dy: 0.08, size: 9 });

label("$r$", polar(0.485 * Rp, thetaR), { anchor: "center", size: 9.5 });
label("$r_b$", polar(0.57 * Rb, thetaRB), { anchor: "center", size: 9.5 });

label("$alpha$", polar(rPhi + 0.14, 180 - phi / 2, P), { anchor: "left", dx: -0.04, size: 9.5 });
label("$alpha$", polar(0.75, 90 - phi / 2), { anchor: "center", size: 9 });

label("Circonferenza primitiva", sPitch, { anchor: "right", dx: 0.08, size: 8.5 });
label("Linea di pressione", sPress, { anchor: "right", dx: 0.08, size: 8.5 });

label("Circonferenza", [sBase[0] + 0.08, sBase[1] + 0.08], { anchor: "right", size: 8.2 });
label("di base", [sBase[0] + 0.08, sBase[1] - 0.19], { anchor: "right", size: 8.2 });
```)
