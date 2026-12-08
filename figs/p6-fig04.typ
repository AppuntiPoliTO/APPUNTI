// Disegno creato con Studio di LocalTypst
#import "@local/jsdraw:0.3.0": jsdraw
#jsdraw(unit: 1cm, ```js
const ST_WALL = { stroke: "black", width: 1.1, fill: "#e2e8f0" };
const ST_HOLE = { stroke: "black", width: 1.0, fill: "white" };
const ST_MED = { stroke: "#1f4e8c", width: 0.9, dash: [5, 3] };
const ST_DIM = { stroke: "#334155", width: 0.65, head: "both", headSize: 0.13, headAngle: 20 };
const ST_EXT = { stroke: "#64748b", width: 0.45 };

const L1 = 3.2; // larghezza esterna
const L2 = 2.2; // altezza esterna
const s1 = 0.28; // top
const s2 = 0.36; // right
const s3 = 0.28; // bottom
const s4 = 0.22; // left

const x0 = -L1 / 2;
const y0 = -L2 / 2;

// Parete esterna e cavità interna
rect(x0, y0, L1, L2, ST_WALL);
rect(x0 + s4, y0 + s3, L1 - s2 - s4, L2 - s1 - s3, ST_HOLE);

// Linea mediana (racchiude Omega)
const xmL = x0 + s4 / 2;
const xmR = x0 + L1 - s2 / 2;
const ymB = y0 + s3 / 2;
const ymT = y0 + L2 - s1 / 2;
rect(xmL, ymB, xmR - xmL, ymT - ymB, { ...ST_MED, fill: null });

// Quote esterne l1, l2
line(x0, y0, x0, y0 - 0.50, ST_EXT);
line(x0 + L1, y0, x0 + L1, y0 - 0.50, ST_EXT);
arrow([x0, y0 - 0.36], [x0 + L1, y0 - 0.36], ST_DIM);
label("$l_1$", [0, y0 - 0.62], { anchor: "center", size: 10 });

line(x0, y0, x0 - 0.55, y0, ST_EXT);
line(x0, y0 + L2, x0 - 0.55, y0 + L2, ST_EXT);
arrow([x0 - 0.40, y0], [x0 - 0.40, y0 + L2], ST_DIM);
label("$l_2$", [x0 - 0.68, 0], { anchor: "center", size: 10 });

// Etichette spessori s1, s2, s3, s4 e area Omega
label("$s_1$", [0.1, y0 + L2 + 0.24], { anchor: "center", size: 9.5 });
label("$s_2$", [x0 + L1 + 0.28, 0.1], { anchor: "center", size: 9.5 });
label("$s_3$", [0.55, y0 + s3 / 2], { anchor: "above", dy: 0.22, size: 9.5 });
label("$s_4$", [x0 - 0.08, 0.55], { anchor: "left", dx: 0.36, size: 9.5 });
label("$Omega$", [0, 0], { anchor: "center", size: 12, color: "#1f4e8c" });
```)
