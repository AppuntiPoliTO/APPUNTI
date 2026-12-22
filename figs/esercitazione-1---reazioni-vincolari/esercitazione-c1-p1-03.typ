// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const L = 1.15;
const yTop = 3 * L;
const xB = 2 * L;
const xEnd = 3 * L;

const lenF1 = 1.40;
const hF2 = 0.74;

const supH = 0.30;
const supW = 0.21;
const rPin = 0.065;
const rRoller = 0.065;
const yRoller = yTop - supH - rRoller;
const yGroundB = yTop - supH - 2 * rRoller;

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

line([rPin + 0.06, 0], [xEnd + 0.06, 0], { stroke: "#444444", width: 0.45, dash: "dotted" });

polygon([[0, 0], [-supW, -supH], [supW, -supH]], ST_SUP);
line(-supW - 0.11, -supH, supW + 0.11, -supH, { stroke: "#000000", width: 1.0 });
for (const hx of linspace(-supW - 0.05, supW + 0.09, 6)) {
  line(hx, -supH, hx - 0.09, -supH - 0.12, ST_HATCH);
}

polygon([[xB, yTop], [xB - supW, yTop - supH], [xB + supW, yTop - supH]], ST_SUP);
circle(xB - 0.10, yRoller, rRoller, ST_SUP);
circle(xB + 0.10, yRoller, rRoller, ST_SUP);
line(xB - supW - 0.11, yGroundB, xB + supW + 0.11, yGroundB, { stroke: "#000000", width: 1.0 });
for (const hx of linspace(xB - supW - 0.05, xB + supW + 0.09, 6)) {
  line(hx, yGroundB, hx - 0.09, yGroundB - 0.12, ST_HATCH);
}

polyline([[0, 0], [0, yTop], [xEnd, yTop]], ST_FRAME);

circle(0, 0, rPin, { stroke: "#000000", width: 1.0, fill: "white" });
circle(xB, yTop, rPin, { stroke: "#000000", width: 1.0, fill: "white" });

arrow([-lenF1, yTop], [-0.04, yTop], ST_FORCE);
arrow([xEnd, yTop + hF2], [xEnd, yTop + 0.04], ST_FORCE);

dimension([0, yTop], [xB, yTop], "$2 l$", { ...ST_DIM, offset: hF2 + 0.60 });
dimension([xB, yTop + hF2], [xEnd, yTop + hF2], "$l$", { ...ST_DIM, offset: 0.60 });
dimension([xEnd, yTop], [xEnd, 0], "$3 l$", { ...ST_DIM, offset: 0.60 });

label("$A$", [0, 0], { anchor: "above-left", dx: -0.14, dy: 0.08, size: 9, color: "#000000" });
label("$B$", [xB, yTop], { anchor: "above-right", dx: 0.14, dy: 0.10, size: 9, color: "#000000" });
label("$F_1$", [-lenF1 * 0.52, yTop], { anchor: "above", dy: 0.12, size: 9, color: "#8c3824" });
label("$F_2$", [xEnd, yTop + hF2 * 0.52], { anchor: "right", dx: 0.14, size: 9, color: "#8c3824" });
```)
