// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Parametri e palette
const COL_CYL = "#e6e6e6";
const COL_BLACK = "#000000";
const COL_AUX = "#666666";
const COL_VEL = "#8c3824";

const ARROW_L = 0.13;
const ARROW_W = 0.042;

function arrowHead(x, y, angleDeg, color) {
  const a = rad(angleDeg);
  const ca = Math.cos(a), sa = Math.sin(a);
  const bx = x - ARROW_L * ca;
  const by = y - ARROW_L * sa;
  const nx = -ARROW_W * sa;
  const ny = ARROW_W * ca;
  polygon(
    [[x, y], [bx + nx, by + ny], [bx - nx, by - ny]],
    { fill: color, stroke: null }
  );
}

function arrow(x1, y1, x2, y2, color, width) {
  const dx = x2 - x1, dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  const ang = deg(Math.atan2(dy, dx));
  const trim = Math.min(ARROW_L * 0.75, len * 0.5);
  const ux = dx / len, uy = dy / len;
  line(x1, y1, x2 - ux * trim, y2 - uy * trim, { stroke: color, width, cap: "butt" });
  arrowHead(x2, y2, ang, color);
}

function arcArrow(cx, cy, r, startDeg, endDeg, color, width) {
  const ccw = endDeg > startDeg;
  const trimDeg = deg((ARROW_L * 0.7) / r);
  const shaftEnd = ccw ? endDeg - trimDeg : endDeg + trimDeg;
  arc(cx, cy, r, startDeg, shaftEnd, { stroke: color, width, cap: "butt" });
  const ea = rad(endDeg);
  const tx = cx + r * Math.cos(ea);
  const ty = cy + r * Math.sin(ea);
  const tangDeg = ccw ? endDeg + 90 : endDeg - 90;
  arrowHead(tx, ty, tangDeg, color);
}

function dimLine(x1, y1, x2, y2) {
  const dx = x2 - x1, dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  const ang = deg(Math.atan2(dy, dx));
  const trim = ARROW_L * 0.75;
  const ux = dx / len, uy = dy / len;
  line(
    x1 + ux * trim, y1 + uy * trim,
    x2 - ux * trim, y2 - uy * trim,
    { stroke: COL_BLACK, width: 0.5 }
  );
  arrowHead(x2, y2, ang, COL_BLACK);
  arrowHead(x1, y1, ang + 180, COL_BLACK);
}

// Cilindro solido (diametro 1.4 cm, centro (1.8, 2.25))
const cx = 1.8, cy = 2.25, rC = 0.7;
circle(cx, cy, rC, { fill: COL_CYL, stroke: COL_BLACK, width: 1 });

// Asse di simmetria orizzontale tratto-punto
line(0.2, cy, 6.8, cy, { stroke: COL_AUX, width: 0.5, dash: "dash-dotted" });

// Bordi della scia tratteggiati leggermente divergenti (x da 2.6 a 6.5 cm)
style({ stroke: COL_AUX, width: 0.5, dash: "dashed" });
line(2.6, 3.20, 6.5, 3.75);
line(2.6, 1.30, 6.5, 0.75);

// Corrente uniforme indisturbata U_oo (3 frecce di lunghezza 0.7 cm)
for (const y of [1.55, 2.25, 2.95]) {
  arrow(0.3, y, 1.0, y, COL_VEL, 0.9);
}

// Quota verticale diametro D a sinistra del cilindro
const qDx = 1.06;
line(cx, cy + rC, qDx - 0.04, cy + rC, { stroke: COL_BLACK, width: 0.5 });
line(cx, cy - rC, qDx - 0.04, cy - rC, { stroke: COL_BLACK, width: 0.5 });
dimLine(qDx, cy - rC, qDx, cy + rC);

// Due vortici alternati nella scia (diametro 1.3 cm -> raggio 0.65 cm)
const rV = 0.65;
const v1x = 3.7, v1y = 2.55;
const v2x = 5.3, v2y = 1.95;

// Primo vortice: rotazione oraria
arcArrow(v1x, v1y, rV, 35, -75, COL_VEL, 0.9);
arcArrow(v1x, v1y, rV, -95, -205, COL_VEL, 0.9);
arcArrow(v1x, v1y, rV, 135, 64, COL_VEL, 0.9);
arcArrow(v1x, v1y, 0.33, 120, -110, COL_VEL, 0.9);

// Secondo vortice: rotazione antioraria
arcArrow(v2x, v2y, rV, -30, 80, COL_VEL, 0.9);
arcArrow(v2x, v2y, rV, 100, 210, COL_VEL, 0.9);
arcArrow(v2x, v2y, rV, 230, 310, COL_VEL, 0.9);
arcArrow(v2x, v2y, 0.33, -60, 170, COL_VEL, 0.9);

// Particella fluida sul bordo del primo vortice (diametro 0.16 cm -> raggio 0.08 cm)
const pAng = 50;
const px = v1x + rV * Math.cos(rad(pAng));
const py = v1y + rV * Math.sin(rad(pAng));
circle(px, py, 0.08, { fill: COL_BLACK, stroke: null });

// Vettore velocità u' (lunghezza 0.8 cm, verso il basso-destra)
const upLen = 0.8, upAng = pAng - 90;
const upEx = px + upLen * Math.cos(rad(upAng));
const upEy = py + upLen * Math.sin(rad(upAng));
arrow(px, py, upEx, upEy, COL_VEL, 0.9);

// Quota verticale scala turbolenta l_t ~ D (lunghezza 1.3 cm)
const qLx = 6.10;
line(v2x, v2y + rV, qLx + 0.05, v2y + rV, { stroke: COL_BLACK, width: 0.5 });
line(v2x, v2y - rV, qLx + 0.05, v2y - rV, { stroke: COL_BLACK, width: 0.5 });
dimLine(qLx, v2y - rV, qLx, v2y + rV);

// Etichette (corpo 9 pt)
label("$U_(oo)$", 0.65, 3.25, { size: 9, anchor: "center" });
label("$D$", 0.94, 2.58, { size: 9, anchor: "east" });
label("$u'$", 4.38, 3.18, { size: 9, anchor: "west" });
label("$l_t tilde.op D$", 6.22, 1.95, { size: 9, anchor: "west" });
```)
