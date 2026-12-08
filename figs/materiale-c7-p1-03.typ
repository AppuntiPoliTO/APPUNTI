// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.3cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";
const COL_AUX = "#666666";

const ST_BEAM = { stroke: COL_MAIN, width: 1.2 };
const ST_SUPP = { stroke: COL_MAIN, width: 0.9 };
const ST_AXIS = { stroke: COL_MAIN, width: 0.55, headSize: 0.14, headAngle: 22 };
const ST_LOAD_LINE = { stroke: COL_LOAD, width: 0.65 };
const ST_LOAD_ARR = { stroke: COL_LOAD, width: 0.75, headSize: 0.14, headAngle: 22 };
const ST_ARROW = { stroke: COL_MAIN, width: 0.9, headSize: 0.14, headAngle: 22 };
const ST_DIM = { stroke: COL_MAIN, width: 0.5, headSize: 0.14, headAngle: 22 };
const ST_EXT = { stroke: COL_MAIN, width: 0.5 };
const ST_DEF = { stroke: COL_AUX, width: 1.0, dash: [4.5, 2.2] };

const L = 3.4;
const x0L = 0;
const x0R = 4.95;
const xAxisExt = 0.65;
const yAxisEnd = 1.75;
const yDim = -1.25;
const qH = 0.56;
const vMax = 0.42;

const rPin = 0.055;
const triH = 0.30;
const triHalfW = 0.17;
const rWheel = 0.055;
const gHalfW = 0.36;
const yGroundA = -(2 * rPin + triH);
const yGroundB = yGroundA - 2 * rWheel;

// --- Helper per vincoli e schema base ---
function drawGround(cx, yG) {
  line(cx - gHalfW, yG, cx + gHalfW, yG, ST_SUPP);
  const h = 0.16 * Math.SQRT1_2;
  for (let hx = cx - gHalfW + 0.12; hx <= cx + gHalfW + 0.01; hx += 0.20) {
    line(hx, yG, hx - h, yG - h, ST_EXT);
  }
}

function drawHinge(cx) {
  polygon([[cx, -2 * rPin], [cx - triHalfW, yGroundA], [cx + triHalfW, yGroundA]], {
    ...ST_SUPP,
    fill: "white"
  });
  drawGround(cx, yGroundA);
  circle(cx, -rPin, rPin, { ...ST_SUPP, fill: "white" });
}

function drawRoller(cx) {
  polygon([[cx, -2 * rPin], [cx - triHalfW, yGroundA], [cx + triHalfW, yGroundA]], {
    ...ST_SUPP,
    fill: "white"
  });
  circle(cx - 0.095, yGroundA - rWheel, rWheel, { ...ST_SUPP, fill: "white" });
  circle(cx + 0.095, yGroundA - rWheel, rWheel, { ...ST_SUPP, fill: "white" });
  drawGround(cx, yGroundB);
  circle(cx, -rPin, rPin, { ...ST_SUPP, fill: "white" });
}

function drawBaseBeam(x0) {
  const xB = x0 + L;
  // Assi x e y
  arrow([x0, 0], [x0, yAxisEnd], ST_AXIS);
  arrow([xB, 0], [xB + xAxisExt, 0], ST_AXIS);
  // Trave indeformata e vincoli
  line(x0, 0, xB, 0, ST_BEAM);
  drawHinge(x0);
  drawRoller(xB);
  // Linee di richiamo per quote
  line(x0, yGroundA - 0.14, x0, yDim - 0.14, ST_EXT);
  line(xB, yGroundB - 0.14, xB, yDim - 0.14, ST_EXT);
  // Etichette comuni
  label("$y$", [x0, yAxisEnd], { anchor: "right", dx: 0.15, dy: -0.04, size: 9 });
  label("$x$", [xB + xAxisExt, 0], { anchor: "below", dx: -0.08, dy: -0.15, size: 9 });
  label("$A$", [x0, 0], { anchor: "above-left", dx: -0.16, dy: 0.12, size: 9 });
  label("$B$", [xB, 0], { anchor: "above-right", dx: 0.15, dy: 0.12, size: 9 });
}

// --- Pannello sinistro: schema statico con carico distribuito q ---
drawBaseBeam(x0L);
const xBL = x0L + L;
line(x0L, qH, xBL, qH, ST_LOAD_LINE);
line(x0L, 0, x0L, qH, ST_LOAD_LINE);
line(xBL, 0, xBL, qH, ST_LOAD_LINE);
const nArrows = 11;
for (let i = 1; i <= nArrows; i++) {
  const xi = x0L + (i * L) / (nArrows + 1);
  arrow([xi, qH], [xi, 0.02], ST_LOAD_ARR);
}
label("$q$", [x0L + L / 2, qH], { anchor: "above", dy: 0.15, size: 9, color: COL_LOAD });

arrow([x0L, yDim], [xBL, yDim], { ...ST_DIM, head: "both" });
label("$L$", [x0L + L / 2, yDim], { anchor: "above", dy: 0.15, size: 9 });

// --- Pannello destro: deformata elastica simmetrica ---
drawBaseBeam(x0R);
const xBR = x0R + L;
const xMidR = x0R + L / 2;

plot(
  (x) => {
    const xi = (x - x0R) / L;
    return -vMax * 3.2 * (xi - 2 * xi * xi * xi + xi * xi * xi * xi);
  },
  x0R,
  xBR,
  { ...ST_DEF, samples: 120 }
);
arrow([xMidR, 0], [xMidR, -vMax], ST_ARROW);
label('$v_("max")$', [xMidR, -vMax], { anchor: "below-right", dx: 0.08, dy: -0.14, size: 9 });

arrow([x0R, yDim], [xMidR, yDim], { ...ST_DIM, head: "both" });
arrow([xMidR, yDim], [xBR, yDim], { ...ST_DIM, head: "both" });
label("$L \\/ 2$", [x0R + L / 4, yDim], { anchor: "above", dy: 0.15, size: 9 });
label("$L \\/ 2$", [x0R + (3 * L) / 4, yDim], { anchor: "above", dy: 0.15, size: 9 });
```)
