// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xMax = 5.15;
const yMax = 4.15;
const yCurveMax = 3.85;

const COL_BROWN = "#8c3824";
const COL_BROWN_SOFT = "#b56955";
const COL_WALL = "#999999";
const COL_BLUE = "#1f4e8c";
const COL_RED = "#c0392b";

const uProfile = (y) => 4.35 * (1 - Math.exp(-0.82 * y));

// --- Helper: freccia con punta triangolare cava ---
function hollowArrow(p1, p2, { stroke = "black", width = 0.9, headLen = 0.24, headHalfW = 0.095 } = {}) {
  const dir = vnorm(vsub(p2, p1));
  const nrm = [-dir[1], dir[0]];
  const base = vsub(p2, vmul(dir, headLen));
  const left = vadd(base, vmul(nrm, headHalfW));
  const right = vsub(base, vmul(nrm, headHalfW));

  line(p1, base, { stroke, width, cap: "butt" });
  polygon([p2, left, right], { stroke, width, fill: "white", join: "miter" });
}

// --- Tratteggio parete (x_2 = 0) ---
for (let x = 0.15; x <= 4.70; x += 0.28) {
  line([x, 0], [x - 0.16, -0.18], { stroke: COL_WALL, width: 0.55 });
}

// --- Assi coordinati ---
hollowArrow([0, 0], [xMax, 0], { stroke: "black", width: 0.95, headLen: 0.26, headHalfW: 0.10 });
hollowArrow([0, 0], [0, yMax], { stroke: "black", width: 0.95, headLen: 0.26, headHalfW: 0.10 });

// --- Profilo di velocità media u_1(x_2) ---
parametric((y) => [uProfile(y), y], 0, yCurveMax, {
  samples: 140,
  stroke: COL_BROWN,
  width: 1.1
});

// --- Vettori velocità media orizzontali ---
const yLevels = [0.75, 1.65, 2.55, 3.45];
for (let i = 0; i < yLevels.length; i++) {
  const y = yLevels[i];
  hollowArrow([0, y], [uProfile(y) - 0.04, y], {
    stroke: COL_BROWN_SOFT,
    width: 0.72,
    headLen: 0.22,
    headHalfW: 0.082
  });
}

// --- Fluttuazione verso il basso (blu: u'_2 < 0, u'_1 > 0) ---
const pBlueStart = [0.95, 3.25];
const pBlueEnd = [1.70, 2.25];
hollowArrow(pBlueStart, pBlueEnd, { stroke: COL_BLUE, width: 1.15, headLen: 0.25, headHalfW: 0.10 });
circle(pBlueStart, 0.072, { fill: COL_BLUE, stroke: null });

// --- Fluttuazione verso l'alto (rossa: u'_2 > 0, u'_1 < 0) ---
const pRedStart = [1.35, 0.55];
const pRedEnd = [0.65, 1.50];
hollowArrow(pRedStart, pRedEnd, { stroke: COL_RED, width: 1.15, headLen: 0.25, headHalfW: 0.10 });
circle(pRedStart, 0.072, { fill: COL_RED, stroke: null });

// --- Etichette ---
label("$x_1$", [xMax, 0], { anchor: "right", dx: 0.12, size: 9 });
label("$x_2$", [0, yMax], { anchor: "above", dy: 0.12, size: 9 });
label("$overline(u)_1(x_2)$", [uProfile(yCurveMax), yCurveMax], {
  anchor: "above-right",
  dx: 0.04,
  dy: 0.08,
  size: 9,
  color: COL_BROWN
});

// Etichette fluttuazione blu
label("$u'_2 < 0$", [1.76, 3.12], { anchor: "right", dx: 0.06, size: 8.5, color: COL_BLUE });
label("$u'_1 > 0$", [1.76, 2.80], { anchor: "right", dx: 0.06, size: 8.5, color: COL_BLUE });

// Etichette fluttuazione rossa
label("$u'_2 > 0$", [1.32, 1.36], { anchor: "right", dx: 0.06, size: 8.5, color: COL_RED });
label("$u'_1 < 0$", [1.32, 1.04], { anchor: "right", dx: 0.06, size: 8.5, color: COL_RED });
```)
