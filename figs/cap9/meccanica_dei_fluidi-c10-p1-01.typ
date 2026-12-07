// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// figura jsdraw (niente @preview/cetz: qui)
#jsdraw(unit: 1.2cm, ```js
const BLACK = "#1e2430";
const BORDER = "#64748b";
const AUX = "#7c8ba1";
const GRID = "#edf1f6";
const BG_CFD = "#fbfcfe";
const BG_PLOT = "#fcfdff";
const STREAM = "#53657a";
const SIGNAL = "#b83724";
const SIGNAL_FILL = "#f9ece8";
const SOLID = "#e2e7ee";

// Palettes diverging RdBu più chiare e pulite per il campo di vorticità
const BLUE_LEVELS = ["#edf5fc", "#cfe4f7", "#9ec9ee", "#64a2dc", "#2f74b8"];
const RED_LEVELS  = ["#fdf0ec", "#f8d3c9", "#efaa98", "#de745d", "#bd3e2b"];

const AH = 0.12;
const AW = 0.042;

function arrowHead(x, y, ang, color, scale = 1) {
  const ah = AH * scale;
  const aw = AW * scale;
  const ca = Math.cos(ang), sa = Math.sin(ang);
  const bx = x - ah * ca, by = y - ah * sa;
  const nx = -sa * aw, ny = ca * aw;
  polygon(
    [[x, y], [bx + nx, by + ny], [bx - nx, by - ny]],
    { fill: color, stroke: null }
  );
}

function arrow(x1, y1, x2, y2, color, width, scale = 1) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const ex = x2 - AH * scale * 0.72 * Math.cos(ang);
  const ey = y2 - AH * scale * 0.72 * Math.sin(ang);
  line(x1, y1, ex, ey, { stroke: color, width });
  arrowHead(x2, y2, ang, color, scale);
}

function doubleArrow(x1, y1, x2, y2, color, width, scale = 0.9) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const dx = AH * scale * 0.72 * Math.cos(ang);
  const dy = AH * scale * 0.72 * Math.sin(ang);
  line(x1 + dx, y1 + dy, x2 - dx, y2 - dy, { stroke: color, width });
  arrowHead(x2, y2, ang, color, scale);
  arrowHead(x1, y1, ang + Math.PI, color, scale);
}

function rectPoly(x1, y1, x2, y2, style) {
  polygon([[x1, y1], [x2, y1], [x2, y2], [x1, y2]], style);
}

function clamp(v, lo, hi) {
  return Math.max(lo, Math.min(hi, v));
}

// =========================================================
// PANNELLO SUPERIORE: SIMULAZIONE CFD SCIA DI VON KARMAN
// =========================================================
const domX1 = 0.85, domX2 = 6.75;
const domY1 = 2.85, domY2 = 5.05;
const cylX = 1.85, cylY = 3.95, cylR = 0.42;

// Sfondo dominio computazionale
rectPoly(domX1, domY1, domX2, domY2, { fill: BG_CFD, stroke: null });

// Griglia di sfondo molto leggera
for (let gx = domX1 + 0.5; gx < domX2 - 0.1; gx += 0.5) {
  line(gx, domY1, gx, domY2, { stroke: "#f1f4f8", width: 0.3 });
}
for (let gy = domY1 + 0.55; gy < domY2 - 0.1; gy += 0.55) {
  line(domX1, gy, domX2, gy, { stroke: "#f1f4f8", width: 0.3 });
}

