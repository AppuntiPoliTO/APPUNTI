// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Costanti colori e stili
const C_WALL = "black";
const C_HATCH = "#333333";
const C_CARD = "#e8e4da";
const C_VEL = "#8c3824";
const C_BL = "#1f4e8c";
const C_PRANDTL = "#2e6b3e";
const C_AUX = "#666666";
const C_DIM = "#222222";
const C_BOX_BG = "#f8f9fa";
const C_BOX_BD = "#cccccc";

// Funzioni di utilita' per frecce e tratteggio
function drawArrow(x1, y1, x2, y2, opts = {}) {
  const stroke = opts.stroke ?? "black";
  const width = opts.width ?? 0.7;
  const headLen = opts.headLen ?? 0.16;
  const headHalf = opts.headHalf ?? 0.055;
  const dx = x2 - x1;
  const dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  if (len < 1e-6) return;
  const ux = dx / len;
  const uy = dy / len;
  const nx = -uy;
  const ny = ux;
  const h = Math.min(headLen, len * 0.45);
  const bx = x2 - ux * h;
  const by = y2 - uy * h;

  line(x1, y1, bx + ux * 0.02, by + uy * 0.02, { stroke, width, cap: "butt" });
  polygon(
    [
      [x2, y2],
      [bx + nx * headHalf, by + ny * headHalf],
      [bx - nx * headHalf, by - ny * headHalf],
    ],
    { fill: stroke, stroke: null }
  );
}

function drawDimArrow(x1, y1, x2, y2, opts = {}) {
  const stroke = opts.stroke ?? C_DIM;
  const width = opts.width ?? 0.55;
  const headLen = opts.headLen ?? 0.15;
  const headHalf = opts.headHalf ?? 0.045;
  const dx = x2 - x1;
  const dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  if (len < 1e-6) return;
  const ux = dx / len;
  const uy = dy / len;
  const nx = -uy;
  const ny = ux;

  line(
    x1 + ux * (headLen - 0.02),
    y1 + uy * (headLen - 0.02),
    x2 - ux * (headLen - 0.02),
    y2 - uy * (headLen - 0.02),
    { stroke, width }
  );
  polygon(
    [
      [x1, y1],
      [x1 + ux * headLen + nx * headHalf, y1 + uy * headLen + ny * headHalf],
      [x1 + ux * headLen - nx * headHalf, y1 + uy * headLen - ny * headHalf],
    ],
    { fill: stroke, stroke: null }
  );
  polygon(
    [
      [x2, y2],
      [x2 - ux * headLen + nx * headHalf, y2 - uy * headLen + ny * headHalf],
      [x2 - ux * headLen - nx * headHalf, y2 - uy * headLen - ny * headHalf],
    ],
    { fill: stroke, stroke: null }
  );
}

function drawHatchStrip(xMin, xMax, yMin, yMax, spacing, slope = 1) {
  const cMin = yMin - slope * xMax;
  const cMax = yMax - slope * xMin;
  const step = spacing * Math.hypot(1, slope);
  style({ stroke: C_HATCH, width: 0.45 });
  for (let c = cMin + step * 0.5; c < cMax; c += step) {
    const pts = [];
    const yL = slope * xMin + c;
    if (yL >= yMin - 1e-9 && yL <= yMax + 1e-9) pts.push([xMin, clamp(yL, yMin, yMax)]);
    const yR = slope * xMax + c;
    if (yR >= yMin - 1e-9 && yR <= yMax + 1e-9) pts.push([xMax, clamp(yR, yMin, yMax)]);
    const xB = (yMin - c) / slope;
    if (xB > xMin + 1e-9 && xB < xMax - 1e-9) pts.push([xB, yMin]);
    const xT = (yMax - c) / slope;
    if (xT > xMin + 1e-9 && xT < xMax - 1e-9) pts.push([xT, yMax]);
    if (pts.length >= 2) {
      line(pts[0][0], pts[0][1], pts[1][0], pts[1][1]);
    }
  }
}

