// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// parametri geometrici
const XC = 2.4;
const R = 0.6;
const X_START = 0.4;
const X_END = 7.0;

function arrowHead(x, y, angleDeg, color, headL = 0.16, headW = 0.052) {
  const a = rad(angleDeg);
  const ux = Math.cos(a);
  const uy = Math.sin(a);
  const bx = x - ux * headL;
  const by = y - uy * headL;
  polygon(
    [
      [x, y],
      [bx - uy * headW, by + ux * headW],
      [bx + uy * headW, by - ux * headW],
    ],
    { fill: color, stroke: null }
  );
}

function arrow(x1, y1, x2, y2, opts) {
  const dx = x2 - x1;
  const dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  const headL = 0.15;
  const bx = x2 - (dx / len) * headL;
  const by = y2 - (dy / len) * headL;
  line(x1, y1, bx, by, opts);
  arrowHead(x2, y2, deg(Math.atan2(dy, dx)), opts.stroke || "#000000", headL, 0.048);
}

function cubicPts(p0, p1, p2, p3, n = 28) {
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const t = i / n;
    const u = 1 - t;
    const x =
      u * u * u * p0[0] +
      3 * u * u * t * p1[0] +
      3 * u * t * t * p2[0] +
      t * t * t * p3[0];
    const y =
      u * u * u * p0[1] +
      3 * u * u * t * p1[1] +
      3 * u * t * t * p2[1] +
      t * t * t * p3[1];
    pts.push([x, y]);
  }
  return pts;
}

function drawPanel(yc, sepThetaDeg, wakeHalfW, outerPeakY, outerWakeY) {
  const sepAlpha = 180 - sepThetaDeg;
  const rNear = R + 0.025;

  // linea di corrente centrale di ristagno
  line(X_START, yc, XC - R, yc, { stroke: "#8c3824", width: 0.9 });
  arrowHead(1.08, yc, 0, "#8c3824");

  for (const s of [1, -1]) {
    // linea di corrente che lambisce il cilindro e si stacca
    const attachAlpha = 152;
    const ax = XC + rNear * Math.cos(rad(attachAlpha));
    const ay = yc + s * rNear * Math.sin(rad(attachAlpha));
    const sx = XC + rNear * Math.cos(rad(sepAlpha));
    const sy = yc + s * rNear * Math.sin(rad(sepAlpha));

    const upPts = cubicPts(
      [X_START, yc + s * 0.22],
      [1.15, yc + s * 0.22],
      [1.55, yc + s * 0.24],
      [ax, ay],
      20
    );

    const arcPts = [];
    const nArc = 24;
    for (let i = 1; i <= nArc; i++) {
      const a = lerp(attachAlpha, sepAlpha, i / nArc);
      arcPts.push([XC + rNear * Math.cos(rad(a)), yc + s * rNear * Math.sin(rad(a))]);
    }

    const tangAngle = rad(sepAlpha - 90);
    const tx = Math.cos(tangAngle);
    const ty = s * Math.sin(tangAngle);
    const downPts = cubicPts(
      [sx, sy],
      [sx + 0.65 * tx, sy + 0.65 * ty],
      [4.2, yc + s * wakeHalfW],
      [X_END, yc + s * wakeHalfW],
      32
    );

    polyline(upPts.concat(arcPts, downPts.slice(1)), {
      stroke: "#8c3824",
      width: 0.9,
      join: "round",
    });
    arrowHead(1.08, yc + s * 0.22, 0, "#8c3824");

    // linea di corrente esterna
    const outUp = cubicPts(
      [X_START, yc + s * 0.52],
      [1.3, yc + s * 0.52],
      [1.8, yc + s * outerPeakY],
      [2.65, yc + s * outerPeakY],
      24
    );
    const outDown = cubicPts(
      [2.65, yc + s * outerPeakY],
      [3.5, yc + s * outerPeakY],
      [4.2, yc + s * outerWakeY],
      [X_END, yc + s * outerWakeY],
      28
    );
    polyline(outUp.concat(outDown.slice(1)), {
      stroke: "#8c3824",
      width: 0.9,
      join: "round",
    });
    arrowHead(1.08, yc + s * 0.52, 0, "#8c3824");
  }

  // linee ondulate disordinate nella scia turbolenta
  const wakeCurves =
    wakeHalfW > 0.6
      ? [
          { y0: 0.34, amp1: 0.14, k1: 2.3, p1: 0.2, amp2: 0.07, k2: 4.9, p2: 1.1 },
          { y0: 0.0, amp1: 0.17, k1: 2.7, p1: 1.6, amp2: 0.08, k2: 5.3, p2: 0.4 },
          { y0: -0.34, amp1: 0.14, k1: 2.1, p1: 2.8, amp2: 0.07, k2: 4.5, p2: 2.0 },
        ]
      : [
          { y0: 0.14, amp1: 0.07, k1: 2.8, p1: 0.5, amp2: 0.035, k2: 5.6, p2: 1.3 },
          { y0: -0.14, amp1: 0.07, k1: 2.5, p1: 2.2, amp2: 0.035, k2: 5.1, p2: 0.4 },
        ];

  const xWakeStart = XC + R + 0.18;
  for (const wc of wakeCurves) {
    const pts = [];
    const steps = 65;
    for (let i = 0; i <= steps; i++) {
      const t = i / steps;
      const x = lerp(xWakeStart, X_END, t);
      const env = Math.min(1, t * 4.0);
      const dy =
        wc.y0 * (0.65 + 0.35 * env) +
        env *
          (wc.amp1 * Math.sin(wc.k1 * (x - xWakeStart) + wc.p1) +
            wc.amp2 * Math.sin(wc.k2 * (x - xWakeStart) + wc.p2));
      pts.push([x, yc + clamp(dy, -(wakeHalfW - 0.10), wakeHalfW - 0.10)]);
    }
    polyline(pts, { stroke: "#8c3824", width: 0.85, join: "round" });
  }

  // cilindro
  circle(XC, yc, R, { fill: "#e6e6e6", stroke: "#000000", width: 1 });

  // punti di distacco in verde
  const dotX = XC + R * Math.cos(rad(sepAlpha));
  const dotDy = R * Math.sin(rad(sepAlpha));
  circle(dotX, yc + dotDy, 0.055, { fill: "#2e6b3e", stroke: null });
  circle(dotX, yc - dotDy, 0.055, { fill: "#2e6b3e", stroke: null });

  return { dotX, dotYTop: yc + dotDy, dotYBot: yc - dotDy };
}

// pannello superiore: regime subcritico (Re < Re_cr)
const topSep = drawPanel(4.2, 82, 0.78, 0.92, 0.94);
label('$Re < Re_"cr"$ (strato limite laminare)', 0.3, 5.22, {
  anchor: "above-right",
  size: 9,
});
label("distacco", 1.48, 3.08, { anchor: "center", size: 9 });
arrow(1.92, 3.16, topSep.dotX - 0.05, topSep.dotYBot - 0.06, {
  stroke: "#666666",
  width: 0.5,
});

// pannello inferiore: regime supercritico (Re > Re_cr)
const botSep = drawPanel(1.4, 120, 0.40, 0.80, 0.62);
label('$Re > Re_"cr"$ (strato limite turbolento)', 0.3, 2.42, {
  anchor: "above-right",
  size: 9,
});
label("distacco", 3.55, 0.44, { anchor: "center", size: 9 });
arrow(3.12, 0.52, botSep.dotX + 0.06, botSep.dotYBot - 0.05, {
  stroke: "#666666",
  width: 0.5,
});
```)
