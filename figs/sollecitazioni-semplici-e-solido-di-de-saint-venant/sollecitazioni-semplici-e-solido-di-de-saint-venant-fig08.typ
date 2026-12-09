// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0.0;
const yTop = 2.60;
const yNA = 0.95;

const ST_MAIN = { stroke: "black", width: 0.75, fill: null };
const ST_DIAG_BOX = { stroke: "#2e6b3e", width: 0.85, fill: null };
const ST_AXIS = { stroke: "black", width: 0.55, fill: null };
const ST_HATCH = { stroke: "#2e6b3e", width: 0.45, fill: null };
const HATCH_STEP = 0.055;

// --- Helper campitura orizzontale su poligono ---
function hatchHorizontalPoly(pts, step, opts) {
  let yMin = Infinity;
  let yMax = -Infinity;
  for (const [, y] of pts) {
    if (y < yMin) yMin = y;
    if (y > yMax) yMax = y;
  }
  const n = pts.length;
  for (let y = yMin + step * 0.5; y < yMax - step * 0.2; y += step) {
    const xs = [];
    for (let i = 0; i < n; i++) {
      const [x1, y1] = pts[i];
      const [x2, y2] = pts[(i + 1) % n];
      if ((y1 <= y && y < y2) || (y2 <= y && y < y1)) {
        xs.push(x1 + ((y - y1) / (y2 - y1)) * (x2 - x1));
      }
    }
    xs.sort((a, b) => a - b);
    for (let k = 0; k + 1 < xs.length; k += 2) {
      if (xs[k + 1] - xs[k] > 0.01) {
        line(xs[k], y, xs[k + 1], y, opts);
      }
    }
  }
}

// --- 1. Trave a sinistra (vista laterale) ---
const xBeamRight = -2.42;
const breakPts = [
  [-4.85, yTop],
  [-4.86, 2.40],
  [-4.83, 2.24],
  [-4.88, 2.08],
  [-4.90, 1.92],
  [-4.84, 1.76],
  [-4.88, 1.58],
  [-4.90, 1.40],
  [-4.88, 1.24],
  [-4.92, 1.08],
  [-4.90, 0.92],
  [-4.86, 0.76],
  [-4.84, 0.58],
  [-4.79, 0.42],
  [-4.72, 0.28],
  [-4.70, 0.10],
  [-4.66, yBot]
];

polyline([
  ...breakPts,
  [xBeamRight, yBot],
  [xBeamRight, yTop],
  breakPts[0]
], ST_MAIN);

// Terna di riferimento nella trave
const xOrigL = -4.28;
line(xOrigL, yNA, -3.02, yNA, ST_AXIS);
line(xOrigL, yNA, xOrigL, 1.88, ST_AXIS);
circle(xOrigL, yNA, 0.20, ST_AXIS);
circle(xOrigL, yNA, 0.065, { fill: "black", stroke: null });

// --- 2. Diagramma tensioni verticale ---
const xBaseL = -1.52;
const wTopL = 0.72;
const wBotL = wTopL * (yNA - yBot) / (yTop - yNA);

const triTopL = [
  [xBaseL, yNA],
  [xBaseL, yTop],
  [xBaseL - wTopL, yTop]
];
const triBotL = [
  [xBaseL, yNA],
  [xBaseL, yBot],
  [xBaseL + wBotL, yBot]
];

hatchHorizontalPoly(triTopL, HATCH_STEP, ST_HATCH);
hatchHorizontalPoly(triBotL, HATCH_STEP, ST_HATCH);
polygon(triTopL, ST_DIAG_BOX);
polygon(triBotL, ST_DIAG_BOX);

// --- 3. Momento flettente M_z ---
arcArrow(-0.80, 1.32, 0.55, -72, 80, {
  width: 0.90,
  stroke: "#8c3824",
  headSize: 0.17,
  headAngle: 22
});

// --- 4. Sezione trasversale ellittica e assi ---
const cx = 3.42;
const cy = yNA;
const rx = 1.26;
const ry = 1.51;

ellipse(cx, cy, rx, ry, ST_MAIN);
line(cx, -0.82, cx, 2.65, ST_AXIS);
line(1.90, cy, 4.95, cy, ST_AXIS);

// --- 5. Proiezione obliqua a 45° del diagramma delle tensioni ---
const D = Math.hypot(rx, ry);
const T1 = [cx - (rx * rx) / D, cy + (ry * ry) / D];
const T2 = [cx + (rx * rx) / D, cy - (ry * ry) / D];

const k1 = T1[0] - T1[1];
const k2 = T2[0] - T2[1];
const cBase = 1.02;

const A = [(cBase + k1) / 2, (cBase - k1) / 2];
const B = [(cBase + k2) / 2, (cBase - k2) / 2];

const dTop = 0.57;
const dBot = 0.35;
const C = [A[0] + dTop, A[1] + dTop];
const Dpt = [B[0] - dBot, B[1] - dBot];
const O = mid(A, B, dTop / (dTop + dBot));

const triTopR = [A, C, O];
const triBotR = [B, Dpt, O];

hatchHorizontalPoly(triTopR, HATCH_STEP, ST_HATCH);
hatchHorizontalPoly(triBotR, HATCH_STEP, ST_HATCH);
polygon(triTopR, ST_DIAG_BOX);
polygon(triBotR, ST_DIAG_BOX);

// Rette tangenti all'ellisse a 45°
line(T1, A, { stroke: "#64748b", width: 0.65, dash: [3, 2] });
line(T2, Dpt, { stroke: "#64748b", width: 0.65, dash: [3, 2] });

// --- 6. Etichette ---
label("$y$", [-4.46, 1.74], { anchor: "center", size: 11.5 });
label("$x$", [-3.26, 0.68], { anchor: "center", size: 11.5 });
label("$z$", [-4.60, 0.58], { anchor: "center", size: 11.5 });

label("$sigma_(x x) = - M_z / I_z dot y$", [0.22, 2.52], { anchor: "center", size: 12.5, color: "#2e6b3e" });
label("$M_z$", [-0.58, 1.30], { anchor: "center", size: 11.5, color: "#8c3824" });

label("$y$", [cx - 0.22, 2.68], { anchor: "center", size: 11.5 });
label("$z$", [2.06, cy + 0.16], { anchor: "center", size: 11.5 });
label("$sigma_(x x)$", [3.28, -1.92], { anchor: "center", size: 12, color: "#2e6b3e" });
```)
