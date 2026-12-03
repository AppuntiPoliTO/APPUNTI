// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Fluido nel canale
rect(0.6, 1.0, 5.8, 2.0, { fill: "#d0e1f9", stroke: null });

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

// Asse mediano tratteggio-punto
line(0.6, 2.0, 6.4, 2.0, { stroke: "#666666", width: 0.5, dash: "dash-dotted" });

// Bordi tratteggiati dei due strati limite fino a (4.2, 2.0)
bezier(0.6, 1.0, 1.2, 1.55, 2.5, 1.75, 4.2, 2.0, { stroke: "#666666", width: 0.5, dash: "dashed" });
bezier(0.6, 3.0, 1.2, 2.45, 2.5, 2.25, 4.2, 2.0, { stroke: "#666666", width: 0.5, dash: "dashed" });

// Profili di velocità
function profileBL(y, delta, uMax) {
  const dLow = y - 1.0;
  const dHigh = 3.0 - y;
  if (dLow < delta) return uMax * Math.sin(0.5 * Math.PI * (dLow / delta));
  if (dHigh < delta) return uMax * Math.sin(0.5 * Math.PI * (dHigh / delta));
  return uMax;
}

function profileParabolic(y, uMax) {
  const s = (y - 2.0) / 1.0;
  return uMax * (1 - s * s);
}

const ySamples = linspace(1.0, 3.0, 81);
const arrowYs = [1.3, 1.65, 2.0, 2.35, 2.7];

const configs = [
  { x: 1.2, uFn: y => profileBL(y, 0.35, 0.9) },
  { x: 2.8, uFn: y => profileBL(y, 0.65, 0.9) },
  { x: 4.8, uFn: y => profileParabolic(y, 1.05) }
];

for (const cfg of configs) {
  line(cfg.x, 1.0, cfg.x, 3.0, { stroke: "#666666", width: 0.5 });
  const pts = ySamples.map(y => [cfg.x + cfg.uFn(y), y]);
  polyline(pts, { stroke: "#8c3824", width: 0.9 });
  for (const y of arrowYs) {
    arrowLine(cfg.x, y, cfg.x + cfg.uFn(y), y, "#8c3824", 0.9);
  }
}

// Pareti solide e tratteggi
line(0.6, 3.0, 6.4, 3.0, { stroke: "#000000", width: 1 });
line(0.6, 1.0, 6.4, 1.0, { stroke: "#000000", width: 1 });

const hd = 0.16 * Math.cos(rad(45));
for (let x = 0.6; x <= 6.2 + 1e-6; x += 0.2) {
  line(x, 3.0, x + hd, 3.0 + hd, { stroke: "#000000", width: 0.5 });
}
for (let x = 0.75; x <= 6.4 + 1e-6; x += 0.2) {
  line(x, 1.0, x - hd, 1.0 - hd, { stroke: "#000000", width: 0.5 });
}

// Quota verticale h e freccia corta asse radiale r
doubleArrowLine(6.5, 1.0, 6.5, 3.0, "#000000", 0.5);
arrowLine(5.6, 0.72, 6.4, 0.72, "#000000", 0.8);

// Etichette
label("$h$", 6.7, 2.0, { anchor: "center", size: 9, color: "#000000" });
label("$r$", 6.2, 0.55, { anchor: "center", size: 9, color: "#000000" });
label("bobina", 3.5, 3.5, { anchor: "center", size: 9, color: "#000000" });
label("disco di carta", 3.5, 0.45, { anchor: "center", size: 9, color: "#000000" });
```)
