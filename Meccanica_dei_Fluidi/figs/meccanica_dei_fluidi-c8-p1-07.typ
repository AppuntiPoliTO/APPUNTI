// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const x0 = 1.2;
const y0 = 0.9;
const xAxisEnd = 10.2;
const yAxisEnd = 5.3;
const xCurveEnd = 9.8;
const yP = 2.7;

const xStab = 2.1;
const xInstab = 5.4;
const xPeak = 3.2;
const yPeak = 3.4;

const cAxis = "#000000";
const cPrandtl = "#8c3824";
const cBern = "#1f4e8c";
const cWeight = "#2e6b3e";
const cProj = "#666666";

const arrowHead = (x, y, angle, color) => {
  const len = 0.14;
  const hw = 0.045;
  const c = Math.cos(angle);
  const s = Math.sin(angle);
  const bx = x - len * c;
  const by = y - len * s;
  polygon(
    [
      [x, y],
      [bx - hw * s, by + hw * c],
      [bx + hw * s, by - hw * c],
    ],
    { fill: color, stroke: null }
  );
};

const drawArrow = (x1, y1, x2, y2, color, width) => {
  const dx = x2 - x1;
  const dy = y2 - y1;
  const dist = Math.hypot(dx, dy);
  if (dist < 1e-4) return;
  const ang = Math.atan2(dy, dx);
  const shorten = Math.min(0.11, dist * 0.5);
  line(x1, y1, x2 - shorten * Math.cos(ang), y2 - shorten * Math.sin(ang), {
    stroke: color,
    width,
  });
  arrowHead(x2, y2, ang, color);
};

// assi
drawArrow(x0, y0, xAxisEnd, y0, cAxis, 1);
drawArrow(x0, y0, x0, yAxisEnd, cAxis, 1);

// proiezioni verticali dei punti di equilibrio
line(xStab, yP, xStab, y0, { stroke: cProj, width: 0.5, dash: "dashed" });
line(xInstab, yP, xInstab, y0, { stroke: cProj, width: 0.5, dash: "dashed" });

// retta forza peso P
line(x0, yP, xCurveEnd, yP, { stroke: cWeight, width: 0.9 });

// soluzione inviscida di Bernoulli: passa per (1.7, 5.1) e (5.4, 2.7), asintotica a y = 0.9
const xB0 = 1.7;
const yB0 = 5.1;
const kB = Math.log((yB0 - y0) / (yP - y0)) / (xInstab - xB0);
const yBern = (x) => y0 + (yB0 - y0) * Math.exp(-kB * (x - xB0));
const dyBernAtInstab = -kB * (yP - y0);

// soluzione viscosa di Prandtl: (1.2, 0.9) -> (2.1, 2.7) -> massimo (3.2, 3.4) -> tangente a Bernoulli in (5.4, 2.7)
const uStab = (xPeak - xStab) / (xPeak - x0);
const rhs1 = yPeak - y0;
const rhs2 = (yPeak - yP) / (uStab * uStab);
const b1 = (rhs1 - rhs2) / (1 - uStab);
const a1 = rhs1 - b1;

const dx2 = xInstab - xPeak;
const dyEnd = dyBernAtInstab * dx2;
const d2 = dyEnd - 2 * (yP - yPeak);
const c2 = yP - yPeak - d2;

const yPrandtl = (x) => {
  if (x <= xPeak) {
    const u = (xPeak - x) / (xPeak - x0);
    return yPeak - a1 * u * u - b1 * u * u * u;
  }
  if (x <= xInstab) {
    const s = (x - xPeak) / dx2;
    return yPeak + c2 * s * s + d2 * s * s * s;
  }
  return yBern(x);
};

// curva Prandtl (continua) e curva Bernoulli (tratteggiata)
const ptsPrandtl = linspace(x0, xCurveEnd, 140).map((x) => [x, yPrandtl(x)]);
polyline(ptsPrandtl, { stroke: cPrandtl, width: 1 });

const ptsBern = linspace(xB0, xCurveEnd, 120).map((x) => [x, yBern(x)]);
polyline(ptsBern, { stroke: cBern, width: 0.9, dash: "dashed" });

// frecce di richiamo attorno all'equilibrio stabile
const yRestore = 2.52;
drawArrow(1.52, yRestore, 1.97, yRestore, cWeight, 0.9);
drawArrow(2.68, yRestore, 2.23, yRestore, cWeight, 0.9);

// punti di equilibrio
circle(xStab, yP, 0.075, { fill: cAxis, stroke: null });
circle(xInstab, yP, 0.075, { fill: cAxis, stroke: null });

// etichette
label("$h$", xAxisEnd, y0 - 0.18, { anchor: "north", size: 9, color: cAxis });
label("$F_L$", x0 - 0.18, yAxisEnd, { anchor: "east", size: 9, color: cAxis });
label("$P$", 9.2, yP + 0.22, { anchor: "south", size: 9, color: cWeight });
label("Bernoulli", 2.25, 4.9, { anchor: "west", size: 9, color: cBern });
label("Prandtl", 3.35, 3.05, { anchor: "center", size: 9, color: cPrandtl });
label("eq. stabile", 2.28, 2.1, { anchor: "west", size: 9, color: cAxis });
label("eq. instabile", 5.65, 3.05, { anchor: "west", size: 9, color: cAxis });
```)
