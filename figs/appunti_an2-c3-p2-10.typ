// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const sx = 0.68;
const sy = 3.5;
const pt = (x, y) => [x * sx, y * sy];

const pA = pt(8, 0.8);
const pB = pt(8, 1);
const pC = pt(10, 1);
const pAx = pt(8, 0);
const pCx = pt(10, 0);
const pAy = pt(0, 0.8);
const pBy = pt(0, 1);

// Regione triangolare D
polygon([pA, pB, pC], { fill: "#2563eb20", stroke: null });

// Assi cartesiani
arrow(pt(-0.7, 0), pt(11.6, 0), { stroke: "#333", width: 0.7, headSize: 0.14 });
arrow(pt(0, -0.18), pt(0, 1.45), { stroke: "#333", width: 0.7, headSize: 0.14 });
label("$x$", pt(11.6, 0), { anchor: "below-left", dx: -0.04, dy: -0.08 });
label("$y$", pt(0, 1.45), { anchor: "below-right", dx: 0.1, dy: -0.04 });

// Retta y = 1 e retta y = x/10
line(pBy, pt(11.2, 1), { stroke: "#1d4ed8", width: 0.85 });
line(pt(0, 0), pt(11.2, 1.12), { stroke: "#1d4ed8", width: 0.85 });

// Proiezioni sui due assi
line(pAx, pA, { stroke: "#444", width: 0.55, dash: "dashed" });
line(pCx, pC, { stroke: "#444", width: 0.55, dash: "dashed" });
line(pAy, pA, { stroke: "#444", width: 0.55, dash: "dashed" });

// Contorno evidenziato del dominio D
polygon([pA, pB, pC], { stroke: "#1d4ed8", width: 1.35, join: "round" });

// Punti notevoli
for (const p of [pA, pB, pC, pAy, pBy, pAx, pCx]) {
  circle(p, 0.05, { fill: "#1d4ed8", stroke: null });
}

// Freccia di direzione per l'integrazione orizzontale
arrow(pt(5.6, 0.9), pt(7.82, 0.9), { stroke: "#333", width: 0.8, headSize: 0.13 });

// Etichette
label("$1$", pBy, { anchor: "left", dx: -0.12 });
label("$?$", pAy, { anchor: "left", dx: -0.12 });
label("$8$", pAx, { anchor: "below", dy: -0.1 });
label("$10$", pCx, { anchor: "below", dy: -0.1 });
label("$y = x/10$", pt(11.2, 1.12), { anchor: "right", dx: 0.1 });

const pDLabel = pt(9.35, 1.32);
line(pDLabel, pt(8.8, 0.93), { stroke: "#333", width: 0.55 });
label("$D$", pDLabel, { anchor: "above-right", dx: 0.04, dy: 0.03 });
```)
