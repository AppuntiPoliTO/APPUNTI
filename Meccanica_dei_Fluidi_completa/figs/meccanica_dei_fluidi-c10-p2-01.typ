// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 0.16;

function arrowHead(x, y, ang, color) {
  const len = 0.11;
  const hw = 0.038;
  const ca = Math.cos(ang);
  const sa = Math.sin(ang);
  const bx = x - len * ca;
  const by = y - len * sa;
  polygon([
    [x, y],
    [bx - hw * sa, by + hw * ca],
    [bx + hw * sa, by - hw * ca],
  ], { fill: color, stroke: null });
}

function drawArrow(x1, y1, x2, y2, color, width) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const shrink = 0.08;
  line(x1, y1, x2 - shrink * Math.cos(ang), y2 - shrink * Math.sin(ang), {
    stroke: color,
    width,
  });
  arrowHead(x2, y2, ang, color);
}

function segArrow(p1, p2, t, color) {
  const x = lerp(p1[0], p2[0], t);
  const y = lerp(p1[1], p2[1], t);
  const ang = Math.atan2(p2[1] - p1[1], p2[0] - p1[0]);
  arrowHead(x, y, ang, color);
}

// tavolo da biliardo
rect(0.3, 0.3, 6.2, 4.0, {
  stroke: "#000000",
  width: 1,
  fill: "#e6e6e6",
  fillOpacity: 0.22,
});

// traiettorie
const pStart = [1.0, 2.3];
const pBounce = [1.6, 0.9];
const pHit = [3.4, 2.8];
const pTop = [4.1, 4.3];
const pEnd1 = [5.5, 2.9];

const pMiss = [3.57, 2.63];
const pRight = [6.5, 3.5];
const pEnd2 = [4.8, 1.8];

polyline([pStart, pBounce, pHit, pTop, pEnd1], {
  stroke: "#8c3824",
  width: 0.9,
  join: "round",
});

line(pStart[0], pStart[1], pBounce[0], pBounce[1], {
  stroke: "#1f4e8c",
  width: 0.9,
  dash: "dashed",
});

polyline([pBounce, pMiss, pRight, pEnd2], {
  stroke: "#1f4e8c",
  width: 0.9,
  join: "round",
});

// frecce direzionali dopo la biforcazione
segArrow(pHit, pTop, 0.55, "#8c3824");
segArrow(pTop, pEnd1, 0.68, "#8c3824");
segArrow(pMiss, pRight, 0.52, "#1f4e8c");
segArrow(pRight, pEnd2, 0.55, "#1f4e8c");

// palline neutre
const neutralBalls = [
  [2.3, 3.4],
  [4.6, 3.6],
  [5.5, 2.9],
  [4.8, 1.8],
  [5.7, 1.1],
  [3.1, 1.3],
  [2.2, 1.9],
  [4.0, 0.9],
];

for (const [bx, by] of neutralBalls) {
  circle(bx, by, R, { fill: "#e6e6e6", stroke: "#000000", width: 0.7 });
}

// pallina intermedia (viola)
circle(3.4, 2.8, R, { fill: "#d0e1f9", stroke: "#1f4e8c", width: 0.8 });

// pallina bianca di partenza
circle(1.0, 2.3, R, { fill: "#ffffff", stroke: "#000000", width: 0.9 });

// pallina verde: posizione originaria e spostata
circle(1.5, 0.9, R, {
  fill: null,
  stroke: "#666666",
  width: 0.5,
  dash: "dashed",
});
circle(1.68, 0.9, R, { fill: "#2e6b3e", stroke: "#000000", width: 0.7 });

// freccia di spinta iniziale (0.6 cm)
const vAng = Math.atan2(pBounce[1] - pStart[1], pBounce[0] - pStart[0]);
drawArrow(
  pStart[0],
  pStart[1],
  pStart[0] + 0.6 * Math.cos(vAng),
  pStart[1] + 0.6 * Math.sin(vAng),
  "#000000",
  0.9
);

// freccia di spostamento della pallina verde
drawArrow(1.5, 0.67, 1.68, 0.67, "#2e6b3e", 0.6);

// richiamo urto mancato
line(3.18, 3.68, 3.35, 2.98, { stroke: "#666666", width: 0.5 });

// etichette
label("$arrow(v)_0$", 1.2, 2.6, { anchor: "west", size: 9, color: "#000000" });
label("$Delta x_0$", 1.6, 0.55, { anchor: "north", size: 9, color: "#000000" });
label("urto mancato", 3.15, 3.72, { anchor: "south-east", size: 9, color: "#000000" });
```)
