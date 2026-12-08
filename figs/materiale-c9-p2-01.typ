// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ST_AX = { stroke: "black", width: 0.75, headSize: 0.14, headAngle: 22 };
const ST_BACK = { stroke: "#94a3b8", width: 0.65, dash: [3.5, 2.5] };
const ST_EDGE = { stroke: "#334155", width: 0.95 };
const ST_OCT = { stroke: "#1f4e8c", width: 1.15, fill: "#d0e1f9" };
const ST_NORM = { stroke: "#8c3824", width: 1.3, headSize: 0.17, headAngle: 22 };

// Proiezione isometrica assi principali (p1 avanti-sx, p2 dx, p3 alto)
const O = [0, 0];
const P1p = [-1.25, -0.78]; // +p1
const P1m = [1.25, 0.78];   // -p1
const P2p = [1.55, -0.35];  // +p2
const P2m = [-1.55, 0.35];  // -p2
const P3p = [0, 1.65];      // +p3
const P3m = [0, -1.65];     // -p3

// Spigoli posteriori tratteggiati dell'ottaedro
line(P1m, P2p, ST_BACK);
line(P1m, P2m, ST_BACK);
line(P1m, P3p, ST_BACK);
line(P1m, P3m, ST_BACK);
line(P2m, P3m, ST_BACK);

// Assi principali
line(O, P1m, { stroke: "#94a3b8", width: 0.55, dash: [2.5, 2.5] });
line(O, P2m, { stroke: "#94a3b8", width: 0.55, dash: [2.5, 2.5] });
line(O, P3m, { stroke: "#94a3b8", width: 0.55, dash: [2.5, 2.5] });

// Faccia nel primo ottante (+p1, +p2, +p3) evidenziata
polygon([P1p, P2p, P3p], ST_OCT);

// Altre facce/spigoli visibili
line(P1p, P2m, ST_EDGE);
line(P2m, P3p, ST_EDGE);
line(P1p, P3m, ST_EDGE);
line(P2p, P3m, ST_EDGE);

// Assi uscenti con frecce
arrow(P1p, [-2.05, -1.28], ST_AX);
arrow(P2p, [2.45, -0.55], ST_AX);
arrow(P3p, [0, 2.45], ST_AX);

// Versore normale n uscente dal baricentro della faccia nel primo ottante
const Gface = [(P1p[0] + P2p[0] + P3p[0]) / 3, (P1p[1] + P2p[1] + P3p[1]) / 3];
const nEnd = [Gface[0] + 0.78, Gface[1] + 0.62];
circle(Gface, 0.045, { fill: "#8c3824", stroke: null });
arrow(Gface, nEnd, ST_NORM);

label("$p_1$", [-2.18, -1.35], { anchor: "center", size: 10.5 });
label("$p_2$", [2.62, -0.58], { anchor: "center", size: 10.5 });
label("$p_3$", [0.22, 2.38], { anchor: "center", size: 10.5 });
label("$bold(n)$", [nEnd[0] + 0.24, nEnd[1] + 0.20], { anchor: "center", size: 10.5, color: "#8c3824" });
```)
