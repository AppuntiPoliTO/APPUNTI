// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// superficie curva e campo normale N
const Z = (u, v) => 2.0 * (1 - Math.pow(u, 2.2)) + 0.45 * Math.sin(Math.PI * u) - 0.2 * v;
const P3 = (u, v) => [4.2 * u, 2.4 * v, Z(u, v)];
const proj = ([X, Y, Zv]) => [1.9 + X - 0.65 * Y, 2.1 + Zv - 0.6 * Y];
const surf = (u, v) => proj(P3(u, v));

const n = 40;
const outerPts = [
  ...linspace(0, 1, n).map((u) => surf(u, 0)),
  ...linspace(0, 1, n).map((v) => surf(1, v)),
  ...linspace(1, 0, n).map((u) => surf(u, 1)),
  ...linspace(1, 0, n).map((v) => surf(0, v)),
];

polygon(outerPts, {
  stroke: "#1d4ed8",
  width: 0.8,
  join: "round",
  fill: linearGradient(["#dbeafe88", "#eff6ffaa"], { angle: 150 }),
});

// sottodominio sulla superficie
const patchUV = (s, t) => [0.24 + 0.22 * s + 0.42 * t, 0.42 - 0.34 * s + 0.36 * t];
const patchPt = (s, t) => surf(...patchUV(s, t));

const patchPts = [
  ...linspace(0, 1, n).map((s) => patchPt(s, 0)),
  ...linspace(0, 1, n).map((t) => patchPt(1, t)),
  ...linspace(1, 0, n).map((s) => patchPt(s, 1)),
  ...linspace(1, 0, n).map((t) => patchPt(0, t)),
];

polygon(patchPts, {
  stroke: "#1d4ed8",
  width: 0.9,
  join: "round",
  fill: "#93c5fd38",
});

// normale uscente in 3D proiettata sullo schermo
const normal2D = (u, v, len) => {
  const eps = 1e-4;
  const p0 = P3(u, v);
  const pu = P3(u + eps, v);
  const pv = P3(u, v + eps);
  const du = [pu[0] - p0[0], pu[1] - p0[1], pu[2] - p0[2]];
  const dv = [pv[0] - p0[0], pv[1] - p0[1], pv[2] - p0[2]];
  const nx = du[1] * dv[2] - du[2] * dv[1];
  const ny = du[2] * dv[0] - du[0] * dv[2];
  const nz = du[0] * dv[1] - du[1] * dv[0];
  const sgn = nz >= 0 ? 1 : -1;
  const nLen = Math.hypot(nx, ny, nz);
  const ux = (sgn * nx) / nLen;
  const uy = (sgn * ny) / nLen;
  const uz = (sgn * nz) / nLen;
  const base = proj(p0);
  const dir = [ux - 0.65 * uy, uz - 0.6 * uy];
  const tip = vadd(base, vmul(vnorm(dir), len));
  return [base, tip];
};

const samples = [
  { st: [0.28, 0.36], len: 1.45, dot: false, anchor: "above-right", dx: 0.04, dy: 0.04 },
  { st: [0.5, 0.5], len: 1.6, dot: true, anchor: "right", dx: 0.08, dy: 0.0 },
  { st: [0.56, 0.84], len: 1.45, dot: false, anchor: "above-right", dx: 0.05, dy: 0.03 },
];

for (const item of samples) {
  const [u, v] = patchUV(...item.st);
  const [b, t] = normal2D(u, v, item.len);
  if (item.dot) circle(b, 0.05, { fill: "#1d4ed8", stroke: null });
  arrow(b, t, { stroke: "#1d4ed8", width: 0.95, headSize: 0.15 });
  label("$N$", t, { anchor: item.anchor, dx: item.dx, dy: item.dy, color: "#1d4ed8" });
}

// richiamo ed etichetta Sigma
const sStart = surf(0.84, 0.88);
const sEnd = [sStart[0] + 0.55, sStart[1] - 0.55];
bezier(
  sStart[0],
  sStart[1],
  sStart[0] + 0.05,
  sStart[1] - 0.38,
  sStart[0] + 0.25,
  sEnd[1],
  sEnd[0],
  sEnd[1],
  { stroke: "#1d4ed8", width: 0.75 }
);
label("$Sigma$", sEnd, { anchor: "right", dx: 0.06, color: "#1d4ed8" });
```)
