// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 1.45;
const b = 0.46;
const xAngle = 220;
const backAngle = 40;

function ellipseParam(angDeg, rx, ry) {
  return Math.atan2(rx * Math.sin(rad(angDeg)), ry * Math.cos(rad(angDeg)));
}

function rayEllipseExit(angDeg, rx, ry) {
  return 1 / Math.sqrt(
    Math.pow(Math.cos(rad(angDeg)) / rx, 2) +
    Math.pow(Math.sin(rad(angDeg)) / ry, 2)
  );
}

function drawEllipticalArrow(ox, oy, rx, ry, t0, t1, color, w) {
  const dt = 0.08;
  const tStop = t1 - dt;
  const pt = t => [ox + rx * Math.cos(t), oy + ry * Math.sin(t)];
  parametric(pt, t0, tStop, { samples: 48, stroke: color, width: w });
  arrow(pt(tStop), pt(t1), { stroke: color, width: w, headSize: 0.13 });
}

function drawOctant(ox, oy, fillOpt) {
  const tB = ellipseParam(backAngle, R, b);
  const tExitB = rayEllipseExit(backAngle, R, b);
  const B = vadd([ox, oy], polar(tExitB, backAngle));
  const E = [ox + R, oy];
  const N = [ox, oy + R];
  const c1 = [ox + 0.22 * (R / 1.45), oy + R - 0.03];
  const c2 = [B[0], oy + 0.98 * (R / 1.45)];

  if (fillOpt) {
    const p = path({ fill: fillOpt, stroke: null });
    p.moveTo(ox, oy).lineTo(E[0], E[1]);
    for (const t of linspace(0, tB, 30)) {
      p.lineTo(ox + R * Math.cos(t), oy + b * Math.sin(t));
    }
    p.curveTo(c2[0], c2[1], c1[0], c1[1], N[0], N[1]);
    p.arc(ox, oy, R, 90, 0);
    p.close();
  }

  style({ stroke: "#1f4e79", width: 1.0, dash: "solid" });
  line([ox, oy], E);
  line([ox, oy], B);
  line([ox, oy], N);
  arc(ox, oy, R, 0, 90, { stroke: "#1f4e79", width: 1.0 });
  parametric(t => [ox + R * Math.cos(t), oy + b * Math.sin(t)], 0, tB, {
    samples: 35,
    stroke: "#1f4e79",
    width: 1.0
  });
  bezier(N[0], N[1], c1[0], c1[1], c2[0], c2[1], B[0], B[1], {
    stroke: "#1f4e79",
    width: 1.0
  });
}

// top-left: hemisphere with octant
const ox1 = 2.1;
const oy1 = 5.5;
const tExitX1 = rayEllipseExit(xAngle, R, b);
const pXExit1 = vadd([ox1, oy1], polar(tExitX1, xAngle));

ellipse(ox1, oy1, R, b, { fill: "#eef5fc", fillOpacity: 0.5, stroke: null });
parametric(t => [ox1 + R * Math.cos(t), oy1 + b * Math.sin(t)], 0, Math.PI, {
  samples: 70,
  stroke: "#4a7ebb",
  width: 0.7,
  dash: "dashed"
});
parametric(t => [ox1 + R * Math.cos(t), oy1 + b * Math.sin(t)], Math.PI, 2 * Math.PI, {
  samples: 70,
  stroke: "#4a7ebb",
  width: 0.85
});
arc(ox1, oy1, R, 0, 180, { stroke: "#4a7ebb", width: 0.85 });

style({ stroke: "#222222", width: 0.65, dash: "dashed" });
line([ox1, oy1], pXExit1);
line([ox1, oy1], [ox1 + R, oy1]);
line([ox1, oy1], [ox1, oy1 + R]);

drawOctant(ox1, oy1, "#7fb3e644");

const pXTip1 = vadd([ox1, oy1], polar(2.35, xAngle));
const pYTip1 = [ox1 + 2.2, oy1];
const pZTip1 = [ox1, oy1 + 2.1];
const pBackTip1 = vadd([ox1, oy1], polar(1.85, backAngle));
const pB1 = vadd([ox1, oy1], polar(rayEllipseExit(backAngle, R, b), backAngle));

line(pB1, pBackTip1, { stroke: "#222222", width: 0.65, dash: "dashed" });
arrow(pXExit1, pXTip1, { stroke: "#222222", width: 0.85, headSize: 0.14 });
arrow([ox1 + R, oy1], pYTip1, { stroke: "#222222", width: 0.85, headSize: 0.14 });
arrow([ox1, oy1 + R], pZTip1, { stroke: "#222222", width: 0.85, headSize: 0.14 });

label("$x$", pXTip1, { anchor: "below-left", dx: -0.04, dy: -0.04 });
label("$y$", pYTip1, { anchor: "below-right", dx: 0.04, dy: -0.04 });
label("$1$", pXExit1, { anchor: "below-right", dx: 0.08, dy: -0.06 });
label("$1$", [ox1 + R, oy1], { anchor: "below-right", dx: 0.06, dy: -0.06 });

