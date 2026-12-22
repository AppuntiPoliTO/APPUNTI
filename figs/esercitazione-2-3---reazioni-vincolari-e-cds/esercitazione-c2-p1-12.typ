// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xA = 0;
const spanHalfA = 2.4;
const spanB = 2.0;
const xM = xA + spanHalfA;
const xB = xM + spanHalfA;
const xC = xB + spanB;
const y0 = 0;

const hTriA = 0.44;
const hTriB = 0.36;
const bTri = 0.27;
const rWheel = 0.06;
const rPin = 0.055;
const yGroundA = y0 - hTriA;
const yGroundB = y0 - hTriB - 2 * rWheel;

const hQ = 0.72;
const nArrowsQ = 7;
const rMoment = 0.40;
const yDim = -1.45;

const ST_BEAM = { stroke: "#000000", width: 1.2, cap: "round" };
const ST_SUPPORT = { fill: "white", stroke: "#000000", width: 0.9, join: "round" };
const ST_GROUND = { stroke: "#000000", width: 0.9, cap: "round" };
const ST_HATCH = { stroke: "#000000", width: 0.6, cap: "round" };
const ST_LOAD = { stroke: "#8c3824", width: 0.95, cap: "round" };
const ST_PROJ = { stroke: "#000000", width: 0.55, dash: "dotted" };
const ST_DIM = { stroke: "#000000", width: 0.6, head: "both", headSize: 0.13, headAngle: 24 };

function drawGround(cx, yG, halfW) {
  line(cx - halfW, yG, cx + halfW, yG, ST_GROUND);
  for (const x of linspace(cx - halfW + 0.06, cx + halfW - 0.04, 6)) {
    line(x, yG, x - 0.09, yG - 0.13, ST_HATCH);
  }
}

// --- Livello 2: Linee di proiezione delle quote ---
line(xA, yGroundA - 0.15, xA, yDim - 0.08, ST_PROJ);
line(xM, y0 - 0.04, xM, yDim - 0.08, ST_PROJ);
line(xB, yGroundB - 0.15, xB, yDim - 0.08, ST_PROJ);
line(xC, y0 - 0.04, xC, yDim - 0.08, ST_PROJ);

// --- Livello 3: Vincoli e trave ---
polygon([[xA, y0], [xA - bTri, yGroundA], [xA + bTri, yGroundA]], ST_SUPPORT);
drawGround(xA, yGroundA, 0.36);

polygon([[xB, y0], [xB - bTri, y0 - hTriB], [xB + bTri, y0 - hTriB]], ST_SUPPORT);
circle(xB - 0.13, y0 - hTriB - rWheel, rWheel, ST_SUPPORT);
circle(xB + 0.13, y0 - hTriB - rWheel, rWheel, ST_SUPPORT);
drawGround(xB, yGroundB, 0.36);

line(xA, y0, xC, y0, ST_BEAM);
circle(xA, y0, rPin, ST_SUPPORT);
circle(xB, y0, rPin, ST_SUPPORT);

// --- Livello 5: Carico distribuito, coppia e quote ---
line(xM, y0 + hQ, xB, y0 + hQ, ST_LOAD);
for (const x of linspace(xM, xB, nArrowsQ)) {
  arrow([x, y0 + hQ], [x, y0 + 0.03], {
    stroke: "#8c3824",
    width: 0.9,
    headSize: 0.14,
    headAngle: 24,
  });
}

arcArrow(xC, y0, rMoment, -50, 115, {
  stroke: "#8c3824",
  width: 1.0,
  headSize: 0.16,
  headAngle: 26,
});

arrow([xA, yDim], [xM, yDim], ST_DIM);
arrow([xM, yDim], [xB, yDim], ST_DIM);
arrow([xB, yDim], [xC, yDim], ST_DIM);

// --- Livello 6: Etichette ---
label("$A$", [xA, y0], { anchor: "above", dy: 0.14, size: 9 });
label("$B$", [xB, y0], { anchor: "above-right", dx: 0.08, dy: 0.12, size: 9 });
label("$C$", [xC, y0], { anchor: "below-left", dx: -0.10, dy: -0.14, size: 9 });
label("$q$", [0.5 * (xM + xB), y0 + hQ], { anchor: "above", dy: 0.12, size: 9 });
label("$M$", polar(rMoment + 0.06, 36, [xC, y0]), { anchor: "above-right", dx: 0.05, dy: 0.04, size: 9 });
label("$a/2$", mid([xA, yDim], [xM, yDim]), { anchor: "above", dy: 0.10, size: 9 });
label("$a/2$", mid([xM, yDim], [xB, yDim]), { anchor: "above", dy: 0.10, size: 9 });
label("$b$", mid([xB, yDim], [xC, yDim]), { anchor: "above", dy: 0.10, size: 9 });
```)
