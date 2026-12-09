// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_I = "#1f4e8c";
const COL_V = "#8c3824";
const COL_AUX = "#666666";

const ST_WIRE = { stroke: COL_MAIN, width: 1.0 };
const ST_COMP = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_I = { stroke: COL_I, width: 0.9, headSize: 0.14, headAngle: 25 };
const ST_V = { stroke: COL_V, width: 0.9, headSize: 0.14, headAngle: 25 };
const ST_MESH = { stroke: COL_AUX, width: 0.5, dash: "dashed" };
const ST_MESH_ARR = { stroke: COL_AUX, width: 0.5, headSize: 0.14, headAngle: 25 };

const xL = 0.0;
const xM = 3.2;
const xR = 6.4;
const yBot = 0.0;
const yTop = 3.6;

const rw = 0.32;
const rh = 0.84;
const yR = 2.75;

const rGen = 0.38;
const yE = 0.88;

const yI12 = 1.80;
const yI3 = 1.75;

// --- Helper geometrici ---
function drawResistor(x, y) {
  rect(x - rw / 2, y - rh / 2, rw, rh, ST_COMP);
}

function drawVoltageSource(x, y) {
  circle(x, y, rGen, ST_COMP);
  line(x, y - rGen, x, y + rGen, ST_WIRE);
}

function drawVoltageArc(xChord, y1, y2, bulge, side) {
  const ym = (y1 + y2) / 2;
  const h = (y2 - y1) / 2;
  const r = (h * h + bulge * bulge) / (2 * bulge);
  const a = deg(Math.asin(h / r));
  if (side === "left") {
    const cx = xChord + (r - bulge);
    arcArrow(cx, ym, r, 180 + a, 180 - a, ST_V);
    return { xMid: xChord - bulge, yMid: ym, cx, r };
  }
  const cx = xChord - (r - bulge);
  arcArrow(cx, ym, r, -a, a, ST_V);
  return { xMid: xChord + bulge, yMid: ym, cx, r };
}

function drawMeshLoop(x0, y0, w, h, cr, text) {
  path(ST_MESH)
    .moveTo(x0 + cr, y0)
    .lineTo(x0 + w - cr, y0)
    .arc(x0 + w - cr, y0 + cr, cr, -90, 0)
    .lineTo(x0 + w, y0 + h - cr)
    .arc(x0 + w - cr, y0 + h - cr, cr, 0, 90)
    .lineTo(x0 + cr, y0 + h)
    .arc(x0 + cr, y0 + h - cr, cr, 90, 180)
    .lineTo(x0, y0 + cr)
    .arc(x0 + cr, y0 + cr, cr, 180, 270)
    .close();
  const xm = x0 + w / 2;
  arrow([xm + 0.14, y0], [xm - 0.14, y0], ST_MESH_ARR);
  label(text, [xm, y0 + h / 2], { anchor: "center", size: 8.5, color: "#444444" });
}

// --- Maglie tratteggiate ---
drawMeshLoop(0.65, 0.35, 1.60, 1.80, 0.35, "Maglia 1");
drawMeshLoop(3.85, 0.35, 1.60, 1.80, 0.35, "Maglia 2");

// --- Conduttori e nodi ---
line(xL, yTop, xR, yTop, ST_WIRE);
line(xL, yBot, xR, yBot, ST_WIRE);
line(xL, yBot, xL, yTop, ST_WIRE);
line(xM, yBot, xM, yTop, ST_WIRE);
line(xR, yBot, xR, yTop, ST_WIRE);

circle(xM, yTop, 0.06, { fill: COL_MAIN, stroke: null });
circle(xM, yBot, 0.06, { fill: COL_MAIN, stroke: null });

// --- Componenti ---
drawResistor(xL, yR);
drawResistor(xM, yR);
drawResistor(xR, yR);

drawVoltageSource(xL, yE);
drawVoltageSource(xR, yE);

// --- Correnti di lato ---
arrow([xL, yI12 - 0.18], [xL, yI12 + 0.18], ST_I);
arrow([xM, yI3 + 0.18], [xM, yI3 - 0.18], ST_I);
arrow([xR, yI12 - 0.18], [xR, yI12 + 0.18], ST_I);

// --- Tensioni di lato ---
const v1 = drawVoltageArc(xL - 0.92, yBot + 0.12, yTop - 0.12, 0.20, "left");
const v3 = drawVoltageArc(xM - 0.52, yBot + 0.12, yTop - 0.12, 0.20, "left");
const v2 = drawVoltageArc(xR + 0.92, yBot + 0.12, yTop - 0.12, 0.20, "right");

// --- Etichette ---
label("$A$", [xM, yTop], { anchor: "above", dy: 0.15, size: 9 });
label("$B$", [xM, yBot], { anchor: "below", dy: -0.15, size: 9 });

label("$R_1$", [xL + rw / 2, yR], { anchor: "right", dx: 0.15, size: 9 });
label("$R_3$", [xM + rw / 2, yR], { anchor: "right", dx: 0.15, size: 9 });
label("$R_2$", [xR + rw / 2, yR], { anchor: "right", dx: 0.15, size: 9 });

label("$+$", [xL - 0.20, yE + rGen + 0.16], { anchor: "center", size: 9 });
label("$+$", [xR - 0.20, yE + rGen + 0.16], { anchor: "center", size: 9 });

label("$E_1$", [xL - rGen, yE], { anchor: "left", dx: -0.15, size: 9 });
label("$E_2$", [xR + rGen, yE], { anchor: "right", dx: 0.15, size: 9 });

label("$I_1$", [xL, yI12], { anchor: "right", dx: 0.18, size: 9, color: COL_I });
label("$I_3$", [xM, yI3], { anchor: "left", dx: -0.18, size: 9, color: COL_I });
label("$I_2$", [xR, yI12], { anchor: "right", dx: 0.18, size: 9, color: COL_I });

label("$V_1$", [v1.xMid, v1.yMid], { anchor: "left", dx: -0.15, size: 9, color: COL_V });
label("$V_2$", [v2.xMid, v2.yMid], { anchor: "right", dx: 0.15, size: 9, color: COL_V });

const angV3 = 180 - deg(Math.asin((2.90 - v3.yMid) / v3.r));
const pV3 = polar(v3.r, angV3, [v3.cx, v3.yMid]);
label("$V_3$", pV3, { anchor: "left", dx: -0.15, size: 9, color: COL_V });
```)
