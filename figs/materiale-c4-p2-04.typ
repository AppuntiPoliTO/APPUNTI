// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ST_BAR = { stroke: "black", width: 1.5, fill: "#f1f5f9" };
const ST_DASH = { stroke: "#64748b", width: 0.7, dash: [4, 3] };
const ST_AX = { stroke: "#1f4e8c", width: 1.0, headSize: 0.16, headAngle: 22 };
const ST_FORCE = { stroke: "#2e6b3e", width: 1.1, headSize: 0.16, headAngle: 22 };

// Tratto verticale del ritto ruotato in senso orario (x verso il basso o verso l'alto)
// Ritto AF percorso dal basso (A) verso l'alto (F): fibre interne = destre (inferiori rispetto alla terna locale)
rect(-0.35, -1.6, 0.70, 3.2, ST_BAR);
line(0, -1.8, 0, 1.8, ST_DASH);
// Trattini delle fibre tese (lato destro = interno portale)
line(0.45, -1.4, 0.45, 1.4, { stroke: "#8c3824", width: 0.85, dash: [3, 2.5] });

// Terna locale ruotata sul ritto: x verso l'alto (percorrenza A->F), y verso sinistra (esterno)
arrow([0, 0], [0, 1.15], ST_AX);
arrow([0, 0], [-1.15, 0], ST_AX);
label("$x$", [0.22, 1.08], { anchor: "center", size: 10, color: "#1f4e8c" });
label("$y$", [-1.08, 0.24], { anchor: "center", size: 10, color: "#1f4e8c" });

// Versi positivi sulla faccia superiore S+ (x cresce verso l'alto)
arrow([0, 1.6], [0, 2.35], ST_FORCE);
arrow([-0.2, 1.6], [0.65, 1.6], ST_FORCE);
arcArrow(0, 1.6, 0.46, 150, 20, { stroke: "#2e6b3e", width: 1.0, headSize: 0.14, headAngle: 22 });

label("$N$", [0.20, 2.25], { anchor: "center", size: 9.5, color: "#2e6b3e" });
label("$T$", [0.75, 1.78], { anchor: "center", size: 9.5, color: "#2e6b3e" });
label("$M_f$", [-0.62, 1.98], { anchor: "center", size: 9.5, color: "#2e6b3e" });
label("fibre tese ($M_f > 0$)", [0.62, -0.65], { anchor: "left", dx: 0.05, size: 8.5, color: "#8c3824" });
```)
