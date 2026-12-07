// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Palette ---
const C_GEO = "black";
const C_VEL = "#8c3824";
const C_NORM = "#1f4e8c";
const C_AUX = "#666666";
const C_FLUIDO = "#d0e1f9";

// --- Parametri geometrici ---
const cx1 = -3.09, cy1 = 0.0, rx1 = 0.53, ry1 = 0.67;
const cx2 = 3.03, cy2 = 1.015, rx2 = 0.535, ry2 = 1.015;

// Punti di controllo pareti superiore e inferiore (tangenza orizzontale agli estremi)
const topP0 = [cx1, cy1 + ry1];
const topC1 = [-1.40, cy1 + ry1];
const topC2 = [1.20, cy2 + ry2];
const topP3 = [cx2, cy2 + ry2];

const botP0 = [cx1, cy1 - ry1];
const botC1 = [-1.20, cy1 - ry1];
const botC2 = [1.20, cy2 - ry2];
const botP3 = [cx2, cy2 - ry2];

// Stili condivisi
const ST_OUTLINE = { stroke: C_GEO, width: 0.95, fill: null };
const ST_HIDDEN = { stroke: C_AUX, width: 0.8, dash: [3.5, 2.5], fill: null };
const ST_VEC_VEL = { stroke: C_VEL, width: 0.95, headSize: 0.18, headAngle: 22 };
const ST_VEC_NORM = { stroke: C_NORM, width: 0.9, headSize: 0.17, headAngle: 22 };
const ST_LEADER = { stroke: C_AUX, width: 0.65 };
const ST_DOT = { fill: C_AUX, stroke: null };

// --- Helper punto esatto su curva di Bezier cubica ---
function cubicPt(p0, c1, c2, p3, t) {
  const u = 1 - t;
  const b0 = u * u * u;
  const b1 = 3 * u * u * t;
  const b2 = 3 * u * t * t;
  const b3 = t * t * t;
  return [
    b0 * p0[0] + b1 * c1[0] + b2 * c2[0] + b3 * p3[0],
    b0 * p0[1] + b1 * c1[1] + b2 * c2[1] + b3 * p3[1]
  ];
}

// --- Sezione di ingresso S1 ---
ellipse(cx1, cy1, rx1, ry1, { stroke: C_GEO, width: 0.95, fill: C_FLUIDO });

// --- Pareti laterali Sw ---
bezier(
  topP0[0], topP0[1], topC1[0], topC1[1],
  topC2[0], topC2[1], topP3[0], topP3[1],
  ST_OUTLINE
);
bezier(
  botP0[0], botP0[1], botC1[0], botC1[1],
  botC2[0], botC2[1], botP3[0], botP3[1],
  ST_OUTLINE
);

// --- Sezione di uscita S2 (arco posteriore tratteggiato, anteriore continuo) ---
parametric(
  t => [cx2 + rx2 * Math.cos(t), cy2 + ry2 * Math.sin(t)],
  Math.PI / 2, 3 * Math.PI / 2,
  { samples: 100, ...ST_HIDDEN }
);
parametric(
  t => [cx2 + rx2 * Math.cos(t), cy2 + ry2 * Math.sin(t)],
  -Math.PI / 2, Math.PI / 2,
  { samples: 100, ...ST_OUTLINE }
);

// --- Vettori velocita e normali uscenti ---
arrow([-4.72, 0.0], [-3.11, 0.0], ST_VEC_VEL);
arrow([-3.30, -0.33], [-4.65, -0.33], ST_VEC_NORM);

arrow([3.03, 1.16], [4.72, 1.16], ST_VEC_VEL);
arrow([3.03, 0.61], [4.38, 0.61], ST_VEC_NORM);

// --- Linee di richiamo e punti di ancoraggio ---
const ptS1 = [-3.10, -0.26];
const endS1 = [-2.76, -1.21];
line(ptS1, endS1, ST_LEADER);
circle(ptS1, 0.055, ST_DOT);

const ptSw = cubicPt(topP0, topC1, topC2, topP3, 0.24);
const endSw = [ptSw[0] + 0.34, ptSw[1] + 1.03];
line(ptSw, endSw, ST_LEADER);
circle(ptSw, 0.055, ST_DOT);

const ptS2 = [3.03, 0.47];
const endS2 = [4.06, -0.01];
line(ptS2, endS2, ST_LEADER);
circle(ptS2, 0.055, ST_DOT);

// --- Etichette ---
label("$bold(italic(U))_1$", [-4.08, 0.12], { anchor: "above", size: 11, color: C_VEL });
label("$bold(italic(n))_1$", [-4.65, -0.44], { anchor: "below", size: 10.5, color: C_NORM });

label("$bold(italic(U))_2$", [4.05, 1.28], { anchor: "above", size: 11, color: C_VEL });
label("$bold(italic(n))_2$", [4.50, 0.61], { anchor: "right", size: 10.5, color: C_NORM });

label("$S_1$", endS1, { anchor: "right", dx: 0.10, size: 11, color: C_GEO });
label("$S_w$", endSw, { anchor: "right", dx: 0.10, size: 11, color: C_GEO });
label("$S_2$", endS2, { anchor: "right", dx: 0.10, size: 11, color: C_GEO });
```)
