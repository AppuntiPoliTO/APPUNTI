// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisCol = "#334155";
const cylCol = "#1d4ed8";
const coneCol = "#b91c1c";
const baseCol = "#475569";
const topCol = "#15803d";

const R = 2.4;
const b = 0.60;
const H = 2.7;
const xAngle = 222;

const tExit = 1 / Math.sqrt(
  Math.pow(Math.cos(rad(xAngle)) / R, 2) +
  Math.pow(Math.sin(rad(xAngle)) / b, 2)
);
const pXExit = polar(tExit, xAngle);
const pXTip = polar(4.1, xAngle);
const pYTip = [3.8, 0];
const pZTip = [0, 3.7];

// base disk D
ellipse(0, 0, R, b, { fill: "#f1f5f9", fillOpacity: 0.65, stroke: null });
parametric(t => [R * Math.cos(t), b * Math.sin(t)], 0, Math.PI, {
  samples: 80,
  stroke: baseCol,
  width: 0.75,
  dash: "dashed"
});
parametric(t => [R * Math.cos(t), b * Math.sin(t)], Math.PI, 2 * Math.PI, {
  samples: 80,
  stroke: baseCol,
  width: 0.95
});

// internal axes
style({ stroke: axisCol, width: 0.65, dash: "dashed" });
line([0, 0], pXExit);
line([0, 0], [R, 0]);
line([0, 0], [0, H]);

// cone body
const thetaT = Math.asin(-b / H);
const pTanR = [R * Math.cos(thetaT), H + b * Math.sin(thetaT)];
const pTanL = [-pTanR[0], pTanR[1]];

const cone = path({
  fill: linearGradient(["#fee2e288", "#fca5a544", "#b91c1c38"], { angle: 0 }),
  stroke: null
});
cone.moveTo(0, 0).lineTo(pTanR[0], pTanR[1]);
for (const t of linspace(thetaT, -Math.PI - thetaT, 60)) {
  cone.lineTo(R * Math.cos(t), H + b * Math.sin(t));
}
cone.close();

style({ stroke: coneCol, width: 1.0, dash: "solid" });
line([0, 0], pTanL);
line([0, 0], pTanR);

// vertical cylinder projection lines
style({ stroke: cylCol, width: 0.85, dash: "dashed" });
line([-R, H], [-R, 0]);
line([R, H], [R, 0]);

// top rim of cone
ellipse(0, H, R, b, { fill: "#dcfce7", fillOpacity: 0.45, stroke: null });
ellipse(0, H, R, b, { stroke: topCol, width: 0.95 });

// external axes
style({ stroke: axisCol, width: 0.85, dash: "solid" });
line(pXExit, pXTip);
line([R, 0], pYTip);
line([0, H], pZTip);

// key points
circle(0, H, 0.048, { fill: topCol, stroke: null });
circle(R, H, 0.052, { fill: topCol, stroke: null });
circle(R, 0, 0.052, { fill: baseCol, stroke: null });
circle(pXExit, 0.052, { fill: baseCol, stroke: null });

// labels and pointers
label("$1$", [0, H], { anchor: "right", dx: 0.10, dy: 0.03, color: topCol });

const pOneTail = [R + 0.95, 0.85];
arrow(pOneTail, [R + 0.08, 0.08], { stroke: baseCol, width: 0.7, headSize: 0.15 });
label("$1$", pOneTail, { anchor: "above-right", dx: 0.05, dy: 0.04, color: baseCol });

label("$1$", pXExit, { anchor: "below-right", dx: 0.08, dy: -0.08, color: baseCol });

const pDStart = [0.48, -0.22];
const pDEnd = [1.85, -0.92];
bezier(
  pDStart[0], pDStart[1],
  0.65, -0.78,
  1.25, -0.92,
  pDEnd[0], pDEnd[1],
  { stroke: baseCol, width: 0.75 }
);
label("$D$", pDEnd, { anchor: "right", dx: 0.08, color: baseCol });
```)