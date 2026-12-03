// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 1.55;
const h = 1.25;
const H = 3.9;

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
arrow(O, XTip, { width: 0.7, stroke: "#334155", headSize: 0.18 });
arrow(O, YTip, { width: 0.7, stroke: "#334155", headSize: 0.18 });
line(O, Apex, { width: 0.75, stroke: "#1e293b" });
label("$x$", XTip, { anchor: "below-left", dx: -0.05, dy: -0.05, color: "#0f172a" });
label("$y$", YTip, { anchor: "right", dx: 0.08, color: "#0f172a" });

// Settore circolare D sul piano xy
const arcD = linspace(0, 90, 48).map(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), 0));
polygon([O, ...arcD], { fill: "#3b82f6", fillOpacity: 0.16, stroke: "#1d4ed8", width: 0.9 });

// Spigoli verticali di proiezione
line(proj(R, 0, 0), proj(R, 0, h), { width: 0.65, stroke: "#475569", dash: "dashed" });
line(proj(0, R, 0), proj(0, R, h), { width: 0.65, stroke: "#475569", dash: "dashed" });

// Sezione a quota h
const Oh = proj(0, 0, h);
const Ax = proj(R, 0, h);
const Ay = proj(0, R, h);
const arcH = linspace(0, 90, 48).map(t => proj(R * Math.cos(rad(t)), R * Math.sin(rad(t)), h));
polygon([Oh, ...arcH], { fill: "#3b82f6", fillOpacity: 0.14, stroke: "#1d4ed8", width: 0.9 });

// Superficie conica superiore
polygon([Apex, Oh, Ax], { fill: "#93c5fd", fillOpacity: 0.1, stroke: null });
polygon([Apex, ...arcH], { fill: "#60a5fa", fillOpacity: 0.12, stroke: null });
line(Apex, Ax, { width: 0.9, stroke: "#0f172a" });
line(Apex, Ay, { width: 0.9, stroke: "#0f172a" });

// Richiamo ed etichetta D
const ptrStart = proj(0.55 * R, 0.35 * R, 0);
const ptrEnd = [0.68, -1.15];
circle(ptrStart, 0.035, { fill: "#1d4ed8", stroke: null });
bezier(ptrStart[0], ptrStart[1], 0.15, -1.05, ptrEnd[0], ptrEnd[1], {
  width: 0.65,
  stroke: "#1d4ed8"
});
label("$D$", ptrEnd, { anchor: "below-right", dx: 0.04, dy: -0.04, color: "#0f172a" });
```)
