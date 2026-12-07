// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Colori e costanti di stile
const BLUE = "#1f4e8c";
const AUX = "#666666";

function arrowHead(x, y, angRad, len, wid, color) {
  const ux = Math.cos(angRad), uy = Math.sin(angRad);
  const nx = -uy, ny = ux;
  const bx = x - len * ux, by = y - len * uy;
  polygon([
    [x, y],
    [bx + (wid / 2) * nx, by + (wid / 2) * ny],
    [bx - (wid / 2) * nx, by - (wid / 2) * ny]
  ], { fill: color, stroke: null });
}

// ============================================================
// Grafico log-log C_D vs Re_D
// ============================================================
const px0 = 1.15, px1 = 7.35;
const py0 = 0.95, py1 = 6.15;
const pw = px1 - px0, ph = py1 - py0;
const lxMin = -2, lxMax = 2;
const lyMin = -1, lyMax = 4;

const xMap = (re) => px0 + ((Math.log10(re) - lxMin) / (lxMax - lxMin)) * pw;
const yMap = (cd) => py0 + ((Math.log10(cd) - lyMin) / (lyMax - lyMin)) * ph;

// Assi principali
style({ stroke: "black", width: 0.85, cap: "round" });
line(px0, py0, px1 + 0.35, py0);
line(px0, py0, px0, py1 + 0.35);
arrowHead(px1 + 0.38, py0, 0, 0.16, 0.09, "black");
arrowHead(px0, py1 + 0.38, Math.PI / 2, 0.16, 0.09, "black");

// Tacche asse orizzontale (Re_D)
for (let e = lxMin; e <= lxMax; e++) {
  const x = xMap(Math.pow(10, e));
  line(x, py0, x, py0 - 0.10, { width: 0.7 });
  const expStr = e < 0 ? `(${e})` : `${e}`;
  label(`$10^${expStr}$`, x, py0 - 0.16, { anchor: "north", size: 8.5 });
  if (e < lxMax) {
    for (let m = 2; m <= 9; m++) {
      const xm = xMap(m * Math.pow(10, e));
      line(xm, py0, xm, py0 - 0.055, { width: 0.45 });
    }
  }
}

// Tacche asse verticale (C_D)
for (let e = lyMin; e <= lyMax; e++) {
  const y = yMap(Math.pow(10, e));
  line(px0, y, px0 - 0.10, y, { width: 0.7 });
  const expStr = e < 0 ? `(${e})` : `${e}`;
  label(`$10^${expStr}$`, px0 - 0.16, y, { anchor: "east", size: 8.5 });
  if (e < lyMax) {
    for (let m = 2; m <= 9; m++) {
      const ym = yMap(m * Math.pow(10, e));
      line(px0, ym, px0 - 0.055, ym, { width: 0.45 });
    }
  }
}

// Etichette assi
label('$"Re"_D$', (px0 + px1) / 2, py0 - 0.62, { anchor: "north", size: 10 });
label("$C_D$", px0 - 0.12, py1 + 0.45, { anchor: "south", size: 10 });

// Linea verticale ausiliaria Re_D = 1
const xRe1 = xMap(1);
line(xRe1, py0, xRe1, py1 - 0.10, { stroke: AUX, width: 0.65, dash: "dashed" });
label('$"Re"_D = 1$', xRe1, py1 - 0.02, { anchor: "south", size: 8.5, color: AUX });

// Retta di Stokes 24 / Re_D (pendenza -1)
const stokesPts = [
  [xMap(0.01), yMap(24 / 0.01)],
  [xMap(100), yMap(24 / 100)]
];
polyline(stokesPts, { stroke: AUX, width: 0.8, dash: "dashed" });

// Curva reale C_D(Re_D) (Schiller-Naumann)
const cdReal = (re) => (24 / re) * (1 + 0.15 * Math.pow(re, 0.687));
const curvePts = linspace(lxMin, lxMax, 160).map((lx) => {
  const re = Math.pow(10, lx);
  return [xMap(re), yMap(cdReal(re))];
});
polyline(curvePts, { stroke: BLUE, width: 1.35, join: "round" });

// Etichetta retta di Stokes con richiamo
const stokesTarget = [xMap(16), yMap(24 / 16)];
line(5.55, 1.62, stokesTarget[0] - 0.05, stokesTarget[1] - 0.06, { stroke: AUX, width: 0.45 });
label('$24 / "Re"_D$ (Stokes)', 5.50, 1.56, { anchor: "north", size: 8.5, color: AUX });

// Evidenziazione del distacco attorno a Re_D ≈ 2–3
const detRe = 2.5;
const detX = xMap(detRe), detY = yMap(cdReal(detRe));
circle(detX, detY, 0.055, { fill: BLUE, stroke: "white", width: 0.5 });
line(5.78, 3.92, detX + 0.08, detY + 0.09, { stroke: BLUE, width: 0.5 });
arrowHead(detX + 0.07, detY + 0.08, Math.atan2(detY + 0.08 - 3.92, detX + 0.07 - 5.78), 0.11, 0.06, BLUE);
label('Distacco ($"Re"_D approx 2 "–" 3$)', 5.85, 3.98, { anchor: "south", size: 8.2, color: BLUE });
```)
