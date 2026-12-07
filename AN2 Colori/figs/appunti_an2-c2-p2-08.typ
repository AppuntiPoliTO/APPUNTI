// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const cx = -1.85;
const cy = 0.75;
const S = 1.55;
const zScale = 0.72;

const ct = Math.cos(rad(-28));
const st = Math.sin(rad(-28));
const ca = Math.cos(rad(22));
const sa = Math.sin(rad(22));

function surfPt(u, v) {
  const X = u * Math.sqrt(1 - (v * v) / 2);
  const Y = v * Math.sqrt(1 - (u * u) / 2);
  const Z = zScale * (u * u - v * v);
  const xc = X * ct - Y * st;
  const yd = X * st + Y * ct;
  const zs = Z * ca + yd * sa;
  return { p: [cx + S * xc, cy + S * zs], yd, X, Y, Z };
}

function shadeColor(Z, X, Y) {
  const t = clamp((Z / zScale + 1) / 2, 0, 1);
  const c0 = [184, 86, 43];
  const c1 = [244, 200, 103];
  const c2 = [154, 209, 230];
  let rgb;
  if (t < 0.5) {
    const k = t * 2;
    rgb = [lerp(c0[0], c1[0], k), lerp(c0[1], c1[1], k), lerp(c0[2], c1[2], k)];
  } else {
    const k = (t - 0.5) * 2;
    rgb = [lerp(c1[0], c2[0], k), lerp(c1[1], c2[1], k), lerp(c1[2], c2[2], k)];
  }
  const nx = -2 * zScale * X;
  const ny = 2 * zScale * Y;
  const nz = 1;
  const nLen = Math.hypot(nx, ny, nz);
  const lx = -0.45, ly = -0.45, lz = 0.77;
  const dot = Math.max(0, (nx * lx + ny * ly + nz * lz) / nLen);
  const light = 0.74 + 0.26 * dot;
  return rgb.map(v => Math.round(clamp(v * light, 0, 255)));
}

function makePatch(uvs) {
  const pts = uvs.map(([u, v]) => surfPt(u, v));
  const n = pts.length;
  const ydAvg = pts.reduce((s, q) => s + q.yd, 0) / n;
  const zAvg = pts.reduce((s, q) => s + q.Z, 0) / n;
  const xAvg = pts.reduce((s, q) => s + q.X, 0) / n;
  const yAvg = pts.reduce((s, q) => s + q.Y, 0) / n;
  return {
    poly: pts.map(q => q.p),
    ydAvg,
    zAvg,
    color: shadeColor(zAvg, xAvg, yAvg),
  };
}

const N = 18;
const lowerPatches = [];
const upperPatches = [];

for (let i = 0; i < N; i++) {
  const u0 = -1 + (2 * i) / N;
  const u1 = -1 + (2 * (i + 1)) / N;
  for (let j = 0; j < N; j++) {
    const v0 = -1 + (2 * j) / N;
    const v1 = -1 + (2 * (j + 1)) / N;
    let cells;
    if (i === j) {
      cells = [
        [[u0, v0], [u1, v0], [u1, v1]],
        [[u0, v0], [u1, v1], [u0, v1]],
      ];
    } else if (i + j === N - 1) {
      cells = [
        [[u0, v0], [u1, v0], [u0, v1]],
        [[u1, v0], [u1, v1], [u0, v1]],
      ];
    } else {
      cells = [[[u0, v0], [u1, v0], [u1, v1], [u0, v1]]];
    }
    for (const c of cells) {
      const patch = makePatch(c);
      if (patch.zAvg < 0) lowerPatches.push(patch);
      else upperPatches.push(patch);
    }
  }
}

lowerPatches.sort((a, b) => b.ydAvg - a.ydAvg);
upperPatches.sort((a, b) => b.ydAvg - a.ydAvg);

for (const p of lowerPatches) {
  polygon(p.poly, { fill: p.color, stroke: "#222222", width: 0.35, join: "round" });
}

parametric(v => surfPt(0, v).p, -0.78, 0.78, {
  samples: 80,
  stroke: "#1d4ed8",
  width: 1.5,
});

function planePt(xc, yd) {
  return [cx + S * xc, cy + S * yd * sa];
}

polygon(
  [
    planePt(-1.75, -1.15),
    planePt(1.05, -1.15),
    planePt(1.75, 1.15),
    planePt(-1.05, 1.15),
  ],
  {
    stroke: "#15803d",
    width: 0.9,
    fill: "#dcfce7",
    fillOpacity: 0.36,
  }
);

for (const p of upperPatches) {
  polygon(p.poly, { fill: p.color, stroke: "#334155", width: 0.35, join: "round" });
}

parametric(u => surfPt(u, 0).p, -0.78, 0.78, {
  samples: 80,
  stroke: "#b91c1c",
  width: 1.5,
});

const saddlePt = surfPt(0, 0).p;
const p0 = [saddlePt[0], -1.70];

line(saddlePt, p0, { stroke: "#475569", width: 0.85, dash: "dashed" });
circle(saddlePt, 0.068, { fill: "#475569", stroke: "white", width: 0.5 });

arrow(vadd(p0, [-0.68, 0]), vadd(p0, [0.68, 0]), {
  head: "both",
  headSize: 0.12,
  stroke: "#b91c1c",
  width: 0.9,
});
arrow(vadd(p0, polar(0.55, 215)), vadd(p0, polar(0.55, 35)), {
  head: "both",
  headSize: 0.12,
  stroke: "#1d4ed8",
  width: 0.9,
});
circle(p0, 0.06, { fill: "#475569", stroke: null });
label("$P_0$", p0, { anchor: "below-right", dx: 0.05, dy: -0.10, color: "#475569" });

const col = [2.75, 0.15];

path({ stroke: "#334155", width: 0.95 })
  .moveTo(1.20, 0.45)
  .curveTo(1.32, 0.82, 1.42, 1.02, 1.52, 1.02)
  .curveTo(1.60, 1.02, 1.64, 0.84, 1.72, 0.84)
  .curveTo(1.85, 0.84, 2.02, 1.35, 2.20, 1.35)
  .curveTo(2.42, 1.35, 2.52, 0.15, col[0], col[1])
  .curveTo(3.00, 0.15, 3.50, 1.12, 3.90, 1.12)
  .curveTo(4.20, 1.12, 4.42, 0.65, 4.60, 0.15);

path({ stroke: "#b91c1c", width: 1.55 })
  .moveTo(2.46, 0.68)
  .curveTo(2.55, 0.32, 2.62, 0.15, col[0], col[1])
  .curveTo(2.90, 0.15, 3.04, 0.34, 3.18, 0.54);

path({ stroke: "#15803d", width: 1.05 })
  .moveTo(col[0], col[1])
  .curveTo(2.55, 0.05, 2.38, -0.05, 2.55, -0.18)
  .curveTo(2.75, -0.32, 2.95, -0.38, 2.68, -0.55)
  .curveTo(2.42, -0.72, 2.32, -0.78, 2.62, -0.95)
  .curveTo(2.85, -1.08, 2.25, -1.25, 1.85, -1.35);

path({ stroke: "#1d4ed8", width: 0.95, dash: "dashed" })
  .moveTo(col[0], col[1])
  .curveTo(3.05, 0.12, 3.35, 0.02, 3.22, -0.12)
  .curveTo(3.10, -0.25, 3.55, -0.30, 3.45, -0.45)
  .curveTo(3.35, -0.58, 3.72, -0.62, 3.85, -0.72);

circle(col, 0.068, { fill: "#475569", stroke: "white", width: 0.5 });
```)
