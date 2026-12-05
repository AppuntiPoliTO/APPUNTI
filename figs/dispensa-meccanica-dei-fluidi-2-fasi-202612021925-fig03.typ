// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Colori e costanti condivise
const COL_BLUE = "#1f4e8c";
const COL_RED = "#8c3824";
const COL_GREEN = "#2e6b3e";
const COL_GRAY = "#666666";
const COL_CYL = "#e6e6e6";

function arrowHead(x, y, ux, uy, len, halfW, color) {
  const nx = -uy, ny = ux;
  const bx = x - ux * len, by = y - uy * len;
  const mx = x - ux * (len * 0.78), my = y - uy * (len * 0.78);
  polygon(
    [
      [x, y],
      [bx + nx * halfW, by + ny * halfW],
      [mx, my],
      [bx - nx * halfW, by - ny * halfW],
    ],
    { fill: color, stroke: null }
  );
}

function drawArrow(x1, y1, x2, y2, color, width, headLen, headHalfW) {
  const dx = x2 - x1, dy = y2 - y1;
  const d = Math.hypot(dx, dy);
  const ux = dx / d, uy = dy / d;
  line(x1, y1, x2 - ux * (headLen * 0.72), y2 - uy * (headLen * 0.72), {
    stroke: color,
    width,
    cap: "round",
  });
  arrowHead(x2, y2, ux, uy, headLen, headHalfW, color);
}

function drawDoubleArrow(x1, y1, x2, y2, color, width, headLen, headHalfW) {
  const dx = x2 - x1, dy = y2 - y1;
  const d = Math.hypot(dx, dy);
  const ux = dx / d, uy = dy / d;
  line(
    x1 + ux * (headLen * 0.72),
    y1 + uy * (headLen * 0.72),
    x2 - ux * (headLen * 0.72),
    y2 - uy * (headLen * 0.72),
    { stroke: color, width }
  );
  arrowHead(x1, y1, -ux, -uy, headLen, headHalfW, color);
  arrowHead(x2, y2, ux, uy, headLen, headHalfW, color);
}

function cubicPoint(p0, p1, p2, p3, t) {
  const u = 1 - t;
  return [
    u * u * u * p0[0] + 3 * u * u * t * p1[0] + 3 * u * t * t * p2[0] + t * t * t * p3[0],
    u * u * u * p0[1] + 3 * u * u * t * p1[1] + 3 * u * t * t * p2[1] + t * t * t * p3[1],
  ];
}

function cubicTangent(p0, p1, p2, p3, t) {
  const u = 1 - t;
  const dx =
    3 * u * u * (p1[0] - p0[0]) +
    6 * u * t * (p2[0] - p1[0]) +
    3 * t * t * (p3[0] - p2[0]);
  const dy =
    3 * u * u * (p1[1] - p0[1]) +
    6 * u * t * (p2[1] - p1[1]) +
    3 * t * t * (p3[1] - p2[1]);
  const d = Math.hypot(dx, dy);
  return [dx / d, dy / d];
}

function drawOvalArrowArc(cx, cy, rx, ry, aStartDeg, aEndDeg, color, width, headLen, headHalfW) {
  const n = 28;
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const a = rad(lerp(aStartDeg, aEndDeg, i / n));
    pts.push([cx + rx * Math.cos(a), cy + ry * Math.sin(a)]);
  }
  polyline(pts, { stroke: color, width, cap: "round" });
  const pEnd = pts[n];
  const pPrev = pts[n - 1];
  const dx = pEnd[0] - pPrev[0], dy = pEnd[1] - pPrev[1];
  const d = Math.hypot(dx, dy);
  arrowHead(pEnd[0], pEnd[1], dx / d, dy / d, headLen, headHalfW, color);
}

function drawVorticityCross(x, y, clockwise) {
  const arm = 0.095;
  const ra = 0.145;
  line(x - arm, y, x + arm, y, { stroke: "black", width: 0.65 });
  line(x, y - arm, x, y + arm, { stroke: "black", width: 0.65 });

  const startDeg = clockwise ? 200 : 160;
  const endDeg = clockwise ? -55 : 415;
  arc(x, y, ra, startDeg, endDeg, { stroke: "black", width: 0.6, cap: "round" });

  const a = rad(endDeg);
  const ex = x + ra * Math.cos(a);
  const ey = y + ra * Math.sin(a);
  const ux = clockwise ? Math.sin(a) : -Math.sin(a);
  const uy = clockwise ? -Math.cos(a) : Math.cos(a);
  arrowHead(ex, ey, ux, uy, 0.095, 0.042, "black");
}

// ==================== PANNELLO SINISTRO ====================
const cx = 2.6;
const cy = 0.0;
const R = 1.15;
const thetaD = 110;
const phiD = 180 - thetaD;
const xd = cx + R * Math.cos(rad(phiD));
const yd = cy + R * Math.sin(rad(phiD));
const xClose = 6.3;

