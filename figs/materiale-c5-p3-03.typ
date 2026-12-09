// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Sezione a L dell'esempio 2.8.1 con assi baricentrici (z_G, y_G) e assi centrali (zeta, eta)
const ST_SEC  = { stroke: "black", width: 1.35, fill: "#f8fafc", join: "miter" };
const ST_GAX  = { stroke: "#64748b", width: 0.75, dash: [4, 2.5], headSize: 0.12, headAngle: 22 };
const ST_CENT = { stroke: "#1f4e8c", width: 1.35, headSize: 0.15, headAngle: 22 };
const ST_ARC  = { stroke: "#8c3824", width: 0.9, headSize: 0.11, headAngle: 20 };

// Scala: 0.115 cm / mm, centrata sul baricentro G = (0, 0)
const s = 0.115;
const PT = (z, y) => [-(z - 11.25) * s, (y - 12.5) * s];

// Contorno sezione a L (A1: 30x10 mm, A2: 15x20 mm, origine spigolo inf-dx)
polygon([
  PT(0, 0),
  PT(30, 0),
  PT(30, 10),
  PT(15, 10),
  PT(15, 30),
  PT(0, 30),
], ST_SEC);

// Assi baricentrici z_G (sinistra) e y_G (alto)
arrow([2.10, 0], [-2.85, 0], ST_GAX);
arrow([0, -2.05], [0, 2.65], ST_GAX);
label("$z_G$", [-2.95, -0.24], { anchor: "center", size: 9.2, color: "#475569" });
label("$y_G$", [0.24, 2.58], { anchor: "center", size: 9.2, color: "#475569" });

// Assi centrali d'inerzia zeta (alpha1 = -36.99 deg => orario da +z_G) ed eta (+90 deg)
const thZ = 180 - 36.99; // 143.01 deg in coord schermo (alto-sinistra)
const thE = 53.01;       // alto-destra
const uZ = polar(1, thZ);
const uE = polar(1, thE);

arrow(vmul(uZ, -2.45), vmul(uZ, 2.75), ST_CENT);
arrow(vmul(uE, -2.45), vmul(uE, 2.75), ST_CENT);

// Baricentro G
circle([0, 0], 0.06, { fill: "black", stroke: null });
label("$G$", [0.22, -0.24], { anchor: "center", size: 9.2 });

// Arco rotazione oraria alpha_1 = -36.99° da +z_G a zeta
arcArrow(0, 0, 1.35, 180, thZ, ST_ARC);
label("$alpha_1$", polar(1.75, 161.5), { anchor: "center", size: 9.2, color: "#8c3824" });

// Etichette assi centrali (max / min inerzia)
const pZtip = vmul(uZ, 2.75);
const pEtip = vmul(uE, 2.75);
label("$zeta$ ($I_\"max\"$)", [pZtip[0] - 0.15, pZtip[1] + 0.34], { anchor: "center", size: 9.2, color: "#1f4e8c" });
label("$eta$ ($I_\"min\"$)", [pEtip[0] + 0.40, pEtip[1] + 0.24], { anchor: "center", size: 9.2, color: "#1f4e8c" });
```)