// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const k = 0.36;
const proj = (x, y, z = 0) => [x, y * k + z];

const R = 1.25;
const zBot = -2.2;
const zTop = 2.2;
const z0 = 0;
const phi0 = -42;
const Rext = 2.5;

const backY = 2.3;
const frontY = -2.3;
const uL = -2.7;
const uR = 3.4;
const shear = 0.9;

const frontLeft = proj(uL - shear, frontY, z0);
const frontRight = proj(uR - shear, frontY, z0);
const backRight = proj(uR + shear, backY, z0);
const backLeft = proj(uL + shear, backY, z0);

// cilindro (parete e basi)
const cylWallPts = [
  ...linspace(180, 360, 48).map(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), zBot)),
  ...linspace(0, 180, 48).map(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), zTop)),
];
polygon(cylWallPts, {
  fill: linearGradient(
    ["rgba(59, 130, 246, 0.14)", "rgba(239, 246, 255, 0.06)", "rgba(59, 130, 246, 0.16)"],
    { angle: 0 }
  ),
  stroke: null,
});

parametric(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), zBot), 0, 180, {
  stroke: "#1e3a8a",
  width: 0.55,
  dash: "dashed",
  opacity: 0.5,
});
parametric(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), zBot), 180, 360, {
  stroke: "#1e3a8a",
  width: 0.9,
});
line(-R, zBot, -R, zTop, { stroke: "#1e3a8a", width: 0.9 });
line(R, zBot, R, zTop, { stroke: "#1e3a8a", width: 0.9 });
ellipse(0, zTop, R, R * k, {
  fill: "rgba(219, 234, 254, 0.25)",
  stroke: "#1e3a8a",
  width: 0.9,
});

// piano orizzontale z = cost
polygon([frontLeft, frontRight, backRight, backLeft], {
  fill: "rgba(14, 165, 233, 0.10)",
  stroke: null,
});
line(backLeft, [-R, backLeft[1]], { stroke: "#0369a1", width: 0.85 });
line([-R, backLeft[1]], [R, backLeft[1]], { stroke: "#0369a1", width: 0.6, dash: "dashed", opacity: 0.6 });
line([R, backLeft[1]], backRight, { stroke: "#0369a1", width: 0.85 });
line(backLeft, frontLeft, { stroke: "#0369a1", width: 0.85 });
line(frontLeft, frontRight, { stroke: "#0369a1", width: 0.85 });
line(frontRight, backRight, { stroke: "#0369a1", width: 0.85 });

parametric(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), z0), 180, 360, {
  stroke: "#0369a1",
  width: 0.6,
  dash: "densely-dashed",
  opacity: 0.7,
});
parametric(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), z0), 0, 180, {
  stroke: "#0369a1",
  width: 0.5,
  dash: "dotted",
  opacity: 0.45,
});

// semipiano verticale theta = cost
const cx = Math.cos(rad(phi0));
const sy = Math.sin(rad(phi0));
const axisBot = proj(0, 0, zBot);
const axisTop = proj(0, 0, zTop);
const hpBotExt = proj(Rext * cx, Rext * sy, zBot);
const hpTopExt = proj(Rext * cx, Rext * sy, zTop);
const axisMid = proj(0, 0, z0);
const hpMidExt = proj(Rext * cx, Rext * sy, z0);

polygon([axisBot, hpBotExt, hpTopExt, axisTop], {
  fill: "rgba(37, 99, 235, 0.11)",
  stroke: "#1d4ed8",
  width: 0.85,
});
line(axisMid, hpMidExt, { stroke: "#1d4ed8", width: 0.6, dash: "densely-dashed", opacity: 0.7 });

// intersezione cilindro-semipiano e punto (rho, theta, z)
const cylBotPt = proj(R * cx, R * sy, zBot);
const cylTopPt = proj(R * cx, R * sy, zTop);
const P = proj(R * cx, R * sy, z0);

line(cylBotPt, cylTopPt, { stroke: "#1d4ed8", width: 1.6 });
circle(P, 0.08, { fill: "#1d4ed8", stroke: "white", width: 0.6 });

// freccia curva ed etichetta
const lblPos = [2.45, 1.85];
const target = mid(P, lblPos, 0.045);
const arcCenter = perp(P, lblPos, -3.5);
const arcRadius = vdist(arcCenter, lblPos);
const startDeg = deg(Math.atan2(lblPos[1] - arcCenter[1], lblPos[0] - arcCenter[0]));
let endDeg = deg(Math.atan2(target[1] - arcCenter[1], target[0] - arcCenter[0]));
if (endDeg < startDeg) endDeg += 360;

arcArrow(arcCenter[0], arcCenter[1], arcRadius, startDeg, endDeg, {
  stroke: "#1d4ed8",
  width: 0.75,
  headSize: 0.13,
});
label("$(rho, theta, z)$", lblPos, { anchor: "right", dx: 0.08, color: "#1d4ed8" });
```)
