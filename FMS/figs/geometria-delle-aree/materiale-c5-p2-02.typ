// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const s = 0.15;

const W = 30 * s;
const H = 30 * s;
const w1 = 15 * s;
const h1 = 10 * s;

const xG = 18.75 * s;
const yG = 12.5 * s;
const rG = 0.20;

const G1 = [15 * s, 5 * s];
const G2 = [22.5 * s, 20 * s];

const ST_SEC = { stroke: "#000000", width: 1.0, fill: "#e6e6e6" };
const ST_SPLIT = { stroke: "#000000", width: 0.7, dash: [4.0, 2.5] };
const ST_CROSS = { stroke: "#000000", width: 0.55 };
const ST_AXIS = { stroke: "#000000", width: 0.75, head: "end", headSize: 0.14, headAngle: 25 };
const ST_DIM = { stroke: "#000000", width: 0.5, head: "both", headSize: 0.12, headAngle: 25 };
const ST_EXT = { stroke: "#000000", width: 0.5 };

// --- Helper croce baricentro parziale ---
function drawCross(c, half) {
  line(c[0] - half, c[1], c[0] + half, c[1], ST_CROSS);
  line(c[0], c[1] - half, c[0], c[1] + half, ST_CROSS);
}

// --- Sezione a L ---
polygon([
  [0, 0],
  [W, 0],
  [W, H],
  [w1, H],
  [w1, h1],
  [0, h1],
], ST_SEC);

// --- Linea di separazione tra A1 e A2 ---
line(w1, h1, W, h1, ST_SPLIT);

// --- Baricentri parziali ---
drawCross(G1, 0.16);
drawCross(G2, 0.16);

// --- Assi baricentrici yG e zG ---
const yAxisBot = -1.35;
const yAxisTop = H + 0.65;
const zAxisRight = xG + 0.65;
const zAxisLeft = -2.25;

line(xG, yAxisBot, xG, yG, { stroke: "#000000", width: 0.65 });
arrow(xG, yG, xG, yAxisTop, ST_AXIS);
arrow(zAxisRight, yG, zAxisLeft, yG, ST_AXIS);

// --- Simbolo di baricentro G ---
circle(xG, yG, rG, { fill: "white", stroke: null });
arc(xG, yG, rG, 90, 180, { mode: "pie", fill: "#000000", stroke: null });
arc(xG, yG, rG, 270, 360, { mode: "pie", fill: "#000000", stroke: null });
circle(xG, yG, rG, { fill: null, stroke: "#000000", width: 0.65 });

// --- Quote superiori (15 e 15) ---
const yTopDim = H + 1.00;
line(0, H + 0.45, 0, yTopDim + 0.22, ST_EXT);
line(w1, H + 0.75, w1, yTopDim + 0.22, ST_EXT);
line(W, H + 0.75, W, yTopDim + 0.22, ST_EXT);
arrow(0, yTopDim, w1, yTopDim, ST_DIM);
arrow(w1, yTopDim, W, yTopDim, ST_DIM);

// --- Quote laterali sinistre (10, 20, 12.5) ---
const xDimInner = -0.45;
const xDimOuter = -1.35;

line(-1.55, 0, -0.20, 0, ST_EXT);
line(-0.68, h1, -0.20, h1, ST_EXT);
line(-0.68, H, -0.20, H, ST_EXT);

arrow(xDimInner, 0, xDimInner, h1, ST_DIM);
arrow(xDimInner, h1, xDimInner, H, ST_DIM);
arrow(xDimOuter, 0, xDimOuter, yG, ST_DIM);

// --- Quote inferiori (30 e 11.25) ---
const yBotDim1 = -0.55;
const yBotDim2 = -1.20;

line(W, -0.20, W, yBotDim2 - 0.15, ST_EXT);
arrow(0, yBotDim1, W, yBotDim1, ST_DIM);
arrow(xG, yBotDim2, W, yBotDim2, ST_DIM);

// --- Etichette ---
label("$A_1$", [7.5 * s, 5 * s], { anchor: "center", size: 9, color: "#000000" });
label("$A_2$", [23.5 * s, 25.5 * s], { anchor: "center", size: 9, color: "#000000" });

label("$y_G$", [xG, yAxisTop - 0.10], { anchor: "right", dx: 0.15, size: 9, color: "#000000" });
label("$z_G$", [zAxisLeft + 0.20, yG], { anchor: "above", dy: 0.16, size: 9, color: "#000000" });

label("$15$", [w1 / 2, yTopDim], { anchor: "above", dy: 0.14, size: 9, color: "#000000" });
label("$15$", [(w1 + W) / 2, yTopDim], { anchor: "above", dy: 0.14, size: 9, color: "#000000" });

label("$20$", [xDimInner, (h1 + H) / 2], { anchor: "left", dx: -0.15, size: 9, color: "#000000" });
label("$10$", [xDimInner, h1 / 2], { anchor: "left", dx: -0.15, size: 9, color: "#000000" });
label("$12.5$", [xDimOuter, yG / 2], { anchor: "left", dx: -0.15, size: 9, color: "#000000" });

label("$30$", [W / 2, yBotDim1], { anchor: "above", dy: 0.12, size: 9, color: "#000000" });
label("$11.25$", [(xG + W) / 2, yBotDim2], { anchor: "above", dy: 0.12, size: 9, color: "#000000" });
```)
