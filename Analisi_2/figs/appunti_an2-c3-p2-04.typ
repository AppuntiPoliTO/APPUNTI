// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const S = 1.35;
const pt = (x, y) => [x * S, y * S];

// Pannello sinistro: costruzione geometrica di D
group(() => {
  axes(-1.45 * S, 1.75 * S, -0.55 * S, 2.25 * S, {
    xStep: false,
    yStep: false,
    stroke: "#4b5563",
    width: 0.65,
    headSize: 0.13
  });

  const xsArc = linspace(0, 1, 80);
  polygon([pt(-1, 0), pt(0, 1), ...xsArc.map(x => pt(x, Math.sqrt(1 - x * x)))], {
    fill: "#2563eb20",
    stroke: null
  });

  // Tratteggi di costruzione
  for (const y of [0.2, 0.4, 0.6, 0.8]) {
    const x = Math.sqrt(1 - y * y);
    line(pt(-x, y), pt(x, y), { stroke: "#475569", width: 0.38, opacity: 0.5 });
  }
  for (const x of [-0.75, -0.5, -0.25, 0.25, 0.5, 0.75]) {
    line(pt(x, -0.32), pt(x, Math.sqrt(1 - x * x)), {
      stroke: "#475569",
      width: 0.38,
      opacity: 0.5
    });
  }

  // Semicirconferenza e retta y = x + 1
  arc(0, 0, S, 0, 180, { stroke: "#1d4ed8", width: 0.85 });
  line(pt(-1.4, -0.4), pt(1.15, 2.15), { stroke: "#1d4ed8", width: 0.9 });

  // Contorno evidenziato di D
  line(pt(-1, 0), pt(0, 1), { stroke: "#1e3a8a", width: 1.2 });
  arc(0, 0, S, 0, 90, { stroke: "#1e3a8a", width: 1.2 });
  line(pt(-1, 0), pt(1, 0), { stroke: "#1e3a8a", width: 1.2 });

  label("$1$", pt(0, 1), { anchor: "above-right", dx: 0.06, dy: 0.36 });
  label("$y = x + 1$", pt(1.15, 2.15), { anchor: "right", dx: 0.08, dy: 0.04 });
});

// Pannello destro: dominio D risultante
group(() => {
  translate(5.0, 0);

  axes(-1.35 * S, 1.45 * S, -0.55 * S, 1.45 * S, {
    xStep: false,
    yStep: false,
    stroke: "#4b5563",
    width: 0.65,
    headSize: 0.13
  });

  const xsArc = linspace(0, 1, 80);
  polygon([pt(-1, 0), pt(0, 1), ...xsArc.map(x => pt(x, Math.sqrt(1 - x * x)))], {
    fill: "#2563eb20",
    stroke: null
  });

  line(pt(-1, 0), pt(0, 1), { stroke: "#1e3a8a", width: 1.2 });
  arc(0, 0, S, 0, 90, { stroke: "#1e3a8a", width: 1.2 });
  line(pt(-1, 0), pt(1, 0), { stroke: "#1e3a8a", width: 1.2 });

  // Frecce verso i due sotto-intervalli di base
  const pA1 = pt(-0.38, 0);
  arrow(vadd(pA1, polar(0.72, 225)), vadd(pA1, polar(0.12, 225)), {
    stroke: "#1f2937",
    width: 0.65,
    headSize: 0.13
  });
  const pA2 = pt(0.55, 0);
  arrow(vadd(pA2, polar(0.72, 232)), vadd(pA2, polar(0.12, 232)), {
    stroke: "#1f2937",
    width: 0.65,
    headSize: 0.13
  });

  label("$1$", pt(0, 1), { anchor: "above-right", dx: 0.08, dy: 0.05 });
  label("$1$", pt(1, 0), { anchor: "below", dy: -0.1 });
  label("$D$", polar(S, 45), { anchor: "above-right", dx: 0.14, dy: 0.1 });
});
```)
