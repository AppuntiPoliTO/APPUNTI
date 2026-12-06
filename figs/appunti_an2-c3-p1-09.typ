// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// assi del piano xy
group(() => {
  translate(0.25, 0.45);
  axes(-0.2, 0.75, -0.2, 0.85, {
    xStep: false,
    yStep: false,
    xLabel: "$x$",
    yLabel: "$y$",
    headSize: 0.11,
    width: 0.65,
    stroke: "#475569",
  });
});

function solveCubicYAtX(p0, p1, p2, p3, targetX) {
  let lo = 0;
  let hi = 1;
  const inc = p3[0] > p0[0];
  for (let i = 0; i < 40; i++) {
    const t = 0.5 * (lo + hi);
    const u = 1 - t;
    const x = u * u * u * p0[0] + 3 * u * u * t * p1[0] + 3 * u * t * t * p2[0] + t * t * t * p3[0];
    if ((x < targetX) === inc) lo = t;
    else hi = t;
  }
  const t = 0.5 * (lo + hi);
  const u = 1 - t;
  return u * u * u * p0[1] + 3 * u * u * t * p1[1] + 3 * u * t * t * p2[1] + t * t * t * p3[1];
}

function drawVerticalCut(xLine, yMin, yMax, intervals) {
  line(xLine, yMin, xLine, yMax, { stroke: "#b91c1c", width: 0.7, dash: "dashed" });
  for (const [ya, yb] of intervals) {
    line(xLine, ya, xLine, yb, { stroke: "#b91c1c", width: 1.3 });
    circle(xLine, ya, 0.04, { fill: "#b91c1c", stroke: null });
    circle(xLine, yb, 0.04, { fill: "#b91c1c", stroke: null });
  }
}

// regione a mezzaluna con rientranza
const cy = 1.45;
const pR = [3.65, cy];
const pT = [2.40, cy + 1.10];
const pUT = [1.68, cy + 0.71];
const pBay = [2.42, cy];
const pLT = [1.68, cy - 0.71];
const pB = [2.40, cy - 1.10];

const cTU1 = [2.00, cy + 1.10];
const cTU2 = [1.68, cy + 0.93];
const cUB1 = [1.68, cy + 0.49];
const cUB2 = [2.42, cy + 0.30];

const crescent = path({ fill: "#dbeafe", stroke: "#1d4ed8", width: 0.9 });
crescent
  .moveTo(pR[0], pR[1])
  .curveTo(3.65, cy + 0.70, 3.05, cy + 1.10, pT[0], pT[1])
  .curveTo(cTU1[0], cTU1[1], cTU2[0], cTU2[1], pUT[0], pUT[1])
  .curveTo(cUB1[0], cUB1[1], cUB2[0], cUB2[1], pBay[0], pBay[1])
  .curveTo(2.42, cy - 0.30, 1.68, cy - 0.49, pLT[0], pLT[1])
  .curveTo(1.68, cy - 0.93, 2.00, cy - 1.10, pB[0], pB[1])
  .curveTo(3.05, cy - 1.10, 3.65, cy - 0.70, pR[0], pR[1])
  .close();

const xCutC = 1.88;
const yTopOuter = solveCubicYAtX(pT, cTU1, cTU2, pUT, xCutC);
const yTopInner = solveCubicYAtX(pUT, cUB1, cUB2, pBay, xCutC);
const yBotInner = 2 * cy - yTopInner;
const yBotOuter = 2 * cy - yTopOuter;

drawVerticalCut(xCutC, crescent.y0 - 0.22, crescent.y1 + 0.22, [
  [yBotOuter, yBotInner],
  [yTopInner, yTopOuter],
]);
label("NO", 2.16, cy, { anchor: "center", size: 8.5, color: "#b91c1c" });

// corona circolare forata
const cxA = 6.20;
const rOut = 1.15;
const rIn = 0.50;

const annulus = path({ fill: "#dbeafe", stroke: "#1d4ed8", width: 0.9, fillRule: "evenodd" });
annulus
  .moveTo(cxA + rOut, cy)
  .arc(cxA, cy, rOut, 0, 180)
  .arc(cxA, cy, rOut, 180, 360)
  .close()
  .moveTo(cxA + rIn, cy)
  .arc(cxA, cy, rIn, 0, 180)
  .arc(cxA, cy, rIn, 180, 360)
  .close();

const xCutA = cxA - 0.26;
const dxA = xCutA - cxA;
const dyOut = Math.sqrt(rOut * rOut - dxA * dxA);
const dyIn = Math.sqrt(rIn * rIn - dxA * dxA);

drawVerticalCut(xCutA, annulus.y0 - 0.22, annulus.y1 + 0.22, [
  [cy - dyOut, cy - dyIn],
  [cy + dyIn, cy + dyOut],
]);
label("NO", cxA + 0.12, cy, { anchor: "center", size: 8.5, color: "#b91c1c" });

// intestazione e frecce
const titleX = 0.5 * (crescent.center[0] + annulus.center[0]);
const titleY = Math.max(crescent.y1, annulus.y1) + 0.65;
label("Non è verticalmente convesso", titleX, titleY, {
  anchor: "center",
  size: 10,
  color: "#b91c1c",
});
arrow([titleX - 0.65, titleY - 0.18], [3.15, 2.48], {
  stroke: "#b91c1c",
  width: 0.75,
  headSize: 0.13,
});
arrow([titleX + 0.65, titleY - 0.18], [5.65, 2.56], {
  stroke: "#b91c1c",
  width: 0.75,
  headSize: 0.13,
});
```)
