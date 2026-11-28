// Figura js04 — Movimento assiale entro il cuscinetto e tra cuscinetto e alloggiamento
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 9.8, 0.88cm)
  jsdraw(unit: u, ```js
// Axial displacement: Left = inside bearing (NU + needle/CARB) | Right = between outer ring and housing (ball + spherical roller)
const C_HOUS  = "#b7bdc2";
const C_RING  = "#c4c9ce";
const C_BORE  = "#e6e8ea";
const C_ROLL  = "#5a6066";
const C_RED   = "#e60000";
const C_INK   = "#111111";

const W_MAIN = 0.70;
const W_THIN = 0.45;
const W_AXIS = 0.48;

function drawDimS(x1, x2, y, lblX) {
  // Opposing outside arrows measuring clearance S between x1 and x2
  const hl = 0.16, hh = 0.055;
  line(x1 - 0.34, y, x1, y, { stroke: C_INK, width: 0.55 });
  line(x2, y, x2 + 0.34, y, { stroke: C_INK, width: 0.55 });
  polygon([[x1, y], [x1 - hl, y + hh], [x1 - hl, y - hh]], { fill: C_INK, stroke: null });
  polygon([[x2, y], [x2 + hl, y + hh], [x2 + hl, y - hh]], { fill: C_INK, stroke: null });
  label("S", lblX, y + 0.14, { anchor: "center", size: 8.5 });
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// =========================================================================
// LEFT PAIR: MOVIMENTO ASSIALE ENTRO IL CUSCINETTO
// =========================================================================
label("Movimento assiale", -4.55, 2.86, { anchor: "west", size: 8 });
label("entro il cuscinetto", -4.55, 2.52, { anchor: "west", size: 8 });

// --- Bearing 1: NU Cylindrical Roller Bearing (x = -4.84 .. -3.86) ---
// Displaced inner ring shifted slightly left (x = -4.86 .. -3.98), gap S at right (-3.98 .. -3.86)!
rect(-4.84, -1.06, 0.88, 2.12, { fill: C_BORE, width: W_MAIN });
line(-4.84,  0.86, -3.96,  0.86, { width: W_MAIN });
line(-4.84, -0.86, -3.96, -0.86, { width: W_MAIN });
for (const ys of [1, -1]) {
  // Outer ring with two ribs (x = -4.78 .. -3.86)
  polygon([
    [-4.78, ys * 1.78], [-3.86, ys * 1.78], [-3.86, ys * 1.12], [-4.02, ys * 1.12],
    [-4.02, ys * 1.56], [-4.62, ys * 1.56], [-4.62, ys * 1.12], [-4.78, ys * 1.12],
  ], { fill: C_RING, width: W_MAIN });
  // Roller
  rect(-4.60, Math.min(ys * 1.08, ys * 1.56), 0.56, 0.48, { fill: C_ROLL, width: W_MAIN });
  // Inner ring (flat, ribless, shifted left)
  rect(-4.84, Math.min(ys * 0.86, ys * 1.06), 0.88, 0.20, { fill: C_RING, width: W_MAIN });
  // RED sliding interface line between roller and inner ring!
  line(-4.84, ys * 1.08, -3.96, ys * 1.08, { stroke: C_RED, width: 1.5 });
}
line(-4.96, 0, -3.72, 0, { width: W_AXIS, dash: "dash-dotted" });
// Dimension S on right side of Bearing 1
line(-3.96, 0.86, -3.96, 0.36, { width: W_THIN });
line(-3.86, 1.12, -3.86, 0.36, { width: W_THIN });
drawDimS(-3.96, -3.86, 0.50, -3.48);

// --- Bearing 2: Wide Needle / Cylindrical Roller Bearing (x = -3.12 .. -1.56) ---
// Inner ring shifted left (-3.12 .. -1.66), gap S (-1.66 .. -1.56)
rect(-3.12, -1.34, 1.46, 2.68, { fill: C_BORE, width: W_MAIN });
line(-3.12,  1.16, -1.66,  1.16, { width: W_MAIN });
line(-3.12, -1.16, -1.66, -1.16, { width: W_MAIN });
for (const ys of [1, -1]) {
  // Outer ring with center lubrication hole & two ribs
  polygon([
    [-3.02, ys * 1.78], [-1.56, ys * 1.78], [-1.56, ys * 1.42], [-1.72, ys * 1.42],
    [-1.72, ys * 1.56], [-2.86, ys * 1.56], [-2.86, ys * 1.42], [-3.02, ys * 1.42],
  ], { fill: C_RING, width: W_MAIN });
  // Roller
  rect(-2.84, Math.min(ys * 1.36, ys * 1.56), 1.10, 0.20, { fill: C_ROLL, width: W_MAIN });
  // Inner ring (flat, ribless)
  rect(-3.12, Math.min(ys * 1.16, ys * 1.34), 1.46, 0.18, { fill: C_RING, width: W_MAIN });
  // RED sliding interface line!
  line(-3.10, ys * 1.35, -1.68, ys * 1.35, { stroke: C_RED, width: 1.5 });
}
line(-3.24, 0, -1.42, 0, { width: W_AXIS, dash: "dash-dotted" });
line(-1.66, 1.16, -1.66, 0.36, { width: W_THIN });
line(-1.56, 1.42, -1.56, 0.36, { width: W_THIN });
drawDimS(-1.66, -1.56, 0.50, -1.18);

// =========================================================================
// RIGHT PAIR: MOVIMENTO ASSIALE TRA CUSCINETTO E ALLOGGIAMENTO
// =========================================================================
label("Movimento assiale tra", 0.66, 2.86, { anchor: "west", size: 8 });
label("cuscinetto e alloggiamento", 0.66, 2.52, { anchor: "west", size: 8 });

// --- Bearing 3: Deep Groove Ball Bearing sliding in housing (x = 0.06 .. 0.98) ---
for (const ys of [1, -1]) {
  // Housing top/bottom U-block with generous axial clearance on both sides of bearing!
  polygon([
    [-0.72, ys * 1.16], [-0.36, ys * 1.16], [-0.36, ys * 1.78], [1.40, ys * 1.78],
    [1.40, ys * 1.16], [1.74, ys * 1.16], [1.74, ys * 2.22], [-0.72, ys * 2.22],
  ], { fill: C_HOUS, stroke: null });
  polyline([
    [-0.36, ys * 2.22], [-0.36, ys * 1.78], [1.40, ys * 1.78], [1.40, ys * 2.22],
  ], { stroke: C_INK, width: W_MAIN });
  // Clearance pockets (light gray) left & right of outer ring
  rect(-0.22, Math.min(ys * 1.16, ys * 1.78), 0.28, 0.62, { fill: C_BORE, width: W_THIN });
  rect( 0.98, Math.min(ys * 1.16, ys * 1.78), 0.26, 0.62, { fill: C_BORE, width: W_THIN });
  // RED sliding interface line between outer ring and housing bore!
  line(-0.22, ys * 1.77, 1.24, ys * 1.77, { stroke: C_RED, width: 1.5 });
}
// Bearing 3 bore & rings
rect(0.06, -0.86, 0.92, 1.72, { fill: C_BORE, width: W_MAIN });
for (const ys of [1, -1]) {
  rect(0.06, Math.min(ys * 1.54, ys * 1.76), 0.92, 0.22, { fill: C_RING, width: W_MAIN });
  rect(0.06, Math.min(ys * 0.86, ys * 1.10), 0.92, 0.24, { fill: C_RING, width: W_MAIN });
  circle(0.52, ys * 1.32, 0.27, { fill: C_ROLL, width: W_MAIN });
}
line(-0.56, 0, 1.66, 0, { width: W_AXIS, dash: "dash-dotted" });
line(0.98, 1.16, 0.98, 0.30, { width: W_THIN });
line(1.24, 1.16, 1.24, 0.30, { width: W_THIN });
drawDimS(0.98, 1.24, 0.44, 1.11);

// --- Bearing 4: Spherical Roller Bearing sliding in housing (x = 2.58 .. 3.74) ---
for (const ys of [1, -1]) {
  polygon([
    [1.82, ys * 1.12], [2.16, ys * 1.12], [2.16, ys * 1.78], [4.16, ys * 1.78],
    [4.16, ys * 1.12], [4.52, ys * 1.12], [4.52, ys * 2.22], [1.82, ys * 2.22],
  ], { fill: C_HOUS, stroke: null });
  polyline([
    [2.16, ys * 2.22], [2.16, ys * 1.78], [4.16, ys * 1.78], [4.16, ys * 2.22],
  ], { stroke: C_INK, width: W_MAIN });
  rect(2.34, Math.min(ys * 1.12, ys * 1.78), 0.24, 0.66, { fill: C_BORE, width: W_THIN });
  rect(3.74, Math.min(ys * 1.12, ys * 1.78), 0.26, 0.66, { fill: C_BORE, width: W_THIN });
  // RED sliding interface line!
  line(2.34, ys * 1.77, 4.00, ys * 1.77, { stroke: C_RED, width: 1.5 });
}
rect(2.58, -0.88, 1.16, 1.76, { fill: C_BORE, width: W_MAIN });
const sXm = 3.16;
for (const ys of [1, -1]) {
  const pOR = path({ fill: C_RING, stroke: C_INK, width: W_MAIN });
  pOR.moveTo(2.58, ys * 1.76).lineTo(3.74, ys * 1.76).lineTo(3.74, ys * 1.52)
     .quadTo(sXm, ys * 1.66, 2.58, ys * 1.52).close();
  polygon([
    [2.58, ys * 0.88], [3.74, ys * 0.88], [3.74, ys * 1.06], [sXm, ys * 1.18], [2.58, ys * 1.06],
  ], { fill: C_RING, width: W_MAIN });
  // Two tilted barrel rollers
  for (const side of [-1, 1]) {
    const rcx = sXm + side * 0.27, rcy = ys * 1.35;
    const tilt = -side * ys * 14, tr = rad(tilt);
    const ux = Math.cos(tr), uy = Math.sin(tr), nx = -Math.sin(tr), ny = Math.cos(tr);
    const L = 0.44, H = 0.42;
    const pt = (u, v) => [rcx + u * ux + v * nx, rcy + u * uy + v * ny];
    polygon([pt(-L/2, -H/2), pt(L/2, -H/2), pt(L/2, H/2), pt(-L/2, H/2)], {
      fill: C_ROLL, width: W_MAIN,
    });
  }
}
line(1.94, 0, 4.44, 0, { width: W_AXIS, dash: "dash-dotted" });
line(3.74, 1.12, 3.74, 0.30, { width: W_THIN });
line(4.00, 1.12, 4.00, 0.30, { width: W_THIN });
drawDimS(3.74, 4.00, 0.44, 3.87);
  ```)
})
