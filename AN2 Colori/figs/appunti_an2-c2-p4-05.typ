// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
group(() => {
  scale(1.5);

  // assi cartesiani
  axes(-2.5, 2.5, -2.5, 2.5, {
    xStep: 1,
    yStep: 1,
    tickLabels: true,
    tickSize: 0.06,
    labelSize: 8,
    headSize: 0.12,
    stroke: "#666666",
    width: 0.55,
  });

  // campo vettoriale radiale F(x, y) = (x, y)
  const coords = linspace(-2.2, 2.2, 8);
  for (let i = 0; i < coords.length; i++) {
    for (let j = 0; j < coords.length; j++) {
      if (i === 6 && j === 6) continue;
      const cx = coords[i];
      const cy = coords[j];
      const r = Math.hypot(cx, cy);
      const len = Math.max(0.11, 0.18 * r);
      const dir = [cx / r, cy / r];
      const p1 = vsub([cx, cy], vmul(dir, len / 2));
      const p2 = vadd([cx, cy], vmul(dir, len / 2));
      arrow(p1, p2, {
        stroke: "#444444",
        width: 0.55,
        headSize: Math.min(0.09, 0.7 * len),
        headAngle: 22,
      });
    }
  }

  // punto P, raggio dall'origine e vettore evidenziato
  const blue = "#1f5fa8";
  const P = [1.43, 1.43];
  const tipP = [1.88, 1.88];

  line([0, 0], P, { stroke: blue, width: 1.0, cap: "round" });
  circle(P, 0.048, { fill: blue, stroke: null });
  arrow(P, tipP, {
    stroke: blue,
    width: 1.25,
    headSize: 0.14,
    headAngle: 22,
  });

  label("$P$", P, {
    anchor: "below-right",
    dx: 0.06,
    dy: -0.06,
    color: blue,
  });
});
```)