// Frecce corrente asintotica U_infinity
const uYs = [-1.25, -0.625, 0, 0.625, 1.25];
for (const uy of uYs) {
  drawArrow(0.12, uy, 1.02, uy, COL_RED, 0.9, 0.16, 0.062);
}
label("$U_infinity$", 0.56, 1.44, { anchor: "south", size: 9.5, color: COL_RED });

// Cilindro
circle(cx, cy, R, { fill: COL_CYL, stroke: "black", width: 1.0 });

// Superficie di contatto (elisione) tra le due bolle
line(cx + R, 0, 7.05, 0, { stroke: COL_GRAY, width: 0.75, dash: "dashed" });

// Due linee di corrente simmetriche
for (const sgn of [1, -1]) {
  const phiJoin = 155;
  const rStart = R + 0.05;
  const jx = cx + rStart * Math.cos(rad(phiJoin));
  const jy = sgn * rStart * Math.sin(rad(phiJoin));
  const tx = Math.sin(rad(phiJoin));
  const ty = -sgn * Math.cos(rad(phiJoin));

  const p = path({ stroke: COL_BLUE, width: 1.15, cap: "round" });
  p.moveTo(0.15, sgn * 0.22);
  p.curveTo(0.92, sgn * 0.22, jx - 0.28 * tx, jy - 0.28 * ty, jx, jy);

  const nArc = 32;
  for (let i = 1; i <= nArc; i++) {
    const t = i / nArc;
    const phi = lerp(phiJoin, phiD, t);
    const r = lerp(rStart, R, t * t);
    p.lineTo(cx + r * Math.cos(rad(phi)), sgn * r * Math.sin(rad(phi)));
  }

  const s0 = [xd, sgn * yd];
  const s1 = [4.15, sgn * 1.15];
  const s2 = [5.65, sgn * 0.85];
  const s3 = [xClose, 0];
  p.curveTo(s1[0], s1[1], s2[0], s2[1], s3[0], s3[1]);

  // Frecce direzionali sulle linee di corrente
  arrowHead(0.68, sgn * 0.22, 1, 0, 0.14, 0.055, COL_BLUE);
  const mp = cubicPoint(s0, s1, s2, s3, 0.45);
  const mt = cubicTangent(s0, s1, s2, s3, 0.45);
  arrowHead(mp[0], mp[1], mt[0], mt[1], 0.14, 0.055, COL_BLUE);
}

// Bolle di ricircolo contro-rotanti
const bx = 4.68;
const by = 0.44;
// Bolla superiore (oraria)
drawOvalArrowArc(bx, by, 0.78, 0.27, 165, 15, COL_RED, 0.9, 0.14, 0.055);
drawOvalArrowArc(bx, by, 0.78, 0.27, -15, -165, COL_RED, 0.9, 0.14, 0.055);
drawOvalArrowArc(bx, by, 0.39, 0.13, 160, 20, COL_RED, 0.65, 0.10, 0.042);
drawOvalArrowArc(bx, by, 0.39, 0.13, -20, -160, COL_RED, 0.65, 0.10, 0.042);

// Bolla inferiore (antioraria)
drawOvalArrowArc(bx, -by, 0.78, 0.27, 15, 165, COL_RED, 0.9, 0.14, 0.055);
drawOvalArrowArc(bx, -by, 0.78, 0.27, -165, -15, COL_RED, 0.9, 0.14, 0.055);
drawOvalArrowArc(bx, -by, 0.39, 0.13, 20, 160, COL_RED, 0.65, 0.10, 0.042);
drawOvalArrowArc(bx, -by, 0.39, 0.13, -160, -20, COL_RED, 0.65, 0.10, 0.042);

// Crocette ortogonali con freccetta circolare sullo strato limite a monte
const rVort = R + 0.29;
for (const th of [42, 76]) {
  const phi = 180 - th;
  const vx = cx + rVort * Math.cos(rad(phi));
  const vy = rVort * Math.sin(rad(phi));
  drawVorticityCross(vx, vy, true);
  drawVorticityCross(vx, -vy, false);
}

// Punti di distacco ed etichette
for (const sgn of [1, -1]) {
  circle(xd, sgn * yd, 0.065, { fill: "black", stroke: null });
  line(xd + 0.06, sgn * (yd + 0.09), xd + 0.38, sgn * (yd + 0.44), {
    stroke: "black",
    width: 0.5,
  });
  label("distacco", xd + 0.42, sgn * (yd + 0.47), {
    anchor: sgn > 0 ? "south" : "north",
    size: 8.5,
  });
}

// Etichetta superficie di contatto (elisione)
drawArrow(6.55, -1.02, 6.55, -0.07, COL_GRAY, 0.55, 0.11, 0.045);
label("superficie di contatto", 6.55, -1.10, {
  anchor: "north",
  size: 7.8,
  color: COL_GRAY,
});
label("(elisione)", 6.55, -1.39, {
  anchor: "north",
  size: 7.8,
  color: COL_GRAY,
});

