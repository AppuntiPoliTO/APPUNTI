// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1.2cm, ```js
// --- Parametri geometrici (1 unità = 1 cm) ---
const xL = -2.20;
const xR = -0.02;
const xMid = (xL + xR) / 2;
const yBot = -2.54;
const yTop = 1.54;
const W = xR - xL;
const H = yTop - yBot;

const yCut = 0.74;
const yForce = 1.19;
const yShear = 0.60;

// Sistema di riferimento (x, y, z)
const cx = -1.11;
const cy = -0.50;
const rOrig = 0.27;
const rDot = 0.075;
const yAxisTop = 0.40;
const xAxisRight = -0.24;

// Quota dx
const yDim = 2.05;
const yDimExtBot = 1.72;
const yDimExtTop = 2.30;
const dimGap = 0.40;

// Integrali
const yInt = 1.90;

// --- Stili condivisi ---
const ST_BODY = { stroke: "black", width: 0.9, fill: "white" };
const ST_CUT = { stroke: "#8c3824", width: 2.3, dash: [6.0, 2.3], cap: "butt" };
const ST_AXIS = { stroke: "black", width: 0.55 };
const ST_DIM = { stroke: "black", width: 0.5 };
const ST_DIM_ARROW = { stroke: "black", width: 0.55, headSize: 0.28, headAngle: 16 };
const ST_FORCE = { stroke: "black", width: 1.5, headSize: 0.28, headAngle: 18 };
const ST_SHEAR = { stroke: "black", width: 1.4, headSize: 0.22, headAngle: 24 };

// --- Livello 1: Concio di trave ---
rect(xL, yBot, W, H, ST_BODY);

// --- Livello 2: Sezione di taglio (linea tratteggiata rossa) ---
line(xL, yCut, xR, yCut, ST_CUT);

// --- Livello 3: Terna di riferimento (x, y, z) ---
circle(cx, cy, rOrig, { stroke: "black", width: 0.55, fill: "white" });
line(cx, cy, cx, yAxisTop, ST_AXIS);
line(cx, cy, xAxisRight, cy, ST_AXIS);
circle(cx, cy, rDot, { stroke: null, fill: "black" });

// --- Livello 4: Vettori risultanti e sforzo tangenziale ---
arrow([xL - 0.10, yForce], [-4.48, yForce], ST_FORCE);
arrow([xR + 0.10, yForce], [2.18, yForce], ST_FORCE);
arrow([-0.42, yShear], [-1.66, yShear], ST_SHEAR);

// --- Livello 5: Quota dx ---
line(xL, yDimExtBot, xL, yDimExtTop, ST_DIM);
line(xR, yDimExtBot, xR, yDimExtTop, ST_DIM);
arrow([xMid - dimGap, yDim], [xL, yDim], ST_DIM_ARROW);
arrow([xMid + dimGap, yDim], [xR, yDim], ST_DIM_ARROW);

// --- Livello 6: Etichette ---
label("$d x$", [xMid, yDim], { anchor: "center", size: 11.5 });
label("$display(integral_(A^*) sigma_(x x) dif A)$", [xL - 0.32, yInt], { anchor: "left", size: 11 });
label("$display(integral_(A^*) (sigma_(x x) + (dif sigma_(x x))/(dif x) dif x) dif A)$", [xR + 0.42, yInt], { anchor: "right", size: 11 });
label("$t_(x y) d x$", [-0.55, 0.47], { anchor: "below", size: 10 });
label("$y$", [cx, 0.16], { anchor: "left", dx: -0.12, size: 10.5 });
label("$x$", [-0.42, cy], { anchor: "below", dy: -0.14, size: 10.5 });
label("$z$", [cx - rOrig, cy - rOrig], { anchor: "below-left", dx: -0.06, dy: -0.06, size: 10.5 });
```)
