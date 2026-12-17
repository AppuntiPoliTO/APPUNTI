// Figura js07 — 3ª configurazione (coppia obliqui a X + rulli cilindrici NU)
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 10.1, 0.88cm)
  jsdraw(unit: u, ```js
// Mechanical Assembly Replica — "3 configurazione.png"
const C_HOUSING = "#a4adaf";
const C_CAVITY  = "#dfe4e8";
const C_BLUE    = "#6894c4";
const C_CAGE    = "#7e868d";
const C_RED     = "#e60000";
const C_GREEN   = "#5ce600";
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

// 1. INTERNAL CAVITIES
polygon([
  [-4.57, -1.50], [-4.38, -1.50], [-4.38, -1.65], [-2.35, -1.65],
  [-2.35,  1.65], [-4.38,  1.65], [-4.38,  1.50], [-4.57,  1.50],
], { fill: C_CAVITY, stroke: null });

polygon([
  [1.90, -1.72], [3.26, -1.72], [3.26, 1.72], [1.90, 1.72],
], { fill: C_CAVITY, stroke: null });

// 2. STEPPED SHAFT & HELICAL GEARS
style({ stroke: C_INK, width: W_MAIN, join: "round" });

polygon(chamferRectPoly(-4.38, -4.22, -1.03, 1.03, 0.05), { fill: GRAD_SHAFT });

polygon([
  [-4.22, -0.90], [-4.16, -0.96], [-2.61, -0.96],
  [-2.61,  0.96], [-4.16,  0.96], [-4.22,  0.90],
], { fill: GRAD_SHAFT });
line(-4.16, -0.96, -4.16, 0.96, { width: W_THIN });

rect(-2.61, -1.07, 0.59, 2.14, { fill: GRAD_SHAFT });
rect(-0.78, -1.24, 0.21, 2.48, { fill: GRAD_SHAFT });
rect(1.53, -1.09, 0.64, 2.18, { fill: GRAD_SHAFT });
rect(2.17, -1.00, 0.77, 2.00, { fill: GRAD_SHAFT });

rect(2.94, -1.01, 0.07, 2.02, { fill: C_CAGE, width: W_THIN });
polygon([
  [3.01, -0.98], [3.09, -0.98], [3.14, -0.92],
  [3.14,  0.92], [3.09,  0.98], [3.01,  0.98],
], { fill: GRAD_SHAFT });
line(3.09, -0.98, 3.09, 0.98, { width: W_THIN });

// Gear 1
const g1x1 = -2.02, g1x2 = -0.78, g1r = 2.40, g1c = 0.09;
polygon(chamferRectPoly(g1x1, g1x2, -g1r, g1r, g1c), { fill: GRAD_GEAR });
line(g1x1 + g1c, -g1r, g1x1 + g1c, g1r, { width: W_THIN });
line(g1x2 - g1c, -g1r, g1x2 - g1c, g1r, { width: W_THIN });
line(g1x1,  2.18, g1x2,  2.18, { width: W_THIN });
line(g1x1, -2.18, g1x2, -2.18, { width: W_THIN });
line(g1x1 - 0.10,  2.28, g1x2 + 0.10,  2.28, { width: W_AXIS, dash: "dash-dotted" });
line(g1x1 - 0.10, -2.28, g1x2 + 0.10, -2.28, { width: W_AXIS, dash: "dash-dotted" });
line(g1x1, -0.18, g1x2,  0.04, { width: W_THIN });
line(g1x1, -0.09, g1x2,  0.13, { width: W_THIN });
line(g1x1, -0.01, g1x2,  0.21, { width: W_THIN });

// Gear 2
const g2x1 = -0.57, g2x2 = 1.53, g2r = 1.49, g2c = 0.08;
polygon(chamferRectPoly(g2x1, g2x2, -g2r, g2r, g2c), { fill: GRAD_GEAR });
line(g2x1 + g2c, -g2r, g2x1 + g2c, g2r, { width: W_THIN });
line(g2x2 - g2c, -g2r, g2x2 - g2c, g2r, { width: W_THIN });
line(g2x1,  1.30, g2x2,  1.30, { width: W_THIN });
line(g2x1, -1.30, g2x2, -1.30, { width: W_THIN });
line(g2x1 - 0.10,  1.39, g2x2 + 0.10,  1.39, { width: W_AXIS, dash: "dash-dotted" });
line(g2x1 - 0.10, -1.39, g2x2 + 0.10, -1.39, { width: W_AXIS, dash: "dash-dotted" });
line(g2x1, -0.25, g2x2,  0.10, { width: W_THIN });
line(g2x1, -0.15, g2x2,  0.20, { width: W_THIN });
line(g2x1, -0.07, g2x2,  0.28, { width: W_THIN });

// 3. LEFT HOUSING & COVER
polygon([
  [-4.72, -1.45], [-4.59, -1.65], [-4.59, -2.23], [-4.38, -2.23],
  [-4.38, -1.65], [-4.22, -1.65], [-4.22, -1.44], [-4.43, -1.44],
  [-4.57, -1.30], [-4.57,  1.30], [-4.43,  1.44], [-4.22,  1.44],
  [-4.22,  1.65], [-4.38,  1.65], [-4.38,  2.23], [-4.59,  2.23],
  [-4.59,  1.65], [-4.72,  1.45],
], { fill: C_HOUSING });
line(-4.38,  1.65, -4.38,  2.23, { width: W_MAIN });
line(-4.38, -1.65, -4.38, -2.23, { width: W_MAIN });

const lhTopPts = [
  [-4.38, 1.65], [-2.61, 1.65], [-2.61, 1.74], [-2.50, 1.74],
  [-2.50, 1.65], [-2.35, 1.65], [-2.35, 2.52], [-2.97, 2.52],
  [-2.97, 2.82], [-3.59, 2.82], [-3.59, 2.40], [-3.72, 2.30],
  [-4.38, 2.23],
];
polygon(lhTopPts, { fill: C_HOUSING, stroke: null });
polyline([
  [-3.59, 2.82], [-3.59, 2.40], [-3.72, 2.30], [-4.38, 2.23],
  [-4.38, 1.65], [-2.61, 1.65], [-2.61, 1.74], [-2.50, 1.74],
  [-2.50, 1.65], [-2.35, 1.65], [-2.35, 2.52], [-2.97, 2.52],
  [-2.97, 2.82],
], { stroke: C_INK, width: W_MAIN });

const lhBotPts = [
  [-4.38, -1.65], [-2.61, -1.65], [-2.61, -1.74], [-2.50, -1.74],
  [-2.50, -1.65], [-2.35, -1.65], [-2.35, -2.23], [-2.85, -2.29],
  [-2.97, -2.40], [-2.97, -2.79], [-3.59, -2.79], [-3.59, -2.40],
  [-3.72, -2.30], [-4.38, -2.23],
];
polygon(lhBotPts, { fill: C_HOUSING, stroke: null });
polyline([
  [-3.59, -2.79], [-3.59, -2.40], [-3.72, -2.30], [-4.38, -2.23],
  [-4.38, -1.65], [-2.61, -1.65], [-2.61, -1.74], [-2.50, -1.74],
  [-2.50, -1.65], [-2.35, -1.65], [-2.35, -2.23], [-2.85, -2.29],
  [-2.97, -2.40], [-2.97, -2.79],
], { stroke: C_INK, width: W_MAIN });

rect(-2.61,  1.15, 0.11, 0.59, { fill: C_CAVITY, width: W_MAIN });
rect(-2.61, -1.74, 0.11, 0.59, { fill: C_CAVITY, width: W_MAIN });
line(-2.35,  1.15, -2.35,  1.65, { width: W_MAIN });
line(-2.35, -1.65, -2.35, -1.15, { width: W_MAIN });
line(-2.61,  1.15, -2.35,  1.15, { width: W_MAIN });
line(-2.61, -1.15, -2.35, -1.15, { width: W_MAIN });

polygon([
  [-2.97, 2.52], [-2.43, 2.52], [-2.47, 2.32], [-2.58, 2.24],
  [-2.82, 2.24], [-2.97, 2.38],
], { fill: C_CAVITY, width: W_MAIN });

const ocL_x1 = -2.84, ocL_y1 = 2.36;
const ocL_x2 = -3.41, ocL_y2 = 1.65;
const ocL_ang = Math.atan2(ocL_y2 - ocL_y1, ocL_x2 - ocL_x1);
const ocL_ux = Math.cos(ocL_ang), ocL_uy = Math.sin(ocL_ang);
const ocL_nx = -Math.sin(ocL_ang) * 0.052, ocL_ny = Math.cos(ocL_ang) * 0.052;
polygon([
  [ocL_x1 - 0.05 * ocL_ux + ocL_nx, ocL_y1 - 0.05 * ocL_uy + ocL_ny],
  [ocL_x2 + 0.05 * ocL_ux + ocL_nx, ocL_y2 + 0.05 * ocL_uy + ocL_ny],
  [ocL_x2 + 0.05 * ocL_ux - ocL_nx, ocL_y2 + 0.05 * ocL_uy - ocL_ny],
  [ocL_x1 - 0.05 * ocL_ux - ocL_nx, ocL_y1 - 0.05 * ocL_uy - ocL_ny],
], { fill: C_CAVITY, stroke: null });
line(ocL_x1 + ocL_nx, ocL_y1 + ocL_ny, ocL_x2 + ocL_nx, ocL_y2 + ocL_ny, { width: W_MAIN });
line(ocL_x1 - ocL_nx, ocL_y1 - ocL_ny, ocL_x2 - ocL_nx, ocL_y2 - ocL_ny, { width: W_MAIN });
line(ocL_x1 - 0.08 * ocL_ux, ocL_y1 - 0.08 * ocL_uy,
     ocL_x2 + 0.08 * ocL_ux, ocL_y2 + 0.08 * ocL_uy,
     { width: 0.40, dash: "dash-dotted" });

line(-4.78,  1.98, -3.65,  1.98, { width: W_AXIS });
line(-4.78, -1.98, -3.65, -1.98, { width: W_AXIS });

// 4. RIGHT HOUSING & COVER
polygon([
  [1.90, 1.72], [2.08, 1.72], [2.08, 1.79], [2.17, 1.79],
  [2.17, 1.72], [3.26, 1.72], [3.26, 2.27], [3.08, 2.30],
  [2.95, 2.42], [2.95, 2.97], [2.55, 2.97], [2.55, 2.57],
  [1.90, 2.57],
], { fill: C_HOUSING, stroke: null });
polyline([
  [2.55, 2.97], [2.55, 2.57], [1.90, 2.57], [1.90, 1.72],
  [2.08, 1.72], [2.08, 1.79], [2.17, 1.79], [2.17, 1.72],
  [3.26, 1.72], [3.26, 2.27], [3.08, 2.30], [2.95, 2.42],
  [2.95, 2.97],
], { stroke: C_INK, width: W_MAIN });

polygon([
  [1.90, -1.72], [2.08, -1.72], [2.08, -1.79], [2.17, -1.79],
  [2.17, -1.72], [3.26, -1.72], [3.26, -2.27], [3.08, -2.30],
  [2.95, -2.42], [2.95, -2.79], [2.55, -2.79], [2.55, -2.42],
  [2.42, -2.31], [1.90, -2.26],
], { fill: C_HOUSING, stroke: null });
polyline([
  [2.55, -2.79], [2.55, -2.42], [2.42, -2.31], [1.90, -2.26],
  [1.90, -1.72], [2.08, -1.72], [2.08, -1.79], [2.17, -1.79],
  [2.17, -1.72], [3.26, -1.72], [3.26, -2.27], [3.08, -2.30],
  [2.95, -2.42], [2.95, -2.79],
], { stroke: C_INK, width: W_MAIN });

rect(2.08,  1.13, 0.09, 0.66, { fill: C_CAVITY, width: W_MAIN });
rect(2.08, -1.79, 0.09, 0.66, { fill: C_CAVITY, width: W_MAIN });
line(1.90,  1.13, 1.90,  1.72, { width: W_MAIN });
line(1.90, -1.72, 1.90, -1.13, { width: W_MAIN });
line(1.90,  1.13, 2.17,  1.13, { width: W_MAIN });
line(1.90, -1.13, 2.17, -1.13, { width: W_MAIN });

polygon([
  [3.26, -2.27], [3.43, -2.27], [3.46, -2.22], [3.46,  2.22],
  [3.43,  2.27], [3.26,  2.27], [3.26,  1.72], [3.10,  1.72],
  [3.10,  1.47], [3.26,  1.47], [3.26, -1.47], [3.10, -1.47],
  [3.10, -1.72], [3.26, -1.72],
], { fill: C_HOUSING });
rect(2.94,  1.56, 0.16, 0.16, { fill: C_CAVITY, stroke: null });
rect(2.94, -1.72, 0.16, 0.16, { fill: C_CAVITY, stroke: null });
line(2.94,  1.72, 3.10,  1.72, { width: W_MAIN });
line(2.94, -1.72, 3.10, -1.72, { width: W_MAIN });
line(2.94, -1.56, 3.10, -1.56, { width: W_THIN });

polygon([
  [1.98, 2.57], [2.55, 2.57], [2.55, 2.40], [2.42, 2.28],
  [2.13, 2.28], [2.03, 2.38],
], { fill: C_CAVITY, width: W_MAIN });

const ocR_x1 = 2.46, ocR_y1 = 2.38;
const ocR_x2 = 3.04, ocR_y2 = 1.72;
const ocR_ang = Math.atan2(ocR_y2 - ocR_y1, ocR_x2 - ocR_x1);
const ocR_ux = Math.cos(ocR_ang), ocR_uy = Math.sin(ocR_ang);
const ocR_nx = -Math.sin(ocR_ang) * 0.052, ocR_ny = Math.cos(ocR_ang) * 0.052;
polygon([
  [ocR_x1 - 0.05 * ocR_ux + ocR_nx, ocR_y1 - 0.05 * ocR_uy + ocR_ny],
  [ocR_x2 + 0.06 * ocR_ux + ocR_nx, ocR_y2 + 0.06 * ocR_uy + ocR_ny],
  [ocR_x2 + 0.06 * ocR_ux - ocR_nx, ocR_y2 + 0.06 * ocR_uy - ocR_ny],
  [ocR_x1 - 0.05 * ocR_ux - ocR_nx, ocR_y1 - 0.05 * ocR_uy - ocR_ny],
], { fill: C_CAVITY, stroke: null });
line(ocR_x1 + ocR_nx, ocR_y1 + ocR_ny, ocR_x2 + ocR_nx, ocR_y2 + ocR_ny, { width: W_MAIN });
line(ocR_x1 - ocR_nx, ocR_y1 - ocR_ny, ocR_x2 - ocR_nx, ocR_y2 - ocR_ny, { width: W_MAIN });
line(ocR_x1 - 0.08 * ocR_ux, ocR_y1 - 0.08 * ocR_uy,
     ocR_x2 + 0.08 * ocR_ux, ocR_y2 + 0.08 * ocR_uy,
     { width: 0.40, dash: "dash-dotted" });

line(2.45,  1.98, 3.55,  1.98, { width: W_AXIS });
line(2.45, -1.98, 3.55, -1.98, { width: W_AXIS });

// 5. LEFT BEARING PAIR: TAPERED ROLLER BEARINGS (X)
const xMidL = -3.415;
const xOutL = -4.22, xGapL = -3.60;
const rBoreL = 0.96, rHousingL = 1.65;
const tiltDeg = 13.0;
const tRad = rad(tiltDeg);
const ux = Math.cos(tRad), uy = Math.sin(tRad);
const nx = -Math.sin(tRad), ny = Math.cos(tRad);
const rCx = -3.88, rCy = 1.335;
const rL = 0.53, rH = 0.34;

function lineY(px, py, dx, dy, x) { return py + (dy / dx) * (x - px); }
const topContactX = rCx + 0.5 * rH * nx;
const topContactY = rCy + 0.5 * rH * ny;
const botContactX = rCx - 0.5 * rH * nx;
const botContactY = rCy - 0.5 * rH * ny;

function drawTaperedBearingHalf(sideSign, ySign) {
  const mapX = (x) => (sideSign < 0 ? x : 2 * xMidL - x);
  const mapY = (y) => ySign * y;
  const pt = (x, y) => [mapX(x), mapY(y)];

  const cageTab1 = [
    pt(rCx - 0.54 * rL * ux - 0.30 * rH * nx, rCy - 0.54 * rL * uy - 0.30 * rH * ny),
    pt(rCx - 0.45 * rL * ux - 0.30 * rH * nx, rCy - 0.45 * rL * uy - 0.30 * rH * ny),
    pt(rCx - 0.45 * rL * ux + 0.30 * rH * nx, rCy - 0.45 * rL * uy + 0.30 * rH * ny),
    pt(rCx - 0.54 * rL * ux + 0.30 * rH * nx, rCy - 0.54 * rL * uy + 0.30 * rH * ny),
  ];
  const cageTab2 = [
    pt(rCx + 0.45 * rL * ux - 0.30 * rH * nx, rCy + 0.45 * rL * uy - 0.30 * rH * ny),
    pt(rCx + 0.54 * rL * ux - 0.30 * rH * nx, rCy + 0.54 * rL * uy - 0.30 * rH * ny),
    pt(rCx + 0.54 * rL * ux + 0.30 * rH * nx, rCy + 0.54 * rL * uy + 0.30 * rH * ny),
    pt(rCx + 0.45 * rL * ux + 0.30 * rH * nx, rCy + 0.45 * rL * uy + 0.30 * rH * ny),
  ];
  polygon(cageTab1, { fill: C_CAGE, width: W_THIN });
  polygon(cageTab2, { fill: C_CAGE, width: W_THIN });

  const yOR_outer = lineY(topContactX, topContactY, ux, uy, xOutL);
  const yOR_inner = lineY(topContactX, topContactY, ux, uy, xGapL);
  polygon([
    pt(xOutL, rHousingL), pt(xGapL, rHousingL),
    pt(xGapL, yOR_inner), pt(xOutL, yOR_outer),
  ], { fill: C_BLUE, width: W_MAIN });

  const xRibOuter = -4.13, xRibCenter = -3.60;
  const yIR_atOuter = lineY(botContactX, botContactY, ux, uy, xRibOuter);
  const yIR_atCenter = lineY(botContactX, botContactY, ux, uy, xRibCenter);
  polygon([
    pt(xOutL, rBoreL), pt(xMidL, rBoreL), pt(xMidL, 1.30),
    pt(xRibCenter, 1.30), pt(xRibCenter, yIR_atCenter),
    pt(xRibOuter, yIR_atOuter), pt(xRibOuter, yIR_atOuter + 0.05),
    pt(xOutL, yIR_atOuter + 0.05),
  ], { fill: C_BLUE, width: W_MAIN });

  const rollerPts = [
    pt(rCx - 0.5 * rL * ux - 0.5 * rH * nx, rCy - 0.5 * rL * uy - 0.5 * rH * ny),
    pt(rCx + 0.5 * rL * ux - 0.5 * rH * nx, rCy + 0.5 * rL * uy - 0.5 * rH * ny),
    pt(rCx + 0.5 * rL * ux + 0.5 * rH * nx, rCy + 0.5 * rL * uy + 0.5 * rH * ny),
    pt(rCx - 0.5 * rL * ux + 0.5 * rH * nx, rCy - 0.5 * rL * uy + 0.5 * rH * ny),
  ];
  polygon(rollerPts, { fill: GRAD_ROLLER, width: W_MAIN });
}

drawTaperedBearingHalf(-1,  1);
drawTaperedBearingHalf( 1,  1);
drawTaperedBearingHalf(-1, -1);
drawTaperedBearingHalf( 1, -1);

const xHitL = rCx + rCy * Math.tan(tRad);
const xHitR = 2 * xMidL - xHitL;
line(rCx,  rCy, xHitL, 0, { width: W_THIN });
line(rCx, -rCy, xHitL, 0, { width: W_THIN });
line(2 * xMidL - rCx,  rCy, xHitR, 0, { width: W_THIN });
line(2 * xMidL - rCx, -rCy, xHitR, 0, { width: W_THIN });

// 6. RIGHT BEARING: CYLINDRICAL ROLLER BEARING (NU)
const nuX1 = 2.17, nuX2 = 2.94, nuRibW = 0.095;
const nuR_in = 1.00, nuR_irRace = 1.14, nuR_orRace = 1.59, nuR_out = 1.72, nuRibDepth = 1.50;

function drawNUBearingHalf(ySign) {
  const my = (y) => ySign * y;
  rect(nuX1 + 0.05, Math.min(my(1.24), my(1.48)), nuX2 - nuX1 - 0.10, 0.24, { fill: C_CAGE, width: W_THIN });
  polygon([
    [nuX1, my(nuR_out)], [nuX2, my(nuR_out)], [nuX2, my(nuRibDepth)],
    [nuX2 - nuRibW, my(nuRibDepth)], [nuX2 - nuRibW, my(nuR_orRace)],
    [nuX1 + nuRibW, my(nuR_orRace)], [nuX1 + nuRibW, my(nuRibDepth)],
    [nuX1, my(nuRibDepth)],
  ], { fill: C_BLUE, width: W_MAIN });
  const irC = 0.03;
  polygon([
    [nuX1 + irC, my(nuR_in)], [nuX2 - irC, my(nuR_in)],
    [nuX2, my(nuR_in + irC)], [nuX2, my(nuR_irRace - irC)],
    [nuX2 - irC, my(nuR_irRace)], [nuX1 + irC, my(nuR_irRace)],
    [nuX1, my(nuR_irRace - irC)], [nuX1, my(nuR_in + irC)],
  ], { fill: C_BLUE, width: W_MAIN });
  const rlX1 = nuX1 + nuRibW + 0.015, rlX2 = nuX2 - nuRibW - 0.015;
  const yBot = Math.min(my(nuR_irRace), my(nuR_orRace));
  const yTop = Math.max(my(nuR_irRace), my(nuR_orRace));
  polygon(chamferRectPoly(rlX1, rlX2, yBot, yTop, 0.025), { fill: GRAD_ROLLER, width: W_MAIN });
}
drawNUBearingHalf( 1);
drawNUBearingHalf(-1);

// 7. CENTERLINES
line(-4.88, 0, 3.62, 0, { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });
line(-4.52, -0.62, -3.44, -0.62, { stroke: C_INK, width: W_AXIS });

// 8. OVERLAY ANNOTATIONS
drawRoundedRect(-4.50, 0.74, -2.20, 2.03, 0.24, {
  stroke: C_RED, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});
drawRoundedRect(1.82, 0.55, 3.35, 2.19, 0.24, {
  stroke: C_GREEN, fill: null, width: 1.9, dash: [9, 5], cap: "round",
});

const ax1 = 4.24, ay1 = 1.62, ax2 = 2.86, ay2 = 1.17;
const aAng = Math.atan2(ay2 - ay1, ax2 - ax1);
const headL = 0.36, headSpread = rad(26);
line(ax1, ay1, ax2, ay2, { stroke: C_RED, width: 2.8, cap: "round" });
polyline([
  [ax2 - headL * Math.cos(aAng - headSpread), ay2 - headL * Math.sin(aAng - headSpread)],
  [ax2, ay2],
  [ax2 - headL * Math.cos(aAng + headSpread), ay2 - headL * Math.sin(aAng + headSpread)],
], { stroke: C_RED, width: 2.8, cap: "round", join: "round" });

const stCx = 4.57, stCy = 1.80, stR = 0.40, stInner = 0.155;
const starPts = [];
for (let i = 0; i < 10; i++) {
  const ang = rad(90 + i * 36);
  const rr = (i % 2 === 0) ? stR : stInner;
  starPts.push([stCx + rr * Math.cos(ang), stCy + rr * Math.sin(ang)]);
}
polygon(starPts, { fill: "#ffffff", stroke: C_RED, width: 0.9, join: "miter" });
  ```)
})
