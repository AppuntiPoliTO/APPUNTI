// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Palette e costanti
const COL_AXIS = "#000000";
const COL_SOLID = "#e6e6e6";
const COL_FLOW = "#8c3824";
const COL_PRESS = "#1f4e8c";
const COL_GRAD = "#2e6b3e";
const COL_AUX = "#666666";

// Punta di freccia unica, piccola e piena
function arrowHead(x, y, angRad, color, len = 0.14, halfW = 0.05) {
  const bx = x - len * Math.cos(angRad);
  const by = y - len * Math.sin(angRad);
  const nx = -Math.sin(angRad) * halfW;
  const ny = Math.cos(angRad) * halfW;
  polygon(
    [
      [x, y],
      [bx + nx, by + ny],
      [bx - nx, by - ny],
    ],
    { fill: color, stroke: null }
  );
}

function arrowLine(x1, y1, x2, y2, opts) {
  const ang = Math.atan2(y2 - y1, x2 - x1);
  const len = 0.14;
  const ex = x2 - (len * 0.75) * Math.cos(ang);
  const ey = y2 - (len * 0.75) * Math.sin(ang);
  line(x1, y1, ex, ey, opts);
  arrowHead(x2, y2, ang, opts.stroke || COL_AXIS, len, 0.05);
}

// --- PANNELLO SUPERIORE: cilindro e campo a potenziale ---
const cx = 3.9;
const cy = 4.0;
const R = 0.7;

// 3 frecce incidenti a sinistra
for (const yArr of [3.55, 4.0, 4.45]) {
  arrowLine(0.8, yArr, 1.8, yArr, { stroke: COL_FLOW, width: 0.9 });
}

// Linee di corrente simmetriche (potenziale attorno al cilindro)
function solveStreamY(X, c) {
  let lo = Math.abs(X) < R ? Math.sqrt(R * R - X * X) + 1e-6 : 1e-6;
  let hi = c + 2 * R;
  for (let i = 0; i < 36; i++) {
    const mid = 0.5 * (lo + hi);
    const val = mid * (1 - (R * R) / (X * X + mid * mid));
    if (val < c) lo = mid;
    else hi = mid;
  }
  return 0.5 * (lo + hi);
}

const xStreamStart = 2.05;
const xStreamEnd = 6.7;
const nStreamPts = 90;

// Linea di corrente di ristagno (c = 0)
line(xStreamStart, cy, cx - R, cy, { stroke: COL_FLOW, width: 0.9 });
arrowLine(cx + R, cy, xStreamEnd, cy, { stroke: COL_FLOW, width: 0.9 });

// Linee di corrente superiori e inferiori
for (const c of [0.45, 0.84]) {
  const upper = [];
  const lower = [];
  for (const x of linspace(xStreamStart, xStreamEnd, nStreamPts)) {
    const Y = solveStreamY(x - cx, c);
    upper.push([x, cy + Y]);
    lower.push([x, cy - Y]);
  }
  polyline(upper, { stroke: COL_FLOW, width: 0.9 });
  polyline(lower, { stroke: COL_FLOW, width: 0.9 });

  const u1 = upper[upper.length - 2];
  const u2 = upper[upper.length - 1];
  arrowHead(u2[0], u2[1], Math.atan2(u2[1] - u1[1], u2[0] - u1[0]), COL_FLOW);

  const l1 = lower[lower.length - 2];
  const l2 = lower[lower.length - 1];
  arrowHead(l2[0], l2[1], Math.atan2(l2[1] - l1[1], l2[0] - l1[0]), COL_FLOW);
}

// Cilindro
circle(cx, cy, R, { fill: COL_SOLID, stroke: COL_AXIS, width: 1 });

