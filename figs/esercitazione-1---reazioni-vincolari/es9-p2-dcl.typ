// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const W_HALF = 2.25;
const H = 2.75;
const GAP_BARS = 1.2;

const xCL = -GAP_BARS / 2;
const xCR = GAP_BARS / 2;
const xA = xCL - W_HALF;
const xB = xCR + W_HALF;

const A = [xA, 0];
const CL = [xCL, H];
const CR = [xCR, H];
const B = [xB, 0];

const gapArr = 0.06;
const lenO = 0.78;
const lenV = 0.72;

const yDimBase = -0.84;
const dimOffH = -0.32;
const xDimV = xB + 0.92;
const dimOffV = 0.45;

const COL_BAR = "#000000";
const COL_REACT = "#1f4e8c";
const COL_DIM = "#333333";

const ST_BAR = { stroke: COL_BAR, width: 1.2, cap: "round" };
const ST_REACT = { stroke: COL_REACT, width: 1.0, headSize: 0.16 };
const ST_DIM = {
  stroke: COL_DIM,
  width: 0.5,
  extension: 0.12,
  gap: 0.05,
  headSize: 0.11,
  labelOpts: { size: 8.5, color: COL_DIM }
};

line(A, CL, ST_BAR);
line(B, CR, ST_BAR);

arrow([xA - gapArr - lenO, 0], [xA - gapArr, 0], ST_REACT);
arrow([xA, -gapArr - lenV], [xA, -gapArr], ST_REACT);
arrow([xCL - gapArr, H], [xCL - gapArr - lenO, H], ST_REACT);
arrow([xCL, H + gapArr + lenV], [xCL, H + gapArr], ST_REACT);

arrow([xB + gapArr + lenO, 0], [xB + gapArr, 0], ST_REACT);
arrow([xB, -gapArr - lenV], [xB, -gapArr], ST_REACT);
arrow([xCR + gapArr, H], [xCR + gapArr + lenO, H], ST_REACT);
arrow([xCR, H + gapArr + lenV], [xCR, H + gapArr], ST_REACT);

dimension([xA, yDimBase], [xCL, yDimBase], "$l / 2$", { ...ST_DIM, offset: dimOffH });
dimension([xCR, yDimBase], [xB, yDimBase], "$l / 2$", { ...ST_DIM, offset: dimOffH });
dimension([xDimV, H], [xDimV, 0], "$l$", { ...ST_DIM, offset: dimOffV });

label("$A$", A, { anchor: "above-left", dx: -0.10, dy: 0.10, size: 8.5 });
label("$B$", B, { anchor: "above-right", dx: 0.10, dy: 0.10, size: 8.5 });
label("$C$", CL, { anchor: "below-right", dx: 0.10, dy: -0.06, size: 8.5 });
label("$C$", CR, { anchor: "below-left", dx: -0.10, dy: -0.06, size: 8.5 });

label("$O_A$", [xA - gapArr - lenO * 0.5, 0], {
  anchor: "below",
  dy: -0.10,
  size: 8.5,
  color: COL_REACT
});
label("$V_A$", [xA, -gapArr - lenV * 0.5], {
  anchor: "right",
  dx: 0.10,
  size: 8.5,
  color: COL_REACT
});
label("$O_C$", [xCL - gapArr - lenO * 0.5, H], {
  anchor: "above",
  dy: 0.10,
  size: 8.5,
  color: COL_REACT
});
label("$V_C$", [xCL, H + gapArr + lenV * 0.5], {
  anchor: "right",
  dx: 0.10,
  size: 8.5,
  color: COL_REACT
});

label("$O_B$", [xB + gapArr + lenO * 0.5, 0], {
  anchor: "below",
  dy: -0.10,
  size: 8.5,
  color: COL_REACT
});
label("$V_B$", [xB, -gapArr - lenV * 0.5], {
  anchor: "left",
  dx: -0.10,
  size: 8.5,
  color: COL_REACT
});
label("$O_C$", [xCR + gapArr + lenO * 0.5, H], {
  anchor: "above",
  dy: 0.10,
  size: 8.5,
  color: COL_REACT
});
label("$V_C$", [xCR, H + gapArr + lenV * 0.5], {
  anchor: "left",
  dx: -0.10,
  size: 8.5,
  color: COL_REACT
});
```)
