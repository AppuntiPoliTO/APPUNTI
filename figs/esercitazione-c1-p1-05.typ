// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 2.3;
const h = 1.05;
const A = [0, 0];
const C = [l, 0];
const D = [l, h];
const B = [3 * l, h];
const B0 = [3 * l, 0];

const colLoad = "#8c3824";

const ST_BEAM = { stroke: "#000000", width: 1.2, join: "miter", cap: "butt" };
const ST_SUP = { stroke: "#000000", width: 0.80, fill: "white", join: "miter" };
const ST_WHEEL = { stroke: "#000000", width: 0.75, fill: "white" };
const ST_GROUND = { stroke: "#000000", width: 0.85 };
const ST_HATCH = { stroke: "#444444", width: 0.40 };
const ST_GUIDE = { stroke: "#444444", width: 0.45, dash: "dotted" };
const ST_FORCE = { stroke: colLoad, width: 1.0, headSize: 0.16 };
const ST_DIM = {
  extension: 0.12,
  gap: 0.06,
  headSize: 0.12,
  stroke: "#000000",
  width: 0.55,
  labelOpts: { size: 8.5, color: "#000000" }
};

// --- Helper suolo ---
function groundHatch(cx, y, halfW, depth) {
  const x0 = cx - halfW;
  const x1 = cx + halfW;
  rect(x0, y - depth, 2 * halfW, depth, { fill: "white", stroke: null });
  line(x0, y, x1, y, ST_GROUND);
  for (let hx = x0 + depth; hx <= x1 + 0.001; hx += 0.095) {
    line(hx, y, hx - depth, y - depth, ST_HATCH);
  }
}

// --- Linee di proiezione e quote ---
const pFStart = [l + 0.02, 0];
const pFEnd = [l + 1.47, 0];
line(pFEnd, B0, ST_GUIDE);
line(B, B0, ST_GUIDE);

dimension(A, C, "$l$", { ...ST_DIM, offset: -1.06 });
dimension(C, B0, "$2 l$", { ...ST_DIM, offset: -1.06 });
dimension(B0, B, "$h$", { ...ST_DIM, offset: -0.88 });

// --- Struttura a gradino ---
polyline([A, C, D, B], ST_BEAM);

// --- Vincoli a terra ---
const hRoller = 0.26;
const wRoller = 0.20;
const rWheel = 0.04;
const yGroundA = -hRoller - 2 * rWheel;
polygon([[0, 0], [-wRoller, -hRoller], [wRoller, -hRoller]], ST_SUP);
circle(-0.105, -hRoller - rWheel, rWheel, ST_WHEEL);
circle(0.105, -hRoller - rWheel, rWheel, ST_WHEEL);
groundHatch(0, yGroundA, 0.30, 0.12);
circle(A, 0.055, { fill: "#000000", stroke: null });

const hHinge = 0.34;
const wHinge = 0.22;
polygon([[3 * l, h], [3 * l - wHinge, h - hHinge], [3 * l + wHinge, h - hHinge]], ST_SUP);
groundHatch(3 * l, h - hHinge, 0.30, 0.12);
circle(B, 0.055, { fill: "#000000", stroke: null });

// --- Forza esterna ---
arrow(pFStart, pFEnd, ST_FORCE);

// --- Etichette ---
label("$A$", A, { anchor: "above", dy: 0.12, size: 8.5, color: "#000000" });
label("$B$", B, { anchor: "above", dy: 0.12, size: 8.5, color: "#000000" });
label("$F$", mid(pFStart, pFEnd), { anchor: "above", dy: 0.10, size: 8.5, color: colLoad });
```)
