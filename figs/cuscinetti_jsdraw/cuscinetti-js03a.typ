// Figura js03a — Lubrificazione a grasso con iniettore superiore e camera di raccolta
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width * 0.78 / 6.0, 0.80cm)
  jsdraw(unit: u, ```js
// Grease lubrication section (upper half of lubrificazione.png): ISO hatched housing, ball bearing, black grease feed & sump
const C_INK = "#111111";
const W_MAIN = 0.78;
const W_THIN = 0.45;
const W_HATCH = 0.38;
const W_AXIS = 0.48;

function hatchPoly(pts, spacing, angleDeg) {
  const radA = rad(angleDeg);
  const ca = Math.cos(radA), sa = Math.sin(radA);
  const rpts = pts.map(([x, y]) => [x * ca + y * sa, -x * sa + y * ca]);
  let minY = Infinity, maxY = -Infinity;
  for (const [, y] of rpts) { if (y < minY) minY = y; if (y > maxY) maxY = y; }
  const n = rpts.length;
  for (let y = minY + spacing * 0.5; y < maxY; y += spacing) {
    const xs = [];
    for (let i = 0; i < n; i++) {
      const [x1, y1] = rpts[i], [x2, y2] = rpts[(i + 1) % n];
      if ((y1 <= y && y2 > y) || (y2 <= y && y1 > y)) {
        xs.push(x1 + ((y - y1) / (y2 - y1)) * (x2 - x1));
      }
    }
    xs.sort((a, b) => a - b);
    for (let k = 0; k + 1 < xs.length; k += 2) {
      if (xs[k + 1] - xs[k] < 0.02) continue;
      const p1x = xs[k] * ca - y * sa, p1y = xs[k] * sa + y * ca;
      const p2x = xs[k + 1] * ca - y * sa, p2y = xs[k + 1] * sa + y * ca;
      line(p1x, p1y, p2x, p2y, { stroke: C_INK, width: W_HATCH });
    }
  }
}

function sectionPoly(pts, spacing, angleDeg) {
  polygon(pts, { fill: "#ffffff", stroke: null });
  hatchPoly(pts, spacing, angleDeg);
  polygon(pts, { fill: null, stroke: C_INK, width: W_MAIN });
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// 1. HOUSING BODY (hatched -45 deg, right/top/bottom)
const housTop = [
  [-1.30, 3.20], [0.16, 3.20], [0.22, 3.28], [0.92, 3.28], [0.96, 2.94],
  [1.20, 2.94], [1.20, 2.52], [1.56, 2.02], [1.74, 2.02], [1.74, 1.50],
  [1.56, 1.50], [1.56, 1.82], [1.28, 1.82], [1.28, 1.50], [1.14, 1.50],
  [1.14, 2.18], [0.88, 2.26], [0.88, 2.56], [-1.30, 2.56],
];
sectionPoly(housTop, 0.22, -45);

const housBot = [
  [-1.30, -2.56], [0.88, -2.56], [0.88, -2.18], [1.14, -2.18], [1.14, -1.50],
  [1.28, -1.50], [1.28, -1.82], [1.56, -1.82], [1.56, -1.50], [1.74, -1.50],
  [1.74, -2.02], [1.56, -2.02], [1.20, -2.52], [1.20, -3.12], [-1.14, -3.12],
  [-1.30, -2.96],
];
sectionPoly(housBot, 0.22, -45);

// 2. LEFT CLOSED END COVER (hatched +45 deg)
const leftCover = [
  [-2.24, -2.52], [-1.58, -2.52], [-1.58, -2.96], [-1.30, -2.96],
  [-1.30, -2.56], [-0.94, -2.56], [-0.94, -2.36], [-2.06, -2.36],
  [-2.06,  1.86], [-1.96,  2.02], [-1.24,  2.22], [-1.24,  2.56],
  [-1.30,  2.56], [-1.30,  3.20], [-1.58,  3.20], [-1.58,  2.66],
  [-2.14,  2.06], [-2.24,  1.90],
];
sectionPoly(leftCover, 0.20, 45);

// Top-left cover bolt
rect(-1.84, 2.70, 0.26, 0.36, { fill: "#ffffff", width: W_MAIN });
rect(-1.58, 2.74, 1.00, 0.28, { fill: "#ffffff", width: W_MAIN });
for (let bx = -1.48; bx < -0.62; bx += 0.08) {
  line(bx, 2.74, bx + 0.04, 3.02, { width: 0.35 });
}
line(-1.98, 2.88, -0.44, 2.88, { width: W_AXIS, dash: "dash-dotted" });

// 3. SHAFT & LOCKNUT
// Right shaft with broken vertical right edge
const pSh = path({ fill: "#ffffff", stroke: C_INK, width: W_MAIN });
pSh.moveTo(0.26, 1.50).lineTo(2.02, 1.50)
   .quadTo(1.98, 0.90, 2.06, 0.30)
   .quadTo(2.00, -0.40, 2.04, -1.50)
   .lineTo(0.26, -1.50).close();

// Left stepped shaft bore + locknut seat
rect(-1.46, -1.24, 1.72, 2.48, { fill: "#ffffff", width: W_MAIN });
line(-1.36, -1.24, -1.36, 1.24, { width: W_THIN });
line(-0.80, -1.24, -0.80, 1.24, { width: W_THIN });
// Adapter sleeve + locknut (hatched +45 deg)
sectionPoly([[-1.46, 0.94], [-0.66, 0.94], [-0.58, 1.24], [-0.94, 1.24], [-0.94, 1.12], [-1.46, 1.12]], 0.14, 45);
sectionPoly([[-1.38, 1.24], [-0.94, 1.24], [-0.94, 1.62], [-1.38, 1.62]], 0.14, -45);
sectionPoly([[-1.38, -1.62], [-0.94, -1.62], [-0.94, -1.24], [-1.38, -1.24]], 0.14, -45);
// Lock washer tab
line(-0.92, 1.24, -1.06, 1.78, { width: 1.0 });
line(-0.92, -1.24, -1.06, -1.78, { width: 1.0 });

// 4. LABYRINTH SEAL RING & FELT SEAL ON RIGHT OF BEARING
for (const ys of [1, -1]) {
  // Right spacer/labyrinth ring (x = 0.28 .. 0.88, y = 1.50 .. 2.56)
  sectionPoly([
    [0.28, ys * 1.50], [0.88, ys * 1.50], [0.88, ys * 2.56],
    [0.28, ys * 2.56], [0.28, ys * 2.16], [0.50, ys * 2.16], [0.50, ys * 1.98],
    [0.28, ys * 1.98],
  ], 0.18, 45);
  // Felt seal (cross-hatched!) at x = 1.28 .. 1.56, y = 1.50 .. 1.82
  const felt = [[1.28, ys * 1.50], [1.56, ys * 1.50], [1.56, ys * 1.82], [1.28, ys * 1.82]];
  sectionPoly(felt, 0.10, 45);
  hatchPoly(felt, 0.10, -45);
}

// 5. DEEP GROOVE BALL BEARING (x = -0.94 .. 0.26, y = 1.24 .. 2.56)
for (const ys of [1, -1]) {
  // Outer ring (hatched +45 deg)
  sectionPoly([
    [-0.94, ys * 2.56], [0.26, ys * 2.56], [0.26, ys * 2.18],
    [-0.02, ys * 2.18], [-0.34, ys * 2.34], [-0.66, ys * 2.18], [-0.94, ys * 2.18],
  ], 0.16, 45);
  // Inner ring (hatched +45 deg)
  sectionPoly([
    [-0.94, ys * 1.24], [0.26, ys * 1.24], [0.26, ys * 1.62],
    [-0.02, ys * 1.62], [-0.34, ys * 1.46], [-0.66, ys * 1.62], [-0.94, ys * 1.62],
  ], 0.16, 45);
  // Retaining flinger plate on left of bearing
  rect(-0.98, Math.min(ys * 1.62, ys * 2.56), 0.06, 0.94, { fill: "#ffffff", width: W_THIN });
}

// 6. SOLID BLACK GREASE FEED CHANNEL & LOWER SUMP RESERVOIR!
// Top vertical grease injector bore + L-channel feeding bearing
polygon([
  [0.42, 3.28], [0.70, 3.28], [0.70, 2.94], [0.62, 2.82], [0.62, 2.56],
  [0.72, 2.56], [0.72, 2.44], [0.62, 2.44], [0.62, 1.92], [0.48, 1.92],
  [0.48, 2.06], [0.04, 2.06], [0.04, 2.14], [0.48, 2.14], [0.48, 2.44],
  [0.36, 2.44], [0.36, 2.56], [0.48, 2.56], [0.48, 2.82], [0.42, 2.94],
], { fill: C_INK, stroke: null });
// Grease filling right & left of top ball
polygon([
  [0.02, 1.62], [0.26, 1.62], [0.26, 2.18], [0.02, 2.18],
], { fill: C_INK, stroke: null });
polygon([
  [-0.94, 1.66], [-0.70, 1.66], [-0.70, 2.14], [-0.94, 2.14],
], { fill: C_INK, stroke: null });

// Bottom grease reservoir pool filling bottom-left cover cavity + lower bearing channels
polygon([
  [-2.24, -1.46], [-1.96, -1.52], [-1.52, -1.72], [-0.94, -1.72],
  [-0.94, -2.36], [-2.24, -2.36],
], { fill: C_INK, stroke: null });
polygon([
  [-0.94, -1.66], [-0.66, -1.66], [-0.66, -2.14], [-0.94, -2.14],
], { fill: C_INK, stroke: null });
polygon([
  [0.02, -1.66], [0.26, -1.66], [0.26, -2.14], [0.02, -2.14],
], { fill: C_INK, stroke: null });
polygon([
  [0.26, -2.02], [0.62, -2.02], [0.62, -2.56], [0.48, -2.56], [0.48, -2.16], [0.26, -2.16],
], { fill: C_INK, stroke: null });

// Draw crisp white balls ON TOP of grease so they stand out cleanly!
circle(-0.34,  1.90, 0.38, { fill: "#ffffff", stroke: C_INK, width: 1.0 });
circle(-0.34, -1.90, 0.38, { fill: "#ffffff", stroke: C_INK, width: 1.0 });

// 7. TOP GREASE INLET ARROW & MAIN CENTERLINE
line(0.56, 4.32, 0.56, 3.46, { stroke: C_INK, width: 1.0 });
polygon([[0.56, 3.42], [0.49, 3.70], [0.63, 3.70]], { fill: C_INK, stroke: null });
line(-2.46, 0, 2.24, 0, { width: W_AXIS, dash: "dash-dotted" });
  ```)
})
