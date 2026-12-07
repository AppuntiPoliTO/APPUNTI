// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const r = 2.5;
const curveColor = "#b91c1c";
const ptColor = "#475569";
const axisColor = "#334155";

// assi cartesiani
axes(-3.7, 3.7, -1.2, 3.4, {
  xStep: false,
  yStep: false,
  stroke: axisColor,
  width: 0.65,
  headSize: 0.14,
});

// semicirconferenza orientata
arcArrow(0, 0, r, 0, 35, {
  stroke: curveColor,
  width: 1.2,
  headSize: 0.18,
});
arc(0, 0, r, 35, 180, {
  stroke: curveColor,
  width: 1.2,
});

circle([-r, 0], 0.055, { fill: ptColor, stroke: null });
circle([r, 0], 0.055, { fill: ptColor, stroke: null });

// etichette
label("$-2$", [-r, 0], { anchor: "below", dy: -0.12, color: ptColor });
label("$2$", [r, 0], { anchor: "below", dy: -0.12, color: ptColor });
label("$gamma$", polar(r, 60), {
  anchor: "above-right",
  dx: 0.06,
  dy: 0.06,
  color: curveColor,
});
```)