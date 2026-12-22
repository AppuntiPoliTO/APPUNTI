// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xA = 0;
const xD = 2.80;
const xB = 5.60;
const xC = 7.60;

const yT = 3.80;
const hT1 = 1.15;
const hT2 = hT1 * (101 / 133);

const gap = 0.90;
const yM = yT - hT1 - gap;
const hMB = 1.60;
const hMD = hMB * 0.532;
const cyMB = yM - 0.798 * hMB;

const ST_FILL = { fill: "#d0e1f9", stroke: null };
const ST_T = { stroke: "#2e6b3e", width: 1.0, join: "round", cap: "round" };
const ST_M = { stroke: "#1f4e8c", width: 1.0, join: "round", cap: "round" };
const ST_AXIS = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_SIGN = { fill: "white", stroke: "#000000", width: 0.65 };

const rDot = 0.045;
const rSign = 0.15;

const t1 = [0.5 * (xA + xD), yT - 0.5 * hT1];
const t2 = [0.5 * (xD + xB), yT - 0.25 * (hT1 + hT2)];
const m1 = [xA + (xD - xA) * 0.68, yM - hMD * 0.36];
const m2 = [0.5 * (xD + xB), yM - 0.391 * hMB];
const m3 = [0.5 * (xB + xC), yM - 0.5 * hMB];

// --- Livello 1: Riempimenti ---
polygon([[xA, yT], [xA, yT - hT1], [xD, yT - hT1], [xB, yT - hT2], [xB, yT]], ST_FILL);

path(ST_FILL)
  .moveTo(xA, yM)
  .lineTo(xD, yM - hMD)
  .quadTo(0.5 * (xD + xB), cyMB, xB, yM - hMB)
  .lineTo(xC, yM - hMB)
  .lineTo(xC, yM)
  .close();

// --- Livello 3: Contorni e assi trave ---
polyline([[xA, yT], [xA, yT - hT1], [xD, yT - hT1], [xB, yT - hT2], [xB, yT]], ST_T);
line(xD, yT, xD, yT - hT1, ST_T);
line(xA, yT, xC, yT, ST_AXIS);

path(ST_M)
  .moveTo(xA, yM)
  .lineTo(xD, yM - hMD)
  .quadTo(0.5 * (xD + xB), cyMB, xB, yM - hMB)
  .lineTo(xC, yM - hMB)
  .lineTo(xC, yM);
line(xD, yM, xD, yM - hMD, ST_M);
line(xB, yM, xB, yM - hMB, ST_M);
line(xA, yM, xC, yM, ST_AXIS);

for (const x of [xA, xB, xC]) {
  circle(x, yT, rDot, { fill: "#000000", stroke: null });
  circle(x, yM, rDot, { fill: "#000000", stroke: null });
}

// --- Livello 5: Cerchi dei segni ---
for (const c of [t1, t2, m1, m2, m3]) {
  circle(c, rSign, ST_SIGN);
}

// --- Livello 6: Etichette ---
label("$A$", [xA, yT], { anchor: "above", dy: 0.12, size: 8.5 });
label("$B$", [xB, yT], { anchor: "above", dy: 0.12, size: 8.5 });
label("$C$", [xC, yT], { anchor: "above", dy: 0.12, size: 8.5 });

label("$T$", [xA - 1.25, yT - 0.40 * hT1], { anchor: "center", size: 8.5 });
label('$133 "N"$', [xA, yT - hT1], { anchor: "left", dx: -0.12, size: 8.5 });
label('$101 "N"$', [xB, yT - hT2], { anchor: "right", dx: 0.12, size: 8.5 });

label("$M_f$", [xA - 1.25, yM - 0.48 * hMB], { anchor: "center", size: 8.5 });
label('$53,2 "Nm"$', [xD, yM - hMD], { anchor: "below-left", dx: -0.06, dy: -0.12, size: 8.5 });
label('$100 "Nm"$', [xC, yM - hMB], { anchor: "below", dy: -0.12, size: 8.5 });

for (const c of [t1, t2, m1, m2, m3]) {
  label("$+$", c, { anchor: "center", size: 8.5 });
}
```)
