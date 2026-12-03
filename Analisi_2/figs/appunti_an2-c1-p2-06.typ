// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// assi cartesiani
axes(-1.8, 5.0, -1.2, 3.5, {
  xStep: false,
  yStep: false,
  headSize: 0.13,
  stroke: "#334155",
  width: 0.7,
});

// palla B_r(P_0)
const P0 = [2.1, 1.55];
const r = 1.35;
circle(P0, r, {
  fill: "#dbeafe",
  fillOpacity: 0.45,
  stroke: "#1d4ed8",
  width: 0.9,
});

// centro e raggio
const pEdge = polar(r, 70, P0);
line(P0, pEdge, { stroke: "#1d4ed8", width: 0.75 });
circle(P0, 0.05, { fill: "#1d4ed8", stroke: null });

// linea guida per B_r(P_0)
const pCallStart = polar(0.60 * r, 25, P0);
const pCallEnd = polar(1.32 * r, 28, P0);
line(pCallStart, pCallEnd, { stroke: "#334155", width: 0.55 });

// etichette
label("$P_0$", P0, { anchor: "below-right", dx: 0.07, dy: -0.05 });
label("$r$", perp(P0, pEdge, 0.12), { anchor: "left", dx: -0.03 });
label("$B_r(P_0)$", pCallEnd, { anchor: "right", dx: 0.08 });
```)
