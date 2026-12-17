// Figura js09 — Spostamento esterno con cuscinetti radiali a sfere
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 9.4, 0.88cm)
  jsdraw(unit: u, ```js
// Esterno 1: Deep Groove Ball Bearings (left locating, right outer ring free to slide in housing)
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
const GRAD_BALL = radialGradient(
  ["#ffffff", "#e8f0f8", "#8eb2d8", "#4e7db3", "#264875"],
  { center: [0.38, 0.64], radius: 0.62 }
);

const W_MAIN = 0.72;
const W_THIN = 0.48;
const W_AXIS = 0.52;

function chamferRectPoly(x1, x2, y1, y2, c) {
  return [
    [x1 + c, y1], [x2 - c, y1], [x2, y1 + c], [x2, y2 - c],
    [x2 - c, y2], [x1 + c, y2], [x1, y2 - c], [x1, y1 + c],
  ];
}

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
  const hl = 0.38, sp = rad(26);
  line(x1, y1, x2, y2, { stroke: C_RED, width: 2.8, cap: "round" });
  polyline([
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2, y2],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { stroke: C_RED, width: 2.8, cap: "round", join: "round" });
}

// 1. CAVITIES
polygon([
  [-4.16, -1.66], [-3.94, -1.96], [-2.32, -1.96],
  [-2.32,  1.96], [-3.94,  1.96], [-4.16,  1.66],
], { fill: C_CAVITY, stroke: null });

polygon([
  [1.18, -1.96], [2.88, -1.96], [2.88, -1.48], [2.88, 1.48], [2.88, 1.96], [1.18, 1.96],
], { fill: C_CAVITY, stroke: null });

// 2. SPLIT SHAFT
style({ stroke: C_INK, width: W_MAIN, join: "round" });

// Left threaded shaft end
polygon([
  [-3.96, -0.82], [-3.88, -0.88], [-3.52, -0.88],
  [-3.52,  0.88], [-3.88,  0.88], [-3.96,  0.82],
], { fill: GRAD_SHAFT });
for (let ty = -0.84; ty <= 0.84; ty += 0.14) {
  line(-3.92, ty, -3.52, ty + 0.04, { stroke: "#555", width: 0.35 });
}
rect(-3.52, -0.88, 0.90, 1.76, { fill: GRAD_SHAFT });
rect(-2.62, -1.14, 1.82, 2.28, { fill: GRAD_SHAFT });
line(-0.80, -1.26, -0.80, 1.26, { width: W_MAIN });

// Right shaft half
rect(-0.48, -1.14, 1.84, 2.28, { fill: GRAD_SHAFT });
line(-0.48, -1.26, -0.48, 1.26, { width: W_MAIN });
rect(1.36, -0.88, 0.90, 1.76, { fill: GRAD_SHAFT });
// Snap ring on right shaft locking inner ring
rect(2.26, -1.04, 0.11, 2.08, { fill: C_CAVITY, width: W_MAIN });
// Right shaft end
rect(2.37, -0.88, 1.07, 1.76, { fill: GRAD_SHAFT });
line(3.44, -0.96, 3.44, 0.96, { width: W_MAIN });

// 3. LEFT HOUSING & CLOSED COVER (locating)
polygon([
  [-4.42, -1.46], [-4.20, -1.80], [-4.20, -2.64], [-4.12, -2.72],
  [-3.94, -2.72], [-3.94, -1.96], [-3.64, -1.96], [-3.64, -1.68],
  [-4.02, -1.68], [-4.16, -1.46], [-4.16,  1.46], [-4.02,  1.68],
  [-3.64,  1.68], [-3.64,  1.96], [-3.94,  1.96], [-3.94,  2.72],
  [-4.12,  2.72], [-4.20,  2.64], [-4.20,  1.80], [-4.42,  1.46],
], { fill: C_HOUSING });
line(-3.94,  1.96, -3.94,  2.72, { width: W_MAIN });
line(-3.94, -1.96, -3.94, -2.72, { width: W_MAIN });

function drawLeftHousing(ySign) {
  const sy = (y) => ySign * y;
  const pts = [
    [-3.94, sy(1.96)], [-2.62, sy(1.96)], [-2.62, sy(2.06)], [-2.50, sy(2.06)],
    [-2.50, sy(1.96)], [-2.32, sy(1.96)], [-2.32, sy(3.16)], [-2.90, sy(3.16)],
    [-3.00, sy(2.88)], [-3.22, sy(2.78)], [-3.94, sy(2.72)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [-2.90, sy(3.16)], [-3.00, sy(2.88)], [-3.22, sy(2.78)], [-3.94, sy(2.72)],
    [-3.94, sy(1.96)], [-2.62, sy(1.96)], [-2.62, sy(2.06)], [-2.50, sy(2.06)],
    [-2.50, sy(1.96)], [-2.32, sy(1.96)], [-2.32, sy(3.16)],
  ], { stroke: C_INK, width: W_MAIN });
  rect(-2.62, Math.min(sy(1.14), sy(2.06)), 0.12, 0.92, { fill: C_CAVITY, width: W_MAIN });
  line(-2.32, sy(1.14), -2.32, sy(1.96), { width: W_MAIN });
  line(-2.62, sy(1.14), -2.32, sy(1.14), { width: W_MAIN });
  line(-4.38, sy(2.38), -3.45, sy(2.38), { width: W_AXIS });
}
drawLeftHousing( 1);
drawLeftHousing(-1);

// 4. RIGHT HOUSING & COVER (non-locating: smooth bore allowing axial sliding of outer ring!)
function drawRightHousing(ySign) {
  const sy = (y) => ySign * y;
  const pts = [
    [1.18, sy(3.16)], [1.62, sy(3.16)], [1.74, sy(2.88)], [1.96, sy(2.78)],
    [2.54, sy(2.72)], [2.54, sy(1.96)], [1.18, sy(1.96)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [1.18, sy(3.16)], [1.18, sy(1.96)], [2.54, sy(1.96)], [2.54, sy(2.72)],
    [1.96, sy(2.78)], [1.74, sy(2.88)], [1.62, sy(3.16)],
  ], { stroke: C_INK, width: W_MAIN });
  // Small axial clearance walls left of right bearing (open gap around outer ring!)
  line(1.18, sy(1.14), 1.18, sy(1.96), { width: W_MAIN });

  // Right cover with generous axial gap from outer ring at x = 2.26..2.54
  polygon([
    [2.54, sy(2.72)], [2.82, sy(2.72)], [2.88, sy(2.64)], [2.88, sy(1.66)],
    [3.08, sy(1.44)], [3.08, sy(0.98)], [2.94, sy(0.98)], [2.94, sy(1.28)],
    [2.64, sy(1.28)], [2.64, sy(1.62)], [2.54, sy(1.62)], [2.54, sy(1.96)],
  ], { fill: C_HOUSING, width: W_MAIN });
  // Seal
  polygon([
    [2.64, sy(0.88)], [2.94, sy(0.88)], [2.94, sy(1.28)], [2.84, sy(1.28)],
    [2.84, sy(1.02)], [2.64, sy(0.98)],
  ], { fill: C_SEAL, width: W_THIN });
  line(2.00, sy(2.38), 3.04, sy(2.38), { width: W_AXIS });
}
drawRightHousing( 1);
drawRightHousing(-1);

// 5. BALL BEARINGS (left & right)
function drawBallBearing(x1, x2, rIn, rOut, ySign, withNut) {
  const sy = (y) => ySign * y;
  const xm = 0.5 * (x1 + x2);
  const rm = 0.5 * (rIn + rOut);
  if (withNut) {
    polygon([
      [x1 - 0.42, sy(rIn)], [x1 - 0.08, sy(rIn)], [x1 - 0.08, sy(rIn + 0.34)],
      [x1 - 0.42, sy(rIn + 0.34)],
    ], { fill: C_BLUE, width: W_MAIN });
    line(x1 - 0.04, sy(rIn), x1 - 0.04, sy(rIn + 0.34), { width: 1.2 });
    line(x1 - 0.04, sy(rIn + 0.34), x1 - 0.22, sy(rIn + 0.46), { width: 1.2 });
  }
  rect(x1 + 0.08, Math.min(sy(rIn + 0.32), sy(rOut - 0.32)), x2 - x1 - 0.16, (rOut - rIn) - 0.64, {
    fill: C_CAGE, width: W_THIN,
  });
  polygon(chamferRectPoly(x1, x2, Math.min(sy(rOut - 0.32), sy(rOut)), Math.max(sy(rOut - 0.32), sy(rOut)), 0.03), {
    fill: C_BLUE, width: W_MAIN,
  });
  polygon(chamferRectPoly(x1, x2, Math.min(sy(rIn), sy(rIn + 0.32)), Math.max(sy(rIn), sy(rIn + 0.32)), 0.03), {
    fill: C_BLUE, width: W_MAIN,
  });
  circle(xm, sy(rm), 0.33, { fill: GRAD_BALL, width: W_MAIN });
}
drawBallBearing(-3.52, -2.62, 0.88, 1.96,  1, true);
drawBallBearing(-3.52, -2.62, 0.88, 1.96, -1, true);
drawBallBearing( 1.36,  2.26, 0.88, 1.96,  1, false);
drawBallBearing( 1.36,  2.26, 0.88, 1.96, -1, false);

// 6. CENTERLINE
line(-4.50, 0, -0.68, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });
line(-0.58, 0,  3.60, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });

// 7. OVERLAY ANNOTATIONS & LABELS (clean, complete text!)
drawRoundedRect(-4.04, 0.40, -2.38, 2.16, 0.28, {
  stroke: C_RED, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});
drawRoundedRect(0.88, 0.40, 2.68, 2.24, 0.28, {
  stroke: C_GREEN, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});
drawRedArrow(3.38, 2.38, 1.88, 1.86);
drawStar(3.76, 2.54, 0.40, 0.15);

label("*Cuscinetto per lato bloccato*", -1.80, 3.28, { anchor: "south", size: 8.5 });
label("*Cuscinetto per lato libero*", 2.65, -3.38, { anchor: "north", size: 8.5 });
  ```)
})
