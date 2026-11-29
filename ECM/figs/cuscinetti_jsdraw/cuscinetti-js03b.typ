// Figura js03b — Lubrificazione a bagno d'olio in supporto ritto con cuscinetto orientabile
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width * 0.85 / 7.2, 0.82cm)
  jsdraw(unit: u, ```js
// Oil bath lubrication section (lower half of lubrificazione.png): plummer block, spherical roller bearing, black oil bath
const C_INK = "#111111";
const W_MAIN = 0.76;
const W_THIN = 0.45;
const W_HATCH = 0.36;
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

// 1. UPPER HOUSING CAP (plummer block dome, hatched +45 deg)
const capPts = [
  [-2.20, 2.02], [-2.20, 2.66], [-2.00, 2.86], [-1.26, 2.94], [-0.98, 3.18],
  [ 0.90, 3.18], [ 1.18, 2.94], [ 1.92, 2.86], [ 2.12, 2.66], [ 2.12, 2.02],
  [ 1.96, 2.02], [ 1.96, 2.60], [ 1.80, 2.72], [ 1.04, 2.80], [ 0.76, 2.86],
  [-0.84, 2.86], [-1.12, 2.80], [-1.88, 2.72], [-2.04, 2.60], [-2.04, 2.02],
];
sectionPoly(capPts, 0.22, 45);

// 2. LOWER HOUSING BASE WITH OIL SUMP & FEET (hatched -45 deg)
const basePts = [
  [-2.20, -2.02], [-2.20, -2.86], [-2.04, -3.02], [-1.42, -3.02], [-1.18, -3.44],
  [-1.08, -3.44], [-1.04, -3.26], [ 0.94, -3.26], [ 1.00, -3.44], [ 1.24, -3.44],
  [ 1.24, -3.02], [ 1.96, -3.02], [ 2.12, -2.86], [ 2.12, -2.02], [ 1.92, -2.02],
  [ 1.92, -2.82], [ 1.24, -2.82], [ 1.24, -2.56], [ 0.96, -2.56], [ 0.96, -2.86],
  [ 0.74, -2.86], [ 0.74, -2.96], [-0.82, -2.96], [-0.82, -2.86], [-1.04, -2.86],
  [-1.04, -2.56], [-1.32, -2.56], [-1.32, -2.82], [-2.02, -2.82], [-2.02, -2.02],
];
sectionPoly(basePts, 0.22, -45);
// Base mounting feet bottom edge
line(-2.20, -2.86, -2.20, -3.44, { width: W_MAIN });
line(-2.20, -3.44,  2.12, -3.44, { width: W_MAIN });
line( 2.12, -2.86,  2.12, -3.44, { width: W_MAIN });
// Oil drain plug on bottom right
rect(2.12, -2.68, 0.14, 0.30, { fill: "#ffffff", width: W_MAIN });

// 3. CENTRAL HOLLOW-STYLE STEPPED SHAFT (white interior with broken left/right ends)
// Left broken shaft end
const pShL = path({ fill: "#ffffff", stroke: C_INK, width: W_MAIN });
pShL.moveTo(-3.46, 1.62).lineTo(-3.00, 1.62).lineTo(-3.00, -1.62).lineTo(-3.46, -1.62)
    .quadTo(-3.54, -0.80, -3.42, 0.0).quadTo(-3.52, 0.80, -3.46, 1.62).close();
// Main shaft body through housing
rect(-3.00, -1.84, 5.16, 3.68, { fill: "#ffffff", width: W_MAIN });
line(-2.28, -1.84, -2.28, 1.84, { width: W_THIN });
// Right broken shaft end
const pShR = path({ fill: "#ffffff", stroke: C_INK, width: W_MAIN });
pShR.moveTo(2.16, 1.98).lineTo(2.76, 1.98)
    .quadTo(2.84, 1.00, 2.72, 0.0).quadTo(2.86, -1.00, 2.70, -2.10)
    .lineTo(2.16, -2.10).close();

// 4. SLEEVES, SPACERS & LOCKNUT ON SHAFT (hatched -45 deg)
for (const ys of [1, -1]) {
  // Left spacer sleeve (x = -2.16 .. -0.80, y = 1.84 .. 2.02)
  sectionPoly([[-2.16, ys * 1.84], [-0.80, ys * 1.84], [-0.80, ys * 2.02], [-2.16, ys * 2.02]], 0.14, -45);
  // Right spacer sleeve (x = 0.72 .. 2.16, y = 1.84 .. 2.02)
  sectionPoly([[0.72, ys * 1.84], [2.16, ys * 1.84], [2.16, ys * 2.02], [0.72, ys * 2.02]], 0.14, -45);
  // Left locknut + lock washer (x = -2.86 .. -2.38, y = 1.84 .. 2.16)
  sectionPoly([[-2.86, ys * 1.84], [-2.42, ys * 1.84], [-2.42, ys * 2.16], [-2.86, ys * 2.16]], 0.14, 45);
  line(-2.38, ys * 1.84, -2.52, ys * 2.34, { width: 1.0 });
  // Labyrinth seals left (-2.20..-1.92) & right (1.84..2.12)
  rect(-2.22, Math.min(ys * 1.98, ys * 2.22), 0.30, 0.24, { fill: "#ffffff", width: W_THIN });
  rect( 1.86, Math.min(ys * 1.98, ys * 2.22), 0.30, 0.24, { fill: "#ffffff", width: W_THIN });
}

// 5. SOLID BLACK OIL BATH POOL (fills lower sump up to mid-height of bottom rollers!)
polygon([
  [-2.02, -2.42], [-1.32, -2.42], [-1.32, -2.36], [-1.04, -2.36], [-1.04, -2.44],
  [ 0.96, -2.44], [ 0.96, -2.36], [ 1.24, -2.36], [ 1.24, -2.42], [ 1.92, -2.42],
  [ 1.92, -2.82], [ 1.24, -2.82], [ 1.24, -2.56], [ 0.96, -2.56], [ 0.96, -2.72],
  [-1.04, -2.72], [-1.04, -2.56], [-1.32, -2.56], [-1.32, -2.82], [-2.02, -2.82],
], { fill: C_INK, stroke: null });

// 6. DOUBLE-ROW SPHERICAL ROLLER BEARING (x = -0.80 .. 0.72, y = 1.84 .. 2.86)
const bxM = -0.04;
for (const ys of [1, -1]) {
  // Outer ring with spherical concave raceway (hatched +45 deg)
  const orPts = [[-0.80, ys * 2.86], [0.72, ys * 2.86]];
  for (let i = 0; i <= 10; i++) {
    const x = 0.72 - 1.52 * (i / 10);
    const dx = x - bxM;
    const y = 2.68 - 0.14 * (dx / 0.76) * (dx / 0.76);
    orPts.push([x, ys * y]);
  }
  sectionPoly(orPts, 0.14, 45);

  // Inner ring (hatched -45 deg)
  const irPts = [
    [-0.80, ys * 1.84], [0.72, ys * 1.84], [0.72, ys * 2.12],
    [0.58, ys * 2.12], [0.06, ys * 2.26], [0.06, ys * 2.40],
    [-0.14, ys * 2.40], [-0.14, ys * 2.26], [-0.66, ys * 2.12],
    [-0.80, ys * 2.12],
  ];
  sectionPoly(irPts, 0.14, -45);

  // Oil filling bottom cavity under bottom rollers
  if (ys < 0) {
    polygon([[-0.66, -2.44], [0.58, -2.44], [0.58, -2.70], [-0.66, -2.70]], { fill: C_INK, stroke: null });
  }

  // Two white barrel rollers (drawn on top of oil bath so crisp!)
  for (const side of [-1, 1]) {
    const rcx = bxM + side * 0.34, rcy = ys * 2.42;
    const tilt = -side * ys * 12, tr = rad(tilt);
    const ux = Math.cos(tr), uy = Math.sin(tr), nx = -Math.sin(tr), ny = Math.cos(tr);
    const L = 0.56, H = 0.38, b = 0.035;
    const pt = (u, v) => [rcx + u * ux + v * nx, rcy + u * uy + v * ny];
    const p1 = pt(-L/2, -H/2), p2 = pt(L/2, -H/2), p3 = pt(L/2, H/2), p4 = pt(-L/2, H/2);
    const cb = pt(0, -H/2 - b), ct = pt(0, H/2 + b);
    const pr = path({ fill: "#ffffff", stroke: C_INK, width: 1.0 });
    pr.moveTo(p1[0], p1[1]).quadTo(cb[0], cb[1], p2[0], p2[1])
      .lineTo(p3[0], p3[1]).quadTo(ct[0], ct[1], p4[0], p4[1]).close();
  }
  // Central cage bar between rollers
  rect(bxM - 0.10, Math.min(ys * 2.34, ys * 2.50), 0.20, 0.16, { fill: "#ffffff", stroke: C_INK, width: W_THIN });
}

// 7. MAIN CENTERLINE
line(-3.64, 0, 2.98, 0, { width: W_AXIS, dash: "dash-dotted" });
  ```)
})
