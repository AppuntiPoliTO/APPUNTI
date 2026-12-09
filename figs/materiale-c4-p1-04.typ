// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
// Due pannelli affiancati: (a) mensola con P, (b) mensola con q
const ST_BAR = { stroke: "black", width: 1.5 };
const ST_WALL = { stroke: "black", width: 1.0 };
const ST_HATCH = { stroke: "#334155", width: 0.55 };
const ST_LOAD = { stroke: "#8c3824", width: 1.15, headSize: 0.15, headAngle: 22 };
const ST_AXIS = { stroke: "#475569", width: 0.65 };
const ST_DIAG_T = { stroke: "#2e6b3e", width: 1.2, fill: "#e6f4ea" };
const ST_DIAG_M = { stroke: "#1f4e8c", width: 1.2, fill: "#d0e1f9" };

function drawCantilever(x0, x1, y) {
  line(x0, y, x1, y, ST_BAR);
  line(x0, y - 0.34, x0, y + 0.34, ST_WALL);
  for (let i = 0; i <= 5; i++) {
    const yy = y - 0.34 + 0.68 * (i / 5);
    line(x0, yy, x0 - 0.14, yy - 0.10, ST_HATCH);
  }
}

// --- PANNELLO (a): Mensola con carico concentrato P ---
const xa0 = -5.4, xa1 = -1.6;
const ySch = 1.65, yT = 0.05, yM = -1.55;

drawCantilever(xa0, xa1, ySch);
arrow([xa1, ySch + 0.72], [xa1, ySch + 0.04], ST_LOAD);
label("$P$", [xa1 + 0.25, ySch + 0.48], { anchor: "center", size: 9.5, color: "#8c3824" });
label("$A$", [xa0 - 0.24, ySch + 0.28], { anchor: "center", size: 9 });
label("(a) Carico concentrato $P$", [(xa0 + xa1) / 2, ySch + 0.85], { anchor: "center", size: 9.2 });

// Diagramma T = +P costante
polygon([[xa0, yT], [xa0, yT + 0.55], [xa1, yT + 0.55], [xa1, yT]], ST_DIAG_T);
line(xa0, yT, xa1, yT, ST_AXIS);
label("$T$", [xa0 - 0.38, yT + 0.25], { anchor: "center", size: 9.5, color: "#2e6b3e" });
label("$+P$", [(xa0 + xa1) / 2, yT + 0.76], { anchor: "center", size: 8.8, color: "#2e6b3e" });

// Diagramma Mf lineare da -Pl (sopra, fibre superiori tese) a 0
polygon([[xa0, yM], [xa0, yM + 0.85], [xa1, yM]], ST_DIAG_M);
line(xa0, yM, xa1, yM, ST_AXIS);
label("$M_f$", [xa0 - 0.42, yM + 0.35], { anchor: "center", size: 9.5, color: "#1f4e8c" });
label("$-P l$", [xa0 + 0.35, yM + 1.00], { anchor: "center", size: 8.8, color: "#1f4e8c" });
label("$0$", [xa1 + 0.16, yM + 0.14], { anchor: "center", size: 8.5, color: "#1f4e8c" });

// --- PANNELLO (b): Mensola con carico distribuito q ---
const xb0 = 1.4, xb1 = 5.2;

drawCantilever(xb0, xb1, ySch);
line(xb0, ySch + 0.52, xb1, ySch + 0.52, { stroke: "#8c3824", width: 1.0 });
for (let i = 0; i <= 6; i++) {
  const xx = xb0 + (xb1 - xb0) * (i / 6);
  arrow([xx, ySch + 0.52], [xx, ySch + 0.04], { stroke: "#8c3824", width: 0.8, headSize: 0.11, headAngle: 22 });
}
label("$q$", [(xb0 + xb1) / 2, ySch + 0.74], { anchor: "center", size: 9.5, color: "#8c3824" });
label("$A$", [xb0 - 0.24, ySch + 0.28], { anchor: "center", size: 9 });
label("(b) Carico distribuito $q$", [(xb0 + xb1) / 2, ySch + 1.12], { anchor: "center", size: 9.2 });

// Diagramma T lineare da +ql a 0
polygon([[xb0, yT], [xb0, yT + 0.65], [xb1, yT]], ST_DIAG_T);
line(xb0, yT, xb1, yT, ST_AXIS);
label("$T$", [xb0 - 0.38, yT + 0.28], { anchor: "center", size: 9.5, color: "#2e6b3e" });
label("$+q l$", [xb0 + 0.35, yT + 0.80], { anchor: "center", size: 8.8, color: "#2e6b3e" });
label("$0$", [xb1 + 0.16, yT + 0.14], { anchor: "center", size: 8.5, color: "#2e6b3e" });

// Diagramma Mf parabolico (convessità verso il basso => concavo sopra) da -ql^2/2 a 0 con tangente orizzontale in xb1
const mPts = [[xb0, yM]];
const Nm = 24;
for (let i = 0; i <= Nm; i++) {
  const u = i / Nm;
  const xx = xb0 + u * (xb1 - xb0);
  const yy = yM + 0.85 * Math.pow(1 - u, 2);
  mPts.push([xx, yy]);
}
polygon(mPts, ST_DIAG_M);
line(xb0, yM, xb1, yM, ST_AXIS);
label("$M_f$", [xb0 - 0.42, yM + 0.35], { anchor: "center", size: 9.5, color: "#1f4e8c" });
label("$- q l^2 / 2$", [xb0 + 0.55, yM + 1.02], { anchor: "center", size: 8.8, color: "#1f4e8c" });
label("$0$", [xb1 + 0.16, yM + 0.14], { anchor: "center", size: 8.5, color: "#1f4e8c" });
```)
