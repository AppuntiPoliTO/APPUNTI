// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const uMax = 1.32;
const omega = (2 * Math.PI) / 1.25;
const f = (u) => 0.40 + 0.90 * Math.exp(-(u * u) / 0.55);
const g = (u) => f(u) * Math.cos(omega * u);

const y0 = 1.6;
const cx1 = 1.6;
const cx2 = 5.3;

// grafico sinistro: f
group(() => {
  translate(cx1, y0);
  axes(-1.55, 1.55, -0.55, 1.65, {
    xStep: false,
    yStep: false,
    headSize: 0.11,
    stroke: "#475569",
    width: 0.6,
  });
  const curveL = plot(f, -uMax, uMax, {
    stroke: "#1d4ed8",
    width: 1.0,
    samples: 160,
  });
  label("$f$", [0.65, f(0.65)], {
    anchor: "above-right",
    dx: 0.1,
    dy: 0.18,
    color: "#1d4ed8",
  });
});

// grafico destro: inviluppi e f(x) cos x
group(() => {
  translate(cx2, y0);
  axes(-1.55, 1.55, -1.50, 1.65, {
    xStep: false,
    yStep: false,
    headSize: 0.11,
    stroke: "#475569",
    width: 0.6,
  });

  // poligono dei lobi tra g(u) e l'asse x
  const us = linspace(-uMax, uMax, 240);
  const polyPts = [[-uMax, 0]];
  for (const u of us) {
    polyPts.push([u, g(u)]);
  }
  polyPts.push([uMax, 0]);

  polygon(polyPts, {
    fill: "#3b82f6",
    fillOpacity: 0.08,
    stroke: null,
    fillRule: "evenodd",
  });

  // tratteggio diagonale dei lobi
  const alpha = rad(-45);
  const nx = Math.cos(alpha), ny = Math.sin(alpha);
  const tx = -ny, ty = nx;
  for (let d = -2.0; d <= 2.0; d += 0.13) {
    const hits = [];
    for (let i = 0; i < polyPts.length; i++) {
      const p1 = polyPts[i];
      const p2 = polyPts[(i + 1) % polyPts.length];
      const d1 = p1[0] * nx + p1[1] * ny;
      const d2 = p2[0] * nx + p2[1] * ny;
      if ((d1 <= d && d < d2) || (d2 <= d && d < d1)) {
        const s = (d - d1) / (d2 - d1);
        const x = p1[0] + s * (p2[0] - p1[0]);
        const y = p1[1] + s * (p2[1] - p1[1]);
        hits.push(x * tx + y * ty);
      }
    }
    hits.sort((a, b) => a - b);
    for (let k = 0; k + 1 < hits.length; k += 2) {
      const t1 = hits[k], t2 = hits[k + 1];
      line(
        [d * nx + t1 * tx, d * ny + t1 * ty],
        [d * nx + t2 * tx, d * ny + t2 * ty],
        { stroke: "#2563eb", width: 0.45, opacity: 0.75 }
      );
    }
  }

  // inviluppi superiore e inferiore
  plot(f, -uMax, uMax, { stroke: "#3b82f6", width: 0.65, samples: 160 });
  plot((u) => -f(u), -uMax, uMax, { stroke: "#3b82f6", width: 0.65, samples: 160 });

  // curva oscillante e chiusure verticali agli estremi
  plot(g, -uMax, uMax, { stroke: "#1d4ed8", width: 1.0, samples: 240 });
  line([-uMax, 0], [-uMax, g(-uMax)], { stroke: "#1d4ed8", width: 0.8 });
  line([uMax, 0], [uMax, g(uMax)], { stroke: "#1d4ed8", width: 0.8 });

  // richiamo ed etichetta
  const ptrStart = [1.15, 0.22];
  const ptrEnd = [1.82, 0.30];
  line(ptrStart, ptrEnd, { stroke: "#1d4ed8", width: 0.6 });
  label("$f(x) cos x$", ptrEnd, {
    anchor: "right",
    dx: 0.06,
    color: "#1d4ed8",
  });
});
```)
