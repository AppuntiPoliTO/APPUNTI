// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const xA = 0;
const xWheel = 3.10;
const xB = 4.70;
const xShaftL = -1.85;
const xShaftR = 5.30;

const rShaft1 = 0.26;
const rShaft2 = 0.32;
const rShaft3 = 0.38;

const wBearHalf = 0.36;
const yBearOut = 0.92;
const yBearHouse = 1.04;

const wWheelHalf = 0.40;
const rRoot = 1.53;
const rPrim = 1.65;
const rOut = 1.75;

const C_BLACK = "#000000";
const C_FILL = "#e6e6e6";
const C_AXIS = "#333333";
const C_RED = "#8c3824";

const ST_MAIN = { stroke: C_BLACK, width: 1.1, join: "miter", cap: "butt" };
const ST_THIN = { stroke: C_BLACK, width: 0.55 };
const ST_AXIS = { stroke: C_AXIS, width: 0.45, dash: "dash-dotted" };
const ST_RED = { stroke: C_RED, width: 1.0, headSize: 0.16, headAngle: 24 };

function doubleArrow(p1, p2, opts) {
  const dir = vnorm(vsub(p2, p1));
  const hs = (opts && opts.headSize) || 0.16;
  const p2b = vsub(p2, vmul(dir, hs * 1.15));
  arrow(p1, p2, opts);
  arrow(p1, p2b, opts);
}

function drawBearing(cx, isFixed) {
  const x0 = cx - wBearHalf;
  const x1 = cx + wBearHalf;
  const rBall = 0.13;
  const yBall = (rShaft2 + yBearOut) / 2;

  for (const sgn of [1, -1]) {
    const yIn = sgn * rShaft2;
    const yOut = sgn * yBearOut;
    const yMin = Math.min(yIn, yOut);
    const hBox = Math.abs(yOut - yIn);

    rect(x0, yMin, 2 * wBearHalf, hBox, { fill: C_FILL, stroke: C_BLACK, width: 1.0 });

    const yRingIn = sgn * (yBall - rBall * 0.72);
    const yRingOut = sgn * (yBall + rBall * 0.72);
    line(x0, yRingIn, x1, yRingIn, ST_THIN);
    line(x0, yRingOut, x1, yRingOut, ST_THIN);

    circle(cx, sgn * yBall, rBall, { fill: "white", stroke: C_BLACK, width: 0.7 });

    const yCap = sgn * yBearHouse;
    if (isFixed) {
      polyline([
        [x0 - 0.08, yOut],
        [x0 - 0.08, yCap],
        [x1 + 0.08, yCap],
        [x1 + 0.08, yOut]
      ], { stroke: C_BLACK, width: 1.0 });
    } else {
      line(x0 - 0.14, yCap, x1 + 0.14, yCap, { stroke: C_BLACK, width: 1.0 });
      line(x0 - 0.04, yOut, x1 + 0.04, yOut, { stroke: C_BLACK, width: 1.0 });
    }
  }
}

// --- Albero orizzontale ---
const xStep1 = xA - wBearHalf;
const xStep2 = xA + wBearHalf;
const xStep3 = xWheel - wWheelHalf;
const xStep4 = xWheel + wWheelHalf;
const xStep5 = xB + wBearHalf;

polygon([
  [xShaftL, rShaft1],
  [xStep1, rShaft1],
  [xStep1, rShaft2],
  [xStep2, rShaft2],
  [xStep2, rShaft3],
  [xStep3, rShaft3],
  [xStep3, rShaft2],
  [xShaftR, rShaft2],
  [xShaftR, -rShaft2],
  [xStep3, -rShaft2],
  [xStep3, -rShaft3],
  [xStep2, -rShaft3],
  [xStep2, -rShaft2],
  [xStep1, -rShaft2],
  [xStep1, -rShaft1],
  [xShaftL, -rShaft1]
], { fill: "white", stroke: C_BLACK, width: 1.1, join: "miter" });

// --- Supporti (cuscinetti A e B) ---
drawBearing(xA, false);
drawBearing(xB, true);

// --- Ruota dentata elicoidale ---
const xW0 = xWheel - wWheelHalf;
const xW1 = xWheel + wWheelHalf;

rect(xW0, rShaft2, 2 * wWheelHalf, rOut - rShaft2, { fill: C_FILL, stroke: C_BLACK, width: 1.1 });
rect(xW0, -rOut, 2 * wWheelHalf, rOut - rShaft2, { fill: C_FILL, stroke: C_BLACK, width: 1.1 });

