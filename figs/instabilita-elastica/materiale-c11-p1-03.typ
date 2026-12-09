// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const sx = 1.30;
const sy = 4.60;
const xMax = 5;
const yMax = 1;

const X = (v) => v * sx;
const Y = (v) => v * sy;

const C_BLACK = "#000000";
const C_CURVE = "#1f4e8c";
const C_AUX = "#666666";

const ST_AXIS = { stroke: C_BLACK, width: 0.9, cap: "square" };
const ST_TICK_MAJ = { stroke: C_BLACK, width: 0.6 };
const ST_TICK_MIN = { stroke: C_BLACK, width: 0.5 };
const ST_SEP = { stroke: C_AUX, width: 0.6 };
const ST_CURVE = { stroke: C_CURVE, width: 1.05, cap: "round" };

// --- Livello 1: assi e tacche ---
line(X(0), Y(0), X(xMax), Y(0), ST_AXIS);
line(X(0), Y(0), X(0), Y(yMax), ST_AXIS);

for (let i = 0; i <= 10; i++) {
  const vx = i * 0.5;
  const isMajor = i % 2 === 0;
  const len = isMajor ? 0.12 : 0.07;
  line(X(vx), 0, X(vx), -len, isMajor ? ST_TICK_MAJ : ST_TICK_MIN);
  if (isMajor) {
    label(`$${vx}$`, [X(vx), -0.18], { anchor: "below", dy: -0.04, size: 9 });
  }
}

for (let i = 0; i <= 10; i++) {
  const vy = i * 0.1;
  const isMajor = i % 2 === 0;
  const len = isMajor ? 0.12 : 0.07;
  line(0, Y(vy), -len, Y(vy), isMajor ? ST_TICK_MAJ : ST_TICK_MIN);
  if (isMajor) {
    const txt = i === 0 ? "0" : i === 10 ? "1" : vy.toFixed(1);
    label(`$${txt}$`, [-0.18, Y(vy)], { anchor: "left", dx: -0.04, size: 9 });
  }
}

// --- Livello 2: linea di separazione a lambda / lambda_lim = 1 ---
line(X(1), Y(0), X(1), Y(1), ST_SEP);

// --- Livello 3: curva sigma_cr / sigma_lim ---
line(X(0), Y(1), X(1), Y(1), ST_CURVE);
parametric((t) => [X(t), Y(1 / (t * t))], 1, xMax, { samples: 180, ...ST_CURVE });

// --- Livello 4: etichette assi ---
label('$sigma_("cr") / sigma_("lim")$', [-0.95, Y(0.60)], {
  anchor: "left",
  dx: -0.10,
  size: 9,
});
label('$lambda / lambda_("lim")$', [X(4.5), -0.26], {
  anchor: "below",
  dy: -0.04,
  size: 9,
});
```)
