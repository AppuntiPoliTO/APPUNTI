// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
// Disegno creato con Studio di LocalTypst (riproporzionato per la colonna della griglia)
#jsdraw(unit: 0.95cm, ```js
// Scia di von Kármán a valle di un cilindro circolare (Re > 40)
// Cilindro ingrandito (D = 0.88) e scia scalata mantenendo le stesse dimensioni d'immagine
const X0 = -3.6, X1 = 3.4;
const cylX = -2.60, cylY = 0.0, cylR = 0.44;
const a = 2.6;
const k = (2 * Math.PI) / a;
const xTop = -1.0;           // primo vortice della fila superiore

const red = "#8c3824";       // linee di corrente (c-vel)
const blue = "#1f4e8c";      // strutture vorticose (c-norm)
const aux = "#666666";       // linee ausiliarie (c-aux)
const ink = "#000000";

function drawArrowHead(x, y, angleRad, size, color) {
  const spread = 0.44;
  polygon([
    [x, y],
    [x - size * Math.cos(angleRad - spread), y - size * Math.sin(angleRad - spread)],
    [x - size * Math.cos(angleRad + spread), y - size * Math.sin(angleRad + spread)]
  ], { stroke: null, fill: color });
}

// 1. Linea di ristagno a monte
line(X0, cylY, cylX - cylR, cylY, { stroke: red, width: 0.8 });
drawArrowHead(-3.26, cylY, 0, 0.13, red);

// 2. Linee di corrente esterne, deviate dal cilindro e dalla scia
const xs = linspace(X0, X1, 200);
const yLevels = [0.76, 1.11, 1.46];
function outerStreamY(x, y0) {
  const sgn = y0 >= 0 ? 1 : -1;
  const ay = Math.abs(y0);
  const dx = x - cylX;
  const cylDeflect = (cylR * cylR * ay) / (dx * dx + ay * ay + 0.04);
  const downstream = 0.5 * (1 + Math.tanh((dx - 0.1) / 0.55));
  const decay = Math.exp(-Math.max(0, ay - 0.72) / 0.75);
  const wakeGrowth = 0.24 + 0.10 * clamp((x - cylX) / (X1 - cylX), 0, 1);
  const wakeShift = downstream * wakeGrowth * decay;
  const undulation = downstream * 0.08 * decay * Math.cos(k * (x - xTop));
  return sgn * (ay + cylDeflect + wakeShift) + undulation;
}
for (const ay of yLevels) {
  for (const sgn of [1, -1]) {
    const y0 = sgn * ay;
    polyline(xs.map(x => [x, outerStreamY(x, y0)]), { stroke: red, width: 0.8 });
    drawArrowHead(-3.26, outerStreamY(-3.26, y0), 0, 0.12, red);
  }
}

// 3. Linea mediana sinuosa della scia
const xsWake = linspace(-1.70, X1, 160);
polyline(xsWake.map(x => {
  const t = clamp((x + 1.70) / (X1 + 1.70), 0, 1);
  return [x, lerp(0.40, 0.49, t) * Math.cos(k * (x - xTop))];
}), { stroke: aux, width: 0.65, dash: "dashed" });

// 4. Vortici alternati: sopra orari (dir = -1), sotto antiorari (dir = +1)
const vortices = [
  // [cx, cy, r, dir]
  [-1.0,  0.42, 0.34, -1],
  [ 0.3, -0.44, 0.37,  1],
  [ 1.6,  0.46, 0.39, -1],
  [ 2.9, -0.48, 0.41,  1]
];

// Strati di taglio che si staccano dal cilindro (circa ±82°)
bezier(cylX + cylR * Math.cos(rad(82)), cylR * Math.sin(rad(82)),
       -2.10, 0.60, -1.55, 0.78, -1.12, 0.74,
       { stroke: blue, width: 1.05, cap: "round" });
bezier(cylX + cylR * Math.cos(rad(-82)), cylR * Math.sin(rad(-82)),
       -1.85, -0.60, -0.55, -0.86, 0.24, -0.80,
       { stroke: blue, width: 1.05, cap: "round" });

// Collegamenti tra vortici consecutivi
for (let i = 0; i + 1 < vortices.length; i++) {
  const [xa, ya, ra] = vortices[i];
  const [xb, yb, rb] = vortices[i + 1];
  const p0 = [xa + 0.6 * ra, ya - Math.sign(ya) * 0.55 * ra];
  const p3 = [xb - 0.35 * rb, yb + Math.sign(yb) * 0.95 * rb];
  bezier(p0[0], p0[1],
         lerp(p0[0], p3[0], 0.35), lerp(p0[1], p3[1], 0.25),
         lerp(p0[0], p3[0], 0.65), lerp(p0[1], p3[1], 0.75),
         p3[0], p3[1],
         { stroke: blue, width: 0.95, cap: "round" });
}

function drawVortex(cx, cy, rOuter, dir, startAngleDeg, turns, showArrow) {
  const n = 120;
  const rInner = rOuter * 0.14;
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const t = i / n;
    const ang = rad(startAngleDeg + dir * t * turns * 360);
    const r = lerp(rOuter, rInner, Math.pow(t, 0.85));
    pts.push([cx + r * Math.cos(ang), cy + r * Math.sin(ang)]);
  }
  polyline(pts, { stroke: blue, width: 1.15, cap: "round", join: "round" });
  if (showArrow) {
    const idx = Math.floor(n * 0.10);
    const p0 = pts[idx - 1], p1 = pts[idx];
    drawArrowHead(p1[0], p1[1], Math.atan2(p1[1] - p0[1], p1[0] - p0[0]), 0.14, blue);
  }
  circle(cx, cy, 0.045, { stroke: null, fill: blue });
}

// Vortice nascente subito a valle del cilindro
drawVortex(-1.70, -0.22, 0.20, 1, -155, 1.3, false);
for (const [cx, cy, r, dir] of vortices) {
  drawVortex(cx, cy, r, dir, dir < 0 ? 145 : -145, 2.0, true);
}

// 5. Cilindro circolare
circle(cylX, cylY, cylR, { stroke: ink, width: 1.4, fill: "#e6e6e6" });
```)
