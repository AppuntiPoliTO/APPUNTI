// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const xA = 0.0;
const xW = 2.2;
const xB = 4.9;

const COL_MAIN = "#000000";
const COL_LOAD = "#8c3824";
const COL_REACT = "#1f4e8c";

const ST_MAIN = { stroke: COL_MAIN, width: 1.2, cap: "round" };
const ST_DIM = { stroke: COL_MAIN, width: 0.55 };
const ST_AX = { stroke: COL_MAIN, width: 0.7, headSize: 0.13, headAngle: 24 };
const ST_LOAD = { stroke: COL_LOAD, width: 1.0, headSize: 0.16, headAngle: 24 };
const ST_REACT = { stroke: COL_REACT, width: 1.0, headSize: 0.16, headAngle: 24 };

// --- Livello 1: trave orizzontale e appoggi ---
line(xA, 0, xB, 0, ST_MAIN);
circle(xA, 0, 0.06, { fill: COL_MAIN, stroke: null });
circle(xB, 0, 0.06, { fill: COL_MAIN, stroke: null });

// --- Livello 2: quote a, l ---
const yDimA = -1.32;
const yDimL = -1.78;

line(xA, -0.16, xA, yDimL - 0.10, ST_DIM);
line(xW, -1.06, xW, yDimA - 0.10, ST_DIM);
line(xB, -0.16, xB, yDimL - 0.10, ST_DIM);

arrow([xA, yDimA], [xW, yDimA], { ...ST_DIM, head: "both", headSize: 0.11, headAngle: 24 });
arrow([xA, yDimL], [xB, yDimL], { ...ST_DIM, head: "both", headSize: 0.11, headAngle: 24 });

// --- Livello 3: forza tangenziale e reazioni ---
const Ft_start = [xW, -0.05];
const Ft_end = [xW, -0.95];
arrow(Ft_start, Ft_end, ST_LOAD);
circle(xW, 0, 0.05, { fill: COL_LOAD, stroke: null });

const R1xz_start = [xA, 0.06];
const R1xz_end = [xA, 1.00];
const R2xz_start = [xB, 0.06];
const R2xz_end = [xB, 1.00];

arrow(R1xz_start, R1xz_end, ST_REACT);
arrow(R2xz_start, R2xz_end, ST_REACT);

// --- Livello 4: assi x e z ---
const O = [5.95, 0.10];
const Ox = [O[0] + 0.78, O[1]];
const Oz = [O[0], O[1] - 0.78];

arrow(O, Ox, ST_AX);
arrow(O, Oz, ST_AX);
circle(O, 0.035, { fill: COL_MAIN, stroke: null });

// --- Livello 5: etichette ---
label("$A$", [xA, 0], { anchor: "above-right", dx: 0.10, dy: 0.08, size: 8.5 });
label("$B$", [xB, 0], { anchor: "above-left", dx: -0.10, dy: 0.08, size: 8.5 });

label("$F_t$", mid(Ft_start, Ft_end), { anchor: "right", dx: 0.09, size: 8.5, color: COL_LOAD });

label('$R_("1xz")$', mid(R1xz_start, R1xz_end, 0.55), { anchor: "left", dx: -0.08, size: 8.5, color: COL_REACT });
label('$R_("2xz")$', mid(R2xz_start, R2xz_end, 0.55), { anchor: "right", dx: 0.08, size: 8.5, color: COL_REACT });

label("$a$", [xW / 2, yDimA], { anchor: "above", dy: 0.05, size: 8.5 });
label("$l$", [xB / 2, yDimL], { anchor: "above", dy: 0.05, size: 8.5 });

label("$x$", Ox, { anchor: "right", dx: 0.06, size: 8.5 });
label("$z$", Oz, { anchor: "below", dy: -0.05, size: 8.5 });
```)
