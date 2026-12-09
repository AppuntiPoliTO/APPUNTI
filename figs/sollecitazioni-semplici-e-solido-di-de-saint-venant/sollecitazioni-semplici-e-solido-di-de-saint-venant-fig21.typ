// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const t = 0.44;
const hHalf = 2.30;
const yOut = hHalf + t / 2;
const yIn = hHalf - t / 2;

const xWebOut = -0.95;
const xWebIn = xWebOut + t;
const xWebMid = xWebOut + t / 2;
const xFlangeEnd = 4.10;

const xG = 0.78;
const xCTT = -3.94;

const xAxisLeft = -4.82;
const xAxisRight = 3.92;
const yAxisBot = -3.48;
const yAxisTop = 3.16;

const xH = 4.44;
const xDashEnd = 4.64;
const yDG = -1.40;
const yD = -3.18;

// --- Colori e stili ---
const C_BLUE = "#1f4e8c";
const C_RED = "#8c3824";
const C_PURPLE = "#2e6b3e";

const ST_PROFILE = { stroke: "black", width: 2.1, fill: "white", join: "miter" };
const ST_AXIS = { stroke: "black", width: 0.9, headSize: 0.15, headAngle: 24 };
const ST_DASH = { stroke: "black", width: 0.85, dash: [5.0, 3.0] };
const ST_DIM = { stroke: "black", width: 0.75, head: "both", headSize: 0.135, headAngle: 24 };

// --- Helper: freccia a blocco ---
function blockArrow(p1, p2, opts) {
  const shaftW = opts.shaftW ?? 0.125;
  const headW = opts.headW ?? 0.35;
  const headL = opts.headL ?? 0.35;
  const d = vsub(p2, p1);
  const L = vlen(d);
  const u = vmul(d, 1 / L);
  const n = [-u[1], u[0]];
  const neck = vadd(p1, vmul(u, L - headL));
  const sw = shaftW / 2;
  const hw = headW / 2;
  return polygon([
    vadd(p1, vmul(n, sw)),
    vadd(neck, vmul(n, sw)),
    vadd(neck, vmul(n, hw)),
    p2,
    vadd(neck, vmul(n, -hw)),
    vadd(neck, vmul(n, -sw)),
    vadd(p1, vmul(n, -sw)),
  ], { fill: opts.fill, stroke: null });
}

// --- Profilo a C ---
polygon([
  [xWebOut, yOut],
  [xFlangeEnd, yOut],
  [xFlangeEnd, yIn],
  [xWebIn, yIn],
  [xWebIn, -yIn],
  [xFlangeEnd, -yIn],
  [xFlangeEnd, -yOut],
  [xWebOut, -yOut],
], ST_PROFILE);

// --- Assi baricentrici y e z ---
arrow([xG, yAxisBot], [xG, yAxisTop], ST_AXIS);
arrow([xAxisRight, 0], [xAxisLeft, 0], ST_AXIS);

// --- Linee medie tratteggiate delle ali ---
line([2.96, hHalf], [xDashEnd, hHalf], ST_DASH);
line([3.06, -hHalf], [xDashEnd, -hHalf], ST_DASH);

// --- Vettori forza di taglio ---
blockArrow([xCTT, -0.04], [xCTT, -3.00], { fill: C_BLUE });
blockArrow([xWebMid, 1.48], [xWebMid, -1.52], { fill: C_RED });
blockArrow([2.98, hHalf], [-0.02, hHalf], { fill: C_PURPLE });
blockArrow([0.08, -hHalf], [3.08, -hHalf], { fill: C_PURPLE });

// --- Centro di taglio (CTT) e punto critico P (bordo interno anima su z) ---
circle(xCTT, 0, 0.085, { fill: "black", stroke: null });
circle(xWebIn, 0, 0.08, { fill: C_PURPLE, stroke: null });

// --- Quote (h, b, s, d_G, d) e coordinata xi ---
arrow([xH, -hHalf], [xH, hHalf], ST_DIM);
arrow([xWebMid + 0.06, yDG], [xG, yDG], ST_DIM);
arrow([xCTT, yD], [xG, yD], ST_DIM);

// Quota b (ala dal bordo interno dell'anima al bordo libero)
const yBdim = yOut + 1.05;
line([xWebIn, yOut], [xWebIn, yBdim + 0.12], { stroke: "black", width: 0.55 });
line([xFlangeEnd, yOut], [xFlangeEnd, yBdim + 0.12], { stroke: "black", width: 0.55 });
arrow([xWebIn, yBdim], [xFlangeEnd, yBdim], ST_DIM);

// Coordinata xi sull'ala superiore dal bordo libero destro
arrow([xFlangeEnd, yOut + 0.30], [xFlangeEnd - 1.15, yOut + 0.30], { stroke: C_BLUE, width: 0.85, headSize: 0.12, headAngle: 22 });

// Quota spessore s sull'anima inferiore
arrow([xWebOut - 0.36, -1.82], [xWebOut, -1.82], { stroke: "black", width: 0.7, headSize: 0.105, headAngle: 22 });
arrow([xWebIn + 0.36, -1.82], [xWebIn, -1.82], { stroke: "black", width: 0.7, headSize: 0.105, headAngle: 22 });

// --- Etichette ---
label("$y$", [xG, yAxisTop - 0.08], { anchor: "left", dx: -0.16, size: 11.5 });
label("$z$", [xAxisLeft + 0.34, 0], { anchor: "below", dy: -0.14, size: 11.5 });
label("G", [xG, 0], { anchor: "above-right", dx: 0.14, dy: 0.10, size: 11 });
label("CTT", [xCTT, 0], { anchor: "above", dx: 0.08, dy: 0.18, size: 11 });
label("$P$", [xWebIn + 0.24, -0.32], { anchor: "center", size: 10.5, color: C_PURPLE });

label("$T_y$", [xCTT, -1.55], { anchor: "left", dx: -0.22, size: 12.5, color: C_BLUE });
label("$T_y$", [xWebOut, -0.55], { anchor: "left", dx: -0.16, size: 12.5, color: C_RED });
label("$T_z$", [1.75, yOut], { anchor: "above", dy: 0.12, size: 12.5, color: C_PURPLE });
label("$T_z$", [1.75, -yOut], { anchor: "below", dy: -0.12, size: 12.5, color: C_PURPLE });

label("$h$", [xH, 0], { anchor: "right", dx: 0.14, size: 11.5 });
label("$b$", [(xWebIn + xFlangeEnd) / 2, yBdim + 0.24], { anchor: "center", size: 11 });
label("$xi$", [xFlangeEnd - 0.58, yOut + 0.54], { anchor: "center", size: 10.5, color: C_BLUE });
label("$s$", [xWebIn + 0.52, -1.82], { anchor: "center", size: 10.5 });
label('$d_"G"$', [(xWebMid + xG) / 2, yDG], { anchor: "above", dy: 0.12, size: 11 });
label("$d$", [-1.90, yD], { anchor: "above", dy: 0.12, size: 12.5 });
```)