// ==================== PANNELLO DESTRO ====================
const gx0 = 9.45;
const gw = 4.8;
const gx1 = gx0 + gw;
const gy0 = -1.65;
const gyTop = 1.95;

const yMax = 1.45;
const yMin = -1.25;
const yPlat = -0.88;

function xOfTheta(degVal) {
  return gx0 + gw * (degVal / 180);
}

function yPot(degVal) {
  const s = Math.sin(rad(degVal));
  return yMax - (yMax - yMin) * s * s;
}

function dyPotRad(degVal) {
  return -(yMax - yMin) * Math.sin(2 * rad(degVal));
}

function yReal(degVal) {
  const th1 = 100;
  const th2 = 120;
  if (degVal <= th1) return yPot(degVal);
  if (degVal >= th2) return yPlat;
  const t = (degVal - th1) / (th2 - th1);
  const dth = rad(th2 - th1);
  const y1 = yPot(th1);
  const m1 = dyPotRad(th1) * dth;
  const h00 = 2 * t * t * t - 3 * t * t + 1;
  const h10 = t * t * t - 2 * t * t + t;
  const h01 = -2 * t * t * t + 3 * t * t;
  return h00 * y1 + h10 * m1 + h01 * yPlat;
}

// Assi del grafico
drawArrow(gx0, gy0, gx1 + 0.42, gy0, "black", 0.85, 0.15, 0.058);
drawArrow(gx0, gy0, gx0, gyTop, "black", 0.85, 0.15, 0.058);
label("$theta$", gx1 + 0.46, gy0, { anchor: "west", size: 9.5 });
label("$p(theta)$", gx0, gyTop + 0.10, { anchor: "south", size: 9.5 });

// Linee guida orizzontali e verticali
const xHalf = xOfTheta(90);
const xTd = xOfTheta(thetaD);
const yTd = yReal(thetaD);

line(gx0, yMax, gx1 + 0.38, yMax, { stroke: "#999999", width: 0.45, dash: "dotted" });
line(gx0, yMin, xHalf, yMin, { stroke: "#999999", width: 0.45, dash: "dotted" });
line(gx1, yPlat, gx1 + 0.38, yPlat, { stroke: "#999999", width: 0.45, dash: "dotted" });
line(xTd, gy0, xTd, yTd, { stroke: COL_GRAY, width: 0.5, dash: "densely-dashed" });

// Curva a potenziale (tratteggiata blu)
const potPts = [];
const realPts = [];
const nSamples = 120;
for (let i = 0; i <= nSamples; i++) {
  const th = (180 * i) / nSamples;
  const x = xOfTheta(th);
  potPts.push([x, yPot(th)]);
  realPts.push([x, yReal(th)]);
}
polyline(potPts, { stroke: COL_BLUE, width: 1.15, dash: "dashed" });

// Curva reale (continua verde)
polyline(realPts, { stroke: COL_GREEN, width: 1.35, cap: "round" });

// Punto di distacco sul grafico
circle(xTd, yTd, 0.06, { fill: "black", stroke: null });

// Tacche ed etichette assi
line(gx0 - 0.08, yMax, gx0, yMax, { stroke: "black", width: 0.65 });
label("$p_\"max\"$", gx0 - 0.13, yMax, { anchor: "east", size: 8.5 });

line(gx0 - 0.08, yMin, gx0, yMin, { stroke: "black", width: 0.65 });
label("$p_\"min\"$", gx0 - 0.13, yMin, { anchor: "east", size: 8.5 });

label("$0$", gx0, gy0 - 0.12, { anchor: "north", size: 8.5 });

line(xHalf, gy0 - 0.08, xHalf, gy0, { stroke: "black", width: 0.65 });
label("$pi/2$", xHalf - 0.04, gy0 - 0.12, { anchor: "north", size: 8.5 });

line(xTd, gy0 - 0.08, xTd, gy0, { stroke: "black", width: 0.65 });
label("$theta_d$", xTd + 0.05, gy0 - 0.12, { anchor: "north", size: 8.5 });

line(gx1, gy0 - 0.08, gx1, gy0, { stroke: "black", width: 0.65 });
label("$pi$", gx1, gy0 - 0.12, { anchor: "north", size: 8.5 });

// Etichette delle curve
label("potenziale", xOfTheta(132), 0.36, { anchor: "east", size: 8, color: COL_BLUE });
label("reale", xOfTheta(148), yPlat + 0.12, { anchor: "south", size: 8, color: COL_GREEN });

// Quota verticale doppia freccia Delta p
const xDp = gx1 + 0.28;
drawDoubleArrow(xDp, yPlat, xDp, yMax, "black", 0.75, 0.14, 0.055);
label("$Delta p$", xDp + 0.11, (yMax + yPlat) / 2, { anchor: "west", size: 9.5 });
```)
