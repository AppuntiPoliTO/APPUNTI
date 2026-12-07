// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const x0 = 2.6;
const y0 = 2.0;
const P0 = [x0, y0];

// assi cartesiani
axes(-1.6, 5.6, -1.1, 4.2, {
  xStep: false,
  yStep: false,
  xLabel: "$x$",
  yLabel: "$y$",
  stroke: "#222",
  width: 0.8,
  headSize: 0.14
});

// rette delle derivate parziali (orizzontale e verticale)
style({ stroke: "#1e40af", width: 0.9 });
line(x0, 0, x0, 4.0);
line(0.4, y0, 4.8, y0);

// rette oblique passanti per P0
style({ stroke: "#2563eb", width: 0.9 });
line(polar(2.3, 208, P0), polar(2.8, 28, P0));
line(polar(1.7, 240, P0), polar(2.2, 60, P0));

// punto P0 ed etichette
circle(P0, 0.06, { fill: "#1e40af", stroke: null });
label("$P_0$", P0, { anchor: "below-right", dx: 0.14, dy: -0.14 });
label("$x_0$", [x0, 0], { anchor: "below", dy: -0.1 });
```)
