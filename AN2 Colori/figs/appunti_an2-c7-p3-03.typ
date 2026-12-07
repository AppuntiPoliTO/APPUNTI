// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 1.55;
const h = 1.25;
const H = 3.9;

const axisCol = "#334155";
const baseCol = "#475569";
const cutCol = "#15803d";
const coneCol = "#1d4ed8";

const ux = polar(0.85, -138);
const uy = [0.98, 0.05];
const uz = [0, 1];
const proj = (X, Y, Z) => [
  X * ux[0] + Y * uy[0] + Z * uz[0],
  X * ux[1] + Y * uy[1] + Z * uz[1]
];

const O = proj(0, 0, 0);
const XTip = proj(4.2, 0, 0);
const YTip = proj(0, 4.5, 0);
const Apex = proj(0, 0, H);

// Assi coordinati
arrow(O, XTip, { width: 0.7, stroke: axisCol, headSize: 0.18 });
arrow(O, YTip, { width: 0.7, stroke: axisCol, headSize: 0.18 });
line(O, Apex, { width: 0.75, stroke: axisCol });
label("$x$", XTip, { anchor: "below-left", dx: -0.05, dy: -0.05, color: axisCol });
label("$y$", YTip, { anchor: "right", dx: 0.08, color: axisCol });

// Settore circolare D sul piano xy
const arcD = linspace(0, 90, 48).map(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), 0));
polygon([O, ...arcD], { fill: "#f1f5f9", fillOpacity: 0.55, stroke: baseCol, width: 0.95 });

// Spigoli verticali di proiezione
line(proj(R, 0, 0), proj(R, 0, h), { width: 0.65, stroke: baseCol, dash: "dashed" });
line(proj(0, R, 0), proj(0, R, h), { width: 0.65, stroke: baseCol, dash: "dashed" });

// Sezione a quota h
const Oh = proj(0, 0, h);
const Ax = proj(R, 0, h);
const Ay = proj(0, R, h);
const arcH = linspace(0, 90, 48).map(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), h));
polygon([Oh, ...arcH], { fill: "#dcfce7", fillOpacity: 0.5, stroke: cutCol, width: 0.95 });

// Superficie conica superiore
polygon([Apex, Oh, Ax], { fill: "#dbeafe", fillOpacity: 0.35, stroke: null });
polygon([Apex, ...arcH], { fill: "#dbeafe", fillOpacity: 0.3, stroke: null });
line(Apex, Ax, { width: 1.0, stroke: coneCol });
line(Apex, Ay, { width: 1.0, stroke: coneCol });
circle(Apex, 0.045, { fill: coneCol, stroke: null });

// Richiamo ed etichetta D
const ptrStart = proj(0.55 * R, 0.35 * R, 0);
const ptrEnd = [0.68, -1.15];
circle(ptrStart, 0.04, { fill: baseCol, stroke: null });
bezier(ptrStart[0], ptrStart[1], 0.15, -1.05, ptrEnd[0], ptrEnd[1], {
  width: 0.7,
  stroke: baseCol
});
label("$D$", ptrEnd, { anchor: "below-right", dx: 0.04, dy: -0.04, color: baseCol });
```)