// Figura js12 — Montaggio flottante (sfere + rulli cilindrici)
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 10.0, 0.88cm)
  jsdraw(unit: u, ```js
// Flottanti: Left = Floating Deep Groove Ball Bearings | Right = Floating NJ Cylindrical Roller Bearings
const C_HOUSING = "#a4adaf";
const C_CAVITY  = "#dfe4e8";
const C_BLUE    = "#6894c4";
const C_CAGE    = "#7e868d";
const C_SEAL    = "#88b860";
const C_INK     = "#111111";

const GRAD_SHAFT = linearGradient(
  ["#7d858c", "#c6cdd3", "#f6f8fa", "#e4e8ec", "#a5adb4", "#818990", "#6f777e", "#8f979e"],
  { angle: -90 }
);
const GRAD_GEAR = linearGradient(
  ["#727a80", "#b6bec4", "#eef1f4", "#d6dce0", "#9da5ac", "#7b838a", "#687077", "#889097"],
  { angle: -90 }
);
const GRAD_ROLLER = linearGradient(
  ["#98a2ac", "#f4f7fa", "#dce2e9", "#8ea1b8", "#57759a", "#2f507a"],
  { angle: -90 }
);
const GRAD_BALL = radialGradient(
  ["#ffffff", "#e8f0f8", "#8eb2d8", "#4e7db3", "#264875"],
  { center: [0.38, 0.64], radius: 0.62 }
);

const W_MAIN = 0.62;
const W_THIN = 0.40;
const W_AXIS = 0.45;

function chamferRectPoly(x1, x2, y1, y2, c) {
  return [
    [x1 + c, y1], [x2 - c, y1], [x2, y1 + c], [x2, y2 - c],
    [x2 - c, y2], [x1 + c, y2], [x1, y2 - c], [x1, y1 + c],
  ];
}

function drawOilChannel(x1, y1, x2, y2) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const nx = -Math.sin(ang) * 0.04, ny = Math.cos(ang) * 0.04;
  polygon([
    [x1 + nx, y1 + ny], [x2 + nx, y2 + ny], [x2 - nx, y2 - ny], [x1 - nx, y1 - ny],
  ], { fill: C_CAVITY, stroke: null });
  line(x1 + nx, y1 + ny, x2 + nx, y2 + ny, { width: W_THIN });
  line(x1 - nx, y1 - ny, x2 - nx, y2 - ny, { width: W_THIN });
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// =========================================================================
// ASSEMBLY 1 (LEFT): FLOATING DEEP GROOVE BALL BEARINGS
// =========================================================================
rect(-4.52, -1.04, 0.72, 2.08, { fill: C_CAVITY, stroke: null });
rect(-1.26, -1.04, 0.66, 2.08, { fill: C_CAVITY, stroke: null });

// Shaft & gear
rect(-4.82, -0.56, 0.96, 1.12, { fill: GRAD_SHAFT });
rect(-3.86, -0.70, 2.68, 1.40, { fill: GRAD_SHAFT });
rect(-1.18, -0.58, 0.40, 1.16, { fill: GRAD_SHAFT });
polygon(chamferRectPoly(-2.76, -1.60, -1.04, 1.04, 0.05), { fill: GRAD_GEAR });
line(-2.76,  0.88, -1.60,  0.88, { width: W_THIN });
line(-2.76, -0.88, -1.60, -0.88, { width: W_THIN });
line(-2.76, -0.22, -1.60,  0.04, { width: W_THIN });
line(-2.76, -0.14, -1.60,  0.12, { width: W_THIN });

// Housings (Assembly 1)
for (const sy of [1, -1]) {
  // Left housing
  polygon([
    [-4.50, sy * 1.24], [-4.32, sy * 1.28], [-4.22, sy * 1.56], [-3.98, sy * 1.56],
    [-3.98, sy * 1.38], [-3.80, sy * 1.38], [-3.80, sy * 1.04], [-4.50, sy * 1.04],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [-4.22, sy * 1.56], [-4.32, sy * 1.28], [-4.50, sy * 1.24],
    [-4.50, sy * 1.04], [-3.80, sy * 1.04], [-3.80, sy * 1.38],
    [-3.98, sy * 1.38], [-3.98, sy * 1.56],
  ], { stroke: C_INK, width: W_MAIN });
  // Left cover + green seal
  polygon([
    [-4.50, sy * 1.04], [-4.62, sy * 1.04], [-4.62, sy * 0.62], [-4.48, sy * 0.62],
    [-4.48, sy * 0.80], [-4.38, sy * 0.80], [-4.38, sy * 1.04],
  ], { fill: C_HOUSING });
  rect(-4.52, Math.min(sy * 0.56, sy * 0.72), 0.14, 0.16, { fill: C_SEAL, width: W_THIN });

  // Right housing
  polygon([
    [-1.26, sy * 1.40], [-1.06, sy * 1.40], [-1.06, sy * 1.56], [-0.84, sy * 1.56],
    [-0.74, sy * 1.28], [-0.56, sy * 1.24], [-0.56, sy * 1.04], [-1.26, sy * 1.04],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [-1.06, sy * 1.56], [-1.06, sy * 1.40], [-1.26, sy * 1.40], [-1.26, sy * 1.04],
    [-0.56, sy * 1.04], [-0.56, sy * 1.24], [-0.74, sy * 1.28], [-0.84, sy * 1.56],
  ], { stroke: C_INK, width: W_MAIN });
}
// Right closed cover
polygon([
  [-0.66, -1.24], [-0.54, -1.24], [-0.54, 1.24], [-0.66, 1.24],
  [-0.66,  0.90], [-0.60,  0.90], [-0.60, -0.90], [-0.66, -0.90],
], { fill: C_HOUSING });
// Oil channels (top)
drawOilChannel(-3.88, 1.38, -4.24, 1.04);
drawOilChannel(-1.18, 1.40, -0.80, 1.04);

// Two Floating Deep Groove Ball Bearings
function drawFloatingBall(x1, x2, rIn, rOut, ySign) {
  const sy = (y) => ySign * y;
  const xm = 0.5 * (x1 + x2), rm = 0.5 * (rIn + rOut);
  rect(x1 + 0.04, Math.min(sy(rIn + 0.12), sy(rOut - 0.12)), x2 - x1 - 0.08, (rOut - rIn) - 0.24, {
    fill: C_CAGE, width: W_THIN,
  });
  polygon(chamferRectPoly(x1, x2, Math.min(sy(rOut - 0.14), sy(rOut)), Math.max(sy(rOut - 0.14), sy(rOut)), 0.02), {
    fill: C_BLUE, width: W_MAIN,
  });
  polygon(chamferRectPoly(x1, x2, Math.min(sy(rIn), sy(rIn + 0.14)), Math.max(sy(rIn), sy(rIn + 0.14)), 0.02), {
    fill: C_BLUE, width: W_MAIN,
  });
  circle(xm, sy(rm), 0.145, { fill: GRAD_BALL, width: W_MAIN });
}
drawFloatingBall(-4.22, -3.86, 0.56, 1.04,  1);
drawFloatingBall(-4.22, -3.86, 0.56, 1.04, -1);
drawFloatingBall(-1.18, -0.82, 0.56, 1.04,  1);
drawFloatingBall(-1.18, -0.82, 0.56, 1.04, -1);

line(-4.90, 0, -0.46, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });

// =========================================================================
// ASSEMBLY 2 (RIGHT): FLOATING NJ CYLINDRICAL ROLLER BEARINGS
// =========================================================================
rect(0.56, -1.10, 0.72, 2.20, { fill: C_CAVITY, stroke: null });
rect(4.00, -1.10, 0.68, 2.20, { fill: C_CAVITY, stroke: null });

// Shaft & gear
rect(0.24, -0.58, 0.98, 1.16, { fill: GRAD_SHAFT });
rect(1.22, -0.74, 2.86, 1.48, { fill: GRAD_SHAFT });
rect(4.08, -0.58, 0.42, 1.16, { fill: GRAD_SHAFT });
polygon(chamferRectPoly(2.40, 3.62, -1.04, 1.04, 0.05), { fill: GRAD_GEAR });
line(2.40,  0.88, 3.62,  0.88, { width: W_THIN });
line(2.40, -0.88, 3.62, -0.88, { width: W_THIN });
line(2.40, -0.22, 3.62,  0.06, { width: W_THIN });
line(2.40, -0.14, 3.62,  0.14, { width: W_THIN });

for (const sy of [1, -1]) {
  // Left housing
  polygon([
    [0.54, sy * 1.32], [0.74, sy * 1.36], [0.84, sy * 1.66], [1.08, sy * 1.66],
    [1.08, sy * 1.46], [1.28, sy * 1.46], [1.28, sy * 1.10], [0.54, sy * 1.10],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [0.84, sy * 1.66], [0.74, sy * 1.36], [0.54, sy * 1.32],
    [0.54, sy * 1.10], [1.28, sy * 1.10], [1.28, sy * 1.46],
    [1.08, sy * 1.46], [1.08, sy * 1.66],
  ], { stroke: C_INK, width: W_MAIN });
  polygon([
    [0.54, sy * 1.10], [0.42, sy * 1.10], [0.42, sy * 0.64], [0.56, sy * 0.64],
    [0.56, sy * 0.84], [0.68, sy * 0.84], [0.68, sy * 1.10],
  ], { fill: C_HOUSING });
  rect(0.54, Math.min(sy * 0.58, sy * 0.74), 0.14, 0.16, { fill: C_SEAL, width: W_THIN });

  // Right housing
  polygon([
    [4.00, sy * 1.46], [4.20, sy * 1.46], [4.20, sy * 1.66], [4.42, sy * 1.66],
    [4.52, sy * 1.36], [4.72, sy * 1.32], [4.72, sy * 1.10], [4.00, sy * 1.10],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [4.20, sy * 1.66], [4.20, sy * 1.46], [4.00, sy * 1.46], [4.00, sy * 1.10],
    [4.72, sy * 1.10], [4.72, sy * 1.32], [4.52, sy * 1.36], [4.42, sy * 1.66],
  ], { stroke: C_INK, width: W_MAIN });
}
polygon([
  [4.62, -1.32], [4.74, -1.32], [4.74, 1.32], [4.62, 1.32],
  [4.62,  0.94], [4.68,  0.94], [4.68, -0.94], [4.62, -0.94],
], { fill: C_HOUSING });
drawOilChannel(1.20, 1.46, 0.82, 1.10);
drawOilChannel(4.08, 1.46, 4.46, 1.10);

// NJ Cylindrical Roller Bearings (single rib on inner ring facing inward!)
function drawNJRoller(x1, x2, rIn, rOut, ribSide, ySign) {
  const sy = (y) => ySign * y;
  const rw = 0.08;
  const rIR = rIn + 0.14, rOR = rOut - 0.14;
  // Outer ring with two ribs
  polygon([
    [x1, sy(rOut)], [x2, sy(rOut)], [x2, sy(rOR - 0.05)], [x2 - rw, sy(rOR - 0.05)],
    [x2 - rw, sy(rOR)], [x1 + rw, sy(rOR)], [x1 + rw, sy(rOR - 0.05)], [x1, sy(rOR - 0.05)],
  ], { fill: C_BLUE, width: W_MAIN });
  // Inner ring with ONE rib on ribSide (+1 = right, -1 = left)
  if (ribSide > 0) {
    polygon([
      [x1, sy(rIn)], [x2, sy(rIn)], [x2, sy(rIR + 0.07)], [x2 - rw, sy(rIR + 0.07)],
      [x2 - rw, sy(rIR)], [x1, sy(rIR)],
    ], { fill: C_BLUE, width: W_MAIN });
  } else {
    polygon([
      [x1, sy(rIn)], [x2, sy(rIn)], [x2, sy(rIR)], [x1 + rw, sy(rIR)],
      [x1 + rw, sy(rIR + 0.07)], [x1, sy(rIR + 0.07)],
    ], { fill: C_BLUE, width: W_MAIN });
  }
  polygon(chamferRectPoly(x1 + rw + 0.01, x2 - rw - 0.01, Math.min(sy(rIR), sy(rOR)), Math.max(sy(rIR), sy(rOR)), 0.02), {
    fill: GRAD_ROLLER, width: W_MAIN,
  });
}
drawNJRoller(0.84, 1.24, 0.58, 1.10,  1,  1);
drawNJRoller(0.84, 1.24, 0.58, 1.10,  1, -1);
drawNJRoller(4.08, 4.48, 0.58, 1.10, -1,  1);
drawNJRoller(4.08, 4.48, 0.58, 1.10, -1, -1);

line(0.14, 0, 4.82, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });

// Annotation on left floating bearing
label("*_anello esterno si può_*", -3.72, 1.88, { anchor: "west", size: 5.2 });
label("*_spostare rispetto alla sede_*", -3.72, 1.66, { anchor: "west", size: 5.2 });
line(-3.54, 1.48, -3.88, 0.98, { stroke: C_INK, width: 0.85 });
polygon([[-3.81, 0.99], [-3.90, 0.97], [-3.85, 1.05]], { fill: C_INK, stroke: null });
  ```)
})
