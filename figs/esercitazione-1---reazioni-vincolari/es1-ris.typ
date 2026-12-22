// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const xMax = 7.0;
const yMax = 3.30;

const xR = 4.9;
const hR = 2.25;

const ST_AXIS = { stroke: "#000000", width: 0.9, headSize: 0.16, cap: "square" };
const ST_ACTION = { stroke: "#666666", width: 0.55, dash: "dashed" };
const ST_FORCE = { stroke: "#1f4e8c", width: 1.1, headSize: 0.18 };
const ST_DIM = {
  stroke: "#000000",
  width: 0.55,
  offset: -0.6,
  extension: 0.10,
  gap: 0.06,
  headSize: 0.12,
  labelOpts: { size: 8.5, color: "#000000" }
};

arrow([0, 0], [xMax, 0], ST_AXIS);
arrow([0, 0], [0, yMax], ST_AXIS);

line([xR, hR + 0.08], [xR, yMax - 0.15], ST_ACTION);
arrow([xR, 0], [xR, hR], ST_FORCE);

dimension([0, 0], [xR, 0], '$X^* = 7 "m"$', ST_DIM);

label("$O$", [0, 0], { anchor: "below-left", dx: -0.14, dy: -0.10, size: 9, color: "#000000" });
label("$X$", [xMax, 0], { anchor: "right", dx: 0.14, size: 9, color: "#000000" });
label("$Y$", [0, yMax], { anchor: "left", dx: -0.14, size: 9, color: "#000000" });
label('$R = 700 "N"$', [xR, hR * 0.55], { anchor: "left", dx: -0.16, size: 9, color: "#1f4e8c" });
```)
