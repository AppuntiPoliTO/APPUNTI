// Figura js02 — Disassamento dei supporti e flessione dell'albero
#import "@local/jsdraw:0.1.0": jsdraw

#layout(size => {
  let u = calc.min(size.width / 9.8, 0.88cm)
  jsdraw(unit: u, ```js
// Disassamento (top) and Flessione (bottom)
const C_RING  = "#e6e9ec";
const C_DARK  = "#6c7379";
const C_RED   = "#e60000";
const C_INK   = "#111111";

const GRAD_SHAFT = linearGradient(
  ["#6e767d", "#b5bdc4", "#f2f5f8", "#d8dde2", "#9aa2a9", "#767e85", "#5f676e"],
  { angle: -90 }
);

const W_MAIN = 0.72;
const W_THIN = 0.48;
const W_AXIS = 0.50;

function drawGroundHatch(x1, x2, yTop) {
  const step = 0.14;
  for (let x = x1 + 0.08; x <= x2; x += step) {
    line(x, yTop, x - 0.14, yTop - 0.16, { stroke: "#7a8288", width: 0.45 });
  }
}

function drawBearingBox(cx, cy, rIn, rOut, w, innerTiltDeg) {
  // Draws a clean light-gray bearing housing/outer ring + tilted roller/inner ring outline
  const x1 = cx - w / 2, x2 = cx + w / 2;
  const t = 0.14;
  for (const ys of [1, -1]) {
    // Outer ring (horizontal)
    rect(x1, Math.min(cy + ys * (rOut - t), cy + ys * rOut), w, t, {
      fill: C_RING, stroke: "#666", width: W_THIN,
    });
    // Vertical side cheeks
    line(x1, cy + ys * rIn, x1, cy + ys * rOut, { stroke: "#666", width: W_THIN });
    line(x2, cy + ys * rIn, x2, cy + ys * rOut, { stroke: "#666", width: W_THIN });
    // Tilted inner roller outline
    push();
    translate(cx, cy + ys * (0.5 * (rIn + rOut)));
    rotate(innerTiltDeg);
    rect(-w * 0.34, -(rOut - rIn - 2 * t) * 0.48, w * 0.68, (rOut - rIn - 2 * t) * 0.96, {
      fill: "#ffffff", stroke: "#555", width: W_THIN,
    });
    pop();
    // Inner ring strip
    rect(x1, Math.min(cy + ys * rIn, cy + ys * (rIn + t)), w, t, {
      fill: C_RING, stroke: "#666", width: W_THIN,
    });
  }
}

style({ stroke: C_INK, width: W_MAIN, join: "round" });

// =========================================================================
// 1. TOP: DISASSAMENTO
// =========================================================================
const tiltDeg = -2.8;
const tRad = rad(tiltDeg);
const ux = Math.cos(tRad), uy = Math.sin(tRad);
const nx = -Math.sin(tRad), ny = Math.cos(tRad);

// Left bearing (higher: center y = 1.78) and Right bearing (lower: center y = 1.56)
drawBearingBox(-3.66, 1.78, 0.56, 1.12, 0.72, tiltDeg);
drawBearingBox( 0.34, 1.56, 0.56, 1.12, 0.72, tiltDeg);

// Tilted shaft passing through both bearings
const sCx = -1.66, sCy = 1.67, sLen = 6.20, sR = 0.55;
const ptS = (u, v) => [sCx + u * ux + v * nx, sCy + u * uy + v * ny];
polygon([
  ptS(-sLen / 2, -sR), ptS(sLen / 2, -sR),
  ptS(sLen / 2,   sR), ptS(-sLen / 2,  sR),
], { fill: GRAD_SHAFT, stroke: C_INK, width: W_MAIN });
// Centerline of tilted shaft
const cL = ptS(-sLen / 2 - 0.14, 0), cR = ptS(sLen / 2 + 0.14, 0);
line(cL[0], cL[1], cR[0], cR[1], { stroke: C_INK, width: W_AXIS, dash: "dash-dotted" });

// Two stepped red support reference planes showing vertical misalignment!
rect(-4.26, 0.56, 2.70, 0.09, { fill: C_RED, stroke: null });
drawGroundHatch(-4.24, -2.92, 0.56);
rect(-1.86, 0.34, 2.86, 0.09, { fill: C_RED, stroke: null });
drawGroundHatch(-0.34,  1.00, 0.34);

label("*disassamento*", 1.84, 1.44, { anchor: "west", size: 10.5 });

// =========================================================================
// 2. BOTTOM: FLESSIONE
// =========================================================================
const yF = -1.62;
// Two level bearings at yF
drawBearingBox(-3.62, yF, 0.56, 1.12, 0.72, -3.2);
drawBearingBox( 0.42, yF, 0.56, 1.12, 0.72,  3.2);

// Original undeformed straight shaft shadow behind deflected shaft
rect(-4.72, yF - 0.62, 6.26, 1.24, { fill: C_DARK, stroke: "#444", width: W_THIN });

// Deflected (bent) shaft (sagging downward by 0.16 at midspan x = -1.59)
const xA = -4.70, xB = 1.52, xM = -1.59, rF = 0.54, sag = 0.18;
const pBent = path({ fill: GRAD_SHAFT, stroke: C_INK, width: W_MAIN });
pBent.moveTo(xA, yF + rF + 0.05)
     .quadTo(xM, yF + rF - sag, xB, yF + rF + 0.05)
     .lineTo(xB, yF - rF + 0.05)
     .quadTo(xM, yF - rF - sag, xA, yF - rF + 0.05)
     .close();

// Deflected dashed centerline
const pAx = path({ stroke: C_INK, fill: null, width: W_AXIS, dash: "dash-dotted" });
pAx.moveTo(xA - 0.12, yF + 0.05)
   .quadTo(xM, yF - sag, xB + 0.12, yF + 0.05);

// Red downward force arrow F at midspan
line(xM, yF + 1.06, xM, yF + 0.64, { stroke: C_RED, width: 3.4, cap: "butt" });
polygon([[xM - 0.17, yF + 0.68], [xM + 0.17, yF + 0.68], [xM, yF + 0.42]], { fill: C_RED, stroke: null });
label("$F$", xM + 0.24, yF + 0.86, { anchor: "west", size: 9.5, color: C_INK });

label("*flessione*", 1.84, yF + 0.12, { anchor: "west", size: 10.5 });
  ```)
})
