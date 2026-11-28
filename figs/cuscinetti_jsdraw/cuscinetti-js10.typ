// Figura js10 — Spostamento esterno con coppia di cuscinetti orientabili a rulli a botte
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 9.2, 0.88cm)
  jsdraw(unit: u, ```js
// Two double-row spherical roller bearings: left locating, right outer ring free to slide in housing
const C_HOUSING = "#a4adaf";
const C_CAVITY  = "#dfe4e8";
const C_BLUE    = "#6894c4";
const C_CAGE    = "#7e868d";
const C_SEAL    = "#88b860";
const C_RED     = "#e60000";
const C_GREEN   = "#5ce600";
const C_INK     = "#111111";

const GRAD_SHAFT = linearGradient(
  ["#7d858c", "#c6cdd3", "#f6f8fa", "#e4e8ec", "#a5adb4", "#818990", "#6f777e", "#8f979e"],
  { angle: -90 }
);
const GRAD_ROLLER = linearGradient(
  ["#98a2ac", "#f4f7fa", "#dce2e9", "#8ea1b8", "#57759a", "#2f507a"],
  { angle: -90 }
);

const W_MAIN = 0.72;
const W_THIN = 0.48;
const W_AXIS = 0.52;

function drawRoundedRect(x1, y1, x2, y2, r, opts) {
  const p = path(opts);
  p.moveTo(x1 + r, y1).lineTo(x2 - r, y1).quadTo(x2, y1, x2, y1 + r)
   .lineTo(x2, y2 - r).quadTo(x2, y2, x2 - r, y2).lineTo(x1 + r, y2)
   .quadTo(x1, y2, x1, y2 - r).lineTo(x1, y1 + r).quadTo(x1, y1, x1 + r, y1).close();
}

function drawStar(cx, cy, rOut, rIn) {
  const pts = [];
  for (let i = 0; i < 10; i++) {
    const ang = rad(90 + i * 36);
    const rr = (i % 2 === 0) ? rOut : rIn;
    pts.push([cx + rr * Math.cos(ang), cy + rr * Math.sin(ang)]);
  }
  polygon(pts, { fill: "#ffffff", stroke: C_RED, width: 0.85, join: "miter" });
}

function drawRedArrow(x1, y1, x2, y2) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const hl = 0.36, sp = rad(26);
  line(x1, y1, x2, y2, { stroke: C_RED, width: 2.8, cap: "round" });
  polyline([
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2, y2],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { stroke: C_RED, width: 2.8, cap: "round", join: "round" });
}

// 1. CAVITIES
polygon([
  [-4.34, -1.52], [-4.08, -1.82], [-2.26, -1.82],
  [-2.26,  1.82], [-4.08,  1.82], [-4.34,  1.52],
], { fill: C_CAVITY, stroke: null });

polygon([
  [1.04, -1.82], [2.98, -1.82], [2.98, 1.82], [1.04, 1.82],
], { fill: C_CAVITY, stroke: null });

// 2. SPLIT SHAFT
style({ stroke: C_INK, width: W_MAIN, join: "round" });

// Left threaded end
polygon([
  [-4.18, -0.76], [-4.10, -0.82], [-3.80, -0.82],
  [-3.80,  0.82], [-4.10,  0.82], [-4.18,  0.76],
], { fill: GRAD_SHAFT });
for (let ty = -0.76; ty <= 0.76; ty += 0.14) {
  line(-4.14, ty, -3.80, ty + 0.04, { stroke: "#555", width: 0.35 });
}
rect(-3.80, -0.82, 1.25, 1.64, { fill: GRAD_SHAFT });
rect(-2.55, -1.02, 1.72, 2.04, { fill: GRAD_SHAFT });
line(-0.83, -1.14, -0.83, 1.14, { width: W_MAIN });

// Right shaft
rect(-0.56, -1.02, 1.76, 2.04, { fill: GRAD_SHAFT });
line(-0.56, -1.14, -0.56, 1.14, { width: W_MAIN });
rect(1.20, -0.82, 1.25, 1.64, { fill: GRAD_SHAFT });
rect(2.45, -0.96, 0.10, 1.92, { fill: C_CAVITY, width: W_MAIN });
rect(2.55, -0.82, 1.00, 1.64, { fill: GRAD_SHAFT });
line(3.55, -0.92, 3.55, 0.92, { width: W_MAIN });

// 3. LEFT HOUSING & CLOSED COVER (locating)
polygon([
  [-4.60, -1.34], [-4.38, -1.68], [-4.38, -2.44], [-4.30, -2.52],
  [-4.08, -2.52], [-4.08, -1.82], [-3.80, -1.82], [-3.80, -1.58],
  [-4.18, -1.58], [-4.32, -1.36], [-4.32,  1.36], [-4.18,  1.58],
  [-3.80,  1.58], [-3.80,  1.82], [-4.08,  1.82], [-4.08,  2.52],
  [-4.30,  2.52], [-4.38,  2.44], [-4.38,  1.68], [-4.60,  1.34],
], { fill: C_HOUSING });
line(-4.08,  1.82, -4.08,  2.52, { width: W_MAIN });
line(-4.08, -1.82, -4.08, -2.52, { width: W_MAIN });

function drawLeftHousing(ySign) {
  const sy = (y) => ySign * y;
  const pts = [
    [-4.08, sy(1.82)], [-2.55, sy(1.82)], [-2.55, sy(1.92)], [-2.42, sy(1.92)],
    [-2.42, sy(1.82)], [-2.26, sy(1.82)], [-2.26, sy(2.88)], [-2.82, sy(2.88)],
    [-2.92, sy(2.64)], [-3.14, sy(2.56)], [-4.08, sy(2.52)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [-2.82, sy(2.88)], [-2.92, sy(2.64)], [-3.14, sy(2.56)], [-4.08, sy(2.52)],
    [-4.08, sy(1.82)], [-2.55, sy(1.82)], [-2.55, sy(1.92)], [-2.42, sy(1.92)],
    [-2.42, sy(1.82)], [-2.26, sy(1.82)], [-2.26, sy(2.88)],
  ], { stroke: C_INK, width: W_MAIN });
  rect(-2.55, Math.min(sy(1.02), sy(1.92)), 0.13, 0.90, { fill: C_CAVITY, width: W_MAIN });
  line(-2.26, sy(1.02), -2.26, sy(1.82), { width: W_MAIN });
  line(-2.55, sy(1.02), -2.26, sy(1.02), { width: W_MAIN });
  line(-4.52, sy(2.18), -3.62, sy(2.18), { width: W_AXIS });
}
drawLeftHousing( 1);
drawLeftHousing(-1);

// 4. RIGHT HOUSING & COVER (non-locating: smooth bore with axial clearances)
function drawRightHousing(ySign) {
  const sy = (y) => ySign * y;
  const pts = [
    [1.04, sy(2.88)], [1.56, sy(2.88)], [1.66, sy(2.64)], [1.90, sy(2.56)],
    [2.72, sy(2.52)], [2.72, sy(1.82)], [1.04, sy(1.82)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [1.04, sy(2.88)], [1.04, sy(1.82)], [2.72, sy(1.82)], [2.72, sy(2.52)],
    [1.90, sy(2.56)], [1.66, sy(2.64)], [1.56, sy(2.88)],
  ], { stroke: C_INK, width: W_MAIN });
  line(1.04, sy(1.02), 1.04, sy(1.82), { width: W_MAIN });

  // Right cover
  polygon([
    [2.72, sy(2.52)], [2.98, sy(2.52)], [3.04, sy(2.44)], [3.04, sy(1.52)],
    [3.22, sy(1.30)], [3.22, sy(0.92)], [3.08, sy(0.92)], [3.08, sy(1.18)],
    [2.80, sy(1.18)], [2.80, sy(1.52)], [2.72, sy(1.52)], [2.72, sy(1.82)],
  ], { fill: C_HOUSING, width: W_MAIN });
  polygon([
    [2.80, sy(0.82)], [3.08, sy(0.82)], [3.08, sy(1.18)], [2.98, sy(1.18)],
    [2.98, sy(0.94)], [2.80, sy(0.92)],
  ], { fill: C_SEAL, width: W_THIN });
  line(2.16, sy(2.18), 3.16, sy(2.18), { width: W_AXIS });
}
drawRightHousing( 1);
drawRightHousing(-1);

// 5. DOUBLE-ROW SPHERICAL ROLLER BEARINGS
function drawSpherical(x1, x2, rIn, rOut, ySign, withNut) {
  const sy = (y) => ySign * y;
  const xm = 0.5 * (x1 + x2);
  if (withNut) {
    polygon([
      [x1 - 0.34, sy(rIn)], [x1 - 0.06, sy(rIn)], [x1 - 0.06, sy(rIn + 0.28)],
      [x1 - 0.34, sy(rIn + 0.28)],
    ], { fill: C_BLUE, width: W_MAIN });
    line(x1 - 0.02, sy(rIn), x1 - 0.02, sy(rIn + 0.32), { width: 1.2 });
    line(x1 - 0.02, sy(rIn + 0.32), x1 - 0.16, sy(rIn + 0.42), { width: 1.2 });
  }
  const pOR = path({ fill: C_BLUE, stroke: C_INK, width: W_MAIN });
  pOR.moveTo(x1, sy(rOut)).lineTo(x2, sy(rOut)).lineTo(x2, sy(rOut - 0.34))
     .quadTo(xm, sy(rOut - 0.14), x1, sy(rOut - 0.34)).close();

  polygon([
    [x1, sy(rIn)], [x2, sy(rIn)], [x2, sy(rIn + 0.24)],
    [x2 - 0.10, sy(rIn + 0.24)], [xm + 0.06, sy(rIn + 0.40)],
    [xm + 0.06, sy(rIn + 0.52)], [xm - 0.06, sy(rIn + 0.52)],
    [xm - 0.06, sy(rIn + 0.40)], [x1 + 0.10, sy(rIn + 0.24)],
    [x1, sy(rIn + 0.24)],
  ], { fill: C_BLUE, width: W_MAIN });

  for (const side of [-1, 1]) {
    const cx = xm + side * 0.29;
    const cy = sy(0.5 * (rIn + rOut) + 0.03);
    const tilt = -side * ySign * 14;
    const tr = rad(tilt);
    const ux = Math.cos(tr), uy = Math.sin(tr);
    const nx = -Math.sin(tr), ny = Math.cos(tr);
    const L = 0.48, H = 0.32, b = 0.04;
    const pt = (u, v) => [cx + u * ux + v * nx, cy + u * uy + v * ny];
    const p1 = pt(-L/2, -H/2), p2 = pt(L/2, -H/2), p3 = pt(L/2, H/2), p4 = pt(-L/2, H/2);
    const cb = pt(0, -H/2 - b), ct = pt(0, H/2 + b);
    const pr = path({ fill: GRAD_ROLLER, stroke: C_INK, width: W_MAIN });
    pr.moveTo(p1[0], p1[1]).quadTo(cb[0], cb[1], p2[0], p2[1])
      .lineTo(p3[0], p3[1]).quadTo(ct[0], ct[1], p4[0], p4[1]).close();
  }
}

drawSpherical(-3.80, -2.55, 0.82, 1.82,  1, true);
drawSpherical(-3.80, -2.55, 0.82, 1.82, -1, true);
drawSpherical( 1.20,  2.45, 0.82, 1.82,  1, false);
drawSpherical( 1.20,  2.45, 0.82, 1.82, -1, false);

// 6. CENTERLINE
line(-4.68, 0, -0.70, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });
line(-0.62, 0,  3.70, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });

// 7. OVERLAY ANNOTATIONS & LABELS
drawRoundedRect(-3.98, 0.38, -2.35, 2.12, 0.28, {
  stroke: C_RED, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});
drawRoundedRect(1.00, 0.38, 2.74, 2.22, 0.28, {
  stroke: C_GREEN, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});
drawRedArrow(3.46, 2.34, 1.96, 1.78);
drawStar(3.82, 2.50, 0.40, 0.15);

label("*Cuscinetto per lato bloccato*", -2.65, -3.02, { anchor: "north", size: 8.5 });
label("*Cuscinetto per lato libero*", 2.15, -3.02, { anchor: "north", size: 8.5 });
  ```)
})
