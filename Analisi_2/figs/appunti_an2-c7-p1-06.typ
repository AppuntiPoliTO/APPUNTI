// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const O = [3.2, 2.0];
const R = 1.65;
const H = 2.25;
const ry = 0.52;
const C = [O[0], O[1] + H];

// corpo del paraboloide Sigma
parametric(
  (t) => {
    if (t <= 1) {
      const u = lerp(-1, 1, t);
      return [O[0] + u * R, O[1] + H * u * u];
    }
    const deg = lerp(0, 180, t - 1);
    return [C[0] + polar(R, deg)[0], C[1] + polar(ry, deg)[1]];
  },
  0,
  2,
  {
    samples: 180,
    closed: true,
    fill: linearGradient(["#bfdbfe", "#eff6ff", "#93c5fd"], { angle: 0 }),
    fillOpacity: 0.72,
    stroke: null,
  }
);

// apertura superiore
ellipse(C[0], C[1], R, ry, {
  fill: "#f8fafc",
  fillOpacity: 0.7,
  stroke: "#1d4ed8",
  width: 0.9,
});

const hatchOffsets = [
  [-0.85, -0.08],
  [-0.35, -0.06],
  [0.15, -0.14],
];
for (const [dx, dy] of hatchOffsets) {
  const p0 = [C[0] + dx, C[1] + dy];
  const p1 = vadd(p0, [0.70, 0.26]);
  line(p0, p1, { stroke: "#64748b", width: 0.55 });
}

// asse verticale e assi coordinati
const rimFrontY = C[1] - ry;
const zEnd = vadd(O, [0, 3.65]);
line(O, [O[0], rimFrontY], { stroke: "#1e3a8a", width: 0.65, dash: "dashed" });
arrow([O[0], rimFrontY], zEnd, { stroke: "#1e3a8a", width: 0.85, headSize: 0.14 });

// contorno parabolico di Sigma
parametric((u) => [O[0] + u * R, O[1] + H * u * u], -1, 1, {
  samples: 120,
  stroke: "#1d4ed8",
  width: 0.95,
});

const yEnd = vadd(O, [4.2, 0]);
const xEnd = vadd(O, polar(3.1, 222));
arrow(O, yEnd, { stroke: "#1e3a8a", width: 0.85, headSize: 0.14 });
arrow(O, xEnd, { stroke: "#1e3a8a", width: 0.85, headSize: 0.14 });
label("$x$", xEnd, { anchor: "below-right", dx: 0.06, dy: -0.02 });

// etichetta Sigma
const sigAnchor = [4.08, 3.20];
const sigEnd = [5.00, 3.16];
bezier(sigAnchor[0], sigAnchor[1], 4.52, 3.00, sigEnd[0], sigEnd[1], {
  stroke: "#1e3a8a",
  width: 0.7,
});
label("$Sigma$", sigEnd, { anchor: "right", dx: 0.08, size: 12 });
```)
