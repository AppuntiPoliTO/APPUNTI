// Figura js15 — Disposizioni tandem, montaggio a O e montaggio a X con schemi di confronto l / L
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 10.0, 1.48cm)
  jsdraw(unit: u, ```js
// Full-width comparative figure: Tandem | Montaggio a O | Montaggio a X + 4 bottom l/L schematics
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

function dimH(x1, x2, y, lbl, outside) {
  const hl = 0.11, sp = rad(24);
  if (!outside) {
    const xm = 0.5 * (x1 + x2);
    line(x1, y, xm - 0.14, y, { width: 0.5 });
    line(xm + 0.14, y, x2, y, { width: 0.5 });
    polygon([[x1, y], [x1 + hl, y + hl * Math.tan(sp)], [x1 + hl, y - hl * Math.tan(sp)]], { fill: C_INK, stroke: null });
    polygon([[x2, y], [x2 - hl, y + hl * Math.tan(sp)], [x2 - hl, y - hl * Math.tan(sp)]], { fill: C_INK, stroke: null });
    label(lbl, xm, y, { anchor: "center", size: 7.5 });
  } else {
    const xm = 0.5 * (x1 + x2);
    line(x1 - 0.24, y, x1, y, { width: 0.5 });
    line(x2, y, x2 + 0.24, y, { width: 0.5 });
    polygon([[x1, y], [x1 - hl, y + hl * Math.tan(sp)], [x1 - hl, y - hl * Math.tan(sp)]], { fill: C_INK, stroke: null });
    polygon([[x2, y], [x2 + hl, y + hl * Math.tan(sp)], [x2 + hl, y - hl * Math.tan(sp)]], { fill: C_INK, stroke: null });
    rect(xm - 0.14, y + 0.10, 0.28, 0.24, { fill: C_CAVITY, stroke: null });
    label(lbl, xm, y + 0.22, { anchor: "center", size: 7.2 });
  }
}

function drawLeader(x1, y1, x2, y2) {
  line(x1, y1, x2, y2, { stroke: C_INK, width: 0.55 });
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const hl = 0.13, sp = rad(22);
  polygon([
    [x2, y2],
    [x2 - hl * Math.cos(ang - sp), y2 - hl * Math.sin(ang - sp)],
    [x2 - hl * Math.cos(ang + sp), y2 - hl * Math.sin(ang + sp)],
  ], { fill: C_INK, stroke: null });
}

function drawAngBallPair(xMid, yMid, wHalf, rIn, rOut, mode) {
  // mode: "tandem", "O", "X"
  const xL1 = xMid - wHalf, xL2 = xMid, xR1 = xMid, xR2 = xMid + wHalf;
  // Background gray block for bore
  rect(xL1, yMid - rIn, 2 * wHalf, 2 * rIn, { fill: C_CAVITY, width: W_MAIN });
  function oneBall(x1, x2, dir, ySign) {
    const xm = 0.5 * (x1 + x2), rm = 0.5 * (rIn + rOut);
    const sy = (r) => yMid + ySign * r;
    const tLow = 0.18 * (rOut - rIn), tHigh = 0.36 * (rOut - rIn);
    rect(x1 + 0.03, Math.min(sy(rIn + tLow), sy(rOut - tLow)), x2 - x1 - 0.06, (rOut - rIn) - 2 * tLow, {
      fill: C_CAVITY, width: W_THIN,
    });
    // Outer ring
    polygon([
      [x1, sy(rOut)], [x2, sy(rOut)],
      [x2, sy(rOut - (dir < 0 ? tLow : tHigh))],
      [xm, sy(rOut - tLow)],
      [x1, sy(rOut - (dir < 0 ? tHigh : tLow))],
    ], { fill: C_BLUE, width: W_MAIN });
    // Inner ring
    polygon([
      [x1, sy(rIn)], [x2, sy(rIn)],
      [x2, sy(rIn + (dir < 0 ? tHigh : tLow))],
      [xm, sy(rIn + tLow)],
      [x1, sy(rIn + (dir < 0 ? tLow : tHigh))],
    ], { fill: C_BLUE, width: W_MAIN });
    circle(xm, sy(rm), 0.30 * (rOut - rIn), { fill: GRAD_BALL, width: W_MAIN });
  }
  const dL = (mode === "X") ? 1 : -1;
  const dR = (mode === "tandem") ? -1 : ((mode === "X") ? -1 : 1);
  for (const ys of [1, -1]) {
    oneBall(xL1, xL2, dL, ys);
    oneBall(xR1, xR2, dR, ys);
  }
  line(xL1 - 0.14, yMid, xR2 + 0.14, yMid, { width: W_AXIS, dash: "dash-dotted" });

  // Pressure lines (angle ~ 22 deg from vertical)
  const xmL = 0.5 * (xL1 + xL2), xmR = 0.5 * (xR1 + xR2);
  const rm = 0.5 * (rIn + rOut);
  const dx = rm * Math.tan(rad(20));
  const hitL = (mode === "X") ? (xmL + dx) : ((mode === "O") ? (xmL - dx) : (xmL + dx));
  const hitR = (mode === "X") ? (xmR - dx) : ((mode === "O") ? (xmR + dx) : (xmR + dx));
  for (const ys of [1, -1]) {
    line(xmL - (hitL - xmL) * 0.25, yMid + ys * (rm + rm * 0.25), hitL, yMid, { width: 0.55 });
    line(xmR - (hitR - xmR) * 0.25, yMid + ys * (rm + rm * 0.25), hitR, yMid, { width: 0.55 });
  }
  return { xmL, xmR, hitL, hitR };
}

function drawTaperedPairBlock(xMid, yMid, wHalf, rIn, rOut, mode, withShaft) {
  // mode: "O" or "X"
  const xL1 = xMid - wHalf, xR2 = xMid + wHalf;
  if (!withShaft) {
    rect(xL1, yMid - rIn, 2 * wHalf, 2 * rIn, { fill: C_CAVITY, width: W_MAIN });
  }
  function oneTaper(x1, x2, side, ySign) {
    // Exact flush contact chain: raceways are EXACT tangent lines to the tilted roller!
    const sy = (r) => yMid + ySign * r;
    const xm = 0.5 * (x1 + x2);
    const rm = 0.5 * (rIn + rOut);
    const slopeSign = (mode === "O") ? side : -side;
    const tilt = slopeSign * ySign * 16;
    const tr = rad(tilt);
    const ux = Math.cos(tr), uy = Math.sin(tr);
    const nx = -Math.sin(tr), ny = Math.cos(tr);
    const L = (x2 - x1) * 0.74, H = (rOut - rIn) * 0.42;
    const pt = (u, v) => [xm + u * ux + v * nx, sy(rm) + u * uy + v * ny];
    const lineY = (px, py, x) => py + (uy / ux) * (x - px);

    // Outer contact line (further from axis -> +ySign * H/2 along normal when ySign=1, or check y!)
    const c1 = pt(0,  H / 2), c2 = pt(0, -H / 2);
    const outerC = (Math.abs(c1[1] - yMid) > Math.abs(c2[1] - yMid)) ? c1 : c2;
    const innerC = (outerC === c1) ? c2 : c1;

    // Outer ring (flush against outer contact line!)
    polygon([
      [x1, sy(rOut)], [x2, sy(rOut)],
      [x2, lineY(outerC[0], outerC[1], x2)],
      [x1, lineY(outerC[0], outerC[1], x1)],
    ], { fill: C_BLUE, width: W_MAIN });
    // Inner ring (flush against inner contact line!)
    polygon([
      [x1, sy(rIn)], [x2, sy(rIn)],
      [x2, lineY(innerC[0], innerC[1], x2)],
      [x1, lineY(innerC[0], innerC[1], x1)],
    ], { fill: C_BLUE, width: W_MAIN });
    // Roller
    polygon([
      pt(-L/2, -H/2), pt(L/2, -H/2), pt(L/2, H/2), pt(-L/2, H/2),
    ], { fill: GRAD_ROLLER, width: W_MAIN });
  }
  const gap = 0.12;
  for (const ys of [1, -1]) {
    oneTaper(xL1, xMid - gap, -1, ys);
    oneTaper(xMid + gap, xR2,  1, ys);
  }
  // Center spacer between bearings
  rect(xMid - gap, yMid + rIn, 2 * gap, (rOut - rIn) * 0.32, { fill: C_CAVITY, width: W_THIN });
  rect(xMid - gap, yMid - rIn - (rOut - rIn) * 0.32, 2 * gap, (rOut - rIn) * 0.32, { fill: C_CAVITY, width: W_THIN });

  const xmL = 0.5 * (xL1 + (xMid - gap)), xmR = 0.5 * ((xMid + gap) + xR2);
  const rm = 0.5 * (rIn + rOut);
  const dx = rm * Math.tan(rad(18));
  const hitL = (mode === "O") ? (xmL - dx) : (xmL + dx);
  const hitR = (mode === "O") ? (xmR + dx) : (xmR - dx);
  for (const ys of [1, -1]) {
    line(xmL - (hitL - xmL) * 0.25, yMid + ys * (rm + rm * 0.25), hitL, yMid, { width: 0.55 });
    line(xmR - (hitR - xmR) * 0.25, yMid + ys * (rm + rm * 0.25), hitR, yMid, { width: 0.55 });
  }
  return { xmL, xmR, hitL, hitR };
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// =========================================================================
// 1. TOP-LEFT: TANDEM (x = -4.8 .. -3.4, y = -1.9 .. 1.0)
// =========================================================================
drawAngBallPair(-4.12, -0.45, 0.70, 0.80, 1.44, "tandem");
label("tandem", -4.12, -2.35, { anchor: "center", size: 10.5 });

// =========================================================================
// 2. TOP-CENTER: MONTAGGIO A O (x = -1.8 .. 0.8, y = -1.8 .. 1.8)
// =========================================================================
const oXc = -0.38, oYc = 0.0;
rect(-1.14, -1.36, 1.48, 2.72, { fill: C_CAVITY, stroke: null });
// Shaft
rect(-1.76, -0.58, 0.62, 1.16, { fill: GRAD_SHAFT });
rect(-1.14, -0.62, 1.54, 1.24, { fill: GRAD_SHAFT });
rect( 0.40, -0.72, 0.34, 1.44, { fill: GRAD_SHAFT });
line(0.74, -0.80, 0.74, 0.80, { width: W_MAIN });
// Housing (with inner central abutment shoulder!)
for (const ys of [1, -1]) {
  polygon([
    [-1.12, ys * 1.74], [0.34, ys * 1.74], [0.34, ys * 1.36],
    [-0.26, ys * 1.36], [-0.26, ys * 1.16], [-0.50, ys * 1.16],
    [-0.50, ys * 1.36], [-1.12, ys * 1.36],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [-1.12, ys * 1.74], [-1.12, ys * 1.36], [-0.50, ys * 1.36], [-0.50, ys * 1.16],
    [-0.26, ys * 1.16], [-0.26, ys * 1.36], [0.34, ys * 1.36], [0.34, ys * 1.74],
  ], { stroke: C_INK, width: W_MAIN });
  // Locknut on left
  rect(-1.52, Math.min(ys * 0.58, ys * 0.86), 0.34, 0.28, { fill: C_BLUE, width: W_MAIN });
  line(-1.18, ys * 0.58, -1.18, ys * 0.90, { width: 1.2 });
}
drawTaperedPairBlock(oXc, oYc, 0.76, 0.62, 1.36, "O", true);
line(-1.84, 0, 0.84, 0, { width: W_AXIS, dash: "dash-dotted" });

label("Più rigido, ma richiede registrazione", -3.34, 2.16, { anchor: "west", size: 7.5 });
label("sull'anello interno solitamente bloccato", -3.34, 1.90, { anchor: "west", size: 7.5 });
drawLeader(-2.22, 1.78, -1.46, 0.88);
label("montaggio a O", -0.44, -1.94, { anchor: "center", size: 10.5 });

// =========================================================================
// 3. TOP-RIGHT: MONTAGGIO A X (x = 0.9 .. 3.2, y = -1.8 .. 1.8)
// =========================================================================
const xXc = 2.12, xYc = 0.0;
rect(1.16, -1.36, 1.86, 2.72, { fill: C_CAVITY, stroke: null });
// Shaft
rect(1.26, -0.60, 0.20, 1.20, { fill: GRAD_SHAFT });
rect(1.46, -0.62, 1.34, 1.24, { fill: GRAD_SHAFT });
rect(2.80, -0.72, 0.34, 1.44, { fill: GRAD_SHAFT });
line(3.14, -0.80, 3.14, 0.80, { width: W_MAIN });
// Housing + bolted left cover registering outer ring
for (const ys of [1, -1]) {
  polygon([
    [1.40, ys * 1.74], [3.00, ys * 1.74], [3.00, ys * 1.06], [2.82, ys * 1.06],
    [2.82, ys * 1.36], [1.40, ys * 1.36],
  ], { fill: C_HOUSING, stroke: null });
  polyline([
    [1.40, ys * 1.74], [1.40, ys * 1.36], [2.82, ys * 1.36], [2.82, ys * 1.06],
    [3.00, ys * 1.06], [3.00, ys * 1.74],
  ], { stroke: C_INK, width: W_MAIN });
}
polygon([
  [0.96, -1.66], [1.22, -1.66], [1.22, -1.36], [1.40, -1.36], [1.40, -1.10],
  [1.08, -1.10], [1.08,  1.10], [1.40,  1.10], [1.40,  1.36], [1.22,  1.36],
  [1.22,  1.66], [0.96,  1.66],
], { fill: C_HOUSING });
drawTaperedPairBlock(xXc, xYc, 0.72, 0.62, 1.36, "X", true);
line(0.88, 0, 3.24, 0, { width: W_AXIS, dash: "dash-dotted" });

label("Meno rigido, ma richiede", 1.72, 2.16, { anchor: "west", size: 7.5 });
label("registrazione sull'anello esterno", 1.72, 1.90, { anchor: "west", size: 7.5 });
drawLeader(1.68, 2.02, 1.30, 1.24);
label("montaggio a X", 2.22, -1.94, { anchor: "center", size: 10.5 });

// =========================================================================
// 4. BOTTOM ROW: 4 COMPACT SCHEMATICS SHOWING l vs L
// =========================================================================
const yBot = -3.60;

// 4a) Angular contact ball pair in O (x = -1.85)
const b1 = drawAngBallPair(-1.85, yBot, 0.56, 0.72, 1.14, "O");
line(b1.xmL, yBot + 0.94, b1.xmL, yBot + 1.36, { width: 0.45 });
line(b1.xmR, yBot + 0.94, b1.xmR, yBot + 1.36, { width: 0.45 });
dimH(b1.xmL, b1.xmR, yBot + 1.30, "$l$", false);
line(b1.hitL, yBot, b1.hitL, yBot + 0.44, { width: 0.45 });
line(b1.hitR, yBot, b1.hitR, yBot + 0.44, { width: 0.45 });
dimH(b1.hitL, b1.hitR, yBot + 0.36, "$L$", false);

// 4b) Tapered roller pair in O (x = -0.08)
const b2 = drawTaperedPairBlock(-0.08, yBot, 0.62, 0.56, 1.00, "O", false);
line(b2.xmL, yBot + 0.78, b2.xmL, yBot + 1.24, { width: 0.45 });
line(b2.xmR, yBot + 0.78, b2.xmR, yBot + 1.24, { width: 0.45 });
dimH(b2.xmL, b2.xmR, yBot + 1.18, "$l$", false);
line(b2.hitL, yBot, b2.hitL, yBot + 0.40, { width: 0.45 });
line(b2.hitR, yBot, b2.hitR, yBot + 0.40, { width: 0.45 });
dimH(b2.hitL, b2.hitR, yBot + 0.34, "$L$", false);
line(-0.80, yBot, 0.64, yBot, { width: W_AXIS, dash: "dash-dotted" });

// 4c) Angular contact ball pair in X (x = 1.84)
const b3 = drawAngBallPair(1.84, yBot, 0.56, 0.72, 1.14, "X");
line(b3.xmL, yBot + 0.94, b3.xmL, yBot + 1.36, { width: 0.45 });
line(b3.xmR, yBot + 0.94, b3.xmR, yBot + 1.36, { width: 0.45 });
dimH(b3.xmL, b3.xmR, yBot + 1.30, "$l$", false);
line(b3.hitL, yBot, b3.hitL, yBot + 0.44, { width: 0.45 });
line(b3.hitR, yBot, b3.hitR, yBot + 0.44, { width: 0.45 });
dimH(b3.hitL, b3.hitR, yBot + 0.36, "$L$", true);

// 4d) Tapered roller pair in X (x = 3.60)
const b4 = drawTaperedPairBlock(3.60, yBot, 0.56, 0.56, 1.00, "X", false);
line(b4.xmL, yBot + 0.78, b4.xmL, yBot + 1.24, { width: 0.45 });
line(b4.xmR, yBot + 0.78, b4.xmR, yBot + 1.24, { width: 0.45 });
dimH(b4.xmL, b4.xmR, yBot + 1.18, "$l$", false);
line(b4.hitL, yBot, b4.hitL, yBot + 0.40, { width: 0.45 });
line(b4.hitR, yBot, b4.hitR, yBot + 0.40, { width: 0.45 });
dimH(b4.hitL, b4.hitR, yBot + 0.34, "$L$", true);
line(2.94, yBot, 4.26, yBot, { width: W_AXIS, dash: "dash-dotted" });
  ```)
})
