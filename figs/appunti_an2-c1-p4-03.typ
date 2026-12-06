// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const O = [2.4, 1.5];
const eX = polar(0.75, 215);
const eY = [1, 0];
const eZ = [0, 1];

function proj(X, Y, Z) {
  return [
    O[0] + X * eX[0] + Y * eY[0],
    O[1] + X * eX[1] + Y * eY[1] + Z
  ];
}

// assi cartesiani 3D
style({ stroke: "#334155", width: 0.8 });
arrow(O, proj(3.2, 0, 0), { headSize: 0.14 });
arrow(O, proj(0, 4.8, 0), { headSize: 0.14 });
arrow(O, proj(0, 0, 4.1), { headSize: 0.14 });

// superficie paraboloidica
const Xc = 0.35, Yc = 1.25, Rx = 1.35, Ry = 1.85;
const zBase = 0.85, h = 1.65;

function surfPoint(u, v) {
  const X = Xc + Rx * u;
  const Y = Yc + Ry * v;
  const Z = zBase + h * (1 - u * u - v * v);
  return proj(X, Y, Z);
}

// corda di contorno apparente nel piano (u, v)
const a = Ry, b = -Rx * eX[0], c = (Rx * Ry * eX[1]) / (2 * h);
const ab2 = a * a + b * b, ab = Math.sqrt(ab2);
const u0s = (c * a) / ab2, v0s = (c * b) / ab2;
const du = -b / ab, dv = a / ab;
const sMax = Math.sqrt(1 - u0s * u0s - v0s * v0s);

let tA = Math.atan2(v0s - sMax * dv, u0s - sMax * du);
let tB = Math.atan2(v0s + sMax * dv, u0s + sMax * du);
if (tB < tA) tB += 2 * Math.PI;
const frontIsAB = Math.cos(0.5 * (tA + tB)) > 0;
const tFront0 = frontIsAB ? tA : tB;
const tFront1 = frontIsAB ? tB : tA + 2 * Math.PI;
const tBack0 = tFront1;
const tBack1 = tFront0 + 2 * Math.PI;

const frontRim = linspace(tFront0, tFront1, 60).map(t => surfPoint(Math.cos(t), Math.sin(t)));
const backRim = linspace(tBack0, tBack1, 60).map(t => surfPoint(Math.cos(t), Math.sin(t)));
const sStart = frontIsAB ? sMax : -sMax;
const sEnd = frontIsAB ? -sMax : sMax;
const silhouette = linspace(sStart, sEnd, 60).map(s => surfPoint(u0s + s * du, v0s + s * dv));

// riempimento della calotta
polygon(frontRim.concat(silhouette), {
  stroke: null,
  fill: "rgba(37, 99, 235, 0.12)"
});

// bordo posteriore e contorno visibile della superficie
polyline(backRim, { stroke: "#1e40af", width: 0.7, dash: "dashed", opacity: 0.55 });
polyline(frontRim, { stroke: "#1e40af", width: 0.95 });
polyline(silhouette, { stroke: "#1e40af", width: 0.95 });

// punto di tangenza P0 sulla superficie
const u0 = 0.14, v0 = 0.24;
const X0 = Xc + Rx * u0, Y0 = Yc + Ry * v0;
const Z0 = zBase + h * (1 - u0 * u0 - v0 * v0);
const fx = (-2 * h * u0) / Rx;
const fy = (-2 * h * v0) / Ry;

function tanPlane(dX, dY) {
  return proj(X0 + dX, Y0 + dY, Z0 + fx * dX + fy * dY);
}

// piano tangente
const planeCorners = [
  tanPlane(1.35, -1.65),
  tanPlane(-1.35, -1.65),
  tanPlane(-1.35, 1.90),
  tanPlane(1.35, 1.90)
];
polygon(planeCorners, {
  stroke: "#1d4ed8",
  width: 0.95,
  fill: "rgba(56, 189, 248, 0.16)"
});

// punto di contatto
circle(proj(X0, Y0, Z0), 0.065, { fill: "#1e40af", stroke: null });
```)
