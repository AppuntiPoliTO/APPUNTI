// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const x0 = 1.0;
const L = 5.2;
const xEnd = x0 + L;
const yBot = 1.0;
const h = 2.2;
const yTop = yBot + h;
const yMid = yBot + h / 2;
const xMerge = 4.6;

const cWall = "#000000";
const cVel = "#8c3824";
const cBL = "#1f4e8c";
const cMid = "#666666";

const arrowHead = (x, y, angle, color) => {
  const len = 0.13;
  const hw = 0.042;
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
  const shorten = Math.min(0.1, dist * 0.5);
  line(x1, y1, x2 - shorten * Math.cos(ang), y2 - shorten * Math.sin(ang), {
    stroke: color,
    width,
  });
  arrowHead(x2, y2, ang, color);
};

const drawDoubleArrow = (x1, y1, x2, y2, color, width) => {
  const dx = x2 - x1;
  const dy = y2 - y1;
  const dist = Math.hypot(dx, dy);
  if (dist < 1e-4) return;
  const ang = Math.atan2(dy, dx);
  const shorten = 0.1;
  const ux = Math.cos(ang);
  const uy = Math.sin(ang);
  line(
    x1 + shorten * ux,
    y1 + shorten * uy,
    x2 - shorten * ux,
    y2 - shorten * uy,
    { stroke: color, width }
  );
  arrowHead(x1, y1, ang + Math.PI, color);
  arrowHead(x2, y2, ang, color);
};

// linea media
line(x0, yMid, xEnd, yMid, { stroke: cMid, width: 0.5, dash: "dash-dotted" });

// bordi degli strati limite
const delta = (x) => (h / 2) * Math.sqrt((x - x0) / (xMerge - x0));
const blLower = [];
const blUpper = [];
for (const s of linspace(0, 1, 60)) {
  const x = x0 + (xMerge - x0) * s * s;
  const d = (h / 2) * s;
  blLower.push([x, yBot + d]);
  blUpper.push([x, yTop - d]);
}
polyline(blLower, { stroke: cBL, width: 0.9, dash: "dashed" });
polyline(blUpper, { stroke: cBL, width: 0.9, dash: "dashed" });

// profili di velocità
const xProf1 = 2.4;
const xProf2 = 5.4;
const d1 = delta(xProf1);
const uMax2 = 0.68;
const uCore = ((2 / 3) / (1 - d1 / (3 * (h / 2)))) * uMax2;

const u1 = (y) => {
  const distBot = y - yBot;
  const distTop = yTop - y;
  if (distBot < d1) {
    const eta = distBot / d1;
    return uCore * (2 * eta - eta * eta);
  }
  if (distTop < d1) {
    const eta = distTop / d1;
    return uCore * (2 * eta - eta * eta);
  }
  return uCore;
};

const u2 = (y) => {
  const xi = (y - yMid) / (h / 2);
  return uMax2 * (1 - xi * xi);
};

const drawProfile = (xBase, uFn) => {
  line(xBase, yBot, xBase, yTop, { stroke: cVel, width: 0.5 });
  const pts = linspace(yBot, yTop, 80).map((y) => [xBase + uFn(y), y]);
  polyline(pts, { stroke: cVel, width: 0.9 });
  const offsets = [-0.92, -0.75, -0.5, -0.25, 0, 0.25, 0.5, 0.75, 0.92];
  for (const dy of offsets) {
    const y = yMid + dy;
    drawArrow(xBase, y, xBase + uFn(y), y, cVel, 0.9);
  }
};

drawProfile(xProf1, u1);
drawProfile(xProf2, u2);

// pareti solide e tratteggio a 45°
line(x0, yTop, xEnd, yTop, { stroke: cWall, width: 1 });
line(x0, yBot, xEnd, yBot, { stroke: cWall, width: 1 });

const hatchLen = 0.16;
const hatchD = hatchLen / Math.SQRT2;
const hatchStep = 0.2;
for (let x = x0; x <= xEnd - hatchD + 1e-6; x += hatchStep) {
  line(x, yTop, x + hatchD, yTop + hatchD, { stroke: cWall, width: 0.5 });
  line(x + hatchD, yBot, x, yBot - hatchD, { stroke: cWall, width: 0.5 });
}

// quota verticale h
const xDimH = 0.55;
line(x0 - 0.08, yBot, xDimH - 0.08, yBot, { stroke: cWall, width: 0.5 });
line(x0 - 0.08, yTop, xDimH - 0.08, yTop, { stroke: cWall, width: 0.5 });
drawDoubleArrow(xDimH, yBot, xDimH, yTop, cWall, 0.5);

// quota orizzontale L
const yDimL = 0.4;
line(x0, yBot - hatchD - 0.08, x0, yDimL - 0.08, { stroke: cWall, width: 0.5 });
line(xEnd, yBot - hatchD - 0.08, xEnd, yDimL - 0.08, {
  stroke: cWall,
  width: 0.5,
});
drawDoubleArrow(x0, yDimL, xEnd, yDimL, cWall, 0.5);

// etichette
label("$h$", 0.3, yMid, { anchor: "center", size: 9, color: cWall });
label("$L$", 3.6, 0.15, { anchor: "center", size: 9, color: cWall });
label("strato limite", 3.12, 1.28, { anchor: "west", size: 9, color: cBL });
```)
