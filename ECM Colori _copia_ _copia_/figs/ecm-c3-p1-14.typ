// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici (ingranaggio interno: pignone 2 + corona 3) ---
const m = 0.25;
const alpha = rad(20);

const z2 = 18;
const Rp2 = (m * z2) / 2;
const Ra2 = Rp2 + 1.0 * m;
const Rf2 = Rp2 - 1.25 * m;
const Rb2 = Rp2 * Math.cos(alpha);

const z3 = 54;
const Rp3 = (m * z3) / 2;
const Ra3 = Rp3 - 0.85 * m;
const Rf3 = Rp3 + 1.25 * m;
const Rb3 = Rp3 * Math.cos(alpha);
const Rout3 = Rf3 + 1.08;

const P = [0, 0];
const O2 = [0, -Rp2];
const O3 = [0, -Rp3];

const pitch2 = 360 / z2;
const pitch3 = 360 / z3;
const inv = (phi) => Math.tan(phi) - phi;

// --- Stili condivisi ---
const ST_GEAR2 = { fill: "#d2d2d2", stroke: "black", width: 0.82, join: "round" };
const ST_GEAR3 = { fill: "#eaeaea", stroke: "black", width: 0.82, join: "round" };
const ST_AXIS = { stroke: "#333333", width: 0.42 };
const ST_PITCH = { stroke: "#222222", width: 0.45, dash: [6.0, 2.0, 1.2, 2.0] };
const ST_BASE = { stroke: "#333333", width: 0.45 };
const ST_DASH = { stroke: "#333333", width: 0.45, dash: [5.0, 2.2] };
const ST_ARROW = { stroke: "#111111", width: 0.48, head: "end", headSize: 0.12, headAngle: 22 };
const ST_HIGHLIGHT = { stroke: "#cc0000", width: 1.25, fill: null };

// --- Helper profili dentati ---
function buildPinionSector(aStart, aEnd) {
  const halfP = pitch2 / 4;
  const halfB = halfP + deg(inv(alpha));
  const halfAtR = (r) =>
    r <= Rb2 ? halfB : halfB - deg(inv(Math.acos(clamp(Rb2 / r, -1, 1))));
  const halfTip = halfAtR(Ra2);
  const halfRoot = halfB + 0.55;

  const pts = [];
  // Dente centrato in 90 + 0.25*pitch2 così il fianco destro passa per P
  for (let k = -5; k <= 5; k++) {
    const tc = 90 + (k + 0.25) * pitch2;
    if (tc + halfRoot < aStart || tc - halfRoot > aEnd) continue;
    pts.push(polar(Rf2, tc - halfRoot, O2));
    pts.push(polar(Rb2, tc - halfB, O2));
    pts.push(polar(Rp2, tc - halfP, O2));
    pts.push(polar(Ra2, tc - halfTip, O2));
    pts.push(polar(Ra2, tc + halfTip, O2));
    pts.push(polar(Rp2, tc + halfP, O2));
    pts.push(polar(Rb2, tc + halfB, O2));
    pts.push(polar(Rf2, tc + halfRoot, O2));
  }
  return pts;
}

function buildRingGearTeeth(aStart, aEnd) {
  const halfP = pitch3 / 4;
  const halfB = halfP - deg(inv(alpha));
  const halfAtR = (r) =>
    r <= Rb3 ? halfB : halfB + deg(inv(Math.acos(clamp(Rb3 / r, -1, 1))));
  const halfTip = halfAtR(Ra3);
  const halfRoot = halfAtR(Rf3) + 0.22;

  const pts = [];
  // Dente interno centrato in 90 - 0.25*pitch3 così il fianco sinistro passa per P
  for (let k = -6; k <= 6; k++) {
    const tc = 90 + (k - 0.25) * pitch3;
    if (tc + halfRoot < aStart || tc - halfRoot > aEnd) continue;
    pts.push(polar(Rf3, tc - halfRoot, O3));
    pts.push(polar(Rp3, tc - halfP, O3));
    pts.push(polar(Ra3, tc - halfTip, O3));
    pts.push(polar(Ra3, tc + halfTip, O3));
    pts.push(polar(Rp3, tc + halfP, O3));
    pts.push(polar(Rf3, tc + halfRoot, O3));
  }
  return pts;
}

// --- Livello 1: Corona dentata interna (ruota 3) ---
const ringAngR = 56;
const ringAngL = 124;
const ringOuterPts = linspace(ringAngL, ringAngR, 56).map((a) => polar(Rout3, a, O3));
const ringTeethPts = buildRingGearTeeth(ringAngR + 1.5, ringAngL - 1.5);

// Bordi di rottura frastagliati alle estremità della corona
const breakRight = [
  polar(Rout3 - 0.35, ringAngR + 0.4, O3),
  polar(Rout3 - 0.62, ringAngR - 0.6, O3),
  polar(Rf3 + 0.15, ringAngR + 0.5, O3)
];
const breakLeft = [
  polar(Rf3 + 0.15, ringAngL - 0.5, O3),
  polar(Rout3 - 0.65, ringAngL + 0.5, O3),
  polar(Rout3 - 0.35, ringAngL - 0.4, O3)
];

polygon(
  [...ringOuterPts, ...breakRight, ...ringTeethPts, ...breakLeft],
  ST_GEAR3
);

// --- Livello 2: Pignone esterno (ruota 2) ---
const pinTeethPts = buildPinionSector(-6, 186);
const pinBotPts = [
  [-2.05, -2.42],
  [-1.35, -2.56],
  [-0.55, -2.52],
  [0.15, -2.68],
  [1.05, -2.58],
  [1.92, -2.42]
];

