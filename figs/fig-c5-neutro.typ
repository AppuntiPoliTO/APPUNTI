// figura jsdraw (niente @preview/cetz: qui)
#import "_helpers.typ": circuit-draw
#circuit-draw(unit: 1.2cm, ```js
const xL = 0.0;
const xGen = 1.55;
const xI1 = 3.25;
const xI2 = 3.85;
const xZ = 5.45;
const xR = 7.20;

const rGen = 0.36;
const rNode = 0.055;
const wZ = 0.90;
const hZ = 0.34;

const dy = 1.45;
const ys = [2 * dy, dy, 0.0];
const yN = -1.05;

// --- Bus verticali O e O' ---
line(xL, yN, xL, ys[0], ST_WIRE);
line(xR, yN, xR, ys[0], ST_WIRE);

// --- Conduttore di neutro O - O' ---
line(xL, yN, xR, yN, ST_WIRE);
arrow([xI2, yN + 0.16], [xI1, yN + 0.16], ST_CURR);

// --- Rami di fase 1, 2, 3 ---
for (let i = 0; i < 3; i++) {
  const y = ys[i];
  const idx = i + 1;

  line(xL, y, xR, y, ST_WIRE);
  circle(xGen, y, rGen, ST_COMP);
  line(xGen - rGen, y, xGen + rGen, y, ST_WIRE);
  label("$+$", [xGen + rGen + 0.14, y + 0.18], { anchor: "center", size: 8.5, color: COL_V });
  label(`$overline(E)_${idx}$`, [xGen, y + rGen], { anchor: "above", dy: 0.14, size: 9 });

  arrow([xI1, y + 0.15], [xI2, y + 0.15], ST_CURR);
  label(`$overline(I)_${idx}$`, [(xI1 + xI2) / 2, y + 0.15], { anchor: "above", dy: 0.14, size: 9, color: COL_I });

  rect(xZ - wZ / 2, y - hZ / 2, wZ, hZ, ST_COMP);
  label(`$overline(Z)_${idx}$`, [xZ, y - hZ / 2], { anchor: "below", dy: -0.14, size: 9 });
}

// --- Nodi O, O' e etichette ---
circle(xL, ys[1], rNode, ST_NODE);
circle(xR, ys[1], rNode, ST_NODE);
circle(xL, yN, rNode, ST_NODE);
circle(xR, yN, rNode, ST_NODE);

label("$O$", [xL, ys[1]], { anchor: "left", dx: -0.16, size: 9 });
label("$O'$", [xR, ys[1]], { anchor: "right", dx: 0.16, size: 9 });
label("$overline(I)_N$", [(xI1 + xI2) / 2, yN + 0.16], { anchor: "above", dy: 0.14, size: 9, color: COL_I });
label("Neutro ($overline(V)_(O' O) = 0$)", [(xL + xR) / 2, yN], { anchor: "below", dy: -0.16, size: 8.5 });
```)