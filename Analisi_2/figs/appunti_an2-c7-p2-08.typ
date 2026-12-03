// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ink = "#164488";

const O = [3.10, 2.00];
const R = 2.50;
const ry = 0.85;

// ombreggiatura semisfera Sigma
const domeFill = path({
  stroke: null,
  fill: radialGradient(["#ffffff", "#d7e8fb"], { center: [0.35, 0.68], radius: 0.72 }),
  fillOpacity: 0.65,
});
domeFill.moveTo(O[0] + R, O[1]);
for (let d = 3; d <= 180; d += 3) {
  domeFill.lineTo(O[0] + R * Math.cos(rad(d)), O[1] + R * Math.sin(rad(d)));
}
for (let d = 183; d <= 360; d += 3) {
  domeFill.lineTo(O[0] + R * Math.cos(rad(d)), O[1] + ry * Math.sin(rad(d)));
}
domeFill.close();

// assi cartesiani 3D
line(O, [O[0], O[1] + R + 0.95], { stroke: ink, width: 0.75 });
line(O, [O[0] + R + 1.35, O[1]], { stroke: ink, width: 0.75 });
line(O, polar(3.45, 218, O), { stroke: ink, width: 0.75 });

// contorno della semisfera Sigma e bordo dSigma
arc(O[0], O[1], R, 0, 180, { stroke: ink, width: 1.0 });
ellipse(O[0], O[1], R, ry, { stroke: ink, width: 1.55 });

// frecce di orientazione su dSigma
function rimPt(deg) {
  return [O[0] + R * Math.cos(rad(deg)), O[1] + ry * Math.sin(rad(deg))];
}

function rimTan(deg) {
  return vnorm([-R * Math.sin(rad(deg)), ry * Math.cos(rad(deg))]);
}

const pF = rimPt(275);
const tF = rimTan(275);
arrow(vsub(pF, vmul(tF, 0.22)), vadd(pF, vmul(tF, 0.08)), {
  stroke: ink,
  width: 1.45,
  headSize: 0.24,
  headAngle: 28,
});

const pB = rimPt(45);
const tB = rimTan(45);
arrow(vsub(pB, vmul(tB, 0.22)), vadd(pB, vmul(tB, 0.08)), {
  stroke: ink,
  width: 1.45,
  headSize: 0.24,
  headAngle: 28,
});

// vettori normali n
const nLBase = [O[0] - 0.85, O[1] + 1.60];
const nLTip = polar(1.35, 100, nLBase);
arrow(nLBase, nLTip, { stroke: ink, width: 1.0, headSize: 0.18, headAngle: 25 });
label("$bar(n)$", mid(nLBase, nLTip, 0.75), { anchor: "left", dx: 0.14, color: ink });

const nRBase = [O[0] + 0.65, O[1] + 1.65];
const nRTip = polar(1.35, 48, nRBase);
arrow(nRBase, nRTip, { stroke: ink, width: 1.0, headSize: 0.18, headAngle: 25 });
label("$bar(n)$", nRTip, { anchor: "above-left", dx: -0.06, dy: 0.08, color: ink });

// quote unitarie sugli assi x e y
label("$1$", [O[0] + R + 0.25, O[1]], { anchor: "above-right", dx: 0.04, dy: 0.08, color: ink });

const sInt = 1 / Math.hypot(Math.cos(rad(218)) / R, Math.sin(rad(218)) / ry);
label("$1$", polar(sInt + 0.42, 218, O), {
  anchor: "below-right",
  dx: 0.12,
  dy: -0.04,
  color: ink,
});

// richiami ed etichette Sigma e dSigma
const sEnd = [6.35, 3.85];
bezier(4.55, 3.08, 5.45, 3.68, sEnd[0], sEnd[1], { stroke: ink, width: 0.65 });
label("$Sigma$", sEnd, { anchor: "right", dx: 0.10, color: ink });

const bPt = rimPt(315);
const bEnd = [6.15, 1.22];
bezier(bPt[0], bPt[1], 5.45, 1.16, bEnd[0], bEnd[1], { stroke: ink, width: 0.65 });
label("$partial Sigma$", bEnd, { anchor: "right", dx: 0.10, color: ink });
```)
