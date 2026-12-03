// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// dominio D
const center = [3.2, 2.2];
const blob = parametric(t => {
  const radX = 3.15 + 0.28 * Math.cos(2 * t - 0.5) + 0.16 * Math.sin(3 * t + 0.4) + 0.10 * Math.cos(t + 1.2);
  const radY = 2.05 + 0.20 * Math.sin(2 * t + 0.3) - 0.12 * Math.cos(3 * t - 0.6);
  return [center[0] + radX * Math.cos(t), center[1] + radY * Math.sin(t)];
}, 0, 2 * Math.PI, {
  samples: 180,
  closed: true,
  fill: "#eff6ff",
  fillOpacity: 0.55,
  stroke: "#1e3a8a",
  width: 0.9,
});

// intorno circolare centrato in P_0
const P0 = [3.95, 2.85];
const r = 0.72;
circle(P0, r, {
  fill: "#bfdbfe",
  fillOpacity: 0.55,
  stroke: "#1d4ed8",
  width: 0.75,
});
circle(P0, 0.055, { fill: "#1d4ed8", stroke: null });

// linea guida per P_0
const pStart = polar(0.16, -125, P0);
const pEnd = polar(1.42 * r, -125, P0);
line(pStart, pEnd, { stroke: "#1e3a8a", width: 0.65 });

// etichette
label("$P_0$", pEnd, { anchor: "below", dy: -0.06 });
label("$D$", mid(blob.center, blob.ne, 0.82), { anchor: "above-right", dx: 0.04, dy: 0.04 });
```)
