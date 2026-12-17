// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const tau = 0.75;
const H = 3.0;
const x1 = tau, x3 = 3 * tau, x5 = 5 * tau;
const xCurveEnd = 4.9, xAsymEnd = 5.15;
const y63 = H * (1 - Math.exp(-1));
const y95 = H * (1 - Math.exp(-3));
const y99 = H * (1 - Math.exp(-5));
const cAxis = "#000000", cCurve = "#2e6b3e", cDash = "#666666";
const arrOpts = { stroke: cAxis, width: 0.5, headSize: 0.14, headAngle: 24 };

arrow([-0.25, 0], [5.7, 0], arrOpts);
arrow([0, -0.45], [0, 3.65], arrOpts);

style({ stroke: cDash, width: 0.5, dash: "dashed" });
line([0, H], [xAsymEnd, H]);
line([x1, 0], [x1, y63]);
line([0, y63], [x1, y63]);
line([x3, 0], [x3, y95]);
line([0, y95], [x3, y95]);
line([x5, 0], [x5, y99]);
line([-0.82, y99], [x5, y99]);

plot(t => H * (1 - Math.exp(-t / tau)), 0, xCurveEnd, { stroke: cCurve, width: 0.9, samples: 200 });

label("$Delta theta %$", [0, 3.65], { anchor: "above", dy: 0.08, size: 9, color: cAxis });
label("$t$", [5.65, 0], { anchor: "below", dy: -0.16, size: 9, color: cAxis });
label("$0$", [0, 0], { anchor: "below-left", dx: -0.10, dy: -0.10, size: 9, color: cAxis });

label("$100%$", [0, H], { anchor: "above-left", dx: -0.10, dy: 0.06, size: 9, color: cAxis });
label("$99%$", [-0.82, y99], { anchor: "left", dx: -0.10, size: 9, color: cAxis });
label("$95%$", [0, y95], { anchor: "below-left", dx: -0.10, dy: -0.06, size: 9, color: cAxis });
label("$63%$", [0, y63], { anchor: "left", dx: -0.12, size: 9, color: cAxis });

label("$tau_\"th\"$", [x1, 0], { anchor: "below", dy: -0.16, size: 9, color: cAxis });
label("$3 tau_\"th\"$", [x3, 0], { anchor: "below", dy: -0.16, size: 9, color: cAxis });
label("$5 tau_\"th\"$", [x5, 0], { anchor: "below", dy: -0.16, size: 9, color: cAxis });

label("$Delta theta(t)$", [3.2, H], { anchor: "above", dy: 0.16, size: 9, color: cCurve });
label("$Delta theta_\"regime\" = R_\"th\" dot.op P_d$", [xAsymEnd, H], { anchor: "right", dx: 0.14, size: 9, color: cAxis });
```)
