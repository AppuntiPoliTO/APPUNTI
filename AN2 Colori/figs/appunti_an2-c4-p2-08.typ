// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 2.0;
const rayLeft = polar(1.4 * R, 135);
const rayPi4 = polar(1.7 * R, 45);
const rayNo = polar(1.6 * R, 24);

// ombreggiatura settori
arc(0, 0, R, 45, 135, { mode: "pie", fill: "#1d4ed826", stroke: null });
arc(0, 0, 1.55 * R, 45, 90, { mode: "pie", fill: "#1d4ed814", stroke: null });

// assi y, z
axes(-2.7, 3.6, -2.7, 3.5, {
  xStep: false,
  yStep: false,
  xLabel: "$y$",
  yLabel: "$z$",
  headSize: 0.16,
  stroke: "#1e293b",
  width: 0.75
});

// circonferenza unitaria
circle(0, 0, R, { stroke: "#334155", width: 0.9 });

// semirette del cono e riferimento errato
line([0, 0], rayLeft, { stroke: "#1d4ed8", width: 0.95 });
line([0, 0], rayPi4, { stroke: "#1d4ed8", width: 1.05 });
line([0, 0], rayNo, { stroke: "#64748b", width: 0.8, dash: "dashed" });

// arco angolo pi/4
arcArrow(0, 0, 1.32 * R, 90, 45, { stroke: "#1d4ed8", width: 0.75, headSize: 0.14 });

// etichette
label("$1$", [R, 0], { anchor: "below-right", dx: 0.08, dy: -0.08 });
label("$pi/4$", rayPi4, { anchor: "above-right", dx: 0.06, dy: 0.04 });
label("NO", rayNo, { anchor: "right", dx: 0.08, color: "#475569" });
```)
