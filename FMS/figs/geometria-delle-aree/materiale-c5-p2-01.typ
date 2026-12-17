// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const alpha = 22;
const u = polar(1, alpha);
const n = polar(1, alpha + 90);
const origin = [0.2, 1.0];

const dDist = 0.75;
const a1Dist = 0.95;

const sMin = 0.0;
const sMax = 8.4;

const sD = 1.05;
const sA2 = 3.55;
const sA1 = 4.65;
const sDA = 5.55;

const wDA = 0.78;
const hDA = 0.44;

const ST_CONTOUR = { stroke: "#000000", width: 1.0, fill: "#e6e6e6" };
const ST_LINE = { stroke: "#000000", width: 0.75 };
const ST_AUX = { stroke: "#666666", width: 0.5 };
const ST_DA = { stroke: "#1f4e8c", width: 0.6, fill: "#d0e1f9", dash: "dashed" };
const ST_DIM = { stroke: "#000000", width: 0.5, head: "both", headSize: 0.12, headAngle: 25 };

// --- Helper coordinate locali ---
function pt(s, t) {
  return vadd(origin, vadd(vmul(u, s), vmul(n, t)));
}

// --- Contorno chiuso della sezione A ---
const contour = path(ST_CONTOUR);
contour
  .moveTo(1.95, 2.05)
  .curveTo(1.95, 3.25, 2.85, 3.78, 4.15, 3.80)
  .curveTo(5.55, 3.82, 6.85, 3.30, 7.15, 2.05)
  .curveTo(7.35, 0.90, 5.75, 0.30, 4.10, 0.25)
  .curveTo(2.55, 0.20, 1.95, 0.95, 1.95, 2.05)
  .close();

// --- Elemento infinitesimo dA ---
const cDA = pt(sDA, -a1Dist);
const boxDA = rect(cDA[0] - wDA / 2, cDA[1] - hDA / 2, wDA, hDA, ST_DA);

// --- Rette parallele r1, r2 e linea ausiliaria ---
const r1Start = pt(sMin, 0);
const r1End = pt(sMax, 0);
const r2Start = pt(sMin, dDist);
const r2End = pt(sMax, dDist);
const auxStart = pt(3.05, -a1Dist);
const auxEnd = pt(6.05, -a1Dist);

line(r1Start, r1End, ST_LINE);
line(r2Start, r2End, ST_LINE);
line(auxStart, auxEnd, ST_AUX);

// --- Quote perpendicolari ---
arrow(pt(sD, 0), pt(sD, dDist), ST_DIM);
arrow(pt(sA1, -a1Dist), pt(sA1, 0), ST_DIM);
arrow(pt(sA2, -a1Dist), pt(sA2, dDist), ST_DIM);

// --- Etichette ---
label("$A$", [2.15, 3.38], { anchor: "above-left", size: 9, color: "#000000" });
label("$r_2$", r2End, { anchor: "right", dx: 0.14, size: 9, color: "#000000" });
label("$r_1$", r1End, { anchor: "right", dx: 0.14, size: 9, color: "#000000" });

label("$d$", pt(sD - 0.18, dDist / 2), { anchor: "left", size: 9, color: "#000000" });
label("$a_1$", pt(sA1 - 0.18, -a1Dist / 2), { anchor: "left", size: 9, color: "#000000" });
label("$a_2 = a_1 + d$", [4.25, 0.88], { anchor: "center", size: 9, color: "#000000" });
label("$dif A$", boxDA.east, { anchor: "right", dx: 0.14, size: 9, color: "#1f4e8c" });
```)
