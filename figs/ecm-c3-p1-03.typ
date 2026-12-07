// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R2 = 2.25;
const R1 = 1.32;
const f = 0.72;
const R2in = f * R2;
const R1in = f * R1;

const rHub1 = 0.60;
const wHub1 = 0.56;
const rShaft1 = 0.21;
const lShaft1 = 0.50;

const rHub2 = 0.65;
const hHub2 = 0.52;
const rShaft2 = 0.22;
const hShaft2 = 0.48;

const xV = 0.0;
const yL = 0.0;
const yO = R2 + 0.50 + R1;

const xPinOut = xV - R2;
const xPinIn = xV - R2in;
const xHub1L = xPinOut - wHub1;
const xShaft1L = xHub1L - lShaft1;

const yGear2Out = yO + R1;
const yGear2In = yO + R1in;
const yHub2T = yGear2Out + hHub2;
const yShaft2T = yHub2T + hShaft2;

const ST_MAIN = { width: 0.82, stroke: "black" };
const ST_TOOTH = { width: 0.45, stroke: "#282828" };
const ST_HIDDEN = { width: 0.55, stroke: "#222222", dash: [3.2, 1.8] };
const ST_CONE = { width: 0.52, stroke: "#333333" };
const ST_AXIS = { width: 0.45, stroke: "#333333", dash: [7.0, 2.2, 1.2, 2.2] };

