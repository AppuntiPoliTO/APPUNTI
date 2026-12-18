// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const tau = 0.78;
const H = 3.55;
const x1 = tau, x3 = 3 * tau, x5 = 5 * tau;
const xCurveEnd = 5.1, xAsymEnd = 5.35;
const y63 = H * (1 - Math.exp(-1));
const y95 = H * (1 - Math.exp(-3));
const y99 = H * (1 - Math.exp(-5));
const cAxis = "#000000", cCurve = "#2e6b3e", cDash = "#666666";
const arrOpts = { stroke: cAxis, width: 0.5, headSize: 0.14, headAngle: 24 };

arrow([-0.25, 0], [5.95, 0], arrOpts);
arrow([0, -0.45], [0, 4.30], arrOpts);

style({ stroke: cDash, width: 0.5, dash: "dashed" });
line([0, H], [xAsymEnd, H]);
line([x1, 0], [x1, y63]);
line([0, y63], [x1, y63]);
line([x3, 0], [x3, y95]);
line([0, y95], [x3, y95]);
line([x5, 0], [x5, y99]);
line([0, y99], [x5, y99]);

// Leader line sottili e ben separate per 100%, 99%, 95%
line([0, H], [-0.30, H + 0.28], { stroke: cDash, width: 0.45 });
line([0, y99], [-0.82, y99 - 0.04], { stroke: cDash, width: 0.45 });
line([0, y95], [-0.30, y95 - 0.34], { stroke: cDash, width: 0.45 });

plot(t => H * (1 - Math.exp(-t / tau)), 0, xCurveEnd, { stroke: cCurve, width: 0.9, samples: 200 });

label("$Delta theta %$", [0, 4.30], { anchor: "above", dy: 0.08, size: 9, color: cAxis });
label("$t$", [5.90, 0], { anchor: "below", dy: -0.16, size: 9, color: cAxis });
label("$0$", [0, 0], { anchor: "below-left", dx: -0.10, dy: -0.10, size: 9, color: cAxis });

label("$100%$", [-0.34, H + 0.28], { anchor: "left", size: 8.5, color: cAxis });
label("$99%$", [-0.86, y99 - 0.04], { anchor: "left", size: 8.5, color: cAxis });
label("$95%$", [-0.34, y95 - 0.34], { anchor: "left", size: 8.5, color: cAxis });
label("$63%$", [0, y63], { anchor: "left", dx: -0.14, size: 8.5, color: cAxis });

label("$tau_\"th\"$", [x1, 0], { anchor: "below", dy: -0.16, size: 9, color: cAxis });
label("$3 tau_\"th\"$", [x3, 0], { anchor: "below", dy: -0.16, size: 9, color: cAxis });
label("$5 tau_\"th\"$", [x5, 0], { anchor: "below", dy: -0.16, size: 9, color: cAxis });

label("$Delta theta(t)$", [3.2, H], { anchor: "above", dy: 0.16, size: 9, color: cCurve });
label("$Delta theta_\"regime\" = R_\"th\" dot.op P_d$", [xAsymEnd, H], { anchor: "right", dx: 0.14, size: 9, color: cAxis });
```)
