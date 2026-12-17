// Figura js11 — Montaggio in opposizione (sfere obliqui + rulli conici)
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 10.0, 0.88cm)
  jsdraw(unit: u, ```js
// Opposizione: Left = Angular contact ball bearings in O | Right = Tapered roller bearings in O
const C_HOUSING = "#a4adaf";
const C_CAVITY  = "#dfe4e8";
const C_BLUE    = "#6894c4";
const C_CAGE    = "#b89078";
const C_CAGE2   = "#7e868d";
const C_SEAL    = "#1f6e24";
const C_SEAL_L  = "#88b860";
const C_MAG     = "#f0148c";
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

const W_MAIN = 0.65;
const W_THIN = 0.42;
const W_AXIS = 0.48;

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

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// =========================================================================
// ASSEMBLY 1 (LEFT): ANGULAR CONTACT BALL BEARINGS IN OPPOSITION
// =========================================================================
// Cavities
rect(-4.72, -0.92, 0.72, 1.84, { fill: C_CAVITY, stroke: null });
rect(-2.12, -0.92, 0.76, 1.84, { fill: C_CAVITY, stroke: null });

// Shaft + central helical gear
rect(-4.60, -0.34, 0.76, 0.68, { fill: GRAD_SHAFT });
rect(-3.84, -0.52, 1.74, 1.04, { fill: GRAD_SHAFT });
rect(-2.10, -0.34, 1.00, 0.68, { fill: GRAD_SHAFT });
// Gear 1
polygon(chamferRectPoly(-3.82, -2.32, -1.16, 1.16, 0.06), { fill: GRAD_GEAR });
line(-3.82,  1.00, -2.32,  1.00, { width: W_THIN });
line(-3.82, -1.00, -2.32, -1.00, { width: W_THIN });
line(-3.82,  0.04, -2.32, -0.22, { width: W_THIN });
line(-3.82, -0.04, -2.32, -0.30, { width: W_THIN });

// Left housing & cover (Assembly 1)
polygon([
  [-4.84, -1.12], [-4.72, -1.20], [-4.72, 1.20], [-4.84, 1.12],
  [-4.84,  0.80], [-4.72,  0.80], [-4.72, -0.80], [-4.84, -0.80],
], { fill: C_HOUSING, stroke: null });
polygon([
  [-4.84, -1.20], [-4.60, -1.20], [-4.60, -0.92], [-4.72, -0.92],
  [-4.72,  0.92], [-4.60,  0.92], [-4.60,  1.20], [-4.84,  1.20],
], { fill: C_HOUSING });
for (const sy of [1, -1]) {
  polygon([
    [-4.60, sy * 0.92], [-4.02, sy * 0.92], [-4.02, sy * 1.44], [-4.34, sy * 1.44],
    [-4.40, sy * 1.26], [-4.60, sy * 1.20],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [-4.34, sy * 1.44], [-4.40, sy * 1.26], [-4.60, sy * 1.20],
    [-4.60, sy * 0.92], [-4.02, sy * 0.92], [-4.02, sy * 1.44],
  ], { stroke: C_INK, width: W_MAIN });
  // Right housing (Assembly 1)
  polygon([
    [-2.10, sy * 1.44], [-1.76, sy * 1.44], [-1.68, sy * 1.26], [-1.42, sy * 1.20],
    [-1.42, sy * 0.92], [-2.10, sy * 0.92],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [-2.10, sy * 1.44], [-2.10, sy * 0.92], [-1.42, sy * 0.92], [-1.42, sy * 1.20],
    [-1.68, sy * 1.26], [-1.76, sy * 1.44],
  ], { stroke: C_INK, width: W_MAIN });
  // Right cover
  polygon([
    [-1.42, sy * 1.20], [-1.24, sy * 1.20], [-1.24, sy * 0.56], [-1.36, sy * 0.56],
    [-1.36, sy * 0.72], [-1.52, sy * 0.72], [-1.52, sy * 0.92], [-1.42, sy * 0.92],
  ], { fill: C_HOUSING });
  rect(-1.52, Math.min(sy * 0.36, sy * 0.56), 0.16, 0.20, { fill: C_SEAL_L, width: W_THIN });
}

// Angular Contact Ball Bearings (Left: x=-4.52..-4.02, Right: x=-2.10..-1.60)
function drawAngularBall(x1, x2, rIn, rOut, dir, ySign) {
  // dir = -1 (left bearing: high shoulder on inner-right & outer-left), +1 (right bearing)
  const sy = (y) => ySign * y;
  const xm = 0.5 * (x1 + x2), rm = 0.5 * (rIn + rOut);
  const w = x2 - x1;
  // Cage behind ball
  rect(x1 + 0.04, Math.min(sy(rIn + 0.14), sy(rOut - 0.14)), w - 0.08, (rOut - rIn) - 0.28, {
    fill: C_CAGE, width: W_THIN,
  });
  // Outer ring (asymmetric shoulder!)
  const oLow = rOut - 0.14, oHigh = rOut - 0.24;
  polygon([
    [x1, sy(rOut)], [x2, sy(rOut)],
    [x2, sy(dir < 0 ? oLow : oHigh)],
    [xm, sy(oLow)],
    [x1, sy(dir < 0 ? oHigh : oLow)],
  ], { fill: C_BLUE, width: W_MAIN });
  // Inner ring (asymmetric shoulder opposite to outer!)
  const iLow = rIn + 0.14, iHigh = rIn + 0.24;
  polygon([
    [x1, sy(rIn)], [x2, sy(rIn)],
    [x2, sy(dir < 0 ? iHigh : iLow)],
    [xm, sy(iLow)],
    [x1, sy(dir < 0 ? iLow : iHigh)],
  ], { fill: C_BLUE, width: W_MAIN });
  circle(xm, sy(rm), 0.18, { fill: GRAD_BALL, width: W_MAIN });
}
drawAngularBall(-4.52, -4.02, 0.34, 0.90, -1,  1);
drawAngularBall(-4.52, -4.02, 0.34, 0.90, -1, -1);
drawAngularBall(-2.10, -1.60, 0.34, 0.90,  1,  1);
drawAngularBall(-2.10, -1.60, 0.34, 0.90,  1, -1);

// Centerline Assembly 1
line(-4.92, 0, -1.00, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });

// Magenta boxes & pressure lines (Assembly 1)
drawRoundedRect(-4.72, 0.12, -3.90, 0.98, 0.14, {
  stroke: C_MAG, fill: null, width: 1.6, dash: [7, 4], cap: "round",
});
line(-4.74, 0.96, -3.88, 0.10, { stroke: C_MAG, width: 1.4, dash: [6, 4] });
drawRoundedRect(-2.26, 0.08, -1.46, 0.96, 0.14, {
  stroke: C_MAG, fill: null, width: 1.6, dash: [7, 4], cap: "round",
});
line(-1.46, 0.98, -2.32, 0.12, { stroke: C_MAG, width: 1.4, dash: [6, 4] });

// =========================================================================
// ASSEMBLY 2 (RIGHT): TAPERED ROLLER BEARINGS IN OPPOSITION
// =========================================================================
// Cavities
rect(1.26, -0.96, 0.80, 1.92, { fill: C_CAVITY, stroke: null });
rect(3.78, -0.96, 0.84, 1.92, { fill: C_CAVITY, stroke: null });

// Shaft + central helical gear
rect(1.36, -0.46, 0.78, 0.92, { fill: GRAD_SHAFT });
rect(2.14, -0.58, 1.72, 1.16, { fill: GRAD_SHAFT });
rect(3.86, -0.46, 1.00, 0.92, { fill: GRAD_SHAFT });
// Gear 2
polygon(chamferRectPoly(2.14, 3.64, -1.08, 1.08, 0.05), { fill: GRAD_GEAR });
line(2.14,  0.94, 3.64,  0.94, { width: W_THIN });
line(2.14, -0.94, 3.64, -0.94, { width: W_THIN });
line(2.14,  0.14, 3.64, -0.14, { width: W_THIN });
line(2.14,  0.04, 3.64, -0.24, { width: W_THIN });

// Housings & covers (Assembly 2)
polygon([
  [1.10, -1.36], [1.30, -1.36], [1.30, -0.96], [1.22, -0.96],
  [1.22,  0.96], [1.30,  0.96], [1.30,  1.36], [1.10,  1.36],
], { fill: C_HOUSING });
for (const sy of [1, -1]) {
  polygon([
    [1.30, sy * 0.96], [1.94, sy * 0.96], [1.94, sy * 1.56], [1.60, sy * 1.56],
    [1.50, sy * 1.38], [1.30, sy * 1.36],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [1.60, sy * 1.56], [1.50, sy * 1.38], [1.30, sy * 1.36],
    [1.30, sy * 0.96], [1.94, sy * 0.96], [1.94, sy * 1.56],
  ], { stroke: C_INK, width: W_MAIN });
  line(1.02, sy * 1.14, 1.72, sy * 1.14, { width: W_AXIS });

  polygon([
    [3.90, sy * 1.56], [4.20, sy * 1.56], [4.30, sy * 1.38], [4.50, sy * 1.36],
    [4.50, sy * 0.96], [3.90, sy * 0.96],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [3.90, sy * 1.56], [3.90, sy * 0.96], [4.50, sy * 0.96], [4.50, sy * 1.36],
    [4.30, sy * 1.38], [4.20, sy * 1.56],
  ], { stroke: C_INK, width: W_MAIN });
  polygon([
    [4.50, sy * 1.36], [4.70, sy * 1.36], [4.70, sy * 0.56], [4.56, sy * 0.56],
    [4.56, sy * 0.78], [4.40, sy * 0.78], [4.40, sy * 0.96], [4.50, sy * 0.96],
  ], { fill: C_HOUSING });
  rect(4.42, Math.min(sy * 0.46, sy * 0.66), 0.18, 0.20, { fill: C_SEAL, width: W_THIN });
  line(4.12, sy * 1.14, 4.78, sy * 1.14, { width: W_AXIS });
}

// Tapered Roller Bearings (O-arrangement: rollers widen outward? In O, pressure lines diverge toward axis!)
function drawTaperedOpp(x1, x2, rIn, rOut, side, ySign) {
  // side = -1 (left bearing: roller slopes UP-RIGHT so normal points DOWN-RIGHT into shaft axis!)
  // side = +1 (right bearing: roller slopes DOWN-RIGHT so normal points DOWN-LEFT into shaft axis!)
  const sy = (y) => ySign * y;
  const xm = 0.5 * (x1 + x2);
  const tilt = -side * ySign * 16; // left top: +16 deg -> normal points right-down!
  const tr = rad(tilt);
  const ux = Math.cos(tr), uy = Math.sin(tr);
  const nx = -Math.sin(tr), ny = Math.cos(tr);
  const cx = xm, cy = sy(0.72);
  const L = 0.36, H = 0.22;
  const pt = (u, v) => [cx + u * ux + v * nx, cy + u * uy + v * ny];

  // Outer ring
  const topHigh = rOut - 0.10, topLow = rOut - 0.22;
  polygon([
    [x1, sy(rOut)], [x2, sy(rOut)],
    [x2, sy(side < 0 ? topHigh : topLow)],
    [x1, sy(side < 0 ? topLow : topHigh)],
  ], { fill: C_BLUE, width: W_MAIN });
  // Inner ring
  const botLow = rIn + 0.10, botHigh = rIn + 0.24;
  polygon([
    [x1, sy(rIn)], [x2, sy(rIn)],
    [x2, sy(side < 0 ? botHigh : botLow)],
    [x1, sy(side < 0 ? botLow : botHigh)],
  ], { fill: C_BLUE, width: W_MAIN });
  // Roller
  polygon([
    pt(-L/2, -H/2), pt(L/2, -H/2), pt(L/2, H/2), pt(-L/2, H/2),
  ], { fill: GRAD_ROLLER, width: W_MAIN });
}
drawTaperedOpp(1.44, 1.94, 0.46, 0.96, -1,  1);
drawTaperedOpp(1.44, 1.94, 0.46, 0.96, -1, -1);
drawTaperedOpp(3.86, 4.36, 0.46, 0.96,  1,  1);
drawTaperedOpp(3.86, 4.36, 0.46, 0.96,  1, -1);

// Centerline Assembly 2
line(1.00, 0, 4.94, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });

// Magenta boxes & pressure lines (Assembly 2)
drawRoundedRect(1.24, 0.24, 2.06, 1.08, 0.14, {
  stroke: C_MAG, fill: null, width: 1.6, dash: [7, 4], cap: "round",
});
line(1.52, 1.24, 1.82, -0.02, { stroke: C_MAG, width: 1.4, dash: [6, 4] });
drawRoundedRect(3.74, 0.22, 4.54, 1.08, 0.14, {
  stroke: C_MAG, fill: null, width: 1.6, dash: [7, 4], cap: "round",
});
line(4.28, 1.24, 3.98, -0.02, { stroke: C_MAG, width: 1.4, dash: [6, 4] });
  ```)
})
