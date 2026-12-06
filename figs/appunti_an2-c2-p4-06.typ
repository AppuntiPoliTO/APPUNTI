// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
group(() => {
  scale(0.65);

  const lim = 5.8;
  const frameColor = "#555555";
  const fieldColor = "#4e5a94";
  const highlightColor = "#0f56b8";

  // cornice e tacche sugli assi
  rect(-lim, -lim, 2 * lim, 2 * lim, { stroke: frameColor, width: 0.6 });

  for (let k = -11; k <= 11; k++) {
    const t = k * 0.5;
    const isMajor = k % 4 === 0;
    const tickLen = isMajor ? 0.24 : 0.13;
    const tickW = isMajor ? 0.55 : 0.4;

    line([t, -lim], [t, -lim + tickLen], { stroke: frameColor, width: tickW });
    line([t, lim], [t, lim - tickLen], { stroke: frameColor, width: tickW });
    line([-lim, t], [-lim + tickLen, t], { stroke: frameColor, width: tickW });
    line([lim, t], [lim - tickLen, t], { stroke: frameColor, width: tickW });

    if (isMajor) {
      label(`$${t}$`, [t, -lim], {
        anchor: "below",
        dy: -0.18,
        size: 7.5,
        color: "#333333",
      });
      label(`$${t}$`, [-lim, t], {
        anchor: "left",
        dx: -0.18,
        size: 7.5,
        color: "#333333",
      });
    }
  }

  label("$x$", [0, -lim], {
    anchor: "below",
    dy: -0.8,
    size: 8.5,
    color: "#222222",
  });
  label("$y$", [-lim, 0], {
    anchor: "left",
    dx: -0.95,
    size: 8.5,
    color: "#222222",
  });

  // campo vettoriale rotazionale F(x, y) = (y, -x)
  const coords = linspace(-5.0, 5.0, 15);
  for (let i = 0; i < coords.length; i++) {
    for (let j = 0; j < coords.length; j++) {
      if (i === 7 && j === 7) continue;
      if (i === 11 && j === 12) continue;

      const cx = coords[i];
      const cy = coords[j];
      const r = Math.hypot(cx, cy);
      const len = Math.max(0.11, 0.145 * r);
      const dir = [cy / r, -cx / r];
      const p1 = vsub([cx, cy], vmul(dir, len / 2));
      const p2 = vadd([cx, cy], vmul(dir, len / 2));

      arrow(p1, p2, {
        stroke: fieldColor,
        width: 0.65,
        headSize: Math.min(0.28, 0.65 * len),
        headAngle: 22,
      });
    }
  }

  // origine, vettore posizione fino a P e vettore del campo in P
  const P = [coords[11], coords[12]];
  const rP = Math.hypot(P[0], P[1]);
  const dirP = [P[1] / rP, -P[0] / rP];
  const tipP = vadd(P, vmul(dirP, 0.18 * rP));

  circle([0, 0], 0.14, { fill: highlightColor, stroke: null });
  arrow([0, 0], P, {
    stroke: highlightColor,
    width: 1.15,
    headSize: 0.34,
    headAngle: 22,
  });
  circle(P, 0.12, { fill: highlightColor, stroke: null });
  arrow(P, tipP, {
    stroke: highlightColor,
    width: 1.35,
    headSize: 0.34,
    headAngle: 22,
  });

  label("$P$", mid([0, 0], P, 0.85), {
    anchor: "above-left",
    dx: -0.08,
    dy: 0.04,
    color: highlightColor,
    size: 9,
  });
});
```)