// ============================================================================
// PANNELLO SINISTRO: Meato tra bobina fissa e cartoncino mobile
// ============================================================================
const x0 = 0.2;
const L = 5.1;
const x1 = x0 + L;
const yBot = 1.85;
const H = 1.75;
const yTop = yBot + H;
const yMid = yBot + H / 2;
const wallT = 0.24;
const cardT = 0.14;
const xMerge = x0 + 0.5 * L;

// Spessore dello strato limite (profilo laminare ~ sqrt(x))
function deltaBL(x) {
  if (x <= x0) return 0;
  if (x >= xMerge) return H / 2;
  return (H / 2) * Math.sqrt((x - x0) / (xMerge - x0));
}

// Area leggermente ombreggiata degli strati limite
const blPtsBot = [];
const blPtsTop = [];
for (const x of linspace(x0, xMerge, 60)) {
  const d = deltaBL(x);
  blPtsBot.push([x, yBot + d]);
  blPtsTop.push([x, yTop - d]);
}

polygon([[x0, yBot], ...blPtsBot, [xMerge, yBot]], {
  fill: C_BL,
  fillOpacity: 0.08,
  stroke: null,
});
polygon([[x0, yTop], ...blPtsTop, [xMerge, yTop]], {
  fill: C_BL,
  fillOpacity: 0.08,
  stroke: null,
});

// Curve degli strati limite (superiore e inferiore)
polyline(blPtsBot, { stroke: C_BL, width: 1.05 });
polyline(blPtsTop, { stroke: C_BL, width: 1.05 });

// Profili di velocita' lungo il canale
const U0 = 0.46;
function velocityAt(x, y) {
  const d = deltaBL(x);
  const distWall = Math.min(y - yBot, yTop - y);
  if (distWall <= 0) return 0;
  if (d <= 1e-6) return U0;
  const uCore = U0 / (1 - (2 / 3) * (d / H));
  if (distWall >= d) return uCore;
  const eta = distWall / d;
  return uCore * (2 * eta - eta * eta);
}

const profileXs = [x0, x0 + 0.22 * L, x0 + 0.52 * L, x0 + 0.77 * L];
const nArrows = 7;

for (const pxBase of profileXs) {
  line(pxBase, yBot, pxBase, yTop, {
    stroke: C_VEL,
    width: 0.45,
    strokeOpacity: 0.45,
  });

  const envPts = [];
  for (const y of linspace(yBot, yTop, 50)) {
    envPts.push([pxBase + velocityAt(pxBase, y), y]);
  }
  polyline(envPts, { stroke: C_VEL, width: 1.0 });

  for (let i = 1; i <= nArrows; i++) {
    const y = yBot + (H * i) / (nArrows + 1);
    const u = velocityAt(pxBase, y);
    if (u > 0.1) {
      drawArrow(pxBase, y, pxBase + u, y, {
        stroke: C_VEL,
        width: 0.65,
        headLen: 0.13,
        headHalf: 0.042,
      });
    }
  }
}

// Parete superiore: bobina (fissa, tratteggiata)
drawHatchStrip(x0, x1, yTop, yTop + wallT, 0.2, 1);
line(x0, yTop, x1, yTop, { stroke: C_WALL, width: 1.15 });
label("Bobina (fissa)", (x0 + x1) / 2, yTop + wallT + 0.08, {
  anchor: "south",
  size: 8.2,
  color: C_DIM,
});

// Parete inferiore: cartoncino (mobile)
polygon(
  [
    [x0, yBot - cardT],
    [x1, yBot - cardT],
    [x1, yBot],
    [x0, yBot],
  ],
  { fill: C_CARD, stroke: C_WALL, width: 0.9 }
);
label("Cartoncino (mobile)", x0 + 1.45, yBot - cardT - 0.14, {
  anchor: "north",
  size: 8.0,
  color: C_DIM,
});

// Frecce delle forze agenti sul cartoncino (portanza F_L verso l'alto, peso P verso il basso)
const xFL = x0 + 3.55;
const xFP = x0 + 4.2;
const yFBot = yBot - cardT - 0.62;
const yFTop = yBot - cardT - 0.06;

