#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Taglio nelle sezioni sottili

Nelle sezioni composte a parete sottile ($s << b$), come i profili a doppio T o a C, la distribuzione delle tensioni tangenziali nelle ali dipende dal modello adottato. Nel modello a *sezione spessa* si applica la formula di Jourawski con corde orizzontali parallele all'asse $z$, calcolando la sola componente $tau_(x y) (y) = T_y S_z (y) \/ (I_z b (y))$ e trascurando le $tau_(x z)$ nelle ali; al passaggio dall'ala all'anima, la riduzione brusca della corda $b (y)$ a parità di $S_z (y)$ produce un salto della tensione.

Nel modello a *sezione sottile*, nell'ipotesi di #ipotesi[spessore $s$ piccolo rispetto alle dimensioni della sezione], le tensioni nelle ali seguono la linea media e la componente $tau_(x z)$ non è più trascurabile. Introducendo lungo l'ala l'ascissa $xi$ dal bordo libero e tagliando con una corda verticale di lunghezza $s$, il baricentro della porzione isolata giace sulla linea media a distanza costante $h \/ 2 - s \/ 2$ dall'asse $z$. Il momento statico varia linearmente con $xi$:

$ S_z (xi) = s xi (h / 2 - s / 2) $

La formula di Jourawski fornisce quindi un andamento lineare di $tau_(x z)$ lungo l'ala:

$ tau_(x z) (xi) = (T_y S_z (xi)) / (I_z s) $

Nell'anima verticale l'andamento di $tau_(x y)$ resta invece parabolico come nel modello a sezione spessa: il flusso di taglio converge dalle due semiali superiori verso l'anima, scende nel verso di $T_y$ e si ridistribuisce simmetricamente nelle semiali inferiori.

A titolo di confronto, consideriamo un profilo HEB 200 ($h = 200 "mm"$, larghezza ali $200 "mm"$, spessore ali $s = 15 "mm"$, spessore anima $9 "mm"$, $A = 7530 thin "mm"^2$, $I_z = 55 thin 134 thin 750 thin "mm"^4$) soggetto a $T_y = 100 "kN"$. Nel modello a sezione spessa, sull'ala superiore ($S_z = 277 thin 500 thin "mm"^3$) si ottiene $tau_(x y, a) = 2.5 "MPa"$; all'attacco dell'anima la tensione sale a $tau_(x y, b) = 55.9 "MPa"$ e raggiunge al baricentro ($S_z = 310 thin 012.5 thin "mm"^3$) il massimo $tau_(x y, c) = 62.5 "MPa"$. Nel modello a sezione sottile, per metà ala ($xi = 100 "mm"$) si ha $S_z = 138 thin 750 thin "mm"^3$ e quindi:

$ tau_(x z) = (100 thin 000 dot 138 thin 750) / (55 thin 134 thin 750 dot 15) = 16.8 "MPa" $

#fig-safe(include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig20.typ", caption: [Distribuzione delle tensioni tangenziali nel modello a sezione sottile per una HEB 200 con $T_y = 100 "kN"$.]) /* figura materiale-c6-p8-01, pagina 9: Sezione a doppio T HEB 200 quotata ($200$, $200$, $15$, $9$) con assi $y, z$ e distribuzio */

#nota[I due modelli differiscono solo nelle ali: poiché $tau_(x z) = 16.8 "MPa"$ supera nettamente $tau_(x y, a) = 2.5 "MPa"$, il modello a sezione sottile è più cautelativo per l'ala. Entrambi restano approssimazioni di primo ordine, superabili solo con metodi numerici (FEM).]

== Centro di taglio-torsione

