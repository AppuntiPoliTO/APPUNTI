// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const domColor = "#1d4ed8";
const prismColor = "#475569";
const surfColor = "#15803d";
const valColor = "#b91c1c";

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
  fillOpacity: 0.45,
  stroke: domColor,
  width: 1.0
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
  fill: "#e2e8f0",
  fillOpacity: 0.65,
  stroke: null
});
line(blBot, brBot, { stroke: prismColor, width: 0.6, dash: "dashed" });
line(flBot, blBot, { stroke: prismColor, width: 0.6, dash: "dashed" });
line(flBot, frBot, { stroke: prismColor, width: 0.9 });
line(frBot, brBot, { stroke: prismColor, width: 0.9 });

const pBotDot = proj(us, vs, 0);
circle(pBotDot, 0.045, { fill: valColor, stroke: null });
label("$Q_(i j)$", proj(u2, 0.05, 0), { anchor: "right", dx: 0.14, color: prismColor });
label("$D$", proj(0.55, 0.10, 0), { anchor: "center", color: domColor });

// pareti laterali del parallelepipedo
polygon([flBot, frBot, frTop, flTop], {
  fill: "#f1f5f9",
  fillOpacity: 0.55,
  stroke: null
});
polygon([frBot, brBot, brTop, frTop], {
  fill: "#e2e8f0",
  fillOpacity: 0.55,
  stroke: null
});

line(blBot, blTop, { stroke: prismColor, width: 0.6, dash: "dashed" });
line(flBot, flTop, { stroke: prismColor, width: 0.9 });
line(frBot, frTop, { stroke: prismColor, width: 0.9 });
line(brBot, brTop, { stroke: prismColor, width: 0.9 });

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
  fill: linearGradient(["#dcfce7", "#dcfce7", "#dcfce7"], { angle: 30 }),
  fillOpacity: 0.58,
  stroke: surfColor,
  width: 0.95
});

// faccia superiore del parallelepipedo e punto sulla superficie
polygon([flTop, frTop, brTop, blTop], {
  fill: "#e2e8f0",
  fillOpacity: 0.62,
  stroke: prismColor,
  width: 0.9
});

const pTopDot = proj(us, vs, zTop);
circle(pTopDot, 0.05, { fill: valColor, stroke: null });

// richiami ed etichette
const pHeightEnd = [5.55, pTopDot[1]];
line(pTopDot, pHeightEnd, { stroke: valColor, width: 0.7 });
label("$f(x_i, y_j)$", pHeightEnd, { anchor: "right", dx: 0.08, color: valColor });

const surfCorner = proj(uMax, vMax, f(uMax, vMax));
label("$f$", [surfCorner[0] + 0.35, surfCorner[1] - 0.15], { anchor: "right", dx: 0.08, color: surfColor });
```)