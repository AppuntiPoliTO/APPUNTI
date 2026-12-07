// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const O = [0, 0];
const R = 2.8;
const r = 1.45;
const k = 0.28;
const blue = "#1b4da6";

style({ stroke: blue, width: 0.9, cap: "round", join: "round" });

const equatorArc = (radius, a0, a1, opts) =>
  parametric(
    t => [radius * Math.cos(rad(t)), radius * k * Math.sin(rad(t))],
    a0,
    a1,
    opts
  );

// sfumatura sfere concentriche
circle(O, R, {
  stroke: null,
  fill: radialGradient(["#1b4da605", "#1b4da614"], { center: [0.35, 0.65], radius: 0.65 })
});
circle(O, r, {
  stroke: null,
  fill: radialGradient(["#1b4da608", "#1b4da61c"], { center: [0.35, 0.65], radius: 0.65 })
});

// archi posteriori tratteggiati degli equatori
equatorArc(R, 0, 180, { dash: "dashed", width: 0.6, strokeOpacity: 0.65 });
equatorArc(r, 0, 180, { dash: "dashed", width: 0.55, strokeOpacity: 0.65 });

// assi cartesiani
line([0, -R - 0.2], [0, R + 0.25], { width: 0.7 });
line([-R, 0], [R + 1.2, 0], { width: 0.7 });
line(polar(0.75, 36, O), polar(4.1, 216, O), { width: 0.7 });

// archi anteriori degli equatori
equatorArc(R, 180, 360, { width: 0.85 });
equatorArc(r, 180, 360, { width: 0.8 });

// contorni delle due sfere
circle(O, r, { width: 0.85 });
circle(O, R, { width: 0.95 });
```)
