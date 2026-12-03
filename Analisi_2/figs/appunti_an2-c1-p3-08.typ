// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const vx = polar(0.85, -132);
const s = 1.45;
const proj = (x, y, z = 0) => [s * (y + x * vx[0]), s * (z + x * vx[1])];

const xMin = 0.2, xMax = 2.4, yMin = 1.4, yMax = 4.6;
const x0 = 1.5, y0 = 2.5;
const dvx = -0.55, dvy = 0.9;
const a = 0.08, b = 0.08;

const f = (x, y) => 3.2 - a * (x - 0.1) ** 2 - b * (y - 3.6) ** 2;
const fx0 = -2 * a * (x0 - 0.1);
const fy0 = -2 * b * (y0 - 3.6);
const Dvf = fx0 * dvx + fy0 * dvy;
const z0 = f(x0, y0);

// superficie grafico di f
const nEdge = 40;
const surfPts = [
  ...linspace(yMin, yMax, nEdge).map(y => proj(xMax, y, f(xMax, y))),
  ...linspace(xMax, xMin, nEdge).map(x => proj(x, yMax, f(x, yMax))),
  ...linspace(yMax, yMin, nEdge).map(y => proj(xMin, y, f(xMin, y))),
  ...linspace(xMin, xMax, nEdge).map(x => proj(x, yMin, f(x, yMin))),
];
polygon(surfPts, {
  fill: "#e0f2fe",
  fillOpacity: 0.55,
  stroke: "#1e40af",
  width: 0.75,
  join: "round",
});

// curve coordinate per (x0, y0)
parametric(x => proj(x, y0, f(x, y0)), xMin, xMax, {
  stroke: "#2563eb",
  width: 0.75,
  samples: 60,
});
parametric(y => proj(x0, y, f(x0, y)), yMin, yMax, {
  stroke: "#2563eb",
  width: 0.75,
  samples: 60,
});

// curva sezione nella direzione v e retta tangente in Q0
const tMin = -1.222, tMax = 2.333;
parametric(
  t => proj(x0 + t * dvx, y0 + t * dvy, f(x0 + t * dvx, y0 + t * dvy)),
  tMin,
  tMax,
  { stroke: "#1d4ed8", width: 1.25, samples: 80 }
);

const tangStart = proj(x0 - 1.35 * dvx, y0 - 1.35 * dvy, z0 - 1.35 * Dvf);
const tangEnd = proj(x0 + 2.6 * dvx, y0 + 2.6 * dvy, z0 + 2.6 * Dvf);
line(tangStart, tangEnd, { stroke: "#0f172a", width: 0.95 });

// piano xy: riferimenti per P0 e versore v
const P0 = proj(x0, y0, 0);
const P1 = proj(x0 + dvx, y0 + dvy, 0);
const Q0 = proj(x0, y0, z0);
const Q1 = proj(x0 + dvx, y0 + dvy, f(x0 + dvx, y0 + dvy));

line(proj(2.1, y0, 0), proj(0.9, y0, 0), { stroke: "#475569", width: 0.7 });
line(P0, proj(x0, 4.0, 0), { stroke: "#475569", width: 0.7 });
arrow(P0, P1, { stroke: "#1d4ed8", width: 1.05, headSize: 0.16 });

// proiezioni verticali
line(P0, Q0, { stroke: "#475569", width: 0.65, dash: "dash-dotted" });
line(P1, Q1, { stroke: "#475569", width: 0.65, dash: "dash-dotted" });

// punti
circle(P0, 0.05, { fill: "#1e293b", stroke: null });
circle(Q0, 0.06, { fill: "#1d4ed8", stroke: "white", width: 0.6 });
circle(Q1, 0.055, { fill: "#1d4ed8", stroke: "white", width: 0.6 });

// etichetta v
label("$arrow(v)$", P1, { anchor: "above-right", dx: 0.08, dy: 0.05, size: 9.5 });
```)
