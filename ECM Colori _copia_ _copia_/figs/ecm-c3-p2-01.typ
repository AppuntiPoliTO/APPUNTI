// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.5cm, ```js
// --- Parametri e stili ---
const r2 = 0.80;
const r3 = 1.08;
const phi = 20;
const Lf = 1.38;
const dotR = 0.06;

const xA = 0.0;
const yPa = 0.0;
const yAa = yPa - r2;
const yBa = yPa + r3;

const xB = 3.25;
const xC = 6.50;
const yBC = 0.05;

const ST_PITCH = { stroke: "black", width: 0.65, dash: [10, 2.5, 2, 2.5] };
const ST_LINE = { stroke: "#222222", width: 0.55 };
const ST_FORCE = { stroke: "black", width: 1.5, headSize: 0.21, headAngle: 20 };
const ST_TORQUE = { stroke: "black", width: 1.4, headSize: 0.19, headAngle: 22 };
const ST_ROT = { stroke: "#222222", width: 0.6, headSize: 0.13, headAngle: 22 };

// --- Pannello (a): pignone 2 e ruota 3 ---
circle([xA, yAa], r2, ST_PITCH);
circle([xA, yBa], r3, ST_PITCH);

// Assi e retta di pressione
line([xA, yAa - r2 - 0.30], [xA, yBa + r3 + 0.30], ST_LINE);
line([xA - r2 - 0.30, yAa], [xA + r2 + 0.30, yAa], ST_LINE);
line([xA - r3 - 0.28, yBa], [xA + r3 + 0.28, yBa], ST_LINE);
line([xA - 1.32, yPa], [xA + 1.32, yPa], ST_LINE);
line(polar(-1.38, phi, [xA, yPa]), polar(1.38, phi, [xA, yPa]), ST_LINE);

// Centri e versi di rotazione
circle([xA, yAa], dotR, { fill: "black", stroke: null });
circle([xA, yBa], dotR, { fill: "black", stroke: null });
arcArrow(xA, yAa, 0.56, 250, 196, ST_ROT);
arcArrow(xA, yBa, 0.78, 118, 166, ST_ROT);

// --- Pannello (b): equilibrio del pignone 2 ---
const cB = [xB, yBC];
const pTopB = [xB, yBC + r2];

circle(cB, r2, ST_PITCH);
line([xB, yBC - r2 - 0.28], [xB, yBC + r2 + 0.26], ST_LINE);
line([xB - r2 - 0.28, yBC], [xB + r2 + 0.30, yBC], ST_LINE);
line(pTopB, [xB + 1.32, yBC + r2], ST_LINE);

const f32Tail = vadd(pTopB, polar(Lf, phi));
const fa2Tail = vsub(cB, polar(Lf, phi));
const fa2Head = vsub(cB, polar(dotR, phi));

arrow(f32Tail, pTopB, ST_FORCE);
arrow(fa2Tail, fa2Head, ST_FORCE);
arcArrow(xB, yBC, 0.36, 74, 14, ST_TORQUE);
circle(cB, dotR, { fill: "black", stroke: null });

// --- Pannello (c): equilibrio della ruota 3 ---
const cC = [xC, yBC];
const pBotC = [xC, yBC - r3];

circle(cC, r3, ST_PITCH);
line([xC, yBC - r3 - 0.28], [xC, yBC + r3 + 0.26], ST_LINE);
line([xC - r3 - 0.28, yBC], [xC + r3 + 0.38, yBC], ST_LINE);
line([xC - 1.32, yBC - r3], pBotC, ST_LINE);

const f23Tail = vsub(pBotC, polar(Lf, phi));
const fb3Tail = vadd(cC, polar(Lf, phi));
const fb3Head = vadd(cC, polar(dotR, phi));

arrow(f23Tail, pBotC, ST_FORCE);
arrow(fb3Tail, fb3Head, ST_FORCE);
arcArrow(xC, yBC, 0.50, 166, 106, ST_TORQUE);
circle(cC, dotR, { fill: "black", stroke: null });

// --- Etichette pannello (a) ---
label("Ruota", [xA, yBa + r3 + 0.16], { anchor: "right", dx: 0.14, size: 8.5 });
label("Pignone", [xA, yAa - r2 - 0.18], { anchor: "right", dx: 0.14, size: 8.5 });
label("3", polar(r3 + 0.14, 38, [xA, yBa]), { anchor: "above-right", size: 8.5 });
label("2", polar(r2 + 0.14, 36, [xA, yAa]), { anchor: "above-right", size: 8.5 });
label("$n_3$", polar(0.62, 140, [xA, yBa]), { anchor: "below-right", dx: 0.04, dy: -0.02, size: 8.5 });
label("$n_2$", polar(0.62, 224, [xA, yAa]), { anchor: "below-left", dx: -0.04, dy: -0.04, size: 8.5 });
label("$b$", [xA, yBa], { anchor: "below-right", dx: 0.09, dy: -0.07, size: 8.5 });
label("$a$", [xA, yAa], { anchor: "below-right", dx: 0.09, dy: -0.07, size: 8.5 });
label("$alpha$", [xA - 1.00, yPa - 0.17], { anchor: "center", size: 8.5 });

// --- Etichette pannello (b) ---
label("$F_(32)$", f32Tail, { anchor: "above-right", dx: 0.06, dy: 0.02, size: 8.5 });
label("$alpha$", [xB + 1.16, yBC + r2 + 0.21], { anchor: "center", size: 8.5 });
label("$M_(a 2)$", polar(0.58, 48, cB), { anchor: "center", size: 7.8 });
label("$a$", cB, { anchor: "below-right", dx: 0.09, dy: -0.07, size: 8.5 });
label("2", polar(r2 + 0.12, -40, cB), { anchor: "below-right", size: 8.5 });
label("$F_(a 2)$", fa2Tail, { anchor: "below", dy: -0.10, size: 8.5 });

// --- Etichette pannello (c) ---
label("$M_(b 3)$", polar(0.72, 136, cC), { anchor: "center", size: 8.2 });
label("$b$", cC, { anchor: "below-right", dx: 0.09, dy: -0.07, size: 8.5 });
label("3", polar(r3 + 0.14, 198, cC), { anchor: "left", size: 8.5 });
label("$F_(b 3)$", fb3Tail, { anchor: "right", dx: 0.10, dy: 0.04, size: 8.5 });
label("$alpha$", [xC + 1.24, yBC + 0.22], { anchor: "center", size: 8.5 });
label("$F_(23)$", f23Tail, { anchor: "below", dy: -0.10, size: 8.5 });
label("$alpha$", [xC - 1.14, yBC - r3 - 0.20], { anchor: "center", size: 8.5 });

// --- Riferimenti pannelli ---
label("_(a)_", [xA + 1.48, yBa + r3 + 0.12], { anchor: "center", size: 8.5 });
label("_(b)_", [xB + 1.22, yBa + r3 + 0.12], { anchor: "center", size: 8.5 });
label("_(c)_", [xC + 1.28, yBa + r3 + 0.12], { anchor: "center", size: 8.5 });
```)
