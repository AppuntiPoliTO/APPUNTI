// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ink = "#1b4f9c";
const axisCol = "#374151";
const textCol = "#111827";

function qPt(p0, c, p1, t) {
  const u = 1 - t;
  return [
    u * u * p0[0] + 2 * u * t * c[0] + t * t * p1[0],
    u * u * p0[1] + 2 * u * t * c[1] + t * t * p1[1],
  ];
}

// parte superiore: curva parametrica in R^3 e sostegno
label("$gamma : [a, b] -> RR^3$", [2.05, 5.15], { anchor: "center", size: 10.5, color: textCol });

const orig = [4.85, 4.65];
style({ stroke: axisCol, width: 0.7 });
line(orig, [4.85, 6.05]);
line(orig, [6.45, 4.73]);
line(orig, [4.1, 4.05]);

style({ stroke: ink, width: 0.95, cap: "round" });
bezier(5.35, 5.45, 5.45, 5.65, 5.55, 5.75, 5.65, 5.75);
bezier(5.65, 5.75, 5.85, 5.75, 5.92, 5.45, 5.65, 5.45);
bezier(5.65, 5.45, 5.45, 5.45, 5.65, 5.95, 5.95, 5.9);
bezier(5.95, 5.9, 6.25, 5.85, 6.45, 5.61, 6.75, 5.65);
bezier(6.75, 5.65, 7.05, 5.69, 7.12, 6.12, 6.95, 6.12);
bezier(6.95, 6.12, 6.78, 6.12, 6.62, 5.75, 6.62, 5.35);
bezier(6.62, 5.35, 6.62, 5.0, 6.55, 4.78, 6.68, 4.6);

circle([5.35, 5.45], 0.045, { fill: ink, stroke: null });
circle([6.68, 4.6], 0.045, { fill: ink, stroke: null });
label("sostegno", [7.15, 5.42], { anchor: "right", dx: 0.06, size: 9.5, color: textCol });

// parte inferiore sinistra: partizione dell'intervallo [a, b]
const xA = [0.6, 1.15];
const xB = [3.7, 1.15];
const nSub = 14;
line(xA, xB, { stroke: ink, width: 0.85 });

for (const i of range(nSub + 1)) {
  const p = mid(xA, xB, i / nSub);
  line([p[0], p[1] - 0.07], [p[0], p[1] + 0.07], { stroke: ink, width: 0.65 });
}

label("$a$", xA, { anchor: "below", dy: -0.1, size: 9.5, color: textCol });
label("$b$", xB, { anchor: "below", dy: -0.1, size: 9.5, color: textCol });

const ptN = mid(xA, xB, 5 / nSub);
const ptN1 = mid(xA, xB, 6 / nSub);

const tNTail = [ptN[0] - 0.22, 0.48];
arrow(tNTail, [ptN[0] - 0.02, ptN[1] - 0.1], { stroke: ink, width: 0.7, headSize: 0.13 });
label("$t_n$", tNTail, { anchor: "below", dy: -0.08, size: 9.5, color: textCol });

const tN1Tail = [ptN1[0] + 0.25, 0.48];
arrow(tN1Tail, [ptN1[0] + 0.02, ptN1[1] - 0.1], { stroke: ink, width: 0.7, headSize: 0.13 });
label("$t_(n+1)$", tN1Tail, { anchor: "below", dy: -0.08, size: 9.5, color: textCol });

// freccia curva gamma verso l'arco
const mapStart = [2.4, 1.65];
const mapCtrl = [3.4, 2.2];
const mapEnd = [4.65, 2.38];
const mapPts = linspace(0, 1, 24).map((t) => qPt(mapStart, mapCtrl, mapEnd, t));
polyline(mapPts.slice(0, -1), { stroke: ink, width: 0.75 });
arrow(mapPts[mapPts.length - 2], mapPts[mapPts.length - 1], { stroke: ink, width: 0.75, headSize: 0.15 });
label("$gamma$", qPt(mapStart, mapCtrl, mapEnd, 0.5), { anchor: "above", dy: 0.1, size: 10, color: textCol });

// parte inferiore destra: arco a_n e vettore secante
const arcStart = [5.05, 1.55];
const arcCtrl = [6.05, 3.05];
const arcEnd = [8.25, 2.65];
bezier(arcStart[0], arcStart[1], arcCtrl[0], arcCtrl[1], arcEnd[0], arcEnd[1], { stroke: ink, width: 0.95 });

const pN = qPt(arcStart, arcCtrl, arcEnd, 0.2);
const pN1 = qPt(arcStart, arcCtrl, arcEnd, 0.8);

circle(pN, 0.045, { fill: ink, stroke: null });
circle(pN1, 0.045, { fill: ink, stroke: null });
arrow(pN, pN1, { stroke: ink, width: 1.3, headSize: 0.18, headAngle: 24 });

label("$gamma(t_n)$", pN, { anchor: "below-right", dx: 0.05, dy: -0.06, size: 9.5, color: textCol });
label("$gamma(t_(n+1))$", pN1, { anchor: "below-right", dx: 0.05, dy: -0.08, size: 9.5, color: textCol });

const arcMid = qPt(arcStart, arcCtrl, arcEnd, 0.45);
label("$a_n$", arcMid, { anchor: "above-left", dx: -0.05, dy: 0.12, size: 9.5, color: textCol });
line(vadd(arcMid, [0.05, 0.34]), vadd(arcMid, [0.3, 0.54]), { stroke: textCol, width: 0.5 });
label("arco", vadd(arcMid, [0.32, 0.56]), { anchor: "above-right", dx: 0.02, dy: 0, size: 8.5, color: textCol });

const chordMid = mid(pN, pN1);
label("$gamma(t_(n+1)) - gamma(t_n)$", [chordMid[0] + 0.1, 1.3], { anchor: "center", size: 9.5, color: textCol });
```)
