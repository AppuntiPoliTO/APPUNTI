// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Coordinate e mappatura logaritmica (1 unità = 1 cm; area grafico ~11.5 x 6.2 cm, totale ~13 x 7.5 cm)
const x0 = 0, x1 = 11.5;
const y0 = 0, y1 = 6.2;

const uMin = -0.4, uMax = 6.6;      // log10(Re)
const vMin = -1.35, vMax = 1.90;    // log10(C_D)

const xOf = (u) => x0 + ((u - uMin) / (uMax - uMin)) * (x1 - x0);
const yOf = (v) => y0 + ((v - vMin) / (vMax - vMin)) * (y1 - y0);

function arrowHead(x, y, angleDeg, len, halfW, color) {
  const a = rad(angleDeg);
  const cos = Math.cos(a), sin = Math.sin(a);
  const bx = x - len * cos, by = y - len * sin;
  const px = -sin * halfW, py = cos * halfW;
  polygon(
    [[x, y], [bx + px, by + py], [bx - px, by - py]],
    { fill: color, stroke: null }
  );
}

// Griglia di riferimento leggera
style({ stroke: "#e8e8e8", width: 0.35 });
for (let k = 0; k <= 6; k++) {
  const x = xOf(k);
  line(x, y0, x, y1 - 0.15);
}
for (const cdRef of [0.1, 0.5, 1, 10]) {
  const y = yOf(Math.log10(cdRef));
  line(x0, y, x1 - 0.15, y);
}

// Assi cartesiani bilogaritmici
style({ stroke: "#000000", width: 0.9 });
line(x0, y0, x1, y0);
line(x0, y0, x0, y1);
arrowHead(x1 + 0.08, y0, 0, 0.22, 0.075, "#000000");
arrowHead(x0, y1 + 0.08, 90, 0.22, 0.075, "#000000");

// Tacche principali e secondarie sull'ascissa (Re)
for (let k = 0; k <= 6; k++) {
  const x = xOf(k);
  line(x, y0, x, y0 - 0.12, { stroke: "#000000", width: 0.7 });
  label(`$10^${k}$`, x, y0 - 0.18, { anchor: "north", size: 8.5, color: "#000000" });
}
style({ stroke: "#444444", width: 0.45 });
for (let k = -1; k <= 6; k++) {
  for (let m = 2; m <= 9; m++) {
    const u = k + Math.log10(m);
    if (u > uMin + 0.02 && u < uMax - 0.18) {
      const x = xOf(u);
      line(x, y0, x, y0 - 0.06);
    }
  }
}

// Tacche principali e secondarie sull'ordinata (C_D)
for (const [val, txt] of [[0.1, "0.1"], [0.5, "0.5"], [1, "1"], [10, "10"]]) {
  const y = yOf(Math.log10(val));
  line(x0, y, x0 - 0.12, y, { stroke: "#000000", width: 0.7 });
  label(`$${txt}$`, x0 - 0.18, y, { anchor: "east", size: 8.5, color: "#000000" });
}
style({ stroke: "#444444", width: 0.45 });
for (let k = -2; k <= 1; k++) {
  for (let m = 2; m <= 9; m++) {
    const v = k + Math.log10(m);
    if (v > vMin + 0.02 && v < vMax - 0.18) {
      const y = yOf(v);
      line(x0, y, x0 - 0.06, y);
    }
  }
}

// Etichette assi
label('$"Re"$', x1 + 0.18, y0, { anchor: "west", size: 10, color: "#000000" });
label("$C_D$", x0, y1 + 0.22, { anchor: "south", size: 10, color: "#000000" });

// Retta di Stokes: C_D = 24 / Re (pendenza -1)
const uStokesStart = -0.35;
const uStokesEnd = Math.log10(24 / 0.075);
line(
  xOf(uStokesStart), yOf(Math.log10(24) - uStokesStart),
  xOf(uStokesEnd), yOf(Math.log10(24) - uStokesEnd),
  { stroke: "#666666", width: 0.85, dash: "dashed" }
);
label(
  'Stokes ($24 slash "Re"$)',
  xOf(1.65), yOf(Math.log10(0.32)),
  { anchor: "east", size: 8.5, color: "#666666" }
);

