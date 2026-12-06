// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s1Col = "#1d4ed8";
const s2Col = "#15803d";
const rimCol = "#b91c1c";

// bordo condiviso dSigma1 = dSigma2
const C = [2.60, 4.00];
const a = 2.10;
const b = 1.26;
const tilt = -33;
const uAx = polar(a, tilt);
const vAx = polar(b, tilt + 90);

function rimPt(deg) {
  const p = polar(1, deg);
  return vadd(C, vadd(vmul(uAx, p[0]), vmul(vAx, p[1])));
}

function rimTan(deg) {
  const dp = polar(1, deg + 90);
  return vnorm(vadd(vmul(uAx, dp[0]), vmul(vAx, dp[1])));
}

// geometria superficie Sigma2
const degA2 = 172;
const degB2 = 12;
const A2 = rimPt(degA2);
const B2 = rimPt(degB2);
const tA2 = vmul(rimTan(degA2), -1);
const tB2 = rimTan(degB2);
const Peak2 = [5.15, 9.15];
const tPeak2 = polar(1, -18);
const c2L1 = vadd(A2, vmul(tA2, 1.90));
const c2L2 = vsub(Peak2, vmul(tPeak2, 1.20));
const c2R1 = vadd(Peak2, vmul(tPeak2, 0.90));
const c2R2 = vadd(B2, vmul(tB2, 2.60));

const fill2 = path({ stroke: null, fill: "#dcfce7", fillOpacity: 0.72 });
fill2.moveTo(A2[0], A2[1]);
fill2.curveTo(c2L1[0], c2L1[1], c2L2[0], c2L2[1], Peak2[0], Peak2[1]);
fill2.curveTo(c2R1[0], c2R1[1], c2R2[0], c2R2[1], B2[0], B2[1]);
for (let d = degB2 + 3; d <= degA2; d += 3) {
  const p = rimPt(d);
  fill2.lineTo(p[0], p[1]);
}
fill2.close();

const stroke2 = path({ stroke: s2Col, width: 1.0, fill: null });
stroke2.moveTo(A2[0], A2[1]);
stroke2.curveTo(c2L1[0], c2L1[1], c2L2[0], c2L2[1], Peak2[0], Peak2[1]);
stroke2.curveTo(c2R1[0], c2R1[1], c2R2[0], c2R2[1], B2[0], B2[1]);

// geometria superficie Sigma1
const degA1 = 162;
const degB1 = 4;
const A1 = rimPt(degA1);
const B1 = rimPt(degB1);
const tA1 = vmul(rimTan(degA1), -1);
const tB1 = rimTan(degB1);
const Peak1 = [3.15, 6.40];
const tPeak1 = polar(1, -15);
const c1L1 = vadd(A1, vmul(tA1, 0.85));
const c1L2 = vsub(Peak1, vmul(tPeak1, 0.90));
const c1R1 = vadd(Peak1, vmul(tPeak1, 1.20));
const c1R2 = vadd(B1, vmul(tB1, 1.25));

const fill1 = path({ stroke: null, fill: "#dbeafe", fillOpacity: 0.88 });
fill1.moveTo(A1[0], A1[1]);
fill1.curveTo(c1L1[0], c1L1[1], c1L2[0], c1L2[1], Peak1[0], Peak1[1]);
fill1.curveTo(c1R1[0], c1R1[1], c1R2[0], c1R2[1], B1[0], B1[1]);
for (let d = degB1 + 3; d <= degA1; d += 3) {
  const p = rimPt(d);
  fill1.lineTo(p[0], p[1]);
}
fill1.close();

const stroke1 = path({ stroke: s1Col, width: 1.0, fill: null });
stroke1.moveTo(A1[0], A1[1]);
stroke1.curveTo(c1L1[0], c1L1[1], c1L2[0], c1L2[1], Peak1[0], Peak1[1]);
stroke1.curveTo(c1R1[0], c1R1[1], c1R2[0], c1R2[1], B1[0], B1[1]);

// contorno comune e freccia di orientazione
parametric((t) => rimPt(t), 0, 360, {
  closed: true,
  samples: 120,
  stroke: rimCol,
  width: 1.65,
});

const aPt = rimPt(48);
const aTan = rimTan(48);
arrow(vsub(aPt, vmul(aTan, 0.18)), vadd(aPt, vmul(aTan, 0.06)), {
  stroke: rimCol,
  width: 1.5,
  headSize: 0.22,
  headAngle: 28,
});

// richiami ed etichette
const l2End = [6.45, 8.35];
bezier(5.00, 8.05, 5.70, 8.02, l2End[0], l2End[1], { stroke: s2Col, width: 0.7 });
label("$Sigma_2$", l2End, { anchor: "right", dx: 0.12, color: s2Col });

const l1End = [6.25, 5.45];
bezier(4.15, 5.05, 5.20, 5.35, l1End[0], l1End[1], { stroke: s1Col, width: 0.7 });
label("$Sigma_1$", l1End, { anchor: "right", dx: 0.12, color: s1Col });

const dPt = rimPt(295);
const dEnd = [2.85, 1.75];
bezier(dPt[0], dPt[1], dPt[0] - 0.08, dPt[1] - 0.52, dEnd[0], dEnd[1], {
  stroke: rimCol,
  width: 0.7,
});
label("$partial Sigma_1 = partial Sigma_2$", dEnd, {
  anchor: "below",
  dy: -0.10,
  color: rimCol,
});
```)