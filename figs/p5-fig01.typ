// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri geometrici ---
const O = [0.0, 0.0];
const b2 = 0.85;
const h2 = 1.28;

// Angoli come nell'originale: theta ≈ 70° e beta ≈ 78° (beta > theta)
const thetaDeg = 70.0;          // inclinazione asse di sollecitazione da +z (e perpendicolare da +y)
const betaDeg = 78.0;           // inclinazione asse neutro da +y (più vicino all'asse z)

const rTheta = 0.54;
const rBeta = 0.96;

// --- Palette e stili ---
const COL_BLUE = "#1446a0";
const COL_RED = "#c62828";

const ST_SECTION = { width: 2.0, stroke: "black", fill: "white" };
const ST_AXIS = { width: 0.75, stroke: "black" };
const ST_DASH = { width: 0.85, stroke: "black", dash: [4.5, 3.0] };
const ST_BLUE = { width: 1.35, stroke: COL_BLUE };
const ST_RED = { width: 1.35, stroke: COL_RED };
const ST_ARC_BLUE = { width: 1.15, stroke: COL_BLUE };
const ST_ARC_RED = { width: 1.20, stroke: COL_RED };
const ST_FORCE = { width: 1.55, stroke: "black", headSize: 0.22, headAngle: 20 };

// --- Sezione rettangolare ---
rect(O[0] - b2, O[1] - h2, 2 * b2, 2 * h2, ST_SECTION);

// --- Assi principali y (verso l'alto) e z (verso sinistra) ---
arrow([O[0], -1.70], [O[0], 2.15], { ...ST_AXIS, headSize: 0.14, headAngle: 24 });
arrow([1.05, O[1]], [-1.85, O[1]], { ...ST_AXIS, headSize: 0.14, headAngle: 24 });

// --- Retta perpendicolare all'asse di sollecitazione (90 - theta = 20°) ---
const perpAng = 90 - thetaDeg;
const perpLeft = vadd(O, polar(2.90, 180 + perpAng));
const perpRight = vadd(O, polar(3.00, perpAng));
line(perpLeft, perpRight, ST_DASH);

// --- Asse neutro rosso (90 - beta = 12°, sotto la perpendicolare a destra) ---
const neuAng = 90 - betaDeg;
const neuLeft = vadd(O, polar(2.25, 180 + neuAng));
const neuRight = vadd(O, polar(2.10, neuAng));
line(neuLeft, neuRight, ST_RED);

// --- Asse di sollecitazione blu (180 - theta = 110°) e forza P nera (-theta = -70°) ---
const sollTop = vadd(O, polar(2.65, 180 - thetaDeg));
const forceEnd = vadd(O, polar(2.15, -thetaDeg));
line(O, sollTop, ST_BLUE);
arrow(O, forceEnd, ST_FORCE);

// --- Archi degli angoli theta e beta ---
arc(O[0], O[1], rTheta, perpAng, 90, ST_ARC_BLUE);
arc(O[0], O[1], rTheta, -thetaDeg, 0, ST_ARC_BLUE);
arc(O[0], O[1], rBeta, neuAng, 90, ST_ARC_RED);

// --- Etichette ---
label("asse di sollecitazione", [0.05, 2.72], { anchor: "center", size: 10.5, color: COL_BLUE });
label("$y$", [O[0] + 0.24, 1.98], { anchor: "center", size: 11, color: "black" });
label("$z$", [-1.55, O[1] + 0.24], { anchor: "center", size: 11, color: "black" });

label("$theta$", vadd(O, polar(0.32, 50)), { anchor: "center", size: 10.5, color: COL_BLUE });
label("$theta$", vadd(O, polar(0.75, -42)), { anchor: "center", size: 10.5, color: COL_BLUE });
label("$beta$", [1.14, 0.86], { anchor: "center", size: 10.5, color: COL_RED });

label("$P$", [forceEnd[0] + 0.24, forceEnd[1] + 0.22], { anchor: "center", size: 11, color: "black" });
label("asse neutro", [neuLeft[0] - 0.90, neuLeft[1]], { anchor: "center", size: 10.5, color: COL_RED });

label("$perp$ all’asse di", [3.85, 1.05], { anchor: "center", size: 10, color: "black" });
label("sollecitazione", [3.85, 0.62], { anchor: "center", size: 10, color: "black" });
```)
