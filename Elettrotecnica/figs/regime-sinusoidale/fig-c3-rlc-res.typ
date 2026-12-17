// figura jsdraw (niente @preview/cetz: qui)
#import "@local/jsdraw:0.2.0": jsdraw
#jsdraw(unit: 1.2cm, ```js
// --- Parametri di layout ---
const W = 3.8;
const H = 2.6;
const gap = 1.4;
const x1 = 0;
const x2 = W + gap;

const uMin = 0.25;
const uMax = 2.40;
const Q = 1.2;

// --- Stili ---
const ST_AXIS = { stroke: "#000000", width: 0.85 };
const ST_DASH = { stroke: "#666666", width: 0.5, dash: "dashed" };
const ST_Z = { stroke: "#1f4e8c", width: 1.0, cap: "round", join: "round" };
const ST_VR = { stroke: "#2e6b3e", width: 1.0, cap: "round", join: "round" };
const ST_DOT_Z = { fill: "#1f4e8c", stroke: "white", width: 0.4 };
const ST_DOT_VR = { fill: "#2e6b3e", stroke: "white", width: 0.4 };

const mx = (x0, u) => x0 + (u / uMax) * W;
const myZ = (z) => (Math.min(z, 3.6) / 3.8) * H;
const myVr = (vr) => (vr / 1.18) * H;

// --- Pannello sinistro: |Z(omega)| ---
line(x1, 0, x1 + W, 0, ST_AXIS);
line(x1, 0, x1, H, ST_AXIS);

const xRes1 = mx(x1, 1.0);
const yR = myZ(1.0);
line(xRes1, 0, xRes1, yR, ST_DASH);
line(x1, yR, xRes1, yR, ST_DASH);

const zPts = linspace(uMin, uMax, 220).map((u) => {
  const z = Math.sqrt(1 + Q * Q * Math.pow(u - 1 / u, 2));
  return [mx(x1, u), myZ(z)];
});
polyline(zPts, ST_Z);
circle(xRes1, yR, 0.06, ST_DOT_Z);

label("$R$", x1, yR, { anchor: "left", dx: -0.14, size: 8.5 });
label("$omega_0$", xRes1, 0, { anchor: "below", dy: -0.14, size: 8.5 });
label("$omega$", x1 + W, 0, { anchor: "below", dy: -0.14, size: 8.5 });
label("$|overline(Z)(omega)|$", x1 + W / 2, H, { anchor: "above", dy: 0.14, size: 9 });
label("capacitivo", x1 + 0.78, yR * 0.45, { anchor: "center", size: 7.5, color: "#666666" });
label("induttivo", x1 + 2.65, yR * 0.45, { anchor: "center", size: 7.5, color: "#666666" });

// --- Pannello destro: |V_R / V| ---
line(x2, 0, x2 + W, 0, ST_AXIS);
line(x2, 0, x2, H, ST_AXIS);

const xRes2 = mx(x2, 1.0);
const yOne = myVr(1.0);
line(xRes2, 0, xRes2, yOne, ST_DASH);
line(x2, yOne, xRes2, yOne, ST_DASH);

const vrPts = linspace(0.05, uMax, 220).map((u) => {
  const vr = 1 / Math.sqrt(1 + Q * Q * Math.pow(u - 1 / u, 2));
  return [mx(x2, u), myVr(vr)];
});
polyline(vrPts, ST_VR);
circle(xRes2, yOne, 0.06, ST_DOT_VR);

label("$1$", x2, yOne, { anchor: "left", dx: -0.14, size: 8.5 });
label("$0$", x2, 0, { anchor: "left", dx: -0.14, size: 8.5 });
label("$omega_0$", xRes2, 0, { anchor: "below", dy: -0.14, size: 8.5 });
label("$omega$", x2 + W, 0, { anchor: "below", dy: -0.14, size: 8.5 });
label("$|overline(V)_R| \\/ |overline(V)|$", x2 + W / 2, H, { anchor: "above", dy: 0.14, size: 9 });
```)