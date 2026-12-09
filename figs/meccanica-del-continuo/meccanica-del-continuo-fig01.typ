// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const yBase = -1.36;
const h = 2.79;
const l = 2.96;
const u = 0.70;
const v = 0.70;
const rArc = 0.98;
const rDot = 0.085;

const O = [-4.30, yBase];
const Q = [O[0], yBase + h];
const P = [O[0] + l, yBase];

const o = [1.50, yBase];
const qRef = [o[0], yBase + h];
const pRef = [o[0] + l, yBase];
const q = [o[0] + u, yBase + h];
const p = [o[0] + l, yBase + v];

const ST_ROD = { stroke: "black", width: 1.5, cap: "round" };
const ST_THIN = { stroke: "black", width: 0.55 };
const ST_DOT = { fill: "black", stroke: null };
const ST_ARROW = { stroke: "black", width: 0.65, head: "end", headSize: 0.17, headAngle: 24 };

// --- Configurazione indeformata (sinistra) ---
arc(O[0], O[1], rArc, 0, 90, ST_THIN);
line(O, Q, ST_ROD);
line(O, P, ST_ROD);

circle(O, rDot, ST_DOT);
circle(Q, rDot, ST_DOT);
circle(P, rDot, ST_DOT);

// --- Configurazione deformata (destra) ---
line(o, qRef, ST_THIN);
line(o, pRef, ST_THIN);
arc(o[0], o[1], rArc, 0, 90, ST_THIN);

line(o, q, ST_ROD);
line(o, p, ST_ROD);

arrow(qRef, [q[0] - rDot, q[1]], ST_ARROW);
arrow(pRef, [p[0], p[1] - rDot], ST_ARROW);

circle(o, rDot, ST_DOT);
circle(q, rDot, ST_DOT);
circle(p, rDot, ST_DOT);

// --- Etichette sinistra ---
label("$Q$", Q, { anchor: "left", dx: -0.18, dy: 0.04, size: 10.5 });
label("$O$", O, { anchor: "below", dy: -0.16, size: 10.5 });
label("$P$", P, { anchor: "below", dy: -0.16, size: 10.5 });
label("$h$", mid(O, Q), { anchor: "left", dx: -0.18, dy: 0.06, size: 10.5 });
label("$l$", mid(O, P), { anchor: "below", dy: -0.16, size: 10.5 });
label("$display(pi / 2)$", [O[0] + 0.94, O[1] + 1.14], { anchor: "center", size: 10.5 });

// --- Etichette destra ---
label("$o$", o, { anchor: "below-left", dx: -0.05, dy: -0.14, size: 10.5 });
label("$q$", q, { anchor: "right", dx: 0.18, dy: 0.08, size: 10.5 });
label("$p$", p, { anchor: "above-right", dx: 0.12, dy: 0.12, size: 10.5 });
label("$u$", mid(qRef, q), { anchor: "above", dy: 0.14, size: 10.5 });
label("$v$", mid(pRef, p), { anchor: "right", dx: 0.18, size: 10.5 });

const yBeta = yBase + 1.62;
const xBeta = o[0] + 0.5 * u * ((yBeta - yBase) / h);
label("$beta$", [xBeta, yBeta], { anchor: "center", size: 10 });

const xAlpha = o[0] + 1.66;
const yAlpha = yBase + 0.5 * v * ((xAlpha - o[0]) / l);
label("$alpha$", [xAlpha, yAlpha], { anchor: "center", size: 10 });

label("$display(pi / 2 - gamma)$", [o[0] + 0.82, yBase + 1.16], { anchor: "right", size: 10.5 });
```)
