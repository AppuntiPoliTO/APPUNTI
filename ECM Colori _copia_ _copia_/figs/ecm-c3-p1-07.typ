// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const alpha = 29;
const alphaRad = rad(alpha);
const Rp1 = 1.65;
const Rp2 = 3.05;
const Rb1 = Rp1 * Math.cos(alphaRad);
const Rb2 = Rp2 * Math.cos(alphaRad);

const O1 = [0, Rp1];
const O2 = [0, -Rp2];
const P = [0, 0];

const ST_BASE = { stroke: "#222222", width: 0.65 };
const ST_PITCH = { stroke: "#222222", width: 0.55, dash: [13, 3.2, 4.5, 3.2] };
const ST_AXIS = { stroke: "#222222", width: 0.5 };
const ST_LINE = { stroke: "#222222", width: 0.6 };
const ST_INV = { stroke: "black", width: 1.45, cap: "round" };
const ST_ARROW = { stroke: "#222222", width: 0.55, headSize: 0.13 };
const ST_DOT = { fill: "black", stroke: null };

// --- Punti sulla retta d'azione ---
const uAB = [-Math.cos(alphaRad), -Math.sin(alphaRad)];
const uBA = [Math.cos(alphaRad), Math.sin(alphaRad)];

const L_aP = Rp1 * Math.sin(alphaRad);
const L_Pb = Rp2 * Math.sin(alphaRad);
const sG = 0.38 * L_Pb;

const P_a = vadd(P, vmul(uBA, L_aP));
const P_b = vadd(P, vmul(uAB, L_Pb));
const P_g = vadd(P, vmul(uAB, sG));

// --- Evolventi coniugate passanti per g ---
const thetaA = rad(-90 + alpha);
const thetaB = rad(90 + alpha);

const phi1g = (L_aP + sG) / Rb1;
const phi2g = (L_Pb - sG) / Rb2;
const thetaC1 = thetaA - phi1g;
const thetaE2 = thetaB - phi2g;

function involute1(phi) {
  const th = thetaC1 + phi;
  return [
    O1[0] + Rb1 * (Math.cos(th) + phi * Math.sin(th)),
    O1[1] + Rb1 * (Math.sin(th) - phi * Math.cos(th))
  ];
}

function involute2(phi) {
  const th = thetaE2 + phi;
  return [
    O2[0] + Rb2 * (Math.cos(th) + phi * Math.sin(th)),
    O2[1] + Rb2 * (Math.sin(th) - phi * Math.cos(th))
  ];
}

const phi1d = 1.18;
const phi2f = 0.88;

const P_c = involute1(0);
const P_d = involute1(phi1d);
const P_e = involute2(0);
const P_f = involute2(phi2f);

// --- Circonferenze di base e primitive ---
circle(O1, Rb1, ST_BASE);
circle(O1, Rp1, ST_PITCH);

const arcStart2 = -8;
const arcEnd2 = 188;
arc(O2[0], O2[1], Rb2, arcStart2, arcEnd2, ST_BASE);
arc(O2[0], O2[1], Rp2, arcStart2, arcEnd2, ST_PITCH);

// --- Assi di centro ---
function centerCross(c, rLeft, rRight, rUp, rDown) {
  const h = 0.08;
  const g = 0.16;
  line(c[0] - h, c[1], c[0] + h, c[1], ST_AXIS);
  line(c[0], c[1] - h, c[0], c[1] + h, ST_AXIS);
  if (rLeft > g) line(c[0] - g, c[1], c[0] - rLeft, c[1], ST_AXIS);
  if (rRight > g) line(c[0] + g, c[1], c[0] + rRight, c[1], ST_AXIS);
  if (rUp > g) line(c[0], c[1] + g, c[0], c[1] + rUp, ST_AXIS);
  if (rDown > g) line(c[0], c[1] - g, c[0], c[1] - rDown, ST_AXIS);
}

centerCross(O1, Rp1 + 0.28, Rp1 + 0.28, Rp1 + 0.30, 0);
centerCross(O2, Rp2 + 0.25, Rp2 + 0.25, 0, 0.45);
line(0, O1[1] - 0.16, 0, O2[1] + 0.16, ST_AXIS);

// --- Raggi di base e retta d'azione ---
line(O1, P_a, ST_LINE);
line(O2, P_b, ST_LINE);
line(P_b, P_a, ST_LINE);

// --- Profili ad evolvente c-g-d ed e-g-f ---
parametric(involute1, 0, phi1d, { samples: 120, ...ST_INV });
parametric(involute2, 0, phi2f, { samples: 120, ...ST_INV });

// --- Punti di tangenza a, b e punto generatore g ---
circle(P_a, 0.065, ST_DOT);
circle(P_b, 0.065, ST_DOT);
circle(P_g, 0.060, ST_DOT);

// --- Frecce di rotazione ---
arcArrow(O1[0], O1[1], Rp1 + 0.36, 54, 10, { stroke: "#222222", width: 0.65, headSize: 0.16 });
arcArrow(O2[0], O2[1], Rp2 + 0.36, 16, 44, { stroke: "#222222", width: 0.65, headSize: 0.16 });

// --- Linee di richiamo ---
const tBase1 = polar(Rb1, 130, O1);
const sBase1 = vadd(tBase1, polar(0.75, 138));
arrow(sBase1, tBase1, ST_ARROW);

const tPitch1 = polar(Rp1, 146, O1);
const sPitch1 = vadd(tPitch1, polar(0.45, 142));
arrow(sPitch1, tPitch1, ST_ARROW);

const tPitch2 = polar(Rp2, 142, O2);
const sPitch2 = vadd(tPitch2, polar(0.60, 122));
arrow(sPitch2, tPitch2, ST_ARROW);

const tBase2 = polar(Rb2, 142, O2);
const sBase2 = vadd(tBase2, polar(0.60, -56));
arrow(sBase2, tBase2, ST_ARROW);

// --- Etichette ---
label("Circonferenza di base", sBase1, { anchor: "left", dx: -0.08, size: 8.5 });

label("Circonferenza", sPitch1, { anchor: "left", dx: -0.08, dy: 0.12, size: 8.5 });
label("primitiva", sPitch1, { anchor: "left", dx: -0.08, dy: -0.15, size: 8.5 });

label("Circonferenza", sPitch2, { anchor: "left", dx: -0.06, dy: 0.16, size: 8.5 });
label("primitiva", sPitch2, { anchor: "left", dx: -0.06, dy: -0.11, size: 8.5 });

label("Circonferenza", [sBase2[0] + 0.25, sBase2[1] - 0.18], { anchor: "center", size: 8.2 });
label("di base", [sBase2[0] + 0.25, sBase2[1] - 0.45], { anchor: "center", size: 8.2 });

label("Ruota 1", [O1[0] - 0.60, O1[1] + 0.56], { anchor: "center", size: 9 });
label("Ruota 2", [O2[0] + 1.12, O2[1] + 0.55], { anchor: "center", size: 9 });

label("$O_1$", O1, { anchor: "above-right", dx: 0.09, dy: 0.09, size: 9 });
label("$O_2$", O2, { anchor: "below-right", dx: 0.09, dy: -0.09, size: 9 });
label("$P$", P, { anchor: "below-right", dx: 0.12, dy: -0.10, size: 9 });

label("$a$", P_a, { anchor: "above-right", dx: 0.06, dy: 0.09, size: 9 });
label("$b$", P_b, { anchor: "below-left", dx: -0.04, dy: -0.10, size: 9 });
label("$g$", P_g, { anchor: "above-left", dx: -0.14, dy: 0.05, size: 9 });
```)
