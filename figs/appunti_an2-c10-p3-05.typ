// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const xNeg1 = -1.6;
const x0 = 1.2;
const y1 = 0.8;
const yNeg1 = 1.45;
const y3 = 2.4;
const y5 = 4.0;

const axisCol = "#334155";
const curveColor = "#1d4ed8";
const contColor = "#15803d";
const midColor = "#b91c1c";
const limColor = "#475569";

// assi cartesiani
axes(-3.8, 4.0, -0.6, 4.7, {
  xStep: false,
  yStep: false,
  headSize: 0.15,
  stroke: axisCol,
  width: 0.75,
});

// tacche sugli assi
for (const x of [xNeg1, x0]) {
  line(x, -0.07, x, 0.07, { stroke: axisCol, width: 0.65 });
}
for (const y of [y1, y3, y5]) {
  line(-0.07, y, 0.07, y, { stroke: axisCol, width: 0.65 });
}

// linee tratteggiate di riferimento
line(0, y5, x0, y5, { stroke: limColor, width: 0.55, dash: "dashed" });
line(0, y1, x0, y1, { stroke: limColor, width: 0.55, dash: "dashed" });
line(0, y3, x0, y3, { stroke: midColor, width: 0.6, dash: "dashed" });
line(x0, y1, x0, y5, { stroke: midColor, width: 0.6, dash: "dashed" });
line(xNeg1, yNeg1, 0, yNeg1, { stroke: contColor, width: 0.55, dash: "dashed" });

// grafico della funzione
style({ stroke: curveColor, width: 1.15, dash: "solid", cap: "round", join: "round" });
path()
  .moveTo(-3.4, 1.0)
  .curveTo(-2.8, 0.85, -2.2, 1.05, xNeg1, yNeg1)
  .curveTo(-0.6, 2.5, 0.4, 3.65, x0, y5);

path()
  .moveTo(x0, y1)
  .curveTo(1.55, 1.15, 1.9, 2.05, 2.25, 2.05)
  .curveTo(2.6, 2.05, 2.8, 1.05, 3.1, 1.05)
  .curveTo(3.3, 1.05, 3.45, 1.15, 3.6, 1.25);

// punti notevoli e salto in x0 (punto medio Dirichlet in bordeaux)
circle(x0, y5, 0.06, { fill: "white", stroke: limColor, width: 1.0 });
circle(x0, y1, 0.06, { fill: "white", stroke: limColor, width: 1.0 });
circle(x0, y3, 0.072, { fill: midColor, stroke: null });
circle(xNeg1, yNeg1, 0.068, { fill: contColor, stroke: null });

// etichette
label("$-1$", xNeg1, -0.07, { anchor: "below", dy: -0.07, color: contColor });
label("$x_0$", x0, -0.07, { anchor: "below", dy: -0.07, color: midColor });
label("$1$", -0.07, y1, { anchor: "left", dx: -0.07, color: limColor });
label("$3$", -0.07, y3, { anchor: "left", dx: -0.07, color: midColor });
label("$5$", -0.07, y5, { anchor: "left", dx: -0.07, color: limColor });
```)