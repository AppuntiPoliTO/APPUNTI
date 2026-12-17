// Figura js16 — Combinazione reggispinta sferico + radiale orientabile (cerniera pura)
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width * 0.65 / 9.0, 0.62cm)
  jsdraw(unit: u, ```js
// Pure hinge combination: Spherical roller thrust bearing + Spherical roller radial bearing sharing one oscillation center
const C_INK = "#111111";
const W_MAIN = 0.85;
const W_THIN = 0.48;
const W_HATCH = 0.40;
const W_AXIS = 0.52;

// Exact scanline polygon hatcher (zero bleed outside polygon!)
function hatchPoly(pts, spacing, angleDeg) {
  const radA = rad(angleDeg);
  const ca = Math.cos(radA), sa = Math.sin(radA);
  // Rotate polygon so hatch lines become horizontal (constant y')
  const rpts = pts.map(([x, y]) => [x * ca + y * sa, -x * sa + y * ca]);
  let minY = Infinity, maxY = -Infinity;
  for (const [, y] of rpts) {
    if (y < minY) minY = y;
    if (y > maxY) maxY = y;
  }
  const n = rpts.length;
  for (let y = minY + spacing * 0.5; y < maxY; y += spacing) {
    const xs = [];
    for (let i = 0; i < n; i++) {
      const [x1, y1] = rpts[i];
      const [x2, y2] = rpts[(i + 1) % n];
      if ((y1 <= y && y2 > y) || (y2 <= y && y1 > y)) {
        xs.push(x1 + ((y - y1) / (y2 - y1)) * (x2 - x1));
      }
    }
    xs.sort((a, b) => a - b);
    for (let k = 0; k + 1 < xs.length; k += 2) {
      const xA = xs[k], xB = xs[k + 1];
      if (xB - xA < 0.02) continue;
      // Rotate back
      const p1x = xA * ca - y * sa, p1y = xA * sa + y * ca;
      const p2x = xB * ca - y * sa, p2y = xB * sa + y * ca;
      line(p1x, p1y, p2x, p2y, { stroke: C_INK, width: W_HATCH });
    }
  }
}

function sectionPoly(pts, spacing, angleDeg, openTopBot) {
  polygon(pts, { fill: "#ffffff", stroke: openTopBot ? null : C_INK, width: W_MAIN });
  hatchPoly(pts, spacing, angleDeg);
  if (!openTopBot) {
    polygon(pts, { fill: null, stroke: C_INK, width: W_MAIN });
  }
}

function drawArrowHead(x1, y1, x2, y2) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const hl = 0.24, sp = rad(20);
  polygon([
    [x2, y2],
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { fill: C_INK, stroke: null });
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// Common center of oscillation O_c = (0.90, 0.0)
const ocX = 0.90, ocY = 0.0;

// 1. CENTRAL SHAFT (x = -2.62 .. 2.75, bore step r = 1.24, shaft end r = 2.18)
rect(-2.62, -1.24, 4.46, 2.48, { fill: "#ffffff", width: W_MAIN });
// Right shaft end with curved S-break and cross-hatched section
const pEnd = path({ fill: "#ffffff", stroke: C_INK, width: W_MAIN });
pEnd.moveTo(1.84, 2.18).lineTo(2.62, 2.18)
    .quadTo(3.04, 1.50, 2.66, 0.0)
    .quadTo(2.36, -1.30, 2.62, -2.18)
    .lineTo(1.84, -2.18).close();
// Cross-hatched lower break loop
const brkPts = [];
for (let i = 0; i <= 16; i++) {
  const t = i / 16;
  const ang = -Math.PI / 2 + t * Math.PI;
  brkPts.push([2.64 + 0.24 * Math.cos(ang), -1.09 + 1.09 * Math.sin(ang)]);
}
for (let i = 0; i <= 16; i++) {
  const t = i / 16;
  const ang = Math.PI / 2 + t * Math.PI;
  brkPts.push([2.64 + 0.24 * Math.cos(ang), -1.09 + 1.09 * Math.sin(ang)]);
}
sectionPoly(brkPts, 0.16, 45, false);
hatchPoly(brkPts, 0.16, -45);

// 2. STATIC HOUSINGS (hatched -45 deg, open outer cut borders)
for (const ys of [1, -1]) {
  // Left thrust housing block
  const lhPts = [
    [-4.40, ys * 3.06], [-3.68, ys * 3.06], [-3.68, ys * 4.06],
    [-2.58, ys * 4.06], [-2.58, ys * 4.82], [-4.40, ys * 4.82],
  ];
  sectionPoly(lhPts, 0.24, -45, true);
  polyline([
    [-4.40, ys * 3.06], [-3.68, ys * 3.06], [-3.68, ys * 4.06], [-2.58, ys * 4.06],
  ], { stroke: C_INK, width: W_MAIN });

  // Right radial housing block
  const rhPts = [
    [-0.64, ys * 4.18], [-0.42, ys * 4.18], [-0.42, ys * 3.84], [2.16, ys * 3.84],
    [2.16, ys * 4.16], [2.46, ys * 4.16], [2.46, ys * 4.72], [-0.64, ys * 4.72],
  ];
  sectionPoly(rhPts, 0.24, -45, true);
  polyline([
    [-0.64, ys * 4.18], [-0.42, ys * 4.18], [-0.42, ys * 3.84],
    [2.16, ys * 3.84], [2.16, ys * 4.16], [2.46, ys * 4.16],
  ], { stroke: C_INK, width: W_MAIN });
}

// 3. STEPPED ADAPTER SLEEVE BETWEEN THRUST AND RADIAL BEARING (hatched -45 deg, tighter)
for (const ys of [1, -1]) {
  const slPts = [
    [-2.78, ys * 1.24], [1.84, ys * 1.24], [1.84, ys * 1.72], [-0.04, ys * 1.72],
    [-0.04, ys * 2.24], [-0.46, ys * 2.24], [-0.88, ys * 2.66], [-1.32, ys * 2.66],
    [-1.32, ys * 1.72], [-2.78, ys * 1.72],
  ];
  sectionPoly(slPts, 0.20, -45, false);
}

// 4. LEFT: SPHERICAL ROLLER THRUST BEARING (hatched +45 deg)
// Left spherical housing washer (outer edge x=-3.68, concave raceway facing right)
for (const ys of [1, -1]) {
  // Housing washer (left of angled roller)
  const hwPts = [
    [-3.68, ys * 3.74], [-2.96, ys * 3.74], [-2.56, ys * 3.44],
    [-3.28, ys * 2.62], [-3.68, ys * 2.62],
  ];
  sectionPoly(hwPts, 0.16, 45, false);

  // Shaft washer (right of angled roller)
  const swPts = [
    [-2.80, ys * 1.72], [-1.32, ys * 1.72], [-1.32, ys * 3.54], [-2.22, ys * 3.54],
    [-2.30, ys * 3.44], [-1.84, ys * 2.94], [-2.74, ys * 2.06], [-2.80, ys * 2.06],
  ];
  sectionPoly(swPts, 0.16, 45, false);

  // Angled thrust roller (tilted ~45 deg!)
  const rcx = -2.56, rcy = ys * 2.82;
  const tilt = ys * 45, tr = rad(tilt);
  const ux = Math.cos(tr), uy = Math.sin(tr), nx = -Math.sin(tr), ny = Math.cos(tr);
  const L = 1.12, H = 0.62;
  const pt = (u, v) => [rcx + u * ux + v * nx, rcy + u * uy + v * ny];
  polygon([pt(-L/2, -H/2), pt(L/2, -H/2), pt(L/2, H/2), pt(-L/2, H/2)], {
    fill: "#ffffff", stroke: C_INK, width: W_MAIN,
  });
  // Roller axis dash-dot line
  const a1 = pt(-L * 0.72, 0), a2 = pt(L * 0.72, 0);
  line(a1[0], a1[1], a2[0], a2[1], { width: W_AXIS, dash: "dash-dotted" });
}
// Thin retaining ring / vertical housing edge at x = -3.68
line(-3.68, -3.74, -3.68, 3.74, { width: W_MAIN });
line(-3.56, -2.62, -3.56, 2.62, { width: W_THIN });
line(-3.32, -2.62, -3.32, 2.62, { width: W_THIN });
line(-2.78, -2.06, -2.78, 2.06, { width: W_MAIN });

// 5. RIGHT: DOUBLE-ROW SPHERICAL ROLLER RADIAL BEARING (x = -0.04 .. 1.84, y = 1.72 .. 3.84)
const rXm = 0.90;
for (const ys of [1, -1]) {
  // Outer ring with spherical concave raceway (centered at (0.90, 0), R = 3.55!)
  const orPts = [[-0.04, ys * 3.84], [1.84, ys * 3.84]];
  const steps = 12;
  for (let i = 0; i <= steps; i++) {
    const x = 1.84 - (1.88 * i) / steps;
    const dx = x - rXm;
    const y = Math.sqrt(3.38 * 3.38 - dx * dx);
    orPts.push([x, ys * y]);
  }
  sectionPoly(orPts, 0.16, -45, false);

  // Inner ring (hatched +45 deg)
  const irPts = [
    [-0.04, ys * 1.72], [1.84, ys * 1.72], [1.84, ys * 2.26], [1.66, ys * 2.26],
    [1.00, ys * 2.42], [1.00, ys * 2.58], [0.80, ys * 2.58], [0.80, ys * 2.42],
    [0.14, ys * 2.26], [-0.04, ys * 2.26],
  ];
  sectionPoly(irPts, 0.16, 45, false);

  // Twin barrel rollers
  for (const side of [-1, 1]) {
    const rcx = rXm + side * 0.44, rcy = ys * 2.86;
    const tilt = -side * ys * 12, tr = rad(tilt);
    const ux = Math.cos(tr), uy = Math.sin(tr), nx = -Math.sin(tr), ny = Math.cos(tr);
    const L = 0.68, H = 0.78, b = 0.06;
    const pt = (u, v) => [rcx + u * ux + v * nx, rcy + u * uy + v * ny];
    const p1 = pt(-L/2, -H/2), p2 = pt(L/2, -H/2), p3 = pt(L/2, H/2), p4 = pt(-L/2, H/2);
    const cb = pt(0, -H/2 - b), ct = pt(0, H/2 + b);
    const pr = path({ fill: "#ffffff", stroke: C_INK, width: W_MAIN });
    pr.moveTo(p1[0], p1[1]).quadTo(cb[0], cb[1], p2[0], p2[1])
      .lineTo(p3[0], p3[1]).quadTo(ct[0], ct[1], p4[0], p4[1]).close();
    const a1 = pt(-L * 0.78, 0), a2 = pt(L * 0.78, 0);
    line(a1[0], a1[1], a2[0], a2[1], { width: W_AXIS, dash: "dash-dotted" });
  }
}

// 6. MAIN CENTERLINE & CONCENTRIC SPHERICAL OSCILLATION ARCS FROM O_c = (0.90, 0.0)
line(-4.52, 0, 3.55, 0, { width: W_AXIS, dash: "dash-dotted" });
line(ocX, -0.72, ocX, 0.48, { width: W_AXIS, dash: "dash-dotted" });

// Arc 1 (Thrust spherical radius R1 = 4.94, centered at (0.90, 0))
const R1 = 4.94;
arc(ocX, ocY, R1, 152, 174, { stroke: C_INK, fill: null, width: 0.65 });
const a1 = rad(171.5);
const t1x = ocX + R1 * Math.cos(a1), t1y = ocY + R1 * Math.sin(a1);
line(ocX, ocY, t1x, t1y, { width: 0.65 });
drawArrowHead(ocX, ocY, t1x, t1y);

// Arc 2 (Radial spherical radius R2 = 3.54, centered at (0.90, 0))
const R2 = 3.54;
arc(ocX, ocY, R2, -124, -104, { stroke: C_INK, fill: null, width: 0.65 });
const a2 = rad(-119.5);
const t2x = ocX + R2 * Math.cos(a2), t2y = ocY + R2 * Math.sin(a2);
line(ocX, ocY, t2x, t2y, { width: 0.65 });
drawArrowHead(ocX, ocY, t2x, t2y);
  ```)
})
