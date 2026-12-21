// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 5.2;
const h = 3.4;

const xA = 0;
const xC = l;
const xE = 2 * l;
const yBase = 0;
const yTop = h;

const supH = 0.32;
const supHalfW = 0.17;
const groundHalfW = 0.32;
const hatchDepth = 0.12;

const loadHeight = 0.72;
const nLoadArrows = 25;
const dimOffset = 0.70;

const BLACK = "#000000";
const RED = "#8c3824";
const FONT_SIZE = 9;

const ST_FRAME = { stroke: BLACK, width: 1.2 };
const ST_SUP = { stroke: BLACK, width: 0.9, fill: "white" };
const ST_GROUND = { stroke: BLACK, width: 0.9 };
const ST_HATCH = { stroke: BLACK, width: 0.55 };
const ST_LOAD = { stroke: RED, width: 0.9, headSize: 0.13 };
const ST_DIM = {
  extension: 0.12,
  headSize: 0.12,
  stroke: BLACK,
  width: 0.55,
  labelOpts: { size: FONT_SIZE, color: BLACK }
};

// --- Helper vincoli a terra ---
function drawGroundHinge(x, y) {
  const yG = y - supH;
  polygon([[x, y], [x - supHalfW, yG], [x + supHalfW, yG]], ST_SUP);
  line([x - groundHalfW, yG], [x + groundHalfW, yG], ST_GROUND);
  for (let i = -2; i <= 2; i++) {
    const hx = x + i * 0.12;
    line([hx, yG], [hx - hatchDepth, yG - hatchDepth], ST_HATCH);
  }
  circle([x, y], 0.045, ST_SUP);
}

// --- Telaio ABCDE ---
polyline([[xA, yBase], [xA, yTop], [xE, yTop], [xE, yBase]], ST_FRAME);

// --- Vincoli e cerniera interna ---
drawGroundHinge(xA, yBase);
drawGroundHinge(xE, yBase);
circle([xC, yTop], 0.065, ST_SUP);

// --- Carico distribuito q ---
const yLoadStart = yTop + loadHeight;
for (let i = 0; i < nLoadArrows; i++) {
  const x = xA + (i / (nLoadArrows - 1)) * (xE - xA);
  const yTip = Math.abs(x - xC) < 1e-6 ? yTop + 0.08 : yTop + 0.04;
  arrow([x, yLoadStart], [x, yTip], ST_LOAD);
}

// --- Quote ---
dimension([xA, yBase], [xA, yTop], "$h$", {
  ...ST_DIM,
  offset: dimOffset,
  gap: 0.08
});
dimension([xA, yBase], [xC, yBase], "$l$", {
  ...ST_DIM,
  offset: -dimOffset,
  gap: 0.52
});
dimension([xC, yBase], [xE, yBase], "$l$", {
  ...ST_DIM,
  offset: -dimOffset,
  gap: 0.52
});

// --- Etichette ---
label("$A$", [xA, yBase], { anchor: "above-right", dx: 0.12, dy: 0.10, size: FONT_SIZE, color: BLACK });
label("$B$", [xA, yTop], { anchor: "below-right", dx: 0.12, dy: -0.10, size: FONT_SIZE, color: BLACK });
label("$C$", [xC, yTop], { anchor: "below", dy: -0.14, size: FONT_SIZE, color: BLACK });
label("$D$", [xE, yTop], { anchor: "below-right", dx: 0.12, dy: -0.08, size: FONT_SIZE, color: BLACK });
label("$E$", [xE, yBase], { anchor: "above-right", dx: 0.12, dy: 0.10, size: FONT_SIZE, color: BLACK });
label("$q$", [xE, yLoadStart], { anchor: "above-right", dx: 0.06, dy: 0.02, size: FONT_SIZE, color: RED });
```)
