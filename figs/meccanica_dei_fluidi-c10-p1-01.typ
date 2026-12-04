// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const BLACK = "#000000";
const FLOW = "#8c3824";
const AUX = "#666666";
const SOLID = "#e6e6e6";

const AH = 0.13;
const AW = 0.045;

function arrowHead(x, y, ang, color) {
  const ca = Math.cos(ang), sa = Math.sin(ang);
  const bx = x - AH * ca, by = y - AH * sa;
  const nx = -sa * AW, ny = ca * AW;
  polygon(
    [[x, y], [bx + nx, by + ny], [bx - nx, by - ny]],
    { fill: color, stroke: null }
  );
}

function arrow(x1, y1, x2, y2, color, width) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const ex = x2 - AH * 0.75 * Math.cos(ang);
  const ey = y2 - AH * 0.75 * Math.sin(ang);
  line(x1, y1, ex, ey, { stroke: color, width });
  arrowHead(x2, y2, ang, color);
}

function doubleArrow(x1, y1, x2, y2, color, width) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const dx = AH * 0.75 * Math.cos(ang);
  const dy = AH * 0.75 * Math.sin(ang);
  line(x1 + dx, y1 + dy, x2 - dx, y2 - dy, { stroke: color, width });
  arrowHead(x2, y2, ang, color);
  arrowHead(x1, y1, ang + Math.PI, color);
}

function vortex(cx, cy, rMax, cw) {
  const turns = 1.75;
  const r0 = 0.05;
  const n = 90;
  const totalAng = turns * 2 * Math.PI;
  const endAng = cw ? Math.PI / 2 : -Math.PI / 2;
  const startAng = cw ? endAng + totalAng : endAng - totalAng;
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const s = i / n;
    const r = lerp(r0, rMax, s);
    const th = lerp(startAng, endAng, s);
    pts.push([cx + r * Math.cos(th), cy + r * Math.sin(th)]);
  }
  const pLast = pts[n];
  const pPrev = pts[n - 1];
  const tang = Math.atan2(pLast[1] - pPrev[1], pLast[0] - pPrev[0]);
  pts[n] = [
    pLast[0] - AH * 0.5 * Math.cos(tang),
    pLast[1] - AH * 0.5 * Math.sin(tang)
  ];
  polyline(pts, { stroke: FLOW, width: 0.9, cap: "round", join: "round" });
  arrowHead(pLast[0], pLast[1], tang, FLOW);
}

// Pannello superiore: corrente indisturbata
for (const y of [3.5, 3.9, 4.3]) {
  arrow(0.2, y, 0.85, y, FLOW, 0.9);
}
label("$U_infinity$", 0.525, 4.46, { anchor: "above", size: 9 });

// Cilindro e quota del diametro D
const cylX = 1.5, cylY = 3.9, cylR = 0.5;
circle(cylX, cylY, cylR, { fill: SOLID, stroke: BLACK, width: 1 });

const xDimD = 0.94;
line(cylX, cylY + cylR, xDimD - 0.06, cylY + cylR, { stroke: BLACK, width: 0.5 });
line(cylX, cylY - cylR, xDimD - 0.06, cylY - cylR, { stroke: BLACK, width: 0.5 });
doubleArrow(xDimD, cylY - cylR, xDimD, cylY + cylR, BLACK, 0.5);
label("$D$", xDimD - 0.08, 3.70, { anchor: "left", size: 9 });

// Scia di vortici alternati
const vortices = [
  [2.6, 4.25, true],
  [3.6, 3.55, false],
  [4.6, 4.25, true],
  [5.6, 3.55, false]
];
for (const [vx, vy, cw] of vortices) {
  vortex(vx, vy, 0.35, cw);
}

// Punto di misura P
circle(4.5, 3.9, 0.06, { fill: BLACK, stroke: null });
label("$P$", 4.5, 3.74, { anchor: "below", size: 9 });

// Pannello inferiore: assi t e u
const x0 = 0.65, y0 = 0.15;
const tLen = 6.2, uLen = 2.1;
const yMean = y0 + uLen / 2;

arrow(x0, y0, x0 + tLen, y0, BLACK, 0.9);
arrow(x0, y0, x0, y0 + uLen, BLACK, 0.9);
label("$t$", x0 + tLen + 0.1, y0, { anchor: "right", size: 9 });
label("$u(t)$", x0 - 0.1, y0 + uLen - 0.05, { anchor: "left", size: 9 });

// Linea del valor medio
const periods = 2.5;
const T0 = 2.3;
const tSpan = periods * T0;
const amp = 0.65;
const phi0 = Math.PI / 6;

line(x0, yMean, x0 + tSpan + 0.15, yMean, { stroke: AUX, width: 0.5, dash: "dashed" });

// Segnale sinusoidale u(t)
const sinPts = [];
const nSin = 200;
for (let i = 0; i <= nSin; i++) {
  const t = (i / nSin) * tSpan;
  const y = yMean + amp * Math.sin((2 * Math.PI * t) / T0 + phi0);
  sinPts.push([x0 + t, y]);
}
polyline(sinPts, { stroke: FLOW, width: 0.9, cap: "round", join: "round" });

// Creste e quote T_0 e A
const xCrest0 = x0 + T0 * (0.25 - phi0 / (2 * Math.PI));
const xCrest1 = xCrest0 + T0;
const xCrest2 = xCrest1 + T0;
const yCrest = yMean + amp;

const yDimT = yCrest + 0.19;
line(xCrest0, yCrest, xCrest0, yDimT + 0.06, { stroke: BLACK, width: 0.5 });
line(xCrest1, yCrest, xCrest1, yDimT + 0.06, { stroke: BLACK, width: 0.5 });
doubleArrow(xCrest0, yDimT, xCrest1, yDimT, BLACK, 0.5);
label("$T_0$", (xCrest0 + xCrest1) / 2, yDimT + 0.07, { anchor: "above", size: 9 });

doubleArrow(xCrest2, yMean, xCrest2, yCrest, BLACK, 0.5);
label("$A$", xCrest2 + 0.08, yMean + 0.25, { anchor: "right", size: 9 });
```)
