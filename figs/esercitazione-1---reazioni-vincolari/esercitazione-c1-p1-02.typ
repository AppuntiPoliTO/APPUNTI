// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const L = 1.60;
const yTop = 2 * L;
const xLeft = -L;
const xRight = 2 * L;

const hF = 0.92;
const supH = 0.34;
const supW = 0.23;
const rPin = 0.07;
const rRoller = 0.068;
const xWall = xRight + supH + 2 * rRoller;
const xWallEnd = xWall + 0.13;

const ST_FRAME = { stroke: "#000000", width: 1.2, cap: "round", join: "miter" };
const ST_SUP = { stroke: "#000000", width: 0.9, fill: "white", join: "round" };
const ST_HATCH = { stroke: "#000000", width: 0.5, cap: "round" };
const ST_FORCE = { stroke: "#8c3824", width: 1.0, headSize: 0.17 };
const ST_DIM = {
  stroke: "#000000",
  width: 0.55,
  extension: 0.10,
  gap: 0.06,
  headSize: 0.12,
  labelOpts: { size: 8.5, color: "#000000" }
};

line([rPin + 0.07, 0], [xWallEnd + 0.06, 0], { stroke: "#222222", width: 0.45, dash: "dotted" });

polygon([[0, 0], [-supW, -supH], [supW, -supH]], ST_SUP);
line(-supW - 0.12, -supH, supW + 0.12, -supH, { stroke: "#000000", width: 1.0 });
for (const hx of linspace(-supW - 0.06, supW + 0.10, 6)) {
  line(hx, -supH, hx - 0.10, -supH - 0.13, ST_HATCH);
}

polygon([[xRight, yTop], [xRight + supH, yTop + supW], [xRight + supH, yTop - supW]], ST_SUP);
circle(xRight + supH + rRoller, yTop + 0.105, rRoller, ST_SUP);
circle(xRight + supH + rRoller, yTop - 0.105, rRoller, ST_SUP);
line(xWall, yTop - supW - 0.10, xWall, yTop + supW + 0.10, { stroke: "#000000", width: 1.0 });
for (const hy of linspace(yTop - supW - 0.04, yTop + supW + 0.10, 6)) {
  line(xWall, hy, xWall + 0.13, hy - 0.10, ST_HATCH);
}

line(xLeft, yTop, xRight, yTop, ST_FRAME);
line(0, 0, 0, yTop, ST_FRAME);

circle(0, 0, rPin, { stroke: "#000000", width: 1.0, fill: "white" });
circle(xRight, yTop, rPin, { stroke: "#000000", width: 1.0, fill: "white" });

arrow([xLeft, yTop + hF], [xLeft, yTop + 0.03], ST_FORCE);

dimension([xLeft, yTop + hF], [0, yTop + hF], "$l$", { ...ST_DIM, offset: 0.60 });
dimension([0, yTop], [xRight, yTop], "$2 l$", { ...ST_DIM, offset: hF + 0.60 });
dimension([xWallEnd, yTop], [xWallEnd, 0], "$2 l$", { ...ST_DIM, offset: 0.60 });

label("$A$", [0, 0], { anchor: "above-left", dx: -0.14, dy: 0.08, size: 9, color: "#000000" });
label("$B$", [xRight, yTop], { anchor: "above-left", dx: -0.14, dy: 0.12, size: 9, color: "#000000" });
label("$F$", [xLeft, yTop + hF * 0.52], { anchor: "right", dx: 0.14, size: 9, color: "#8c3824" });
```)
