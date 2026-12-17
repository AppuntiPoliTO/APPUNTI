// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili condivisi ---
const x0 = -3.88;
const L = 7.12;
const yTop0 = 1.94;
const yBot0 = -3.57;

const T_LOCAL = [0.53, 1.52];
const B_LOCAL = [0.12, -1.52];

const ST_CONTOUR = { stroke: "black", width: 1.5, cap: "round", join: "round" };
const ST_HIDDEN = { stroke: "#222222", width: 0.65, dash: [4, 3.2], cap: "round" };
const ST_AXIS = { stroke: "black", width: 0.6, headSize: 0.16, headAngle: 22 };
const ST_STRESS = { stroke: "#2e6b3e", width: 1.75, headSize: 0.22, headAngle: 22, cap: "round" };

// --- Helper geometrici ---
function drawSectionLeft(cx, cy, styleOpts) {
  const p = path(styleOpts);
  p.moveTo(cx + T_LOCAL[0], cy + T_LOCAL[1])
    .curveTo(cx - 0.12, cy + 1.36, cx - 0.52, cy + 1.00, cx - 0.52, cy + 0.28)
    .curveTo(cx - 0.52, cy - 0.12, cx - 0.23, cy - 0.30, cx - 0.23, cy - 0.64)
    .curveTo(cx - 0.23, cy - 0.88, cx - 0.34, cy - 0.96, cx - 0.34, cy - 1.20)
    .curveTo(cx - 0.34, cy - 1.42, cx - 0.10, cy - 1.44, cx + B_LOCAL[0], cy + B_LOCAL[1]);
}

function drawSectionRight(cx, cy, styleOpts) {
  const p = path(styleOpts);
  p.moveTo(cx + T_LOCAL[0], cy + T_LOCAL[1])
    .curveTo(cx + 0.85, cy + 1.42, cx + 1.13, cy + 1.28, cx + 1.13, cy + 1.04)
    .curveTo(cx + 1.13, cy + 0.72, cx + 0.51, cy + 0.60, cx + 0.51, cy + 0.28)
    .curveTo(cx + 0.51, cy + 0.06, cx + 1.18, cy + 0.14, cx + 1.18, cy - 0.42)
    .curveTo(cx + 1.18, cy - 0.96, cx + 0.62, cy - 1.42, cx + B_LOCAL[0], cy + B_LOCAL[1]);
}

function drawBarPanel(y0, withMiddleSection) {
  const xRight = x0 + L;
  const xMid = x0 + L / 2;

  // Spigoli nascosti (metà destra delle sezioni sinistra e centrale)
  drawSectionRight(x0, y0, ST_HIDDEN);
  if (withMiddleSection) {
    drawSectionRight(xMid, y0, ST_HIDDEN);
  }

  // Contorni principali del prisma
  line(x0 + T_LOCAL[0], y0 + T_LOCAL[1], xRight + T_LOCAL[0], y0 + T_LOCAL[1], ST_CONTOUR);
  line(x0 + B_LOCAL[0], y0 + B_LOCAL[1], xRight + B_LOCAL[0], y0 + B_LOCAL[1], ST_CONTOUR);

  drawSectionLeft(x0, y0, ST_CONTOUR);
  if (withMiddleSection) {
    drawSectionLeft(xMid, y0, ST_CONTOUR);
  }
  drawSectionLeft(xRight, y0, ST_CONTOUR);
  drawSectionRight(xRight, y0, ST_CONTOUR);

  // Assi coordinati (x, y, z)
  const xEnd = 4.88;
  const yEnd = y0 + 3.20;
  const zEnd = [x0 - 1.00, y0 - 0.87];

  arrow([x0, y0], [xEnd, y0], ST_AXIS);
  arrow([x0, y0], [x0, yEnd], ST_AXIS);
  arrow([x0, y0], zEnd, ST_AXIS);

  // Etichette degli assi
  label("$x$", [xEnd - 0.16, y0 + 0.14], { anchor: "above-left", size: 13 });
  label("$y$", [x0 - 0.16, yEnd - 0.12], { anchor: "below-left", size: 13 });
  label("$z$", [zEnd[0] + 0.18, zEnd[1] - 0.08], { anchor: "below-right", size: 13 });
}

// --- Pannello superiore ---
drawBarPanel(yTop0, false);

// --- Pannello inferiore ---
drawBarPanel(yBot0, true);

// --- Componenti di tensione sulla sezione centrale ---
const P0 = [-0.04, yBot0];
const P_sigma = [1.06, yBot0];
const P_tauXY = [-0.04, -2.59];
const P_tauXZ = [-1.57, -4.50];

arrow(P0, P_sigma, ST_STRESS);
arrow(P0, P_tauXY, ST_STRESS);
arrow(P0, P_tauXZ, ST_STRESS);

label("$sigma_(x x)$", [1.04, yBot0 - 0.22], { anchor: "below-right", size: 12, color: "#2e6b3e" });
label("$tau_(x y)$", [-0.10, -3.08], { anchor: "left", size: 12, color: "#2e6b3e" });
label("$tau_(x z)$", [-1.02, -3.96], { anchor: "left", size: 12, color: "#2e6b3e" });
```)
