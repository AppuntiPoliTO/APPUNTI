// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const r = 2;

// Assi cartesiani
style({ stroke: "#475569", width: 0.7 });
arrow([-3.3, 0], [3.3, 0], { headSize: 0.14 });
arrow([0, -1.2], [0, 3.2], { headSize: 0.14 });

// Semicirconferenza gamma_1 e segmento gamma_2
style({ stroke: "#1e40af", width: 1.4, cap: "round" });
arc(0, 0, r, 0, 180);
line([-r, 0], [r, 0]);

// Estremi
circle([-r, 0], 0.045, { fill: "#1e40af", stroke: null });
circle([r, 0], 0.045, { fill: "#1e40af", stroke: null });

// Etichette
label("$-2$", [-r, 0], { anchor: "below", dy: -0.12 });
label("$2$", [r, 0], { anchor: "below", dy: -0.12 });
label("$gamma_1$", polar(r, 45), { anchor: "above-right", dx: 0.10, dy: 0.10 });
label("$gamma_2$", [-0.9, 0], { anchor: "below", dy: -0.14 });
```)
