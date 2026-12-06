// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// parametri della scatola 3D (x, y, z) e proiezione ortografica
const X_MIN = -22, X_MAX = 22;
const Y_MIN = -28, Y_MAX = 28;
const Z_MIN = 0, Z_MAX = 52;

const phi = rad(46);
const theta = rad(20);
const cp = Math.cos(phi);
const sp = Math.sin(phi);
const ct = Math.cos(theta);
const st = Math.sin(theta);

const cx = 0.05;
const cy = 0.12;
const sx = 2.35;
const sy = 2.35;
const sz = 1.75;

function proj(x, y, z) {
  const nx = x / 22;
  const ny = y / 28;
  const nz = (z - 26) / 26;
  const px = nx * sx;
  const py = ny * sy;
  const pz = nz * sz;
  const u = px * cp + py * sp;
  const d = px * sp - py * cp;
  const v = pz * ct - d * st;
  return { x: cx + u, y: cy + v, d };
}

function line3D(p1, p2, opts) {
  const a = proj(p1[0], p1[1], p1[2]);
  const b = proj(p2[0], p2[1], p2[2]);
  polyline([[a.x, a.y], [b.x, b.y]], opts);
}

// griglia sui tre piani posteriori del box 3D (z = 0, x = X_MIN, y = Y_MAX)
const gridStyle = { stroke: "#e2e8f0", width: 0.45, opacity: 0.9 };
const xTicks = [-20, -10, 0, 10, 20];
const yTicks = [-20, -10, 0, 10, 20];
const zTicks = [0, 10, 20, 30, 40, 50];

for (const xv of xTicks) {
  line3D([xv, Y_MIN, Z_MIN], [xv, Y_MAX, Z_MIN], gridStyle);
  line3D([xv, Y_MAX, Z_MIN], [xv, Y_MAX, Z_MAX], gridStyle);
}
for (const yv of yTicks) {
  line3D([X_MIN, yv, Z_MIN], [X_MAX, yv, Z_MIN], gridStyle);
  line3D([X_MIN, yv, Z_MIN], [X_MIN, yv, Z_MAX], gridStyle);
}
for (const zv of zTicks) {
  line3D([X_MIN, Y_MIN, zv], [X_MIN, Y_MAX, zv], gridStyle);
  line3D([X_MIN, Y_MAX, zv], [X_MAX, Y_MAX, zv], gridStyle);
}

// spigoli posteriori del box 3D
const backEdgeStyle = { stroke: "#94a3b8", width: 0.65, opacity: 0.85 };
line3D([X_MIN, Y_MAX, Z_MIN], [X_MIN, Y_MAX, Z_MAX], backEdgeStyle);
line3D([X_MIN, Y_MIN, Z_MAX], [X_MIN, Y_MAX, Z_MAX], backEdgeStyle);
line3D([X_MIN, Y_MAX, Z_MAX], [X_MAX, Y_MAX, Z_MAX], backEdgeStyle);
line3D([X_MIN, Y_MAX, Z_MIN], [X_MIN, Y_MIN, Z_MIN], backEdgeStyle);
line3D([X_MIN, Y_MAX, Z_MIN], [X_MAX, Y_MAX, Z_MIN], backEdgeStyle);
line3D([X_MAX, Y_MAX, Z_MIN], [X_MAX, Y_MAX, Z_MAX], backEdgeStyle);

// assi principali (x, y, z)
const axisStyle = { stroke: "#334155", width: 0.9, cap: "round" };
line3D([X_MIN, Y_MIN, Z_MIN], [X_MAX, Y_MIN, Z_MIN], axisStyle);
line3D([X_MAX, Y_MIN, Z_MIN], [X_MAX, Y_MAX, Z_MIN], axisStyle);
line3D([X_MIN, Y_MIN, Z_MIN], [X_MIN, Y_MIN, Z_MAX], axisStyle);

// tacche e quote asse x
const tickStyle = { stroke: "#475569", width: 0.65 };
for (const xv of xTicks) {
  line3D([xv, Y_MIN, Z_MIN], [xv, Y_MIN - 1.6, Z_MIN], tickStyle);
  const tp = proj(xv, Y_MIN - 2.2, Z_MIN);
  label(`$${xv}$`, tp.x, tp.y, {
    anchor: "below-left",
    dx: -0.03,
    dy: -0.02,
    size: 7,
    color: "#475569",
  });
}
const xLbl = proj(0, Y_MIN - 9.0, Z_MIN);
label("$x$", xLbl.x, xLbl.y, {
  anchor: "below-left",
  size: 8.5,
  color: "#0f172a",
});

// tacche e quote asse y
for (const yv of yTicks) {
  line3D([X_MAX, yv, Z_MIN], [X_MAX + 1.4, yv, Z_MIN], tickStyle);
  const tp = proj(X_MAX + 2.0, yv, Z_MIN);
  label(`$${yv}$`, tp.x, tp.y, {
    anchor: "below-right",
    dx: 0.03,
    dy: -0.02,
    size: 7,
    color: "#475569",
  });
}
const yLbl = proj(X_MAX + 7.5, 0, Z_MIN);
label("$y$", yLbl.x, yLbl.y, {
  anchor: "below-right",
  size: 8.5,
  color: "#0f172a",
});