// Helper per contorni di vorticità deformati (ellisse con leggera coda a monte)
function drawVortexBlob(cx, cy, rx, ry, tilt, cw) {
  const palette = cw ? BLUE_LEVELS : RED_LEVELS;
  const scales = [1.0, 0.80, 0.62, 0.44, 0.27];
  const nPts = 48;
  const ct = Math.cos(tilt), st = Math.sin(tilt);
  const sign = cw ? 1 : -1;

  for (let l = 0; l < scales.length; l++) {
    const s = scales[l];
    const pts = [];
    for (let i = 0; i < nPts; i++) {
      const a = (i / nPts) * 2 * Math.PI;
      const tail = 1 + 0.14 * Math.exp(-Math.pow((a - Math.PI) / 0.85, 2));
      const lx = rx * s * Math.cos(a) * tail;
      const ly = ry * s * Math.sin(a) + 0.04 * rx * s * sign * Math.sin(2 * a);
      const px = clamp(cx + lx * ct - ly * st, domX1, domX2);
      const py = clamp(cy + lx * st + ly * ct, domY1, domY2);
      pts.push([px, py]);
    }
    polygon(pts, { fill: palette[l], stroke: null });
  }
}

// Strati di taglio (shear layers) raccordati in modo morbido al primo vortice
function drawShearLayer(top) {
  const palette = top ? BLUE_LEVELS : RED_LEVELS;
  const centerPts = top
    ? [
        [cylX - 0.04, cylY + cylR * 0.98],
        [cylX + 0.18, cylY + cylR * 1.00],
        [cylX + 0.45, cylY + 0.37],
        [cylX + 0.72, cylY + 0.30],
        [cylX + 0.92, cylY + 0.27]
      ]
    : [
        [cylX - 0.04, cylY - cylR * 0.98],
        [cylX + 0.22, cylY - cylR * 1.00],
        [cylX + 0.58, cylY - 0.39],
        [cylX + 1.05, cylY - 0.34],
        [cylX + 1.48, cylY - 0.30]
      ];
  const halfWBase = [0.045, 0.085, 0.105, 0.080, 0.015];
  const layerScales = [1.30, 0.92, 0.58, 0.30];
  const colorIdx = [0, 1, 2, 3];

  for (let l = 0; l < layerScales.length; l++) {
    const sc = layerScales[l];
    const upper = [];
    const lower = [];
    for (let i = 0; i < centerPts.length; i++) {
      const [px, py] = centerPts[i];
      const hw = halfWBase[i] * sc;
      upper.push([px, clamp(py + hw, domY1, domY2)]);
      lower.push([px, clamp(py - hw, domY1, domY2)]);
    }
    const poly = upper.concat(lower.reverse());
    polygon(poly, { fill: palette[colorIdx[l]], stroke: null });
  }
}

drawShearLayer(true);
drawShearLayer(false);

// Scia di vortici alternati (circolazione calibrata per linee di corrente fluide e prive di nodi)
const vortices = [
  { x: 2.74, y: cylY + 0.27, rx: 0.40, ry: 0.26, tilt: -0.24, cw: true,  gamma: -0.62, sigma: 0.36 },
  { x: 3.58, y: cylY - 0.29, rx: 0.44, ry: 0.29, tilt:  0.20, cw: false, gamma:  0.60, sigma: 0.38 },
  { x: 4.46, y: cylY + 0.31, rx: 0.47, ry: 0.31, tilt: -0.18, cw: true,  gamma: -0.58, sigma: 0.40 },
  { x: 5.36, y: cylY - 0.33, rx: 0.50, ry: 0.33, tilt:  0.16, cw: false, gamma:  0.54, sigma: 0.42 },
  { x: 6.26, y: cylY + 0.35, rx: 0.52, ry: 0.35, tilt: -0.14, cw: true,  gamma: -0.50, sigma: 0.44 }
];

for (const v of vortices) {
  drawVortexBlob(v.x, v.y, v.rx, v.ry, v.tilt, v.cw);
}

