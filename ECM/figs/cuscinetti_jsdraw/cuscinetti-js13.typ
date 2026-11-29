// Figura js13 — Soluzioni costruttive varie per il bloccaggio assiale
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 10.2, 0.96cm)
  jsdraw(unit: u, ```js
// 6 constructive solutions for axial locking of rolling bearings (2x3 grid)
const C_HOUSING = "#a4adaf";
const C_CAVITY  = "#dfe4e8";
const C_BLUE    = "#6894c4";
const C_CAGE    = "#7e868d";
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

const W_MAIN = 0.68;
const W_THIN = 0.45;
const W_AXIS = 0.48;

function chamferRectPoly(x1, x2, y1, y2, c) {
  return [
    [x1 + c, y1], [x2 - c, y1], [x2, y1 + c], [x2, y2 - c],
    [x2 - c, y2], [x1 + c, y2], [x1, y2 - c], [x1, y1 + c],
  ];
}

function drawBallTop(x1, x2, yIn, yOut) {
  const xm = 0.5 * (x1 + x2), ym = 0.5 * (yIn + yOut);
  const t = 0.25 * (yOut - yIn);
  const rBall = 0.27 * (yOut - yIn);
  rect(x1 + 0.06, yIn + t, x2 - x1 - 0.12, (yOut - yIn) - 2 * t, { fill: C_CAVITY, width: W_THIN });
  polygon(chamferRectPoly(x1, x2, yOut - t, yOut, 0.02), { fill: C_BLUE, width: W_MAIN });
  polygon(chamferRectPoly(x1, x2, yIn, yIn + t, 0.02), { fill: C_BLUE, width: W_MAIN });
  circle(xm, ym, rBall, { fill: GRAD_BALL, width: W_MAIN });
}

function drawBolt(xTip, yC, xHead) {
  // Horizontal hex bolt pointing left (head on right at xHead)
  const dir = xHead > xTip ? 1 : -1;
  // Threaded shank
  rect(Math.min(xTip, xHead), yC - 0.08, Math.abs(xHead - xTip), 0.16, { fill: C_CAVITY, width: W_THIN });
  // Thread zig-zag lines
  for (let x = Math.min(xTip, xHead) + 0.06; x < Math.max(xTip, xHead) - 0.06; x += 0.07) {
    line(x, yC - 0.11, x + 0.035, yC + 0.11, { width: 0.35 });
  }
  // Bolt head
  rect(xHead, yC - 0.17, dir * 0.16, 0.34, { fill: C_HOUSING, width: W_MAIN });
  line(xHead, yC - 0.08, xHead + dir * 0.16, yC - 0.08, { width: W_THIN });
  line(xHead, yC + 0.08, xHead + dir * 0.16, yC + 0.08, { width: W_THIN });
  line(Math.min(xTip, xHead) - 0.12, yC, Math.max(xTip, xHead) + 0.28, yC, { width: W_AXIS, dash: "dash-dotted" });
}

function drawLeader(x1, y1, x2, y2) {
  line(x1, y1, x2, y2, { stroke: C_INK, width: 0.6 });
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const hl = 0.14, sp = rad(24);
  polygon([
    [x2, y2],
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { fill: C_INK, stroke: null });
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// =========================================================================
// 1. TOP-LEFT: Ghiera filettata + rosetta di sicurezza (x = -4.4 .. -2.2, y = 1.5 .. 3.9)
// =========================================================================
rect(-4.36, 2.50, 2.06, 0.96, { fill: C_CAVITY, stroke: null });
// Housing top wall
polygon([[-4.36, 3.46], [-2.30, 3.46], [-2.30, 3.80], [-4.36, 3.80]], { fill: C_HOUSING, stroke: null });
line(-4.36, 3.46, -2.30, 3.46, { width: W_MAIN });
// Stepped shaft
rect(-4.36, 1.54, 0.70, 1.24, { fill: GRAD_SHAFT });
rect(-3.66, 1.54, 0.74, 1.06, { fill: GRAD_SHAFT });
rect(-2.92, 1.54, 0.60, 0.94, { fill: GRAD_SHAFT });
line(-4.46, 1.54, -2.22, 1.54, { width: W_AXIS, dash: "dash-dotted" });
// Thread marks on shaft
for (let tx = -2.86; tx <= -2.36; tx += 0.06) {
  line(tx, 2.48, tx + 0.03, 2.54, { width: 0.40 });
  line(tx + 0.03, 2.54, tx + 0.06, 2.48, { width: 0.40 });
}
// Bearing
drawBallTop(-3.66, -2.84, 2.60, 3.46);
// Locknut (blue) + lock washer
polygon([
  [-2.80, 2.50], [-2.34, 2.50], [-2.34, 2.78], [-2.42, 2.86], [-2.80, 2.86],
], { fill: C_BLUE, width: W_MAIN });
line(-2.82, 2.50, -2.82, 2.84, { width: 1.3 });
polyline([[-2.82, 2.84], [-2.76, 2.94], [-2.54, 2.94]], { stroke: C_INK, width: 1.3 });

// =========================================================================
// 2. TOP-CENTER: Piastra terminale + coperchio terminale (x = -1.3 .. 1.1, y = 1.3 .. 4.0)
// =========================================================================
rect(-1.26, 2.38, 2.26, 0.90, { fill: C_CAVITY, stroke: null });
// Housing top wall
polygon([[-1.26, 3.28], [0.46, 3.28], [0.46, 3.98], [-1.26, 3.98]], { fill: C_HOUSING, stroke: null });
polyline([[-1.26, 3.28], [0.46, 3.28], [0.46, 3.98]], { stroke: C_INK, width: W_MAIN });
// Shaft
rect(-1.26, 1.32, 0.72, 1.24, { fill: GRAD_SHAFT });
rect(-0.54, 1.32, 0.80, 1.06, { fill: GRAD_SHAFT });
line(-1.34, 1.32, 1.16, 1.32, { width: W_AXIS, dash: "dash-dotted" });
// Bearing
drawBallTop(-0.54, 0.28, 2.38, 3.28);
// Piastra terminale (bolted to shaft end)
rect(0.28, 1.32, 0.14, 1.16, { fill: C_HOUSING, width: W_MAIN });
drawBolt(-0.26, 2.04, 0.42);
// Outer end cover bolted to housing
polygon([
  [0.46, 3.76], [0.74, 3.76], [0.74, 3.16], [1.04, 3.00], [1.04, 1.32],
  [0.72, 1.32], [0.72, 2.84], [0.36, 2.98], [0.36, 3.28], [0.46, 3.28],
], { fill: C_HOUSING, width: W_MAIN });
drawBolt(0.06, 3.52, 0.74);

label("piastra terminale", 0.92, 0.98, { anchor: "center", size: 7.5 });
drawLeader(0.56, 1.14, 0.36, 1.66);

// =========================================================================
// 3. TOP-RIGHT: Coperchio terminale (x = 2.1 .. 4.4, y = 1.3 .. 4.0)
// =========================================================================
rect(2.14, 2.38, 2.10, 0.90, { fill: C_CAVITY, stroke: null });
polygon([[2.14, 3.28], [3.84, 3.28], [3.84, 3.98], [2.14, 3.98]], { fill: C_HOUSING, stroke: null });
polyline([[2.14, 3.28], [3.84, 3.28], [3.84, 3.98]], { stroke: C_INK, width: W_MAIN });
// Shaft
rect(2.14, 1.32, 0.72, 1.24, { fill: GRAD_SHAFT });
rect(2.86, 1.32, 1.40, 1.06, { fill: GRAD_SHAFT });
line(2.04, 1.32, 4.38, 1.32, { width: W_AXIS, dash: "dash-dotted" });
// Bearing
drawBallTop(2.86, 3.68, 2.38, 3.28);
// Coperchio terminale
polygon([
  [3.84, 3.84], [4.12, 3.84], [4.12, 2.58], [4.26, 2.58], [4.26, 2.38],
  [3.90, 2.38], [3.90, 2.82], [3.68, 2.82], [3.68, 3.28], [3.84, 3.28],
], { fill: C_HOUSING, width: W_MAIN });
drawBolt(3.26, 3.52, 4.12);

label("coperchio terminale", 3.82, 4.30, { anchor: "center", size: 7.5 });
drawLeader(3.82, 4.16, 3.94, 3.84);

// =========================================================================
// 4. BOTTOM-LEFT: Anello filettato su cuscinetto a rulli conici (x = -4.6 .. -1.9, y = -2.0 .. 1.0)
// =========================================================================
rect(-4.66, -1.04, 2.46, 1.04, { fill: C_CAVITY, stroke: null });
// Housing
polygon([[-4.66, 0.00], [-2.64, 0.00], [-2.64, 0.14], [-2.22, 0.14], [-2.22, 1.00], [-4.66, 1.00]], {
  fill: C_HOUSING, stroke: null,
});
polyline([[-4.66, 0.00], [-2.64, 0.00], [-2.64, 0.14], [-2.22, 0.14], [-2.22, 1.00]], {
  stroke: C_INK, width: W_MAIN,
});
// Shaft
rect(-4.66, -2.02, 0.72, 1.24, { fill: GRAD_SHAFT });
rect(-3.94, -2.02, 1.96, 0.98, { fill: GRAD_SHAFT });
line(-4.74, -2.02, -1.88, -2.02, { width: W_AXIS, dash: "dash-dotted" });

// Tapered roller bearing (x = -3.94 .. -2.66, y = -1.04 .. 0.00)
const tRad = rad(-17);
const ux = Math.cos(tRad), uy = Math.sin(tRad);
const nx = -Math.sin(tRad), ny = Math.cos(tRad);
const rCx = -3.26, rCy = -0.48, rL = 0.88, rH = 0.34;
const pt = (a, b) => [rCx + a * ux + b * nx, rCy + a * uy + b * ny];
// Outer ring
polygon([[-3.68, 0.00], [-2.66, 0.00], [-2.66, -0.46], [-3.68, -0.15]], { fill: C_BLUE, width: W_MAIN });
// Inner ring
polygon([
  [-3.94, -1.04], [-2.66, -1.04], [-2.66, -0.82], [-2.82, -0.82],
  [-3.72, -0.54], [-3.72, -0.48], [-3.94, -0.48],
], { fill: C_BLUE, width: W_MAIN });
// Tapered roller
polygon([
  pt(-rL/2, -rH/2), pt(rL/2, -rH/2), pt(rL/2, rH/2), pt(-rL/2, rH/2),
], { fill: GRAD_ROLLER, width: W_MAIN });

// Anello filettato (threaded ring in housing bore abutting outer ring!)
polygon([
  [-2.66, -0.46], [-2.56, -0.46], [-2.56, -0.22], [-2.22, -0.22],
  [-2.22, 0.14], [-2.66, 0.14],
], { fill: C_CAVITY, width: W_MAIN });
for (let tx = -2.62; tx <= -2.26; tx += 0.06) {
  line(tx, 0.14, tx + 0.03, 0.07, { width: 0.45 });
  line(tx + 0.03, 0.07, tx + 0.06, 0.14, { width: 0.45 });
}
// Locking plate + bolt
polyline([[-2.20, 0.66], [-2.20, -0.22], [-2.42, -0.22]], { stroke: C_INK, width: 1.5 });
drawBolt(-2.76, 0.40, -2.16);

label("anello filettato", -3.28, -2.28, { anchor: "center", size: 6.2 });
drawLeader(-2.72, -2.14, -2.44, 0.04);

// =========================================================================
// 5. BOTTOM-CENTER: Anelli di ancoraggio + collare di spallamento (x = -1.2 .. 1.3, y = -1.9 .. 0.8)
// =========================================================================
rect(-1.14, -0.66, 2.38, 1.02, { fill: C_CAVITY, stroke: null });
// Housing with two snap ring grooves
polygon([
  [-1.14, 0.36], [-0.42, 0.36], [-0.42, 0.48], [-0.30, 0.48], [-0.30, 0.36],
  [0.84, 0.36], [0.84, 0.48], [0.96, 0.48], [0.96, 0.36], [1.24, 0.36],
  [1.24, 0.74], [-1.14, 0.74],
], { fill: C_HOUSING, stroke: null });
polyline([
  [-1.14, 0.36], [-0.42, 0.36], [-0.42, 0.48], [-0.30, 0.48], [-0.30, 0.36],
  [0.84, 0.36], [0.84, 0.48], [0.96, 0.48], [0.96, 0.36], [1.24, 0.36],
], { stroke: C_INK, width: W_MAIN });
// Shaft
rect(-1.14, -1.92, 1.00, 1.44, { fill: GRAD_SHAFT });
rect(-0.14, -1.92, 1.12, 1.26, { fill: GRAD_SHAFT });
polygon([[0.98, -1.92], [1.18, -1.92], [1.26, -1.80], [1.26, -0.78], [1.18, -0.66], [0.98, -0.66]], {
  fill: GRAD_SHAFT,
});
line(-1.24, -1.92, 1.36, -1.92, { width: W_AXIS, dash: "dash-dotted" });

// Bearing
drawBallTop(-0.14, 0.84, -0.66, 0.36);
// Left snap ring + abutment collar + right snap ring
rect(-0.42, -0.48, 0.12, 0.96, { fill: C_CAVITY, width: W_MAIN });
rect(-0.30, -0.48, 0.16, 0.84, { fill: C_HOUSING, width: W_MAIN });
rect(0.84, -0.66, 0.12, 1.14, { fill: C_CAVITY, width: W_MAIN });

label("anello di ancoraggio", -1.16, -2.56, { anchor: "center", size: 6.2 });
drawLeader(-0.84, -2.42, -0.36, 0.24);
label("collare di spallamento", 0.78, -2.24, { anchor: "center", size: 6.2 });
drawLeader(0.12, -2.12, -0.22, 0.24);

// =========================================================================
// 6. BOTTOM-RIGHT: Anello di ancoraggio + bussola o collare distanziale (x = 2.0 .. 4.7, y = -1.9 .. 0.8)
// =========================================================================
rect(2.06, -0.84, 2.52, 0.84, { fill: C_CAVITY, stroke: null });
// Housing
polygon([[2.80, 0.00], [3.42, 0.00], [3.42, 0.62], [2.80, 0.62]], { fill: C_HOUSING, stroke: null });
polyline([[2.80, 0.62], [2.80, 0.00], [3.42, 0.00], [3.42, 0.62]], { stroke: C_INK, width: W_MAIN });
// Curved end cover on right
polygon([
  [3.42, 0.62], [3.70, 0.62], [3.86, 0.00], [4.42, -0.22], [4.62, -0.52],
  [4.62, -1.90], [4.38, -1.90], [4.38, -0.54], [4.26, -0.34], [3.72, -0.14],
  [3.42, -0.14],
], { fill: C_HOUSING, width: W_MAIN });
// Bolt head on cover
rect(3.88, 0.12, 0.14, 0.40, { fill: C_HOUSING, width: W_MAIN });
// Shaft
rect(2.06, -1.90, 0.42, 1.84, { fill: GRAD_SHAFT });
rect(2.48, -1.90, 1.18, 1.06, { fill: GRAD_SHAFT });
rect(3.66, -1.90, 0.60, 0.94, { fill: GRAD_SHAFT });
line(1.98, -1.90, 4.72, -1.90, { width: W_AXIS, dash: "dash-dotted" });
for (let tx = 3.72; tx <= 4.20; tx += 0.06) {
  line(tx, -0.96, tx + 0.03, -0.90, { width: 0.40 });
  line(tx + 0.03, -0.90, tx + 0.06, -0.96, { width: 0.40 });
}

// Spacer collar ("bussola o collare distanziale") between shaft shoulder and inner ring
polygon([
  [2.48, -0.84], [2.80, -0.84], [2.80, -0.66], [2.58, -0.66], [2.58, -0.44], [2.48, -0.44],
], { fill: C_HOUSING, width: W_MAIN });
// Bearing
drawBallTop(2.80, 3.62, -0.84, 0.00);
// Snap ring in outer ring groove ("anello di ancoraggio")
rect(3.40, -0.10, 0.10, 0.24, { fill: C_CAVITY, width: W_MAIN });
// Locknut on right
polygon([
  [3.70, -0.96], [4.18, -0.96], [4.18, -0.66], [3.70, -0.66],
], { fill: C_BLUE, width: W_MAIN });
line(3.68, -0.96, 3.68, -0.64, { width: 1.2 });
polyline([[3.68, -0.64], [3.76, -0.56], [3.98, -0.56]], { stroke: C_INK, width: 1.2 });

label("anello di ancoraggio", 4.10, 0.96, { anchor: "center", size: 6.4 });
drawLeader(3.60, 0.80, 3.46, 0.16);
label("bussola o collare distanziale", 3.48, -2.54, { anchor: "center", size: 6.2 });
drawLeader(2.96, -2.38, 2.54, -0.64);
  ```)
})
