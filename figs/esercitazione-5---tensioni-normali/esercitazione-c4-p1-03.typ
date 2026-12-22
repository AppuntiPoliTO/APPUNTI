// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_STRUCT = "#000000";
const COL_STRESS = "#2e6b3e";
const COL_FILL = "#d0e1f9";
const COL_NEUTRAL = "#666666";

const yTop = 1.6;
const yBot = -1.6;
const W = 2.1;
const scaleY = yTop / 50;
const y30 = -30 * scaleY;
const x72 = (-72 / 120) * W;
const xDim = W + 0.45;

const ST_AXIS = { stroke: COL_STRUCT, width: 0.7, headSize: 0.14, headAngle: 24 };
const ST_PROFILE = { stroke: COL_STRESS, width: 1.05 };
const ST_ARROW = { stroke: COL_STRESS, width: 0.7, headSize: 0.11, headAngle: 24 };
const ST_ARROW_HI = { stroke: COL_STRESS, width: 1.35, headSize: 0.16, headAngle: 25 };
const ST_NEUTRAL = { stroke: COL_NEUTRAL, width: 0.75, dash: "dashed" };
const ST_PROJ = { stroke: COL_NEUTRAL, width: 0.45, dash: "dashed" };
const ST_DIM = { stroke: COL_STRUCT, width: 0.5, head: "both", headSize: 0.12 };

// --- Riempimento farfalla ---
polygon([[0, 0], [0, yTop], [W, yTop]], { fill: COL_FILL, stroke: null });
polygon([[0, 0], [0, yBot], [-W, yBot]], { fill: COL_FILL, stroke: null });

// --- Asse neutro e linee di proiezione ---
line([-W - 0.25, 0], [W + 0.25, 0], ST_NEUTRAL);
line([W, yTop], [xDim + 0.12, yTop], ST_PROJ);
line([0, yBot], [xDim + 0.12, yBot], ST_PROJ);

// --- Profilo tensioni ---
line([0, yTop], [W, yTop], ST_PROFILE);
line([0, yBot], [-W, yBot], ST_PROFILE);
line([-W, yBot], [W, yTop], ST_PROFILE);

// --- Asse verticale y ---
arrow([0, yBot - 0.30], [0, yTop + 0.55], ST_AXIS);
line([-0.05, yTop], [0.05, yTop], { stroke: COL_STRUCT, width: 0.6 });
line([-0.05, yBot], [0.05, yBot], { stroke: COL_STRUCT, width: 0.6 });
line([-0.05, y30], [0.05, y30], { stroke: COL_STRUCT, width: 0.6 });

// --- Frecce di tensione ---
for (const mm of [10, 20, 30, 40, 50]) {
  const y = mm * scaleY;
  const x = (mm / 50) * W;
  arrow([0, y], [x, y], ST_ARROW);
}
for (const mm of [-10, -20, -40, -50]) {
  const y = mm * scaleY;
  const x = (mm / 50) * W;
  arrow([0, y], [x, y], ST_ARROW);
}
arrow([0, y30], [x72, y30], ST_ARROW_HI);

// --- Quota altezza sezione ---
arrow([xDim, yBot], [xDim, yTop], ST_DIM);

// --- Etichette ---
label("$y$", [0, yTop + 0.55], { anchor: "right", dx: 0.12, size: 8.5 });
label("$+50 \"mm\"$", [0, yTop], { anchor: "left", dx: -0.10, size: 7.5 });
label("$-50 \"mm\"$", [0, yBot], { anchor: "below-right", dx: 0.10, dy: -0.06, size: 7.5 });
label("$-30 \"mm\"$", [0, y30], { anchor: "right", dx: 0.10, size: 7.5 });

label("$z$", [-W - 0.25, 0], { anchor: "left", dx: -0.08, size: 8.5, color: COL_NEUTRAL });
label("$sigma_(x x) = 0$", [-1.15, 0], { anchor: "above", dy: 0.10, size: 7.5, color: COL_NEUTRAL });

label("$+$", [0.55, 45 * scaleY], { anchor: "center", size: 9, color: COL_STRESS });
label("$-$", [-0.55, -45 * scaleY], { anchor: "center", size: 9, color: COL_STRESS });

label("$sigma_max = +120 \"MPa\"$", [W, yTop], { anchor: "above-left", dy: 0.10, size: 8, color: COL_STRESS });
label("$sigma_min = -120 \"MPa\"$", [-W, yBot], { anchor: "below-right", dy: -0.10, size: 8, color: COL_STRESS });
label("$sigma_(x x) = -72 \"MPa\"$", [x72, y30], { anchor: "above-left", dx: -0.12, dy: 0.04, size: 8, color: COL_STRESS });

label("$h = 100 \"mm\"$", [xDim, 0], { anchor: "right", dx: 0.10, size: 8 });
```)
