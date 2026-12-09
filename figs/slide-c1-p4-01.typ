// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBot = 0.0;
const yTop = 4.2;
const xA = 1.6;
const x1 = 4.4;
const x2 = 7.2;

const resW = 0.56;
const resH = 1.5;
const yResMid = 1.85;

const rNode = 0.065;
const rTerm = 0.075;

const COL_BLACK = "#000000";
const COL_CURR = "#1f4e8c";
const COL_VOLT = "#8c3824";

const ST_WIRE = { stroke: COL_BLACK, width: 1.0 };
const ST_COMP = { stroke: COL_BLACK, width: 1.0, fill: "white" };
const ST_NODE = { stroke: COL_BLACK, width: 1.0, fill: COL_BLACK };
const ST_TERM = { stroke: COL_BLACK, width: 1.0, fill: "white" };
const ST_CURR = { stroke: COL_CURR, width: 0.9, head: "end", headSize: 0.14, headAngle: 25 };
const ST_VOLT = { stroke: COL_VOLT, width: 0.9, head: "end", headSize: 0.14, headAngle: 25 };

// --- Helper freccia di tensione curva verso l'alto ---
function voltageArc(xEnds, yLow, yHigh, bulge) {
  const cy = (yLow + yHigh) / 2;
  const h = (yHigh - yLow) / 2;
  const R = (h * h + bulge * bulge) / (2 * bulge);
  const cx = (xEnds - bulge) + R;
  const halfAng = deg(Math.atan2(h, R - bulge));
  arcArrow(cx, cy, R, 180 + halfAng, 180 - halfAng, ST_VOLT);
  return [xEnds - bulge, cy];
}

// --- Conduttori ---
line(xA, yTop, x2, yTop, ST_WIRE);
line(xA, yBot, x2, yBot, ST_WIRE);
line(x1, yTop, x1, yBot, ST_WIRE);
line(x2, yTop, x2, yBot, ST_WIRE);

// --- Resistori ---
rect(x1 - resW / 2, yResMid - resH / 2, resW, resH, ST_COMP);
rect(x2 - resW / 2, yResMid - resH / 2, resW, resH, ST_COMP);

// --- Nodi e morsetti ---
circle(x1, yTop, rNode, ST_NODE);
circle(x1, yBot, rNode, ST_NODE);
circle(xA, yTop, rTerm, ST_TERM);
circle(xA, yBot, rTerm, ST_TERM);

// --- Correnti ---
arrow([xA - 1.05, yTop], [xA - 0.18, yTop], ST_CURR);
arrow([x1, yTop - 0.25], [x1, yTop - 0.95], ST_CURR);
arrow([x2, yTop - 0.25], [x2, yTop - 0.95], ST_CURR);

// --- Tensioni ---
const pVab = voltageArc(xA - 0.15, yBot + 0.25, yTop - 0.25, 0.32);
const pV1 = voltageArc(x1 - 0.58, yResMid - 1.15, yResMid + 1.15, 0.22);
const pV2 = voltageArc(x2 - 0.58, yResMid - 1.15, yResMid + 1.15, 0.22);

// --- Etichette ---
label("$A$", [xA, yTop], { anchor: "above", dy: 0.18, size: 9, color: COL_BLACK });
label("$B$", [xA, yBot], { anchor: "below", dy: -0.18, size: 9, color: COL_BLACK });

label("$R_1$", [x1 + resW / 2, yResMid], { anchor: "right", dx: 0.16, size: 9, color: COL_BLACK });
label("$R_2$", [x2 + resW / 2, yResMid], { anchor: "right", dx: 0.16, size: 9, color: COL_BLACK });

label("$i$", [xA - 0.65, yTop], { anchor: "above", dy: 0.16, size: 9, color: COL_CURR });
label("$i_1$", [x1, yTop - 0.60], { anchor: "right", dx: 0.18, size: 9, color: COL_CURR });
label("$i_2$", [x2, yTop - 0.60], { anchor: "right", dx: 0.18, size: 9, color: COL_CURR });

label("$v_(A B)$", pVab, { anchor: "left", dx: -0.16, size: 9, color: COL_VOLT });
label("$v_1$", pV1, { anchor: "left", dx: -0.16, size: 9, color: COL_VOLT });
label("$v_2$", pV2, { anchor: "left", dx: -0.16, size: 9, color: COL_VOLT });
```)
