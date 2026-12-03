// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const xLim = 3.0;
const yLim = 2.6;
const xAxis = xLim + 0.35;
const yAxis = yLim + 0.3;
const blue = "#1b4da6";
const levels = [1, 2.25, 4];

style({ stroke: blue, cap: "round", join: "round" });

// assi cartesiani
line([-xAxis, 0], [xAxis, 0], { width: 0.75 });
line([0, -yAxis], [0, yAxis], { width: 0.75 });

// curve di livello xy = c nei quattro quadranti
for (const c of levels) {
  const xMin = c / yLim;
  // I e III quadrante (xy = c > 0)
  plot(x => c / x, xMin, xLim, { samples: 160, width: 0.9 });
  plot(x => c / x, -xLim, -xMin, { samples: 160, width: 0.9 });
  // II e IV quadrante (xy = -c < 0)
  plot(x => -c / x, -xLim, -xMin, { samples: 160, width: 0.9 });
  plot(x => -c / x, xMin, xLim, { samples: 160, width: 0.9 });
}

// etichette dei livelli
label("$1$", [xLim, 1 / xLim], { anchor: "right", dx: 0.1, color: blue });
label("$-1$", [-xLim, 1 / xLim], { anchor: "left", dx: -0.1, color: blue });
label("$1$", [-1 / yLim, -yLim], { anchor: "below-left", dx: -0.04, dy: -0.06, color: blue });
label("$-1$", [xLim, -1 / xLim], { anchor: "right", dx: 0.1, color: blue });
label("$0$", [0.6, 0], { anchor: "above", dy: 0.08, color: blue });
```)
