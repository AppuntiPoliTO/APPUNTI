// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const wP = 1.6;
const H = 3.2;
const curveColor = "#1a4f9c";

// assi cartesiani
axes(-2.8, 5.2, -0.45, 3.85, {
  xStep: false,
  yStep: false,
  stroke: "#222",
  width: 0.7,
  headSize: 0.14
});

// rami periodici e discontinuità
for (const k of [-1, 0, 1, 2]) {
  const x0 = k * wP;
  plot(x => H * (1 - ((x - x0) / wP) ** 2), x0, x0 + wP, {
    stroke: curveColor,
    width: 1.0,
    samples: 120
  });
  if (k !== 0) {
    line(x0, 0, x0, H, {
      stroke: curveColor,
      width: 0.6,
      dash: "dashed"
    });
  }
  circle(x0, H, 0.05, { fill: curveColor, stroke: null });
}

// punto nell'origine
circle(0, 0, 0.05, { fill: curveColor, stroke: null });

// frecce di avvicinamento a x = 0
for (const cx of [-0.64, -0.48, -0.32, -0.16]) {
  polyline([[cx - 0.07, 0.07], [cx, 0], [cx - 0.07, -0.07]], {
    stroke: curveColor,
    width: 0.75
  });
}
for (const cx of [0.18, 0.34, 0.50]) {
  polyline([[cx + 0.07, 0.07], [cx, 0], [cx + 0.07, -0.07]], {
    stroke: curveColor,
    width: 0.75
  });
}

// freccia sotto (0, 4pi^2)
arrow([0.08, H - 0.28], [0.40, H - 0.28], {
  stroke: curveColor,
  width: 0.75,
  headSize: 0.11
});

// etichette
label("$4 pi^2$", [0, H], { anchor: "above-right", dx: 0.12, dy: 0.08 });
label("$2 pi$", [wP, 0], { anchor: "below", dy: -0.14 });
```)
