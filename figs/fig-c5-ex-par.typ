// figura jsdraw (niente @preview/cetz: qui)
#import "_helpers.typ": circuit-draw
#circuit-draw(unit: 1cm, ```js
const y1 = 2.8;
const y2 = 1.4;
const y3 = 0.0;
const ys = [y1, y2, y3];

const xTerm = 0.0;
const xI0 = 0.55;
const xI1 = 1.25;

const xY1 = 2.35;
const xY2 = 3.35;
const xY3 = 4.35;
const xYs = [xY1, xY2, xY3];
const yZ = -0.72;
const yO = -1.42;

const xD1 = 5.85;
const xD2 = 7.20;

const rTerm = 0.065;
const rNode = 0.055;
const wZv = 0.30;
const hZv = 0.70;

// --- Conduttori principali 1, 2, 3 ---
line(xTerm, y1, xD2, y1, ST_WIRE);
line(xTerm, y2, xD1, y2, ST_WIRE);
line(xTerm, y3, xD2, y3, ST_WIRE);

for (let i = 0; i < 3; i++) {
  const y = ys[i];
  circle(xTerm, y, rTerm, ST_COMP);
  label(`$${i + 1}$`, [xTerm, y], { anchor: "left", dx: -0.16, size: 9 });
}

// --- Corrente in ingresso I_in e tensione concatenata V_3 ---
arrow([xI0, y1 + 0.16], [xI1, y1 + 0.16], ST_CURR);
label('$I_"in"$', [(xI0 + xI1) / 2, y1 + 0.16], { anchor: "above", dy: 0.14, size: 9, color: COL_I });

const xV = 1.15;
arcArrow(xV - 0.85, (y1 + y2) / 2, 1.08, -34, 34, { stroke: COL_V, width: 0.95, headSize: 0.17, headAngle: 25 });
label("$V_3$", [xV + 0.28, (y1 + y2) / 2], { anchor: "right", dx: 0.10, size: 9, color: COL_V });

// --- Carico 1: stella equilibrata (Y) derivata in parallelo ---
line(xY1, yO, xY3, yO, ST_WIRE);
for (let i = 0; i < 3; i++) {
  const x = xYs[i];
  const y = ys[i];
  line(x, y, x, yO, ST_WIRE);
  circle(x, y, rNode, ST_NODE);
  rect(x - wZv / 2, yZ - hZv / 2, wZv, hZv, ST_COMP);
  label("$overline(Z)_1$", [x + wZv / 2, yZ], { anchor: "right", dx: 0.12, size: 8.5 });
}
circle(xY2, yO, rNode, ST_NODE);
label("$O'_1$", [xY2, yO], { anchor: "below", dy: -0.14, size: 8.5 });
label("Carico 1 (Y)", [xY2, yO - 0.45], { anchor: "below", size: 8.5 });

// --- Carico 2: triangolo equilibrato (Delta) in parallelo ---
line(xD1, y3, xD1, y1, ST_WIRE);
line(xD2, y3, xD2, y1, ST_WIRE);
circle(xD1, y1, rNode, ST_NODE);
circle(xD1, y2, rNode, ST_NODE);
circle(xD1, y3, rNode, ST_NODE);

const yZ12 = (y1 + y2) / 2;
const yZ23 = (y2 + y3) / 2;

rect(xD1 - wZv / 2, yZ12 - hZv / 2, wZv, hZv, ST_COMP);
label("$overline(Z)_2$", [xD1 + wZv / 2, yZ12], { anchor: "right", dx: 0.12, size: 8.5 });

rect(xD1 - wZv / 2, yZ23 - hZv / 2, wZv, hZv, ST_COMP);
label("$overline(Z)_2$", [xD1 + wZv / 2, yZ23], { anchor: "right", dx: 0.12, size: 8.5 });

rect(xD2 - wZv / 2, y2 - hZv / 2, wZv, hZv, ST_COMP);
label("$overline(Z)_2$", [xD2 + wZv / 2, y2], { anchor: "right", dx: 0.12, size: 8.5 });

label("Carico 2 ($Delta$)", [(xD1 + xD2) / 2, y3 - 0.35], { anchor: "below", size: 8.5 });
```)