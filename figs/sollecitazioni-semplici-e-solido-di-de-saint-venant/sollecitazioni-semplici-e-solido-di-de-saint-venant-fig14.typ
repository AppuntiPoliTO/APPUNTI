// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const CX = 0.82;
const CY = -0.44;
const AX = 3.94;
const AY = 2.66;
const N_SAMPLES = 160;

const ST_OUTER = { width: 1.15, stroke: "black", fill: null, join: "round" };
const ST_INNER = { width: 1.05, stroke: "black", fill: null, join: "round" };
const ST_MID = { width: 0.60, stroke: "black", dash: [7.0, 2.4, 1.4, 2.4], fill: null };
const ST_HATCH = { width: 0.40, stroke: "#333333" };
const ST_DIM = { width: 0.55, stroke: "black" };
const ST_DIM_ARROW = { width: 0.65, stroke: "black", headSize: 0.22, headAngle: 20 };

// --- Geometria della sezione chiusa in parete sottile ---
function midPt(t) {
  const x = CX + AX * (Math.cos(t) - 0.045 * Math.cos(3 * t));
  const y = CY + AY * (Math.sin(t) + 0.045 * Math.sin(3 * t)) - 0.12 * Math.sin(2 * t);
  return [x, y];
}

function midDeriv(t) {
  const dx = AX * (-Math.sin(t) + 0.135 * Math.sin(3 * t));
  const dy = AY * (Math.cos(t) + 0.135 * Math.cos(3 * t)) - 0.24 * Math.cos(2 * t);
  return [dx, dy];
}

function outwardNormal(t) {
  const [dx, dy] = midDeriv(t);
  const len = Math.hypot(dx, dy);
  return [dy / len, -dx / len];
}

function wallThickness(t) {
  return 0.39 + 0.05 * Math.cos(2 * t);
}

function outerPt(t) {
  const p = midPt(t);
  const n = outwardNormal(t);
  const h = wallThickness(t) / 2;
  return [p[0] + n[0] * h, p[1] + n[1] * h];
}

function innerPt(t) {
  const p = midPt(t);
  const n = outwardNormal(t);
  const h = wallThickness(t) / 2;
  return [p[0] - n[0] * h, p[1] - n[1] * h];
}

// Campitura a 45° dentro un poligono chiuso
function hatchPolygon45(pts, spacing, opts) {
  let cMin = Infinity;
  let cMax = -Infinity;
  for (let i = 0; i < pts.length; i++) {
    const c = pts[i][1] - pts[i][0];
    if (c < cMin) cMin = c;
    if (c > cMax) cMax = c;
  }
  const n = pts.length;
  for (let c = cMin + spacing * 0.5; c < cMax; c += spacing) {
    const hits = [];
    for (let i = 0; i < n; i++) {
      const a = pts[i];
      const b = pts[(i + 1) % n];
      const va = a[1] - a[0] - c;
      const vb = b[1] - b[0] - c;
      if ((va <= 0 && vb > 0) || (vb <= 0 && va > 0)) {
        const u = va / (va - vb);
        hits.push([lerp(a[0], b[0], u), lerp(a[1], b[1], u)]);
      }
    }
    hits.sort((p, q) => p[0] - q[0]);
    for (let k = 0; k + 1 < hits.length; k += 2) {
      line(hits[k], hits[k + 1], opts);
    }
  }
}

// --- Campionamento profili ---
const outerPoly = [];
const midPoly = [];
const innerPoly = [];
for (let i = 0; i < N_SAMPLES; i++) {
  const t = (2 * Math.PI * i) / N_SAMPLES;
  outerPoly.push(outerPt(t));
  midPoly.push(midPt(t));
  innerPoly.push(innerPt(t));
}

// --- Livello 1: sfondo bianco e campitura area racchiusa dalla linea media ---
polygon(outerPoly, { fill: "white", stroke: null });
hatchPolygon45(midPoly, 0.17, ST_HATCH);

// --- Livello 2: contorni esterno, interno e linea media ---
polygon(outerPoly, ST_OUTER);
polygon(innerPoly, ST_INNER);
polygon(midPoly, ST_MID);

// --- Livello 3: riquadro bianco per l'etichetta Omega ---
const omegaPos = [0.95, -0.10];
rect(omegaPos[0] - 0.42, omegaPos[1] - 0.42, 0.84, 0.84, { fill: "white", stroke: null });

// --- Livello 4: tensione tangenziale tau = tau_m lungo la linea media ---
const tTauStart = Math.PI - 0.28;
const tTauEnd = Math.PI + 0.16;
const pTauStart = midPt(tTauStart);
const pTauEnd = midPt(tTauEnd);
arrow(pTauStart, pTauEnd, { width: 1.25, stroke: "black", headSize: 0.28, headAngle: 22 });

// --- Livello 5: quota spessore s ---
const tS = Math.PI;
const pSOut = outerPt(tS);
const pSIn = innerPt(tS);
line(pSOut, pSIn, ST_DIM);
arrow(vadd(pSOut, [-0.95, 0]), pSOut, ST_DIM_ARROW);
arrow(vadd(pSIn, [0.85, 0]), pSIn, ST_DIM_ARROW);

// --- Livello 5: quota elemento d'arco dl ---
const tA = 1.44;
const tB = 1.22;
const pA = midPt(tA);
const pB = midPt(tB);
const dirAB = vnorm(vsub(pB, pA));
const nAB = [-dirAB[1], dirAB[0]];

line(vadd(pA, vmul(nAB, -0.24)), vadd(pA, vmul(nAB, 0.92)), ST_DIM);
line(vadd(pB, vmul(nAB, -0.24)), vadd(pB, vmul(nAB, 0.92)), ST_DIM);

const dA = vadd(pA, vmul(nAB, 0.72));
const dB = vadd(pB, vmul(nAB, 0.72));
line(dA, dB, ST_DIM);
arrow(vadd(dA, vmul(dirAB, -0.78)), dA, ST_DIM_ARROW);
arrow(vadd(dB, vmul(dirAB, 0.78)), dB, ST_DIM_ARROW);

// --- Livello 6: etichette ---
label("$Omega$", omegaPos, { anchor: "center", size: 16 });
label("$tau = tau_m$", [pSOut[0], 0.92], { anchor: "left", dx: -0.14, size: 11.5 });
label("$s$", vadd(pSOut, [-0.52, 0.08]), { anchor: "above", dy: 0.04, size: 11.5 });
label("$d l$", vadd(mid(dA, dB), vmul(nAB, 0.08)), { anchor: "above", dy: 0.02, size: 11.5 });
```)