// Campo di velocità sintetico (cilindro potenziale + deficit di scia + vortici di Lamb-Oseen)
function velocityAt(x, y) {
  const dx = x - cylX;
  const dy = y - cylY;
  const r2 = Math.max(dx * dx + dy * dy, 1e-6);
  const r = Math.sqrt(r2);
  const R2 = cylR * cylR;
  const r4 = r2 * r2;

  let u = 1.0 - R2 * (dx * dx - dy * dy) / r4;
  let v = -R2 * (2 * dx * dy) / r4;

  const damp = r <= cylR ? 0 : Math.min(1, Math.pow((r - cylR) / 0.35, 1.4));

  // Deficit di velocità viscoso nella scia
  if (x > cylX) {
    const xw = x - cylX;
    const sigW = 0.40 + 0.055 * xw;
    const uDef = 0.14 * Math.exp(-0.16 * xw) * Math.exp(-(dy * dy) / (2 * sigW * sigW));
    u -= uDef * damp;
  }

  // Contributo dei vortici di Lamb-Oseen
  for (const vt of vortices) {
    const rx = x - vt.x;
    const ry = y - vt.y;
    const d2 = rx * rx + ry * ry;
    const fac = (vt.gamma / (2 * Math.PI * (d2 + 1e-5))) * (1 - Math.exp(-d2 / (vt.sigma * vt.sigma)));
    u += -fac * ry * damp;
    v +=  fac * rx * damp;
  }
  return [u, v];
}

// Integrazione RK4 delle linee di corrente
function traceStreamline(yStart, putArrows) {
  let x = domX1;
  let y = yStart;
  const ds = 0.028;
  const pts = [[x, y]];
  const arrowXs = putArrows ? [3.16, 4.92, 6.45] : [];
  const placed = new Set();

  for (let step = 0; step < 360; step++) {
    const [u1, v1] = velocityAt(x, y);
    const s1 = Math.hypot(u1, v1);
    if (s1 < 0.04) break;
    const k1x = (u1 / s1) * ds, k1y = (v1 / s1) * ds;

    const [u2, v2] = velocityAt(x + 0.5 * k1x, y + 0.5 * k1y);
    const s2 = Math.hypot(u2, v2) || 1;
    const k2x = (u2 / s2) * ds, k2y = (v2 / s2) * ds;

    const [u3, v3] = velocityAt(x + 0.5 * k2x, y + 0.5 * k2y);
    const s3 = Math.hypot(u3, v3) || 1;
    const k3x = (u3 / s3) * ds, k3y = (v3 / s3) * ds;

    const [u4, v4] = velocityAt(x + k3x, y + k3y);
    const s4 = Math.hypot(u4, v4) || 1;
    const k4x = (u4 / s4) * ds, k4y = (v4 / s4) * ds;

    const nx = x + (k1x + 2 * k2x + 2 * k3x + k4x) / 6;
    const ny = y + (k1y + 2 * k2y + 2 * k3y + k4y) / 6;

    if (Math.hypot(nx - cylX, ny - cylY) <= cylR + 0.012) break;

    if (nx >= domX2) {
      const t = (domX2 - x) / (nx - x);
      pts.push([domX2, clamp(y + t * (ny - y), domY1, domY2)]);
      break;
    }
    if (ny <= domY1 || ny >= domY2 || nx < domX1) break;

    for (let ai = 0; ai < arrowXs.length; ai++) {
      const ax = arrowXs[ai];
      if (!placed.has(ai) && x < ax && nx >= ax) {
        const ang = Math.atan2(ny - y, nx - x);
        arrowHead(nx, ny, ang, STREAM, 0.54);
        placed.add(ai);
      }
    }

    x = nx;
    y = ny;
    pts.push([x, y]);
  }

  if (pts.length > 2) {
    polyline(pts, { stroke: STREAM, width: 0.42, cap: "round", join: "round" });
  }
}

const streamYs = [
  3.05, 3.31, 3.57, 3.81,
  4.09, 4.33, 4.59, 4.85
];
for (let i = 0; i < streamYs.length; i++) {
  traceStreamline(streamYs[i], i === 1 || i === 3 || i === 4 || i === 6);
}

// Bordo del dominio computazionale
rectPoly(domX1, domY1, domX2, domY2, { fill: null, stroke: BORDER, width: 0.6 });

