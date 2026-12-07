// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisColor = "#334155";
const preColor = "#15803d";
const preFill = "#dcfce7";
const domColor = "#1d4ed8";
const domFill = "#dbeafe";
const mapColor = "#475569";

const O1 = [0.5, 0.45];
const O2 = [5.6, 0.45];

// piano (u, v)
group(() => {
  translate(O1[0], O1[1]);
  axes(-0.25, 3.1, -0.25, 2.25, {
    xStep: false,
    yStep: false,
    headSize: 0.14,
    width: 0.75,
    stroke: axisColor
  });
  label("$v$", 0, 2.2, { anchor: "left", dx: -0.1, color: axisColor });
  label("$u$", 2.95, 0, { anchor: "below", dy: -0.1, color: axisColor });
});

// piano (x, y)
group(() => {
  translate(O2[0], O2[1]);
  axes(-0.25, 3.1, -0.25, 2.25, {
    xStep: false,
    yStep: false,
    headSize: 0.14,
    width: 0.75,
    stroke: axisColor
  });
  label("$y$", 0, 2.2, { anchor: "left", dx: -0.1, color: axisColor });
  label("$x$", 2.95, 0, { anchor: "below", dy: -0.1, color: axisColor });
});

// dominio D'
const C1 = [2.02, 1.75];
parametric(
  t => [
    C1[0] + (0.84 + 0.08 * Math.cos(2 * t) + 0.06 * Math.cos(3 * t) - 0.04 * Math.sin(2 * t)) * Math.cos(t),
    C1[1] + (0.64 + 0.06 * Math.sin(2 * t) + 0.05 * Math.cos(3 * t) + 0.04 * Math.sin(t)) * Math.sin(t)
  ],
  0,
  2 * Math.PI,
  { samples: 160, closed: true, stroke: preColor, fill: preFill, fillOpacity: 0.55, width: 1.0 }
);

// dominio D
const C2 = [7.48, 2.02];
parametric(
  t => [
    C2[0] + (0.86 + 0.08 * Math.cos(3 * t) - 0.07 * Math.sin(4 * t) + 0.05 * Math.cos(t)) * Math.cos(t),
    C2[1] + (0.55 + 0.07 * Math.sin(3 * t) + 0.06 * Math.cos(2 * t) - 0.04 * Math.sin(4 * t)) * Math.sin(t)
  ],
  0,
  2 * Math.PI,
  { samples: 160, closed: true, stroke: domColor, fill: domFill, fillOpacity: 0.55, width: 1.0 }
);

// freccia di trasformazione e punti corrispondenti
const arcC = [5.15, -3.95];
const arcR = 6.35;
const startDeg = 115.5;
const endDeg = 73.8;
const P1 = polar(arcR, startDeg, arcC);
const P2 = polar(arcR, 72.5, arcC);

arcArrow(arcC[0], arcC[1], arcR, startDeg, endDeg, {
  stroke: mapColor,
  width: 0.95,
  headSize: 0.15
});

circle(P1, 0.055, { fill: preColor, stroke: null });
circle(P2, 0.055, { fill: domColor, stroke: null });

// etichette e richiami
label("$D'$", 1.74, 1.75, { anchor: "center", color: preColor });
label("$D$", 7.76, 2.04, { anchor: "center", color: domColor });

bezier(P1[0] + 0.01, P1[1] - 0.06, P1[0] + 0.04, P1[1] - 0.45, 2.98, 1.28, {
  stroke: preColor,
  width: 0.6
});
label("$(u, v)$", 3.0, 1.28, { anchor: "right", dx: 0.05, color: preColor });

bezier(P2[0] - 0.02, P2[1] - 0.07, 6.84, 1.56, 6.8, 1.12, {
  stroke: domColor,
  width: 0.6
});
label("$(x, y) = Phi(u, v)$", 7.12, 1.1, { anchor: "below", dy: -0.04, color: mapColor });
```)