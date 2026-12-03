// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 2.1;
const sinEps = 0.28;
const cosEps = Math.sqrt(1 - sinEps * sinEps);
const b = R * sinEps;

const z0 = 0.66 * R;
const r0 = Math.sqrt(R * R - z0 * z0);
const b0 = r0 * sinEps;
const yc = z0 * cosEps;
const yNorth = R * cosEps;

const xAngle = 222;
const tExit = 1 / Math.sqrt(
  Math.pow(Math.cos(rad(xAngle)) / R, 2) +
  Math.pow(Math.sin(rad(xAngle)) / b, 2)
);
const pXExit = polar(tExit, xAngle);
const pXTip = polar(3.5, xAngle);
const pYTip = [3.3, 0];
const pZTip = [0, 3.1];

function hatchEllipse(cx, cy, rx, ry, angleDeg, strokeColor, nLines) {
  const m = Math.tan(rad(angleDeg));
  const cMax = Math.sqrt(rx * rx * m * m + ry * ry);
  for (const c of linspace(-cMax, cMax, nLines + 2).slice(1, -1)) {
    const A = 1 / (rx * rx) + (m * m) / (ry * ry);
    const B = (2 * m * c) / (ry * ry);
    const C = (c * c) / (ry * ry) - 1;
    const disc = B * B - 4 * A * C;
    if (disc > 1e-6) {
      const u1 = (-B - Math.sqrt(disc)) / (2 * A);
      const u2 = (-B + Math.sqrt(disc)) / (2 * A);
      line([cx + u1, cy + m * u1 + c], [cx + u2, cy + m * u2 + c], {
        stroke: strokeColor,
        width: 0.45,
        opacity: 0.72
      });
    }
  }
}

// outer base circle
parametric(t => [R * Math.cos(t), b * Math.sin(t)], 0, Math.PI, {
  samples: 80,
  stroke: "#1f4e79",
  width: 0.75,
  dash: "dashed"
});
parametric(t => [R * Math.cos(t), b * Math.sin(t)], Math.PI, 2 * Math.PI, {
  samples: 80,
  stroke: "#1f4e79",
  width: 0.95
});

// lower projection disk D_z
ellipse(0, 0, r0, b0, { fill: "#fde8e8", fillOpacity: 0.65, stroke: null });
hatchEllipse(0, 0, r0, b0, 32, "#c0392b", 13);
ellipse(0, 0, r0, b0, { stroke: "#c0392b", width: 0.85 });

// internal axes
style({ stroke: "#222222", width: 0.65, dash: "dashed" });
line([0, 0], pXExit);
line([0, 0], [R, 0]);
line([0, 0], [0, R]);
circle(0, 0, 0.03, { fill: "#222222", stroke: null });

// vertical cylinder edges
style({ stroke: "#1f4e79", width: 0.75, dash: "solid" });
line([-r0, yc], [-r0, 0]);
line([r0, yc], [r0, 0]);

// dome fill
const dome = path({
  fill: radialGradient(["#ffffff55", "#8ab8e638", "#3b6ea544"], {
    center: [0.35, 0.70],
    radius: 0.75
  }),
  stroke: null
});
dome.moveTo(R, 0).arc(0, 0, R, 0, 180);
for (const t of linspace(Math.PI, 2 * Math.PI, 60)) {
  dome.lineTo(R * Math.cos(t), b * Math.sin(t));
}
dome.close();

// cutting plane geometry
const dyPlane = 0.54;
const dp = dyPlane / Math.abs(Math.sin(rad(xAngle)));
const dxPlane = dp * Math.abs(Math.cos(rad(xAngle)));
const Wp = 3.0;
const yBack = yc + dyPlane;
const yFront = yc - dyPlane;
const xHit = Math.sqrt(R * R - yBack * yBack);

const pFrontLeft = [-Wp - dxPlane, yFront];
const pFrontRight = [Wp - dxPlane, yFront];
const pBackRight = [Wp + dxPlane, yBack];
const pBackLeft = [-Wp + dxPlane, yBack];

// back edge of plane behind dome
line(pBackLeft, [-xHit, yBack], { stroke: "#1f4e79", width: 0.8 });
line([-xHit, yBack], [xHit, yBack], { stroke: "#1f4e79", width: 0.65, dash: "dashed" });
line([xHit, yBack], pBackRight, { stroke: "#1f4e79", width: 0.8 });

// dome outer silhouette
arc(0, 0, R, 0, 180, { stroke: "#1f4e79", width: 0.95 });

// plane translucent face and visible edges
polygon([pFrontLeft, pFrontRight, pBackRight, pBackLeft], {
  fill: "#eef4fb",
  fillOpacity: 0.45,
  stroke: null
});
polyline([pBackLeft, pFrontLeft, pFrontRight, pBackRight], {
  stroke: "#1f4e79",
  width: 0.8
});

// upper slice disk
ellipse(0, yc, r0, b0, { fill: "#d4e6f8", fillOpacity: 0.65, stroke: null });
hatchEllipse(0, yc, r0, b0, 32, "#1f4e79", 13);
ellipse(0, yc, r0, b0, { stroke: "#1f4e79", width: 0.9 });
circle(0, yc, 0.045, { fill: "#1f4e79", stroke: null });

// external axes
style({ stroke: "#222222", width: 0.85, dash: "solid" });
line(pXExit, pXTip);
line([R, 0], pYTip);
line([0, R], pZTip);

// north pole marker and axis labels
circle(0, yNorth, 0.045, { fill: "white", stroke: "#1f4e79", width: 0.9 });
label("$1$", [0, yNorth], { anchor: "above-right", dx: 0.08, dy: 0.05 });
label("$1$", [R, 0], { anchor: "below-right", dx: 0.06, dy: -0.06 });
label("$1$", pXExit, { anchor: "below-right", dx: 0.08, dy: -0.06 });

// D_z pointer and label
const pDzStart = [0.55, -0.20];
const pDzEnd = [1.25, -1.25];
bezier(
  pDzStart[0], pDzStart[1],
  0.55, -1.15,
  0.85, -1.25,
  pDzEnd[0], pDzEnd[1],
  { stroke: "#c0392b", width: 0.75 }
);
label("$D_z$", pDzEnd, { anchor: "right", dx: 0.08, color: "#c0392b" });
```)
