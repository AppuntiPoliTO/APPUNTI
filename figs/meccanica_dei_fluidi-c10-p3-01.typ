// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Parametri e palette
const COL_BG = "#d0e1f9";
const COL_PARTICLE = "#e6e6e6";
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

// Sfondo fluido dei due pannelli
rect(0.2, 0.7, 3.1, 3.2, { fill: COL_BG, stroke: null });
rect(3.7, 0.7, 3.1, 3.2, { fill: COL_BG, stroke: null });

// Linea di separazione verticale e piani di scambio orizzontali
style({ stroke: COL_AUX, width: 0.5, dash: "dashed" });
line(3.5, 0.3, 3.5, 4.3);
line(0.2, 2.3, 3.3, 2.3);
line(3.7, 2.3, 6.8, 2.3);

// Pannello sinistro: percorsi erratici e 6 molecole (diametro 0.12 cm)
const paths = [
  [[0.42, 2.85], [0.85, 2.75], [0.72, 3.25]],
  [[0.55, 1.65], [0.98, 1.88], [0.82, 2.20], [1.12, 2.52]],
  [[1.42, 1.95], [1.85, 2.15], [1.55, 2.40], [1.78, 2.72]],
  [[2.48, 3.35], [2.95, 3.12], [2.65, 2.68], [2.98, 2.38], [2.72, 2.02]],
  [[1.38, 1.32], [1.88, 1.32], [2.25, 1.62]],
  [[2.45, 0.95], [2.95, 1.05], [2.85, 1.50]]
];

style({ stroke: COL_AUX, width: 0.5, dash: "solid", join: "round" });
for (const pts of paths) {
  polyline(pts);
}

for (const pts of paths) {
  const [mx, my] = pts[pts.length - 1];
  circle(mx, my, 0.06, { fill: COL_BLACK, stroke: null });
}

// Vettore velocità molecolare v_m (lunghezza 0.6 cm, 55 gradi)
const vmX = 1.78, vmY = 2.72;
const vmLen = 0.6, vmAng = 55;
const vmEx = vmX + vmLen * Math.cos(rad(vmAng));
const vmEy = vmY + vmLen * Math.sin(rad(vmAng));
arrow(vmX, vmY, vmEx, vmEy, COL_VEL, 0.9);

// Quota cammino libero medio l_m (lunghezza 0.5 cm)
line(1.38, 1.32, 1.38, 1.07, { stroke: COL_BLACK, width: 0.5 });
line(1.88, 1.32, 1.88, 1.07, { stroke: COL_BLACK, width: 0.5 });
dimLine(1.38, 1.12, 1.88, 1.12);

// Pannello destro: due vortici circolari (diametro 1.4 cm -> raggio 0.7 cm)
const rV = 0.7;
const v1x = 4.7, v1y = 2.3;
const v2x = 5.9, v2y = 2.3;

// Vortice sinistro (senso orario)
arcArrow(v1x, v1y, rV, 122, 35, COL_VEL, 0.9);
arcArrow(v1x, v1y, rV, 325, 225, COL_VEL, 0.9);
arcArrow(v1x, v1y, rV, 210, 150, COL_VEL, 0.9);
arcArrow(v1x, v1y, 0.36, 110, -120, COL_VEL, 0.9);

// Vortice destro (senso antiorario)
arcArrow(v2x, v2y, rV, -48, 55, COL_VEL, 0.9);
arcArrow(v2x, v2y, rV, 70, 145, COL_VEL, 0.9);
arcArrow(v2x, v2y, rV, 215, 280, COL_VEL, 0.9);
arcArrow(v2x, v2y, 0.36, -70, 160, COL_VEL, 0.9);

// Due particelle fluide (diametro 0.22 cm -> raggio 0.11 cm)
const p1Ang = 135;
const p1x = v1x + rV * Math.cos(rad(p1Ang));
const p1y = v1y + rV * Math.sin(rad(p1Ang));

const p2Ang = -65;
const p2x = v2x + rV * Math.cos(rad(p2Ang));
const p2y = v2y + rV * Math.sin(rad(p2Ang));

circle(p1x, p1y, 0.11, { fill: COL_PARTICLE, stroke: COL_BLACK, width: 1 });
circle(p2x, p2y, 0.11, { fill: COL_PARTICLE, stroke: COL_BLACK, width: 1 });

// Vettore velocità turbolenta u' (lunghezza 0.9 cm, verso l'alto-destra)
const upLen = 0.9, upAng = 45;
const upEx = p1x + upLen * Math.cos(rad(upAng));
const upEy = p1y + upLen * Math.sin(rad(upAng));
arrow(p1x, p1y, upEx, upEy, COL_VEL, 0.9);

// Quota verticale scala turbolenta l_t (lunghezza 1.4 cm a destra del vortice)
const qx = 6.72;
line(v2x, v2y + rV, qx + 0.05, v2y + rV, { stroke: COL_BLACK, width: 0.5 });
line(v2x, v2y - rV, qx + 0.05, v2y - rV, { stroke: COL_BLACK, width: 0.5 });
dimLine(qx, v2y - rV, qx, v2y + rV);

// Etichette (corpo 9 pt)
label("Scala microscopica", 1.75, 4.35, { size: 9, anchor: "center" });
label("Scala macroscopica", 5.25, 4.35, { size: 9, anchor: "center" });
label("$v_m$", 1.80, 3.12, { size: 9, anchor: "east" });
label("$l_m$", 1.63, 0.92, { size: 9, anchor: "center" });
label("$u'$", 4.38, 3.25, { size: 9, anchor: "south-east" });
label("$l_t$", 6.84, 2.55, { size: 9, anchor: "west" });
label("$nu tilde.op v_m dot l_m$", 1.75, 0.35, { size: 9, anchor: "center" });
label("$nu_t tilde.op u' dot l_t$", 5.25, 0.35, { size: 9, anchor: "center" });
```)
