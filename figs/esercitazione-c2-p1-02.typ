// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const L = 3.85;
const H = L / 2;

const A = [0, 0];
const B = [L, 0];
const C = [2 * L, 0];
const E = [L / 2, H];
const D = [1.5 * L, H];

const h2000 = 0.76;
const h1414 = h2000 * (1414 / 2000);
const h1000 = h2000 * (1000 / 2000);
const rNode = 0.075;

const ST_DIAG = { fill: "#d0e1f9", fillOpacity: 0.65, stroke: "#2e6b3e", width: 0.9 };
const ST_BEAM = { stroke: "#000000", width: 1.2 };
const ST_NODE = { fill: "white", stroke: "#000000", width: 0.9 };

function diagRect(p1, p2, h) {
  const q1 = perp(p1, p2, h, 0);
  const q2 = perp(p1, p2, h, 1);
  polygon([p1, p2, q2, q1], ST_DIAG);
  return mid(mid(p1, p2), mid(q1, q2));
}

const cAB = diagRect(A, B, h1000);
const cBC = diagRect(B, C, h1000);
const cAE = diagRect(A, E, h1414);
const cCD = diagRect(D, C, h1414);
const cBE = diagRect(B, E, h1414);
const cBD = diagRect(D, B, h1414);
const cED = diagRect(E, D, h2000);

line(A, B, ST_BEAM);
line(B, C, ST_BEAM);
line(E, D, ST_BEAM);
line(A, E, ST_BEAM);
line(B, E, ST_BEAM);
line(B, D, ST_BEAM);
line(C, D, ST_BEAM);

for (const pt of [A, B, C, D, E]) {
  circle(pt, rNode, ST_NODE);
}

label("$+$", cAB, { anchor: "center", size: 8.5, color: "#000000" });
label("$+$", cBC, { anchor: "center", size: 8.5, color: "#000000" });
label("$-$", cAE, { anchor: "center", size: 8.5, color: "#000000" });
label("$-$", cCD, { anchor: "center", size: 8.5, color: "#000000" });
label("$+$", cBE, { anchor: "center", size: 8.5, color: "#000000" });
label("$+$", cBD, { anchor: "center", size: 8.5, color: "#000000" });
label("$-$", cED, { anchor: "center", size: 8.5, color: "#000000" });

label('$+1000 "N"$', mid(A, B), { anchor: "below", dy: -0.28, size: 8.5, color: "#000000" });
label('$+1000 "N"$', mid(B, C), { anchor: "below", dy: -0.28, size: 8.5, color: "#000000" });
label('$-1414 "N"$', perp(A, E, h1414, 0.5), { anchor: "above-left", dx: -0.22, dy: 0.22, size: 8.5, color: "#000000" });
label('$-1414 "N"$', perp(D, C, h1414, 0.5), { anchor: "above-right", dx: 0.22, dy: 0.22, size: 8.5, color: "#000000" });
label('$+1414 "N"$', perp(B, E, -0.37, 0.48), { anchor: "center", angle: -45, size: 8.5, color: "#000000" });
label('$+1414 "N"$', perp(D, B, -0.37, 0.52), { anchor: "center", angle: 45, size: 8.5, color: "#000000" });
label('$-2000 "N"$', perp(E, D, h2000, 0.5), { anchor: "above", dy: 0.26, size: 8.5, color: "#000000" });

label("$A$", A, { anchor: "below-left", dx: -0.24, dy: -0.24, size: 8.5, color: "#000000" });
label("$B$", B, { anchor: "below", dy: -0.33, size: 8.5, color: "#000000" });
label("$C$", C, { anchor: "below-right", dx: 0.24, dy: -0.24, size: 8.5, color: "#000000" });
label("$E$", polar(0.96, 112.5, E), { anchor: "center", size: 8.5, color: "#000000" });
label("$D$", polar(0.96, 67.5, D), { anchor: "center", size: 8.5, color: "#000000" });

label("$N$", [-1.05, 0.90], { anchor: "left", size: 10, color: "#000000" });
```)
