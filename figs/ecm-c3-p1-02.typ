// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R1 = 1.15;
const R2 = 2.35;
const rHub = 0.40;
const rShaft = 0.18;
const rFillet = 0.08;
const betaDeg = 22;

const x1 = 0.0;
const xMesh = x1 + R1;
const x2 = xMesh + R2;

const yGearBot = 0.0;
const hGear = 0.48;
const yGearTop = yGearBot + hGear;
const yGearMid = (yGearBot + yGearTop) / 2;
const hHub = 0.44;
const yHubTop = yGearTop + hHub;
const hShaft = 0.50;
const yShaftTop = yHubTop + hShaft;
const yCenter = yShaftTop + 0.14 + R2;

const ST_TOOTH = { width: 0.42, stroke: "#262626" };
const ST_PITCH = { width: 0.55, stroke: "#222222", dash: [6.5, 2.0, 1.2, 2.0] };
const ST_AXIS = { width: 0.45, stroke: "#333333", dash: [7.0, 2.2, 1.2, 2.2] };

const GRAD_CYL = linearGradient(
  [["#b8b8b8", 0], ["#f4f4f4", 0.34], ["#d6d6d6", 0.72], ["#9c9c9c", 1]],
  { angle: 0 }
);
const GRAD_HUB = linearGradient(
  [["#c2c2c2", 0], ["#f7f7f7", 0.36], ["#d8d8d8", 0.74], ["#a4a4a4", 1]],
  { angle: 0 }
);

// --- Helper geometrici ---
function helixCurve(cx, R, phi0, slope) {
  const ya = yGearMid - phi0 / slope;
  const yb = yGearMid + (Math.PI - phi0) / slope;
  const yLo = Math.max(yGearBot, Math.min(ya, yb));
  const yHi = Math.min(yGearTop, Math.max(ya, yb));
  if (yHi - yLo < 0.005) return null;

  const pts = [];
  const steps = 6;
  for (let i = 0; i <= steps; i++) {
    const y = lerp(yLo, yHi, i / steps);
    const phi = clamp(phi0 + slope * (y - yGearMid), 0, Math.PI);
    pts.push([cx - R * Math.cos(phi), y]);
  }
  return pts;
}

function drawHelicalGearFace(cx, R, nTeeth, dir) {
  rect(cx - R, yGearBot, 2 * R, hGear, { fill: GRAD_CYL, stroke: null });

  const dPhi = Math.PI / nTeeth;
  const slope = (dir * Math.tan(rad(betaDeg))) / R;
  const extra = Math.ceil((Math.abs(slope) * (hGear / 2)) / dPhi) + 1;
  const steps = 6;

  for (let k = -extra; k <= nTeeth + extra; k++) {
    const phiA0 = (k + 0.5) * dPhi;
    const phiB0 = (k + 1.0) * dPhi;

    const leftPts = [];
    const rightPts = [];
    let hasArea = false;

    for (let i = 0; i <= steps; i++) {
      const y = lerp(yGearBot, yGearTop, i / steps);
      const pA = clamp(phiA0 + slope * (y - yGearMid), 0, Math.PI);
      const pB = clamp(phiB0 + slope * (y - yGearMid), 0, Math.PI);
      if (pB - pA > 1e-4) hasArea = true;
      leftPts.push([cx - R * Math.cos(pA), y]);
      rightPts.push([cx - R * Math.cos(pB), y]);
    }

    if (hasArea) {
      rightPts.reverse();
      polygon(leftPts.concat(rightPts), { fill: "#00000020", stroke: null });
    }

    const cA = helixCurve(cx, R, phiA0, slope);
    if (cA) polyline(cA, ST_TOOTH);
    const cB = helixCurve(cx, R, phiB0, slope);
    if (cB) polyline(cB, ST_TOOTH);
  }

  rect(cx - R, yGearBot, 2 * R, hGear, { fill: null, stroke: "black", width: 0.85 });
}

function drawHubAndShaft(cx) {
  const hub = path({ fill: GRAD_HUB, stroke: "black", width: 0.8 });
  hub
    .moveTo(cx - rHub - rFillet, yGearTop)
    .quadTo(cx - rHub, yGearTop, cx - rHub, yGearTop + rFillet)
    .lineTo(cx - rHub, yHubTop)
    .lineTo(cx + rHub, yHubTop)
    .lineTo(cx + rHub, yGearTop + rFillet)
    .quadTo(cx + rHub, yGearTop, cx + rHub + rFillet, yGearTop)
    .close();

  const amp = 0.055;
  const shaft = path({ fill: GRAD_HUB, stroke: "black", width: 0.78 });
  shaft
    .moveTo(cx - rShaft, yHubTop)
    .lineTo(cx - rShaft, yShaftTop)
    .curveTo(
      cx - rShaft * 0.65, yShaftTop + amp * 1.45,
      cx - rShaft * 0.25, yShaftTop + amp * 1.45,
      cx, yShaftTop
    )
    .curveTo(
      cx + rShaft * 0.25, yShaftTop - amp * 1.45,
      cx + rShaft * 0.65, yShaftTop - amp * 1.45,
      cx + rShaft, yShaftTop
    )
    .lineTo(cx + rShaft, yHubTop)
    .close();

  const brk = path({ fill: "#b8b8b8", stroke: "black", width: 0.65 });
  brk
    .moveTo(cx, yShaftTop)
    .curveTo(
      cx + rShaft * 0.25, yShaftTop + amp * 1.35,
      cx + rShaft * 0.65, yShaftTop + amp * 1.35,
      cx + rShaft, yShaftTop
    )
    .curveTo(
      cx + rShaft * 0.65, yShaftTop - amp * 1.45,
      cx + rShaft * 0.25, yShaftTop - amp * 1.45,
      cx, yShaftTop
    )
    .close();
}

// --- Vista inferiore (ruote elicoidali, mozzi e alberi) ---
drawHelicalGearFace(x1, R1, 16, -1);
drawHelicalGearFace(x2, R2, 33, 1);
line(xMesh, yGearBot, xMesh, yGearTop, { width: 1.15, stroke: "black" });
drawHubAndShaft(x1);
drawHubAndShaft(x2);

// --- Vista superiore (circonferenze primitive, mozzi e alberi) ---
circle(x1, yCenter, R1, ST_PITCH);
circle(x2, yCenter, R2, ST_PITCH);

circle(x1, yCenter, rHub, { fill: "#dcdcdc", stroke: "black", width: 0.8 });
circle(x1, yCenter, rShaft, { fill: "white", stroke: "black", width: 0.75 });

circle(x2, yCenter, rHub, { fill: "#dcdcdc", stroke: "black", width: 0.8 });
circle(x2, yCenter, rShaft, { fill: "white", stroke: "black", width: 0.75 });

// --- Assi di simmetria e proiezione ---
line(x1 - R1 - 0.42, yCenter, x2 + R2 + 0.35, yCenter, ST_AXIS);
line(x1, yGearBot - 0.16, x1, yCenter + R1 + 0.25, ST_AXIS);
line(x2, yGearBot - 0.16, x2, yCenter + R2 + 0.25, ST_AXIS);

// --- Versi di rotazione ---
arcArrow(x1, yCenter, R1 + 0.25, 132, 218, {
  width: 0.75, stroke: "black", headSize: 0.15, headAngle: 22
});
arcArrow(x2, yCenter, R2 * 0.62, 190, 68, {
  width: 0.75, stroke: "black", headSize: 0.16, headAngle: 22
});
```)
