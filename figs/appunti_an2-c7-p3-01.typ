// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 2.5;
const alpha = 42;
const r = R * Math.cos(rad(alpha));
const h = R * Math.sin(rad(alpha));
const k = 0.25;
const ext = 1.24;

// Assi coordinati
style({ width: 0.65, stroke: "#334155" });
line([0, 0], [0, R + 0.85]);
line([0, 0], [R + 1.5, 0]);
line([0, 0], polar(2.8, -142));

// Riempimento leggero dell'emisfero
const hemiPts = [
  ...linspace(0, 180, 64).map(t => polar(R, t)),
  ...linspace(180, 360, 64).map(t => [R * Math.cos(rad(t)), k * R * Math.sin(rad(t))])
];
polygon(hemiPts, { fill: "#93c5fd", fillOpacity: 0.08, stroke: null });

// Circonferenza di base della semisfera
parametric(t => [R * Math.cos(rad(t)), k * R * Math.sin(rad(t))], 0, 180, {
  width: 0.65,
  stroke: "#475569",
  dash: "dashed"
});
parametric(t => [R * Math.cos(rad(t)), k * R * Math.sin(rad(t))], 180, 360, {
  width: 0.85,
  stroke: "#0f172a"
});

// Cerchio D sul piano xy con tratteggio interno
ellipse(0, 0, r, k * r, {
  fill: "#3b82f6",
  fillOpacity: 0.18,
  stroke: "#1d4ed8",
  width: 0.8
});

const hatchAng = rad(42);
for (const p of linspace(-r, r, 17)) {
  if (Math.abs(p) >= r - 0.06) continue;
  const q = Math.sqrt(r * r - p * p);
  const u1 = p * Math.cos(hatchAng) - q * Math.sin(hatchAng);
  const v1 = p * Math.sin(hatchAng) + q * Math.cos(hatchAng);
  const u2 = p * Math.cos(hatchAng) + q * Math.sin(hatchAng);
  const v2 = p * Math.sin(hatchAng) - q * Math.cos(hatchAng);
  line([u1, k * v1], [u2, k * v2], { width: 0.45, stroke: "#2563eb", opacity: 0.65 });
}

// Proiezione cilindrica verticale
line([-r, h], [-r, 0], { width: 0.7, stroke: "#1e293b" });
line([r, h], [r, 0], { width: 0.7, stroke: "#1e293b" });

// Generatrici del cono
line([0, 0], [-r * ext, h * ext], { width: 0.8, stroke: "#1e293b" });
line([0, 0], [r * ext, h * ext], { width: 0.8, stroke: "#1e293b" });

// Calotta sferica superiore
const capPts = [
  ...linspace(alpha, 180 - alpha, 56).map(t => polar(R, t)),
  ...linspace(180, 360, 56).map(t => [r * Math.cos(rad(t)), h + k * r * Math.sin(rad(t))])
];
polygon(capPts, { fill: "#2563eb", fillOpacity: 0.16, stroke: null });

for (const frac of [0.28, 0.56, 0.80]) {
  const z = lerp(h, R, frac);
  const rho = Math.sqrt(R * R - z * z);
  parametric(t => [rho * Math.cos(rad(t)), z + k * rho * Math.sin(rad(t))], 180, 360, {
    width: 0.45,
    stroke: "#1d4ed8",
    opacity: 0.65
  });
}

// Profilo esterno dell'emisfero
arc(0, 0, R, 0, 180, { width: 0.95, stroke: "#0f172a" });

// Circonferenza di intersezione cono-sfera
ellipse(0, h, r, k * r, {
  fill: "#3b82f6",
  fillOpacity: 0.24,
  stroke: "#1d4ed8",
  width: 0.9
});

// Freccia superiore destra verso la calotta
arrow([3.65, 2.35], [2.35, 1.80], { stroke: "#1d4ed8", width: 0.9, headSize: 0.2 });

// Richiamo ed etichetta cerchio D
const ptrStart = [0.35, -0.12];
const ptrEnd = [0.10, -1.45];
circle(ptrStart, 0.035, { fill: "#1d4ed8", stroke: null });
bezier(ptrStart[0], ptrStart[1], 0.42, -0.78, ptrEnd[0], ptrEnd[1], {
  width: 0.65,
  stroke: "#1d4ed8"
});
label("cerchio $D$", ptrEnd, { anchor: "below", dy: -0.06, color: "#0f172a" });
```)
