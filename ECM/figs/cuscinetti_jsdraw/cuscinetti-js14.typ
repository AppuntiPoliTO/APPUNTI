// Figura js14 — Dettaglio raggi di raccordo e collare distanziale
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width * 0.95 / 9.4, 0.82cm)
  jsdraw(unit: u, ```js
// Fillet radii r_1..r_4, spacer collar (collare distanziale) with red oval, and magnified chamfer clearance detail
const C_HOUSING = "#a4adaf";
const C_CAVITY  = "#dfe4e8";
const C_BLUE    = "#6894c4";
const C_LBLUE   = "#95b4d6";
const C_RED     = "#e60000";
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
const W_AXIS = 0.50;

function dimArrow(x1, y1, x2, y2) {
  line(x1, y1, x2, y2, { stroke: C_INK, width: 0.55 });
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const hl = 0.13, sp = rad(22);
  polygon([
    [x2, y2],
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { fill: C_INK, stroke: null });
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// =========================================================================
// 1. TOP-LEFT: BEARING CHAMFER RADII DIAGRAM (r_1min/r_3min .. r_2max/r_4max)
// =========================================================================
// Corner square: x = -4.60 .. -2.36, y = -0.68 .. 1.54
// Light blue region (minimum chamfer tolerance band)
const pMin = path({ fill: C_LBLUE, stroke: C_INK, width: W_MAIN });
pMin.moveTo(-4.60, 1.54)
    .lineTo(-2.36, 1.54)
    .lineTo(-2.36, 0.08)
    .quadTo(-2.46, -0.58, -3.28, -0.68)
    .lineTo(-4.60, -0.68)
    .close();

// Darker blue region (maximum chamfer envelope)
const pMax = path({ fill: C_BLUE, stroke: C_INK, width: W_MAIN });
pMax.moveTo(-4.60, 1.54)
    .lineTo(-2.36, 1.54)
    .lineTo(-2.36, 0.78)
    .quadTo(-2.82, -0.34, -4.50, -0.68)
    .lineTo(-4.60, -0.68)
    .close();

// Reference corner dashed/thin box lines
line(-3.28, -0.68, -2.36, -0.68, { width: W_THIN });
line(-2.36, -0.68, -2.36, 0.08, { width: W_THIN });

// Vertical dimension lines on right (r_1min/r_3min and r_1max/r_3max)
line(-2.36,  0.08, -2.06,  0.08, { width: W_THIN });
line(-2.36,  0.78, -1.72,  0.78, { width: W_THIN });
line(-2.36, -0.68, -1.72, -0.68, { width: W_THIN });

dimArrow(-2.12, -0.04, -2.12,  0.08);
dimArrow(-2.12, -0.56, -2.12, -0.68);
label("$r_(1\"min\")$", -2.12, -0.26, { anchor: "center", size: 6.5, angle: 90 });
label("$r_(3\"min\")$", -1.96, -0.26, { anchor: "center", size: 6.5, angle: 90 });

dimArrow(-1.78, 0.42, -1.78,  0.78);
dimArrow(-1.78, -0.26, -1.78, -0.68);
label("$r_(1\"max\")$", -1.80, 0.08, { anchor: "center", size: 6.5, angle: 90 });
label("$r_(3\"max\")$", -1.64, 0.08, { anchor: "center", size: 6.5, angle: 90 });

// Horizontal dimension lines at bottom (r_2min/r_4min and r_2max/r_4max)
line(-4.50, -0.68, -4.50, -1.26, { width: W_THIN });
line(-3.28, -0.68, -3.28, -1.00, { width: W_THIN });
line(-2.36, -0.68, -2.36, -1.26, { width: W_THIN });

dimArrow(-3.04, -0.94, -3.28, -0.94);
dimArrow(-2.60, -0.94, -2.36, -0.94);
label("$r_(2\"min\")$", -2.82, -0.88, { anchor: "center", size: 6.5 });
label("$r_(4\"min\")$", -2.82, -1.04, { anchor: "center", size: 6.5 });

dimArrow(-3.68, -1.20, -4.50, -1.20);
dimArrow(-3.12, -1.20, -2.36, -1.20);
label("$r_(2\"max\")$", -3.40, -1.14, { anchor: "center", size: 6.5 });
label("$r_(4\"max\")$", -3.40, -1.30, { anchor: "center", size: 6.5 });

// =========================================================================
// 2. TOP-RIGHT: COLLARE DISTANZIALE + RED OVAL (x = 0.65 .. 3.80, y = -1.4 .. 1.8)
// =========================================================================
// Stepped shaft with large fillet at x = 2.00 .. 2.56
const pShaft = path({ fill: GRAD_SHAFT, stroke: C_INK, width: W_MAIN });
pShaft.moveTo(0.66, -1.38)
      .lineTo(3.78, -1.38)
      .lineTo(3.78,  0.90)
      .lineTo(2.56,  0.90)
      .lineTo(2.56,  0.70)
      .quadTo(2.36, 0.52, 1.90, 0.52)
      .lineTo(0.66,  0.52)
      .close();
line(2.56, -1.38, 2.56, 0.90, { width: W_MAIN });
line(0.56, -1.38, 3.86, -1.38, { width: W_AXIS, dash: "dash-dotted" });

// Spacer collar ("collare distanziale") bridging the large shaft fillet
polygon([
  [1.66, 0.66], [2.36, 0.66], [2.56, 0.78], [2.56, 0.90], [3.78, 0.90],
  [3.78, 1.16], [3.40, 1.16], [3.40, 1.56], [3.10, 1.56], [3.10, 1.16],
  [2.32, 1.16], [2.24, 0.96], [1.66, 0.78],
], { fill: C_HOUSING, width: W_MAIN });

// Tapered roller bearing on left of collar (x = 0.66 .. 1.66) — flush raceways!
const tRad = rad(-14);
const ux = Math.cos(tRad), uy = Math.sin(tRad);
const nx = -Math.sin(tRad), ny = Math.cos(tRad);
const rCx = 1.16, rCy = 1.18, rL = 0.78, rH = 0.36;
const pt = (a, b) => [rCx + a * ux + b * nx, rCy + a * uy + b * ny];
const lineY = (px, py, x) => py + (uy / ux) * (x - px);
const topC = pt(0, rH / 2), botC = pt(0, -rH / 2);
polygon([
  [0.66, 1.72], [1.66, 1.72],
  [1.66, lineY(topC[0], topC[1], 1.66)],
  [0.66, lineY(topC[0], topC[1], 0.66)],
], { fill: C_BLUE, width: W_MAIN });
polygon([
  [0.66, 0.52], [1.66, 0.52], [1.66, 0.84], [1.52, 0.84],
  [1.52, lineY(botC[0], botC[1], 1.52)],
  [0.78, lineY(botC[0], botC[1], 0.78)],
  [0.78, lineY(botC[0], botC[1], 0.78) + 0.06],
  [0.66, lineY(botC[0], botC[1], 0.78) + 0.06],
], { fill: C_BLUE, width: W_MAIN });
polygon([
  pt(-rL/2, -rH/2), pt(rL/2, -rH/2), pt(rL/2, rH/2), pt(-rL/2, rH/2),
], { fill: GRAD_ROLLER, width: W_MAIN });

// Red highlight oval around collar-fillet clearance
ellipse(2.06, 0.66, 1.02, 0.36, { stroke: C_RED, fill: null, width: 1.5 });

label("collare distanziale", 3.16, 1.98, { anchor: "center", size: 8 });
dimArrow(2.94, 1.82, 2.82, 1.16);

// =========================================================================
// 3. BOTTOM: OVERVIEW BEARING + MAGNIFIED CIRCULAR DETAIL
// =========================================================================
// Small overview (x = -2.44 .. -1.08, y = -3.80 .. -2.20)
rect(-2.44, -3.80, 1.04, 0.54, { fill: GRAD_SHAFT });
rect(-1.40, -3.80, 0.32, 0.74, { fill: GRAD_SHAFT });
line(-2.48, -3.80, -1.04, -3.80, { width: W_AXIS, dash: "dash-dotted" });
polygon([
  [-2.20, -2.24], [-1.40, -2.24], [-1.40, -2.60], [-1.54, -2.60],
  [-1.54, -2.50], [-2.06, -2.50], [-2.06, -2.60], [-2.20, -2.60],
], { fill: C_BLUE, width: W_MAIN });
polygon([
  [-2.14, -3.26], [-1.46, -3.26], [-1.40, -3.20], [-1.40, -3.02],
  [-2.20, -3.02], [-2.20, -3.20],
], { fill: C_BLUE, width: W_MAIN });
rect(-2.04, -3.02, 0.48, 0.52, { fill: GRAD_ROLLER, width: W_MAIN });
circle(-1.42, -3.02, 0.28, { stroke: C_INK, fill: null, width: 0.65 });
line(-1.14, -3.02, -0.68, -3.02, { stroke: C_INK, width: 1.4 });
polygon([[-0.74, -2.93], [-0.58, -3.02], [-0.74, -3.11]], { fill: C_INK, stroke: null });

// Large magnified circle (center (0.60, -3.08), radius 1.22) using deterministic sampled circle arcs!
const mCx = 0.60, mCy = -3.08, mR = 1.22;
function arcPts(degStart, degEnd, n) {
  const out = [];
  for (let i = 0; i <= n; i++) {
    const a = rad(degStart + (degEnd - degStart) * (i / n));
    out.push([mCx + mR * Math.cos(a), mCy + mR * Math.sin(a)]);
  }
  return out;
}

// White base disk
circle(mCx, mCy, mR, { fill: "#ffffff", stroke: null });

// 1) Lower shaft & right shoulder (bottom-right half: arc from +12 deg down to -135 deg)
const shaftPoly = [
  [-0.26, -3.94], [0.56, -3.94], [0.56, -3.24], [0.76, -3.24],
  [0.88, -3.12], [0.96, -2.84], [1.79, -2.84],
  ...arcPts(11, -135, 36),
];
polygon(shaftPoly, { fill: GRAD_SHAFT, stroke: C_INK, width: W_MAIN });

// 2) Relief undercut shaded area on right shoulder
polygon([
  [0.56, -3.24], [0.80, -3.24], [0.94, -2.84], [1.66, -2.84],
  [1.56, -3.20], [1.26, -3.40], [0.96, -3.36], [0.76, -3.44], [0.56, -3.38],
], { fill: C_HOUSING, stroke: C_INK, width: W_THIN });

// 3) Upper vertical shoulder rising to top edge (arc from +64 deg to +152 deg)
const wallPoly = [
  [0.56, -2.54], [0.56, -3.24], [0.78, -3.20], [0.90, -2.84], [1.13, -1.98],
  ...arcPts(64, 152, 24),
  [-0.48, -2.54],
];
polygon(wallPoly, { fill: GRAD_SHAFT, stroke: C_INK, width: W_MAIN });

// 4) Light gray air-gap pocket at chamfer corners (behind blue ring)
polygon([
  [-0.48, -2.54], [0.56, -2.54], [0.56, -3.94], [-0.26, -3.94],
  ...arcPts(-135, -208, 16),
], { fill: C_CAVITY, stroke: C_INK, width: W_THIN });

// 5) Bearing inner ring corner (BLUE, strictly on LEFT half: arc from 152 deg CCW to 225 deg = -135 deg!)
const ringPoly = [
  [-0.48, -2.54], [0.06, -2.54], [0.46, -2.72], [0.56, -2.86],
  [0.56, -3.56], [0.46, -3.78], [0.20, -3.94],
  ...arcPts(225, 152, 24),
];
polygon(ringPoly, { fill: C_BLUE, stroke: C_INK, width: W_MAIN });

// Crisp outer border of magnifier circle
circle(mCx, mCy, mR, { fill: null, stroke: C_INK, width: 0.9 });
line(-0.56, -1.78, 0.26, -2.38, { stroke: C_INK, width: 0.6 });
  ```)
})