// Profilo di velocità in ingresso U_inf
const xIn1 = 0.16, xIn2 = 0.76;
line(xIn1, 3.15, xIn1, 4.75, { stroke: SIGNAL, width: 0.6 });
for (const y of [3.15, 3.55, 3.95, 4.35, 4.75]) {
  arrow(xIn1, y, xIn2, y, SIGNAL, 0.8, 0.82);
}
label("$U_infinity$", (xIn1 + xIn2) / 2, 4.86, { anchor: "above", size: 9 });

// Cilindro solido (disegnato sopra scia e linee di corrente)
circle(cylX, cylY, cylR, { fill: SOLID, stroke: BLACK, width: 1.05 });
circle(cylX - 0.08, cylY + 0.08, cylR * 0.62, { fill: "#f1f4f8", stroke: null });
circle(cylX, cylY, cylR, { fill: null, stroke: BLACK, width: 1.05 });

// Quota del diametro D con sfondo pulito per massima leggibilità
const xDimD = 1.24;
line(cylX, cylY + cylR, xDimD - 0.05, cylY + cylR, { stroke: BLACK, width: 0.45 });
line(cylX, cylY - cylR, xDimD - 0.05, cylY - cylR, { stroke: BLACK, width: 0.45 });
doubleArrow(xDimD, cylY - cylR, xDimD, cylY + cylR, BLACK, 0.5, 0.78);
rectPoly(xDimD - 0.28, cylY - 0.13, xDimD - 0.04, cylY + 0.13, { fill: BG_CFD, stroke: null });
label("$D$", xDimD - 0.06, cylY, { anchor: "left", size: 9 });

// Sonda di misura P (con etichetta in zona libera sopra il mirino)
const probeX = 4.92, probeY = cylY;
circle(probeX, probeY, 0.15, { fill: BG_CFD, stroke: null });
line(probeX - 0.13, probeY, probeX + 0.13, probeY, { stroke: BLACK, width: 0.55 });
line(probeX, probeY - 0.13, probeX, probeY + 0.13, { stroke: BLACK, width: 0.55 });
circle(probeX, probeY, 0.075, { fill: "#ffffff", stroke: BLACK, width: 0.65 });
circle(probeX, probeY, 0.035, { fill: BLACK, stroke: null });
rectPoly(probeX - 0.11, probeY + 0.16, probeX + 0.11, probeY + 0.39, { fill: BG_CFD, stroke: null });
label("$P$", probeX, probeY + 0.18, { anchor: "above", size: 9 });

// Barra colore vorticità omega_z a destra del dominio
const cbX1 = 6.92, cbX2 = 7.09;
const cbY1 = domY1 + 0.18, cbY2 = domY2 - 0.22;
const cbColors = [
  BLUE_LEVELS[4], BLUE_LEVELS[3], BLUE_LEVELS[2], BLUE_LEVELS[1], BLUE_LEVELS[0],
  RED_LEVELS[0],  RED_LEVELS[1],  RED_LEVELS[2],  RED_LEVELS[3],  RED_LEVELS[4]
];
const cbH = (cbY2 - cbY1) / cbColors.length;
for (let i = 0; i < cbColors.length; i++) {
  rectPoly(cbX1, cbY1 + i * cbH, cbX2, cbY1 + (i + 1) * cbH, { fill: cbColors[i], stroke: null });
}
rectPoly(cbX1, cbY1, cbX2, cbY2, { fill: null, stroke: BORDER, width: 0.5 });
label("$omega_z$", (cbX1 + cbX2) / 2, cbY2 + 0.07, { anchor: "above", size: 8.5 });
label("$+$", cbX2 + 0.05, cbY2 - 0.04, { anchor: "right", size: 7.5 });
label("$0$", cbX2 + 0.05, (cbY1 + cbY2) / 2, { anchor: "right", size: 7.5 });
label("$-$", cbX2 + 0.05, cbY1 + 0.04, { anchor: "right", size: 7.5 });

