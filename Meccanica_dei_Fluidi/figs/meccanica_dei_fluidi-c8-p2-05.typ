// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
// parametri geometrici
const X0 = 1.0;
const Y0 = 0.8;
const X_UINF = 5.4;
const X_AXIS_END = 6.2;
const Y_AXIS_END = 4.3;
const DELTA = 3.0;
const DU = X_UINF - X0;

function arrow(x1, y1, x2, y2, opts) {
  const dx = x2 - x1;
  const dy = y2 - y1;
  const len = Math.hypot(dx, dy);
  const ux = dx / len;
  const uy = dy / len;
  const headL = 0.18;
  const headW = 0.058;
  const bx = x2 - ux * headL;
  const by = y2 - uy * headL;
  line(x1, y1, bx, by, opts);
  polygon(
    [
      [x2, y2],
      [bx - uy * headW, by + ux * headW],
      [bx + uy * headW, by - ux * headW],
    ],
    { fill: opts.stroke || "#000000", stroke: null }
  );
}

// parete orizzontale con tratteggio solido a 45° verso il basso
line(0.6, Y0, 6.3, Y0, { stroke: "#000000", width: 1 });
const hLen = 0.16;
const hDx = -hLen * Math.SQRT1_2;
const hDy = -hLen * Math.SQRT1_2;
for (let x = 0.72; x <= 6.28; x += 0.2) {
  line(x, Y0, x + hDx, Y0 + hDy, { stroke: "#000000", width: 0.5 });
}

// assi u e y
arrow(X0, Y0, X_AXIS_END, Y0, { stroke: "#000000", width: 0.9 });
arrow(X0, Y0, X0, Y_AXIS_END, { stroke: "#000000", width: 0.9 });

// asintoto verticale u = U_infinity
line(X_UINF, Y0, X_UINF, 4.15, {
  stroke: "#666666",
  width: 0.5,
  dash: "dashed",
});

// funzioni dei profili di velocità
const xLam = (y) => {
  const eta = clamp((y - Y0) / DELTA, 0, 1);
  return X0 + DU * Math.sin((Math.PI / 2) * Math.pow(eta, 1.15));
};

const pTurb = Math.log((4.6 - X0) / DU) / Math.log((1.6 - Y0) / DELTA);
const xTurb = (y) => {
  const eta = clamp((y - Y0) / DELTA, 0, 1);
  return X0 + DU * Math.pow(eta, pTurb);
};

// 4 frecce orizzontali sottili nel profilo turbolento
for (const yv of [1.12, 1.48, 2.35, 3.25]) {
  arrow(X0, yv, xTurb(yv), yv, { stroke: "#8c3824", width: 0.6 });
}

// profilo laminare
const lamPts = [];
for (let i = 0; i <= 60; i++) {
  const y = Y0 + (DELTA * i) / 60;
  lamPts.push([xLam(y), y]);
}
lamPts.push([X_UINF, 4.1]);
polyline(lamPts, {
  stroke: "#1f4e8c",
  width: 1,
  dash: "dashed",
  join: "round",
});

// profilo turbolento
const turbPts = [];
for (let i = 0; i <= 80; i++) {
  const t = i / 80;
  const y = Y0 + DELTA * t * t * t;
  turbPts.push([xTurb(y), y]);
}
turbPts.push([X_UINF, 4.1]);
polyline(turbPts, {
  stroke: "#8c3824",
  width: 1.1,
  join: "round",
});

// etichette
label("$u$", X_AXIS_END, Y0 - 0.24, { anchor: "below", size: 9 });
label("$y$", X0 - 0.18, Y_AXIS_END - 0.05, { anchor: "left", size: 9 });
label("$U_infinity$", X_UINF, 0.45, { anchor: "center", size: 9 });
label("laminare", 2.4, 2.8, { anchor: "center", color: "#1f4e8c", size: 9 });
label("turbolento", 4.1, 1.9, { anchor: "center", color: "#8c3824", size: 9 });
```)