// Riferimenti e arco angolo theta
const thetaDeg = 45;
const rayDeg = 180 - thetaDeg;
const rRay = 0.94;
const rTheta = 0.88;
line(cx, cy, cx - rRay, cy, { stroke: COL_AUX, width: 0.5, dash: "dashed" });
line(
  cx,
  cy,
  cx + rRay * Math.cos(rad(rayDeg)),
  cy + rRay * Math.sin(rad(rayDeg)),
  { stroke: COL_AUX, width: 0.5, dash: "dashed" }
);
arc(cx, cy, rTheta, 180, rayDeg, { stroke: COL_AUX, width: 0.5 });
arrowHead(
  cx + rTheta * Math.cos(rad(rayDeg)),
  cy + rTheta * Math.sin(rad(rayDeg)),
  rad(rayDeg - 90),
  COL_AUX,
  0.11,
  0.04
);

// Freccia curva coordinata curvilinea x (da theta = 0 a theta = pi)
const rX = 0.78;
arc(cx, cy, rX, 174, 8, { stroke: COL_AUX, width: 0.6 });
arrowHead(
  cx + rX * Math.cos(rad(6)),
  cy + rX * Math.sin(rad(6)),
  rad(6 - 90),
  COL_AUX,
  0.12,
  0.045
);

// Etichette pannello superiore
label("$U_infinity$", 1.3, 4.9, { anchor: "center", size: 9, color: COL_AXIS });
label("$theta$", 3.1, 4.4, { anchor: "above-left", size: 9, color: COL_AXIS });
label("$x$", 4.7, 4.95, { anchor: "center", size: 9, color: COL_AXIS });

// --- PANNELLO INFERIORE: grafico p(theta) ---
const ox = 1.1;
const oy = 0.7;
const xHalfPi = 3.9;
const xPi = 6.7;
const pMaxY = 2.2;
const pMinY = 1.0;

// Assi ortogonali
arrowLine(ox, oy, 6.9, oy, { stroke: COL_AXIS, width: 0.9 });
arrowLine(ox, oy, ox, 2.5, { stroke: COL_AXIS, width: 0.9 });

// Tacche asse theta e p_max
for (const tx of [ox, xHalfPi, xPi]) {
  line(tx, oy - 0.06, tx, oy + 0.06, { stroke: COL_AXIS, width: 0.7 });
}
line(ox - 0.06, pMaxY, ox + 0.06, pMaxY, { stroke: COL_AXIS, width: 0.7 });

// Linea verticale tratteggiata a theta = pi/2
line(xHalfPi, oy, xHalfPi, 2.38, {
  stroke: COL_AUX,
  width: 0.5,
  dash: "dashed",
});

// Curva continua pressione a potenziale p(theta)
const pPts = [];
const pMidY = 0.5 * (pMaxY + pMinY);
const pAmpY = 0.5 * (pMaxY - pMinY);
for (const th of linspace(0, Math.PI, 120)) {
  const px = ox + ((xPi - ox) * th) / Math.PI;
  const py = pMidY + pAmpY * Math.cos(2 * th);
  pPts.push([px, py]);
}
polyline(pPts, { stroke: COL_PRESS, width: 1 });

// Etichette pannello inferiore
label("$p$", 0.8, 2.4, { anchor: "center", size: 9, color: COL_AXIS });
label("$theta$", 7.1, 0.7, { anchor: "center", size: 9, color: COL_AXIS });
label("$0$", ox, 0.56, { anchor: "below", size: 9, color: COL_AXIS });
label("$pi / 2$", xHalfPi, 0.56, { anchor: "below", size: 9, color: COL_AXIS });
label("$pi$", xPi, 0.56, { anchor: "below", size: 9, color: COL_AXIS });
label("$p_max$", 0.95, pMaxY, { anchor: "left", size: 9, color: COL_AXIS });
label("$p_min$", 4.05, 0.86, { anchor: "right", size: 9, color: COL_AXIS });
label("$(partial p) / (partial x) < 0$", 2.4, 2.25, {
  anchor: "center",
  size: 9,
  color: COL_GRAD,
});
label("$(partial p) / (partial x) > 0$", 5.4, 2.25, {
  anchor: "center",
  size: 9,
  color: COL_GRAD,
});
```)
