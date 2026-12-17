// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const R1 = 1.15;
const R2 = 2.35;
const rHub = 0.40;
const rShaft = 0.18;
const rFillet = 0.08;

const x1 = 0.0;
const xMesh = x1 + R1;
const x2 = xMesh + R2;

const yGearBot = 0.0;
const hGear = 0.48;
const yGearTop = yGearBot + hGear;
const hHub = 0.44;
const yHubTop = yGearTop + hHub;
const hShaft = 0.50;
const yShaftTop = yHubTop + hShaft;
const yCenter = yShaftTop + 0.14 + R2;

const ST_MAIN = { width: 0.85, stroke: "black" };
const ST_DETAIL = { width: 0.65, stroke: "black" };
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
function drawGearFace(cx, R, nTeeth) {
  rect(cx - R, yGearBot, 2 * R, hGear, { fill: GRAD_CYL, stroke: null });

  for (let k = 0; k < nTeeth; k++) {
    const a0 = ((k + 0.5) / nTeeth) * Math.PI;
    const a1 = ((k + 1.0) / nTeeth) * Math.PI;
    const xa = cx - R * Math.cos(a0);
    const xb = cx - R * Math.cos(a1);

    if (xb - xa > 0.004) {
      rect(xa, yGearBot, xb - xa, hGear, { fill: "#00000024", stroke: null });
    }
    if (k < nTeeth - 1) {
      line(xa, yGearBot, xa, yGearTop, ST_TOOTH);
      line(xb, yGearBot, xb, yGearTop, ST_TOOTH);
    } else {
      line(xa, yGearBot, xa, yGearTop, ST_TOOTH);
    }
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

// --- Vista inferiore (ruote, mozzi e alberi) ---
drawGearFace(x1, R1, 18);
drawGearFace(x2, R2, 37);
line(xMesh, yGearBot, xMesh, yGearTop, { width: 1.05, stroke: "black" });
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
line(x1 - R1 - 0.35, yCenter, x2 + R2 + 0.35, yCenter, ST_AXIS);
line(x1, yGearBot - 0.16, x1, yCenter + R1 + 0.25, ST_AXIS);
line(x2, yGearBot - 0.16, x2, yCenter + R2 + 0.25, ST_AXIS);

// --- Versi di rotazione ---
arcArrow(x1, yCenter, R1 + 0.26, 208, 262, {
  width: 0.75, stroke: "black", headSize: 0.15, headAngle: 22
});
arcArrow(x2, yCenter, R2 * 0.62, 190, 68, {
  width: 0.75, stroke: "black", headSize: 0.16, headAngle: 22
});
```)
