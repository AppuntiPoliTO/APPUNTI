// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const a = 1.50;
const b = 2.50;

const xA = 0.00;
const xB = 4 * a;
const xD = xB + a + 2 * b;

const rHinge = 0.085;
const crossHalf = 0.14;

const COLOR_MAIN = "#000000";
const ST_AXIS = { stroke: COLOR_MAIN, width: 1.2, cap: "butt" };
const ST_MARK = { stroke: COLOR_MAIN, width: 0.95, cap: "round" };

// --- Helper crocetta ---
function drawZeroCross(cx, cy) {
  line([cx - crossHalf, cy - crossHalf], [cx + crossHalf, cy + crossHalf], ST_MARK);
  line([cx - crossHalf, cy + crossHalf], [cx + crossHalf, cy - crossHalf], ST_MARK);
}

// --- Asse A-B-C-D e cerniera B ---
line([xA, 0], [xD, 0], ST_AXIS);
circle(xB, 0, rHinge, { fill: "white", stroke: COLOR_MAIN, width: 0.9 });

// --- Crocette valore nullo ---
drawZeroCross((xA + xB) / 2, 0);
drawZeroCross((xB + xD) / 2, 0);

// --- Etichette ---
label("$N$", [xA, 0], { anchor: "above", dy: 0.22, size: 8.5, color: COLOR_MAIN });
label("$A$", [xA, 0], { anchor: "below", dy: -0.22, size: 8.5, color: COLOR_MAIN });
label("$B$", [xB, 0], { anchor: "below", dy: -0.22, size: 8.5, color: COLOR_MAIN });
label("$D$", [xD, 0], { anchor: "below", dy: -0.22, size: 8.5, color: COLOR_MAIN });
```)
