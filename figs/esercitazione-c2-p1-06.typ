// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const W = 15.5;
const H = 4.5;
const L = 4.0;
const gap = 1.3;
const tB = 0.80;
const xB = tB * L;

const yAxis = 0.25;
const yTitle = yAxis + 1.05;
const hT = 0.76;
const hNeg = 0.34;
const hPos = 4 * hNeg;
const sCross = 0.11;

const C_MAIN = "#000000";
const C_SHEAR = "#2e6b3e";
const C_MOMENT = "#1f4e8c";
const C_FILL = "#d0e1f9";

const ST_AXIS = { stroke: C_MAIN, width: 1.1, cap: "butt" };
const ST_TICK = { stroke: C_MAIN, width: 0.75 };
const ST_CROSS = { stroke: C_MAIN, width: 0.9, cap: "round" };
const ST_T = { stroke: C_SHEAR, width: 0.9, fill: C_FILL, fillOpacity: 0.7, join: "round" };
const ST_M = { stroke: C_MOMENT, width: 0.9, fill: C_FILL, fillOpacity: 0.7, join: "round" };

const x1 = 0;
const x2 = L + gap;
const x3 = 2 * (L + gap);

// --- Cornice invisibile (dimensioni target 15.5 x 4.5 cm, padding >= 0.25 cm) ---
rect(-0.45, -2.36, W, H, { stroke: null, fill: null });

// --- Helper crocetta ---
function diagCross(cx, cy, s) {
  line(cx - s, cy - s, cx + s, cy + s, ST_CROSS);
  line(cx - s, cy + s, cx + s, cy - s, ST_CROSS);
}

// --- Pannello (a): Diagramma N ---
line(x1, yAxis, x1 + L, yAxis, ST_AXIS);
line(x1 + xB, yAxis - 0.13, x1 + xB, yAxis + 0.13, ST_TICK);
diagCross(x1 + xB * 0.5, yAxis, sCross);
diagCross(x1 + (xB + L) * 0.5, yAxis, sCross);

label("$N$", [x1, yTitle], { anchor: "above-right", size: 8.5, color: C_MAIN });
label("$A$", [x1, yAxis], { anchor: "below", dy: -0.14, size: 8.5, color: C_MAIN });
label("$B$", [x1 + xB, yAxis], { anchor: "below", dy: -0.14, size: 8.5, color: C_MAIN });
label("$C$", [x1 + L, yAxis], { anchor: "below", dy: -0.14, size: 8.5, color: C_MAIN });

// --- Pannello (b): Diagramma T ---
rect(x2, yAxis, L, hT, ST_T);
line(x2, yAxis, x2 + L, yAxis, ST_AXIS);
line(x2 + xB, yAxis - 0.06, x2 + xB, yAxis + 0.06, ST_TICK);

label("$T$", [x2, yTitle], { anchor: "above-right", size: 8.5, color: C_MAIN });
label('$80 "N"$', [x2, yAxis + hT * 0.5], { anchor: "left", dx: -0.10, size: 8.5, color: C_MAIN });
label("$+$", [x2 + L * 0.5, yAxis + hT * 0.5], { anchor: "center", size: 8.5, color: C_MAIN });
label("$A$", [x2, yAxis], { anchor: "below", dy: -0.14, size: 8.5, color: C_MAIN });
label("$B$", [x2 + xB, yAxis], { anchor: "below", dy: -0.14, size: 8.5, color: C_MAIN });
label("$C$", [x2 + L, yAxis], { anchor: "below", dy: -0.14, size: 8.5, color: C_MAIN });

// --- Pannello (c): Diagramma M_f ---
polygon([[x3, yAxis], [x3 + xB, yAxis], [x3 + xB, yAxis - hPos]], ST_M);
polygon([[x3 + xB, yAxis], [x3 + xB, yAxis + hNeg], [x3 + L, yAxis]], ST_M);
line(x3, yAxis, x3 + L, yAxis, ST_AXIS);

label("$M_f$", [x3, yTitle], { anchor: "above-right", size: 8.5, color: C_MAIN });
label("$+$", [x3 + xB - 0.32, yAxis - hPos * 0.40], { anchor: "center", size: 8.5, color: C_MAIN });
label("$-$", [x3 + xB + 0.22, yAxis + hNeg * 0.36], { anchor: "center", size: 8.5, color: C_MAIN });
label("$A$", [x3, yAxis], { anchor: "below", dy: -0.14, size: 8.5, color: C_MAIN });
label("$B$", [x3 + xB, yAxis - hPos], { anchor: "below", dy: -0.10, size: 8.5, color: C_MAIN });
label("$C$", [x3 + L, yAxis], { anchor: "below", dy: -0.14, size: 8.5, color: C_MAIN });
label('$3200 "Nmm"$', [x3 + xB, yAxis - hPos], { anchor: "below", dy: -0.44, size: 8.5, color: C_MAIN });
label('$800 "Nmm"$', [x3 + xB, yAxis + hNeg], { anchor: "above", dy: 0.10, size: 8.5, color: C_MAIN });
```)
