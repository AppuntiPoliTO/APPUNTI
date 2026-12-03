// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const primary = "#1e40af";
const labelColor = "#1e3a8a";

const X0 = 0.8;
const Y0 = 0.6;
const px = 0.48;
const py = 0.36;

function proj(u, v, z) {
  return [X0 + u + px * v, Y0 + z + py * v];
}

function f(u, v) {
  return 1.45 + 0.45 * u - 0.042 * u * u + 0.58 * v - 0.055 * v * v;
}

// dominio di base D
function domainPoint(deg) {
  const t = rad(deg);
  const u = 2.6 + 2.6 * Math.cos(t);
  const v = 0.25 + 1.15 * Math.sin(t);
  return proj(u, v, 0);
}

parametric(domainPoint, 0, 360, {
  samples: 140,
  closed: true,
  fill: "#dbeafe",
  fillOpacity: 0.4,
  stroke: primary,
  width: 0.95
});

// rettangolo di base Q_ij e punto campione
const u1 = 1.65;
const u2 = 2.35;
const v1 = -0.15;
const v2 = 0.65;
const us = 2.05;
const vs = 0.25;
const zTop = f(us, vs);

const flBot = proj(u1, v1, 0);
const frBot = proj(u2, v1, 0);
const brBot = proj(u2, v2, 0);
const blBot = proj(u1, v2, 0);

const flTop = proj(u1, v1, zTop);
const frTop = proj(u2, v1, zTop);
const brTop = proj(u2, v2, zTop);
const blTop = proj(u1, v2, zTop);

polygon([flBot, frBot, brBot, blBot], {
  fill: "#93c5fd",
  fillOpacity: 0.5,
  stroke: null
});
line(blBot, brBot, { stroke: primary, width: 0.6, dash: "dashed" });
line(flBot, blBot, { stroke: primary, width: 0.6, dash: "dashed" });
line(flBot, frBot, { stroke: primary, width: 0.85 });
line(frBot, brBot, { stroke: primary, width: 0.85 });

const pBotDot = proj(us, vs, 0);
circle(pBotDot, 0.042, { fill: primary, stroke: null });
label("$Q_(i j)$", proj(u2, 0.05, 0), { anchor: "right", dx: 0.14, color: labelColor });

// pareti laterali del parallelepipedo
polygon([flBot, frBot, frTop, flTop], {
  fill: "#bfdbfe",
  fillOpacity: 0.42,
  stroke: null
});
polygon([frBot, brBot, brTop, frTop], {
  fill: "#93c5fd",
  fillOpacity: 0.48,
  stroke: null
});

line(blBot, blTop, { stroke: "#3b82f6", width: 0.6, dash: "dashed" });
line(flBot, flTop, { stroke: primary, width: 0.85 });
line(frBot, frTop, { stroke: primary, width: 0.85 });
line(brBot, brTop, { stroke: primary, width: 0.85 });

// superficie z = f(x, y)
const uMin = -0.35;
const uMax = 4.2;
const vMin = -0.55;
const vMax = 1.55;
const n = 40;

const surfPts = [
  ...linspace(uMin, uMax, n).map(u => proj(u, vMin, f(u, vMin))),
  ...linspace(vMin, vMax, n).map(v => proj(uMax, v, f(uMax, v))),
  ...linspace(uMax, uMin, n).map(u => proj(u, vMax, f(u, vMax))),
  ...linspace(vMax, vMin, n).map(v => proj(uMin, v, f(uMin, v)))
];

polygon(surfPts, {
  fill: linearGradient(["#dbeafe", "#eff6ff", "#bfdbfe"], { angle: 30 }),
  fillOpacity: 0.52,
  stroke: primary,
  width: 0.95
});

// faccia superiore del parallelepipedo e punto sulla superficie
polygon([flTop, frTop, brTop, blTop], {
  fill: "#93c5fd",
  fillOpacity: 0.52,
  stroke: primary,
  width: 0.85
});

const pTopDot = proj(us, vs, zTop);
circle(pTopDot, 0.045, { fill: primary, stroke: null });

// richiami ed etichette
const pHeightEnd = [5.55, pTopDot[1]];
line(pTopDot, pHeightEnd, { stroke: primary, width: 0.65 });
label("$f(x_i, y_j)$", pHeightEnd, { anchor: "right", dx: 0.08, color: labelColor });

const surfCorner = proj(uMax, vMax, f(uMax, vMax));
label("$f$", [surfCorner[0] + 0.35, surfCorner[1] - 0.15], { anchor: "right", dx: 0.08, color: labelColor });
```)
