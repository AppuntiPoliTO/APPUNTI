// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1.4cm, ```js
// sfondo bianco
rect(-5, -3.35, 10, 6.63, { fill: "#ffffff", stroke: null });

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
  const d = px * sp - py * cp; // positivo = piu vicino all'osservatore
  const v = pz * ct - d * st;
  return { x: cx + u, y: cy + v, d };
}

function line3D(p1, p2, opts) {
  const a = proj(p1[0], p1[1], p1[2]);
  const b = proj(p2[0], p2[1], p2[2]);
  polyline([[a.x, a.y], [b.x, b.y]], opts);
}

// font vettoriale minimale a tratti (compatibile con le sole primitive di jsdraw)
const oval0 = [];
for (let i = 0; i <= 12; i++) {
  const a = (i / 12) * Math.PI * 2;
  oval0.push([0.5 + 0.38 * Math.cos(a), 0.7 + 0.66 * Math.sin(a)]);
}

const GLYPHS = {
  "0": [oval0],
  "1": [
    [[0.26, 1.12], [0.54, 1.36], [0.54, 0.0]],
    [[0.24, 0.0], [0.84, 0.0]],
  ],
  "2": [
    [[0.14, 1.08], [0.30, 1.32], [0.58, 1.36], [0.82, 1.22], [0.86, 0.96], [0.70, 0.66], [0.14, 0.0], [0.88, 0.0]],
  ],
  "3": [
    [[0.16, 1.16], [0.36, 1.36], [0.68, 1.36], [0.86, 1.16], [0.82, 0.88], [0.56, 0.72], [0.38, 0.72]],
    [[0.56, 0.72], [0.84, 0.56], [0.88, 0.26], [0.68, 0.04], [0.36, 0.0], [0.14, 0.18]],
  ],
  "4": [
    [[0.72, 0.0], [0.72, 1.36], [0.10, 0.42], [0.92, 0.42]],
  ],
  "5": [
    [[0.82, 1.36], [0.22, 1.36], [0.18, 0.78], [0.46, 0.88], [0.74, 0.82], [0.88, 0.56], [0.84, 0.24], [0.64, 0.04], [0.34, 0.0], [0.14, 0.18]],
  ],
  "-": [
    [[0.16, 0.68], [0.84, 0.68]],
  ],
  "x": [
    [[0.12, 0.96], [0.88, 0.0]],
    [[0.88, 0.96], [0.12, 0.0]],
  ],
  "y": [
    [[0.12, 0.96], [0.50, 0.10]],
    [[0.88, 0.96], [0.32, -0.34], [0.16, -0.40]],
  ],
  "z": [
    [[0.14, 0.96], [0.86, 0.96], [0.14, 0.0], [0.86, 0.0]],
  ],
  "T": [
    [[0.08, 1.36], [0.92, 1.36]],
    [[0.50, 1.36], [0.50, 0.0]],
  ],
};

