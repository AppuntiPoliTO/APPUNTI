// Figura js08 — 4ª configurazione (orientabile a rulli a botte + CARB toroidale)
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 10.1, 0.88cm)
  jsdraw(unit: u, ```js
// 4a configurazione: Left Spherical Roller Bearing (self-aligning) + Right CARB Toroidal Roller Bearing
const C_HOUSING = "#a4adaf";
const C_CAVITY  = "#dfe4e8";
const C_BLUE    = "#6894c4";
const C_CAGE    = "#7e868d";
const C_SEAL    = "#1f6e24";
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
  p.moveTo(x1 + r, y1)
   .lineTo(x2 - r, y1)
   .quadTo(x2, y1, x2, y1 + r)
   .lineTo(x2, y2 - r)
   .quadTo(x2, y2, x2 - r, y2)
   .lineTo(x1 + r, y2)
   .quadTo(x1, y2, x1, y2 - r)
   .lineTo(x1, y1 + r)
   .quadTo(x1, y1, x1 + r, y1)
   .close();
}

function drawStar(cx, cy, rOut, rIn) {
  const pts = [];
  for (let i = 0; i < 10; i++) {
    const ang = rad(90 + i * 36);
    const rr = (i % 2 === 0) ? rOut : rIn;
    pts.push([cx + rr * Math.cos(ang), cy + rr * Math.sin(ang)]);
  }
  polygon(pts, { fill: "#ffffff", stroke: C_RED, width: 0.9, join: "miter" });
}

function drawRedArrow(x1, y1, x2, y2) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const hl = 0.34, sp = rad(26);
  line(x1, y1, x2, y2, { stroke: C_RED, width: 2.8, cap: "round" });
  polyline([
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2, y2],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { stroke: C_RED, width: 2.8, cap: "round", join: "round" });
}

// 1. CAVITIES
polygon([
  [-4.54, -1.56], [-4.22, -1.92], [-2.32, -1.92],
  [-2.32,  1.92], [-4.22,  1.92], [-4.54,  1.56],
], { fill: C_CAVITY, stroke: null });

polygon([
  [1.04, -1.92], [2.96, -1.92], [2.96, -1.56], [3.34, -1.36],
  [3.34,  1.36], [2.96,  1.56], [2.96,  1.92], [1.04,  1.92],
], { fill: C_CAVITY, stroke: null });

// 2. STEPPED SPLIT SHAFT
style({ stroke: C_INK, width: W_MAIN, join: "round" });

// Left threaded end
polygon([
  [-4.38, -0.80], [-4.30, -0.86], [-3.92, -0.86],
  [-3.92,  0.86], [-4.30,  0.86], [-4.38,  0.80],
], { fill: GRAD_SHAFT });
line(-4.30, -0.86, -4.30, 0.86, { width: W_THIN });

// Left bearing seat
rect(-3.92, -0.86, 1.30, 1.72, { fill: GRAD_SHAFT });
// Left central shaft
rect(-2.62, -1.06, 1.80, 2.12, { fill: GRAD_SHAFT });
line(-0.82, -1.20, -0.82, 1.20, { width: W_MAIN });

// Right central shaft
rect(-0.55, -1.06, 1.83, 2.12, { fill: GRAD_SHAFT });
line(-0.55, -1.20, -0.55, 1.20, { width: W_MAIN });
// Right bearing seat
rect(1.28, -0.86, 1.40, 1.72, { fill: GRAD_SHAFT });
// Snap ring / step on shaft
rect(2.68, -0.89, 0.10, 1.78, { fill: C_CAVITY, width: W_MAIN });
// Right shaft end
rect(2.78, -0.86, 1.07, 1.72, { fill: GRAD_SHAFT });
line(3.85, -1.00, 3.85, 1.00, { width: W_MAIN });

// 3. LEFT HOUSING & CLOSED COVER
polygon([
  [-4.78, -1.36], [-4.58, -1.72], [-4.58, -2.54], [-4.50, -2.62],
  [-4.22, -2.62], [-4.22, -1.92], [-4.02, -1.92], [-4.02, -1.68],
  [-4.34, -1.68], [-4.52, -1.46], [-4.52,  1.46], [-4.34,  1.68],
  [-4.02,  1.68], [-4.02,  1.92], [-4.22,  1.92], [-4.22,  2.62],
  [-4.50,  2.62], [-4.58,  2.54], [-4.58,  1.72], [-4.78,  1.36],
], { fill: C_HOUSING });
line(-4.22,  1.92, -4.22,  2.62, { width: W_MAIN });
line(-4.22, -1.92, -4.22, -2.62, { width: W_MAIN });

function drawLeftHousing(ySign) {
  const sy = (y) => ySign * y;
  const pts = [
    [-4.22, sy(1.92)], [-2.62, sy(1.92)], [-2.62, sy(2.02)], [-2.48, sy(2.02)],
    [-2.48, sy(1.92)], [-2.32, sy(1.92)], [-2.32, sy(3.04)], [-2.90, sy(3.04)],
    [-2.96, sy(2.76)], [-3.16, sy(2.68)], [-4.22, sy(2.62)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [-2.90, sy(3.04)], [-2.96, sy(2.76)], [-3.16, sy(2.68)], [-4.22, sy(2.62)],
    [-4.22, sy(1.92)], [-2.62, sy(1.92)], [-2.62, sy(2.02)], [-2.48, sy(2.02)],
    [-2.48, sy(1.92)], [-2.32, sy(1.92)], [-2.32, sy(3.04)],
  ], { stroke: C_INK, width: W_MAIN });
  rect(-2.62, Math.min(sy(1.06), sy(2.02)), 0.14, 0.96, { fill: C_CAVITY, width: W_MAIN });
  line(-2.32, sy(1.06), -2.32, sy(1.92), { width: W_MAIN });
  line(-2.62, sy(1.06), -2.32, sy(1.06), { width: W_MAIN });
  line(-4.72, sy(2.26), -3.50, sy(2.26), { width: W_AXIS });
}
drawLeftHousing( 1);
drawLeftHousing(-1);

// 4. RIGHT HOUSING & COVER WITH SHAFT SEAL
function drawRightHousing(ySign) {
  const sy = (y) => ySign * y;
  const pts = [
    [1.04, sy(3.04)], [1.74, sy(3.04)], [1.82, sy(2.76)], [2.04, sy(2.68)],
    [2.94, sy(2.62)], [2.94, sy(1.92)], [1.28, sy(1.92)], [1.28, sy(1.76)],
    [1.04, sy(1.76)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [1.04, sy(3.04)], [1.04, sy(1.76)], [1.28, sy(1.76)], [1.28, sy(1.92)],
    [2.94, sy(1.92)], [2.94, sy(2.62)], [2.04, sy(2.68)], [1.82, sy(2.76)],
    [1.74, sy(3.04)],
  ], { stroke: C_INK, width: W_MAIN });
  line(1.04, sy(1.06), 1.04, sy(1.76), { width: W_MAIN });

  // Right cover
  polygon([
    [2.94, sy(2.62)], [3.22, sy(2.62)], [3.28, sy(2.54)], [3.28, sy(1.66)],
    [3.50, sy(1.44)], [3.50, sy(0.98)], [3.34, sy(0.98)], [3.34, sy(1.28)],
    [3.04, sy(1.28)], [3.04, sy(1.52)], [2.94, sy(1.52)], [2.94, sy(1.92)],
  ], { fill: C_HOUSING, width: W_MAIN });
  // Green lip seal
  polygon([
    [3.02, sy(0.86)], [3.36, sy(0.86)], [3.36, sy(1.28)], [3.26, sy(1.28)],
    [3.26, sy(1.00)], [3.02, sy(0.96)],
  ], { fill: C_SEAL, width: W_THIN });
  circle(3.10, sy(1.02), 0.055, { fill: C_CAVITY, width: W_THIN });
  line(2.14, sy(2.26), 3.42, sy(2.26), { width: W_AXIS });
}
drawRightHousing( 1);
drawRightHousing(-1);

// 5. LEFT BEARING: DOUBLE-ROW SPHERICAL ROLLER BEARING (x = -3.92 .. -2.62)
const sphCx = -3.27;
function drawSphericalHalf(ySign) {
  const sy = (y) => ySign * y;
  // Locknut + lock washer at left
  polygon([
    [-4.28, sy(0.86)], [-3.96, sy(0.86)], [-3.96, sy(1.12)], [-4.28, sy(1.12)],
  ], { fill: C_BLUE, width: W_MAIN });
  line(-3.96, sy(1.06), -4.10, sy(1.22), { width: 1.1 });

  // Outer ring with spherical concave raceway
  const pOR = path({ fill: C_BLUE, stroke: C_INK, width: W_MAIN });
  pOR.moveTo(-3.92, sy(1.92))
     .lineTo(-2.62, sy(1.92))
     .lineTo(-2.62, sy(1.56))
     .quadTo(sphCx, sy(1.78), -3.92, sy(1.56))
     .close();

  // Inner ring with twin curved raceways + center guide ring
  polygon([
    [-3.92, sy(0.86)], [-2.62, sy(0.86)], [-2.62, sy(1.12)],
    [-2.74, sy(1.12)], [-3.22, sy(1.28)], [-3.22, sy(1.42)],
    [-3.32, sy(1.42)], [-3.32, sy(1.28)], [-3.80, sy(1.12)],
    [-3.92, sy(1.12)],
  ], { fill: C_BLUE, width: W_MAIN });

  // Two barrel rollers (left and right of sphCx)
  function drawBarrelRoller(side) {
    // side = -1 (left), +1 (right)
    const cx = sphCx + side * 0.31;
    const cy = sy(1.41);
    const tilt = -side * ySign * 14;
    const tr = rad(tilt);
    const ux = Math.cos(tr), uy = Math.sin(tr);
    const nx = -Math.sin(tr), ny = Math.cos(tr);
    const L = 0.50, H = 0.34, bulge = 0.045;
    const pt = (a, b) => [cx + a * ux + b * nx, cy + a * uy + b * ny];
    const p = path({ fill: GRAD_ROLLER, stroke: C_INK, width: W_MAIN });
    const p1 = pt(-L / 2, -H / 2), p2 = pt(L / 2, -H / 2);
    const p3 = pt(L / 2,  H / 2), p4 = pt(-L / 2,  H / 2);
    const cBot = pt(0, -H / 2 - bulge);
    const cTop = pt(0,  H / 2 + bulge);
    p.moveTo(p1[0], p1[1])
     .quadTo(cBot[0], cBot[1], p2[0], p2[1])
     .lineTo(p3[0], p3[1])
     .quadTo(cTop[0], cTop[1], p4[0], p4[1])
     .close();
  }
  drawBarrelRoller(-1);
  drawBarrelRoller( 1);
}
drawSphericalHalf( 1);
drawSphericalHalf(-1);

// 6. RIGHT BEARING: CARB TOROIDAL ROLLER BEARING (x = 1.28 .. 2.78)
function drawCARBHalf(ySign) {
  const sy = (y) => ySign * y;
  const x1 = 1.28, x2 = 2.78, xm = 2.03;
  // Cage tabs behind roller
  rect(x1 + 0.06, Math.min(sy(1.24), sy(1.54)), x2 - x1 - 0.12, 0.30, { fill: C_CAGE, width: W_THIN });
  // Outer ring (gently curved concave toroidal raceway, no ribs)
  const pOR = path({ fill: C_BLUE, stroke: C_INK, width: W_MAIN });
  pOR.moveTo(x1, sy(1.92))
     .lineTo(x2, sy(1.92))
     .lineTo(x2, sy(1.62))
     .quadTo(xm, sy(1.72), x1, sy(1.62))
     .close();
  // Inner ring (gently curved concave toroidal raceway, no ribs)
  const pIR = path({ fill: C_BLUE, stroke: C_INK, width: W_MAIN });
  pIR.moveTo(x1, sy(0.86))
     .lineTo(x2, sy(0.86))
     .lineTo(x2, sy(1.16))
     .quadTo(xm, sy(1.06), x1, sy(1.16))
     .close();
  // Long crowned toroidal roller
  const rx1 = x1 + 0.17, rx2 = x2 - 0.17;
  const pRl = path({ fill: GRAD_ROLLER, stroke: C_INK, width: W_MAIN });
  pRl.moveTo(rx1, sy(1.14))
     .quadTo(xm, sy(1.08), rx2, sy(1.14))
     .lineTo(rx2, sy(1.64))
     .quadTo(xm, sy(1.70), rx1, sy(1.64))
     .close();
}
drawCARBHalf( 1);
drawCARBHalf(-1);

// 7. MAIN CENTERLINE
line(-4.92, 0, -0.70, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });
line(-0.62, 0,  4.00, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });

// 8. OVERLAY ANNOTATIONS
drawRoundedRect(-4.56, 0.80, -2.34, 2.02, 0.24, {
  stroke: C_RED, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});
// Green dashed alignment arc across spherical bearing
arc(sphCx, 0.0, 1.50, 50, 130, {
  stroke: C_GREEN, fill: null, width: 2.0, dash: [8, 5], cap: "round",
});
drawRoundedRect(1.04, 0.56, 3.20, 2.08, 0.24, {
  stroke: C_GREEN, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});
drawRedArrow(4.20, 1.62, 2.88, 1.15);
drawStar(4.50, 1.74, 0.38, 0.145);
  ```)
})
