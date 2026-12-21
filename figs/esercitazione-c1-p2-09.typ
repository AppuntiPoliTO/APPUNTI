// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const W = 3.9;
const H = 2.85;
const xA = -W / 2;
const xB = W / 2;
const A = [xA, 0];
const B = [xB, 0];
const C = [0, H];

const rHinge = 0.075;
const triH = 0.38;
const triHalf = 0.21;
const gndHalf = 0.46;
const hatchDepth = 0.14;
const yHatchBot = -triH - hatchDepth;

const gapF = 0.07;
const lenF = 0.75;

const COL_BLACK = "#000000";
const COL_FORCE = "#8c3824";

const ST_BAR = { stroke: COL_BLACK, width: 1.2, cap: "round" };
const ST_SUP = { stroke: COL_BLACK, width: 1.0, join: "round" };
const ST_HATCH = { stroke: COL_BLACK, width: 0.55 };
const ST_HINGE = { fill: "white", stroke: COL_BLACK, width: 1.0 };
const ST_FORCE = { stroke: COL_FORCE, width: 1.0, headSize: 0.16 };
const ST_DIM = {
  stroke: COL_BLACK,
  width: 0.55,
  extension: 0.12,
  gap: 0.06,
  headSize: 0.14,
  labelOpts: { size: 8.5, color: COL_BLACK }
};

function drawPinSupport(pt) {
  const [cx, cy] = pt;
  const yGnd = cy - triH;
  for (let x = cx - gndHalf + 0.06; x <= cx + gndHalf + 0.001; x += 0.10) {
    line([x, yGnd], [x - hatchDepth, yGnd - hatchDepth], ST_HATCH);
  }
  line([cx - gndHalf, yGnd], [cx + gndHalf, yGnd], ST_SUP);
  polygon([[cx, cy], [cx - triHalf, yGnd], [cx + triHalf, yGnd]], {
    ...ST_SUP,
    fill: "white"
  });
}

drawPinSupport(A);
drawPinSupport(B);

line(A, C, ST_BAR);
line(B, C, ST_BAR);

circle(A, rHinge, ST_HINGE);
circle(B, rHinge, ST_HINGE);
circle(C, rHinge, ST_HINGE);

arrow([0, H + rHinge + gapF + lenF], [0, H + rHinge + gapF], ST_FORCE);

dimension([xA, yHatchBot], [xB, yHatchBot], "$l$", { ...ST_DIM, offset: -0.60 });
dimension([xB + 0.42, H], [xB + 0.42, 0], "$l$", { ...ST_DIM, offset: 0.95 });

label("$A$", A, { anchor: "above-left", dx: -0.13, dy: 0.10, size: 8.5 });
label("$B$", B, { anchor: "above-right", dx: 0.13, dy: 0.10, size: 8.5 });
label("$C$", C, { anchor: "above-left", dx: -0.13, dy: 0.09, size: 8.5 });
label("$F$", [0, H + rHinge + gapF + lenF * 0.55], {
  anchor: "right",
  dx: 0.11,
  size: 8.5,
  color: COL_FORCE
});
```)
