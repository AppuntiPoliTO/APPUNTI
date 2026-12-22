// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri ---
const L = 7.6;
const a = 4.8;
const b = 1.6;
const xA = 0;
const xB = a;
const xF = a + b;
const xEnd = L;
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

// --- Quote inferiori ---
dimension([xA, yBeam], [xB, yBeam], "$a$", { ...ST_DIM, offset: -0.70 });
dimension([xB, yBeam], [xF, yBeam], "$b$", { ...ST_DIM, offset: -0.70 });
dimension([xA, yBeam], [xEnd, yBeam], "$l$", { ...ST_DIM, offset: -1.30 });

// --- Maschere per pulizia incroci su vincoli e vettore ---
rect(xA - 0.26, -0.54, 0.52, 0.54, { fill: "white", stroke: null });
rect(xB - 0.26, -0.46, 0.52, 0.46, { fill: "white", stroke: null });
rect(xF - 0.07, -1.36, 0.14, 0.12, { fill: "white", stroke: null });

// --- Trave ---
line(xA, yBeam, xEnd, yBeam, ST_BEAM);

// --- Carrello in A ---
polygon([[xA, -0.05], [xA - 0.17, -0.33], [xA + 0.17, -0.33]], ST_SUPPORT);
circle(xA, yBeam, 0.065, ST_SUPPORT);
circle(xA - 0.095, -0.385, 0.055, ST_WHEEL);
circle(xA + 0.095, -0.385, 0.055, ST_WHEEL);
groundSupport(xA, -0.44, 0.24);

// --- Cerniera a terra in B ---
polygon([[xB, -0.05], [xB - 0.17, -0.35], [xB + 0.17, -0.35]], ST_SUPPORT);
circle(xB, yBeam, 0.065, ST_SUPPORT);
groundSupport(xB, -0.35, 0.24);

// --- Forza verticale F ---
arrow([xF, -1.95], [xF, -0.025], ST_FORCE);

// --- Etichette ---
label("$A$", [xA, yBeam], { anchor: "above", dy: 0.14, size: 8.5 });
label("$B$", [xB, yBeam], { anchor: "above", dy: 0.14, size: 8.5 });
label("$F$", [xF, -1.68], { anchor: "left", dx: -0.14, size: 8.5, color: "#8c3824" });
```)