drawArrow(xFL, yFBot, xFL, yFTop, {
  stroke: C_PRANDTL,
  width: 0.95,
  headLen: 0.15,
  headHalf: 0.048,
});
label("$F_L$", xFL - 0.1, (yFBot + yFTop) / 2, {
  anchor: "east",
  size: 8.5,
  color: C_PRANDTL,
});

drawArrow(xFP, yFTop, xFP, yFBot, {
  stroke: C_AUX,
  width: 0.95,
  headLen: 0.15,
  headHalf: 0.048,
});
label("$P$", xFP + 0.1, (yFBot + yFTop) / 2, {
  anchor: "west",
  size: 8.5,
  color: C_AUX,
});

// Quota verticale h a destra
const xDimH = x1 + 0.34;
style({ stroke: C_DIM, width: 0.45 });
line(x1 + 0.06, yBot, xDimH + 0.1, yBot);
line(x1 + 0.06, yTop, xDimH + 0.1, yTop);
drawDimArrow(xDimH, yBot, xDimH, yTop);
label("$h$", xDimH + 0.11, yMid, { anchor: "west", size: 9.5, color: C_DIM });

// Quota orizzontale L in basso (allineata all'asse h del pannello destro)
const yDimL = 0.75;
style({ stroke: C_DIM, width: 0.45 });
line(x0, yBot - cardT - 0.05, x0, yDimL - 0.1);
line(x1, yBot - cardT - 0.05, x1, yDimL - 0.1);
drawDimArrow(x0, yDimL, x1, yDimL);
label("$L$", (x0 + x1) / 2, yDimL - 0.09, { anchor: "north", size: 9.5, color: C_DIM });

// ============================================================================
// PANNELLO DESTRO: Grafico F_L(h) - Bernoulli vs Prandtl (viscoso)
// ============================================================================
const ox = 7.1;
const oy = 0.75;
const pw = 6.0;
const ph = 3.8;

const px = (u) => ox + u * pw;
const py = (v) => oy + v * ph;

// Assi cartesiani
drawArrow(ox, oy, ox + pw + 0.18, oy, {
  stroke: C_WALL,
  width: 0.9,
  headLen: 0.18,
  headHalf: 0.055,
});
drawArrow(ox, oy, ox, oy + ph + 0.18, {
  stroke: C_WALL,
  width: 0.9,
  headLen: 0.18,
  headHalf: 0.055,
});
label("$h$", ox + pw + 0.1, oy - 0.14, { anchor: "north", size: 9.5 });
label("$F_L$", ox - 0.14, oy + ph + 0.1, { anchor: "east", size: 9.5 });

// Funzioni delle curve in coordinate normalizzate u in [0, 1], v in [0, 1]
const vP = 0.38;
const aB = 0.16;
const uInst = 0.58;
const cB = vP * Math.pow(uInst + aB, 2);

function fBernoulli(u) {
  return cB / Math.pow(u + aB, 2);
}

function fPrandtl(u) {
  if (u <= 0) return 0;
  return fBernoulli(u) * (1 - Math.exp(-Math.pow(u / 0.28, 2.7)));
}

// Calcolo esatto del punto di equilibrio stabile (bisezione sul ramo crescente)
let lo = 0.01;
let hi = 0.3;
for (let k = 0; k < 40; k++) {
  const mid = 0.5 * (lo + hi);
  if (fPrandtl(mid) < vP) lo = mid;
  else hi = mid;
}
const uStab = 0.5 * (lo + hi);

// Retta orizzontale tratteggiata P (peso)
const yP = py(vP);
line(ox, yP, ox + pw, yP, {
  stroke: C_AUX,
  width: 0.85,
  dash: "dashed",
});
label("$P$ (peso)", ox + pw - 0.04, yP + 0.1, {
  anchor: "south-east",
  size: 8.5,
  color: C_AUX,
});

// Proiezioni verticali sull'asse h per h_eq e h_inst
const xStab = px(uStab);
const xInst = px(uInst);

line(xStab, oy, xStab, yP, {
  stroke: C_PRANDTL,
  width: 0.55,
  dash: "dotted",
});
label("$h_\"eq\"$", xStab, oy - 0.1, {
  anchor: "north",
  size: 8.2,
  color: C_PRANDTL,
});