Per analogia con lo sforzo normale puro (retta d'azione passante per il baricentro $G$), una sezione è in condizioni di _taglio puro_ senza torsione soltanto se la retta d'azione del taglio passa per il *centro di taglio-torsione* (CTT), punto che disaccoppia l'effetto del taglio da quello del momento torcente. Se la retta d'azione di $T_y$ dista $L$ dal CTT, si trasporta $T_y$ nel CTT aggiungendo il momento torcente di trasporto $M_t = T_y L$, e le tensioni totali si ottengono sovrapponendo taglio e torsione.

La posizione del CTT si individua immediatamente nei seguenti casi:

- con un solo asse di simmetria, il CTT giace su tale asse;
- con due assi di simmetria, il CTT coincide con la loro intersezione e quindi con $G$ (rettangolo, cerchio, doppio T);
- nelle sezioni sottili a tratti rettilinei concorrenti (sezioni a T o a L), il CTT coincide con l'intersezione delle linee medie.

#figrid(
  [
    Quando il CTT non è noto per simmetria, come nella sezione aperta a C, lo si determina imponendo l'equivalenza statica tra il taglio $T_y$ applicato nel CTT e le risultanti delle tensioni tangenziali nei tratti della sezione: $T_z = integral_A tau_(x z) dif A$ nelle due ali (coppia di braccio $h$) e $T_y = integral_A tau_(x y) dif A$ nell'anima.
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig21.typ" /* figura materiale-c6-p8-02, pagina 17: Sezione aperta sottile a C con assi $y, z$, baricentro $G$, centro di taglio CTT sull'asse */
  ],
)

Nell'ipotesi di #ipotesi[parete sottile con tensioni di taglio date da Jourawski], l'equivalenza alla rotazione rispetto a $G$ fornisce la distanza $d$ del CTT dal baricentro:

$ T_y d = T_z h + T_y d_G ==> d = d_G + T_z / T_y h $

dove $d_G$ è la distanza tra $G$ e la linea media dell'anima e $h$ la distanza tra le linee medie delle ali.

#nota-attenzione(titolo: "Attenzione — Taglio passante per il baricentro")[Quando il CTT non coincide con $G$, un taglio la cui retta d'azione passa per il baricentro produce un momento torcente $M_t = T_y d$. Nelle sezioni aperte sottili, a causa della bassa rigidezza torsionale, le tensioni tangenziali da torsione possono superare di un ordine di grandezza quelle dovute al taglio.]

#v(-0.4em)
=== Esempio: sezione sottile a C

#[
#show math.equation.where(block: true): set block(above: 0.65em, below: 0.65em)
Consideriamo una mensola con sezione a C ($b = 50 "mm"$, $s = 4 "mm"$, $h = 80 "mm"$, $d_G = 14 "mm"$, $I_z = 812 thin 480 thin "mm"^4$) caricata all'estremità da $T_y = 1000 "N"$ passante per $G$. Sull'ala superiore si ha $S_z (xi) = xi s h \/ 2$ e $tau_(x z) (xi) = T_y h xi \/ (2 I_z)$; integrando lungo $b$ si ottengono $T_z$ e la posizione del CTT:

$ T_z = integral_0^b tau_(x z) s dif xi = (T_y h s b^2) / (4 I_z) = 246.2 "N" quad ==> quad d = d_G + T_z / T_y h = 33.7 "mm" $

Nell'anima verticale il momento statico è massimo sull'asse $z$ ($y = 0$), dove $S_z (0) = (b + s \/ 2) s h \/ 2 + (s \/ 2) (h \/ 2 - s \/ 2)^2 = 11 thin 208 thin "mm"^3$, da cui la tensione massima da taglio:

$ tau_(x y, "max")^"taglio" = (T_y S_z (0)) / (I_z s) = 3.4 "MPa" $

Trasportando $T_y$ da $G$ al CTT nasce il momento torcente $M_t = T_y d = 33.7 "N" dot "m"$. Con il fattore di rigidezza torsionale $I_t = (h - s) s^3 \/ 3 + 2 (b + s \/ 2) s^3 \/ 3 = 3840 thin "mm"^4$, la tensione massima da torsione vale:

$ tau_(x y, "max")^"torsione" = (M_t s) / I_t = (T_y d s) / I_t = 35.1 "MPa" $

In una sezione aperta il flusso torsionale circola chiuso nello spessore (sale su un bordo dell'anima e scende sull'altro): sul bordo interno dell'anima sull'asse $z$ (punto $P$) ha lo stesso verso del taglio $T_y$ e i due contributi si sommano (mentre sul bordo esterno si sottraggono):

$ tau_(x y, "max") = tau_(x y, "max")^"taglio" + tau_(x y, "max")^"torsione" = 3.4 + 35.1 = 38.5 "MPa" $
]
