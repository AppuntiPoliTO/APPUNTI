// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const L = 2.2;
const ext = 0.85;
const xMin = -(L + ext);
const xMax = L + ext + 0.35;
const yMin = -(L + ext);
const yMax = L + ext + 0.35;

const ST_AXIS = { stroke: "#000000", width: 0.65, headSize: 0.16, headAngle: 22 };
const ST_EXT = { stroke: "#666666", width: 0.5, dash: "dashed" };
const ST_DOMAIN = { stroke: "#2e6b3e", width: 1.0, fill: null };

// --- Livello 1: riempimento dominio ---
rect(-L, -L, 2 * L, 2 * L, { stroke: null, fill: "#d0e1f9", fillOpacity: 0.28 });

// --- Livello 2: prolungamenti tratteggiati dei lati ---
line(-(L + ext), L, -L, L, ST_EXT);
line(L, L, L + ext, L, ST_EXT);
line(-(L + ext), -L, -L, -L, ST_EXT);
line(L, -L, L + ext, -L, ST_EXT);

line(-L, L, -L, L + ext, ST_EXT);
line(-L, -(L + ext), -L, -L, ST_EXT);
line(L, L, L, L + ext, ST_EXT);
line(L, -(L + ext), L, -L, ST_EXT);

// --- Livello 3: assi coordinati ---
arrow([xMin, 0], [xMax, 0], ST_AXIS);
arrow([0, yMin], [0, yMax], ST_AXIS);

// --- Livello 4: contorno del dominio di Rankine ---
rect(-L, -L, 2 * L, 2 * L, ST_DOMAIN);

// --- Livello 5: etichette ---
label("$sigma_1$", [xMax, 0], { anchor: "right", dx: 0.15, size: 9 });
label("$sigma_2$", [0, yMax], { anchor: "right", dx: 0.16, dy: -0.05, size: 9 });

label("$sigma_l$", [L, 0], { anchor: "below-right", dx: 0.15, dy: -0.15, size: 9 });
label("$-sigma_l$", [-L, 0], { anchor: "below-left", dx: -0.15, dy: -0.15, size: 9 });
label("$sigma_l$", [0, L], { anchor: "above-right", dx: 0.15, dy: 0.15, size: 9 });
label("$-sigma_l$", [0, -L], { anchor: "below-right", dx: 0.15, dy: -0.15, size: 9 });
```)
