// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const S = 1.30;
const P = (y, z) => [y * S, z * S];

const axisCol = "#334155";
const fillCol = "#1d4ed8";
const paraCol = "#b91c1c";
const baseCol = "#15803d";
const sideCol = "#475569";

// riempimento regione sotto z = 1 + y^2 su [-1, 1]
const regPts = [P(-1, 0)];
for (const i of range(61)) {
  const y = lerp(-1, 1, i / 60);
  regPts.push(P(y, 1 + y * y));
}
regPts.push(P(1, 0));
polygon(regPts, { fill: "#dbeafe", fillOpacity: 0.55, stroke: null });

// tratteggio diagonale esatto nella regione
const m = 0.65;
for (const c of [-0.35, -0.03, 0.29, 0.61, 0.93, 1.25, 1.57, 1.89, 2.21, 2.53]) {
  const yStart = Math.max(-1, -c / m);
  if (yStart >= 1) continue;
  const disc = m * m - 4 * (1 - c);
  const segs = [];
  if (disc <= 0) {
    segs.push([yStart, 1]);
  } else {
    const sq = Math.sqrt(disc);
    const y1 = (m - sq) / 2;
    const y2 = (m + sq) / 2;
    if (yStart < y1) segs.push([yStart, Math.min(1, y1)]);
    const y2Start = Math.max(yStart, y2);
    if (y2Start < 1) segs.push([y2Start, 1]);
  }
  for (const [ya, yb] of segs) {
    if (yb - ya > 0.03) {
      line(P(ya, m * ya + c), P(yb, m * yb + c), {
        stroke: fillCol,
        width: 0.45,
        opacity: 0.45
      });
    }
  }
}

// assi y e z
arrow(P(-2.2, 0), P(3.0, 0), { width: 0.7, stroke: axisCol, headSize: 0.14 });
arrow(P(0, -0.6), P(0, 3.15), { width: 0.7, stroke: axisCol, headSize: 0.14 });

// bordi della regione e intervallo [-1, 1]
line(P(-1, 0), P(-1, 2), { stroke: sideCol, width: 1.0 });
line(P(1, 0), P(1, 2), { stroke: sideCol, width: 1.0 });
line(P(-1, 0), P(1, 0), { stroke: baseCol, width: 2.0 });

// tacche su asse y
line(P(-1, -0.08), P(-1, 0.08), { stroke: sideCol, width: 0.8 });
line(P(1, -0.08), P(1, 0.08), { stroke: sideCol, width: 0.8 });

// parabola z = 1 + y^2
parametric(
  y => P(y, 1 + y * y),
  -1.32,
  1.38,
  { samples: 120, stroke: paraCol, width: 1.15 }
);
circle(P(0, 1), 0.05, { fill: paraCol, stroke: null });

// etichette
label("$y$", P(3.0, 0), { anchor: "below-right", dx: 0.04, dy: -0.06, color: axisCol });
label("$z$", P(0, 3.15), { anchor: "above-right", dx: 0.08, dy: -0.02, color: axisCol });
label("$-1$", P(-1, -0.08), { anchor: "below-left", dx: -0.02, dy: -0.06, color: sideCol });
label("$1$", P(1, -0.08), { anchor: "below-right", dx: 0.02, dy: -0.06, color: sideCol });
label("$1$", P(0, 1), { anchor: "below-right", dx: 0.06, dy: -0.04, color: paraCol });
label("$z = 1 + y^2$", P(1.38, 1 + 1.38 * 1.38), { anchor: "right", dx: 0.10, color: paraCol });
```)