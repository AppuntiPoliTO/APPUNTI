// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Parametri geometrici della parete curva
const x0 = -0.16;
const yPeak = 0.13;
const kWall = 0.084;
const xLeft = -4.35;
const xRight = 4.03;
const yBase = -1.36;

function wallY(x) {
  const dx = x - x0;
  return yPeak - kWall * dx * dx;
}

function wallFrame(x) {
  const dydx = -2 * kWall * (x - x0);
  const len = Math.hypot(1, dydx);
  const tx = 1 / len;
  const ty = dydx / len;
  const nx = -ty;
  const ny = tx;
  return { x, y: wallY(x), tx, ty, nx, ny };
}

function arrowHead(x, y, ux, uy, len, halfW, color) {
  const px = -uy;
  const py = ux;
  polygon([
    [x, y],
    [x - ux * len + px * halfW, y - uy * len + py * halfW],
    [x - ux * len - px * halfW, y - uy * len - py * halfW],
  ], { fill: color, stroke: null });
}

function drawArrow(x1, y1, x2, y2, opts = {}) {
  const color = opts.color || "#666666";
  const width = opts.width || 0.85;
  const headLen = opts.headLen || 0.14;
  const headW = opts.headW || 0.05;
  const dx = x2 - x1;
  const dy = y2 - y1;
  const L = Math.hypot(dx, dy);
  if (L < 1e-4) return;
  const ux = dx / L;
  const uy = dy / L;
  const shrink = Math.min(headLen * 0.75, L * 0.45);
  line(x1, y1, x2 - ux * shrink, y2 - uy * shrink, { stroke: color, width });
  arrowHead(x2, y2, ux, uy, Math.min(headLen, L * 0.65), headW, color);
}

// Corpo solido (riempimento grigio chiaro e contorno parete)
const wallPts = [];
for (const x of linspace(xLeft, xRight, 120)) {
  wallPts.push([x, wallY(x)]);
}
const bodyPoly = [...wallPts, [xRight, yBase], [xLeft, yBase]];
polygon(bodyPoly, { fill: "#ececec", stroke: null });
polyline(wallPts, { stroke: "#000000", width: 2.2, cap: "round" });

// Linea verticale tratteggiata di minimo di pressione
line(x0, yPeak, x0, 2.75, { stroke: "#555555", width: 0.9, dash: "dashed" });

// Bordo dello strato limite delta(s)
const deltaLeft = path({ stroke: "#666666", width: 1.0, dash: "densely-dotted" });
deltaLeft.moveTo(-4.40, -0.15).curveTo(-3.10, 0.85, -1.60, 1.44, x0, 1.44);
const deltaRight = path({ stroke: "#666666", width: 1.0, dash: "densely-dotted" });
deltaRight.moveTo(x0, 1.44).curveTo(1.30, 1.44, 2.80, 1.15, 4.10, 0.72);
label("$delta(s)$", -4.05, 0.45, { color: "#666666", size: 7.5 });

// Linee di corrente esterne (U_inf)
const sCol = "#777777";
// Linea superiore sinistra
bezier(-4.05, 1.12, -2.85, 1.85, -1.45, 2.15, x0, 2.15, { stroke: sCol, width: 0.85 });
arrowHead(x0, 2.15, 1, 0, 0.14, 0.048, sCol);
// Linea superiore destra
bezier(x0, 2.15, 1.25, 2.15, 2.70, 1.98, 4.00, 1.75, { stroke: sCol, width: 0.85 });
{
  const dx = 4.00 - 2.70, dy = 1.75 - 1.98, L = Math.hypot(dx, dy);
  arrowHead(4.00, 1.75, dx / L, dy / L, 0.14, 0.048, sCol);
}
// Linea inferiore sinistra
bezier(-4.28, 0.55, -3.00, 1.38, -1.55, 1.78, x0, 1.78, { stroke: sCol, width: 0.85 });
arrowHead(x0, 1.78, 1, 0, 0.14, 0.048, sCol);
// Linea inferiore destra
bezier(x0, 1.78, 1.30, 1.78, 2.80, 1.54, 4.14, 1.22, { stroke: sCol, width: 0.85 });
{
  const dx = 4.14 - 2.80, dy = 1.22 - 1.54, L = Math.hypot(dx, dy);
  arrowHead(4.14, 1.22, dx / L, dy / L, 0.14, 0.048, sCol);
}
label("$U_oo$", -4.35, 1.12, { color: "#666666", size: 8.5 });

// Freccia coordinata curvilinea s
drawArrow(-3.75, -1.30, -3.00, -0.84, { color: "#666666", width: 0.9, headLen: 0.14, headW: 0.05 });
label("$s$", -3.22, -1.18, { color: "#666666", size: 7.5 });

