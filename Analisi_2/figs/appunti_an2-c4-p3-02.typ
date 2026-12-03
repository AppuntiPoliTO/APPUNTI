// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 2.2;
const b = 0.70;
const xAngle = 215;

const tExit = 1 / Math.sqrt(
  Math.pow(Math.cos(rad(xAngle)) / R, 2) +
  Math.pow(Math.sin(rad(xAngle)) / b, 2)
);
const pXExit = polar(tExit, xAngle);
const pXTip = polar(3.8, xAngle);
const pYTip = [3.6, 0];
const pZTip = [0, 3.5];

// base disk
ellipse(0, 0, R, b, { fill: "#dceaf7", fillOpacity: 0.7, stroke: null });

const hatchSlope = Math.tan(rad(-20));
const cMax = Math.sqrt(R * R * hatchSlope * hatchSlope + b * b);
const hatchC = linspace(-cMax, cMax, 17).slice(1, -1);
for (const c of hatchC) {
  const A = 1 / (R * R) + (hatchSlope * hatchSlope) / (b * b);
  const B = (2 * hatchSlope * c) / (b * b);
  const C = (c * c) / (b * b) - 1;
  const disc = B * B - 4 * A * C;
  if (disc > 1e-6) {
    const x1 = (-B - Math.sqrt(disc)) / (2 * A);
    const x2 = (-B + Math.sqrt(disc)) / (2 * A);
    line([x1, hatchSlope * x1 + c], [x2, hatchSlope * x2 + c], {
      stroke: "#3b6ea5",
      width: 0.45,
      opacity: 0.65
    });
  }
}

parametric(t => [R * Math.cos(t), b * Math.sin(t)], 0, Math.PI, {
  samples: 80,
  stroke: "#1f4e79",
  width: 0.75,
  dash: "dashed"
});

// internal axes
style({ stroke: "#222222", width: 0.65, dash: "dashed" });
line([0, 0], pXExit);
line([0, 0], [R, 0]);
line([0, 0], [0, R]);
circle(0, 0, 0.03, { fill: "#222222", stroke: null });

// hemisphere dome
const dome = path({
  fill: radialGradient(["#ffffff66", "#8ab8e644", "#3b6ea555"], {
    center: [0.35, 0.68],
    radius: 0.75
  }),
  stroke: null
});
dome.moveTo(R, 0).arc(0, 0, R, 0, 180);
for (const t of linspace(Math.PI, 2 * Math.PI, 60)) {
  dome.lineTo(R * Math.cos(t), b * Math.sin(t));
}
dome.close();

parametric(t => [R * Math.cos(t), b * Math.sin(t)], Math.PI, 2 * Math.PI, {
  samples: 80,
  stroke: "#1f4e79",
  width: 0.95
});
arc(0, 0, R, 0, 180, { stroke: "#1f4e79", width: 0.95 });

// external axes
style({ stroke: "#222222", width: 0.85, dash: "solid" });
line(pXExit, pXTip);
line([R, 0], pYTip);
line([0, R], pZTip);

// labels and pointers
const pBetaTail = [3.0, 2.3];
const pBetaHead = polar(0.62 * R, 38);
arrow(pBetaTail, pBetaHead, { stroke: "#1f4e79", width: 0.7, headSize: 0.16 });
label("$beta$", pBetaTail, { anchor: "above-right", dx: 0.06, dy: 0.04 });

const pAlphaStart = [0.72, -0.32];
const pAlphaEnd = [1.75, -1.28];
bezier(
  pAlphaStart[0], pAlphaStart[1],
  0.80, -1.15,
  1.35, -1.28,
  pAlphaEnd[0], pAlphaEnd[1],
  { stroke: "#1f4e79", width: 0.7 }
);
label("$alpha = 0$", pAlphaEnd, { anchor: "right", dx: 0.08 });
```)
