// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const O = [0, 0];
const R = 1.75;
const ry = 0.49;
const h = 2.2;
const A = [0, 2 * h];
const L = [-R, h];
const Rpt = [R, h];
const C1 = [0, h];

const xAxisEnd = polar(3.8, -138);
const yAxisEnd = [3.8, 0];
const zAxisEnd = [0, 2 * h + 0.75];

// riempimento disco di base (proiezione sul piano xy)
ellipse(0, 0, R, ry, {
  fill: "rgba(59, 130, 246, 0.14)",
  stroke: "#1e3a8a",
  width: 0.85,
});

// riempimento bicono
polygon([O, Rpt, A, L], {
  fill: linearGradient(
    ["rgba(37, 99, 235, 0.15)", "rgba(219, 234, 254, 0.05)", "rgba(37, 99, 235, 0.17)"],
    { angle: 0 }
  ),
  stroke: null,
});

// assi coordinati
style({ stroke: "#334155", width: 0.75 });
arrow(O, xAxisEnd, { headSize: 0.14 });
arrow(O, yAxisEnd, { headSize: 0.14 });
arrow(O, zAxisEnd, { headSize: 0.14 });

// proiezione cilindrica verticale
line([-R, 0], L, { stroke: "#334155", width: 0.75 });
line([R, 0], Rpt, { stroke: "#334155", width: 0.75 });

// cerchio di intersezione a z = 1
parametric(t => [R * Math.cos(rad(t)), h + ry * Math.sin(rad(t))], 0, 180, {
  stroke: "#1d4ed8",
  width: 0.65,
  dash: "dashed",
});
parametric(t => [R * Math.cos(rad(t)), h + ry * Math.sin(rad(t))], 180, 360, {
  stroke: "#1d4ed8",
  width: 1.0,
});

// generatrici dei due coni con prolungamenti oltre l'intersezione
const ext = 1.34;
style({ stroke: "#1d4ed8", width: 0.95 });
line(O, mid(O, L, ext));
line(O, mid(O, Rpt, ext));
line(A, mid(A, L, ext));
line(A, mid(A, Rpt, ext));

// punti notevoli
circle(A, 0.075, { fill: "#1d4ed8", stroke: "white", width: 0.5 });
circle(Rpt, 0.075, { fill: "#1d4ed8", stroke: "white", width: 0.5 });
circle(C1, 0.045, { fill: "#1d4ed8", stroke: null });

// etichette
label("$1$", [R, 0], { anchor: "below-right", dx: 0.08, dy: -0.08, color: "#1d4ed8" });
label("$2$", A, { anchor: "above-right", dx: 0.1, dy: 0.04, color: "#1d4ed8" });
```)
