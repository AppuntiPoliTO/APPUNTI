// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Parametri geometrici della parete curva (larghezza totale <= 5 cm)
const x0 = -0.05;
const y0 = -0.35;
const a = 0.18;
const xLeft = -2.25;
const xRight = 2.15;
const yBase = -1.25;

function wallY(x) {
  return y0 - a * (x - x0) * (x - x0);
}

function wallSlope(x) {
  return -2 * a * (x - x0);
}

function wallTangent(x) {
  const m = wallSlope(x);
  const len = Math.hypot(1, m);
  return [1 / len, m / len];
}

function wallNormal(x) {
  const [tx, ty] = wallTangent(x);
  return [-ty, tx];
}

// Spessore dello strato limite delta(x)
function deltaAt(x) {
  const t = (x - xLeft) / (xRight - xLeft);
  return 0.26 + 0.44 * Math.pow(Math.max(0, t), 0.72);
}

// Freccia con punta triangolare piena
function arrow(x1, y1, x2, y2, opts = {}) {
  const color = opts.stroke || "black";
  const w = opts.width || 0.7;
  const headLen = opts.headLen || 0.10;
  const headW = opts.headW || 0.04;
  const dx = x2 - x1;
  const dy = y2 - y1;
  const L = Math.hypot(dx, dy);
  if (L < 1e-4) return;
  const ux = dx / L;
  const uy = dy / L;
  const bx = x2 - ux * headLen;
  const by = y2 - uy * headLen;

  line(x1, y1, bx, by, {
    stroke: color,
    width: w,
    dash: opts.dash || "solid",
  });
  polygon(
    [
      [x2, y2],
      [bx - uy * headW, by + ux * headW],
      [bx + uy * headW, by - ux * headW],
    ],
    { fill: color, stroke: null }
  );
}

// Punta di freccia orientata su una curva
function arrowHead(x, y, ux, uy, color, headLen = 0.11, headW = 0.042) {
  const bx = x - ux * headLen;
  const by = y - uy * headLen;
  polygon(
    [
      [x, y],
      [bx - uy * headW, by + ux * headW],
      [bx + uy * headW, by - ux * headW],
    ],
    { fill: color, stroke: null }
  );
}

// Colori
const colGreen = "#2b6e35";
const colBrown = "#8c3824";
const colBlue = "#234f8c";
const colGray = "#666666";
const colBody = "#eeeeee";

// 1. Corpo solido grigio chiaro e profilo della parete
const wallPts = [];
const nWall = 80;
for (let i = 0; i <= nWall; i++) {
  const x = lerp(xLeft, xRight, i / nWall);
  wallPts.push([x, wallY(x)]);
}
polygon([[xLeft, yBase], ...wallPts, [xRight, yBase]], {
  fill: colBody,
  stroke: null,
});
polyline(wallPts, { stroke: "black", width: 1.6, cap: "round" });

// Freccia coordinata curvilinea s nel corpo
arrow(-1.85, -1.16, -1.42, -0.92, {
  stroke: colGray,
  width: 0.75,
  headLen: 0.11,
  headW: 0.04,
});
label("$s$", -1.55, -1.16, { color: colGray, size: 8 });

// 2. Linea verticale tratteggiata in corrispondenza del massimo
line(x0, 0.16, x0, 1.02, {
  stroke: "#444444",
  width: 0.7,
  dash: "dashed",
});

// 3. Bordo dello strato limite delta(s)
const blPts = [];
for (let i = 0; i <= 80; i++) {
  const x = lerp(xLeft + 0.05, 2.38, i / 80);
  const yw = wallY(x);
  const [nx, ny] = wallNormal(x);
  const d = deltaAt(x);
  blPts.push([x + nx * d, yw + ny * d]);
}
polyline(blPts, { stroke: colGray, width: 0.8, dash: "dotted" });
label("$delta(s)$", -2.22, -0.78, { color: colGray, size: 7.5, anchor: "center" });

// 4. Linea di corrente esterna (U_inf)
function drawStreamline(yPeak, yLeftEnd, yRightEnd, xL, xR) {
  const ptsL = [];
  for (let i = 0; i <= 35; i++) {
    const t = i / 35;
    const x = lerp(xL, x0 - 0.03, t);
    const u = (x - x0) / (xL - x0);
    const y = yPeak - (yPeak - yLeftEnd) * Math.pow(u, 1.9);
    ptsL.push([x, y]);
  }
  polyline(ptsL, { stroke: "#777777", width: 0.75 });
  arrowHead(ptsL[ptsL.length - 1][0], ptsL[ptsL.length - 1][1], 1, 0, "#777777", 0.10, 0.038);

  const ptsR = [];
  for (let i = 0; i <= 40; i++) {
    const t = i / 40;
    const x = lerp(x0 + 0.03, xR, t);
    const u = (x - x0) / (xR - x0);
    const y = yPeak - (yPeak - yRightEnd) * Math.pow(u, 1.85);
    ptsR.push([x, y]);
  }
  polyline(ptsR, { stroke: "#777777", width: 0.75 });
  const pLast = ptsR[ptsR.length - 1];
  const pPrev = ptsR[ptsR.length - 2];
  const dl = Math.hypot(pLast[0] - pPrev[0], pLast[1] - pPrev[1]);
  arrowHead(
    pLast[0],
    pLast[1],
    (pLast[0] - pPrev[0]) / dl,
    (pLast[1] - pPrev[1]) / dl,
    "#777777",
    0.11,
    0.04
  );
}