const GRAD_H = linearGradient(
  [["#b8b8b8", 0], ["#f5f5f5", 0.35], ["#d4d4d4", 0.72], ["#9c9c9c", 1]],
  { angle: 0 }
);
const GRAD_V = linearGradient(
  [["#9c9c9c", 0], ["#d4d4d4", 0.28], ["#f5f5f5", 0.65], ["#b8b8b8", 1]],
  { angle: 90 }
);
const GRAD_RING = linearGradient(
  [["#f2f2f2", 0], ["#d4d4d4", 0.5], ["#a6a6a6", 1]],
  { angle: -45 }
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

function drawLeftPinion(yAxis) {
  const body = [
    [xPinOut, yAxis - R1],
    [xPinIn, yAxis - R1in],
    [xPinIn, yAxis + R1in],
    [xPinOut, yAxis + R1]
  ];
  polygon(body, { fill: GRAD_V, stroke: null });

  const nTeeth = 14;
  for (let k = 1; k < nTeeth; k++) {
    const phi = (k / nTeeth) * Math.PI;
    const c = Math.cos(phi);
    line(xPinOut, yAxis - R1 * c, xPinIn, yAxis - R1in * c, ST_TOOTH);
  }
  polygon(body, { fill: null, stroke: "black", width: 0.82 });

  rect(xHub1L, yAxis - rHub1, wHub1, 2 * rHub1, { fill: GRAD_V, stroke: "black", width: 0.8 });

  const amp = 0.055;
  const sh = path({ fill: GRAD_V, stroke: "black", width: 0.78 });
  sh
    .moveTo(xHub1L, yAxis - rShaft1)
    .lineTo(xShaft1L, yAxis - rShaft1)
    .curveTo(
      xShaft1L - amp * 1.4, yAxis - rShaft1 * 0.65,
      xShaft1L - amp * 1.4, yAxis - rShaft1 * 0.25,
      xShaft1L, yAxis
    )
    .curveTo(
      xShaft1L + amp * 1.4, yAxis + rShaft1 * 0.25,
      xShaft1L + amp * 1.4, yAxis + rShaft1 * 0.65,
      xShaft1L, yAxis + rShaft1
    )
    .lineTo(xHub1L, yAxis + rShaft1)
    .close();

  const brk = path({ fill: "#b8b8b8", stroke: "black", width: 0.62 });
  brk
    .moveTo(xShaft1L, yAxis)
    .curveTo(
      xShaft1L - amp * 1.35, yAxis + rShaft1 * 0.25,
      xShaft1L - amp * 1.35, yAxis + rShaft1 * 0.65,
      xShaft1L, yAxis + rShaft1
    )
    .curveTo(
      xShaft1L + amp * 1.4, yAxis + rShaft1 * 0.65,
      xShaft1L + amp * 1.4, yAxis + rShaft1 * 0.25,
      xShaft1L, yAxis
    )
    .close();

  line(xHub1L, yAxis + rShaft1, xPinIn, yAxis + rShaft1, ST_HIDDEN);
  line(xHub1L, yAxis - rShaft1, xPinIn, yAxis - rShaft1, ST_HIDDEN);
}

function drawTopGear() {
  const body = [
    [xV - R2, yGear2Out],
    [xV - R2in, yGear2In],
    [xV + R2in, yGear2In],
    [xV + R2, yGear2Out]
  ];
  polygon(body, { fill: GRAD_H, stroke: null });

  const nTeeth = 22;
  for (let k = 1; k < nTeeth; k++) {
    const phi = (k / nTeeth) * Math.PI;
    const c = Math.cos(phi);
    line(xV - R2 * c, yGear2Out, xV - R2in * c, yGear2In, ST_TOOTH);
  }
  polygon(body, { fill: null, stroke: "black", width: 0.82 });

  rect(xV - rHub2, yGear2Out, 2 * rHub2, hHub2, { fill: GRAD_H, stroke: "black", width: 0.8 });

  const amp = 0.055;
  const sh = path({ fill: GRAD_H, stroke: "black", width: 0.78 });
  sh
    .moveTo(xV - rShaft2, yHub2T)
    .lineTo(xV - rShaft2, yShaft2T)
    .curveTo(
      xV - rShaft2 * 0.65, yShaft2T + amp * 1.4,
      xV - rShaft2 * 0.25, yShaft2T + amp * 1.4,
      xV, yShaft2T
    )
    .curveTo(
      xV + rShaft2 * 0.25, yShaft2T - amp * 1.4,
      xV + rShaft2 * 0.65, yShaft2T - amp * 1.4,
      xV + rShaft2, yShaft2T
    )
    .lineTo(xV + rShaft2, yHub2T)
    .close();

  const brk = path({ fill: "#b8b8b8", stroke: "black", width: 0.62 });
  brk
    .moveTo(xV, yShaft2T)
    .curveTo(
      xV + rShaft2 * 0.25, yShaft2T + amp * 1.35,
      xV + rShaft2 * 0.65, yShaft2T + amp * 1.35,
      xV + rShaft2, yShaft2T
    )
    .curveTo(
      xV + rShaft2 * 0.65, yShaft2T - amp * 1.4,
      xV + rShaft2 * 0.25, yShaft2T - amp * 1.4,
      xV, yShaft2T
    )
    .close();

  line(xV - rShaft2, yHub2T, xV - rShaft2, yGear2In, ST_HIDDEN);
  line(xV + rShaft2, yHub2T, xV + rShaft2, yGear2In, ST_HIDDEN);
}

// --- Vista superiore: generatrici dei coni primitivi ---
const coneGap = 0.14;
const coneEnd = 0.68;
line(xV - coneGap * R2, yO + coneGap * R1, xV - coneEnd * R2, yO + coneEnd * R1, ST_CONE);
line(xV + coneGap * R2, yO + coneGap * R1, xV + coneEnd * R2, yO + coneEnd * R1, ST_CONE);
line(xV - coneGap * R2, yO - coneGap * R1, xV - coneEnd * R2, yO - coneEnd * R1, ST_CONE);
line(xV + coneGap * R2, yO - coneGap * R1, xV + coneEnd * R2, yO - coneEnd * R1, ST_CONE);

// --- Vista superiore: ruote, mozzi e alberi ---
drawTopGear();
drawLeftPinion(yO);

// --- Vista inferiore: ruota conica grande ---
circle(xV, yL, R2, { fill: GRAD_RING, stroke: "black", width: 0.85 });

const nRadial = 34;
for (let k = 0; k < nRadial; k++) {
  const a = (k / nRadial) * 360;
  line(polar(R2in, a, [xV, yL]), polar(R2, a, [xV, yL]), ST_TOOTH);
}

circle(xV, yL, R2in, { fill: "#d8d8d8", stroke: "black", width: 0.78 });
circle(xV, yL, rShaft2, { fill: "white", stroke: "black", width: 0.75 });

// --- Vista inferiore: pignone sinistro in primo piano ---
drawLeftPinion(yL);

// --- Assi di simmetria e concorrenza ---
line(xShaft1L - 0.62, yO, xV + R2 * 0.78, yO, ST_AXIS);
line(xShaft1L - 0.62, yL, xV + R2 + 0.55, yL, ST_AXIS);
line(xV, yL - R2 - 0.30, xV, yShaft2T + 0.55, ST_AXIS);

// --- Versi di rotazione ---
drawEllipticArrow(xV, yHub2T + hShaft2 * 0.56, 0.62, 0.36, 72, 325);
drawEllipticArrow(xHub1L - lShaft1 * 0.45, yO, 0.38, 0.60, 200, -55);
drawEllipticArrow(xHub1L - lShaft1 * 0.45, yL, 0.38, 0.60, 200, -55);
arcArrow(xV, yL, 0.88, 38, -42, {
  width: 0.75, stroke: "black", headSize: 0.16, headAngle: 22
});
```)
