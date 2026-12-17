// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_NORM = "#1f4e8c";
const COL_AUX = "#666666";

const ST_MAIN = { stroke: COL_MAIN, width: 1.0 };
const ST_ARROW = { stroke: COL_MAIN, width: 0.9, headSize: 0.15, headAngle: 22 };
const ST_DIM = { stroke: COL_MAIN, width: 0.5, headSize: 0.15, headAngle: 22 };
const ST_EXT = { stroke: COL_MAIN, width: 0.5 };
const ST_NORM = { stroke: COL_NORM, width: 0.75 };
const ST_AUX = { stroke: COL_AUX, width: 0.5 };
const ST_DEF = { stroke: COL_AUX, width: 1.0, dash: [5.5, 2.2] };

// Arco circolare della deformata passante per A(0, 0)
const xc = 6.8;
const R = 13.5;
const yc = Math.sqrt(R * R - xc * xc);
const C = [xc, yc];
const yCurve = (x) => yc - Math.sqrt(R * R - (x - xc) * (x - xc));

const x1 = 2.15;
const x2 = 4.15;
const xEnd = 5.65;
const xAxisEnd = 6.50;
const yAxisEnd = 1.90;
const xV2 = 5.45;
const yDim = -2.35;

const y1 = yCurve(x1);
const y2 = yCurve(x2);
const yEnd = yCurve(xEnd);
const P1 = [x1, y1];
const P2 = [x2, y2];

const n1 = vnorm(vsub(C, P1));
const n2 = vnorm(vsub(C, P2));
const Lnorm = 2.90;
const N1top = vadd(P1, vmul(n1, Lnorm));
const N2top = vadd(P2, vmul(n2, Lnorm));

const beta1 = deg(Math.atan2(y1 - yc, x1 - xc));
const beta2 = deg(Math.atan2(y2 - yc, x2 - xc));
const theta1 = deg(Math.asin((xc - x1) / R));
const theta2 = deg(Math.asin((xc - x2) / R));
const thetaEnd = deg(Math.asin((xc - xEnd) / R));

// --- Linee di costruzione e quote ---
const yGround = -0.50;
line(0, yGround, 0, yDim - 0.16, ST_EXT);
line(x1, y1 - 0.08, x1, yDim - 0.16, ST_EXT);
line(x2, y2 - 0.08, x2, yDim - 0.16, ST_EXT);

arrow([0, yDim], [x1, yDim], { ...ST_DIM, head: "both" });
arrow([x1, yDim], [x2, yDim], { ...ST_DIM, head: "both" });

// Riferimenti orizzontali e archi degli angoli di rotazione
line(P1, [x1 + 1.15, y1], ST_AUX);
line(P2, [6.05, y2], ST_AUX);
arc(x1, y1, 0.60, 0, -theta1, ST_AUX);
arc(x2, y2, 0.85, 0, -theta2, ST_AUX);

// --- Deformata della trave ---
plot(yCurve, 0, xEnd, { ...ST_DEF, samples: 140 });

// --- Normali e angolo d(theta) ---
line(P1, N1top, ST_NORM);
line(P2, N2top, ST_NORM);
const Rarc = R - (Lnorm - 0.22);
arcArrow(xc, yc, Rarc, beta1, beta2, {
  stroke: COL_NORM,
  width: 0.55,
  head: "both",
  headSize: 0.15,
  headAngle: 22
});

// --- Assi coordinati ---
const rHinge = 0.075;
arrow([0, rHinge], [0, yAxisEnd], ST_ARROW);
arrow([rHinge, 0], [xAxisEnd, 0], ST_ARROW);

// --- Frecce v, v + dv e coordinata curvilinea s ---
arrow([x1, 0], P1, ST_ARROW);
arrow([xV2, 0], [xV2, y2], ST_ARROW);

const Ps0 = [xEnd + 0.18, yEnd - 0.04];
const Ps1 = polar(1.15, -thetaEnd - 1.5, Ps0);
arrow(Ps0, Ps1, ST_ARROW);

// --- Vincolo cerniera in A ---
polygon([[0, -rHinge], [-0.24, yGround], [0.24, yGround]], {
  ...ST_MAIN,
  fill: "white"
});
line(-0.55, yGround, 0.55, yGround, ST_MAIN);
const hLen = 0.16 * Math.SQRT1_2;
for (let hx = -0.45; hx <= 0.56; hx += 0.20) {
  line(hx, yGround, hx - hLen, yGround - hLen, ST_EXT);
}
circle(0, 0, rHinge, { ...ST_MAIN, fill: "white" });

// --- Etichette ---
label("$A$", [0, 0], { anchor: "above-left", dx: -0.16, dy: 0.14, size: 9 });
label("$y$", [0, yAxisEnd], { anchor: "left", dx: -0.16, dy: 0.02, size: 9 });
label("$x$", [xAxisEnd, 0], { anchor: "above-right", dx: 0.14, dy: 0.10, size: 9 });

label("$v$", [x1, y1 * 0.44], { anchor: "left", dx: -0.16, size: 9 });
label("$v + dif v$", [xV2, 0], { anchor: "above", dx: -0.12, dy: 0.18, size: 9 });

label("$dif theta$", polar(Rarc - 0.22, (beta1 + beta2) / 2, C), {
  anchor: "above",
  size: 9,
  color: COL_NORM
});

label("$theta$", [x1 + 0.65, yCurve(x1 + 0.65)], {
  anchor: "below",
  dy: -0.15,
  size: 9
});
label("$theta + dif theta$", [6.05, y2], {
  anchor: "right",
  dx: 0.16,
  dy: -0.02,
  size: 9
});

label("$s$", perp(Ps0, Ps1, -0.18), { anchor: "below", size: 9 });
label("$x$", [x1 / 2, yDim], { anchor: "above", dy: 0.15, size: 9 });
label("$dif x$", [(x1 + x2) / 2, yDim], { anchor: "above", dy: 0.15, size: 9 });
```)
