// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const O = [-0.504, -0.514];
const b2 = 0.885;
const h2 = 1.27;

const thetaDeg = 19.5;          // inclinazione asse di sollecitazione da +y (e perpendicolare da +x)
const alphaDeg = 12.8;          // inclinazione asse neutro da +x

const rTheta = 0.62;
const rBeta = 0.98;

// --- Palette e stili ---
const COL_BLUE = "#0000c8";
const COL_RED = "#eb0808";
const COL_MUTED = "#424f62";

const ST_SECTION = { width: 2.2, stroke: "black", fill: "white" };
const ST_AXIS = { width: 0.75, stroke: "black" };
const ST_DASH = { width: 0.85, stroke: "black", dash: [4.5, 3.0] };
const ST_BLUE = { width: 1.5, stroke: COL_BLUE };
const ST_RED = { width: 1.5, stroke: COL_RED };
const ST_ARC_BLUE = { width: 1.25, stroke: COL_BLUE };
const ST_ARC_RED = { width: 1.35, stroke: COL_RED };
const ST_FORCE = { width: 2.2, stroke: "black", headSize: 0.28, headAngle: 22 };

// --- Sezione rettangolare ---
rect(O[0] - b2, O[1] - h2, 2 * b2, 2 * h2, ST_SECTION);

// --- Assi principali y e z ---
arrow([O[0], -2.14], [O[0], 1.62], { ...ST_AXIS, headSize: 0.14, headAngle: 24 });
arrow([0.48, O[1]], [-2.38, O[1]], { ...ST_AXIS, headSize: 0.14, headAngle: 24 });

// --- Retta perpendicolare all'asse di sollecitazione ---
const perpLeft = vadd(O, polar(3.13, 180 + thetaDeg));
const perpRight = vadd(O, polar(3.38, thetaDeg));
line(perpLeft, perpRight, ST_DASH);

// --- Asse neutro (rosso) ---
const neuLeft = vadd(O, polar(2.32, 180 + alphaDeg));
const neuRight = vadd(O, polar(2.32, alphaDeg));
line(neuLeft, neuRight, ST_RED);

// --- Asse di sollecitazione (blu) e forza P (nera) ---
const sollTop = vadd(O, polar(2.80, 90 + thetaDeg));
const forceEnd = vadd(O, polar(2.13, -90 + thetaDeg));
line(O, sollTop, ST_BLUE);
arrow(O, forceEnd, ST_FORCE);

// --- Archi degli angoli theta e beta ---
arc(O[0], O[1], rTheta, thetaDeg, 90, ST_ARC_BLUE);
arc(O[0], O[1], rTheta, -90 + thetaDeg, 0, ST_ARC_BLUE);
arc(O[0], O[1], rBeta, alphaDeg, 90, ST_ARC_RED);

// --- Etichette ---
label("asse di sollecitazione", [-0.41, 2.34], { anchor: "center", size: 11, color: COL_BLUE });
label("$y$", [O[0] + 0.28, 1.44], { anchor: "center", size: 11, color: "black" });
label("$z$", [-2.22, O[1] + 0.25], { anchor: "center", size: 11, color: "black" });

label("$theta$", polar(0.38, (90 + thetaDeg) / 2, O), { anchor: "center", size: 11, color: COL_BLUE });
label("$theta$", polar(0.82, -40, O), { anchor: "center", size: 11, color: COL_BLUE });
label("$beta$", [0.65, 0.32], { anchor: "center", size: 11, color: COL_RED });

label("$P$", [0.44, -2.18], { anchor: "center", size: 11, color: "black" });
label("asse neutro", [neuLeft[0] - 0.13, neuLeft[1]], { anchor: "left", size: 10.5, color: COL_RED });

label("$perp$ all’asse di", [3.92, 0.54], { anchor: "center", size: 10.5, color: "black" });
label("sollecitazione", [3.92, 0.02], { anchor: "center", size: 10.5, color: "black" });

label("(cvd)", [3.42, -2.20], { anchor: "center", size: 11.5, color: COL_MUTED });
```)
