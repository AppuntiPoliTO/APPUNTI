// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ink = "#1b4f9c";
const textCol = "#111827";

function qPt(p0, c, p1, t) {
  const u = 1 - t;
  return [
    u * u * p0[0] + 2 * u * t * c[0] + t * t * p1[0],
    u * u * p0[1] + 2 * u * t * c[1] + t * t * p1[1],
  ];
}

function qTan(p0, c, p1, t) {
  const u = 1 - t;
  return [
    2 * u * (c[0] - p0[0]) + 2 * t * (p1[0] - c[0]),
    2 * u * (c[1] - p0[1]) + 2 * t * (p1[1] - c[1]),
  ];
}

function cPt(p0, c1, c2, p1, t) {
  const u = 1 - t;
  return [
    u * u * u * p0[0] + 3 * u * u * t * c1[0] + 3 * u * t * t * c2[0] + t * t * t * p1[0],
    u * u * u * p0[1] + 3 * u * u * t * c1[1] + 3 * u * t * t * c2[1] + t * t * t * p1[1],
  ];
}

function cTan(p0, c1, c2, p1, t) {
  const u = 1 - t;
  return [
    3 * u * u * (c1[0] - p0[0]) + 6 * u * t * (c2[0] - c1[0]) + 3 * t * t * (p1[0] - c2[0]),
    3 * u * u * (c1[1] - p0[1]) + 6 * u * t * (c2[1] - c1[1]) + 3 * t * t * (p1[1] - c2[1]),
  ];
}

// intestazione
label("$gamma$ è regolare su $[a, c]$ e su $[c, b]$", [4.4, 4.45], { anchor: "center", size: 10, color: textCol });

// curva principale con punto angoloso in gamma(c)
const pA = [0.7, 2.25];
const c1 = [1.25, 2.95];
const pC = [2.1, 3.35];
const c2a = [2.45, 2.55];
const c2b = [3.35, 2.55];
const pB = [4.1, 2.95];

style({ stroke: ink, width: 1.0 });
bezier(pA[0], pA[1], c1[0], c1[1], pC[0], pC[1]);
bezier(pC[0], pC[1], c2a[0], c2a[1], c2b[0], c2b[1], pB[0], pB[1]);

const a1Pt = qPt(pA, c1, pC, 0.34);
const a1Dir = vnorm(qTan(pA, c1, pC, 0.34));
arrow(vsub(a1Pt, vmul(a1Dir, 0.01)), a1Pt, { stroke: ink, width: 0.9, headSize: 0.16, headAngle: 26 });

const a2Pt = cPt(pC, c2a, c2b, pB, 0.62);
const a2Dir = vnorm(cTan(pC, c2a, c2b, pB, 0.62));
arrow(vsub(a2Pt, vmul(a2Dir, 0.01)), a2Pt, { stroke: ink, width: 0.9, headSize: 0.16, headAngle: 26 });

circle(pA, 0.035, { fill: ink, stroke: null });
circle(pC, 0.035, { fill: ink, stroke: null });
circle(pB, 0.035, { fill: ink, stroke: null });

// etichette e richiami sulla curva principale
label("$gamma(a)$", pA, { anchor: "below", dy: -0.08, size: 9.5, color: textCol });
label("$gamma(b)$", pB, { anchor: "right", dx: 0.1, size: 9.5, color: textCol });

const pCArrowTail = [pC[0], pC[1] - 0.82];
arrow(pCArrowTail, [pC[0], pC[1] - 0.07], { stroke: ink, width: 0.7, headSize: 0.14 });
label("$gamma(c)$", pCArrowTail, { anchor: "below", dy: -0.08, size: 9.5, color: textCol });

const pNoDeriv = [pC[0] + 0.78, pC[1] + 0.38];
arrow(pNoDeriv, [pC[0] + 0.07, pC[1] + 0.04], { stroke: ink, width: 0.7, headSize: 0.14 });
label("non c'è $gamma'(t)$", pNoDeriv, { anchor: "right", dx: 0.08, size: 9.5, color: textCol });

label("$gamma$ non è", [6.4, 3.1], { anchor: "center", size: 9.5, color: textCol });
label("regolare", [6.4, 2.72], { anchor: "center", size: 9.5, color: textCol });

// decomposizione regolare a tratti
label("è regolare a tratti", [1.75, 0.95], { anchor: "center", size: 9.5, color: textCol });

const qA = [4.0, 0.55];
const qc1 = [4.55, 1.25];
const qC1 = [5.4, 1.65];

const qC2 = [6.4, 1.65];
const qc2a = [6.75, 0.85];
const qc2b = [7.65, 0.85];
const qB = [8.4, 1.25];

bezier(qA[0], qA[1], qc1[0], qc1[1], qC1[0], qC1[1], { stroke: ink, width: 1.0 });
bezier(qC2[0], qC2[1], qc2a[0], qc2a[1], qc2b[0], qc2b[1], qB[0], qB[1], { stroke: ink, width: 1.0 });

for (const pt of [qA, qC1, qC2, qB]) {
  circle(pt, 0.035, { fill: ink, stroke: null });
}

label("$gamma(a)$", qA, { anchor: "below", dy: -0.08, size: 9, color: textCol });
label("$gamma(c)$", qC1, { anchor: "below-right", dx: 0.05, dy: -0.06, size: 9, color: textCol });
label("$gamma(c)$", qC2, { anchor: "above-right", dx: 0.05, dy: 0.05, size: 9, color: textCol });
label("$gamma(b)$", qB, { anchor: "below", dy: -0.08, size: 9, color: textCol });
```)
