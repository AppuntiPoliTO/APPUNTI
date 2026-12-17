// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ST_AX = { stroke: "black", width: 0.85, headSize: 0.16, headAngle: 22 };
const ST_BIG = { stroke: "#1f4e8c", width: 1.35, fill: "#d0e1f9" };
const ST_SMALL = { stroke: "#1f4e8c", width: 1.15, fill: "white" };
const ST_DASH = { stroke: "#8c3824", width: 0.9, dash: [4, 2.5] };
const ST_DIM = { stroke: "#8c3824", width: 0.75, head: "both", headSize: 0.13, headAngle: 20 };

const s3 = 0.45;
const s2 = 1.85;
const s1 = 4.45;
const cBig = (s1 + s3) / 2;
const rBig = (s1 - s3) / 2;
const cL = (s2 + s3) / 2;
const rL = (s2 - s3) / 2;
const cR = (s1 + s2) / 2;
const rR = (s1 - s2) / 2;

// Cerchio grande riempito e due cerchi interni bianchi (lascia evidenziata l'area ammissibile)
circle([cBig, 0], rBig, ST_BIG);
circle([cL, 0], rL, ST_SMALL);
circle([cR, 0], rR, ST_SMALL);

// Assi sigma e tau sopra
arrow([-0.4, 0], [5.25, 0], ST_AX);
arrow([0, -2.35], [0, 2.45], ST_AX);

// Raggio tau_max
line(cBig, rBig, cBig + rBig + 0.55, rBig, ST_DASH);
arrow([cBig, 0], [cBig, rBig], ST_DIM);

// Punti principali
circle([s3, 0], 0.05, { fill: "black", stroke: null });
circle([s2, 0], 0.05, { fill: "black", stroke: null });
circle([s1, 0], 0.05, { fill: "black", stroke: null });

// Etichette
label("$sigma$", [5.15, -0.24], { anchor: "center", size: 10.5 });
label("$tau$", [-0.24, 2.35], { anchor: "center", size: 10.5 });
label("$sigma_3$", [s3 - 0.15, -0.26], { anchor: "center", size: 10 });
label("$sigma_2$", [s2 + 0.22, -0.34], { anchor: "center", size: 10 });
label("$sigma_1$", [s1 + 0.22, -0.26], { anchor: "center", size: 10 });
label("$tau_\"max\" = (sigma_1 - sigma_3) / 2$", [cBig + 0.25, rBig + 0.28], { anchor: "center", size: 9.5, color: "#8c3824" });
label("$a$", [cL, rL + 0.22], { anchor: "center", size: 9.5, color: "#1f4e8c" });
label("$b$", [cR, rR + 0.22], { anchor: "center", size: 9.5, color: "#1f4e8c" });
label("$c$", [cBig - 1.20, rBig + 0.16], { anchor: "center", size: 9.5, color: "#1f4e8c" });
```)
