// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.4cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";
const COL_AUX = "#666666";

const ST_BEAM = { stroke: COL_MAIN, width: 1.2 };
const ST_WALL = { stroke: COL_MAIN, width: 1.0 };
const ST_AXIS = { stroke: COL_MAIN, width: 0.55, headSize: 0.15, headAngle: 22 };
const ST_LOAD = { stroke: COL_LOAD, width: 1.05, headSize: 0.15, headAngle: 22 };
const ST_ARROW = { stroke: COL_MAIN, width: 0.9, headSize: 0.15, headAngle: 22 };
const ST_DIM = { stroke: COL_MAIN, width: 0.5, headSize: 0.15, headAngle: 22 };
const ST_EXT = { stroke: COL_MAIN, width: 0.5 };
const ST_DEF = { stroke: COL_AUX, width: 1.0, dash: [4.5, 2.2] };

const L = 3.2;
const x0L = 0;
const x0R = 4.95;
const xAxisExt = 0.85;
const yAxisEnd = 1.85;
const yWall = 0.58;
const yDim = -0.95;
const vA = 0.65;
const pLen = 1.20;

// --- Helper per incastro a destra e schema base ---
function drawFixedWall(xWall) {
  line(xWall, -yWall, xWall, yWall, ST_WALL);
  const h = 0.16 * Math.SQRT1_2;
  for (let hy = -0.55; hy <= 0.46; hy += 0.20) {
    line(xWall, hy, xWall + h, hy + h, ST_EXT);
  }
}

function drawBaseFrame(x0, extLeftTopY) {
  const xB = x0 + L;
  // Assi x e y
  arrow([x0, 0], [x0, yAxisEnd], ST_AXIS);
  arrow([xB, 0], [xB + xAxisExt, 0], ST_AXIS);
  // Trave indeformata e incastro in B
  line(x0, 0, xB, 0, ST_BEAM);
  drawFixedWall(xB);
  // Quota L
  line(x0, extLeftTopY, x0, yDim - 0.14, ST_EXT);
  line(xB, -yWall, xB, yDim - 0.14, ST_EXT);
  arrow([x0, yDim], [xB, yDim], { ...ST_DIM, head: "both" });
  // Etichette comuni
  label("$y$", [x0, yAxisEnd], { anchor: "right", dx: 0.16, dy: -0.04, size: 9 });
  label("$x$", [xB + xAxisExt, 0], { anchor: "below", dx: -0.10, dy: -0.16, size: 9 });
  label("$B$", [xB, 0], { anchor: "above-left", dx: -0.16, dy: 0.15, size: 9 });
  label("$L$", [x0 + L / 2, yDim], { anchor: "above", dy: 0.15, size: 9 });
}

// --- Pannello sinistro: schema statico ---
drawBaseFrame(x0L, 0);
arrow([x0L, pLen], [x0L, 0.02], ST_LOAD);
label("$P$", [x0L, pLen - 0.18], { anchor: "right", dx: 0.16, size: 9, color: COL_LOAD });
label("$A$", [x0L, 0], { anchor: "above-left", dx: -0.16, dy: 0.14, size: 9 });

// --- Pannello destro: deformata elastica ---
drawBaseFrame(x0R, -vA);
plot(
  (x) => {
    const xi = (x - x0R) / L;
    return -vA * (1 - 1.5 * xi + 0.5 * xi * xi * xi);
  },
  x0R,
  x0R + L,
  { ...ST_DEF, samples: 120 }
);
arrow([x0R, 0], [x0R, -vA], ST_ARROW);
label("$v_A$", [x0R, -vA * 0.50], { anchor: "left", dx: -0.16, size: 9 });
```)
