// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const a = 2.15;
const b = 3.15;
const c = 2.30;
const L = a + b + c;
const h = 0.75;
const xA = 0;
const x1 = a;
const x2 = a + b;
const xB = L;
const yBeam = 0;

const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_SUPPORT = { fill: "white", stroke: "#000000", width: 0.7 };
const ST_WHEEL = { fill: "white", stroke: "#000000", width: 0.65 };
const ST_HATCH = { stroke: "#000000", width: 0.45 };
const ST_DIM = { stroke: "#000000", width: 0.55, headSize: 0.12, gap: 0.05, extension: 0.10, labelOpts: { size: 8.5 } };
const ST_FORCE = { stroke: "#8c3824", width: 1.0, headSize: 0.16, headAngle: 25 };

function groundSupport(cx, yLine, halfW) {
  line(cx - halfW, yLine, cx + halfW, yLine, { stroke: "#000000", width: 0.7 });
  for (let x = cx - halfW + 0.06; x <= cx + halfW - 0.01; x += 0.08) {
    line(x, yLine, x - 0.07, yLine - 0.07, ST_HATCH);
  }
}

// --- Quote ---
dimension([xA, yBeam], [x1, yBeam], "$a$", { ...ST_DIM, offset: -0.70 });
dimension([x2, yBeam], [xB, yBeam], "$c$", { ...ST_DIM, offset: -0.70 });
dimension([xA, yBeam], [xB, yBeam], "$l$", { ...ST_DIM, offset: -1.30 });
dimension([x1, yBeam], [x1, h], "$h$", { ...ST_DIM, offset: -0.65, headSize: 0.11, gap: 0.04, extension: 0.04 });

// --- Maschere dietro ai vincoli ---
rect(xA - 0.26, -0.46, 0.52, 0.46, { fill: "white", stroke: null });
rect(xB - 0.26, -0.54, 0.52, 0.54, { fill: "white", stroke: null });

// --- Trave e mensolino verticale rigido ---
line(xA, yBeam, xB, yBeam, ST_BEAM);
line(x1, yBeam, x1, h + 0.08, ST_BEAM);

// --- Cerniera a terra in A ---
polygon([[xA, -0.05], [xA - 0.17, -0.35], [xA + 0.17, -0.35]], ST_SUPPORT);
circle(xA, yBeam, 0.065, ST_SUPPORT);
groundSupport(xA, -0.35, 0.24);

// --- Carrello in B ---
polygon([[xB, -0.05], [xB - 0.17, -0.33], [xB + 0.17, -0.33]], ST_SUPPORT);
circle(xB, yBeam, 0.065, ST_SUPPORT);
circle(xB - 0.095, -0.385, 0.055, ST_WHEEL);
circle(xB + 0.095, -0.385, 0.055, ST_WHEEL);
groundSupport(xB, -0.44, 0.24);

// --- Forze F1 (orizzontale) e F2 (verticale) ---
arrow([x1 + 1.45, h], [x1 + 0.03, h], ST_FORCE);
arrow([x2, 1.35], [x2, 0.025], ST_FORCE);

// --- Etichette ---
label("$A$", [xA, yBeam], { anchor: "above", dy: 0.14, size: 8.5 });
label("$B$", [xB, yBeam], { anchor: "above", dy: 0.14, size: 8.5 });
label("$F_1$", [x1 + 0.75, h], { anchor: "above", dy: 0.12, size: 8.5, color: "#8c3824" });
label("$F_2$", [x2, 0.90], { anchor: "left", dx: -0.14, size: 8.5, color: "#8c3824" });
```)