function drawLabel(x, y, str, opts) {
  const h = opts.size || 0.16;
  const scale = h / 1.36;
  const adv = 1.18 * scale;
  const totalW = str.length * adv - 0.18 * scale;
  let ox = x;
  if (opts.align === "center") ox = x - totalW * 0.5;
  else if (opts.align === "right") ox = x - totalW;
  const oy = y - h * 0.48;

  const strokeOpts = {
    stroke: opts.color || "#334155",
    width: opts.width || 0.7,
    cap: "round",
    join: "round",
  };

  for (let i = 0; i < str.length; i++) {
    const ch = str[i];
    const strokes = GLYPHS[ch];
    if (strokes) {
      for (const stPts of strokes) {
        const mapped = stPts.map(([gx, gy]) => [ox + gx * scale, oy + gy * scale]);
        polyline(mapped, strokeOpts);
      }
    }
    ox += adv;
  }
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
const axisStyle = { stroke: "#334155", width: 0.95, cap: "round" };
line3D([X_MIN, Y_MIN, Z_MIN], [X_MAX, Y_MIN, Z_MIN], axisStyle); // asse x
line3D([X_MAX, Y_MIN, Z_MIN], [X_MAX, Y_MAX, Z_MIN], axisStyle); // asse y
line3D([X_MIN, Y_MIN, Z_MIN], [X_MIN, Y_MIN, Z_MAX], axisStyle); // asse z

// tacche e quote asse x
const tickStyle = { stroke: "#475569", width: 0.7 };
for (const xv of xTicks) {
  line3D([xv, Y_MIN, Z_MIN], [xv, Y_MIN - 1.6, Z_MIN], tickStyle);
  const tp = proj(xv, Y_MIN - 4.8, Z_MIN);
  drawLabel(tp.x, tp.y, String(xv), {
    size: 0.15,
    color: "#475569",
    align: "center",
    width: 0.65,
  });
}
const xLbl = proj(0, Y_MIN - 10.2, Z_MIN);
drawLabel(xLbl.x, xLbl.y, "x", {
  size: 0.24,
  color: "#0f172a",
  align: "center",
  width: 0.95,
});

// tacche e quote asse y
for (const yv of yTicks) {
  line3D([X_MAX, yv, Z_MIN], [X_MAX + 1.3, yv, Z_MIN], tickStyle);
  const tp = proj(X_MAX + 4.2, yv, Z_MIN);
  drawLabel(tp.x, tp.y, String(yv), {
    size: 0.15,
    color: "#475569",
    align: "center",
    width: 0.65,
  });
}
const yLbl = proj(X_MAX + 8.8, 0, Z_MIN);
drawLabel(yLbl.x, yLbl.y, "y", {
  size: 0.24,
  color: "#0f172a",
  align: "center",
  width: 0.95,
});

// tacche e quote asse z
for (const zv of zTicks) {
  const p0 = proj(X_MIN, Y_MIN, zv);
  polyline([[p0.x, p0.y], [p0.x - 0.11, p0.y]], tickStyle);
  drawLabel(p0.x - 0.22, p0.y, String(zv), {
    size: 0.15,
    color: "#475569",
    align: "right",
    width: 0.65,
  });
}
const zMid = proj(X_MIN, Y_MIN, 26);
drawLabel(zMid.x - 0.78, zMid.y, "z", {
  size: 0.24,
  color: "#0f172a",
  align: "center",
  width: 0.95,
});

// integrazione RK4 dell'attrattore di Lorenz per due condizioni iniziali quasi identiche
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

// transitorio per portare il punto iniziale sull'attrattore
let bx = 1.0, by = 1.0, bz = 1.0;
for (let i = 0; i < 1500; i++) {
  [bx, by, bz] = rk4Step(bx, by, bz, dt);
}

function integrateTrajectory(x0, y0, z0, steps, sampleEvery) {
  let x = x0, y = y0, z = z0;
  const out = [];
  for (let i = 0; i <= steps; i++) {
    if (i % sampleEvery === 0) {
      out.push(proj(x, y, z));
    }
    [x, y, z] = rk4Step(x, y, z, dt);
  }
  return out;
}

const steps = 7600;
const traj1 = integrateTrajectory(bx, by, bz, steps, 2);
const traj2 = integrateTrajectory(bx + 1e-4, by, bz, steps, 2);

// normalizzazione della profondita per il depth-sorting congiunto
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
    allSegs.push({
      id,
      coords,
      tDepth: dSum / (end - i),
    });
  }
}

collectSegments(traj1, 1, 18);
collectSegments(traj2, 2, 18);
allSegs.sort((a, b) => a.tDepth - b.tDepth);

for (const seg of allSegs) {
  const stops = seg.id === 1 ? blueStops : redStops;
  polyline(seg.coords, {
    stroke: colorFromStops(stops, seg.tDepth),
    width: 0.48 + 0.42 * seg.tDepth,
    opacity: 0.50 + 0.42 * seg.tDepth,
    cap: "round",
    join: "round",
  });
}

// punto iniziale comune delle due traiettorie
const pStart = proj(bx, by, bz);
circle(pStart.x, pStart.y, 0.085, { fill: "#ffffff", stroke: "#0f172a", width: 0.9 });
circle(pStart.x, pStart.y, 0.04, { fill: "#0f172a", stroke: null });

// legenda compatta in alto a destra
rect(3.05, 2.34, 1.38, 0.72, { fill: "#ffffff", stroke: "#cbd5e1", width: 0.6 });

polyline([[3.22, 2.84], [3.70, 2.84]], {
  stroke: "#1d4ed8",
  width: 1.5,
  cap: "round",
});
drawLabel(3.86, 2.84, "T1", {
  size: 0.18,
  color: "#1e293b",
  align: "left",
  width: 0.8,
});

polyline([[3.22, 2.55], [3.70, 2.55]], {
  stroke: "#dc2626",
  width: 1.5,
  cap: "round",
});
drawLabel(3.86, 2.55, "T2", {
  size: 0.18,
  color: "#1e293b",
  align: "left",
  width: 0.8,
});
```)
