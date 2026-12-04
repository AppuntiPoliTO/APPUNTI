// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Fluido
rect(0, 0.5, 7, 3.5, { fill: "#d0e1f9", stroke: null });

// Punte di freccia uniformi
function arrowHead(x, y, angleDeg, color) {
  const len = 0.14;
  const hw = 0.055;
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
  const trim = 0.10;
  const ex = x2 - (dx / L) * trim;
  const ey = y2 - (dy / L) * trim;
  line(x1, y1, ex, ey, { stroke: color, width: w });
  arrowHead(x2, y2, angle, color);
}

function doubleArrowLine(x1, y1, x2, y2, color, w) {
  const dx = x2 - x1, dy = y2 - y1;
  const L = Math.hypot(dx, dy);
  const angle = deg(Math.atan2(dy, dx));
  const trim = 0.10;
  const ux = dx / L, uy = dy / L;
  line(x1 + ux * trim, y1 + uy * trim, x2 - ux * trim, y2 - uy * trim, { stroke: color, width: w });
  arrowHead(x2, y2, angle, color);
  arrowHead(x1, y1, angle + 180, color);
}

// Linee di corrente
const yc = 2.25;
const xc = 3.5;
const sigma = 1.2;
const streamlines = [
  { y0: 2.65, dy: 0.74 },
  { y0: 3.15, dy: 0.41 },
  { y0: 3.65, dy: 0.18 },
  { y0: 1.85, dy: -0.74 },
  { y0: 1.35, dy: -0.41 },
  { y0: 0.85, dy: -0.18 }
];

function streamY(s, x) {
  const t = (x - xc) / sigma;
  return s.y0 + s.dy * Math.exp(-t * t);
}

function streamAngle(s, x) {
  const t = (x - xc) / sigma;
  const dydx = s.dy * (-2 * t / sigma) * Math.exp(-t * t);
  return deg(Math.atan2(dydx, 1));
}

const xs = linspace(0.3, 6.7, 121);
for (const s of streamlines) {
  const pts = xs.map(x => [x, streamY(s, x)]);
  polyline(pts, { stroke: "#8c3824", width: 0.9 });
  arrowHead(1.6, streamY(s, 1.6), streamAngle(s, 1.6), "#8c3824");
  arrowHead(5.4, streamY(s, 5.4), streamAngle(s, 5.4), "#8c3824");
}

// Cilindro
circle(3.5, 2.25, 1.0, { fill: "#e6e6e6", stroke: "#000000", width: 1 });

// Asse di simmetria
line(0, 2.25, 7, 2.25, { stroke: "#666666", width: 0.5, dash: "dash-dotted" });

// Pareti e tratteggi
line(0, 0.5, 7, 0.5, { stroke: "#000000", width: 1 });
line(0, 4.0, 7, 4.0, { stroke: "#000000", width: 1 });

const hLen = 0.16;
const hd = hLen * Math.cos(rad(45));
for (let x = 0.2; x <= 7.0 + 1e-6; x += 0.2) {
  line(x, 0.5, x - hd, 0.5 - hd, { stroke: "#000000", width: 0.5 });
}
for (let x = 0.0; x <= 6.8 + 1e-6; x += 0.2) {
  line(x, 4.0, x + hd, 4.0 + hd, { stroke: "#000000", width: 0.5 });
}

// Quote W e D
doubleArrowLine(0.5, 0.5, 0.5, 4.0, "#000000", 0.5);
doubleArrowLine(3.5, 1.25, 3.5, 3.25, "#000000", 0.5);

// Vettori di velocità
for (const y of [1.35, 2.25, 3.15]) {
  arrowLine(0.2, y, 1.0, y, "#8c3824", 0.9);
}
for (const y of [0.88, 3.62]) {
  arrowLine(3.2, y, 4.3, y, "#8c3824", 0.9);
}

// Etichette
label("$U_infinity$", 0.6, 3.4, { anchor: "center", size: 9, color: "#000000" });
label("$D$", 3.8, 2.25, { anchor: "above", size: 9, color: "#000000" });
label("$W$", 0.7, 2.25, { anchor: "above", size: 9, color: "#000000" });
```)
