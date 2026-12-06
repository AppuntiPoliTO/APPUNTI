// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisCol = "#334155";
const wallCol = "#1d4ed8";
const surfCol = "#15803d";
const curveCol = "#b91c1c";
const ptCol = "#475569";

const ox = 2.3;
const oy = 2.1;

const proj = (x, y, z) => [
  ox + y - 0.72 * x,
  oy + 0.04 * y - 0.58 * x + z
];

const xMin = 0.15, xMax = 1.50;
const yMin = 1.20, yMax = 5.15;

const f = (x, y) =>
  1.50
  + 0.20 * (y - 1.20)
  - 0.18 * (x - 0.15)
  + 0.34 * Math.exp(-0.9 * (y - 3.15) ** 2)
  - 0.18 * Math.exp(-3.5 * (y - 3.95) ** 2)
  - 0.10 * (x - 0.75) ** 2;

const gx = t => 1.30 - 0.18 * Math.sin(Math.PI * t) + 0.35 * t * t * (t - 0.6);
const gy = t => 1.40 + 3.30 * Math.sin(1.15 * t) + 0.20 * t;

// Assi cartesiani 3D
const origin = proj(0, 0, 0);
style({ stroke: axisCol, width: 0.7 });
arrow(origin, proj(2.9, 0, 0), { headSize: 0.13 });
arrow(origin, proj(0, 5.3, 0), { headSize: 0.13 });
arrow(origin, proj(0, 0, 2.7), { headSize: 0.13 });

// Superficie rigata sotto f lungo gamma
const tGrid = linspace(0, 1, 60);
const baseArc = tGrid.map(t => proj(gx(t), gy(t), 0));
const topArc = tGrid.map(t => proj(gx(t), gy(t), f(gx(t), gy(t))));

polygon([...baseArc, ...topArc.slice().reverse()], {
  fill: "#dbeafe",
  fillOpacity: 0.52,
  stroke: null
});

for (const t of linspace(0, 1, 9).slice(1, -1)) {
  const x = gx(t), y = gy(t);
  line(proj(x, y, 0), proj(x, y, f(x, y)), {
    stroke: wallCol,
    width: 0.5,
    opacity: 0.7
  });
}

for (const t of [0, 1]) {
  const x = gx(t), y = gy(t);
  line(proj(x, y, 0), proj(x, y, f(x, y)), {
    stroke: wallCol,
    width: 0.9
  });
}

// Superficie f
const nx = 30, ny = 50;
const surfBoundary = [
  ...linspace(yMin, yMax, ny).map(y => proj(xMax, y, f(xMax, y))),
  ...linspace(xMax, xMin, nx).slice(1).map(x => proj(x, yMax, f(x, yMax))),
  ...linspace(yMax, yMin, ny).slice(1).map(y => proj(xMin, y, f(xMin, y))),
  ...linspace(xMin, xMax, nx).slice(1, -1).map(x => proj(x, yMin, f(x, yMin)))
];

polygon(surfBoundary, {
  fill: linearGradient(["#dcfce7", "#dcfce7"], { angle: 35 }),
  fillOpacity: 0.62,
  stroke: surfCol,
  width: 0.9,
  join: "round"
});

// Curva gamma nel piano xy e sua immagine su f
const gammaPts = linspace(-0.04, 1.20, 80).map(t => proj(gx(t), gy(t), 0));
polyline(gammaPts, { stroke: curveCol, width: 1.15, cap: "round" });
polyline(topArc, { stroke: curveCol, width: 1.4, cap: "round" });

// Estremi evidenziati
const markers = [
  proj(gx(0), gy(0), 0),
  proj(gx(0), gy(0), f(gx(0), gy(0))),
  proj(gx(1), gy(1), f(gx(1), gy(1)))
];
for (const pt of markers) {
  circle(pt, 0.05, { fill: ptCol, stroke: null });
}

// Etichette
label("$f$", proj(0.75, yMax, f(0.75, yMax)), { anchor: "right", dx: 0.14, color: surfCol });
label("$gamma$", proj(gx(1.18), gy(1.18), 0), { anchor: "below-right", dx: 0.08, dy: -0.04, color: curveCol });
```)