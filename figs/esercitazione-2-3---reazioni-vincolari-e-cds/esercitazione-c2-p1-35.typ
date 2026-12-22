// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 8.0;
const xMid = L / 2;
const H1 = 2.1;
const H2 = H1 / 3;
const overhang = 0.16;
const tickLen = 0.08;
const FS = 8.5;

const ST_DIAG = { stroke: "#1f4e8c", width: 1.0, fill: "#d0e1f9", join: "miter" };
const ST_DIV = { stroke: "#1f4e8c", width: 0.9 };
const ST_AXIS = { stroke: "#000000", width: 1.2, cap: "butt" };
const ST_TICK = { stroke: "#000000", width: 0.7 };

// --- Diagramma del momento torcente ---
polygon(
  [[0, 0], [0, H1], [xMid, H1], [xMid, H2], [L, H2], [L, 0]],
  ST_DIAG
);
line([xMid, 0], [xMid, H2], ST_DIV);

// --- Asse dell'albero e tacche ---
line([-overhang, 0], [L + overhang, 0], ST_AXIS);
for (const x of [0, xMid, L]) {
  line([x, 0], [x, -tickLen], ST_TICK);
}

// --- Etichette ---
label("$M_t (x)$", [0, H1], { anchor: "above-right", dx: 0.02, dy: 0.16, size: FS });
label("$3 M_t$", [0, H1 / 2], { anchor: "left", dx: -0.22, size: FS });
label("$M_t$", [L, H2 / 2], { anchor: "right", dx: 0.22, size: FS });
label("$A$", [0, 0], { anchor: "below", dy: -0.15, size: FS });
label("$l/2$", [xMid, 0], { anchor: "below", dy: -0.15, size: FS });
label("$l$", [L, 0], { anchor: "below", dy: -0.15, size: FS });
```)