polygon([...pinTeethPts, ...pinBotPts], { fill: "#d2d2d2", stroke: null });
polyline(pinTeethPts, { stroke: "black", width: 0.82, join: "round" });

// --- Livello 3: Circonferenze caratteristiche ---
// Corona 3
arc(O3[0], O3[1], Rf3, 62, 79, ST_DASH);
arc(O3[0], O3[1], Rp3, 52, 128, ST_PITCH);
arc(O3[0], O3[1], Ra3, 53, 127, ST_DASH);
arc(O3[0], O3[1], Rb3, 55, 126, ST_BASE);

// Pignone 2
arc(O2[0], O2[1], Rp2, -10, 190, ST_PITCH);
arc(O2[0], O2[1], Rb2, -10, 190, ST_BASE);

// --- Livello 4: Assi, linea di pressione e tangenti ai cerchi di base ---
line(0, -2.75, 0, 1.65, ST_AXIS);
line(-0.75, O2[1], 0.55, O2[1], ST_AXIS);

// Linea di pressione passante per P a +20°
const pPresL = polar(2.95, 200, P);
const pPresR = polar(2.3, 20, P);
line(pPresL, pPresR, { stroke: "#222222", width: 0.5 });

// Raggi normali alla linea di pressione (angolo 110°)
const T2 = polar(Rb2, 110, O2);
line(O2, T2, { stroke: "#333333", width: 0.42 });

const T3 = polar(Rb3, 110, O3);
const pNorm3End = vadd(T3, polar(2.45, 290));
line(T3, pNorm3End, { stroke: "#333333", width: 0.42 });

// --- Livello 5: Versi di rotazione concordi ed evidenziazioni rosse ---
// omega3 (orario, dentro la corona a sinistra)
const rW3 = (Rf3 + Rout3) / 2;
arcArrow(O3[0], O3[1], rW3, 119.5, 111.5, { ...ST_ARROW, width: 0.58 });
const cRed3 = polar(rW3, 114.2, O3);
circle(cRed3, 0.72, ST_HIGHLIGHT);

// omega2 (orario, dentro il pignone in basso a sinistra)
const rW2 = 0.76;
arcArrow(O2[0], O2[1], rW2, 174, 130, { ...ST_ARROW, width: 0.58 });
circle(-0.82, -1.85, 0.78, ST_HIGHLIGHT);

// --- Livello 6: Linee di richiamo ---
// Circonferenza primitiva (ruota 3)
const pRp3Tgt = polar(Rp3, 102.5, O3);
const pRp3Lbl = [-1.62, 0.42];
arrow(pRp3Lbl, pRp3Tgt, ST_ARROW);

// Linea di pressione
const pLPTarget = polar(1.62, 20, P);
const pLPLbl = [1.18, 0.85];
arrow(pLPLbl, pLPTarget, ST_ARROW);

// Circonferenza di piede (ruota 3)
const pRf3Tgt = polar(Rf3, 73.5, O3);
const pRf3Lbl = [2.32, 0.35];
arrow(pRf3Lbl, pRf3Tgt, ST_ARROW);

// Cerchio di base (ruota 2)
const pRb2Tgt = polar(Rb2, 34, O2);
const pRb2Lbl = [1.32, -1.12];
arrow(pRb2Lbl, pRb2Tgt, ST_ARROW);

// Circonferenza primitiva (ruota 2)
const pRp2Tgt = polar(Rp2, 16, O2);
const pRp2Lbl = [1.55, -1.72];
arrow(pRp2Lbl, pRp2Tgt, ST_ARROW);

// Circonferenza di testa (ruota 3)
const pRa3Tgt = polar(Ra3, 59, O3);
const pRa3Lbl = [3.48, -1.82];
arrow(pRa3Lbl, pRa3Tgt, ST_ARROW);

// Cerchio di base (ruota 3)
const pRb3Tgt = polar(Rb3, 123, O3);
const pRb3Lbl = [-3.35, -1.88];
arrow(pRb3Lbl, pRb3Tgt, ST_ARROW);

// --- Livello 7: Etichette ---
label("3", polar(rW3 - 0.12, 122.2, O3), { anchor: "center", size: 8 });
label("2", [-0.95, -1.28], { anchor: "center", size: 8 });
label("$O_2$", O2, { anchor: "below-right", dx: 0.08, dy: -0.06, size: 8 });

label("$omega_3$", polar(rW3 + 0.02, 110.2, O3), { anchor: "right", dx: 0.04, size: 8 });
label("$omega_2$", polar(rW2 - 0.14, 148, O2), { anchor: "right", dx: 0.06, size: 8 });

label("Circonferenza primitiva", [-1.62, 0.48], { anchor: "above", size: 6.8 });
label("Linea di\npressione", [1.14, 0.85], { anchor: "left", dx: -0.05, size: 6.8 });
label("Circonferenza\ndi piede", pRf3Lbl, { anchor: "right", dx: 0.06, size: 6.8 });
label("Cerchio di base", pRb2Lbl, { anchor: "left", dx: -0.06, size: 6.8 });
label("Circonferenza\nprimitiva", pRp2Lbl, { anchor: "left", dx: -0.06, size: 6.8 });
label("Circonferenza di testa", pRa3Lbl, { anchor: "below", dy: -0.06, size: 6.8 });
label("Cerchio\ndi base", pRb3Lbl, { anchor: "below", dy: -0.06, size: 6.8 });
```)
