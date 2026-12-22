// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const l = 3.5;
const xA = 0.0;
const xB = l;
const xC = l / 2;
const y0 = 0.0;
const yMid = l;
const yTop = 2 * l;

const rHinge = 0.085;
const hSupp = 0.36;
const wSupp = 0.21;
const wGround = 0.36;
const hHatch = 0.13;

const lenF = 1.55;
const yExtTop = -(hSupp + hHatch + 0.08);
const offH = -0.50;
const offV = -1.00;

const pA = [xA, y0];
const pB = [xB, y0];
const pC = [xC, yTop];
const pD = [xA, yTop];
const pE = [xB, yTop];

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";

const ST_FRAME = { stroke: COL_MAIN, width: 1.2, cap: "round", join: "round" };
const ST_HINGE = { fill: "white", stroke: COL_MAIN, width: 1.1 };
const ST_LOAD = { stroke: COL_LOAD, width: 1.0, headSize: 0.17 };
const ST_DIM = { stroke: COL_MAIN, width: 0.55, headSize: 0.12, extension: 0.12, gap: 0.06, labelOpts: { size: 9 } };

// --- Helper cerniera a terra ---
function hingeSupport(cx, cy) {
  polygon([[cx, cy], [cx - wSupp, cy - hSupp], [cx + wSupp, cy - hSupp]], {
    fill: "white", stroke: COL_MAIN, width: 1.0, join: "round"
  });
  line([cx - wGround, cy - hSupp], [cx + wGround, cy - hSupp], {
    stroke: COL_MAIN, width: 1.0, cap: "round"
  });
  for (let x = cx - wGround + 0.10; x <= cx + wGround + 0.01; x += 0.09) {
    line([x, cy - hSupp], [x - hHatch, cy - hSupp - hHatch], {
      stroke: COL_MAIN, width: 0.55
    });
  }
  circle([cx, cy], rHinge, ST_HINGE);
}

// --- Struttura e cerniere ---
polyline([pA, pD, pE, pB], ST_FRAME);
hingeSupport(xA, y0);
hingeSupport(xB, y0);
circle(pC, rHinge, ST_HINGE);

// --- Carichi ---
arrow([xC, yTop + lenF], [xC, yTop + rHinge + 0.05], ST_LOAD);
arrow([-lenF, yMid], [-0.06, yMid], ST_LOAD);

// --- Quote ---
dimension([xA, yExtTop], [xC, yExtTop], "$l / 2$", { ...ST_DIM, offset: offH });
dimension([xC, yExtTop], [xB, yExtTop], "$l / 2$", { ...ST_DIM, offset: offH });
dimension([xB, y0], [xB, yMid], "$l$", { ...ST_DIM, offset: offV });
dimension([xB, yMid], [xB, yTop], "$l$", { ...ST_DIM, offset: offV });

// --- Etichette ---
label("$A$", pA, { anchor: "above-left", dx: -0.14, dy: 0.10, size: 9 });
label("$B$", pB, { anchor: "above-right", dx: 0.14, dy: 0.10, size: 9 });
label("$C$", pC, { anchor: "below", dy: -0.14, size: 9 });
label("$F$", [xC, yTop + lenF * 0.58], { anchor: "right", dx: 0.12, size: 9, color: COL_LOAD });
label("$F$", [-lenF * 0.54, yMid], { anchor: "above", dy: 0.12, size: 9, color: COL_LOAD });
```)
