// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const f = x => x * x;

// assi cartesiani
axes(-1.9, 2.3, -1.0, 2.6, {
  xStep: false,
  yStep: false,
  xLabel: "$x$",
  yLabel: "$y$",
  stroke: "#222222",
  width: 0.75,
  headSize: 0.14
});

// parabola y = x^2
plot(f, -1.45, 1.45, { stroke: "#1d4ed8", width: 1.1 });

// verso di percorrenza verso l'origine
for (const s of [-1, 1]) {
  for (const x of [1.22, 0.72]) {
    const x2 = x - 0.1;
    arrow([s * x, f(s * x)], [s * x2, f(s * x2)], {
      stroke: "#1d4ed8",
      width: 1.0,
      headSize: 0.14,
      headAngle: 26
    });
  }
}

// richiamo e etichette
bezier(2.75, 0.65, 1.85, 0.55, 0.94, f(0.94), {
  stroke: "#1d4ed8",
  width: 0.6
});
label("$y = x^2$", [1.38, f(1.38)], {
  anchor: "right",
  dx: 0.14,
  color: "#1d4ed8"
});
label("$f$ vale sempre $1/2$", [2.75, 0.65], {
  anchor: "right",
  dx: 0.1,
  color: "#1d4ed8"
});
```)
