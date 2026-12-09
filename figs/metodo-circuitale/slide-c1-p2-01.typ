// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xMin = -1.0;
const xMax = 6.2;
const xCurveEnd = 5.95;
const t1 = 1.65;
const t2 = 3.15;

const yW = 0.0;
const yP = 1.9;
const yI = 3.8;
const yV = 5.7;
const yBot = -0.45;
const yTop = yV + 1.55;

const v1 = 0.55;
const v2 = 1.15;
const ratio = v2 / v1;
const i0 = 0.85;
const p1 = 0.40;
const p2 = p1 * ratio;
const w1 = 0.25;
const w2 = w1 * ratio * ratio;

const COL_AXIS = "#000000";
const COL_CONSTR = "#666666";
const COL_WAVE = "#2e6b3e";

const ST_AXIS = { width: 0.5, stroke: COL_AXIS, headSize: 0.14 };
const ST_CONSTR = { width: 0.5, stroke: COL_CONSTR, dash: "dashed" };
const ST_WAVE = { width: 0.9, stroke: COL_WAVE, cap: "round", join: "round" };

// --- Linee di costruzione verticali ---
line([t1, yBot + 0.15], [t1, yV + v1], ST_CONSTR);
line([t2, yBot + 0.15], [t2, yV + v2], ST_CONSTR);

// --- Assi ---
arrow([0, yBot], [0, yTop], ST_AXIS);
for (const y0 of [yV, yI, yP, yW]) {
  arrow([xMin, y0], [xMax, y0], ST_AXIS);
}

// --- Andamento tensione v(t) ---
polyline(
  [
    [xMin, yV + v1],
    [t1, yV + v1],
    [t2, yV + v2],
    [xCurveEnd, yV + v2],
  ],
  ST_WAVE
);

// --- Andamento corrente i(t) ---
line([xMin, yI], [t1, yI], ST_WAVE);
line([t1, yI + i0], [t2, yI + i0], ST_WAVE);
line([t2, yI], [xCurveEnd, yI], ST_WAVE);

// --- Andamento potenza p(t) ---
line([xMin, yP], [t1, yP], ST_WAVE);
line([t1, yP + p1], [t2, yP + p2], ST_WAVE);
line([t2, yP], [xCurveEnd, yP], ST_WAVE);

// --- Andamento energia w(t) ---
line([xMin, yW + w1], [t1, yW + w1], ST_WAVE);
plot(
  (t) => {
    const u = (t - t1) / (t2 - t1);
    const vr = 1 + (ratio - 1) * u;
    return yW + w1 * vr * vr;
  },
  t1,
  t2,
  { samples: 80, width: 0.9, stroke: COL_WAVE, cap: "round" }
);
line([t2, yW + w2], [xCurveEnd, yW + w2], ST_WAVE);

// --- Etichette assi e grandezze ---
label("$v$", [0, yV + 1.25], { anchor: "left", dx: -0.22, size: 9, color: COL_AXIS });
label("$i$", [0, yI + 0.85], { anchor: "left", dx: -0.22, size: 9, color: COL_AXIS });
label("$p$", [0, yP + 0.85], { anchor: "left", dx: -0.22, size: 9, color: COL_AXIS });
label("$w$", [0, yW + 0.85], { anchor: "left", dx: -0.22, size: 9, color: COL_AXIS });
label("$t$", [xMax, yV], { anchor: "right", dx: 0.16, size: 9, color: COL_AXIS });

// --- Livelli v1, v2 e istanti t1, t2 ---
label("$v_1$", [-0.55, yV + v1], { anchor: "below", dy: -0.15, size: 9, color: COL_WAVE });
label("$v_2$", [t2, yV + v2], { anchor: "below-right", dx: 0.16, dy: -0.15, size: 9, color: COL_WAVE });
label("$t_1$", [t1, yV], { anchor: "below-right", dx: 0.15, dy: -0.16, size: 9, color: COL_AXIS });
label("$t_2$", [t2, yV], { anchor: "below-right", dx: 0.15, dy: -0.16, size: 9, color: COL_AXIS });
```)
