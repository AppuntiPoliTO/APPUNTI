// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisCol = "#334155";
const cylCol = "#1d4ed8";
const paraCol = "#15803d";
const baseCol = "#475569";
const cutCol = "#b91c1c";

// proiezione 3D -> 2D
const O = [3.20, 2.55];
const ex = [-0.70, -0.65];
const ey = [1.45, 0.00];
const ez = [0.00, 1.45];

const P = (x, y, z) => [
  O[0] + x * ex[0] + y * ey[0] + z * ez[0],
  O[1] + x * ex[1] + y * ey[1] + z * ez[1]
];

// parametri cilindro e paraboloide z = z0 + a r^2
const z0 = 0.70;
const z1 = 1.45;
const a = z1 - z0;
const zTop = 2.45;
const rTop = Math.sqrt((zTop - z0) / a);

const tR = Math.atan2(ey[0], ex[0]);
const tL = tR - Math.PI;

// direzione di vista e silhouette esatta del paraboloide
const vx = ey[0] * ez[1] - ey[1] * ez[0];
const vy = ez[0] * ex[1] - ez[1] * ex[0];
const vz = ex[0] * ey[1] - ex[1] * ey[0];
const vXY = Math.hypot(vx, vy);
const ux = vx / vXY, uy = vy / vXY;
const wx = -uy, wy = ux;
const u0 = vz / (2 * a * vXY);
const s1 = Math.sqrt(1 - u0 * u0);
const sTop = Math.sqrt(rTop * rTop - u0 * u0);

const pSil = s => P(u0 * ux + s * wx, u0 * uy + s * wy, z0 + a * (u0 * u0 + s * s));
const pDFront = s => P(-Math.sqrt(1 - s * s) * ux + s * wx, -Math.sqrt(1 - s * s) * uy + s * wy, 0);

// base D
parametric(
  t => P(Math.cos(t), Math.sin(t), 0),
  0,
  2 * Math.PI,
  {
    closed: true,
    samples: 120,
    fill: "#f1f5f9",
    fillOpacity: 0.7,
    stroke: baseCol,
    width: 0.95
  }
);

// riempimento e tratteggio del cilindro sotto il paraboloide
const cylPts = [P(Math.cos(tL), Math.sin(tL), 0), P(Math.cos(tL), Math.sin(tL), z1)];
for (const i of range(41)) cylPts.push(pSil(lerp(-s1, s1, i / 40)));
cylPts.push(P(Math.cos(tR), Math.sin(tR), z1));
for (const i of range(41)) {
  const t = lerp(tR, tL, i / 40);
  cylPts.push(P(Math.cos(t), Math.sin(t), 0));
}
polygon(cylPts, { fill: "#dbeafe", fillOpacity: 0.45, stroke: null });

for (const uFrac of [-0.78, -0.56, -0.34, -0.14, 0.14, 0.34, 0.56, 0.78]) {
  const s = uFrac * s1;
  const b = pDFront(s);
  const top = pSil(s);
  line(b[0], b[1] + 0.04, top[0], top[1] - 0.04, {
    stroke: cylCol,
    width: 0.45,
    opacity: 0.5
  });
}

// assi x, y e tratto interno di z
arrow(O, P(3.0, 0, 0), { width: 0.7, stroke: axisCol, headSize: 0.14 });
arrow(O, P(0, 2.9, 0), { width: 0.7, stroke: axisCol, headSize: 0.14 });
line(O[0], O[1], P(0, 0, z0)[0], P(0, 0, z0)[1], {
  width: 0.6,
  stroke: "#64748b",
  dash: "dashed"
});

// riempimento coppa del paraboloide
const bowlPts = [];
for (const i of range(51)) bowlPts.push(pSil(lerp(-sTop, sTop, i / 50)));
const tTopR = Math.atan2(u0 * uy + sTop * wy, u0 * ux + sTop * wx);
const tTopL = Math.atan2(u0 * uy - sTop * wy, u0 * ux - sTop * wx);
for (const i of range(51)) {
  const t = lerp(tTopR, tTopL, i / 50);
  bowlPts.push(P(rTop * Math.cos(t), rTop * Math.sin(t), zTop));
}
polygon(bowlPts, {
  fill: linearGradient(["#dcfce7", "#dcfce7"], { angle: 90 }),
  fillOpacity: 0.48,
  stroke: null
});

// parete cilindrica e cerchio di intersezione a z = z1
line(P(Math.cos(tL), Math.sin(tL), 0), P(Math.cos(tL), Math.sin(tL), z1), {
  stroke: cylCol,
  width: 0.95
});
line(P(Math.cos(tR), Math.sin(tR), 0), P(Math.cos(tR), Math.sin(tR), z1), {
  stroke: cylCol,
  width: 0.95
});

parametric(
  t => P(Math.cos(t), Math.sin(t), z1),
  tR,
  tL + 2 * Math.PI,
  { samples: 60, stroke: cutCol, width: 0.75, dash: "dashed" }
);
parametric(
  t => P(Math.cos(t), Math.sin(t), z1),
  tL,
  tR,
  { samples: 60, stroke: cutCol, width: 1.05 }
);

// profilo del paraboloide e bordo superiore
parametric(
  s => pSil(s),
  -sTop,
  sTop,
  { samples: 100, stroke: paraCol, width: 1.0 }
);
parametric(
  t => P(rTop * Math.cos(t), rTop * Math.sin(t), zTop),
  0,
  2 * Math.PI,
  {
    closed: true,
    samples: 120,
    fill: "#dcfce7",
    fillOpacity: 0.35,
    stroke: paraCol,
    width: 0.9
  }
);

// tratto visibile asse z nella coppa
arrow(P(0, 0, z0), P(0, 0, 2.85), { width: 0.7, stroke: axisCol, headSize: 0.14 });

// etichette e tacche
label("$x$", P(3.0, 0, 0), { anchor: "below-left", dx: -0.05, dy: -0.04, color: axisCol });
label("$y$", P(0, 2.9, 0), { anchor: "right", dx: 0.08, color: axisCol });
label("$z$", P(0, 0, 2.85), { anchor: "above-right", dx: 0.08, dy: 0.02, color: axisCol });

const p1x = P(1, 0, 0);
const p1y = P(0, 1, 0);
circle(p1x, 0.038, { fill: baseCol, stroke: null });
circle(p1y, 0.038, { fill: baseCol, stroke: null });
label("$1$", p1x, { anchor: "below-right", dx: 0.06, dy: -0.04, color: baseCol });
label("$1$", p1y, { anchor: "below-right", dx: 0.06, dy: -0.06, color: baseCol });

const pD1 = [3.55, 2.10];
const pD2 = [4.35, 1.50];
circle(pD1, 0.03, { fill: baseCol, stroke: null });
bezier(pD1[0], pD1[1], 3.85, 1.68, pD2[0], pD2[1], { width: 0.6, stroke: baseCol });
label("$D$", pD2, { anchor: "right", dx: 0.06, color: baseCol });
```)