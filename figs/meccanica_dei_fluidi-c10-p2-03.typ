// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
function arrowHead(x, y, ang, color) {
  const len = 0.12;
  const hw = 0.042;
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

function drawAxis(x1, y1, x2, y2) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const shrink = 0.09;
  line(x1, y1, x2 - shrink * Math.cos(ang), y2 - shrink * Math.sin(ang), {
    stroke: "#000000",
    width: 0.9,
  });
  arrowHead(x2, y2, ang, "#000000");
}

// origine e assi
const ox = 0.9, oy = 0.7;
const xMax = ox + 5.4;
const yMax = oy + 3.4;
const yAsym = 2.5;

// asintoto orizzontale
line(ox, yAsym, 6.2, yAsym, {
  stroke: "#666666",
  width: 0.5,
  dash: "dashed",
});

// assi cartesiani
drawAxis(ox, oy, xMax, oy);
drawAxis(ox, oy, ox, yMax);

// tre curve di convergenza statistica
const xs = linspace(1.1, 6.1, 200);

const curve1 = xs.map((x) => {
  const t = x - 1.1;
  return [x, yAsym + 1.10 * Math.exp(-0.78 * t) * Math.cos(3.4 * t)];
});

const curve2 = xs.map((x) => {
  const t = x - 1.1;
  return [x, yAsym - 1.40 * Math.exp(-0.82 * t) * Math.cos(2.7 * t)];
});

const curve3 = xs.map((x) => {
  const t = x - 1.1;
  return [
    x,
    yAsym + Math.exp(-0.85 * t) * (-0.50 * Math.cos(4.1 * t) - 0.55 * Math.sin(4.1 * t)),
  ];
});

polyline(curve1, { stroke: "#8c3824", width: 0.9, join: "round", cap: "round" });
polyline(curve2, { stroke: "#1f4e8c", width: 0.9, join: "round", cap: "round" });
polyline(curve3, { stroke: "#2e6b3e", width: 0.9, join: "round", cap: "round" });

// etichette
label("$T$", xMax - 0.08, oy - 0.16, { anchor: "north", size: 9, color: "#000000" });
label("$P(Delta V)$", ox - 0.14, yMax - 0.05, { anchor: "east", size: 9, color: "#000000" });
label("valore asintotico", 6.15, yAsym + 0.30, { anchor: "south-east", size: 9, color: "#000000" });
label("transitorio", 2.1, 1.02, { anchor: "center", size: 9, color: "#000000" });
```)
