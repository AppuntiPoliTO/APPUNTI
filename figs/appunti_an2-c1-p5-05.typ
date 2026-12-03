// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const rMin = 0.45;
const rMax = 3.55;
const alpha = 0.30;
const zOfR = r => 2.0 / Math.abs(r) - 0.30;

const axisColor = "#1e293b";
const surfColor = "#1a4fa0";

const xTip = polar(3.6, 214);
const yTip = [4.1, 0];
const zTip = [0, zOfR(rMin) + 0.65];

// ombreggiatura leggera della superficie a imbuto
const leftFlank = linspace(-rMax, -rMin, 60).map(x => [x, zOfR(x)]);
const topArc = linspace(Math.PI, 2 * Math.PI, 30).map(t => [rMin * Math.cos(t), zOfR(rMin) + alpha * rMin * Math.sin(t)]);
const rightFlank = linspace(rMin, rMax, 60).map(x => [x, zOfR(x)]);
const botBack = linspace(0, Math.PI, 40).map(t => [rMax * Math.cos(t), zOfR(rMax) + alpha * rMax * Math.sin(t)]);
const botFront = linspace(Math.PI, 2 * Math.PI, 60).map(t => [rMax * Math.cos(t), zOfR(rMax) + alpha * rMax * Math.sin(t)]);

polygon([...leftFlank, ...topArc, ...rightFlank, ...botFront.reverse()], {
  stroke: null,
  fill: linearGradient(
    [["rgba(37, 99, 235, 0.14)", 0], ["rgba(37, 99, 235, 0.04)", 0.5], ["rgba(37, 99, 235, 0.16)", 1]],
    { angle: 0 }
  )
});

// assi coordinati
arrow([0, 0], xTip, { stroke: axisColor, width: 0.75, headSize: 0.15 });
arrow([0, 0], yTip, { stroke: axisColor, width: 0.75, headSize: 0.15 });
line([0, 0], [0, zOfR(rMin)], { stroke: axisColor, width: 0.65, dash: "dashed" });
arrow([0, zOfR(rMin)], zTip, { stroke: axisColor, width: 0.75, headSize: 0.15 });

// profili laterali della superficie
plot(zOfR, -rMax, -rMin, { stroke: surfColor, width: 1.05, samples: 120 });
plot(zOfR, rMin, rMax, { stroke: surfColor, width: 1.05, samples: 120 });

// curve di livello frontali
const rLevels = [0.45, 0.62, 0.85, 1.25, 1.95, 2.85];
for (const rk of rLevels) {
  const zk = zOfR(rk);
  parametric(t => [rk * Math.cos(t), zk + alpha * rk * Math.sin(t)], Math.PI, 2 * Math.PI, {
    stroke: surfColor,
    width: 0.85
  });
}

// segmenti verticali e punti tra due curve di livello
const rTop = rLevels[3];
const rBot = rLevels[5];
const yOnFrontArc = (r, x) => zOfR(r) - alpha * Math.sqrt(r * r - x * x);

for (const xk of [-0.35, 1.05]) {
  const pTop = [xk, yOnFrontArc(rTop, xk)];
  const pBot = [xk, yOnFrontArc(rBot, xk)];
  line(pBot, pTop, { stroke: surfColor, width: 0.9 });
  circle(pTop, 0.06, { fill: surfColor, stroke: null });
  circle(pBot, 0.06, { fill: surfColor, stroke: null });
}
```)
