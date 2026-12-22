// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const W = 3.2;
const H = 2.6;
const xA = -W / 2;
const xB = W / 2;
const A = [xA, 0];
const B = [xB, 0];
const C = [0, H];

const gapArrow = 0.06;
const lenF = 0.78;
const lenV = 0.72;
const lenO = 0.84;

const yDimBase = -0.84;
const dimOffsetH = -0.32;
const dimOffsetV = 0.95;

const COL_FORCE = "#8c3824";
const COL_REACT = "#1f4e8c";
const COL_AXIS = "#666666";
const COL_DIM = "#333333";

const ST_FRAME = { stroke: "black", width: 1.2, join: "round" };
const ST_AXIS = { stroke: COL_AXIS, width: 0.55, dash: "dashed" };
const ST_FORCE = { stroke: COL_FORCE, width: 1.0, headSize: 0.16 };
const ST_REACT = { stroke: COL_REACT, width: 1.0, headSize: 0.16 };
const ST_DIM = {
  stroke: COL_DIM,
  width: 0.5,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.11,
  labelOpts: { size: 8.5, color: COL_DIM }
};

line([0, yDimBase], C, ST_AXIS);
line([0.10, H], [xB + 0.05, H], { stroke: "#555555", width: 0.45, dash: "dashed" });

polygon([A, B, C], ST_FRAME);

arrow([0, H + gapArrow + lenF], [0, H + gapArrow], ST_FORCE);
arrow([xA - gapArrow - lenO, 0], [xA - gapArrow, 0], ST_REACT);
arrow([xA, -gapArrow - lenV], [xA, -gapArrow], ST_REACT);
arrow([xB, -gapArrow - lenV], [xB, -gapArrow], ST_REACT);

dimension([xA, yDimBase], [0, yDimBase], "$l / 2$", { ...ST_DIM, offset: dimOffsetH });
dimension([0, yDimBase], [xB, yDimBase], "$l / 2$", { ...ST_DIM, offset: dimOffsetH });
dimension(B, [xB, H], "$l$", { ...ST_DIM, offset: -dimOffsetV });

label("$A$", A, { anchor: "above-left", dx: -0.10, dy: 0.10, size: 8.5 });
label("$B$", B, { anchor: "above-right", dx: 0.10, dy: 0.10, size: 8.5 });
label("$C$", C, { anchor: "above-left", dx: -0.12, dy: 0.08, size: 8.5 });

label("$F$", [0, H + gapArrow + lenF * 0.52], {
  anchor: "right",
  dx: 0.10,
  size: 8.5,
  color: COL_FORCE
});
label("$O_A$", [xA - gapArrow - lenO, 0], {
  anchor: "left",
  dx: -0.09,
  size: 8.5,
  color: COL_REACT
});
label("$V_A$", [xA, -gapArrow - lenV * 0.5], {
  anchor: "left",
  dx: -0.10,
  size: 8.5,
  color: COL_REACT
});
label("$V_B$", [xB, -gapArrow - lenV * 0.5], {
  anchor: "right",
  dx: 0.10,
  size: 8.5,
  color: COL_REACT
});
```)
