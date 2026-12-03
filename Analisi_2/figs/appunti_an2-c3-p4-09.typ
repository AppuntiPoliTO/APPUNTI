// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const rx = 1.75;
const ry = 0.55;
const h = 2.55;
const zApex = 4.2;
const blue = "#1a4d8f";
const axisColor = "#334155";

const A = [0, zApex];
const L_bot = [-rx, 0];
const R_bot = [rx, 0];
const L_top = [-rx, h];
const R_top = [rx, h];

const x1pt = [rx * Math.cos(rad(-138)), ry * Math.sin(rad(-138))];
const xTip = vmul(x1pt, 2.3);
const yTip = [4.0, 0];
const zTip = [0, 5.25];

const ellipsePt = (z, deg) => [rx * Math.cos(rad(deg)), z + ry * Math.sin(rad(deg))];
const frontBot = range(180, 365, 5).map(d => ellipsePt(0, d));
const frontTop = range(180, 365, 5).map(d => ellipsePt(h, d));

// riempimento traslucido cilindro e cono
polygon([...frontBot, ...frontTop.slice().reverse()], { fill: "#1a4d8f10", stroke: null });
polygon([A, ...frontTop], { fill: "#1a4d8f18", stroke: null });

// assi coordinati
style({ stroke: axisColor, width: 0.65 });
arrow([0, 0], xTip, { headSize: 0.13 });
arrow([0, 0], yTip, { headSize: 0.13 });
arrow([0, 0], zTip, { headSize: 0.15 });

// base del cilindro (z = 0)
ellipse(0, 0, rx, ry, { stroke: blue, width: 1.0 });

// bordi verticali del cilindro
style({ stroke: blue, width: 1.0 });
line(L_bot, L_top);
line(R_bot, R_top);

// ellisse superiore di intersezione
parametric(t => ellipsePt(h, t), 180, 360, { samples: 80, stroke: blue, width: 1.0 });
parametric(t => ellipsePt(h, t), 0, 180, { samples: 80, stroke: blue, width: 0.85, dash: "dashed" });

// generatrici del cono estese oltre il cilindro
const L_cone = mid(A, L_top, 1.62);
const R_cone = mid(A, R_top, 1.62);
line(A, L_cone, { stroke: blue, width: 1.0 });
line(A, R_cone, { stroke: blue, width: 1.0 });

// vertice del cono ed etichette
circle(A, 0.065, { fill: blue, stroke: null });
circle(x1pt, 0.04, { fill: blue, stroke: null });
circle(R_bot, 0.04, { fill: blue, stroke: null });

label("$4$", A, { anchor: "above-right", dx: 0.1, dy: 0.08, color: blue });
label("$1$", mid(x1pt, xTip, 0.22), { anchor: "below-right", dx: 0.05, dy: -0.04, color: blue });
label("$1$", R_bot, { anchor: "below-right", dx: 0.06, dy: -0.06, color: blue });
```)
