// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const ST_MAIN = { stroke: "black", width: 1.05, fill: null, join: "round", cap: "round" };
const ST_STRESS_BOX = { stroke: "#2e6b3e", width: 1.05, fill: null, join: "round", cap: "round" };
const ST_AXIS = { stroke: "black", width: 0.95, cap: "round" };
const ST_HATCH = { stroke: "#2e6b3e", width: 0.72, cap: "butt" };
const ST_HATCH_DASH = { stroke: "#2e6b3e", width: 0.72, dash: [2.4, 1.5], cap: "butt" };
const ST_PROJ = { stroke: "#64748b", width: 0.85, dash: [2.6, 2.2], cap: "round" };

// Quote condivise (1 unita = 1 cm)
const yTop = 1.20;
const yBot = -1.20;

// Trave a sinistra
const xBeamR = -2.60;
const xBeamL = -4.83;

// Terna locale nella trave
const triadO = [-4.31, 0.0];
const rZ = 0.185;

// Diagramma verticale delle tensioni
const xDiagL = -1.40;
const xDiagR = -0.73;
const nStrips = 19;

// Sezione trasversale a destra (curva ovale simmetrica)
const secC = [3.48, 0.0];
const eggA = 1.185;
const eggB = 1.43;
const eggK = 0.14;

function eggPoint(t) {
  const s = Math.sin(t);
  const c = Math.cos(t);
  return [secC[0] + eggA * (1 - eggK * s) * c, secC[1] + eggB * s];
}

// --- Calcolo esatto delle tangenti a 45 deg sulla sezione ---
const invS2 = 1 / Math.SQRT2;
const uDir = [invS2, invS2];     // direzione proiezione (+45 deg)
const vDir = [invS2, -invS2];    // direzione asse lungo del diagramma (-45 deg)

function dot2(a, b) {
  return a[0] * b[0] + a[1] * b[1];
}

let tMinV = 0, tMaxV = 0;
let minV = Infinity, maxV = -Infinity;
const N_SCAN = 720;
for (let i = 0; i < N_SCAN; i++) {
  const t = (2 * Math.PI * i) / N_SCAN;
  const rel = vsub(eggPoint(t), secC);
  const projV = dot2(rel, vDir);
  if (projV < minV) { minV = projV; tMinV = t; }
  if (projV > maxV) { maxV = projV; tMaxV = t; }
}
// Raffinamento locale per tangenza precisa
function refineExtremum(tInit, findMax) {
  let lo = tInit - 0.02, hi = tInit + 0.02;
  for (let k = 0; k < 24; k++) {
    const m1 = lo + (hi - lo) / 3;
    const m2 = hi - (hi - lo) / 3;
    const v1 = dot2(vsub(eggPoint(m1), secC), vDir);
    const v2 = dot2(vsub(eggPoint(m2), secC), vDir);
    if (findMax ? (v1 < v2) : (v1 > v2)) lo = m1;
    else hi = m2;
  }
  return (lo + hi) / 2;
}
const pTanTop = eggPoint(refineExtremum(tMinV, false));
const pTanBot = eggPoint(refineExtremum(tMaxV, true));

const vMin = dot2(vsub(pTanTop, secC), vDir);
const vMax = dot2(vsub(pTanBot, secC), vDir);
const uInner = -1.94;
const diagThick = 0.82;
const uOuter = uInner - diagThick;

function obliquePt(u, v) {
  return vadd(secC, vadd(vmul(uDir, u), vmul(vDir, v)));
}

// --- 1. Vista laterale della trave (sinistra) ---
const breakPts = [
  [xBeamL, yTop],
  [-4.83, 0.98],
  [-4.79, 0.90],
  [-4.85, 0.72],
  [-4.80, 0.56],
  [-4.85, 0.38],
  [-4.84, 0.16],
  [-4.86, -0.05],
  [-4.88, -0.24],
  [-4.84, -0.44],
  [-4.83, -0.66],
  [-4.77, -0.82],
  [-4.70, -0.96],
  [-4.69, -1.16],
  [-4.66, yBot]
];
polyline([[xBeamL, yTop], [xBeamR, yTop], [xBeamR, yBot], [-4.66, yBot]], ST_MAIN);
polyline(breakPts, ST_MAIN);

