// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R = 2.65;
const rHub = 0.62;
const rShaft = 0.22;

const rWorm = 0.66;
const dWorm = 2 * rWorm;
const wWorm = 2.56;
const xWormL = -wWorm / 2;
const xWormR = wWorm / 2;
const yWormBot = R;
const yWormTop = yWormBot + dWorm;
const yWorm = yWormBot + rWorm;

const rCollar = 0.54;
const wCollar = 0.66;
const xCollarL = xWormL - wCollar;

const rShaftW = 0.21;
const lShaftW = 0.58;
const xShaftL = xCollarL - lShaftW;

const ST_PITCH = { width: 0.55, stroke: "#222222", dash: [6.5, 2.0, 1.2, 2.0] };
const ST_AXIS = { width: 0.45, stroke: "#333333", dash: [7.0, 2.2, 1.2, 2.2] };
const ST_HIDDEN = { width: 0.55, stroke: "#222222", dash: [3.2, 1.8] };

const GRAD_V = linearGradient(
  [["#9e9e9e", 0], ["#d2d2d2", 0.26], ["#f5f5f5", 0.64], ["#b6b6b6", 1]],
  { angle: 90 }
);

// --- Helper geometrici ---
function drawEllipticArrow(cx, cy, rx, ry, startDeg, endDeg) {
  const sgn = endDeg > startDeg ? 1 : -1;
  const endRad = rad(endDeg);
  const tip = [cx + rx * Math.cos(endRad), cy + ry * Math.sin(endRad)];
  const tx = -rx * Math.sin(endRad) * sgn;
  const ty = ry * Math.cos(endRad) * sgn;
  const tLen = Math.hypot(tx, ty);
  const ux = tx / tLen;
  const uy = ty / tLen;

  const hLen = 0.17;
  const hHalf = 0.06;
  const dDeg = sgn * deg((hLen * 0.75) / Math.hypot(rx * Math.sin(endRad), ry * Math.cos(endRad)));

  parametric(
    t => [cx + rx * Math.cos(rad(t)), cy + ry * Math.sin(rad(t))],
    startDeg,
    endDeg - dDeg,
    { samples: 48, width: 0.68, stroke: "black" }
  );

  const bx = tip[0] - hLen * ux;
  const by = tip[1] - hLen * uy;
  polygon(
    [tip, [bx - hHalf * uy, by + hHalf * ux], [bx + hHalf * uy, by - hHalf * ux]],
    { fill: "black", stroke: null }
  );
}

function drawClippedThread(xBot, xTop, opts) {
  let xa = xBot;
  let ya = yWormBot;
  let xb = xTop;
  let yb = yWormTop;
  const dx = xb - xa;
  const dy = yb - ya;

  if (xb < xWormL || xa > xWormR) return;
  if (xa < xWormL) {
    ya = ya + ((xWormL - xa) / dx) * dy;
    xa = xWormL;
  }
  if (xb > xWormR) {
    yb = yb - ((xb - xWormR) / dx) * dy;
    xb = xWormR;
  }
  if (Math.hypot(xb - xa, yb - ya) > 0.02) {
    line(xa, ya, xb, yb, opts);
  }
}

// --- Ruota elicoidale (vista inferiore) ---
circle(0, 0, R, ST_PITCH);
circle(0, 0, rHub, { fill: "#dcdcdc", stroke: "black", width: 0.8 });
circle(0, 0, rShaft, { fill: "white", stroke: "black", width: 0.75 });

// --- Vite senza fine, collare e albero (vista superiore) ---
rect(xWormL, yWormBot, wWorm, dWorm, { fill: GRAD_V, stroke: null });

const threadPitch = 0.40;
const threadShift = 0.34;
for (let k = -1; k <= 6; k++) {
  const xb = xWormL + 0.16 + k * threadPitch;
  const xt = xb + threadShift;
  drawClippedThread(xb + 0.045, xt + 0.045, { width: 0.45, stroke: "#8c8c8c" });
  drawClippedThread(xb, xt, { width: 0.92, stroke: "#1a1a1a" });
}

rect(xWormL, yWormBot, wWorm, dWorm, { fill: null, stroke: "black", width: 0.85 });
rect(xCollarL, yWorm - rCollar, wCollar, 2 * rCollar, { fill: GRAD_V, stroke: "black", width: 0.8 });

const amp = 0.055;
const sh = path({ fill: GRAD_V, stroke: "black", width: 0.78 });
sh
  .moveTo(xCollarL, yWorm - rShaftW)
  .lineTo(xShaftL, yWorm - rShaftW)
  .curveTo(
    xShaftL - amp * 1.4, yWorm - rShaftW * 0.65,
    xShaftL - amp * 1.4, yWorm - rShaftW * 0.25,
    xShaftL, yWorm
  )
  .curveTo(
    xShaftL + amp * 1.4, yWorm + rShaftW * 0.25,
    xShaftL + amp * 1.4, yWorm + rShaftW * 0.65,
    xShaftL, yWorm + rShaftW
  )
  .lineTo(xCollarL, yWorm + rShaftW)
  .close();

const brk = path({ fill: "#b8b8b8", stroke: "black", width: 0.62 });
brk
  .moveTo(xShaftL, yWorm)
  .curveTo(
    xShaftL - amp * 1.35, yWorm + rShaftW * 0.25,
    xShaftL - amp * 1.35, yWorm + rShaftW * 0.65,
    xShaftL, yWorm + rShaftW
  )
  .curveTo(
    xShaftL + amp * 1.4, yWorm + rShaftW * 0.65,
    xShaftL + amp * 1.4, yWorm + rShaftW * 0.25,
    xShaftL, yWorm
  )
  .close();

// --- Foro albero nascosto ---
line(xCollarL, yWorm + rShaftW, xWormR, yWorm + rShaftW, ST_HIDDEN);
line(xCollarL, yWorm - rShaftW, xWormR, yWorm - rShaftW, ST_HIDDEN);

// --- Assi di simmetria ---
line(-R - 0.45, 0, R + 0.45, 0, ST_AXIS);
line(0, -R - 0.35, 0, R, ST_AXIS);
line(xShaftL - 0.92, yWorm, xWormR + 0.45, yWorm, ST_AXIS);

// --- Versi di rotazione ---
arcArrow(0, 0, R * 0.62, 228, 104, {
  width: 0.75, stroke: "black", headSize: 0.16, headAngle: 22
});
drawEllipticArrow(xCollarL - lShaftW * 0.45, yWorm, 0.40, 0.62, 200, -52);
```)
