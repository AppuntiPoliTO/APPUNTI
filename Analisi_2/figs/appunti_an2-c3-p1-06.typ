// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const primary = "#1e40af";
const labelColor = "#1e3a8a";

function domainPoint(deg) {
  const t = rad(deg);
  const x = 3.5 + 3.3 * Math.cos(t) - 0.12 * Math.sin(2 * t);
  const y = 2.2 + 1.28 * Math.sin(t) + 0.06 * Math.sin(3 * t) - 0.12 * Math.cos(t);
  return [x, y];
}

function cubicBez(p0, c1, c2, p1, s) {
  const u = 1 - s;
  const a = u * u * u;
  const b = 3 * u * u * s;
  const c = 3 * u * s * s;
  const d = s * s * s;
  return [
    a * p0[0] + b * c1[0] + c * c2[0] + d * p1[0],
    a * p0[1] + b * c1[1] + c * c2[1] + d * p1[1]
  ];
}

const tTop = 98;
const tBot = 282;
const pTop = domainPoint(tTop);
const pBot = domainPoint(tBot);
const c1 = [2.45, 2.05];
const c2 = [4.75, 2.35];

// regioni D_1 e D_2
const ptsD1 = [
  ...linspace(tTop, tBot, 70).map(domainPoint),
  ...linspace(1, 0, 40).map(s => cubicBez(pTop, c1, c2, pBot, s))
];
polygon(ptsD1, { fill: "#dbeafe", fillOpacity: 0.65, stroke: null });

const ptsD2 = [
  ...linspace(tBot, tTop + 360, 70).map(domainPoint),
  ...linspace(0, 1, 40).map(s => cubicBez(pTop, c1, c2, pBot, s))
];
polygon(ptsD2, { fill: "#eff6ff", fillOpacity: 0.85, stroke: null });

// contorno esterno di D e curva di separazione
bezier(pTop[0], pTop[1], c1[0], c1[1], c2[0], c2[1], pBot[0], pBot[1], {
  stroke: primary,
  width: 0.95
});
parametric(domainPoint, 0, 360, {
  samples: 140,
  closed: true,
  stroke: primary,
  width: 1.05
});

// etichette
label("$D_1$", [1.85, 2.05], { color: labelColor });
label("$D_2$", [5.15, 2.45], { color: labelColor });
label("$D$", [3.5, 0.88], { anchor: "below", dy: -0.25, color: labelColor });
```)
