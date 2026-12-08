// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 3.0;
const hTri = 0.34;
const wTri = 0.34;
const rRoll = 0.065;
const rPin = 0.055;
const hClamp = 0.42;

const xLoad0 = -1.15;
const xLoad1 = -0.10;
const xCol1 = 3.80;
const xCol2 = 5.75;

const rows = [
  { y: 4.65, left: "roller", right: "hinge", l0: "$l_0 = l$", pcr: '$P_("cr") = (pi^2 E I_z) / l^2$' },
  { y: 3.10, left: "free", right: "clamp", l0: "$l_0 = 2 l$", pcr: '$P_("cr") = (pi^2 E I_z) / (4 l^2)$' },
  { y: 1.55, left: "roller", right: "clamp", l0: "$l_0 = l / sqrt(2)$", pcr: '$P_("cr") = (2 pi^2 E I_z) / l^2$' },
  { y: 0.00, left: "slider", right: "clamp", l0: "$l_0 = l / 2$", pcr: '$P_("cr") = (4 pi^2 E I_z) / l^2$' },
];

const C_BLACK = "#000000";
const C_LOAD = "#8c3824";

const HEAD = { headSize: 0.13, headAngle: 22 };
const ST_BEAM = { stroke: C_BLACK, width: 1.15, cap: "round" };
const ST_BODY = { stroke: C_BLACK, width: 0.9, fill: "white", join: "round" };
const ST_WALL = { stroke: C_BLACK, width: 1.0 };
const ST_THIN = { stroke: C_BLACK, width: 0.5 };
const ST_LOAD = { stroke: C_LOAD, width: 0.9, ...HEAD };

// --- Helper geometrici ---
function groundHatch(x1, x2, y) {
  const step = 0.2;
  const d = 0.16 * Math.SQRT1_2;
  line(x1, y, x2, y, ST_WALL);
  for (let x = x1 + 0.12; x <= x2 + 1e-6; x += step) {
    line(x, y, x - d, y - d, ST_THIN);
  }
}

function clampRight(x, yc) {
  const step = 0.2;
  const d = 0.16 * Math.SQRT1_2;
  line(x, yc - hClamp, x, yc + hClamp, ST_WALL);
  for (let y = yc - hClamp + 0.04; y <= yc + hClamp - 0.04; y += step) {
    line(x, y, x + d, y + d, ST_THIN);
  }
}

function rollerSupport(x, y) {
  const yBase = y - hTri;
  const yGround = yBase - 2 * rRoll;
  groundHatch(x - 0.34, x + 0.34, yGround);
  polygon([
    [x, y],
    [x - wTri / 2, yBase],
    [x + wTri / 2, yBase],
  ], ST_BODY);
  circle(x - 0.085, yBase - rRoll, rRoll, ST_BODY);
  circle(x + 0.085, yBase - rRoll, rRoll, ST_BODY);
}

function hingeSupport(x, y) {
  const yBase = y - hTri;
  groundHatch(x - 0.34, x + 0.34, yBase);
  polygon([
    [x, y],
    [x - wTri / 2, yBase],
    [x + wTri / 2, yBase],
  ], ST_BODY);
}

function sliderSupport(x, y) {
  const hRod = 0.44;
  const dxRod = 0.10;
  const span = 0.32;
  const yGround = y - hRod;
  groundHatch(x - 0.08, x + span + dxRod + 0.22, yGround);
  line(x, y, x + dxRod, yGround, { stroke: C_BLACK, width: 0.85 });
  line(x + span, y, x + span + dxRod, yGround, { stroke: C_BLACK, width: 0.85 });
  circle(x + dxRod, yGround, 0.045, ST_BODY);
  circle(x + span + dxRod, yGround, 0.045, ST_BODY);
}

// --- Disegno dei quattro schemi ---
for (const r of rows) {
  const y = r.y;

  // Vincoli
  if (r.left === "roller") rollerSupport(0, y);
  if (r.left === "slider") sliderSupport(0, y);
  if (r.right === "hinge") hingeSupport(L, y);
  if (r.right === "clamp") clampRight(L, y);

  // Asta
  line(0, y, L, y, ST_BEAM);

  // Cerniere sui nodi
  if (r.left === "roller") circle(0, y, rPin, ST_BODY);
  if (r.left === "slider") {
    circle(0, y, 0.048, ST_BODY);
    circle(0.32, y, 0.048, ST_BODY);
  }
  if (r.right === "hinge") circle(L, y, rPin, ST_BODY);

  // Carico assiale P_cr
  arrow([xLoad0, y], [xLoad1, y], ST_LOAD);
  label('$P_("cr")$', [(xLoad0 + xLoad1) / 2, y], {
    anchor: "below",
    dy: -0.16,
    size: 9,
    color: C_LOAD,
  });

  // Formule l_0 e P_cr
  label(r.l0, [xCol1, y], { anchor: "right", size: 9, color: C_LOAD });
  label(r.pcr, [xCol2, y], { anchor: "right", size: 9, color: C_BLACK });
}

// --- Quota lunghezza l sotto il secondo schema ---
const yDim = rows[1].y - 0.56;
arrow([0, yDim], [L, yDim], { ...ST_THIN, head: "both", ...HEAD });
label("$l$", [L / 2, yDim], { anchor: "above", dy: 0.12, size: 9 });
```)