// tacche e quote asse z
for (const zv of zTicks) {
  const p0 = proj(X_MIN, Y_MIN, zv);
  polyline([[p0.x, p0.y], [p0.x - 0.10, p0.y]], tickStyle);
  label(`$${zv}$`, p0.x - 0.10, p0.y, {
    anchor: "left",
    dx: -0.06,
    size: 7,
    color: "#475569",
  });
}
const zMid = proj(X_MIN, Y_MIN, 26);
label("$z$", zMid.x - 0.56, zMid.y, {
  anchor: "left",
  size: 8.5,
  color: "#0f172a",
});

// integrazione RK4 dell'attrattore di Lorenz
const sigma = 10;
const rho = 28;
const beta = 8 / 3;

function deriv(x, y, z) {
  return [sigma * (y - x), x * (rho - z) - y, x * y - beta * z];
}

function rk4Step(x, y, z, dt) {
  const [k1x, k1y, k1z] = deriv(x, y, z);
  const [k2x, k2y, k2z] = deriv(x + 0.5 * dt * k1x, y + 0.5 * dt * k1y, z + 0.5 * dt * k1z);
  const [k3x, k3y, k3z] = deriv(x + 0.5 * dt * k2x, y + 0.5 * dt * k2y, z + 0.5 * dt * k2z);
  const [k4x, k4y, k4z] = deriv(x + dt * k3x, y + dt * k3y, z + dt * k3z);
  return [
    x + (dt / 6) * (k1x + 2 * k2x + 2 * k3x + k4x),
    y + (dt / 6) * (k1y + 2 * k2y + 2 * k3y + k4y),
    z + (dt / 6) * (k1z + 2 * k2z + 2 * k3z + k4z),
  ];
}

const dt = 0.005;
let bx = 1.0, by = 1.0, bz = 1.0;
for (let i = 0; i < 1500; i++) {
  [bx, by, bz] = rk4Step(bx, by, bz, dt);
}

function integrateTrajectory(x0, y0, z0, steps, sampleEvery) {
  let x = x0, y = y0, z = z0;
  const out = [];
  for (let i = 0; i <= steps; i++) {
    if (i % sampleEvery === 0) out.push(proj(x, y, z));
    [x, y, z] = rk4Step(x, y, z, dt);
  }
  return out;
}

const steps = 7600;
const traj1 = integrateTrajectory(bx, by, bz, steps, 2);
const traj2 = integrateTrajectory(bx + 1e-4, by, bz, steps, 2);

let dMin = Infinity, dMax = -Infinity;
for (const p of traj1) {
  if (p.d < dMin) dMin = p.d;
  if (p.d > dMax) dMax = p.d;
}
for (const p of traj2) {
  if (p.d < dMin) dMin = p.d;
  if (p.d > dMax) dMax = p.d;
}

function colorFromStops(stops, t) {
  const s = clamp(t, 0, 1) * (stops.length - 1);
  const idx = Math.min(Math.floor(s), stops.length - 2);
  const f = s - idx;
  return [
    Math.round(lerp(stops[idx][0], stops[idx + 1][0], f)),
    Math.round(lerp(stops[idx][1], stops[idx + 1][1], f)),
    Math.round(lerp(stops[idx][2], stops[idx + 1][2], f)),
  ];
}

const blueStops = [
  [125, 179, 245],
  [37, 99, 235],
  [23, 58, 168],
];
const redStops = [
  [251, 164, 114],
  [225, 76, 36],
  [172, 24, 24],
];

const allSegs = [];
function collectSegments(pts, id, segLen) {
  for (let i = 0; i < pts.length - 1; i += segLen - 1) {
    const end = Math.min(i + segLen, pts.length);
    if (end - i < 2) break;
    const coords = [];
    let dSum = 0;
    for (let j = i; j < end; j++) {
      coords.push([pts[j].x, pts[j].y]);
      dSum += (pts[j].d - dMin) / (dMax - dMin);
    }
    allSegs.push({ id, coords, tDepth: dSum / (end - i) });
  }
}

collectSegments(traj1, 1, 18);
collectSegments(traj2, 2, 18);
allSegs.sort((a, b) => a.tDepth - b.tDepth);

for (const seg of allSegs) {
  const stops = seg.id === 1 ? blueStops : redStops;
  polyline(seg.coords, {
    stroke: colorFromStops(stops, seg.tDepth),
    width: 0.45 + 0.40 * seg.tDepth,
    opacity: 0.50 + 0.42 * seg.tDepth,
    cap: "round",
    join: "round",
  });
}

// punto iniziale comune
const pStart = proj(bx, by, bz);
circle(pStart.x, pStart.y, 0.08, { fill: "#ffffff", stroke: "#0f172a", width: 0.85 });
circle(pStart.x, pStart.y, 0.038, { fill: "#0f172a", stroke: null });

// legenda compatta dentro l'ingombro superiore destro del box 3D
const legX = 2.24, legY = 2.28, legW = 1.12, legH = 0.60;
rect(legX, legY, legW, legH, { fill: "#ffffff", stroke: "#cbd5e1", width: 0.55 });

polyline([[legX + 0.12, legY + 0.43], [legX + 0.54, legY + 0.43]], {
  stroke: "#1d4ed8",
  width: 1.4,
  cap: "round",
});
label("$T_1$", legX + 0.62, legY + 0.43, {
  anchor: "right",
  size: 7,
  color: "#1e293b",
});

polyline([[legX + 0.12, legY + 0.17], [legX + 0.54, legY + 0.17]], {
  stroke: "#dc2626",
  width: 1.4,
  cap: "round",
});
label("$T_2$", legX + 0.62, legY + 0.17, {
  anchor: "right",
  size: 7,
  color: "#1e293b",
});
```)