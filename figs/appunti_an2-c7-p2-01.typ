// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ink = "#164488";

// contorno esterno di Omega (curva chiusa C1)
const pts = [
  [5.00, 1.80],
  [4.10, 2.80],
  [2.10, 3.35],
  [0.60, 2.65],
  [0.10, 1.45],
  [0.60, 0.35],
  [2.10, 0.15],
  [3.90, 0.70],
];

const N = pts.length;
const segs = [];
for (let i = 0; i < N; i++) {
  const p0 = pts[(i - 1 + N) % N];
  const p1 = pts[i];
  const p2 = pts[(i + 1) % N];
  const p3 = pts[(i + 2) % N];
  segs.push({
    p1,
    c1: [p1[0] + (p2[0] - p0[0]) / 6, p1[1] + (p2[1] - p0[1]) / 6],
    c2: [p2[0] - (p3[0] - p1[0]) / 6, p2[1] - (p3[1] - p1[1]) / 6],
    p2,
  });
}

function evalBoundary(idx, t) {
  const { p1, c1, c2, p2 } = segs[idx];
  const u = 1 - t;
  const x = u * u * u * p1[0] + 3 * u * u * t * c1[0] + 3 * u * t * t * c2[0] + t * t * t * p2[0];
  const y = u * u * u * p1[1] + 3 * u * u * t * c1[1] + 3 * u * t * t * c2[1] + t * t * t * p2[1];
  const dx = 3 * u * u * (c1[0] - p1[0]) + 6 * u * t * (c2[0] - c1[0]) + 3 * t * t * (p2[0] - c2[0]);
  const dy = 3 * u * u * (c1[1] - p1[1]) + 6 * u * t * (c2[1] - c1[1]) + 3 * t * t * (p2[1] - c2[1]);
  return { pt: [x, y], n: vnorm([dy, -dx]) };
}

// foro tridimensionale interno
const qTop = [1.40, 2.35];
const qBot = [1.85, 0.95];
const l1 = [0.92, 1.92];
const l2 = [1.10, 0.95];
const r1 = [1.86, 2.06];
const r2 = [2.00, 1.38];

const eTop = [1.56, 2.49];
const cTop = [qTop[0] + 0.25 * (qTop[0] - l1[0]), qTop[1] + 0.25 * (qTop[1] - l1[1])];
const eBot = [2.10, 1.01];
const cBot = [qBot[0] + 0.25 * (qBot[0] - l2[0]), qBot[1] + 0.25 * (qBot[1] - l2[1])];

// riempimento del dominio Omega
const domainFill = path({
  stroke: null,
  fill: linearGradient(["#f3f8fe", "#dfecfa"], { angle: -45 }),
  fillRule: "evenodd",
});
domainFill.moveTo(segs[0].p1[0], segs[0].p1[1]);
for (const s of segs) {
  domainFill.curveTo(s.c1[0], s.c1[1], s.c2[0], s.c2[1], s.p2[0], s.p2[1]);
}
domainFill.close();
domainFill.moveTo(qTop[0], qTop[1]);
domainFill.curveTo(l1[0], l1[1], l2[0], l2[1], qBot[0], qBot[1]);
domainFill.curveTo(r2[0], r2[1], r1[0], r1[1], qTop[0], qTop[1]);
domainFill.close();

// contorno Sigma = dOmega
const outerContour = path({ stroke: ink, width: 1.0, fill: null });
outerContour.moveTo(segs[0].p1[0], segs[0].p1[1]);
for (const s of segs) {
  outerContour.curveTo(s.c1[0], s.c1[1], s.c2[0], s.c2[1], s.p2[0], s.p2[1]);
}
outerContour.close();

// pieghe del foro
const holeLeft = path({ stroke: ink, width: 1.0, cap: "round", fill: null });
holeLeft.moveTo(eTop[0], eTop[1]);
holeLeft.quadTo(cTop[0], cTop[1], qTop[0], qTop[1]);
holeLeft.curveTo(l1[0], l1[1], l2[0], l2[1], qBot[0], qBot[1]);
holeLeft.quadTo(cBot[0], cBot[1], eBot[0], eBot[1]);

const holeRight = path({ stroke: ink, width: 1.0, cap: "round", fill: null });
holeRight.moveTo(qTop[0], qTop[1]);
holeRight.curveTo(r1[0], r1[1], r2[0], r2[1], qBot[0], qBot[1]);

// vettori normali uscenti
const normals = [
  { seg: 3, t: 0.65, anchor: "above", dx: 0, dy: 0.08, pos: 0.72 },
  { seg: 1, t: 0.75, anchor: "right", dx: 0.10, dy: 0, pos: 0.75 },
  { seg: 0, t: 0.70, anchor: "right", dx: 0.12, dy: -0.02, pos: 0.80 },
  { seg: 5, t: 0.50, anchor: "right", dx: 0.12, dy: 0, pos: 0.75 },
];

const normalLen = 0.85;
for (const item of normals) {
  const { pt, n } = evalBoundary(item.seg, item.t);
  const tip = vadd(pt, vmul(n, normalLen));
  arrow(pt, tip, { stroke: ink, width: 0.85, headSize: 0.16, headAngle: 24 });
  label("$bar(n)$", mid(pt, tip, item.pos), {
    anchor: item.anchor,
    dx: item.dx,
    dy: item.dy,
    color: ink,
  });
}

// etichetta dominio Omega
label("$Omega$", [3.05, 1.85], { color: ink });

// richiamo ed etichetta bordo Sigma = dOmega
const { pt: sPt } = evalBoundary(7, 0.45);
const sEnd = [5.22, 0.96];
bezier(sPt[0], sPt[1], sPt[0] + 0.35, sPt[1] - 0.16, sEnd[0], sEnd[1], {
  stroke: ink,
  width: 0.65,
});
label("$Sigma = partial Omega$", sEnd, { anchor: "right", dx: 0.10, color: ink });
```)
