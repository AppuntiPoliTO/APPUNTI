// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// vertici del pezzo del grafico di g
const P00 = [1.4, 1.3];
const P01 = [2.4, 3.6];
const P10 = [4.4, 2.5];
const P11 = [5.5, 4.1];

// punti di controllo dei bordi curvi della superficie
const cBot = perp(P00, P10, 0.26, 0.46);
const cRight = perp(P10, P11, 0.2, 0.5);
const cTop = perp(P01, P11, -0.24, 0.48);
const cLeft = perp(P00, P01, 0.16, 0.52);

// superficie curva R
const patch = path({
  stroke: "#1d4ed8",
  width: 0.9,
  join: "round",
  fill: linearGradient(["#dbeafe88", "#93c5fd55"], { angle: 35 }),
});
patch
  .moveTo(P00[0], P00[1])
  .quadTo(cBot[0], cBot[1], P10[0], P10[1])
  .quadTo(cRight[0], cRight[1], P11[0], P11[1])
  .quadTo(cTop[0], cTop[1], P01[0], P01[1])
  .quadTo(cLeft[0], cLeft[1], P00[0], P00[1])
  .close();

// vettori secanti b e a segnato
style({ stroke: "#1d4ed8", width: 0.9 });
arrow(P00, P01, { headSize: 0.16 });
arrow(P00, P10, { headSize: 0.16 });

// nodi ai vertici
for (const pt of [P00, P01, P10]) {
  circle(pt, 0.055, { fill: "#1d4ed8", stroke: null });
}

// etichette della regione e dei vettori
const centerR = [
  0.25 * (P00[0] + P01[0] + P10[0] + P11[0]),
  0.25 * (P00[1] + P01[1] + P10[1] + P11[1]),
];
label("$R$", centerR, { color: "#1d4ed8" });
label("$b$", perp(P00, P01, 0.28, 0.55), { anchor: "left", color: "#1d4ed8" });
label("$overline(a)$", perp(P00, P10, -0.18, 0.52), { anchor: "below-right", color: "#1d4ed8" });

// coordinate dei tre vertici
label("$(x, y, g(x, y))$", P00, { anchor: "below", dy: -0.14, color: "#1d4ed8" });
label("$(x, y + delta, g(x, y + delta))$", P01, { anchor: "above", dy: 0.14, color: "#1d4ed8" });

const lStart = vadd(P10, [0.06, -0.08]);
const lEnd = vadd(P10, [0.55, -0.62]);
bezier(
  lStart[0],
  lStart[1],
  lStart[0] + 0.25,
  lStart[1] - 0.15,
  lEnd[0] - 0.1,
  lEnd[1] + 0.18,
  lEnd[0],
  lEnd[1],
  { stroke: "#1d4ed8", width: 0.65 }
);
label("$(x + delta, y, g(x + delta, y))$", lEnd, { anchor: "below", dy: -0.08, color: "#1d4ed8" });

// annotazione laterale
label("#align(center)[pezzo \\ del \\ grafico \\ di $g$]", [P11[0] + 0.4, P11[1] - 0.55], {
  anchor: "right",
  color: "#1d4ed8",
});
```)
