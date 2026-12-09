// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// --- Parametri e stili ---
const COL_MAIN = "#000000";
const COL_CURR = "#1f4e8c";
const COL_VOLT = "#8c3824";

const ST_WIRE = { stroke: COL_MAIN, width: 1.0 };
const ST_COMP = { stroke: COL_MAIN, width: 1.0, fill: "white" };
const ST_GEN  = { stroke: COL_MAIN, width: 1.0, fill: null };
const ST_CURR = { stroke: COL_CURR, width: 0.9, headSize: 0.14, headAngle: 24 };
const ST_VOLT = { stroke: COL_VOLT, width: 0.9, headSize: 0.14, headAngle: 24 };

const xL = 0.0;
const xGen = 1.55;
const xTerm = 3.50;
const xI1 = 4.05;
const xI2 = 4.65;
const xZ = 6.15;
const xR = 7.75;

const rGen = 0.42;
const rTerm = 0.065;
const rNode = 0.055;
const wZ = 0.96;
const hZ = 0.36;

const dyBranch = 1.90;
const ys = [2 * dyBranch, dyBranch, 0.0];

// --- Bus verticali centri stella O e O' ---
line(xL, ys[2], xL, ys[0], ST_WIRE);
line(xR, ys[2], xR, ys[0], ST_WIRE);

// --- Rami trifase ---
const halfWE = 0.52;
const sagE = 0.18;
const rE = (halfWE * halfWE + sagE * sagE) / (2 * sagE);
const halfAngE = deg(Math.asin(halfWE / rE));

for (let i = 0; i < 3; i++) {
  const y = ys[i];
  const idx = i + 1;

  // Conduttore orizzontale
  line(xL, y, xR, y, ST_WIRE);

  // Generatore di tensione
  circle(xGen, y, rGen, ST_GEN);
  label("$+$", [xGen + rGen + 0.14, y + 0.22], { anchor: "center", size: 8.5, color: COL_MAIN });
  label(`$overline(E)_${idx}$`, [xGen, y + rGen], { anchor: "above", dy: 0.16, size: 9, color: COL_MAIN });

  // Morsetto di linea
  circle(xTerm, y, rTerm, ST_COMP);
  label(`$${idx}$`, [xTerm, y + rTerm], { anchor: "above", dy: 0.16, size: 9, color: COL_MAIN });

  // Corrente di linea
  const yCurr = y + 0.15;
  arrow(xI1, yCurr, xI2, yCurr, ST_CURR);
  label(`$overline(I)_${idx}$`, [(xI1 + xI2) / 2, yCurr], { anchor: "above", dy: 0.15, size: 9, color: COL_CURR });

  // Impedenza di carico
  rect(xZ - wZ / 2, y - hZ / 2, wZ, hZ, ST_COMP);
  label(`$overline(Z)_${idx}$`, [xZ, y - hZ / 2], { anchor: "below", dy: -0.16, size: 9, color: COL_MAIN });

  // Tensione sul carico
  const yArcTop = y + hZ / 2 + 0.26;
  const cyE = yArcTop - rE;
  arcArrow(xZ, cyE, rE, 90 - halfAngE, 90 + halfAngE, ST_VOLT);
  label(`$overline(E)'_${idx}$`, [xZ, yArcTop], { anchor: "above", dy: 0.15, size: 9, color: COL_VOLT });
}

// --- Nodi centri stella O e O' ---
circle(xL, ys[1], rNode, { fill: COL_MAIN, stroke: COL_MAIN, width: 0.5 });
circle(xR, ys[1], rNode, { fill: COL_MAIN, stroke: COL_MAIN, width: 0.5 });
label("$O$", [xL, ys[1]], { anchor: "left", dx: -0.18, size: 9, color: COL_MAIN });
label("$O'$", [xR, ys[1]], { anchor: "right", dx: 0.18, size: 9, color: COL_MAIN });

// --- Tensione tra i centri stella V_(O'O) ---
const cxV = (xL + xR) / 2;
const halfWV = (xR - xL) / 2;
const sagV = 0.48;
const yArcEnd = ys[2] - 0.75;
const rV = (halfWV * halfWV + sagV * sagV) / (2 * sagV);
const cyV = yArcEnd - sagV + rV;
const halfAngV = deg(Math.asin(halfWV / rV));

arcArrow(cxV, cyV, rV, 270 - halfAngV, 270 + halfAngV, ST_VOLT);
label("$overline(V)_(O' O)$", [cxV, yArcEnd - sagV], { anchor: "below", dy: -0.16, size: 9, color: COL_VOLT });
```)
