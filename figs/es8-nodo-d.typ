// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const W = 3.8;
const H = 2.9;

const D_MINUS = [0, 0];
const D = [0, H];
const D_PLUS = [W, H];

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";
const COL_MOM = "#1f4e8c";

const ST_FRAME = { stroke: COL_MAIN, width: 1.2, join: "miter", cap: "round" };
const ST_CUT = { stroke: COL_MAIN, width: 0.6, cap: "round" };

const PAD = 0.26;
const LBL_MAIN = { size: 8.5, color: COL_MAIN };
const LBL_LOAD = { size: 8.5, color: COL_LOAD };
const LBL_MOM = { size: 8.5, color: COL_MOM };

// --- Gomito a L rovesciata e sezioni di taglio ---
polyline([D_MINUS, D, D_PLUS], ST_FRAME);
line(-0.14, 0, 0.14, 0, ST_CUT);
line(W, H - 0.14, W, H + 0.14, ST_CUT);
circle(D, 0.06, { fill: COL_MAIN, stroke: null });

// --- Coppia esterna C (oraria) e momenti flettenti alle sezioni ---
arcArrow(0, H, 0.44, 245, 115, { stroke: COL_LOAD, width: 1.0, headSize: 0.14, headAngle: 25 });
arcArrow(0, 0, 0.40, 195, 345, { stroke: COL_MOM, width: 1.0, headSize: 0.14, headAngle: 25 });
arcArrow(W, H, 0.40, 75, -75, { stroke: COL_MOM, width: 1.0, headSize: 0.14, headAngle: 25 });

// --- Etichette ---
label("$D$", D, { ...LBL_MAIN, anchor: "below-right", dx: PAD, dy: -PAD });
label("$C$", polar(0.44, 180, D), { ...LBL_LOAD, anchor: "left", dx: -PAD });
label("$M_f (D^-)$", [0, -0.40], { ...LBL_MOM, anchor: "below", dy: -PAD });
label("$M_f (D^+)$", [W + 0.40, H], { ...LBL_MOM, anchor: "right", dx: PAD });
```)
