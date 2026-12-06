// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const O = [1.2, 0.8];
const eX = polar(0.75, 222);
const eY = [1, 0];
const eZ = [0, 1];

const cAxis = "#334155";
const cSurf = "#1d4ed8";
const cNorm = "#15803d";
const cParam = "#475569";

function proj(X, Y, Z) {
  return [
    O[0] + X * eX[0] + Y * eY[0],
    O[1] + X * eX[1] + Y * eY[1] + Z
  ];
}

// terna cartesiana in R^3
style({ stroke: cAxis, width: 0.8 });
arrow(O, proj(1.6, 0, 0), { headSize: 0.13 });
arrow(O, proj(0, 1.5, 0), { headSize: 0.13 });
arrow(O, proj(0, 0, 2.2), { headSize: 0.13 });

// superficie grafico z = f(x, y) (blu)
const X1 = -1.0, X2 = 0.8, Y1 = 1.6, Y2 = 5.6;
const z0 = 1.65, A = 0.95, B = 0.35, C = 0.45;

function f(u, v) {
  return z0 + A * (2 * v - v * v) - B * u * (1 - 0.65 * v) - C * u * u * (1 - 0.5 * v);
}

function surfPt(u, v) {
  const X = lerp(X1, X2, u);
  const Y = lerp(Y1, Y2, v);
  return proj(X, Y, f(u, v));
}

const ts = linspace(0, 1, 50);
const backEdge = ts.map(v => surfPt(0, v));
const rightEdge = ts.map(u => surfPt(u, 1));
const frontEdge = ts.map(v => surfPt(1, 1 - v));
const leftEdge = ts.map(u => surfPt(1 - u, 0));

polygon(backEdge.concat(rightEdge, frontEdge, leftEdge), {
  stroke: cSurf,
  width: 0.95,
  fill: "#dbeafe",
  fillOpacity: 0.45,
  join: "round"
});

// punto P0 (ambra) e vettore normale rivolto verso il basso (verde)
const u0 = 0.42, v0 = 0.48;
const P0 = surfPt(u0, v0);
const dZdu = -B * (1 - 0.65 * v0) - 2 * C * u0 * (1 - 0.5 * v0);
const dZdv = 2 * A * (1 - v0) + 0.65 * B * u0 + 0.5 * C * u0 * u0;
const fx = dZdu / (X2 - X1);
const fy = dZdv / (Y2 - Y1);

const n2d = [
  fx * eX[0] + fy * eY[0],
  fx * eX[1] + fy * eY[1] - 1
];
const nTip = vadd(P0, vmul(n2d, 1.85));

function segIntersect(a, b, c, d) {
  const r = vsub(b, a), s = vsub(d, c);
  const denom = r[0] * s[1] - r[1] * s[0];
  if (Math.abs(denom) < 1e-9) return null;
  const q = vsub(c, a);
  const t = (q[0] * s[1] - q[1] * s[0]) / denom;
  const u = (q[0] * r[1] - q[1] * r[0]) / denom;
  if (t >= 0 && t <= 1 && u >= 0 && u <= 1) {
    return vadd(a, vmul(r, t));
  }
  return null;
}

let pCross = null;
for (let i = 0; i < frontEdge.length - 1; i++) {
  pCross = segIntersect(P0, nTip, frontEdge[i], frontEdge[i + 1]);
  if (pCross) break;
}

if (pCross) {
  line(P0, pCross, { stroke: cNorm, width: 0.95, dash: "dashed" });
  arrow(pCross, nTip, { stroke: cNorm, width: 1.05, headSize: 0.14 });
} else {
  arrow(P0, nTip, { stroke: cNorm, width: 1.05, headSize: 0.14 });
}

circle(P0, 0.06, { fill: cParam, stroke: "white", width: 0.6 });
label("$P_0$", P0, { anchor: "above-right", dx: 0.12, dy: 0.08, color: cParam });
label("$arrow(n)$", nTip, { anchor: "right", dx: 0.14, color: cNorm });
```)