// Terna (x, y, z) nella trave
line([triadO[0] + rZ, triadO[1]], [-3.45, triadO[1]], ST_AXIS);
line([triadO[0], triadO[1] + rZ], [triadO[0], 0.86], ST_AXIS);
circle(triadO, rZ, { stroke: "black", width: 1.0, fill: "white" });
circle(triadO, 0.052, { stroke: null, fill: "black" });

// --- 2. Forza assiale N ---
arrow([-2.46, 0.0], [-1.76, 0.0], { stroke: "#8c3824", width: 1.25, headSize: 0.18, headAngle: 24 });

// --- 3. Diagramma verticale uniforme di sigma_xx ---
for (let i = 1; i < nStrips; i++) {
  const y = lerp(yBot, yTop, i / nStrips);
  line([xDiagL, y], [xDiagR, y], ST_HATCH);
}
rect(xDiagL, yBot, xDiagR - xDiagL, yTop - yBot, ST_STRESS_BOX);

// --- 4. Sezione trasversale (destra) e assi y, z ---
parametric(eggPoint, 0, 2 * Math.PI, { samples: 240, closed: true, stroke: "black", width: 1.05, fill: "white" });
line([secC[0], -1.68], [secC[0], 1.62], ST_AXIS);
line([2.02, secC[1]], [4.94, secC[1]], ST_AXIS);

// --- 5. Proiezioni tratteggiate e diagramma obliquo di sigma_xx ---
const cInTop = obliquePt(uInner, vMin);
const cInBot = obliquePt(uInner, vMax);
const cOutBot = obliquePt(uOuter, vMax);
const cOutTop = obliquePt(uOuter, vMin);

line(pTanTop, cInTop, ST_PROJ);
line(pTanBot, cInBot, ST_PROJ);

// Campitura tratteggiata del diagramma obliquo
const nOblique = 28;
for (let i = 1; i < nOblique; i++) {
  const v = lerp(vMin, vMax, i / nOblique);
  line(obliquePt(uOuter, v), obliquePt(uInner, v), ST_HATCH_DASH);
}
polygon([cInTop, cInBot, cOutBot, cOutTop], ST_STRESS_BOX);

// Segno "+" cerchiato sul diagramma obliquo
const plusC = obliquePt(uInner - diagThick / 2, lerp(vMin, vMax, 0.34));
circle(plusC, 0.175, { stroke: "#2e6b3e", width: 0.95, fill: "white" });
label("$+$", plusC, { anchor: "center", size: 9.5, color: "#2e6b3e" });

// --- 6. Etichette ---
label("$y$", [triadO[0], 0.72], { anchor: "left", dx: -0.10, size: 9.5 });
label("$x$", [-3.45, triadO[1]], { anchor: "below", dy: -0.14, size: 9.5 });
label("$z$", [triadO[0] - rZ, triadO[1] - rZ], { anchor: "below-left", dx: -0.02, dy: -0.02, size: 9.5 });

label("$N$", [-2.30, 0.0], { anchor: "above", dy: 0.14, size: 10.0, color: "#8c3824" });
label("$display(sigma_(x x) = N / A)$", [-0.46, 1.24], { anchor: "right", size: 10.5, color: "#2e6b3e" });

label("$y$", [secC[0], 1.56], { anchor: "left", dx: -0.08, size: 9.5 });
label("$z$", [2.18, secC[1]], { anchor: "above", dy: 0.07, size: 9.5 });
label("$sigma_(x x)$", [cOutBot[0] + 0.42, cOutBot[1] + 0.10], { anchor: "right", size: 10.5, color: "#2e6b3e" });
```)
