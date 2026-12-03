// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const O = [3.0, 1.8];
const R = 1.65;
const H = 2.35;
const ry = 0.50;
const Apex = [O[0], O[1] + H];

// disco di base D
ellipse(O[0], O[1], R, ry, {
  fill: "#bfdbfe",
  fillOpacity: 0.72,
  stroke: null,
});

const hatchAngle = 25;
for (const d of [-0.82, -0.58, -0.34, -0.10, 0.14, 0.38, 0.62, 0.82]) {
  const halfLen = Math.sqrt(1 - d * d);
  const centerUV = polar(d, hatchAngle + 90);
  const offsetUV = polar(halfLen, hatchAngle);
  const uv1 = vsub(centerUV, offsetUV);
  const uv2 = vadd(centerUV, offsetUV);
  line(
    [O[0] + R * uv1[0], O[1] + ry * uv1[1]],
    [O[0] + R * uv2[0], O[1] + ry * uv2[1]],
    { stroke: "#3b82f6", width: 0.55, opacity: 0.85 }
  );
}

// contorno tratteggiato posteriore e solido anteriore di D
parametric(
  (deg) => [O[0] + polar(R, deg)[0], O[1] + polar(ry, deg)[1]],
  0,
  180,
  { samples: 80, stroke: "#1d4ed8", width: 0.75, dash: "dashed" }
);
parametric(
  (deg) => [O[0] + polar(R, deg)[0], O[1] + polar(ry, deg)[1]],
  180,
  360,
  { samples: 80, stroke: "#1d4ed8", width: 0.95 }
);

// tratti interni nascosti degli assi coordinati
const xDir = polar(1, 222);
const sExit = 1 / Math.sqrt((xDir[0] / R) ** 2 + (xDir[1] / ry) ** 2);
const xRim = vadd(O, vmul(xDir, sExit));
const yRim = [O[0] + R, O[1]];

line(O, xRim, { stroke: "#1e3a8a", width: 0.65, dash: "dashed" });
line(O, yRim, { stroke: "#1e3a8a", width: 0.65, dash: "dashed" });
line(O, Apex, { stroke: "#1e3a8a", width: 0.65, dash: "dashed" });

// superficie del paraboloide z = 1 - x^2 - y^2
parametric(
  (t) => {
    if (t <= 1) {
      const u = lerp(-1, 1, t);
      return [O[0] + u * R, O[1] + H * (1 - u * u)];
    }
    const deg = lerp(360, 180, t - 1);
    return [O[0] + polar(R, deg)[0], O[1] + polar(ry, deg)[1]];
  },
  0,
  2,
  {
    samples: 180,
    closed: true,
    fill: linearGradient(["#dbeafe", "#eff6ff", "#93c5fd"], { angle: 0 }),
    fillOpacity: 0.45,
    stroke: null,
  }
);

// curve di livello sulla superficie anteriore
for (const f of [0.20, 0.37, 0.54, 0.71, 0.86]) {
  const rk = R * Math.sqrt(1 - f);
  const ryk = ry * Math.sqrt(1 - f);
  const yk = O[1] + H * f;
  parametric(
    (deg) => [O[0] + polar(rk, deg)[0], yk + polar(ryk, deg)[1]],
    180,
    360,
    { samples: 60, stroke: "#2563eb", width: 0.55 }
  );
}

// profilo esterno del paraboloide
parametric((u) => [O[0] + u * R, O[1] + H * (1 - u * u)], -1, 1, {
  samples: 120,
  stroke: "#1d4ed8",
  width: 0.95,
});

// tratti esterni visibili degli assi coordinati
const xEnd = vadd(O, vmul(xDir, 3.0));
const yEnd = vadd(O, [3.1, 0]);
const zEnd = vadd(O, [0, 3.25]);

arrow(xRim, xEnd, { stroke: "#1e3a8a", width: 0.85, headSize: 0.14 });
arrow(yRim, yEnd, { stroke: "#1e3a8a", width: 0.85, headSize: 0.14 });
arrow(Apex, zEnd, { stroke: "#1e3a8a", width: 0.85, headSize: 0.14 });

// vertice a quota 1
circle(Apex, 0.045, { fill: "#1e3a8a", stroke: null });
label("$1$", Apex, { anchor: "above-right", dx: 0.08, dy: 0.04 });

// richiami ed etichette
const surfAnchor = [O[0] + 0.52 * R, O[1] + 0.62 * H];
const surfEnd = [O[0] + 1.95, O[1] + 0.78 * H];
bezier(surfAnchor[0], surfAnchor[1], 4.35, 3.55, surfEnd[0], surfEnd[1], {
  stroke: "#1e3a8a",
  width: 0.65,
});
label("$z = 1 - x^2 - y^2$", surfEnd, { anchor: "right", dx: 0.08 });

const diskAnchor = [O[0] + 0.35 * R, O[1] - 0.52 * ry];
const diskEnd = [O[0] + 1.95, O[1] - 0.72];
bezier(diskAnchor[0], diskAnchor[1], 3.82, 1.05, diskEnd[0], diskEnd[1], {
  stroke: "#1e3a8a",
  width: 0.65,
});
label("$D$", diskEnd, { anchor: "right", dx: 0.08 });
```)
