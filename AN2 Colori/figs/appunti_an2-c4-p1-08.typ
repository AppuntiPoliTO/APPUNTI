// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// assi di riferimento
arrow([0.20, 0.95], [3.55, 0.95], { width: 0.7, stroke: "#222", headSize: 0.14 });
arrow([1.15, 0.20], [1.15, 3.70], { width: 0.7, stroke: "#222", headSize: 0.14 });

// profilo chiuso a ferro di cavallo (C^1)
const nodes = [
  { p: [4.30, 5.60], dir: -5,   inL: 0.85, outL: 0.95 },
  { p: [6.70, 3.95], dir: -95,  inL: 1.00, outL: 1.05 },
  { p: [3.75, 1.85], dir: 180,  inL: 1.25, outL: 0.72 },
  { p: [2.38, 2.10], dir: 80,   inL: 0.24, outL: 0.28 },
  { p: [3.75, 2.75], dir: 32,   inL: 0.50, outL: 0.45 },
  { p: [4.58, 3.45], dir: 95,   inL: 0.40, outL: 0.38 },
  { p: [3.65, 3.95], dir: 175,  inL: 0.45, outL: 0.55 },
  { p: [2.52, 4.28], dir: 85,   inL: 0.30, outL: 0.50 }
];

const profilo = path({
  fill: "#dce9f5",
  fillOpacity: 0.65,
  stroke: "#1f4e79",
  width: 1.0,
  join: "round"
});
profilo.moveTo(nodes[0].p[0], nodes[0].p[1]);
for (const i of range(nodes.length)) {
  const a = nodes[i];
  const b = nodes[(i + 1) % nodes.length];
  const c1 = polar(a.outL, a.dir, a.p);
  const c2 = polar(b.inL, b.dir + 180, b.p);
  profilo.curveTo(c1[0], c1[1], c2[0], c2[1], b.p[0], b.p[1]);
}
profilo.close();
```)