drawStreamline(0.36, -0.40, -0.10, -2.05, 2.38);
label("$U_infinity$", -2.26, -0.40, { color: colGray, size: 7.5, anchor: "center" });

// 5. Profili di velocità lungo la parete
function drawVelocityProfile(xStation, nLen, uMax, uFunc, arrowFracs) {
  const px = xStation;
  const py = wallY(xStation);
  const [tx, ty] = wallTangent(xStation);
  const [nx, ny] = wallNormal(xStation);
  const d = deltaAt(xStation);

  // Asse normale n
  arrow(px, py, px + nx * nLen, py + ny * nLen, {
    stroke: colGray,
    width: 0.65,
    headLen: 0.09,
    headW: 0.034,
  });

  // Curva del profilo
  const samples = 45;
  const posPts = [];
  const negPts = [];
  for (let i = 0; i <= samples; i++) {
    const s = i / samples;
    const eta = s * d;
    const u = uMax * uFunc(s);
    const qx = px + nx * eta + tx * u;
    const qy = py + ny * eta + ty * u;
    if (u < -1e-4) {
      negPts.push([qx, qy]);
    } else {
      if (negPts.length > 0 && posPts.length === 0) {
        negPts.push([qx, qy]);
      }
      posPts.push([qx, qy]);
    }
  }

  if (negPts.length > 1) {
    polyline(negPts, { stroke: colBlue, width: 1.25, cap: "round" });
  }
  if (posPts.length > 1) {
    polyline(posPts, { stroke: colBrown, width: 1.25, cap: "round" });
  }

  // Vettori di velocità interni al profilo
  for (const s of arrowFracs) {
    const eta = s * d;
    const u = uMax * uFunc(s);
    if (Math.abs(u) < 0.035) continue;
    const ax1 = px + nx * eta;
    const ay1 = py + ny * eta;
    const ax2 = ax1 + tx * u;
    const ay2 = ay1 + ty * u;
    const isNeg = u < 0;
    arrow(ax1, ay1, ax2, ay2, {
      stroke: isNeg ? colBlue : colBrown,
      width: 0.65,
      headLen: Math.min(0.08, Math.abs(u) * 0.45),
      headW: 0.03,
    });
  }
}

// Stazione 1: gradiente favorevole
const x1 = -1.05;
drawVelocityProfile(
  x1,
  0.50,
  0.38,
  (s) => 1 - Math.pow(1 - s, 2.3),
  [0.25, 0.55, 0.92]
);
label("$bold(n)$", -1.42, -0.06, { color: "#222222", size: 7.5 });

// Stazione 2: cresta (p_min, U_max)
drawVelocityProfile(
  x0,
  0.56,
  0.48,
  (s) => 2 * s - s * s,
  [0.25, 0.55, 0.92]
);

// Punto verde sulla cresta
circle(x0, y0, 0.045, { fill: colGreen, stroke: null });
label("$p_\"min\" (U_\"max\")$", x0, y0 - 0.24, {
  color: colGreen,
  size: 7.5,
  anchor: "center",
});

// Stazione 3: punto di separazione S
const xS = 1.12;
const yS = wallY(xS);
drawVelocityProfile(
  xS,
  0.72,
  0.46,
  (s) => 3 * s * s - 2 * s * s * s,
  [0.36, 0.65, 0.94]
);
label("$bold(n)$", 1.56, 0.04, { color: "#222222", size: 7.5 });

// Linea di separazione blu tratteggiata
arrow(xS, yS, 2.42, yS, {
  stroke: colBlue,
  width: 0.95,
  dash: "dashed",
  headLen: 0.11,
  headW: 0.04,
});

// Punto blu di separazione S ed etichette
circle(xS, yS, 0.045, { fill: colBlue, stroke: null });
label("$bold(S)$", xS - 0.08, yS - 0.18, { color: colBlue, size: 8.5 });
label("$((partial u)/(partial n))_0 = 0$", 0.72, -1.10, {
  color: colBlue,
  size: 7.5,
});

// Stazione 4: flusso di ritorno
const x4 = 1.78;
drawVelocityProfile(
  x4,
  0.84,
  0.46,
  (s) => {
    const s0 = 0.38;
    if (s < s0) {
      const r = s / s0;
      return -0.40 * Math.sin(Math.PI * r);
    }
    const r = (s - s0) / (1 - s0);
    return Math.sin((Math.PI / 2) * r);
  },
  [0.14, 0.26, 0.58, 0.90]
);

label("$u$", 2.46, -0.46, { color: colBrown, size: 8 });
label("flusso di ritorno", 1.75, -1.46, { color: colBlue, size: 7.5 });

// 6. Titoli superiori (gradiente favorevole / avverso)
label("$(partial p)/(partial s) < 0$", -1.18, 0.92, {
  color: colGreen,
  size: 8.5,
});
label("(grad. favorevole)", -1.18, 0.56, {
  color: colGreen,
  size: 7.5,
});

label("$(partial p)/(partial s) > 0$", 1.15, 0.92, {
  color: colGreen,
  size: 8.5,
});
label("(grad. avverso)", 1.15, 0.56, {
  color: colGreen,
  size: 7.5,
});
```)
