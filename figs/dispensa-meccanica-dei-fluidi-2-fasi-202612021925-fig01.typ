// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Colori e parametri generali
const COL_BLACK = "#000000";
const COL_CYL_FILL = "#e6e6e6";
const COL_FLOW_RED = "#8c3824";
const COL_STREAM_BLUE = "#1f4e8c";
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
// PANNELLO SINISTRO: campo di moto a potenziale attorno al cilindro
// ============================================================================
const R = 1.4;
const xMinFlow = -2.75;
const xMaxFlow = 2.75;

function streamlineY(x, c, radius) {
  const r2 = radius * radius;
  const yLo = Math.sqrt(Math.max(0, r2 - x * x));
  let y = Math.max(c, yLo + 0.15);
  for (let i = 0; i < 16; i++) {
    const d2 = x * x + y * y;
    const g = y * (1 - r2 / d2) - c;
    const gp = 1 - r2 / d2 + (2 * r2 * y * y) / (d2 * d2);
    y = Math.max(yLo + 1e-4, y - g / gp);
  }
  return y;
}

// Corrente uniforme U_infinito in ingresso
const xIn1 = -3.60;
const xIn2 = -2.95;
const yUniform = [-1.50, -0.75, 0, 0.75, 1.50];
for (const y of yUniform) {
  drawArrow(xIn1, y, xIn2, y, {
    stroke: COL_FLOW_RED,
    width: 0.95,
    headLen: 0.16,
    headHalfW: 0.055,
  });
}
label("$U_infinity$", (xIn1 + xIn2) / 2, 1.72, {
  anchor: "above",
  color: COL_FLOW_RED,
  size: 10,
});

// Linea di corrente separatrice (psi = 0)
line(xMinFlow, 0, -R, 0, { stroke: COL_STREAM_BLUE, width: 0.85 });
line(R, 0, xMaxFlow, 0, { stroke: COL_STREAM_BLUE, width: 0.85 });
arrowHead(-2.12, 0, 0, 0.14, 0.048, COL_STREAM_BLUE);
arrowHead(2.18, 0, 0, 0.14, 0.048, COL_STREAM_BLUE);

// Linee di corrente simmetriche (psi = +/- c)
const psiValues = [0.55, 1.05, 1.55, 2.05];
const xsFlow = linspace(xMinFlow, xMaxFlow, 140);
const arrowIdxLeft = 18;
const arrowIdxRight = 121;

for (const c of psiValues) {
  const upper = xsFlow.map((x) => [x, streamlineY(x, c, R)]);
  const lower = upper.map(([x, y]) => [x, -y]);

  polyline(upper, { stroke: COL_STREAM_BLUE, width: 0.85 });
  polyline(lower, { stroke: COL_STREAM_BLUE, width: 0.85 });

  for (const idx of [arrowIdxLeft, arrowIdxRight]) {
    const [x0, y0] = upper[idx - 1];
    const [x1, y1] = upper[idx];
    const [x2, y2] = upper[idx + 1];
    const angUp = Math.atan2(y2 - y0, x2 - x0) * 180 / Math.PI;
    arrowHead(x1, y1, angUp, 0.14, 0.048, COL_STREAM_BLUE);
    arrowHead(x1, -y1, -angUp, 0.14, 0.048, COL_STREAM_BLUE);
  }
}

// Sezione circolare del cilindro
circle(0, 0, R, { fill: COL_CYL_FILL, stroke: COL_BLACK, width: 1.1 });

// Riferimenti interni per l'angolo theta
line(-R, 0, R, 0, { stroke: COL_BLACK, width: 0.55, dash: "dash-dotted" });
circle(0, 0, 0.032, { fill: COL_BLACK, stroke: null });

const thetaDeg = 42;
const phiDeg = 180 - thetaDeg;
const rx = R * Math.cos(rad(phiDeg));
const ry = R * Math.sin(rad(phiDeg));
line(0, 0, rx, ry, { stroke: COL_BLACK, width: 0.7 });

// Arco nero dell'angolo theta (in senso orario da theta = 0)
const rArcTheta = 0.56;
arc(0, 0, rArcTheta, 180, phiDeg, { stroke: COL_BLACK, width: 0.8 });
arrowHead(
  rArcTheta * Math.cos(rad(phiDeg)),
  rArcTheta * Math.sin(rad(phiDeg)),
  phiDeg - 90,
  0.12,
  0.042,
  COL_BLACK
);
const phiMidTheta = 180 - thetaDeg / 2;
label(
  "$theta$",
  0.76 * Math.cos(rad(phiMidTheta)),
  0.76 * Math.sin(rad(phiMidTheta)),
  { anchor: "center", color: COL_BLACK, size: 9.5 }
);

// Freccia curva tangente alla parete per la coordinata curvilinea s
const rArcS = R + 0.15;
const phiS1 = 166;
const phiS2 = 126;
arc(0, 0, rArcS, phiS1, phiS2, { stroke: COL_BLACK, width: 0.85 });
arrowHead(
  rArcS * Math.cos(rad(phiS2)),
  rArcS * Math.sin(rad(phiS2)),
  phiS2 - 90,
  0.14,
  0.048,
  COL_BLACK
);
const phiSMid = (phiS1 + phiS2) / 2;
label(
  "$s$",
  (rArcS + 0.21) * Math.cos(rad(phiSMid)),
  (rArcS + 0.21) * Math.sin(rad(phiSMid)),
  { anchor: "center", color: COL_BLACK, size: 9.5 }
);

// Pallini verdi nei punti p_max (theta = 0), p_min (theta = pi/2), p_max (theta = pi)
const keyPts = [
  [-R, 0],
  [0, R],
  [R, 0],
];
for (const [px, py] of keyPts) {
  circle(px, py, 0.08, { fill: COL_GREEN, stroke: "#ffffff", width: 0.6 });
}

// Etichette dei tre punti notevoli sul cilindro
label("$p_\"max\"$", -R - 0.10, -0.14, {
  anchor: "below-left",
  color: COL_GREEN,
  size: 9,
});
label("$theta = 0$", -R - 0.10, -0.46, {
  anchor: "below-left",
  color: COL_BLACK,
  size: 8.5,
});

label("$p_\"min\"$", 0, R - 0.15, {
  anchor: "below",
  color: COL_GREEN,
  size: 9,
});
label("$theta = pi slash 2$", 0, R - 0.50, {
  anchor: "below",
  color: COL_BLACK,
  size: 8.5,
});

label("$p_\"max\"$", R + 0.10, -0.14, {
  anchor: "below-right",
  color: COL_GREEN,
  size: 9,
});
label("$theta = pi$", R + 0.10, -0.46, {
  anchor: "below-right",
  color: COL_BLACK,
  size: 8.5,
});

// ============================================================================
// PANNELLO DESTRO: distribuzione di pressione p(theta)
// ============================================================================
const gx0 = 4.20;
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
  size: 8.5,
});
label("(favorevole)", gxMid - 0.85, 1.10, {
  anchor: "center",
  color: COL_GREEN,
  size: 8,
});

label("$partial p slash partial s > 0$", gxMid + 0.85, 1.44, {
  anchor: "center",
  color: COL_GREEN,
  size: 8.5,
});
label("(avverso)", gxMid + 0.85, 1.10, {
  anchor: "center",
  color: COL_GREEN,
  size: 8,
});
```)
