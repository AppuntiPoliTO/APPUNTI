// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const surfStroke = "#1d4ed8";
const planeColor = "#1e3a8a";
const gridColor = "#93c5fd";

const s = 1.15;
const xMin = -1.95;
const xMax = 2.85;
const yMin = -0.95;
const yMax = 0.95;

function f(x, y) {
  const ph = 1.7 * (x - 2.1) + 0.25 * (y - yMax);
  return 0.28 * Math.cos(ph) + 0.34 * y - 0.12 * y * y + 0.06 * x;
}

function dfdx(x, y) {
  const ph = 1.7 * (x - 2.1) + 0.25 * (y - yMax);
  return -0.28 * 1.7 * Math.sin(ph) + 0.06;
}

function dfdy(x, y) {
  const ph = 1.7 * (x - 2.1) + 0.25 * (y - yMax);
  return -0.28 * 0.25 * Math.sin(ph) + 0.34 - 0.24 * y;
}

function proj(x, y, z) {
  return [s * (x + 0.60 * y), s * (z + 0.68 * y)];
}

// contorno completo della superficie ondulata
const frontEdge = linspace(xMin, xMax, 80).map((x) => proj(x, yMin, f(x, yMin)));
const rightEdge = linspace(yMin, yMax, 40).map((y) => proj(xMax, y, f(xMax, y)));
const backEdge = linspace(xMax, xMin, 80).map((x) => proj(x, yMax, f(x, yMax)));
const leftEdge = linspace(yMax, yMin, 40).map((y) => proj(xMin, y, f(xMin, y)));

polygon([...frontEdge, ...rightEdge, ...backEdge, ...leftEdge], {
  stroke: null,
  fill: linearGradient(["#eff6ff", "#dbeafe", "#bfdbfe"], { angle: 15 }),
  fillOpacity: 0.82,
});

// leggere linee di livello parametriche per evidenziare la curvatura 3D
for (const yGrid of [-0.45, 0.0, 0.45]) {
  parametric((x) => proj(x, yGrid, f(x, yGrid)), xMin, xMax, {
    samples: 70,
    stroke: gridColor,
    width: 0.45,
    opacity: 0.55,
  });
}
for (const xGrid of [-1.0, 0.0, 1.0, 2.0]) {
  parametric((y) => proj(xGrid, y, f(xGrid, y)), yMin, yMax, {
    samples: 35,
    stroke: gridColor,
    width: 0.45,
    opacity: 0.55,
  });
}

// bordi della superficie
const edgeOpts = { stroke: surfStroke, width: 0.95, cap: "round", join: "round" };
polyline(frontEdge, edgeOpts);
polyline(rightEdge, edgeOpts);
polyline(backEdge, edgeOpts);
polyline(leftEdge, edgeOpts);

// piano tangente nel punto P
const x0 = 2.20;
const y0 = 0.15;
const z0 = f(x0, y0);
const px = dfdx(x0, y0);
const py = dfdy(x0, y0);
const hx = 0.72;
const hy = 0.58;

function tanPt(dx, dy) {
  return proj(x0 + dx, y0 + dy, z0 + px * dx + py * dy);
}

const pCenter = proj(x0, y0, z0);
polygon([tanPt(-hx, -hy), tanPt(hx, -hy), tanPt(hx, hy), tanPt(-hx, hy)], {
  stroke: planeColor,
  width: 0.85,
  join: "round",
  fill: "#f8fafc",
  fillOpacity: 0.78,
});

// punto di tangenza e vettore normale n
circle(pCenter, 0.045, { fill: planeColor, stroke: null });

const nVec = [-px, -py, 1];
const nLen = Math.hypot(nVec[0], nVec[1], nVec[2]);
const nScale = 1.05 / nLen;
const nTip = proj(
  x0 + nScale * nVec[0],
  y0 + nScale * nVec[1],
  z0 + nScale * nVec[2]
);

arrow(pCenter, nTip, {
  stroke: planeColor,
  width: 1.0,
  headSize: 0.16,
  headAngle: 24,
  cap: "round",
});

label("$arrow(n)$", nTip, {
  anchor: "right",
  dx: 0.08,
  dy: -0.04,
  color: planeColor,
});
```)