line(xInst, oy, xInst, yP, {
  stroke: C_BL,
  width: 0.55,
  dash: "dotted",
});
label("$h_\"inst\"$", xInst, oy - 0.1, {
  anchor: "north",
  size: 8.2,
  color: C_BL,
});

// Curva Bernoulli (blu)
const uBStart = Math.sqrt(cB / 0.98) - aB;
const uEnd = 0.96;
const bernoulliPts = [];
for (const u of linspace(uBStart, uEnd, 80)) {
  bernoulliPts.push([px(u), py(fBernoulli(u))]);
}
polyline(bernoulliPts, { stroke: C_BL, width: 1.25 });

// Curva Prandtl viscoso (verde)
const prandtlPts = [];
for (const u of linspace(0, uEnd, 120)) {
  prandtlPts.push([px(u), py(fPrandtl(u))]);
}
polyline(prandtlPts, { stroke: C_PRANDTL, width: 1.15 });

// Frecce orizzontali di richiamo verso l'equilibrio stabile
drawArrow(xStab - 0.56, yP, xStab - 0.14, yP, {
  stroke: C_PRANDTL,
  width: 0.85,
  headLen: 0.13,
  headHalf: 0.045,
});
drawArrow(xStab + 0.56, yP, xStab + 0.14, yP, {
  stroke: C_PRANDTL,
  width: 0.85,
  headLen: 0.13,
  headHalf: 0.045,
});

// Frecce orizzontali in allontanamento dall'equilibrio instabile
drawArrow(xInst - 0.14, yP, xInst - 0.56, yP, {
  stroke: C_BL,
  width: 0.85,
  headLen: 0.13,
  headHalf: 0.045,
});
drawArrow(xInst + 0.14, yP, xInst + 0.56, yP, {
  stroke: C_BL,
  width: 0.85,
  headLen: 0.13,
  headHalf: 0.045,
});

// Marcatori dei punti di equilibrio
circle(xStab, yP, 0.085, { fill: C_PRANDTL, stroke: C_PRANDTL, width: 0.8 });
circle(xInst, yP, 0.085, { fill: "white", stroke: C_BL, width: 1.05 });

// Etichette curve
label("Bernoulli", px(0.33), py(0.92), {
  anchor: "west",
  size: 8.5,
  color: C_BL,
});
label("Prandtl \\ (viscoso)", px(0.245), py(0.74), {
  anchor: "south-east",
  size: 8.5,
  color: C_PRANDTL,
});

// Etichetta Equilibrio stabile con richiamo sottile
line(xStab + 0.08, yP - 0.11, xStab + 0.65, yP - 0.58, {
  stroke: C_PRANDTL,
  width: 0.45,
});
label("Equilibrio \\ stabile", xStab + 0.72, yP - 0.62, {
  anchor: "north",
  size: 8.5,
  color: C_PRANDTL,
});

// Etichetta Equilibrio instabile con richiamo sottile
line(xInst + 0.08, yP + 0.11, xInst + 0.56, yP + 0.56, {
  stroke: C_BL,
  width: 0.45,
});
label("Equilibrio \\ instabile", xInst + 0.68, yP + 0.6, {
  anchor: "south",
  size: 8.5,
  color: C_BL,
});

// Riquadro esplicativo del verso delle frecce (in alto a destra)
const bx0 = ox + pw - 2.85;
const bx1 = ox + pw + 0.05;
const by0 = py(0.82);
const by1 = py(1.01);

polygon(
  [
    [bx0, by0],
    [bx1, by0],
    [bx1, by1],
    [bx0, by1],
  ],
  { fill: C_BOX_BG, stroke: C_BOX_BD, width: 0.45 }
);
label("$F_L > P arrow.r.double$ sale ($h arrow.b$, $arrow.l$)", bx0 + 0.12, by1 - 0.2, {
  anchor: "west",
  size: 7.2,
  color: C_DIM,
});
label("$F_L < P arrow.r.double$ scende ($h arrow.t$, $arrow.r$)", bx0 + 0.12, by0 + 0.2, {
  anchor: "west",
  size: 7.2,
  color: C_DIM,
});
```)