line(xW0, rRoot, xW1, rRoot, ST_THIN);
line(xW0, -rRoot, xW1, -rRoot, ST_THIN);
line(xW0 - 0.08, rPrim, xW1 + 0.08, rPrim, ST_AXIS);
line(xW0 - 0.08, -rPrim, xW1 + 0.08, -rPrim, ST_AXIS);

// --- Assi di simmetria ---
line(xShaftL - 0.15, 0, xShaftR + 0.25, 0, ST_AXIS);
line(xA, -rOut, xA, rOut, ST_AXIS);
line(xWheel, -rOut - 0.15, xWheel, rOut + 0.15, ST_AXIS);
line(xB, -rOut, xB, yBearHouse + 0.22, ST_AXIS);

// --- Terna x, y, z sull'albero ---
const O = [-1.25, 0];
const xAxisEnd = [-0.52, 0];
const yAxisEnd = [-1.25, 0.92];
const rZ = 0.105;

arrow(O, xAxisEnd, { stroke: C_BLACK, width: 0.8, headSize: 0.13, headAngle: 25 });
arrow(O, yAxisEnd, { stroke: C_BLACK, width: 0.8, headSize: 0.13, headAngle: 25 });
circle(O, rZ, { fill: "white", stroke: C_BLACK, width: 0.8 });
circle(O, 0.036, { fill: C_BLACK, stroke: null });

// --- Coppia equilibrante C e forze sul dente ---
const pC1 = [-2.95, 0];
const pC2 = [-1.96, 0];
doubleArrow(pC1, pC2, ST_RED);

const pTooth = [xWheel, rPrim];
const rFt = 0.125;
const dCross = rFt * 0.66;
const pFaEnd = [xWheel + 1.05, rPrim];
const pFrEnd = [xWheel, rPrim - 0.98];

arrow([xWheel + rFt, rPrim], pFaEnd, ST_RED);
arrow([xWheel, rPrim - rFt], pFrEnd, ST_RED);

circle(pTooth, rFt, { fill: "white", stroke: C_RED, width: 1.0 });
line(xWheel - dCross, rPrim - dCross, xWheel + dCross, rPrim + dCross, { stroke: C_RED, width: 0.95 });
line(xWheel - dCross, rPrim + dCross, xWheel + dCross, rPrim - dCross, { stroke: C_RED, width: 0.95 });

// --- Quote a, l, r ---
push();
style({ stroke: C_BLACK, width: 0.55 });
dimension([xA, rOut], [xWheel, rOut], "$a$", {
  offset: 0.70,
  extension: 0.12,
  gap: 0.08,
  headSize: 0.12,
  labelOpts: { anchor: "above", dy: 0.08, size: 9, color: C_BLACK }
});
dimension([xB, -rOut], [xA, -rOut], "$l$", {
  offset: 0.70,
  extension: 0.12,
  gap: 0.08,
  headSize: 0.12,
  labelOpts: { anchor: "below", dy: -0.08, size: 9, color: C_BLACK }
});
dimension([xW0, 0], [xW0, rPrim], "$r$", {
  offset: 0.70,
  extension: 0.12,
  gap: 0.08,
  headSize: 0.11,
  labelOpts: { anchor: "left", dx: -0.09, size: 9, color: C_BLACK }
});
pop();

// --- Etichette ---
label("$A$", [xA - 0.14, -yBearHouse - 0.12], { anchor: "below-left", size: 9, color: C_BLACK });
label("$B$", [xB + 0.14, -yBearHouse - 0.12], { anchor: "below-right", size: 9, color: C_BLACK });

label("$x$", [-0.62, -rShaft1 - 0.06], { anchor: "below", size: 9, color: C_BLACK });
label("$y$", yAxisEnd, { anchor: "left", dx: -0.08, dy: -0.05, size: 9, color: C_BLACK });
label("$z$", [-1.25, -rShaft1 - 0.06], { anchor: "below", size: 9, color: C_BLACK });

label("$C$", mid(pC1, pC2), { anchor: "below", dy: -0.10, size: 9, color: C_RED });
label("$F_t$", [xWheel, rPrim + rFt], { anchor: "above-left", dx: -0.14, dy: 0.08, size: 9, color: C_RED });
label("$F_a$", mid([xWheel + rFt, rPrim], pFaEnd, 0.55), { anchor: "above", dy: 0.09, size: 9, color: C_RED });
label("$F_r$", mid([xWheel, rPrim - rFt], pFrEnd, 0.52), { anchor: "right", dx: 0.10, size: 9, color: C_RED });
```)
