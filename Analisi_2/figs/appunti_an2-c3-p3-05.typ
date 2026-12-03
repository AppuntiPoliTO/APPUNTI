// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const axisColor = "#222222";
const domColor = "#1a5296";
const domFill = "#1a529620";
const projColor = "#555555";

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
  label("$theta$", 0, 2.2, { anchor: "left", dx: -0.1 });
  label("$rho$", 2.75, 0, { anchor: "below", dy: -0.1 });

  line([rA, tAlpha], [rA, 0], { stroke: projColor, width: 0.55, dash: "dashed" });
  line([rB, tAlpha], [rB, 0], { stroke: projColor, width: 0.55, dash: "dashed" });
  line([rA, tAlpha], [0, tAlpha], { stroke: projColor, width: 0.55, dash: "dashed" });
  line([rA, tBeta], [0, tBeta], { stroke: projColor, width: 0.55, dash: "dashed" });

  rect(rA, tAlpha, rB - rA, tBeta - tAlpha, {
    stroke: domColor,
    fill: domFill,
    width: 0.9
  });

  label("$a$", rA, 0, { anchor: "below", dy: -0.1 });
  label("$b$", rB, 0, { anchor: "below", dy: -0.1 });
  label("$alpha$", 0, tAlpha, { anchor: "left", dx: -0.1 });
  label("$beta$", 0, tBeta, { anchor: "left", dx: -0.1 });
  label("$D'$", rA + 0.33, (tAlpha + tBeta) / 2, { anchor: "center" });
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
  label("$y$", 0, 2.6, { anchor: "left", dx: -0.1 });
  label("$x$", 2.9, 0, { anchor: "below", dy: -0.1 });

  const outerPts = linspace(alphaDeg, betaDeg, 40).map(deg => polar(rB, deg));
  const innerPts = linspace(betaDeg, alphaDeg, 40).map(deg => polar(r1 = rA, deg));
  polygon(outerPts.concat(innerPts), { fill: domFill, stroke: null });

  arc(0, 0, rA, 0, 104, { stroke: domColor, width: 0.65 });
  arc(0, 0, rB, 0, 104, { stroke: domColor, width: 0.65 });

  const rayAEnd = polar(2.8, alphaDeg);
  const rayBEnd = polar(2.75, betaDeg);
  line([0, 0], rayAEnd, { stroke: domColor, width: 0.65 });
  line([0, 0], rayBEnd, { stroke: domColor, width: 0.65 });

  // contorno evidenziato del settore D
  arc(0, 0, rA, alphaDeg, betaDeg, { stroke: domColor, width: 0.95 });
  arc(0, 0, rB, alphaDeg, betaDeg, { stroke: domColor, width: 0.95 });
  line(polar(rA, alphaDeg), polar(rB, alphaDeg), { stroke: domColor, width: 0.95 });
  line(polar(rA, betaDeg), polar(rB, betaDeg), { stroke: domColor, width: 0.95 });

  label("$a$", rA, 0, { anchor: "below", dy: -0.1 });
  label("$b$", rB, 0, { anchor: "below", dy: -0.1 });
  label("$theta = alpha$", rayAEnd, { anchor: "right", dx: 0.06 });
  label("$theta = beta$", rayBEnd, { anchor: "above-right", dx: 0.05, dy: 0.02 });
});

// freccia Phi
const arcC = [3.75, -5.25];
const arcR = 7.0;
arcArrow(arcC[0], arcC[1], arcR, 101.2, 68.1, {
  stroke: domColor,
  width: 0.85,
  headSize: 0.15
});
label("$Phi$", polar(arcR, 88, arcC), { anchor: "above", dy: 0.1 });
```)
