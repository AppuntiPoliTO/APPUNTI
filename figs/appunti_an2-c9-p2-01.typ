// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const xMin = -2.6;
const xMax = 5.8;
const yMin = -0.7;
const yMax = 2.8;
const yScale = 2.0;
const xCurveMin = -2.4;
const xCurveMax = 5.5;
const a = 0.6;
const curveColor = "#1d4ed8";

// assi cartesiani
axes(xMin, xMax, yMin, yMax, {
  stroke: "#222",
  width: 0.7,
  xStep: false,
  yStep: false,
  headSize: 0.14
});

// asintoto orizzontale y = 1
line(0, yScale, xCurveMax, yScale, {
  stroke: "#555",
  width: 0.6,
  dash: "dashed"
});
line(-0.07, yScale, 0.07, yScale, { stroke: "#222", width: 0.7 });
label("$1$", [0, yScale], { anchor: "above-right", dx: 0.12, dy: 0.08 });

// grafico della funzione
line(xCurveMin, 0, 0, 0, {
  stroke: curveColor,
  width: 1.5,
  cap: "round"
});
plot(x => (x <= 0 ? 0 : yScale * Math.exp(-a / x)), 0, xCurveMax, {
  samples: 240,
  stroke: curveColor,
  width: 1.5,
  cap: "round",
  join: "round"
});
```)
