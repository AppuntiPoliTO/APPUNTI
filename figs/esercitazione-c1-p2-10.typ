// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const L = 3.5;
const A = [0, 0];
const B = [L, 0];
const E = [2 * L, 0];

const rHinge = 0.075;

const triH_A = 0.48;
const triHalf_A = 0.28;
const gndHalf_A = 0.48;
const hatch_A = 0.14;

const dTri_B = 0.42;
const triHalf_B = 0.23;
const rWheel = 0.085;
const wheelOff = 0.145;
const gndHalf_B = 0.48;
const hatch_B = 0.14;
const dGnd_B = dTri_B + 2 * rWheel;
const dInt = 1.75;
const rArc = 0.55;

const u = [Math.SQRT1_2, -Math.SQRT1_2];
const v = [Math.SQRT1_2, Math.SQRT1_2];
const ptB = (du, dv) => vadd(B, vadd(vmul(u, du), vmul(v, dv)));

const COL_BLACK = "#000000";
const COL_FORCE = "#8c3824";

const ST_BEAM = { stroke: COL_BLACK, width: 1.2, cap: "butt" };
const ST_SUP = { stroke: COL_BLACK, width: 1.0, join: "round" };
const ST_HATCH = { stroke: COL_BLACK, width: 0.55 };
const ST_HINGE = { fill: "white", stroke: COL_BLACK, width: 1.0 };
const ST_FORCE = { stroke: COL_FORCE, width: 1.0, headSize: 0.17 };
const ST_DIM = {
  stroke: COL_BLACK,
  width: 0.55,
  extension: 0.14,
  gap: 0.10,
  headSize: 0.14,
  labelOpts: { size: 8.5, color: COL_BLACK }
};

for (let x = -gndHalf_A + 0.06; x <= gndHalf_A + 0.001; x += 0.10) {
  line([x, -triH_A], [x - hatch_A, -triH_A - hatch_A], ST_HATCH);
}
line([-gndHalf_A, -triH_A], [gndHalf_A, -triH_A], ST_SUP);
polygon([A, [-triHalf_A, -triH_A], [triHalf_A, -triH_A]], {
  ...ST_SUP,
  fill: "white"
});

const P_int = ptB(dInt, 0);
line([P_int[0] - 1.35, P_int[1]], P_int, ST_HATCH);
line(B, P_int, ST_HATCH);

for (let s = -gndHalf_B + 0.06; s <= gndHalf_B + 0.001; s += 0.10) {
  line(ptB(dGnd_B, s), ptB(dGnd_B + hatch_B, s - hatch_B), ST_HATCH);
}
line(ptB(dGnd_B, -gndHalf_B), ptB(dGnd_B, gndHalf_B), ST_SUP);
polygon([B, ptB(dTri_B, -triHalf_B), ptB(dTri_B, triHalf_B)], {
  ...ST_SUP,
  fill: "white"
});
circle(ptB(dTri_B + rWheel, -wheelOff), rWheel, ST_HINGE);
circle(ptB(dTri_B + rWheel, wheelOff), rWheel, ST_HINGE);

arcArrow(P_int[0], P_int[1], rArc, 135, 180, {
  head: "both",
  headSize: 0.13,
  stroke: COL_BLACK,
  width: 0.55
});

line(A, E, ST_BEAM);
circle(A, rHinge, ST_HINGE);
circle(B, rHinge, ST_HINGE);

arrow([E[0], -0.08], [E[0], -1.00], ST_FORCE);

dimension(A, B, "$l$", { ...ST_DIM, offset: 0.72 });
dimension(B, E, "$l$", { ...ST_DIM, offset: 0.72 });

label("$A$", A, { anchor: "above-left", dx: -0.12, dy: 0.12, size: 8.5 });
label("$B$", B, { anchor: "above-left", dx: -0.12, dy: 0.12, size: 8.5 });
label("$F$", [E[0], -0.54], {
  anchor: "left",
  dx: -0.11,
  size: 8.5,
  color: COL_FORCE
});
label("$45°$", polar(0.62, 135, P_int), {
  anchor: "right",
  dx: 0.12,
  dy: 0.02,
  size: 8.5
});
```)
