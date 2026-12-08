// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const O = [-0.40, -0.35];
const b2 = 0.85;
const h2 = 1.30;

// Rettangolo verticale (h > b => Iz > Iy => beta < theta)
const thetaDeg = 55.0;          // inclinazione asse di sollecitazione da +z (e perpendicolare da +y)
const betaDeg = 35.0;           // inclinazione asse neutro da +y (beta < theta)

const rTheta = 0.78;
const rBeta = 0.50;

// --- Palette e stili ---
const COL_BLUE = "#0000c8";
const COL_RED = "#eb0808";

const ST_SECTION = { width: 2.0, stroke: "black", fill: "white" };
const ST_AXIS = { width: 0.75, stroke: "black" };
const ST_DASH = { width: 0.85, stroke: "black", dash: [4.5, 3.0] };
const ST_BLUE = { width: 1.45, stroke: COL_BLUE };
const ST_RED = { width: 1.45, stroke: COL_RED };
const ST_ARC_BLUE = { width: 1.15, stroke: COL_BLUE };
const ST_ARC_RED = { width: 1.25, stroke: COL_RED };
const ST_FORCE = { width: 2.1, stroke: "black", headSize: 0.26, headAngle: 22 };

// --- Sezione rettangolare ---
rect(O[0] - b2, O[1] - h2, 2 * b2, 2 * h2, ST_SECTION);

// --- Assi principali y (verso l'alto) e z (verso sinistra) ---
arrow([O[0], -2.10], [O[0], 1.75], { ...ST_AXIS, headSize: 0.14, headAngle: 24 });
arrow([0.90, O[1]], [-2.45, O[1]], { ...ST_AXIS, headSize: 0.14, headAngle: 24 });

// --- Retta perpendicolare all'asse di sollecitazione (90 - theta = 35°) ---
const perpAng = 90 - thetaDeg;
const perpLeft = vadd(O, polar(2.20, 180 + perpAng));
const perpRight = vadd(O, polar(2.85, perpAng));
line(perpLeft, perpRight, ST_DASH);

// --- Asse neutro rosso (90 - beta = 55°, quindi beta < theta: più vicino a +y) ---
const neuAng = 90 - betaDeg;
const neuLeft = vadd(O, polar(2.10, 180 + neuAng));
const neuRight = vadd(O, polar(2.45, neuAng));
line(neuLeft, neuRight, ST_RED);

// --- Asse di sollecitazione blu (180 - theta = 125°) e forza P (-theta = -55°) ---
const sollTop = vadd(O, polar(2.55, 180 - thetaDeg));
const forceEnd = vadd(O, polar(2.05, -thetaDeg));
line(O, sollTop, ST_BLUE);
arrow(O, forceEnd, ST_FORCE);

// --- Archi degli angoli theta e beta ---
arc(O[0], O[1], rTheta, perpAng, 90, ST_ARC_BLUE);
arc(O[0], O[1], rTheta * 0.90, -thetaDeg, 0, ST_ARC_BLUE);
arc(O[0], O[1], rBeta, neuAng, 90, ST_ARC_RED);

// --- Etichette ---
label("asse di sollecitazione", [sollTop[0] - 0.35, sollTop[1] + 0.24], { anchor: "center", size: 10.5, color: COL_BLUE });
label("$y$", [O[0] - 0.24, 1.62], { anchor: "center", size: 11, color: "black" });
label("$z$", [-2.32, O[1] + 0.24], { anchor: "center", size: 11, color: "black" });

label("$beta$", vadd(O, polar(rBeta + 0.24, (neuAng + 90) / 2)), { anchor: "center", size: 10.5, color: COL_RED });
label("$theta$", vadd(O, polar(rTheta + 0.26, (perpAng + neuAng) / 2)), { anchor: "center", size: 10.5, color: COL_BLUE });
label("$theta$", vadd(O, polar(rTheta * 0.90 + 0.38, -thetaDeg / 2)), { anchor: "center", size: 10.5, color: COL_BLUE });

label("$P$", [forceEnd[0] + 0.22, forceEnd[1] - 0.12], { anchor: "center", size: 11, color: "black" });
label("asse neutro", [neuRight[0] + 0.85, neuRight[1] + 0.10], { anchor: "center", size: 10.5, color: COL_RED });

label("$perp$ all’asse di", [2.95, 0.72], { anchor: "center", size: 10, color: "black" });
label("sollecitazione", [2.95, 0.26], { anchor: "center", size: 10, color: "black" });
```)
