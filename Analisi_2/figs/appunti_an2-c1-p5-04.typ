// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 1.05;
const alpha = 0.28;
const ry = alpha * R;
const Hpeak = 3.1;
const fProfile = x => Hpeak / (1 + 0.55 * (x / R) * (x / R));
const Hcyl = fProfile(R);

const axisColor = "#1e293b";
const surfColor = "#1a4fa0";

const xMin = -3.0 * R;
const xMax = 3.5 * R;
const xTip = polar(2.8, 218);
const yTip = [4.2, 0];
const zTip = [0, Hpeak + 0.85];

// ombreggiatura leggera della superficie
const bellPts = linspace(xMin, xMax, 120).map(x => [x, fProfile(x)]);
polygon([[xMin, 0], ...bellPts, [xMax, 0]], {
  stroke: null,
  fill: linearGradient(
    [["rgba(37, 99, 235, 0.02)", 0], ["rgba(37, 99, 235, 0.10)", 0.5], ["rgba(37, 99, 235, 0.02)", 1]],
    { angle: 90 }
  )
});

// corpo del cilindro inscritto
const cylBot = linspace(Math.PI, 2 * Math.PI, 60).map(t => [R * Math.cos(t), ry * Math.sin(t)]);
const cylTop = linspace(0, Math.PI, 60).map(t => [R * Math.cos(t), Hcyl + ry * Math.sin(t)]);
polygon([...cylBot, ...cylTop], {
  stroke: null,
  fill: linearGradient(
    [["rgba(37, 99, 235, 0.16)", 0], ["rgba(37, 99, 235, 0.05)", 0.45], ["rgba(37, 99, 235, 0.18)", 1]],
    { angle: 0 }
  )
});

// assi coordinati
arrow([0, 0], xTip, { stroke: axisColor, width: 0.75, headSize: 0.15 });
arrow([0, 0], yTip, { stroke: axisColor, width: 0.75, headSize: 0.15 });
line([0, 0], [0, Hpeak], { stroke: axisColor, width: 0.65, dash: "dashed" });
arrow([0, Hpeak], zTip, { stroke: axisColor, width: 0.75, headSize: 0.15 });

// base inferiore del cilindro
parametric(t => [R * Math.cos(t), ry * Math.sin(t)], 0, Math.PI, {
  stroke: surfColor,
  width: 0.75,
  dash: "dashed"
});
parametric(t => [R * Math.cos(t), ry * Math.sin(t)], Math.PI, 2 * Math.PI, {
  stroke: surfColor,
  width: 1.0
});

// spigoli verticali del cilindro
line([-R, 0], [-R, Hcyl], { stroke: surfColor, width: 1.0 });
line([R, 0], [R, Hcyl], { stroke: surfColor, width: 1.0 });

// base superiore del cilindro (sezione sulla superficie)
ellipse(0, Hcyl, R, ry, {
  stroke: surfColor,
  width: 1.0,
  fill: "rgba(37, 99, 235, 0.12)"
});

// profilo della superficie a campana
plot(fProfile, xMin, xMax, { stroke: surfColor, width: 1.05, samples: 200 });

// curve di livello frontali sulla superficie
for (const rk of [0.55 * R, 1.55 * R, 2.0 * R]) {
  const zk = fProfile(rk);
  parametric(t => [rk * Math.cos(t), zk + alpha * rk * Math.sin(t)], Math.PI, 2 * Math.PI, {
    stroke: surfColor,
    width: 0.75
  });
}

// vertice sulla quota 1
circle(0, Hpeak, 0.055, { fill: surfColor, stroke: null });
label("$1$", [0, Hpeak], { anchor: "above-right", dx: 0.1, dy: 0.04 });

// richiamo alla superficie
const pSurf = [1.3, 1.45];
const pLabel = [2.1, 2.25];
circle(pSurf, 0.04, { fill: surfColor, stroke: null });
line(pSurf, pLabel, { stroke: surfColor, width: 0.7 });
label("$(x, y, f(x, y))$", pLabel, { anchor: "right", dx: 0.08 });
```)
