// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 2.0;
const pt = (x, y) => [x * s, y * s];

// assi cartesiani
axes(-1.65 * s, 1.80 * s, -1.50 * s, 1.55 * s, {
  xStep: false,
  yStep: false,
  headSize: 0.14,
  stroke: "#334155",
  width: 0.7,
});

// quadrato [-1, 1] x [-1, 1]
const sq = rect(pt(-1, -1), 2 * s, 2 * s, {
  fill: "#eff6ff",
  fillOpacity: 0.5,
  stroke: "#1e3a8a",
  width: 0.85,
});

// punto P_0 = (3/4, 1/2) e suo intorno circolare
const P0 = pt(0.75, 0.50);
const r = 0.15 * s;
circle(P0, r, {
  fill: "#bfdbfe",
  fillOpacity: 0.55,
  stroke: "#1d4ed8",
  width: 0.75,
});
circle(P0, 0.055, { fill: "#1d4ed8", stroke: null });

// riferimento sugli assi: tacca in x = 3/4 e punto sull'asse y
line([P0[0], -0.06], [P0[0], 0.06], { stroke: "#1e3a8a", width: 0.75 });
circle([0, P0[1]], 0.045, { fill: "#1e3a8a", stroke: null });

// linea guida per P_0
const pCallEnd = polar(1.15, 32, P0);
line(P0, pCallEnd, { stroke: "#1e3a8a", width: 0.7 });

// etichette
label("$-1$", [sq.x0, 0], { anchor: "below-left", dx: -0.08, dy: -0.08, size: 9 });
label("$1$", [sq.x1, 0], { anchor: "below-right", dx: 0.08, dy: -0.08, size: 9 });
label("$1$", [0, sq.y1], { anchor: "above-left", dx: -0.08, dy: 0.08, size: 9 });
label("$-1$", [0, sq.y0], { anchor: "below-left", dx: -0.08, dy: -0.08, size: 9 });
label("$3/4$", [P0[0], 0], { anchor: "below", dy: -0.10, size: 9 });
label("$P_0$", pCallEnd, { anchor: "above-right", dx: 0.04, dy: 0.02, size: 9 });
```)
