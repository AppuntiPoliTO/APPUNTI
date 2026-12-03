// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const uMax = 1.35;
const omega = (10 * Math.PI) / uMax;
const f = (u) => 0.42 + 0.88 * Math.exp(-(u * u) / 0.50);
const g = (u) => f(u) * Math.cos(omega * u);

const cx = 1.65;
const y0 = 1.65;

// grafico oscillante ad alta frequenza
group(() => {
  translate(cx, y0);
  axes(-1.60, 1.85, -1.50, 1.60, {
    xStep: false,
    yStep: false,
    headSize: 0.11,
    stroke: "#475569",
    width: 0.6,
  });

  const us = linspace(-uMax, uMax, 520);
  const polyPts = [[-uMax, 0]];
  for (const u of us) {
    polyPts.push([u, g(u)]);
  }
  polyPts.push([uMax, 0]);

  polygon(polyPts, {
    fill: "#3b82f6",
    fillOpacity: 0.18,
    stroke: null,
    fillRule: "evenodd",
  });

  // inviluppi superiore e inferiore
  plot(f, -uMax, uMax, { stroke: "#3b82f6", width: 0.7, samples: 160 });
  plot((u) => -f(u), -uMax, uMax, { stroke: "#3b82f6", width: 0.7, samples: 160 });

  // curva f(x) cos(nx) e chiusure agli estremi
  plot(g, -uMax, uMax, { stroke: "#1d4ed8", width: 0.85, samples: 520 });
  line([-uMax, 0], [-uMax, g(-uMax)], { stroke: "#1d4ed8", width: 0.75 });
  line([uMax, 0], [uMax, g(uMax)], { stroke: "#1d4ed8", width: 0.75 });
});

// etichetta cerchiata e richiamo
const oval = ellipse(4.95, 2.15, 1.15, 0.58, {
  stroke: "#1d4ed8",
  width: 0.85,
  fill: null,
});
line([cx + uMax, y0 + 0.18], oval.west, { stroke: "#1d4ed8", width: 0.65 });
label("$f(x) cos n x$", oval.center, { anchor: "center", color: "#1d4ed8" });
label("$n$ grande", oval.east, { anchor: "right", dx: 0.35, color: "#1d4ed8" });

// limite e integrale
label("$n -> infinity$", [oval.x0 - 0.1, oval.y0 - 0.32], {
  anchor: "below",
  color: "#1d4ed8",
});
const intCenter = [6.35, 0.65];
label("$integral_(-pi)^pi f(x) cos n x dif x -> 0$", intCenter, {
  anchor: "center",
  color: "#1d4ed8",
});
label("$n -> infinity$", [7.45, 1.05], {
  anchor: "above",
  size: 9,
  color: "#1d4ed8",
});
```)
