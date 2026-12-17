// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const C_MAIN = "#000000";
const C_CURVE = "#1f4e8c";
const C_POINT = "#8c3824";
const C_DASH = "#666666";

const ST_AXIS = { stroke: C_MAIN, width: 0.55, headSize: 0.14, headAngle: 25 };
const ST_CURVE = { stroke: C_CURVE, width: 1.0 };
const ST_LINE = { stroke: C_MAIN, width: 0.9 };
const ST_DASH = { stroke: C_DASH, width: 0.5, dash: "dashed" };
const ST_CALL = { stroke: C_MAIN, width: 0.65, headSize: 0.14, headAngle: 25 };

const xMax = 5.6;
const yMax = 4.6;
const xCurveEnd = 4.65;

// Caratteristica di magnetizzazione saturante
const A = 3.95;
const k = 0.62;
const phi = (x) => A * Math.tanh(k * x);

// Punto nominale sul ginocchio e retta di linearizzazione
const xN = 2.2;
const yN = phi(xN);
const mN = yN / xN;
const xLineEnd = 2.85;
const yLineEnd = mN * xLineEnd;

// --- Assi ---
arrow(-0.35, 0, xMax, 0, ST_AXIS);
arrow(0, -0.35, 0, yMax, ST_AXIS);

// --- Proiezioni tratteggiate ---
line(0, yN, xN, yN, ST_DASH);
line(xN, 0, xN, yN, ST_DASH);

// --- Curva di eccitazione e retta di linearizzazione ---
plot(phi, 0, xCurveEnd, { ...ST_CURVE, samples: 160, yMinClip: 0, yMaxClip: yMax });
line(0, 0, xLineEnd, yLineEnd, ST_LINE);

// --- Punto nominale e richiamo ---
const pN = [xN, yN];
const pCallStart = [xN + 0.95, yN - 0.72];
const dirCall = vnorm(vsub(pN, pCallStart));
const pCallEnd = vsub(pN, vmul(dirCall, 0.16));

circle(pN, 0.065, { fill: C_POINT, stroke: "white", width: 0.6 });
arrow(pCallStart, pCallEnd, ST_CALL);

// --- Etichette ---
label("$Phi_u$", [0, yMax], { anchor: "left", dx: -0.16, dy: -0.06, size: 9, color: C_MAIN });
label("$Phi_(u N)$", [0, yN], { anchor: "left", dx: -0.16, size: 9, color: C_MAIN });
label("$0$", [0, 0], { anchor: "below-left", dx: -0.14, dy: -0.14, size: 9, color: C_MAIN });
label("$I_(e N)$", [xN, 0], { anchor: "below", dy: -0.16, size: 9, color: C_MAIN });
label("$I_e$", [xMax, 0], { anchor: "below", dy: -0.16, size: 9, color: C_MAIN });
label("$Phi_u = M_n I_e$", [xLineEnd, yLineEnd], { anchor: "right", dx: 0.16, size: 9, color: C_MAIN });
label("Punto nominale", pCallStart, { anchor: "below-right", dx: 0.06, dy: -0.08, size: 9, color: C_MAIN });
```)
