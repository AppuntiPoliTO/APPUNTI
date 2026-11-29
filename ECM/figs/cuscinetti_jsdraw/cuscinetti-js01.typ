// Figura js01 — Spaccato assonometrico di cuscinetto radiale a sfere con nomenclature e quote
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 10.6, 0.84cm)
  jsdraw(unit: u, ```js
// Axonometric cutaway technical illustration of a deep-groove radial ball bearing with Italian callouts
const C_INK   = "#111111";
const C_FACE  = "#eef1f4";
const C_LIGHT = "#d6dce2";
const C_MID   = "#9ea6ae";
const C_DARK  = "#5a626a";

const GRAD_METAL_V = linearGradient(
  ["#586068", "#a8b0b8", "#f4f7fa", "#cfd6dc", "#7a828a", "#4e565e", "#9aa2aa"],
  { angle: -90 }
);
const GRAD_BORE = linearGradient(
  ["#3e444a", "#6e767e", "#cfd6dc", "#f2f5f8", "#aeb6be", "#646c74", "#444a50"],
  { angle: -90 }
);
const GRAD_BALL = radialGradient(
  ["#ffffff", "#eef2f6", "#adb6bf", "#606870", "#2c3238"],
  { center: [0.36, 0.66], radius: 0.62 }
);
const GRAD_CUT = linearGradient(
  ["#f5f7f9", "#e3e7eb", "#edf0f3"],
  { angle: 45 }
);

const W_MAIN = 0.72;
const W_THIN = 0.45;

function arrowHead(x1, y1, x2, y2, hl = 0.16) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const sp = rad(20);
  polygon([
    [x2, y2],
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { fill: C_INK, stroke: null });
}

function leader(pts) {
  polyline(pts, { stroke: C_INK, width: 0.55 });
  const n = pts.length;
  arrowHead(pts[n - 2][0], pts[n - 2][1], pts[n - 1][0], pts[n - 1][1], 0.15);
}

function ellArc(cx, cy, rx, ry, d1, d2, n = 28) {
  const pts = [];
  for (let i = 0; i <= n; i++) {
    const a = rad(d1 + (d2 - d1) * (i / n));
    pts.push([cx + rx * Math.cos(a), cy + ry * Math.sin(a)]);
  }
  return pts;
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// Bearing center (cx, cy) = (-0.98, 0.0), thickness dx = 1.14 (left face x=-1.18, right face x=-0.04)
const cxL = -1.16, cxR = -0.02, cy = 0.0;
const rxOut = 0.76, ryOut = 2.86;
const rxMid = 0.60, ryMid = 2.28;
const rxInO = 0.52, ryInO = 1.68;
const rxBore = 0.40, ryBore = 1.24;

// 1. OUTER RING BODY (back/left curved shell from top 90 deg to bottom 270 deg)
const outerShell = [
  ...ellArc(cxL, cy, rxOut, ryOut, 90, 270, 36),
  [cxR, -ryOut],
  ...ellArc(cxR, cy, rxOut, ryOut, 270, 235, 10),
  [cxL, -ryOut + 0.12],
];
polygon([
  ...ellArc(cxL, cy, rxOut, ryOut, 90, 270, 36),
  ...ellArc(cxR, cy, rxOut, ryOut, 270, 90, 36).reverse(),
], { fill: GRAD_METAL_V, stroke: C_INK, width: W_MAIN });

// Outer ring front/left annular face (ring between ryOut and ryMid)
polygon([
  ...ellArc(cxL, cy, rxOut, ryOut, 95, 265, 32),
  ...ellArc(cxL, cy, rxMid, ryMid, 265, 95, 32),
], { fill: C_LIGHT, stroke: C_INK, width: W_THIN });

// Outer ring inner raceway groove wall (visible in left-lower interior)
polygon([
  ...ellArc(cxL, cy, rxMid, ryMid, 95, 265, 30),
  ...ellArc(cxR, cy, rxMid, ryMid, 265, 95, 30),
], { fill: C_DARK, stroke: C_INK, width: W_THIN });

// 2. INNER RING BORE & FRONT FACE
// Inner bore cylinder (shaded concave metal inside)
polygon([
  ...ellArc(cxL, cy, rxBore, ryBore, 90, 270, 28),
  ...ellArc(cxR, cy, rxBore, ryBore, 270, 90, 28),
], { fill: GRAD_BORE, stroke: C_INK, width: W_MAIN });

// White/clear bore opening on the right side
ellipse(cxR, cy, rxBore, ryBore, { fill: "#ffffff", stroke: C_INK, width: W_THIN });
// Re-draw metallic back wall of bore visible through opening
polygon([
  ...ellArc(cxL, cy, rxBore, ryBore, 110, 250, 24),
  ...ellArc(cxR, cy, rxBore, ryBore, 250, 110, 24),
], { fill: GRAD_BORE, stroke: C_INK, width: W_THIN });

// Inner ring left annular face ("Facciata dell'anello interno")
polygon([
  ...ellArc(cxL, cy, rxInO, ryInO, 90, 270, 28),
  ...ellArc(cxL, cy, rxBore, ryBore, 270, 90, 28),
], { fill: C_FACE, stroke: C_INK, width: W_THIN });

// Lower-right exposed inner ring raceway ("Pista dell'anello interno" & "Fascia dell'anello interno")
const irTop = [
  [-0.56, -0.18], [0.84, -0.18],
  [0.84, -0.82], [0.58, -1.30], [0.02, -1.68], [-0.98, -1.68],
  [-0.56, -1.24],
];
polygon(irTop, { fill: GRAD_METAL_V, stroke: C_INK, width: W_MAIN });
// Curved raceway trough highlight across exposed inner ring
const pTrough = path({ fill: GRAD_BORE, stroke: C_INK, width: W_THIN });
pTrough.moveTo(-0.24, -0.18).lineTo(0.46, -0.18)
       .quadTo(0.54, -0.78, 0.24, -1.28)
       .lineTo(-0.44, -1.28)
       .quadTo(-0.18, -0.78, -0.24, -0.18).close();
// Cut face of inner ring horizontal step
rect(-0.56, -0.24, 1.40, 0.08, { fill: C_FACE, stroke: C_INK, width: W_THIN });

// 3. LOWER EXPOSED BALLS + PRESSED STEEL CAGE ("Gabbia distanziatrice")
// Secondary background ball at bottom-left
circle(-0.62, -2.04, 0.36, { fill: GRAD_BALL, stroke: C_INK, width: W_THIN });
// Prominent lower-right ball
circle(0.10, -1.78, 0.44, { fill: GRAD_BALL, stroke: C_INK, width: W_MAIN });
// Pressed-steel ribbon cage wrapping around lower ball with rivet tab
const pCage = path({ fill: C_LIGHT, stroke: C_INK, width: W_MAIN });
pCage.moveTo(-0.44, -1.78)
     .quadTo(-0.36, -1.22, 0.14, -1.26)
     .lineTo(0.24, -0.94)
     .lineTo(0.44, -1.04)
     .lineTo(0.40, -1.36)
     .quadTo(0.68, -1.60, 0.56, -1.98)
     .quadTo(0.28, -2.26, -0.16, -2.14)
     .quadTo(0.22, -2.06, 0.36, -1.78)
     .quadTo(0.28, -1.44, -0.14, -1.48)
     .close();
circle(0.28, -1.14, 0.055, { fill: C_DARK, stroke: C_INK, width: W_THIN });

// Lower cutaway outer ring lip ("Anello esterno", "Pista dell'anello esterno", "Fascia dell'anello esterno")
polygon([
  [-1.16, -2.86], [0.44, -2.86], [0.56, -2.54], [0.22, -2.42],
  [-0.14, -2.52], [-0.54, -2.40], [-1.04, -2.62],
], { fill: C_FACE, stroke: C_INK, width: W_MAIN });
line(-0.88, -2.48, 0.24, -2.48, { width: W_THIN });

// 4. TOP CUTAWAY CROSS-SECTION BLOCK (x = -1.18 .. 0.02, y = 1.18 .. 2.86)
// Outer ring upper section (with snap-ring groove at top-right & seal groove at top-left!)
const cutOR = [
  [-1.16, 2.78], [-1.08, 2.86], [-0.08, 2.86], [0.00, 2.78], [0.00, 2.74],
  [0.14, 2.74], [0.14, 2.86], [0.20, 2.86], [0.26, 2.78],
  [0.26, 2.26], [0.02, 2.26], [-0.14, 2.38], [-0.82, 2.38],
  [-0.98, 2.26], [-1.06, 2.26], [-1.06, 2.48], [-1.18, 2.48], [-1.18, 2.26],
  [-1.16, 2.26],
];
// Clean rectangular cutaway for outer ring with exact grooves
polygon([
  [-1.14, 2.86], [0.06, 2.86], [0.06, 2.76], [0.16, 2.76], [0.16, 2.86],
  [0.24, 2.86], [0.30, 2.78], [0.30, 2.30], [0.04, 2.30],
  [-0.92, 2.30], [-1.04, 2.44], [-1.18, 2.44], [-1.18, 2.78],
], { fill: GRAD_CUT, stroke: C_INK, width: W_MAIN });
// Snap-ring triangular groove highlight at top right (x=0.06..0.16)
polygon([[0.06, 2.76], [0.16, 2.76], [0.11, 2.86]], { fill: C_DARK, stroke: C_INK, width: W_THIN });

// Inner ring upper cutaway section (y = 1.18 .. 1.72, with seal notch on left)
polygon([
  [-1.18, 1.24], [-1.12, 1.18], [0.24, 1.18], [0.30, 1.26], [0.30, 1.72],
  [0.02, 1.72], [-0.90, 1.72], [-1.06, 1.62], [-1.18, 1.62],
], { fill: GRAD_CUT, stroke: C_INK, width: W_MAIN });

// Top cutaway ball (prominent shiny chrome sphere!)
circle(-0.44, 2.02, 0.48, { fill: GRAD_BALL, stroke: C_INK, width: W_MAIN });
// Subtle specular arc inside ball
arc(-0.44, 2.02, 0.34, 105, 165, { stroke: "#ffffff", fill: null, width: 1.2, opacity: 0.7 });

// 5. DIMENSION LINES (DE, DI, B)
// Larghezza (B) at top
line(-1.18, 2.94, -1.18, 3.60, { width: W_THIN });
line( 0.30, 2.94,  0.30, 3.60, { width: W_THIN });
line(-1.18, 3.44,  0.30, 3.44, { width: 0.55 });
arrowHead(0.0, 3.44, -1.18, 3.44, 0.14);
arrowHead(-0.5, 3.44, 0.30, 3.44, 0.14);
label("Larghezza (B)", -0.44, 3.62, { anchor: "center", size: 7.2 });

// Diametro esterno (DE) on far left
line(-5.12,  2.86, -1.32,  2.86, { width: W_THIN });
line(-5.12, -2.86, -1.32, -2.86, { width: W_THIN });
line(-4.94,  2.86, -4.94,  1.25, { width: 0.55 });
line(-4.94, -2.86, -4.94, -1.25, { width: 0.55 });
arrowHead(-4.94, 2.0, -4.94,  2.86, 0.16);
arrowHead(-4.94, -2.0, -4.94, -2.86, 0.16);
label("Diametro esterno (DE)", -4.94, 0.0, { anchor: "center", size: 6.4, angle: 90 });

// Diametro interno (DI) on inner left
line(-3.46,  1.18, -1.24,  1.18, { width: W_THIN });
line(-3.46, -1.24, -1.24, -1.24, { width: W_THIN });
line(-3.26,  1.18, -3.26,  0.34, { width: 0.55 });
line(-3.26, -1.24, -3.26, -0.34, { width: 0.55 });
arrowHead(-3.26, 0.5, -3.26,  1.18, 0.15);
arrowHead(-3.26, -0.5, -3.26, -1.24, 0.15);
label("Diametro", -3.26, 0.14, { anchor: "center", size: 6.0 });
label("interno (DI)", -3.26, -0.14, { anchor: "center", size: 6.0 });

// 6. LEFT CALLOUTS
label("Scanalatura per", -2.38, 2.40, { anchor: "east", size: 5.9 });
label("tenuta o schermo", -2.38, 2.14, { anchor: "east", size: 5.9 });
leader([[-2.30, 2.26], [-1.72, 2.26], [-1.14, 2.44]]);

label("Intaglio per", -2.38, 1.76, { anchor: "east", size: 5.9 });
label("tenuta o schermo", -2.38, 1.50, { anchor: "east", size: 5.9 });
leader([[-2.30, 1.66], [-1.22, 1.66]]);

label("Facciata dell'anello", -2.32, -1.78, { anchor: "east", size: 5.9 });
label("interno", -2.32, -2.04, { anchor: "east", size: 5.9 });
leader([[-2.24, -1.78], [-1.20, -1.56]]);

label("Facciata dell'anello", -2.32, -2.48, { anchor: "east", size: 5.9 });
label("esterno", -2.32, -2.74, { anchor: "east", size: 5.9 });
leader([[-2.24, -2.52], [-1.10, -2.74]]);

// 7. RIGHT CALLOUTS
label("Scanalatura di anello di ancoraggio", 1.38, 3.12, { anchor: "west", size: 6.8 });
leader([[1.32, 3.12], [0.11, 3.12], [0.11, 2.86]]);

label("Raccordo", 1.38, 2.58, { anchor: "west", size: 6.8 });
leader([[1.32, 2.58], [0.34, 2.84]]);

label("Spallamenti", 1.38, 2.10, { anchor: "west", size: 6.8 });
leader([[1.32, 2.10], [0.64, 2.10], [0.32, 2.34]]);
leader([[0.64, 2.10], [0.32, 1.68]]);

label("Raccordo", 1.38, 1.12, { anchor: "west", size: 6.8 });
leader([[1.32, 1.12], [0.32, 1.22]]);

label("Pista dell'anello interno", 1.38, 0.56, { anchor: "west", size: 6.8 });
leader([[1.32, 0.56], [0.76, 0.56], [0.12, -0.34]]);

label("Anello interno", 1.38, 0.04, { anchor: "west", size: 6.8 });
leader([[1.32, 0.04], [0.74, -0.18]]);

label("Fascia dell'anello interno", 1.38, -0.58, { anchor: "west", size: 6.8 });
leader([[1.32, -0.58], [0.78, -0.58]]);

label("Gabbia distanziatrice", 1.38, -1.52, { anchor: "west", size: 6.8 });
leader([[1.32, -1.52], [0.56, -1.52]]);

label("Pista dell'anello esterno", 1.38, -1.94, { anchor: "west", size: 6.8 });
leader([[1.32, -1.94], [-0.14, -2.50]]);

label("Fascia dell'anello esterno", 1.38, -2.28, { anchor: "west", size: 6.8 });
leader([[1.32, -2.28], [0.76, -2.28], [0.46, -2.44]]);

label("Anello esterno", 1.38, -2.66, { anchor: "west", size: 6.8 });
leader([[1.32, -2.66], [0.54, -2.66]]);

label("_(a)_", -0.88, -3.28, { anchor: "center", size: 7.5 });
  ```)
})
