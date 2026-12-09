// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_I = "#1f4e8c";
const COL_V = "#8c3824";

const ST_COMP = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_WIRE = { stroke: COL_MAIN, width: 1.0 };
const ST_TERM = { stroke: COL_MAIN, width: 1.0, fill: "white" };

const HEAD_SIZE = 0.14;
const HEAD_ANGLE = 24;
const FONT_SIZE = 9;

const W = 0.60;
const H = 1.76;
const yRectTop = H / 2;
const yRectBot = -H / 2;
const yTermTop = 1.68;
const yTermBot = -1.68;
const rTerm = 0.065;

const xArcEnd = 0.52;
const xArcApex = 0.74;
const yArcHalf = 1.38;
const sag = xArcApex - xArcEnd;
const rArc = (yArcHalf * yArcHalf + sag * sag) / (2 * sag);
const halfAng = deg(Math.atan2(yArcHalf, rArc - sag));

// --- Helper bipolo ---
function drawBipole(cx, isGenerator, titleSecondLine, pPosText, pNegText) {
  // Conduttori superiore e inferiore
  const yI1 = 1.16;
  const yI2 = 1.46;
  line(cx, yRectTop, cx, yI1, ST_WIRE);
  line(cx, yI2, cx, yTermTop - rTerm, ST_WIRE);
  line(cx, yRectBot, cx, yTermBot + rTerm, ST_WIRE);

  // Corpo del bipolo e morsetti
  rect(cx - W / 2, yRectBot, W, H, ST_COMP);
  circle(cx, yTermTop, rTerm, ST_TERM);
  circle(cx, yTermBot, rTerm, ST_TERM);

  // Freccia di corrente i(t) sul conduttore superiore
  const pIStart = isGenerator ? [cx, yI1] : [cx, yI2];
  const pIEnd = isGenerator ? [cx, yI2] : [cx, yI1];
  arrow(pIStart, pIEnd, {
    stroke: COL_I,
    width: 0.9,
    head: "end",
    headSize: HEAD_SIZE,
    headAngle: HEAD_ANGLE
  });
  label("$i(t)$", [cx, (yI1 + yI2) / 2], {
    anchor: "right",
    dx: 0.18,
    size: FONT_SIZE,
    color: COL_I
  });

  // Freccia curva di tensione v(t) verso l'alto
  const cxArc = cx - xArcApex + rArc;
  arcArrow(cxArc, 0, rArc, 180 + halfAng, 180 - halfAng, {
    stroke: COL_V,
    width: 0.9,
    head: "end",
    headSize: HEAD_SIZE,
    headAngle: HEAD_ANGLE
  });
  label("$v(t)$", [cx - xArcApex, 0], {
    anchor: "left",
    dx: -0.16,
    size: FONT_SIZE,
    color: COL_V
  });

  // Etichette descrittive a destra del bipolo
  const xText = cx + W / 2 + 0.30;
  label("*Convenzione*", [xText, 0.56], {
    anchor: "right",
    size: FONT_SIZE,
    color: COL_MAIN
  });
  label("*" + titleSecondLine + "*", [xText, 0.22], {
    anchor: "right",
    size: FONT_SIZE,
    color: COL_MAIN
  });
  label("$p > 0$: " + pPosText, [xText, -0.34], {
    anchor: "right",
    size: FONT_SIZE,
    color: COL_MAIN
  });
  label("$p < 0$: " + pNegText, [xText, -0.72], {
    anchor: "right",
    size: FONT_SIZE,
    color: COL_MAIN
  });
}

// --- Disegno dei due bipoli affiancati ---
drawBipole(0.0, true, "generatori", "erogata", "assorbita");
drawBipole(5.0, false, "utilizzatori", "assorbita", "erogata");
```)
