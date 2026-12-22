// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const xMax = 7.6;
const yMax = 2.65;

const x1 = 3.5;
const x2 = 5.0;
const x3 = 6.3;

const h1 = 1.35;
const h2 = 1.75;
const h3 = 2.30;

const ST_AXIS = { stroke: "#000000", width: 0.9, headSize: 0.16, cap: "square" };
const ST_FORCE = { stroke: "#8c3824", width: 1.0, headSize: 0.18 };
const ST_DIM = {
  stroke: "#000000",
  width: 0.55,
  extension: 0.10,
  gap: 0.06,
  headSize: 0.12,
  labelOpts: { size: 8.5, color: "#000000" }
};

arrow([0, 0], [xMax, 0], ST_AXIS);
arrow([0, 0], [0, yMax], ST_AXIS);

arrow([x1, 0], [x1, h1], ST_FORCE);
arrow([x2, h2], [x2, 0], ST_FORCE);
arrow([x3, 0], [x3, h3], ST_FORCE);

dimension([0, 0], [x1, 0], "$X_1$", { ...ST_DIM, offset: -0.65 });
dimension([0, 0], [x2, 0], "$X_2$", { ...ST_DIM, offset: -1.15 });
dimension([0, 0], [x3, 0], "$X_3$", { ...ST_DIM, offset: -1.65 });

label("$O$", [0, 0], { anchor: "below-left", dx: -0.15, dy: -0.10, size: 9, color: "#000000" });
label("$X$", [xMax, 0], { anchor: "right", dx: 0.14, size: 9, color: "#000000" });
label("$Y$", [0, yMax], { anchor: "left", dx: -0.14, size: 9, color: "#000000" });

label("$F_1$", [x1, h1 * 0.68], { anchor: "left", dx: -0.16, size: 9, color: "#8c3824" });
label("$F_2$", [x2, h2 * 0.55], { anchor: "left", dx: -0.16, size: 9, color: "#8c3824" });
label("$F_3$", [x3, h3 * 0.56], { anchor: "right", dx: 0.16, size: 9, color: "#8c3824" });
```)
