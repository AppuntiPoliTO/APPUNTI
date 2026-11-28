// Figura js05 — 1ª configurazione (radiale a sfere bloccato + rulli cilindrici NU)
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 9.8, 0.88cm)
  jsdraw(unit: u, ```js
// 1a configurazione: Left Deep Groove Ball Bearing (locating) + Right Cylindrical Roller Bearing NU (non-locating)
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
const GRAD_BALL = radialGradient(
  ["#ffffff", "#e8f0f8", "#8eb2d8", "#4e7db3", "#264875"],
  { center: [0.38, 0.64], radius: 0.62 }
);

const W_MAIN = 0.75;
const W_THIN = 0.50;
const W_AXIS = 0.55;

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
  polygon(pts, { fill: "#ffffff", stroke: C_RED, width: 0.9, join: "miter" });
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

// 1. INTERNAL CAVITIES
polygon([
  [-4.56, -1.78], [-4.16, -2.13], [-2.56, -2.13],
  [-2.56,  2.13], [-4.16,  2.13], [-4.56,  1.78],
], { fill: C_CAVITY, stroke: null });

polygon([
  [1.05, -2.13], [2.70, -2.13], [2.70, -1.80], [3.08, -1.52],
  [3.08,  1.52], [2.70,  1.80], [2.70,  2.13], [1.05,  2.13],
], { fill: C_CAVITY, stroke: null });

// 2. STEPPED SPLIT SHAFT
style({ stroke: C_INK, width: W_MAIN, join: "round" });

// Left shaft threaded end
polygon([
  [-4.34, -0.88], [-4.26, -0.94], [-3.84, -0.94],
  [-3.84,  0.94], [-4.26,  0.94], [-4.34,  0.88],
], { fill: GRAD_SHAFT });
line(-4.26, -0.94, -4.26, 0.94, { width: W_THIN });
// Thread marks on top & bottom
for (let tx = -4.24; tx <= -3.86; tx += 0.06) {
  line(tx, 0.94, tx + 0.03, 0.99, { width: 0.45 });
  line(tx + 0.03, 0.99, tx + 0.06, 0.94, { width: 0.45 });
  line(tx, -0.94, tx + 0.03, -0.99, { width: 0.45 });
  line(tx + 0.03, -0.99, tx + 0.06, -0.94, { width: 0.45 });
}

// Left bearing seat
rect(-3.84, -0.96, 0.96, 1.92, { fill: GRAD_SHAFT });
// Left central shaft half
rect(-2.88, -1.24, 1.96, 2.48, { fill: GRAD_SHAFT });
line(-0.92, -1.38, -0.92, 1.38, { width: W_MAIN });

// Right central shaft half
rect(-0.55, -1.24, 1.96, 2.48, { fill: GRAD_SHAFT });
line(-0.55, -1.38, -0.55, 1.38, { width: W_MAIN });

// Right bearing seat
rect(1.41, -0.96, 0.97, 1.92, { fill: GRAD_SHAFT });
// Retaining spacer / circlip on shaft right of NU bearing
rect(2.38, -1.16, 0.12, 2.32, { fill: C_CAVITY, width: W_MAIN });
// Right shaft end
rect(2.50, -0.96, 1.18, 1.92, { fill: GRAD_SHAFT });
line(3.68, -1.08, 3.68, 1.08, { width: W_MAIN });
line(2.96, -0.96, 2.96, 0.96, { width: W_THIN });

// 3. LEFT HOUSING & CLOSED COVER
// Left closed cover
polygon([
  [-4.82, -1.52], [-4.58, -1.94], [-4.58, -2.84], [-4.50, -2.92],
  [-4.16, -2.92], [-4.16, -2.13], [-4.08, -2.13], [-4.08, -1.86],
  [-4.34, -1.86], [-4.55, -1.60], [-4.55,  1.60], [-4.34,  1.86],
  [-4.08,  1.86], [-4.08,  2.13], [-4.16,  2.13], [-4.16,  2.92],
  [-4.50,  2.92], [-4.58,  2.84], [-4.58,  1.94], [-4.82,  1.52],
], { fill: C_HOUSING });
line(-4.16,  2.13, -4.16,  2.92, { width: W_MAIN });
line(-4.16, -2.13, -4.16, -2.92, { width: W_MAIN });

// Left housing top & bottom body (open cut edge at top/bottom flange)
function drawLeftHousing(ySign) {
  const sy = (y) => ySign * y;
  const pts = [
    [-4.16, sy(2.13)], [-2.88, sy(2.13)], [-2.88, sy(2.24)], [-2.76, sy(2.24)],
    [-2.76, sy(2.13)], [-2.56, sy(2.13)], [-2.56, sy(3.40)], [-3.20, sy(3.40)],
    [-3.26, sy(3.12)], [-3.46, sy(2.98)], [-4.16, sy(2.92)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [-3.20, sy(3.40)], [-3.26, sy(3.12)], [-3.46, sy(2.98)], [-4.16, sy(2.92)],
    [-4.16, sy(2.13)], [-2.88, sy(2.13)], [-2.88, sy(2.24)], [-2.76, sy(2.24)],
    [-2.76, sy(2.13)], [-2.56, sy(2.13)], [-2.56, sy(3.40)],
  ], { stroke: C_INK, width: W_MAIN });
  // Retaining circlip plate at x = -2.88..-2.76
  rect(-2.88, Math.min(sy(1.24), sy(2.24)), 0.12, 1.00, { fill: C_CAVITY, width: W_MAIN });
  line(-2.56, sy(1.24), -2.56, sy(2.13), { width: W_MAIN });
  line(-2.88, sy(1.24), -2.56, sy(1.24), { width: W_MAIN });
  // Bolt axis
  line(-4.78, sy(2.55), -3.70, sy(2.55), { width: W_AXIS });
}
drawLeftHousing( 1);
drawLeftHousing(-1);

// 4. RIGHT HOUSING & COVER WITH SHAFT SEAL
function drawRightHousing(ySign) {
  const sy = (y) => ySign * y;
  const pts = [
    [1.05, sy(2.13)], [1.29, sy(2.13)], [1.29, sy(2.24)], [1.41, sy(2.24)],
    [1.41, sy(2.13)], [2.70, sy(2.13)], [2.70, sy(2.92)], [2.04, sy(2.98)],
    [1.82, sy(3.12)], [1.72, sy(3.40)], [1.05, sy(3.40)],
  ];
  polygon(pts, { fill: C_HOUSING, stroke: null });
  polyline([
    [1.05, sy(3.40)], [1.05, sy(2.13)], [1.29, sy(2.13)], [1.29, sy(2.24)],
    [1.41, sy(2.24)], [1.41, sy(2.13)], [2.70, sy(2.13)], [2.70, sy(2.92)],
    [2.04, sy(2.98)], [1.82, sy(3.12)], [1.72, sy(3.40)],
  ], { stroke: C_INK, width: W_MAIN });
  // Retaining circlip plate at x = 1.29..1.41
  rect(1.29, Math.min(sy(1.24), sy(2.24)), 0.12, 1.00, { fill: C_CAVITY, width: W_MAIN });
  line(1.05, sy(1.24), 1.05, sy(2.13), { width: W_MAIN });
  line(1.05, sy(1.24), 1.41, sy(1.24), { width: W_MAIN });

  // Right cover
  polygon([
    [2.70, sy(2.92)], [3.02, sy(2.92)], [3.08, sy(2.84)], [3.08, sy(1.88)],
    [3.28, sy(1.66)], [3.28, sy(1.10)], [3.14, sy(1.10)], [3.14, sy(1.44)],
    [2.86, sy(1.44)], [2.86, sy(1.62)], [2.66, sy(1.62)], [2.66, sy(1.88)],
    [2.38, sy(1.88)], [2.38, sy(2.13)], [2.70, sy(2.13)],
  ], { fill: C_HOUSING, width: W_MAIN });

  // Green lip seal (x = 2.86..3.14, y = 0.96..1.44)
  polygon([
    [2.86, sy(0.96)], [3.14, sy(0.96)], [3.14, sy(1.44)], [3.02, sy(1.44)],
    [3.02, sy(1.14)], [2.86, sy(1.08)],
  ], { fill: C_SEAL, width: W_THIN });
  // Garter spring dot
  circle(2.93, sy(1.14), 0.06, { fill: C_CAVITY, width: W_THIN });

  // Bolt axis
  line(2.16, sy(2.55), 3.26, sy(2.55), { width: W_AXIS });
}
drawRightHousing( 1);
drawRightHousing(-1);

// 5. LEFT LOCKNUT & LOCK WASHER + DEEP GROOVE BALL BEARING
function drawLeftBearing(ySign) {
  const sy = (y) => ySign * y;
  // Locknut (blue)
  polygon([
    [-4.28, sy(0.96)], [-3.94, sy(0.96)], [-3.94, sy(1.38)],
    [-4.16, sy(1.38)], [-4.16, sy(1.48)], [-4.28, sy(1.48)],
  ], { fill: C_BLUE, width: W_MAIN });
  // Lock washer + bent tab
  rect(-3.94, Math.min(sy(0.96), sy(1.36)), 0.10, 0.40, { fill: C_CAVITY, width: W_THIN });
  polygon([
    [-3.94, sy(1.34)], [-4.10, sy(1.56)], [-4.16, sy(1.50)], [-3.88, sy(1.18)],
  ], { fill: C_CAGE, width: W_THIN });

  // Cage side plates (behind ball)
  rect(-3.76, Math.min(sy(1.30), sy(1.79)), 0.80, 0.49, { fill: C_CAVITY, width: W_THIN });
  rect(-3.72, Math.min(sy(1.36), sy(1.73)), 0.72, 0.37, { fill: C_CAGE, width: W_THIN });

  // Outer ring (y = 1.78..2.13)
  polygon(chamferRectPoly(-3.84, -2.88, Math.min(sy(1.78), sy(2.13)), Math.max(sy(1.78), sy(2.13)), 0.03), {
    fill: C_BLUE, width: W_MAIN,
  });
  // Inner ring (y = 0.96..1.31)
  polygon(chamferRectPoly(-3.84, -2.88, Math.min(sy(0.96), sy(1.31)), Math.max(sy(0.96), sy(1.31)), 0.03), {
    fill: C_BLUE, width: W_MAIN,
  });
  // Ball (centered at -3.36, sy(1.545), r = 0.355)
  circle(-3.36, sy(1.545), 0.355, { fill: GRAD_BALL, width: W_MAIN });
}
drawLeftBearing( 1);
drawLeftBearing(-1);

// 6. RIGHT BEARING: CYLINDRICAL ROLLER BEARING (NU TYPE)
const nuX1 = 1.41, nuX2 = 2.38, nuRibW = 0.17;
const nuR_in = 0.96, nuR_irRace = 1.26, nuR_orRace = 1.79, nuR_out = 2.13, nuRibDepth = 1.66;

function drawRightNUBearing(ySign) {
  const sy = (y) => ySign * y;
  // Cage side bars
  rect(nuX1 + 0.06, Math.min(sy(1.40), sy(1.66)), nuX2 - nuX1 - 0.12, 0.26, { fill: C_CAGE, width: W_THIN });
  // Outer ring with both integral ribs
  polygon([
    [nuX1, sy(nuR_out)], [nuX2, sy(nuR_out)], [nuX2, sy(nuRibDepth)],
    [nuX2 - nuRibW, sy(nuRibDepth)], [nuX2 - nuRibW, sy(nuR_orRace)],
    [nuX1 + nuRibW, sy(nuR_orRace)], [nuX1 + nuRibW, sy(nuRibDepth)],
    [nuX1, sy(nuRibDepth)],
  ], { fill: C_BLUE, width: W_MAIN });
  // Inner ring: flat & ribless
  polygon(chamferRectPoly(nuX1, nuX2, Math.min(sy(nuR_in), sy(nuR_irRace)), Math.max(sy(nuR_in), sy(nuR_irRace)), 0.03), {
    fill: C_BLUE, width: W_MAIN,
  });
  // Cylindrical roller
  const rlX1 = nuX1 + nuRibW + 0.02, rlX2 = nuX2 - nuRibW - 0.02;
  polygon(chamferRectPoly(rlX1, rlX2, Math.min(sy(nuR_irRace), sy(nuR_orRace)), Math.max(sy(nuR_irRace), sy(nuR_orRace)), 0.03), {
    fill: GRAD_ROLLER, width: W_MAIN,
  });
}
drawRightNUBearing( 1);
drawRightNUBearing(-1);

// 7. MAIN CENTERLINE
line(-4.95, 0, -0.78, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });
line(-0.68, 0,  3.84, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });

// 8. OVERLAY ANNOTATIONS (red box, green box, red arrow, red star — NO stray 'gio')
drawRoundedRect(-4.18, 0.72, -2.58, 2.37, 0.28, {
  stroke: C_RED, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});
drawRoundedRect(0.95, 0.62, 2.64, 2.35, 0.28, {
  stroke: C_GREEN, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});
drawRedArrow(3.90, 1.84, 2.46, 1.34);
drawStar(4.28, 2.00, 0.42, 0.16);
  ```)
})
