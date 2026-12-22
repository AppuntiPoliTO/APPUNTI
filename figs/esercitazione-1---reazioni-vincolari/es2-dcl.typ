// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const L = 1.45;
const yTop = 2 * L;
const xLeft = -L;
const xRight = 2 * L;

const hF = 0.80;
const rLen = 0.82;
const vaLen = 0.72;
const xRef = xRight + rLen + 0.05;

const ST_FRAME = { stroke: "#000000", width: 1.2, cap: "round", join: "miter" };
const ST_FORCE = { stroke: "#8c3824", width: 1.0, headSize: 0.17 };
const ST_REACT = { stroke: "#1f4e8c", width: 1.0, headSize: 0.17 };
const ST_DIM = {
  stroke: "#000000",
  width: 0.55,
  extension: 0.10,
  gap: 0.08,
  headSize: 0.12,
  labelOpts: { size: 8.5, color: "#000000" }
};

line([rLen + 0.16, 0], [xRef + 0.08, 0], { stroke: "#444444", width: 0.45, dash: "dotted" });

line(xLeft, yTop, xRight, yTop, ST_FRAME);
line(0, 0, 0, yTop, ST_FRAME);

circle(0, 0, 0.045, { fill: "#000000", stroke: null });
circle(xRight, yTop, 0.045, { fill: "#000000", stroke: null });

arrow([xLeft, yTop + hF], [xLeft, yTop + 0.03], ST_FORCE);

arrow([0.05, 0], [rLen + 0.05, 0], ST_REACT);
arrow([0, -vaLen - 0.04], [0, -0.05], ST_REACT);
arrow([xRight + 0.05, yTop], [xRef, yTop], ST_REACT);

dimension([xLeft, yTop + hF], [0, yTop + hF], "$l$", { ...ST_DIM, offset: 0.50 });
dimension([0, yTop], [xRight, yTop], "$2 l$", { ...ST_DIM, offset: hF + 0.50 });
dimension([xRef, yTop], [xRef, 0], "$2 l$", { ...ST_DIM, offset: 0.50 });

label("$A$", [0, 0], { anchor: "above-left", dx: -0.14, dy: 0.08, size: 9, color: "#000000" });
label("$B$", [xRight, yTop], { anchor: "above-left", dx: -0.14, dy: 0.12, size: 9, color: "#000000" });
label("$F$", [xLeft, yTop + hF * 0.52], { anchor: "right", dx: 0.14, size: 9, color: "#8c3824" });

label("$O_A$", [0.46, 0], { anchor: "above", dy: 0.12, size: 9, color: "#1f4e8c" });
label("$V_A$", [0, -vaLen * 0.55], { anchor: "left", dx: -0.14, size: 9, color: "#1f4e8c" });
label("$O_B$", [xRight + rLen * 0.52, yTop], { anchor: "above", dy: 0.12, size: 9, color: "#1f4e8c" });
```)
