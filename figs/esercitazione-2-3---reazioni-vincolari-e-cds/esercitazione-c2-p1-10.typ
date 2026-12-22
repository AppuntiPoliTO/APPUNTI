// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xA = 0;
const L = 7.8;
const xB = L * (0.5 / 1.2);
const xC = L;
const y0 = 0;
const H = 1.7;

const ST_FILL = { fill: "#d0e1f9", stroke: null };
const ST_CONTOUR = { stroke: "#2e6b3e", width: 1.0, join: "round", cap: "round" };
const ST_AXIS = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_SIGN_CIRCLE = { fill: "white", stroke: "#000000", width: 0.65 };

const rDot = 0.045;
const rSign = 0.17;
const c1 = [mid([xA, y0], [xB, y0])[0], H * 0.5];
const c2 = [xB + (xC - xB) * 0.25, H * 0.36];

// --- Livello 1: Riempimento diagramma ---
polygon(
  [
    [xA, y0],
    [xA, y0 + H],
    [xB, y0 + H],
    [xC, y0],
  ],
  ST_FILL
);

// --- Livello 3: Contorno, asse trave e punti notevoli ---
polyline(
  [
    [xA, y0],
    [xA, y0 + H],
    [xB, y0 + H],
    [xC, y0],
  ],
  ST_CONTOUR
);
line(xB, y0, xB, y0 + H, ST_CONTOUR);
line(xA, y0, xC, y0, ST_AXIS);

circle(xA, y0, rDot, { fill: "#000000", stroke: null });
circle(xB, y0, rDot, { fill: "#000000", stroke: null });
circle(xC, y0, rDot, { fill: "#000000", stroke: null });

// --- Livello 5: Cerchi dei segni ---
circle(c1, rSign, ST_SIGN_CIRCLE);
circle(c2, rSign, ST_SIGN_CIRCLE);

// --- Livello 6: Etichette ---
label("$T$", [xA - 1.35, y0 + H * 0.5], { anchor: "center", size: 8.5 });
label('$+35 "N"$', [xA, y0 + H], { anchor: "left", dx: -0.14, size: 8.5 });
label("$+$", c1, { anchor: "center", size: 8.5 });
label("$+$", c2, { anchor: "center", size: 8.5 });
label("$A$", [xA, y0], { anchor: "below", dy: -0.14, size: 8.5 });
label("$B$", [xB, y0], { anchor: "below", dy: -0.14, size: 8.5 });
label("$C$", [xC, y0], { anchor: "below", dy: -0.14, size: 8.5 });
```)
