// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const r = 2.5;
const curveColor = "#1f5fa8";

// assi cartesiani
axes(-3.7, 3.7, -1.2, 3.4, {
  xStep: false,
  yStep: false,
  stroke: "#444444",
  width: 0.6,
  headSize: 0.14,
});

// semicirconferenza orientata
arcArrow(0, 0, r, 0, 35, {
  stroke: curveColor,
  width: 1.1,
  headSize: 0.18,
});
arc(0, 0, r, 35, 180, {
  stroke: curveColor,
  width: 1.1,
});

// etichette
label("$-2$", [-r, 0], { anchor: "below", dy: -0.12 });
label("$2$", [r, 0], { anchor: "below", dy: -0.12 });
label("$gamma$", polar(r, 60), {
  anchor: "above-right",
  dx: 0.06,
  dy: 0.06,
  color: curveColor,
});
```)
