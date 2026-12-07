// Figura estratta da fig_grafico_cilindro.typ (riga 3) con LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw

#jsdraw(unit: 0.8cm, ```js
// Colori
const COL_BLACK = "#000000";
const COL_GREEN = "#2e6b3e";
const COL_GRAY = "#666666";

// Helper per punte di freccia e frecce rettilinee
function arrowHead(x, y, angleDeg, len, halfW, color) {
  const a = rad(angleDeg);
  const ca = Math.cos(a), sa = Math.sin(a);
  const bx = x - len * ca;
  const by = y - len * sa;
  const nx = -sa, ny = ca;
  polygon([
    [x, y],
    [bx + halfW * nx, by + halfW * ny],
    [bx - halfW * nx, by - halfW * ny],
  ], { fill: color, stroke: null });
}

function drawArrow(x1, y1, x2, y2, opts = {}) {
  const color = opts.stroke ?? COL_BLACK;
  const width = opts.width ?? 0.9;
  const headLen = opts.headLen ?? 0.16;
  const headHalfW = opts.headHalfW ?? 0.055;
  const ang = Math.atan2(y2 - y1, x2 - x1) * 180 / Math.PI;
  const dx = x2 - x1, dy = y2 - y1;
  const L = Math.hypot(dx, dy);
  const shorten = Math.min(headLen * 0.7, L * 0.5);
  const ex = x2 - (shorten / L) * dx;
  const ey = y2 - (shorten / L) * dy;
  line(x1, y1, ex, ey, { stroke: color, width });
  arrowHead(x2, y2, ang, headLen, headHalfW, color);
}

// ============================================================================
// Distribuzione di pressione p(theta)
// ============================================================================
const gx0 = 0;
const gW = 5.60;
const gxMid = gx0 + gW / 2;
const gxPi = gx0 + gW;
const gxEnd = gxPi + 0.48;

const gyAxis = -1.95;
const gyMin = -1.15;
const gyMax = 1.75;
const gyMid = (gyMax + gyMin) / 2;
const gAmp = (gyMax - gyMin) / 2;
const gyEnd = 2.40;

// Linea verticale tratteggiata grigia in theta = pi/2
line(gxMid, gyAxis, gxMid, gyMax + 0.30, {
  stroke: COL_GRAY,
  width: 0.75,
  dash: "dashed",
});

// Guida orizzontale sottile per p_min
line(gx0, gyMin, gxMid, gyMin, {
  stroke: COL_GRAY,
  width: 0.45,
  dash: "dotted",
});

// Assi cartesiani neri
drawArrow(gx0, gyAxis, gxEnd, gyAxis, {
  stroke: COL_BLACK,
  width: 0.9,
  headLen: 0.16,
  headHalfW: 0.055,
});
drawArrow(gx0, gyAxis, gx0, gyEnd, {
  stroke: COL_BLACK,
  width: 0.9,
  headLen: 0.16,
  headHalfW: 0.055,
});

// Tacche sull'asse delle ascisse
const tickHalf = 0.08;
line(gxMid, gyAxis - tickHalf, gxMid, gyAxis + tickHalf, {
  stroke: COL_BLACK,
  width: 0.7,
});
line(gxPi, gyAxis - tickHalf, gxPi, gyAxis + tickHalf, {
  stroke: COL_BLACK,
  width: 0.7,
});

// Tacche sull'asse delle ordinate
line(gx0 - tickHalf, gyMin, gx0 + tickHalf, gyMin, {
  stroke: COL_BLACK,
  width: 0.7,
});
line(gx0 - tickHalf, gyMax, gx0 + tickHalf, gyMax, {
  stroke: COL_BLACK,
  width: 0.7,
});

// Etichette assi e tacche
label("$0$", gx0, gyAxis - 0.14, { anchor: "below", color: COL_BLACK, size: 9 });
label("$pi slash 2$", gxMid, gyAxis - 0.14, {
  anchor: "below",
  color: COL_BLACK,
  size: 9,
});
label("$pi$", gxPi, gyAxis - 0.14, { anchor: "below", color: COL_BLACK, size: 9 });
label("$theta$", gxEnd + 0.10, gyAxis, {
  anchor: "right",
  color: COL_BLACK,
  size: 10,
});
label("$p(theta)$", gx0, gyEnd + 0.10, {
  anchor: "above",
  color: COL_BLACK,
  size: 10,
});

label("$p_\"max\"$", gx0 - 0.14, gyMax, {
  anchor: "left",
  color: COL_GREEN,
  size: 9,
});
label("$p_\"min\"$", gx0 - 0.14, gyMin, {
  anchor: "left",
  color: COL_GREEN,
  size: 9,
});

// Curva di pressione cosinusoidale p(theta)
const thetas = linspace(0, Math.PI, 120);
const pCurve = thetas.map((th) => [
  gx0 + (th / Math.PI) * gW,
  gyMid + gAmp * Math.cos(2 * th),
]);
polyline(pCurve, { stroke: COL_GREEN, width: 1.35 });

// Pallini verdi nei tre punti estremi della curva
for (const [px, py] of [
  [gx0, gyMax],
  [gxMid, gyMin],
  [gxPi, gyMax],
]) {
  circle(px, py, 0.08, { fill: COL_GREEN, stroke: "#ffffff", width: 0.6 });
}

// Etichette dei gradienti di pressione (favorevole e avverso)
label("$partial p slash partial s < 0$", gxMid - 0.85, 1.44, {
  anchor: "center",
  color: COL_GREEN,
  size: 7,
});
label("(favorevole)", gxMid - 0.85, 1.10, {
  anchor: "center",
  color: COL_GREEN,
  size: 7,
});

label("$partial p slash partial s > 0$", gxMid + 0.85, 1.44, {
  anchor: "center",
  color: COL_GREEN,
  size: 7,
});
label("(avverso)", gxMid + 0.85, 1.10, {
  anchor: "center",
  color: COL_GREEN,
  size: 7,
});
```)
