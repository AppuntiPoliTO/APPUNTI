// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisColor = "#334155";
const preColor = "#15803d";
const preFill = "#dcfce7";
const domColor = "#1d4ed8";
const domFill = "#dbeafe";
const mapColor = "#475569";
const projColor = "#64748b";

const O1 = [0.6, 0.5];
const O2 = [5.7, 0.5];

const rA = 1.05;
const rB = 2.05;
const tAlpha = 0.65;
const tBeta = 1.5;

const alphaDeg = 22;
const betaDeg = 54;

// piano (rho, theta) e rettangolo D'
group(() => {
  translate(O1[0], O1[1]);
  axes(-0.25, 2.9, -0.25, 2.25, {
    xStep: false,
    yStep: false,
    headSize: 0.14,
    width: 0.75,
    stroke: axisColor
  });
  label("$theta$", 0, 2.2, { anchor: "left", dx: -0.1, color: preColor });
  label("$rho$", 2.75, 0, { anchor: "below", dy: -0.1, color: mapColor });

  line([rA, tAlpha], [rA, 0], { stroke: projColor, width: 0.55, dash: "dashed" });
  line([rB, tAlpha], [rB, 0], { stroke: projColor, width: 0.55, dash: "dashed" });
  line([rA, tAlpha], [0, tAlpha], { stroke: projColor, width: 0.55, dash: "dashed" });
  line([rA, tBeta], [0, tBeta], { stroke: projColor, width: 0.55, dash: "dashed" });

  rect(rA, tAlpha, rB - rA, tBeta - tAlpha, {
    stroke: preColor,
    fill: preFill,
    fillOpacity: 0.6,
    width: 1.0
  });

  label("$a$", rA, 0, { anchor: "below", dy: -0.1, color: mapColor });
  label("$b$", rB, 0, { anchor: "below", dy: -0.1, color: mapColor });
  label("$alpha$", 0, tAlpha, { anchor: "left", dx: -0.1, color: preColor });
  label("$beta$", 0, tBeta, { anchor: "left", dx: -0.1, color: preColor });
  label("$D'$", rA + 0.33, (tAlpha + tBeta) / 2, { anchor: "center", color: preColor });
});

// piano (x, y) e settore di corona circolare D
group(() => {
  translate(O2[0], O2[1]);
  axes(-0.25, 3.05, -0.25, 2.65, {
    xStep: false,
    yStep: false,
    headSize: 0.14,
    width: 0.75,
    stroke: axisColor
  });
  label("$y$", 0, 2.6, { anchor: "left", dx: -0.1, color: axisColor });
  label("$x$", 2.9, 0, { anchor: "below", dy: -0.1, color: axisColor });

  const outerPts = linspace(alphaDeg, betaDeg, 40).map(deg => polar(rB, deg));
  const innerPts = linspace(betaDeg, alphaDeg, 40).map(deg => polar(rA, deg));
  polygon(outerPts.concat(innerPts), { fill: domFill, fillOpacity: 0.6, stroke: null });

  arc(0, 0, rA, 0, 104, { stroke: mapColor, width: 0.65, dash: "dashed" });
  arc(0, 0, rB, 0, 104, { stroke: mapColor, width: 0.65, dash: "dashed" });

  const rayAEnd = polar(2.8, alphaDeg);
  const rayBEnd = polar(2.75, betaDeg);
  line([0, 0], rayAEnd, { stroke: preColor, width: 0.7, dash: "dashed" });
  line([0, 0], rayBEnd, { stroke: preColor, width: 0.7, dash: "dashed" });

  // contorno evidenziato del settore D
  arc(0, 0, rA, alphaDeg, betaDeg, { stroke: domColor, width: 1.15 });
  arc(0, 0, rB, alphaDeg, betaDeg, { stroke: domColor, width: 1.15 });
  line(polar(rA, alphaDeg), polar(rB, alphaDeg), { stroke: domColor, width: 1.15 });
  line(polar(rA, betaDeg), polar(rB, betaDeg), { stroke: domColor, width: 1.15 });

  label("$a$", rA, 0, { anchor: "below", dy: -0.1, color: mapColor });
  label("$b$", rB, 0, { anchor: "below", dy: -0.1, color: mapColor });
  label("$theta = alpha$", rayAEnd, { anchor: "right", dx: 0.06, color: preColor });
  label("$theta = beta$", rayBEnd, { anchor: "above-right", dx: 0.05, dy: 0.02, color: preColor });
  label("$D$", polar(0.5 * (rA + rB), 0.5 * (alphaDeg + betaDeg)), { anchor: "center", color: domColor });
});

// freccia Phi
const arcC = [3.75, -5.25];
const arcR = 7.0;
arcArrow(arcC[0], arcC[1], arcR, 101.2, 68.1, {
  stroke: mapColor,
  width: 0.95,
  headSize: 0.15
});
label("$Phi$", polar(arcR, 88, arcC), { anchor: "above", dy: 0.1, color: mapColor });
```)