// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Fluido sopra la lastra e a monte
rect(0, 1.0, 7.0, 3.0, { fill: "#d0e1f9", stroke: null });

function arrowHead(x, y, angleDeg, color) {
  const len = 0.13;
  const hw = 0.05;
  const a = rad(angleDeg);
  const ca = Math.cos(a), sa = Math.sin(a);
  const bx = x - len * ca, by = y - len * sa;
  const px = -sa * hw, py = ca * hw;
  polygon([
    [x, y],
    [bx + px, by + py],
    [bx - px, by - py]
  ], { fill: color, stroke: null });
}

function arrowLine(x1, y1, x2, y2, color, w) {
  const dx = x2 - x1, dy = y2 - y1;
  const L = Math.hypot(dx, dy);
  const angle = deg(Math.atan2(dy, dx));
  const trim = 0.09;
  line(x1, y1, x2 - (dx / L) * trim, y2 - (dy / L) * trim, { stroke: color, width: w });
  arrowHead(x2, y2, angle, color);
}

function doubleArrowLine(x1, y1, x2, y2, color, w) {
  const dx = x2 - x1, dy = y2 - y1;
  const L = Math.hypot(dx, dy);
  const angle = deg(Math.atan2(dy, dx));
  const trim = 0.09;
  const ux = dx / L, uy = dy / L;
  line(x1 + ux * trim, y1 + uy * trim, x2 - ux * trim, y2 - uy * trim, { stroke: color, width: w });
  arrowHead(x2, y2, angle, color);
  arrowHead(x1, y1, angle + 180, color);
}

// Profilo uniforme a monte (x = 0.4)
line(0.4, 1.0, 0.4, 3.6, { stroke: "#666666", width: 0.5 });
line(1.3, 1.0, 1.3, 3.6, { stroke: "#8c3824", width: 0.9 });
for (const y of [1.6, 2.4, 3.2]) {
  arrowLine(0.4, y, 1.3, y, "#8c3824", 0.9);
}

// Bordo dello strato limite delta(x)
function deltaY(x) {
  return 1.0 + 0.6 * Math.pow(x - 1.5, 0.78);
}
const deltaPts = linspace(1.5, 6.3, 60).map(x => [x, deltaY(x)]);
polyline(deltaPts, { stroke: "#666666", width: 0.5, dash: "dashed" });

// 3 profili di velocità nello strato limite
const profiles = [
  { x: 2.5, yDelta: 1.6, ys: [1.12, 1.50, 2.40, 3.30] },
  { x: 4.0, yDelta: 2.2, ys: [1.20, 1.75, 2.50, 3.30] },
  { x: 5.6, yDelta: 2.8, ys: [1.25, 1.90, 2.65, 3.35] }
];

function profileU(y, yDelta) {
  if (y >= yDelta) return 0.9;
  const eta = (y - 1.0) / (yDelta - 1.0);
  return 0.9 * Math.sin(0.5 * Math.PI * eta);
}

for (const p of profiles) {
  line(p.x, 1.0, p.x, 3.6, { stroke: "#666666", width: 0.5 });
  const curvePts = linspace(1.0, p.yDelta, 35).map(y => [p.x + profileU(y, p.yDelta), y]);
  curvePts.push([p.x + 0.9, 3.6]);
  polyline(curvePts, { stroke: "#8c3824", width: 0.9 });
  for (const y of p.ys) {
    arrowLine(p.x, y, p.x + profileU(y, p.yDelta), y, "#8c3824", 0.9);
  }
}

// Lastra piana e tratteggio inferiore
line(1.5, 1.0, 6.3, 1.0, { stroke: "#000000", width: 1 });
const hd = 0.16 * Math.cos(rad(45));
for (let x = 1.65; x <= 6.3 + 1e-6; x += 0.2) {
  line(x, 1.0, x - hd, 1.0 - hd, { stroke: "#000000", width: 0.5 });
}

// Assi x e y
arrowLine(6.3, 1.0, 6.7, 1.0, "#000000", 0.9);
arrowLine(1.5, 1.0, 1.5, 4.0, "#000000", 0.9);

// Quota L
line(1.5, 0.38, 1.5, 0.52, { stroke: "#000000", width: 0.5 });
line(6.3, 0.38, 6.3, 0.52, { stroke: "#000000", width: 0.5 });
doubleArrowLine(1.5, 0.45, 6.3, 0.45, "#000000", 0.5);

// Quota delta(x) a x = 6.3
doubleArrowLine(6.3, 1.0, 6.3, deltaY(6.3), "#000000", 0.5);

// Etichette
label("$U_infinity$", 0.4, 3.8, { anchor: "center", size: 9, color: "#000000" });
label("$x$", 6.7, 0.8, { anchor: "center", size: 9, color: "#000000" });
label("$y$", 1.3, 3.9, { anchor: "center", size: 9, color: "#000000" });
label("$L$", 3.9, 0.2, { anchor: "center", size: 9, color: "#000000" });
label("$delta(x)$", 4.8, 2.85, { anchor: "east", size: 9, color: "#000000" });
label("$u(x, y)$", 4.3, 3.7, { anchor: "south", size: 9, color: "#000000" });
```)
