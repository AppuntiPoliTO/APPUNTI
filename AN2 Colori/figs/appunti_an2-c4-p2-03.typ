// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cylCol = "#475569";
const planeCol = "#1d4ed8";
const halfCol = "#15803d";
const ptCol = "#b91c1c";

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

// cilindro rho = cost (parete e basi)
const cylWallPts = [
  ...linspace(180, 360, 48).map(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), zBot)),
  ...linspace(0, 180, 48).map(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), zTop)),
];
polygon(cylWallPts, {
  fill: linearGradient(
    ["rgba(217, 119, 6, 0.14)", "rgba(254, 243, 199, 0.06)", "rgba(217, 119, 6, 0.16)"],
    { angle: 0 }
  ),
  stroke: null,
});

parametric(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), zBot), 0, 180, {
  stroke: cylCol,
  width: 0.6,
  dash: "dashed",
  opacity: 0.55,
});
parametric(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), zBot), 180, 360, {
  stroke: cylCol,
  width: 0.95,
});
line(-R, zBot, -R, zTop, { stroke: cylCol, width: 0.95 });
line(R, zBot, R, zTop, { stroke: cylCol, width: 0.95 });
ellipse(0, zTop, R, R * k, {
  fill: "rgba(254, 243, 199, 0.3)",
  stroke: cylCol,
  width: 0.95,
});

// piano orizzontale z = cost
polygon([frontLeft, frontRight, backRight, backLeft], {
  fill: "rgba(37, 99, 235, 0.11)",
  stroke: null,
});
line(backLeft, [-R, backLeft[1]], { stroke: planeCol, width: 0.85 });
line([-R, backLeft[1]], [R, backLeft[1]], { stroke: planeCol, width: 0.6, dash: "dashed", opacity: 0.55 });
line([R, backLeft[1]], backRight, { stroke: planeCol, width: 0.85 });
line(backLeft, frontLeft, { stroke: planeCol, width: 0.85 });
line(frontLeft, frontRight, { stroke: planeCol, width: 0.85 });
line(frontRight, backRight, { stroke: planeCol, width: 0.85 });

parametric(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), z0), 180, 360, {
  stroke: planeCol,
  width: 0.65,
  dash: "densely-dashed",
  opacity: 0.75,
});
parametric(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), z0), 0, 180, {
  stroke: planeCol,
  width: 0.55,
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
  fill: "rgba(21, 128, 61, 0.12)",
  stroke: halfCol,
  width: 0.9,
});
line(axisMid, hpMidExt, { stroke: halfCol, width: 0.65, dash: "densely-dashed", opacity: 0.75 });

// intersezione cilindro-semipiano e punto (rho, theta, z)
const cylBotPt = proj(R * cx, R * sy, zBot);
const cylTopPt = proj(R * cx, R * sy, zTop);
const P = proj(R * cx, R * sy, z0);

line(cylBotPt, cylTopPt, { stroke: ptCol, width: 1.6 });
circle(P, 0.085, { fill: ptCol, stroke: "white", width: 0.65 });

// freccia curva ed etichetta
const lblPos = [2.45, 1.85];
const target = mid(P, lblPos, 0.045);
const arcCenter = perp(P, lblPos, -3.5);
const arcRadius = vdist(arcCenter, lblPos);
const startDeg = deg(Math.atan2(lblPos[1] - arcCenter[1], lblPos[0] - arcCenter[0]));
let endDeg = deg(Math.atan2(target[1] - arcCenter[1], target[0] - arcCenter[0]));
if (endDeg < startDeg) endDeg += 360;

arcArrow(arcCenter[0], arcCenter[1], arcRadius, startDeg, endDeg, {
  stroke: ptCol,
  width: 0.8,
  headSize: 0.13,
});
label("$(rho, theta, z)$", lblPos, { anchor: "right", dx: 0.08, color: ptCol });
```)