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

// === PANNELLO SINISTRO: RUOTA AD ACQUA DI LORENZ ===
const cx = 2.7, cy = 2.3, R = 1.6;

// assi ausiliari del centro di massa
line(cx - 1.35, cy, cx + 1.35, cy, { stroke: "#666666", width: 0.5, dash: "dashed" });
line(cx, cy - 1.35, cx, cy + 1.35, { stroke: "#666666", width: 0.5, dash: "dashed" });

// cerchio della ruota
circle(cx, cy, R, { stroke: "#000000", width: 1, fill: null });

// rubinetto/fontana e getto verticale
const hB = 0.45, wTop = 0.36, wBot = 0.12;
const topBucketWaterY = (cy + R - hB / 2) + 0.78 * hB;

rect(cx - 0.045, topBucketWaterY, 0.09, 4.62 - topBucketWaterY, {
  fill: "#d0e1f9",
  stroke: null,
});
line(cx - 0.045, 4.62, cx - 0.045, topBucketWaterY, { stroke: "#1f4e8c", width: 0.6 });
line(cx + 0.045, 4.62, cx + 0.045, topBucketWaterY, { stroke: "#1f4e8c", width: 0.6 });

rect(cx - 0.45, 4.72, 0.35, 0.12, { fill: "#e6e6e6", stroke: "#000000", width: 0.8 });
rect(cx - 0.10, 4.62, 0.20, 0.24, { fill: "#e6e6e6", stroke: "#000000", width: 0.8 });

// otto imbuti trapezoidali ogni 45 gradi
const buckets = [
  { deg: 90, fill: 0.78, drops: 2 },
  { deg: 45, fill: 0.88, drops: 2 },
  { deg: 0, fill: 0.68, drops: 3 },
  { deg: 315, fill: 0.42, drops: 2 },
  { deg: 270, fill: 0.18, drops: 2 },
  { deg: 225, fill: 0.06, drops: 0 },
  { deg: 180, fill: 0.0, drops: 0 },
  { deg: 135, fill: 0.15, drops: 1 },
];

for (const b of buckets) {
  const bx = cx + R * Math.cos(rad(b.deg));
  const by = cy + R * Math.sin(rad(b.deg));
  const yTop = by + hB / 2;
  const yBot = by - hB / 2;
  const ht = wTop / 2;
  const hb = wBot / 2;
  const hole = 0.025;

  // sfondo bianco interno per staccare dal cerchio della ruota
  polygon([
    [bx - ht, yTop],
    [bx + ht, yTop],
    [bx + hb, yBot],
    [bx - hb, yBot],
  ], { fill: "#ffffff", stroke: null });

  // acqua nell'imbuto
  if (b.fill > 0) {
    const yW = yBot + b.fill * hB;
    const hw = lerp(hb, ht, b.fill);
    polygon([
      [bx - hb, yBot],
      [bx + hb, yBot],
      [bx + hw, yW],
      [bx - hw, yW],
    ], { fill: "#d0e1f9", stroke: null });
    line(bx - hw, yW, bx + hw, yW, { stroke: "#1f4e8c", width: 0.5 });
  }

  // contorno imbuto con foro inferiore
  polyline([
    [bx - ht, yTop],
    [bx - hb, yBot],
    [bx - hole, yBot],
  ], { stroke: "#000000", width: 0.8, join: "round" });
  polyline([
    [bx + ht, yTop],
    [bx + hb, yBot],
    [bx + hole, yBot],
  ], { stroke: "#000000", width: 0.8, join: "round" });

  // gocce verticali dai fori inferiori
  for (let d = 0; d < b.drops; d++) {
    const y1 = yBot - 0.06 - d * 0.13;
    const y2 = y1 - 0.07;
    line(bx, y1, bx, y2, { stroke: "#1f4e8c", width: 0.6, cap: "round" });
  }
}

// perno centrale
circle(cx, cy, 0.07, { fill: "#000000", stroke: null });

// freccia circolare velocità angolare omega
const rArc = 0.7;
arc(cx, cy, rArc, 195, 118, { stroke: "#8c3824", width: 0.9 });
const tipDeg = 115;
arrowHead(
  cx + rArc * Math.cos(rad(tipDeg)),
  cy + rArc * Math.sin(rad(tipDeg)),
  rad(tipDeg - 90),
  "#8c3824"
);

// centro di massa G
circle(3.1, 2.5, 0.065, { fill: "#8c3824", stroke: null });

// etichette pannello sinistro
label("$omega$", cx + 0.86 * Math.cos(rad(152)), cy + 0.86 * Math.sin(rad(152)), {
  anchor: "south-east",
  size: 9,
  color: "#000000",
});
label("$(x_G, y_G)$", 3.12, 2.56, { anchor: "south-west", size: 9, color: "#000000" });

// === PANNELLO DESTRO: ISTOGRAMMA DELLA VELOCITÀ ANGOLARE ===
const ox = 9.1, oy = 0.9;
const barW = 0.34;
const heights = [0.50, 1.35, 2.40, 2.60, 2.05, 1.45, 1.20, 1.45, 2.05, 2.60, 2.40, 1.35, 0.50];

for (let i = 0; i < heights.length; i++) {
  const k = i - 6;
  const xLeft = ox + (k - 0.5) * barW;
  rect(xLeft, oy, barW, heights[i], {
    fill: "#d0e1f9",
    stroke: "#1f4e8c",
    width: 0.7,
  });
}

// assi istogramma
drawAxis(6.5, oy, 11.7, oy);
drawAxis(ox, oy, ox, 4.4);

// etichette pannello destro
label("$omega$", 11.65, oy - 0.16, { anchor: "north", size: 9, color: "#000000" });
label("$0$", ox, oy - 0.16, { anchor: "north", size: 9, color: "#000000" });
label("$f(omega)$", ox - 0.15, 4.35, { anchor: "east", size: 9, color: "#000000" });
```)
