// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xA = 0;
const L = 7.8;
const xB = L * (0.5 / 1.2);
const xC = L;
const y0 = 0;

const M_A = 29.75;
const M_B = 12.25;
const hA = 1.95;
const hB = hA * (M_B / M_A);
const xMidBC = 0.5 * (xB + xC);

const ST_FILL = { fill: "#d0e1f9", stroke: null };
const ST_CONTOUR = { stroke: "#1f4e8c", width: 1.0, join: "round", cap: "round" };
const ST_AXIS = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_SIGN_CIRCLE = { fill: "white", stroke: "#000000", width: 0.65 };

const rDot = 0.045;
const rSign = 0.16;
const c1 = [0.5 * (xA + xB), y0 + 0.5 * (hA + hB) * 0.45];
const c2 = [xB + (xC - xB) * 0.15, y0 + 0.25];

// --- Livello 1: Riempimento diagramma ---
path(ST_FILL)
  .moveTo(xA, y0)
  .lineTo(xA, y0 + hA)
  .lineTo(xB, y0 + hB)
  .quadTo(xMidBC, y0, xC, y0)
  .close();

// --- Livello 3: Contorno, asse trave e punti notevoli ---
path(ST_CONTOUR)
  .moveTo(xA, y0)
  .lineTo(xA, y0 + hA)
  .lineTo(xB, y0 + hB)
  .quadTo(xMidBC, y0, xC, y0);
line(xB, y0, xB, y0 + hB, ST_CONTOUR);
line(xA, y0, xC, y0, ST_AXIS);

circle(xA, y0, rDot, { fill: "#000000", stroke: null });
circle(xB, y0, rDot, { fill: "#000000", stroke: null });
circle(xC, y0, rDot, { fill: "#000000", stroke: null });

// --- Livello 5: Cerchi dei segni ---
circle(c1, rSign, ST_SIGN_CIRCLE);
circle(c2, rSign, ST_SIGN_CIRCLE);

// --- Livello 6: Etichette ---
label("$M_f$", [xA - 1.25, y0 + hA * 0.45], { anchor: "center", size: 8.5 });
label('$-29,75 "Nm"$', [xA, y0 + hA], { anchor: "above", dy: 0.12, size: 8.5 });
label('$-12,25 "Nm"$', [xB, y0 + hB], { anchor: "above-right", dx: 0.04, dy: 0.12, size: 8.5 });
label("$-$", c1, { anchor: "center", size: 8.5 });
label("$-$", c2, { anchor: "center", size: 8.5 });
label("$A$", [xA, y0], { anchor: "below", dy: -0.14, size: 8.5 });
label("$B$", [xB, y0], { anchor: "below", dy: -0.14, size: 8.5 });
label("$C$", [xC, y0], { anchor: "below", dy: -0.14, size: 8.5 });
```)