// Linea di separazione (blu tratteggiata)
const xSep = 1.32;
const ySep = wallY(xSep);
const blueCol = "#1f4e8c";
const redCol = "#8c3a26";
bezier(xSep, ySep, 2.35, 0.12, 3.45, 0.20, 4.52, 0.18, {
  stroke: blueCol,
  width: 1.35,
  dash: [5, 4],
});
arrowHead(4.56, 0.18, 1, -0.02, 0.16, 0.055, blueCol);

// Profilo 1: strato limite attaccato (gradiente di pressione favorevole)
function drawVelocityProfile(xBase, nLen, hProf, uFn, etas, opts = {}) {
  const f = wallFrame(xBase);
  const tipX = f.x + f.nx * nLen;
  const tipY = f.y + f.ny * nLen;
  drawArrow(f.x, f.y, tipX, tipY, { color: "#666666", width: 0.9, headLen: 0.14, headW: 0.048 });

  const nOffX = opts.nOffX ?? 0.14;
  const nOffY = opts.nOffY ?? 0.0;
  label("$bold(n)$", tipX + nOffX, tipY + nOffY, { color: "#333333", size: 7.5 });

  // Curva del profilo (gestisce eventuale cambio di segno)
  const N = 80;
  const posPts = [];
  const negPts = [];
  for (let i = 0; i <= N; i++) {
    const eta = i / N;
    const s = eta * hProf;
    const u = uFn(eta);
    const px = f.x + f.nx * s + f.tx * u;
    const py = f.y + f.ny * s + f.ty * u;
    if (opts.splitZero && eta <= opts.etaZero) {
      negPts.push([px, py]);
    } else {
      posPts.push([px, py]);
    }
  }
  if (negPts.length > 1) {
    polyline(negPts, { stroke: blueCol, width: 1.5, cap: "round" });
  }
  if (posPts.length > 1) {
    polyline(posPts, { stroke: redCol, width: 1.5, cap: "round" });
  }

  // Frecce interne del profilo
  for (const eta of etas) {
    const s = eta * hProf;
    const u = uFn(eta);
    const bx = f.x + f.nx * s;
    const by = f.y + f.ny * s;
    const ex = bx + f.tx * u;
    const ey = by + f.ty * u;
    const col = u < 0 ? blueCol : redCol;
    drawArrow(bx, by, ex, ey, { color: col, width: 0.85, headLen: 0.11, headW: 0.04 });
  }

  return { f, tipX, tipY };
}

// Profilo 1
drawVelocityProfile(
  -2.60,
  1.42,
  1.18,
  (eta) => 0.96 * (1 - Math.pow(1 - eta, 2.3)),
  [0.17, 0.33, 0.50, 0.67, 0.83, 1.0],
  { nOffX: -0.18, nOffY: 0.04 }
);

// Profilo 2 (punto di separazione S)
drawVelocityProfile(
  xSep,
  1.65,
  1.38,
  (eta) => 0.88 * (3 * eta * eta - 2 * eta * eta * eta),
  [0.18, 0.34, 0.50, 0.67, 0.83, 1.0],
  { nOffX: 0.16, nOffY: 0.02 }
);

// Profilo 3 (zona di ricircolo / flusso di ritorno)
const etaZero = 0.44;
const p3 = drawVelocityProfile(
  3.00,
  1.92,
  1.62,
  (eta) => {
    if (eta <= etaZero) {
      const t = eta / etaZero;
      return -0.32 * Math.sin(Math.PI * Math.pow(t, 0.85));
    }
    const t = (eta - etaZero) / (1 - etaZero);
    return 0.86 * Math.pow(t, 1.5);
  },
  [0.12, 0.24, 0.35, 0.58, 0.72, 0.86, 1.0],
  { splitZero: true, etaZero, nOffX: 0.16, nOffY: 0.02 }
);

// Etichetta u sul profilo 3
{
  const f = p3.f;
  const ux = f.x + f.nx * 1.62 + f.tx * 0.86;
  const uy = f.y + f.ny * 1.62 + f.ty * 0.86;
  label("$u$", ux + 0.16, uy - 0.02, { color: redCol, size: 8.5 });
}

// Punto di minimo di pressione p_min(U_max)
circle(x0, yPeak, 0.085, { fill: "#2e6b3e", stroke: null });
label("$bold(p_min (U_max))$", x0, -0.06, { anchor: "north", color: "#2e6b3e", size: 8.5 });

// Punto di separazione S ed etichette blu
circle(xSep, ySep, 0.08, { fill: blueCol, stroke: null });
label("$bold(S)$", xSep, ySep - 0.18, { anchor: "north", color: blueCol, size: 8.5 });
label("$((partial u) / (partial n))_0 = 0$", xSep, ySep - 0.46, { anchor: "north", color: blueCol, size: 7.5 });
label("flusso di ritorno", 2.85, -1.02, { anchor: "north", color: blueCol, size: 7.5 });
```)
