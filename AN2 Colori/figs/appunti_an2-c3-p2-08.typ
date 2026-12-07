// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const s = 1.05;
const pt = (x, y) => [x * s, y * s];

const pO = pt(0, 0);
const pL = pt(-4 / 3, 4 / 3);
const pC = pt(0, 2);
const pR = pt(4, 4);
const pLx = pt(-4 / 3, 0);
const pRx = pt(4, 0);

// Regioni D1 e D2
polygon([pO, pC, pL], { fill: "#dbeafe", fillOpacity: 0.55, stroke: null });
polygon([pO, pR, pC], { fill: "#dcfce7", fillOpacity: 0.55, stroke: null });

// Assi cartesiani
arrow(pt(-2.4, 0), pt(4.9, 0), { stroke: "#334155", width: 0.7, headSize: 0.14 });
arrow(pt(0, -0.9), pt(0, 4.8), { stroke: "#334155", width: 0.7, headSize: 0.14 });
label("$x$", pt(4.9, 0), { anchor: "below-left", dx: -0.05, dy: -0.08, color: "#334155" });
label("$y$", pt(0, 4.8), { anchor: "below-right", dx: 0.1, dy: -0.05, color: "#334155" });

// Contorni di D1 e D2
polyline([pO, pL, pC], { stroke: "#1d4ed8", width: 1.05, join: "round" });
polyline([pC, pR, pO], { stroke: "#15803d", width: 1.05, join: "round" });
line(pO, pC, { stroke: "#b91c1c", width: 1.25 });

// Proiezioni verticali sull'asse x
line(pL, pLx, { stroke: "#475569", width: 0.65, dash: "dashed" });
line(pR, pRx, { stroke: "#475569", width: 0.65, dash: "dashed" });

// Punti sui vertici e sull'asse x
for (const p of [pL, pR, pLx, pO, pRx]) {
  circle(p, 0.058, { fill: "#475569", stroke: null });
}

// Etichette delle regioni e delle ascisse
label("$D_1$", pt(-0.5, 1.15), { color: "#1d4ed8" });
label("$D_2$", pt(1.25, 1.95), { color: "#15803d" });
label("$-4/3$", pLx, { anchor: "below", dy: -0.1, color: "#475569" });
label("$0$", pO, { anchor: "below-left", dx: -0.08, dy: -0.08, color: "#475569" });
label("$4$", pRx, { anchor: "below", dy: -0.1, color: "#475569" });
```)