// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const h = 1.25;
const d = h / Math.SQRT2;
const beamDx = 1.80;
const beamDy = -1.17;
const beamAngle = Math.atan2(beamDy, beamDx);

const cxA = 2.70;
const cxB = 8.00;
const ySub = -1.42;

const ST_SIDE = { stroke: "#000000", width: 0.95, fill: "white", join: "miter" };
const ST_SEC = { stroke: "#000000", width: 1.0, fill: "#e6e6e6", join: "miter" };
const ST_HATCH = { stroke: "#000000", width: 0.55 };
const ST_AXIS = { stroke: "#000000", width: 0.75 };
const ST_FORCE = { stroke: "#8c3824", width: 1.3 };
const ST_DIM = { stroke: "#000000", width: 0.5 };

function makeProj(ox, oy) {
  return (s, y, z) => [ox + (s - 1) * beamDx - z, oy + (s - 1) * beamDy + y];
}

function drawHatchTicks(p1, p2, n, dx, dy) {
  for (let i = 0; i <= n; i++) {
    const pt = mid(p1, p2, i / n);
    line(pt, vadd(pt, [dx, dy]), ST_HATCH);
  }
}

// --- Pannello (a): sezione quadrata ---
const Pa = makeProj(cxA, 0);
const aTL0 = Pa(0, h / 2, h / 2);
const aBL0 = Pa(0, -h / 2, h / 2);
const aTR0 = Pa(0, h / 2, -h / 2);
const aTL1 = Pa(1, h / 2, h / 2);
const aBL1 = Pa(1, -h / 2, h / 2);
const aBR1 = Pa(1, -h / 2, -h / 2);
const aTR1 = Pa(1, h / 2, -h / 2);

polygon([aTL0, aBL0, aBL1, aTL1], ST_SIDE);
polygon([aTL0, aTR0, aTR1, aTL1], ST_SIDE);
polygon([aTL1, aBL1, aBR1, aTR1], ST_SEC);

drawHatchTicks(aBL0, aTL0, 5, -0.20, -0.20);
drawHatchTicks(aTL0, aTR0, 5, 0.20, 0.20);

const ayTip = [cxA, h / 2 + 0.42];
const azTip = [cxA - h / 2 - 0.42, 0];
const axTip = [cxA + 1.15 * Math.cos(beamAngle), 1.15 * Math.sin(beamAngle)];
arrow([cxA, -h / 2], ayTip, { ...ST_AXIS, headSize: 0.14, headAngle: 24 });
arrow([cxA + h / 2, 0], azTip, { ...ST_AXIS, headSize: 0.14, headAngle: 24 });
arrow([cxA, 0], axTip, { ...ST_AXIS, headSize: 0.14, headAngle: 24 });

const pFaStart = [cxA, h / 2 + 1.32];
const pFaEnd = [cxA, h / 2 + 0.56];
arrow(pFaStart, pFaEnd, { ...ST_FORCE, headSize: 0.20, headAngle: 24 });

dimension(aBL1, aBR1, "$h$", {
  offset: -0.36,
  extension: 0.11,
  gap: 0.05,
  headSize: 0.13,
  ...ST_DIM,
  labelOpts: { size: 8.5, color: "#000000" }
});

label("$y$", ayTip, { anchor: "left", dx: -0.10, size: 8.5, color: "#000000" });
label("$z$", azTip, { anchor: "above", dy: 0.07, size: 8.5, color: "#000000" });
label("$x$", axTip, { anchor: "below-right", dx: 0.05, dy: -0.04, size: 8.5, color: "#000000" });
label("$F$", mid(pFaStart, pFaEnd, 0.45), { anchor: "right", dx: 0.10, size: 9.5, color: "#8c3824" });
label("$(a)$", [cxA - 0.75, ySub], { anchor: "center", size: 9.5, color: "#000000" });

// --- Pannello (b): sezione quadrata ruotata di 45 gradi ---
const Pb = makeProj(cxB, 0);
const bT0 = Pb(0, d, 0);
const bL0 = Pb(0, 0, d);
const bR0 = Pb(0, 0, -d);
const bT1 = Pb(1, d, 0);
const bL1 = Pb(1, 0, d);
const bB1 = Pb(1, -d, 0);
const bR1 = Pb(1, 0, -d);

polygon([bT0, bL0, bL1, bT1], ST_SIDE);
polygon([bT0, bR0, bR1, bT1], ST_SIDE);
polygon([bT1, bL1, bB1, bR1], ST_SEC);

drawHatchTicks(bL0, bT0, 5, -0.18, 0.18);
drawHatchTicks(bT0, bR0, 5, 0.18, 0.18);

const byTip = [cxB, d + 0.42];
const bzTip = [cxB - d - 0.42, 0];
const bxTip = [cxB + 1.15 * Math.cos(beamAngle), 1.15 * Math.sin(beamAngle)];
arrow([cxB, -d], byTip, { ...ST_AXIS, headSize: 0.14, headAngle: 24 });
arrow([cxB + d, 0], bzTip, { ...ST_AXIS, headSize: 0.14, headAngle: 24 });
arrow([cxB, 0], bxTip, { ...ST_AXIS, headSize: 0.14, headAngle: 24 });

const pFbStart = [cxB, d + 1.32];
const pFbEnd = [cxB, d + 0.56];
arrow(pFbStart, pFbEnd, { ...ST_FORCE, headSize: 0.20, headAngle: 24 });

dimension(bL1, bB1, "$h$", {
  offset: -0.34,
  extension: 0.11,
  gap: 0.05,
  headSize: 0.13,
  ...ST_DIM,
  labelOpts: { size: 8.5, color: "#000000" }
});

label("$y$", byTip, { anchor: "left", dx: -0.10, size: 8.5, color: "#000000" });
label("$z$", bzTip, { anchor: "below", dy: -0.08, size: 8.5, color: "#000000" });
label("$x$", bxTip, { anchor: "below-right", dx: 0.05, dy: -0.04, size: 8.5, color: "#000000" });
label("$F$", mid(pFbStart, pFbEnd, 0.45), { anchor: "right", dx: 0.10, size: 9.5, color: "#8c3824" });
label("$(b)$", [cxB - 0.85, ySub], { anchor: "center", size: 9.5, color: "#000000" });
```)