// bottom-left: coordinate ranges text
label("*Coord. sferiche*", [0.45, 3.05], { anchor: "right" });
label("$0 <= rho <= 1$", [0.75, 2.35], { anchor: "right" });
label("$pi / 2 <= theta <= pi$", [0.75, 1.65], { anchor: "right" });
label("$0 <= phi.alt <= pi / 2$", [0.75, 0.95], { anchor: "right" });

// top-right: isolated octant
const ox2 = 6.8;
const oy2 = 5.5;
const pXTip2 = vadd([ox2, oy2], polar(2.1, xAngle));
const pYTip2 = [ox2 + 2.1, oy2];
const pZTip2 = [ox2, oy2 + 2.0];
const pB2 = vadd([ox2, oy2], polar(rayEllipseExit(backAngle, R, b), backAngle));
const pBackTip2 = vadd([ox2, oy2], polar(1.9, backAngle));

drawOctant(ox2, oy2, "#7fb3e644");

arrow([ox2, oy2], pXTip2, { stroke: "#222222", width: 0.8, headSize: 0.14 });
arrow([ox2 + R, oy2], pYTip2, { stroke: "#222222", width: 0.8, headSize: 0.14 });
arrow([ox2, oy2 + R], pZTip2, { stroke: "#222222", width: 0.8, headSize: 0.14 });
line(pB2, pBackTip2, { stroke: "#222222", width: 0.65, dash: "dashed" });

const tX2 = ellipseParam(xAngle, R, b);
drawEllipticalArrow(ox2, oy2, 0.62 * R, 0.62 * b, tX2, 0, "#1f4e79", 0.7);

label("$x$", pXTip2, { anchor: "below-left", dx: -0.04, dy: -0.04 });
label("$y$", pYTip2, { anchor: "below-right", dx: 0.04, dy: -0.04 });
label("$z$", pZTip2, { anchor: "left", dx: -0.08 });

// middle-right: spherical point P and projection Q
const ox3 = 6.8;
const oy3 = 2.7;
const pQ = [ox3 + 0.92, oy3 - 0.34];
const pP = [ox3 + 0.92, oy3 + 0.82];

style({ stroke: "#222222", width: 0.75, dash: "solid" });
line([ox3, oy3], [ox3, oy3 + 1.0]);
line([ox3, oy3], [ox3 + 1.45, oy3]);
line([ox3, oy3], vadd([ox3, oy3], polar(1.35, xAngle)));

style({ stroke: "#1f4e79", width: 0.85 });
line([ox3, oy3], pQ);
line(pQ, pP);
line([ox3, oy3], pP);
circle(pP, 0.045, { fill: "#1f4e79", stroke: null });
circle(pQ, 0.045, { fill: "#1f4e79", stroke: null });

const angQ = deg(Math.atan2(pQ[1] - oy3, pQ[0] - ox3));
const tQ = ellipseParam(angQ, R, b);
drawEllipticalArrow(ox3, oy3, 0.44 * R, 0.44 * b, ellipseParam(xAngle, R, b), tQ, "#1f4e79", 0.7);
const tMidQ = 0.5 * (ellipseParam(xAngle, R, b) + tQ);
label("$theta$", [ox3 + 0.44 * R * Math.cos(tMidQ), oy3 + 0.44 * b * Math.sin(tMidQ)], {
  anchor: "below",
  dy: -0.08
});
label("$P$", pP, { anchor: "above-right", dx: 0.06, dy: 0.04 });
label("$Q$", pQ, { anchor: "below-right", dx: 0.06, dy: -0.04 });

// bottom-right: theta range pi/2 to pi
const ox4 = 6.8;
const oy4 = 0.55;
const pXTip4 = vadd([ox4, oy4], polar(1.55, xAngle));
const pYRay4 = [ox4 + 1.65, oy4];
const pBackRay4 = vadd([ox4, oy4], polar(1.45, backAngle));

line([ox4, oy4], [ox4, oy4 + 0.95], { stroke: "#222222", width: 0.75 });
arrow([ox4, oy4], pXTip4, { stroke: "#222222", width: 0.75, headSize: 0.13 });
line([ox4, oy4], pYRay4, { stroke: "#1f4e79", width: 1.1 });
line([ox4, oy4], pBackRay4, { stroke: "#1f4e79", width: 1.1 });

const tX4 = ellipseParam(xAngle, R, b);
const tB4 = ellipseParam(backAngle, R, b);
drawEllipticalArrow(ox4, oy4, 0.42 * R, 0.42 * b, tX4, 0, "#1f4e79", 0.7);
drawEllipticalArrow(ox4, oy4, 0.68 * R, 0.68 * b, tX4, tB4, "#1f4e79", 0.7);
```)
