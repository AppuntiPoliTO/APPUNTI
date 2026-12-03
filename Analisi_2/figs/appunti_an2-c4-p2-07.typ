// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1cm, ```js
const R = 2.7;
const k = 0.26;
const bEq = k * R;

const ang = 45;
const rc = R * Math.cos(rad(ang));
const zc = R * Math.sin(rad(ang));
const bc = k * rc;

const O = [0, 0];
const P_R = polar(R, ang);
const P_L = polar(R, 180 - ang);
const R_ext = polar(1.42 * R, ang);
const L_ext = polar(1.26 * R, 180 - ang);

const Xtip = polar(1.48 * R, -135);
const Ytip = [1.48 * R, 0];
const Ztip = [0, 1.48 * R];

// ombreggiatura settore conico
path({ fill: "#1d4ed818", stroke: null })
  .moveTo(O[0], O[1])
  .lineTo(P_R[0], P_R[1])
  .arc(0, 0, R, ang, 180 - ang)
  .close();
ellipse(0, zc, rc, bc, { fill: "#1d4ed814", stroke: null });

// assi
style({ stroke: "#334155", width: 0.7 });
line(O, Xtip);
line(O, Ytip);
line(O, Ztip);

// sfera ed equatore
arc(0, 0, R, 180 - ang, 360 + ang, { stroke: "#334155", width: 0.85 });
arc(0, 0, R, ang, 180 - ang, { stroke: "#1d4ed8", width: 1.0 });
parametric(t => [R * Math.cos(t), bEq * Math.sin(t)], Math.PI, 2 * Math.PI, { stroke: "#334155", width: 0.8 });
parametric(t => [R * Math.cos(t), bEq * Math.sin(t)], 0, Math.PI, { stroke: "#334155", width: 0.65, dash: "dashed" });

// cono e intersezione
line(P_R, R_ext, { stroke: "#334155", width: 0.65 });
line(P_L, L_ext, { stroke: "#334155", width: 0.65 });
line(O, P_R, { stroke: "#1d4ed8", width: 1.0 });
line(O, P_L, { stroke: "#1d4ed8", width: 1.0 });
parametric(t => [rc * Math.cos(t), zc + bc * Math.sin(t)], Math.PI, 2 * Math.PI, { stroke: "#1d4ed8", width: 0.95 });
parametric(t => [rc * Math.cos(t), zc + bc * Math.sin(t)], 0, Math.PI, { stroke: "#1d4ed8", width: 0.75, dash: "dashed" });

// angoli pi/4
arcArrow(0, 0, 1.32 * R, 90, ang, { stroke: "#1d4ed8", width: 0.7, headSize: 0.14 });
arcArrow(0, 0, 1.18 * R, 0, ang, { stroke: "#1d4ed8", width: 0.7, headSize: 0.14 });

// etichette
label("$1$", [R, 0], { anchor: "below", dy: -0.1 });
label("$pi/4$", polar(1.38 * R, 67.5), { anchor: "above-right", dx: 0.04, dy: 0.04 });
label("$pi/4$", polar(1.24 * R, 22.5), { anchor: "right", dx: 0.08 });
```)
