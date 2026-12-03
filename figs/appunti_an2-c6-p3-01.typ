// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const strokeCol = "#1d4ed8";
const fillCol = "#e8f1fb";
const labelCol = "#1e3a8a";

const buildSegments = (nodes) => {
  const n = nodes.length;
  return nodes.map((cur, i) => {
    const nxt = nodes[(i + 1) % n];
    const c1 = vadd(cur.p, polar(cur.outL, cur.ang));
    const c2 = vadd(nxt.p, polar(nxt.inL, nxt.ang + 180));
    return [cur.p, c1, c2, nxt.p];
  });
};

const addLoop = (p, segs) => {
  p.moveTo(segs[0][0][0], segs[0][0][1]);
  for (const [, c1, c2, p3] of segs) {
    p.curveTo(c1[0], c1[1], c2[0], c2[1], p3[0], p3[1]);
  }
  p.close();
};

const evalCubic = (seg, t) => {
  const [p0, c1, c2, p3] = seg;
  const u = 1 - t;
  const pt = vadd(
    vadd(vmul(p0, u * u * u), vmul(c1, 3 * u * u * t)),
    vadd(vmul(c2, 3 * u * t * t), vmul(p3, t * t * t))
  );
  const tan = vadd(
    vadd(vmul(vsub(c1, p0), 3 * u * u), vmul(vsub(c2, c1), 6 * u * t)),
    vmul(vsub(p3, c2), 3 * t * t)
  );
  return { pt, dir: vnorm(tan) };
};

const drawTangentArrow = (seg, t) => {
  const { pt, dir } = evalCubic(seg, t);
  arrow(vsub(pt, vmul(dir, 0.11)), vadd(pt, vmul(dir, 0.11)), {
    stroke: strokeCol,
    width: 1.0,
    headSize: 0.22,
    headAngle: 26,
  });
};

// Contorno esterno (antiorario) e due buchi interni (orario)
const outerSegs = buildSegments([
  { p: [2.6, 0.3], ang: 0, inL: 1.4, outL: 1.6 },
  { p: [6.15, 3.1], ang: 95, inL: 1.3, outL: 0.85 },
  { p: [4.6, 4.7], ang: 185, inL: 1.1, outL: 1.3 },
  { p: [1.5, 3.55], ang: 222, inL: 1.0, outL: 1.0 },
  { p: [0.4, 1.35], ang: 275, inL: 1.0, outL: 0.75 },
]);

const leftHoleSegs = buildSegments([
  { p: [2.15, 2.6], ang: 0, inL: 0.4, outL: 0.42 },
  { p: [2.85, 1.95], ang: -90, inL: 0.38, outL: 0.38 },
  { p: [2.1, 1.28], ang: 185, inL: 0.42, outL: 0.4 },
  { p: [1.45, 1.9], ang: 85, inL: 0.38, outL: 0.4 },
]);

const rightHoleSegs = buildSegments([
  { p: [4.45, 3.95], ang: -5, inL: 0.34, outL: 0.34 },
  { p: [4.8, 2.95], ang: -98, inL: 0.55, outL: 0.58 },
  { p: [4.1, 1.85], ang: 175, inL: 0.34, outL: 0.34 },
  { p: [3.7, 2.85], ang: 82, inL: 0.58, outL: 0.55 },
]);

// Regione di Jordan D
const region = path({
  fill: fillCol,
  stroke: strokeCol,
  width: 1.0,
  fillRule: "evenodd",
});
addLoop(region, outerSegs);
addLoop(region, leftHoleSegs);
addLoop(region, rightHoleSegs);

// Tratteggio interno dei buchi
for (const dy of [-0.24, 0, 0.24]) {
  const c = [2.15, 1.94 + dy];
  const d = polar(0.26, 16);
  line(vsub(c, d), vadd(c, d), { stroke: strokeCol, width: 0.5, opacity: 0.6 });
}
for (const dy of [-0.42, -0.14, 0.14, 0.42]) {
  const c = [4.25 + 0.12 * dy, 2.9 + dy];
  const d = polar(0.21, 16);
  line(vsub(c, d), vadd(c, d), { stroke: strokeCol, width: 0.5, opacity: 0.6 });
}

// Frecce di orientamento positivo
drawTangentArrow(outerSegs[0], 0.55);
drawTangentArrow(outerSegs[2], 0.5);
drawTangentArrow(leftHoleSegs[1], 1.0);
drawTangentArrow(rightHoleSegs[0], 1.0);

// Traiettoria guida tratteggiata e osservatore a destra
const q0 = [5.9, 1.45];
const q1 = [6.65, 2.45];
const q2 = [6.42, 3.62];
bezier(q0[0], q0[1], q1[0], q1[1], q2[0], q2[1], {
  stroke: strokeCol,
  width: 0.75,
  dash: "dashed",
});
const qDir = vnorm(vsub(q2, q1));
arrow(vsub(q2, vmul(qDir, 0.14)), q2, {
  stroke: strokeCol,
  width: 0.75,
  headSize: 0.18,
  headAngle: 25,
});

const hx = 7.15;
const hy = 3.25;
circle(hx, hy, 0.12, { stroke: strokeCol, width: 0.8 });
line([hx, hy - 0.12], [hx, hy - 0.65], { stroke: strokeCol, width: 0.8, cap: "round" });
polyline([[hx - 0.22, hy - 0.5], [hx, hy - 0.24], [hx + 0.22, hy - 0.5]], {
  stroke: strokeCol,
  width: 0.8,
  cap: "round",
  join: "round",
});
polyline([[hx - 0.18, hy - 1.12], [hx, hy - 0.65], [hx + 0.18, hy - 1.12]], {
  stroke: strokeCol,
  width: 0.8,
  cap: "round",
  join: "round",
});

// Etichette
label("$D$", [2.6, 3.45], { anchor: "center", color: labelCol });
label("$partial D$", [1.5, 3.55], {
  anchor: "above-left",
  dx: -0.08,
  dy: 0.08,
  color: labelCol,
});
```)