// =========================================================
// PANNELLO INFERIORE: SEGNALE TEMPORALE DELLA SONDA u(t)
// =========================================================
const x0 = 0.85, y0 = 0.25;
const tLen = 5.95, uLen = 2.10;
const plotX2 = x0 + tLen - 0.22;
const plotY2 = y0 + uLen - 0.14;

// Sfondo e griglia del grafico
rectPoly(x0, y0, plotX2, plotY2, { fill: BG_PLOT, stroke: null });

const nGridX = 6;
for (let i = 1; i <= nGridX; i++) {
  const gx = x0 + (i / nGridX) * (plotX2 - x0);
  line(gx, y0, gx, plotY2, { stroke: GRID, width: 0.4 });
  line(gx, y0 - 0.045, gx, y0, { stroke: BLACK, width: 0.5 });
}
const nGridY = 4;
for (let j = 1; j <= nGridY; j++) {
  const gy = y0 + (j / nGridY) * (plotY2 - y0);
  line(x0, gy, plotX2, gy, { stroke: GRID, width: 0.4 });
  line(x0 - 0.045, gy, x0, gy, { stroke: BLACK, width: 0.5 });
}

// Parametri del segnale u(t) (3 periodi esatti allineati al bordo destro del grafico)
const yMean = y0 + 0.85;
const amp = 0.52;
const T0 = 1.90;
const periods = 3.0;
const tSpan = periods * T0;
const phi0 = 0;

function uSignal(t) {
  const th = (2 * Math.PI * t) / T0 + phi0;
  const wave = (Math.sin(th) - 0.08 * Math.cos(2 * th)) / 1.08;
  return yMean + amp * wave;
}

const sinPts = [];
const nSin = 240;
for (let i = 0; i <= nSin; i++) {
  const t = (i / nSin) * tSpan;
  sinPts.push([x0 + t, uSignal(t)]);
}

// Area sfumata chiara rispetto al valor medio
const fillPts = [[x0, yMean], ...sinPts, [x0 + tSpan, yMean]];
polygon(fillPts, { fill: SIGNAL_FILL, stroke: null });

// Linea del valor medio
line(x0, yMean, plotX2, yMean, { stroke: AUX, width: 0.55, dash: "dashed" });
label("$overline(u)$", plotX2 + 0.06, yMean, { anchor: "right", size: 8.5 });

// Curva del segnale u(t)
polyline(sinPts, { stroke: SIGNAL, width: 1.0, cap: "round", join: "round" });

// Assi t e u(t)
arrow(x0, y0, x0 + tLen, y0, BLACK, 0.85, 0.92);
arrow(x0, y0, x0, y0 + uLen, BLACK, 0.85, 0.92);
label("$t$", x0 + tLen + 0.08, y0, { anchor: "right", size: 9 });
label("$u(t)$", x0 - 0.09, y0 + uLen - 0.04, { anchor: "left", size: 9 });

// Creste e quote di periodo T_0 e ampiezza A in zone completamente libere
const xCrest0 = x0 + T0 * (0.25 - phi0 / (2 * Math.PI));
const xCrest1 = xCrest0 + T0;
const xCrest2 = xCrest1 + T0;
const yCrest = yMean + amp;

const yDimT = yCrest + 0.22;
line(xCrest0, yCrest, xCrest0, yDimT + 0.05, { stroke: BLACK, width: 0.45 });
line(xCrest1, yCrest, xCrest1, yDimT + 0.05, { stroke: BLACK, width: 0.45 });
doubleArrow(xCrest0, yDimT, xCrest1, yDimT, BLACK, 0.5, 0.82);
label("$T_0$", (xCrest0 + xCrest1) / 2, yDimT + 0.06, { anchor: "above", size: 9 });

const xDimA = xCrest2 + 0.92;
line(xCrest2, yCrest, xDimA + 0.05, yCrest, { stroke: AUX, width: 0.45, dash: "dashed" });
doubleArrow(xDimA, yMean, xDimA, yCrest, BLACK, 0.5, 0.82);
label("$A$", xDimA + 0.08, yMean + amp * 0.5, { anchor: "right", size: 9 });
```)
