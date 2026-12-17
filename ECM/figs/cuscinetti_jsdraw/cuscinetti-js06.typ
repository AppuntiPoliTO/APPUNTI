// Figura js06 — 2ª configurazione (4 punti di contatto con gioco radiale + rulli cilindrici)
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 10.2, 0.88cm)
  jsdraw(unit: u, ```js
// 2a configurazione: Left Four-Point Contact Ball Bearing (radial clearance) + Cylindrical Roller Bearing | Right NU Roller Bearing
const C_HOUSING = "#a4adaf";
const C_CAVITY  = "#dfe4e8";
const C_BLUE    = "#6894c4";
const C_CAGE    = "#7e868d";
const C_SEAL    = "#1f6e24";
const C_RED     = "#e60000";
const C_GREEN   = "#5ce600";
const C_LBLUE   = "#2b2bd9";
const C_INK     = "#111111";

const GRAD_SHAFT = linearGradient(
  ["#7d858c", "#c6cdd3", "#f6f8fa", "#e4e8ec", "#a5adb4", "#818990", "#6f777e", "#8f979e"],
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

const W_MAIN = 0.72;
const W_THIN = 0.48;
const W_AXIS = 0.52;

function chamferRectPoly(x1, x2, y1, y2, c) {
  return [
    [x1 + c, y1], [x2 - c, y1],
    [x2, y1 + c], [x2, y2 - c],
    [x2 - c, y2], [x1 + c, y2],
    [x1, y2 - c], [x1, y1 + c],
  ];
}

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
  polygon(pts, { fill: "#ffffff", stroke: C_RED, width: 0.85, join: "miter" });
}

function drawThickArrow(x1, y1, x2, y2, col) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const hl = 0.30, sp = rad(27);
  line(x1, y1, x2, y2, { stroke: col, width: 2.6, cap: "round" });
  polyline([
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2, y2],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { stroke: col, width: 2.6, cap: "round", join: "round" });
}

// 1. CAVITIES
polygon([
  [-2.62, -1.56], [-0.14, -1.56], [-0.14, 1.56], [-2.62, 1.56],
], { fill: C_CAVITY, stroke: null });

polygon([
  [2.02, -1.52], [3.84, -1.52], [3.84, 1.52], [2.02, 1.52],
], { fill: C_CAVITY, stroke: null });

// 2. STEPPED SPLIT SHAFT
style({ stroke: C_INK, width: W_MAIN, join: "round" });

// Left outer shaft + sleeve
rect(-3.32, -0.84, 1.14, 1.68, { fill: GRAD_SHAFT });
line(-3.32, -1.16, -3.32, 1.16, { width: W_MAIN });
// Seal sleeve on left shaft
rect(-3.32,  0.84, 1.14, 0.20, { fill: C_HOUSING, width: W_MAIN });
rect(-3.32, -1.04, 1.14, 0.20, { fill: C_HOUSING, width: W_MAIN });
// Left bearing seat
rect(-2.18, -0.84, 1.64, 1.68, { fill: GRAD_SHAFT });
// Left central shaft half
rect(-0.54, -0.96, 1.32, 1.92, { fill: GRAD_SHAFT });
line(0.78, -1.08, 0.78, 1.08, { width: W_MAIN });

// Right central shaft half
rect(1.12, -0.96, 1.29, 1.92, { fill: GRAD_SHAFT });
line(1.12, -1.08, 1.12, 1.08, { width: W_MAIN });
// Right bearing seat
rect(2.41, -0.84, 0.91, 1.68, { fill: GRAD_SHAFT });
// Right outer shaft + seal sleeve
rect(3.32, -0.84, 1.12, 1.68, { fill: GRAD_SHAFT });
line(4.44, -1.16, 4.44, 1.16, { width: W_MAIN });
rect(3.32,  0.84, 1.12, 0.20, { fill: C_HOUSING, width: W_MAIN });
rect(3.32, -1.04, 1.12, 0.20, { fill: C_HOUSING, width: W_MAIN });

// 3. LEFT HOUSING & COVER (WITH RADIAL CLEARANCE OVER 4-POINT BEARING!)
function drawLeftHousing(ySign) {
  const sy = (y) => ySign * y;
  // Main left housing body: recessed bore y=1.56 over 4-point bearing, tighter bore y=1.48 over roller bearing!
  const pts = [
    [-2.24, sy(1.56)], [-1.42, sy(1.56)], [-1.42, sy(1.48)], [-0.54, sy(1.48)],
    [-0.54, sy(1.32)], [-0.14, sy(1.32)], [-0.14, sy(1.70)], [-0.22, sy(1.78)],
    [-1.14, sy(2.04)], [-1.32, sy(2.16)], [-1.38, sy(2.38)], [-1.82, sy(2.38)],
    [-1.88, sy(2.16)], [-2.04, sy(2.04)], [-2.24, sy(2.02)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [-1.82, sy(2.38)], [-1.88, sy(2.16)], [-2.04, sy(2.04)], [-2.24, sy(2.02)],
    [-2.24, sy(1.56)], [-1.42, sy(1.56)], [-1.42, sy(1.48)], [-0.54, sy(1.48)],
    [-0.54, sy(1.32)], [-0.14, sy(1.32)], [-0.14, sy(1.70)], [-0.22, sy(1.78)],
    [-1.14, sy(2.04)], [-1.32, sy(2.16)], [-1.38, sy(2.38)],
  ], { stroke: C_INK, width: W_MAIN });
  // Inner flange wall down to shaft
  line(-0.14, sy(0.96), -0.14, sy(1.32), { width: W_MAIN });
  // Spacer between 4-point bearing and cylindrical roller bearing
  rect(-1.56, Math.min(sy(1.22), sy(1.56)), 0.14, 0.34, { fill: C_CAVITY, width: W_MAIN });

  // Left cover with seal recess
  polygon([
    [-2.24, sy(2.02)], [-2.44, sy(2.02)], [-2.44, sy(1.52)], [-2.78, sy(1.52)],
    [-2.84, sy(1.42)], [-2.84, sy(1.04)], [-2.74, sy(1.04)], [-2.74, sy(1.38)],
    [-2.58, sy(1.38)], [-2.58, sy(1.24)], [-2.38, sy(1.24)], [-2.38, sy(1.42)],
    [-2.18, sy(1.42)], [-2.18, sy(1.56)], [-2.24, sy(1.56)],
  ], { fill: C_HOUSING, width: W_MAIN });
  // Green lip seal
  polygon([
    [-2.60, sy(1.04)], [-2.38, sy(1.04)], [-2.38, sy(1.16)], [-2.50, sy(1.16)],
    [-2.50, sy(1.34)], [-2.60, sy(1.34)],
  ], { fill: C_SEAL, width: W_THIN });
  // Bolt axis
  line(-2.52, sy(1.80), -1.88, sy(1.80), { width: W_AXIS });
}
drawLeftHousing( 1);
drawLeftHousing(-1);

// 4. RIGHT HOUSING & COVER
function drawRightHousing(ySign) {
  const sy = (y) => ySign * y;
  const pts = [
    [2.02, sy(2.38)], [2.94, sy(2.38)], [3.02, sy(2.14)], [3.20, sy(2.04)],
    [3.58, sy(2.02)], [3.58, sy(1.48)], [2.41, sy(1.48)], [2.41, sy(1.32)],
    [2.02, sy(1.32)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [2.02, sy(2.38)], [2.02, sy(1.32)], [2.41, sy(1.32)], [2.41, sy(1.48)],
    [3.58, sy(1.48)], [3.58, sy(2.02)], [3.20, sy(2.04)], [3.02, sy(2.14)],
    [2.94, sy(2.38)],
  ], { stroke: C_INK, width: W_MAIN });
  line(2.02, sy(0.96), 2.02, sy(1.32), { width: W_MAIN });

  // Right cover
  polygon([
    [3.58, sy(2.02)], [3.40, sy(2.02)], [3.40, sy(1.48)], [3.32, sy(1.48)],
    [3.32, sy(1.38)], [3.54, sy(1.38)], [3.54, sy(1.24)], [3.74, sy(1.24)],
    [3.74, sy(1.38)], [3.90, sy(1.38)], [3.90, sy(1.04)], [4.00, sy(1.04)],
    [4.00, sy(1.42)], [3.94, sy(1.52)], [3.60, sy(1.52)], [3.60, sy(2.02)],
  ], { fill: C_HOUSING, width: W_MAIN });
  // Green lip seal
  polygon([
    [3.58, sy(1.04)], [3.80, sy(1.04)], [3.80, sy(1.34)], [3.70, sy(1.34)],
    [3.70, sy(1.16)], [3.58, sy(1.16)],
  ], { fill: C_SEAL, width: W_THIN });
  // Bolt axis
  line(3.04, sy(1.80), 3.68, sy(1.80), { width: W_AXIS });
}
drawRightHousing( 1);
drawRightHousing(-1);

// 5. BEARINGS
function drawLeftBearings(ySign) {
  const sy = (y) => ySign * y;
  // A) Four-point contact ball bearing (x = -2.18 .. -1.56, bore = 0.84, outer = 1.44 -> radial gap to 1.56!)
  rect(-2.14, Math.min(sy(1.02), sy(1.28)), 0.54, 0.26, { fill: C_CAGE, width: W_THIN });
  // Outer ring (note y = 1.28 .. 1.44 -> clear white/cavity gap up to 1.56!)
  polygon(chamferRectPoly(-2.18, -1.56, Math.min(sy(1.28), sy(1.44)), Math.max(sy(1.28), sy(1.44)), 0.025), {
    fill: C_BLUE, width: W_MAIN,
  });
  // Split inner ring (two halves meeting at x = -1.87)
  polygon(chamferRectPoly(-2.18, -1.87, Math.min(sy(0.84), sy(1.02)), Math.max(sy(0.84), sy(1.02)), 0.02), {
    fill: C_BLUE, width: W_MAIN,
  });
  polygon(chamferRectPoly(-1.87, -1.56, Math.min(sy(0.84), sy(1.02)), Math.max(sy(0.84), sy(1.02)), 0.02), {
    fill: C_BLUE, width: W_MAIN,
  });
  // Ball
  circle(-1.87, sy(1.14), 0.20, { fill: GRAD_BALL, width: W_MAIN });

  // B) Left Cylindrical Roller Bearing (x = -1.42 .. -0.54, bore = 0.84, outer = 1.48)
  drawCylRoller(-1.42, -0.54, 0.84, 1.48, ySign);
}

function drawCylRoller(x1, x2, rIn, rOut, ySign) {
  const sy = (y) => ySign * y;
  const ribW = 0.14;
  const rIR = rIn + 0.17, rOR = rOut - 0.17, ribD = rOR - 0.09;
  rect(x1 + 0.05, Math.min(sy(rIR + 0.05), sy(rOR - 0.05)), x2 - x1 - 0.10, (rOR - rIR) - 0.10, {
    fill: C_CAGE, width: W_THIN,
  });
  // Outer ring with ribs
  polygon([
    [x1, sy(rOut)], [x2, sy(rOut)], [x2, sy(ribD)], [x2 - ribW, sy(ribD)],
    [x2 - ribW, sy(rOR)], [x1 + ribW, sy(rOR)], [x1 + ribW, sy(ribD)], [x1, sy(ribD)],
  ], { fill: C_BLUE, width: W_MAIN });
  // Inner ring flat ribless
  polygon(chamferRectPoly(x1, x2, Math.min(sy(rIn), sy(rIR)), Math.max(sy(rIn), sy(rIR)), 0.025), {
    fill: C_BLUE, width: W_MAIN,
  });
  // Roller
  polygon(chamferRectPoly(x1 + ribW + 0.015, x2 - ribW - 0.015, Math.min(sy(rIR), sy(rOR)), Math.max(sy(rIR), sy(rOR)), 0.025), {
    fill: GRAD_ROLLER, width: W_MAIN,
  });
}

drawLeftBearings( 1);
drawLeftBearings(-1);
drawCylRoller(2.41, 3.32, 0.84, 1.48,  1);
drawCylRoller(2.41, 3.32, 0.84, 1.48, -1);

// 6. CENTERLINES & SMALL AXIAL ARROW
line(-3.86, 0,  0.88, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });
line( 1.02, 0,  4.56, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });
// Small black axial arrow on left shaft axis
line(-3.86, 0, -2.84, 0, { stroke: C_INK, width: 0.7 });
polygon([[-2.86, 0.06], [-2.72, 0], [-2.86, -0.06]], { fill: C_INK, stroke: null });

// 7. OVERLAY ANNOTATIONS
drawRoundedRect(-2.34, 0.74, -0.22, 1.66, 0.22, {
  stroke: C_RED, fill: null, width: 1.8, dash: [8, 5], cap: "round",
});
drawRoundedRect(2.02, 0.72, 3.62, 1.66, 0.22, {
  stroke: C_GREEN, fill: null, width: 1.8, dash: [8, 5], cap: "round",
});

// "gioco radiale" blue label + blue arrow
label("*gioco radiale*", -3.86, 2.24, { anchor: "center", size: 8.5, color: C_LBLUE });
drawThickArrow(-2.82, 2.06, -1.98, 1.50, C_LBLUE);

// Right red arrow + star, and left star
drawThickArrow(4.12, 1.48, 3.08, 1.12, C_RED);
drawStar(4.38, 1.56, 0.34, 0.13);
drawStar(-4.70, 1.28, 0.32, 0.12);
  ```)
})
