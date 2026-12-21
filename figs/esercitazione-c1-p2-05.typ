// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const y0 = 0;
const l = 2.80;
const xP = 0.80;
const xQ = xP + 2 * l;
const xR = xQ + l;
const xS = xQ;
const yS = y0 + l;

const hSup = 0.22;
const wSup = 0.17;
const wBase = 0.28;
const rPin = 0.065;
const rC = 0.36;

const C_BEAM = "#000000";
const C_LOAD = "#8c3824";
const C_HATCH = "#333333";

const ST_BEAM = { stroke: C_BEAM, width: 1.2 };
const ST_SUP = { stroke: C_BEAM, width: 0.75, fill: "white" };
const ST_BASE = { stroke: C_BEAM, width: 0.85 };
const ST_HATCH = { stroke: C_HATCH, width: 0.45 };
const ST_PIN = { stroke: C_BEAM, width: 0.85, fill: "white" };
const ST_LOAD = { stroke: C_LOAD, width: 1.0, head: "end", headSize: 0.16 };
const ST_DIM = {
  stroke: C_BEAM,
  width: 0.55,
  extension: 0.12,
  gap: 0.08,
  headSize: 0.12,
  labelOpts: { size: 9, color: C_BEAM }
};

// --- Quote ---
dimension([xP, y0], [xQ, y0], "$2 l$", { ...ST_DIM, offset: -0.70 });
dimension([xQ, y0], [xR, y0], "$l$", { ...ST_DIM, offset: -0.70 });
dimension([xQ, y0], [xS, yS], "$l$", { ...ST_DIM, offset: 0.70, gap: 0.12 });

// --- Aste ---
line([xP, y0], [xR, y0], ST_BEAM);
line([xQ, y0], [xS, yS], ST_BEAM);

// --- Cerniera a terra in P ---
const yBaseP = y0 - hSup;
rect(xP - wBase, yBaseP - 0.11, 2 * wBase, 0.11, { fill: "white", stroke: null });
polygon([[xP, y0], [xP - wSup, yBaseP], [xP + wSup, yBaseP]], ST_SUP);
line(xP - wBase, yBaseP, xP + wBase, yBaseP, ST_BASE);
for (let x = xP - 0.22; x <= xP + 0.20; x += 0.09) {
  line(x, yBaseP, x + 0.08, yBaseP - 0.09, ST_HATCH);
}
circle(xP, y0, rPin, ST_PIN);

// --- Cerniera interna in Q ---
circle(xQ, y0, rPin, ST_PIN);

// --- Cerniera a soffitto in S ---
const yBaseS = yS + hSup;
rect(xS - wBase, yBaseS, 2 * wBase, 0.11, { fill: "white", stroke: null });
polygon([[xS, yS], [xS - wSup, yBaseS], [xS + wSup, yBaseS]], ST_SUP);
line(xS - wBase, yBaseS, xS + wBase, yBaseS, ST_BASE);
for (let x = xS - 0.24; x <= xS + 0.18; x += 0.09) {
  line(x, yBaseS, x + 0.08, yBaseS + 0.09, ST_HATCH);
}
circle(xS, yS, rPin, ST_PIN);

// --- Carichi concentrati ---
arcArrow(xR, y0, rC, 85, -100, ST_LOAD);
arcArrow(xS, yS, rC, 195, 375, ST_LOAD);

// --- Etichette ---
label("$P$", [xP, y0 + 0.14], { anchor: "above", size: 9, color: C_BEAM });
label("$Q$", [xQ - 0.14, y0 + 0.14], { anchor: "above-left", size: 9, color: C_BEAM });
label("$R$", [xR - 0.10, y0 + 0.14], { anchor: "above-left", size: 9, color: C_BEAM });
label("$S$", [xS, yBaseS + 0.16], { anchor: "above", size: 9, color: C_BEAM });

label("$C$", [xR + rC + 0.12, y0], { anchor: "right", size: 9, color: C_LOAD });
label("$C$", [xS + rC + 0.12, yS - 0.12], { anchor: "right", size: 9, color: C_LOAD });
```)
