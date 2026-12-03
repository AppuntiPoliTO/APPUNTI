// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const u = 1.1;
const r1 = 0.5 * u;
const r2 = 1.0 * u;
const r3 = 2.0 * u;
const r4 = 3.0 * u;

const axisColor = "#1e293b";
const curveColor = "#1d4ed8";

// assi coordinati
arrow([-3.8, 0], [4.6, 0], { stroke: axisColor, width: 0.75, headSize: 0.15 });
arrow([0, -3.1], [0, 3.3], { stroke: axisColor, width: 0.75, headSize: 0.15 });

// tacche sull'asse orizzontale
line([r3, -0.08], [r3, 0.08], { stroke: axisColor, width: 0.75 });
line([r4, -0.09], [r4, 0.09], { stroke: axisColor, width: 0.75 });

// curve di livello circolari
circle(0, 0, r1, { stroke: curveColor, width: 1.0 });
circle(0, 0, r2, { stroke: curveColor, width: 1.0 });
circle(0, 0, r3, { stroke: curveColor, width: 1.0 });

// punto nell'origine
circle(0, 0, 0.075, { fill: curveColor, stroke: null });

// etichette quote di livello e ascisse
label("$0$", [r1 + 0.12, -0.05], { anchor: "below", dy: -0.04, color: curveColor });
label("$pi$", [r2 + 0.06, -0.05], { anchor: "below-right", dx: 0.04, dy: -0.04 });
label("$2pi$", [r3 + 0.06, -0.05], { anchor: "below-right", dx: 0.04, dy: -0.05 });
label("$-1$", polar(r2 + 0.06, 38), { anchor: "above-right", dx: 0.04, dy: 0.04, color: curveColor });
label("$1$", polar(r3 + 0.06, -42), { anchor: "below-right", dx: 0.04, dy: -0.04, color: curveColor });
```)