// Linea verticale critica Re_c ≈ 3e5
const uRec = Math.log10(3e5);
const xRec = xOf(uRec);
line(xRec, y0, xRec, y1 - 0.15, { stroke: "#666666", width: 0.75, dash: "dashed" });
line(xRec, y0, xRec, y0 - 0.10, { stroke: "#666666", width: 0.7 });
label('$"Re"_c$', xRec, y0 - 0.18, { anchor: "north", size: 8.5, color: "#666666" });

// Funzioni qualitative per curva liscia e curva rugosa
function cdSubcritical(u) {
  const r = Math.pow(10, u);
  return (24 / r) * (1 + 0.22 * Math.pow(r, 0.42) / (1 + Math.pow(1.2 / r, 2)))
    + 0.48 / (1 + Math.pow(150 / r, 1.3));
}

function cdSmooth(u) {
  const s = 1 / (1 + Math.exp(-(u - 5.45) / 0.032));
  const post = 0.10 * (1 + 0.85 * Math.pow(Math.max(0, (u - 5.55) / 0.75), 1.3));
  return (1 - s) * cdSubcritical(u) + s * post;
}

function cdRough(u) {
  const s = 1 / (1 + Math.exp(-(u - 4.55) / 0.065));
  const post = 0.20 + 0.12 * Math.pow(Math.max(0, (u - 4.75) / 1.55), 0.9);
  return (1 - s) * cdSubcritical(u) + s * post;
}

// Curva corpo liscio (blu scuro, 1.3 pt)
const smoothPts = linspace(-0.35, 6.32, 320).map((u) => [
  xOf(u),
  yOf(Math.log10(cdSmooth(u)))
]);
polyline(smoothPts, { stroke: "#1f4e8c", width: 1.3, join: "round", cap: "round" });

// Curva corpo rugoso / pallina da golf (verde, 1.2 pt)
const roughPts = linspace(4.15, 6.32, 180).map((u) => [
  xOf(u),
  yOf(Math.log10(cdRough(u)))
]);
polyline(roughPts, { stroke: "#2e6b3e", width: 1.2, join: "round", cap: "round" });

// Etichette curve
label("corpo liscio", xOf(3.15), yOf(Math.log10(0.55)) + 0.18, {
  anchor: "south",
  size: 8.5,
  color: "#1f4e8c"
});
label("#align(right)[corpo rugoso \\ (pallina da golf)]", xOf(4.35), yOf(Math.log10(0.20)), {
  anchor: "east",
  size: 8.2,
  color: "#2e6b3e"
});

// Freccia verticale caduta 0.5 -> 0.1
const y05 = yOf(Math.log10(0.5));
const y01 = yOf(Math.log10(0.1));
const xDrop = xOf(5.68);
line(xOf(5.28), y05, xDrop + 0.08, y05, { stroke: "#888888", width: 0.5, dash: "densely-dotted" });
line(xOf(5.58), y01, xDrop + 0.08, y01, { stroke: "#888888", width: 0.5, dash: "densely-dotted" });
line(xDrop, y05, xDrop, y01 + 0.14, { stroke: "#444444", width: 0.8 });
arrowHead(xDrop, y01, -90, 0.17, 0.06, "#444444");
label("$0.5 -> 0.1$", xDrop + 0.12, yOf(Math.log10(0.165))+1, {
  anchor: "west",
  size: 8.2,
  color: "#444449"
});

// Annotazioni regimi
label("regime subcritico", xRec - 0.35, y1 - 0.65, {
  anchor: "east",
  size: 8.5,
  color: "#666666"
});
label("#align(center)[regime \\ supercritico]", (xRec + x1) / 2, y1 - 0.65, {
  anchor: "center",
  size: 8.5,
  color: "#666666"
});
```)
