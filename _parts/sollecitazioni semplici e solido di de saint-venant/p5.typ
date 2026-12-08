#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Flessione in sezione generica

Consideriamo una sezione trasversale generica riferita agli assi centrali principali d'inerzia $y$ e $z$, soggetta a flessione retta prodotta dal momento flettente $M_(f z)$. Secondo la convenzione di segno adottata, $M_(f z)$ è positivo quando tende le fibre inferiori ($y < 0$) e comprime quelle superiori ($y > 0$); dalla formula di Navier la tensione normale vale:

$ sigma_(x x) = - M_(f z) / I_z y $

La tensione $sigma_(x x)$ varia linearmente con la distanza $y$ dall'asse neutro baricentrico $z$, pertanto i punti più sollecitati sono quelli più distanti da esso. In una sezione non simmetrica rispetto all'asse $z$, la distanza massima nella zona compressa $y'_"max"$ e quella nella zona tesa $y''_"max"$ sono diverse tra loro; le corrispondenti tensioni normali massime in valore assoluto risultano:

$ sigma'_"max" = abs((M_(f z) y'_"max") / I_z), quad sigma''_"max" = abs((M_(f z) y''_"max") / I_z) $

Definendo i due *moduli di resistenza a flessione* della sezione trasversale:

$ W'_(f z) = I_z / abs(y'_"max"), quad W''_(f z) = I_z / abs(y''_"max") $

le tensioni estreme di compressione e di trazione si riscrivono in forma compatta:

$ sigma'_"max" = abs(M_(f z) / W'_(f z)), quad sigma''_"max" = abs(M_(f z) / W''_(f z)) $

Quando la sezione è simmetrica rispetto all'asse neutro $z$, si ha $abs(y'_"max") = abs(y''_"max") = y_"max"$ e un unico modulo di resistenza $W_(f z) = I_z \/ y_"max"$, cosicché le tensioni massime di trazione e compressione hanno lo stesso valore assoluto $sigma_"max" = abs(M_(f z)) \/ W_(f z)$.

=== Moduli di resistenza per sezioni simmetriche notevoli

Per le principali geometrie simmetriche riferite agli assi baricentrici $y$ e $z$, il momento d'inerzia $I_z$, il modulo di resistenza $W_(f z)$ e la tensione massima $sigma_"max"$ assumono le seguenti espressioni:

- *sezione rettangolare* di base $b$ e altezza $h$ ($y_"max" = h \/ 2$):
  $ I_z = (b h^3) / 12, quad W_(f z) = (b h^2) / 6, quad sigma_"max" = (6 abs(M_(f z))) / (b h^2) $
- *sezione circolare piena* di diametro $D$ ($y_"max" = D \/ 2$):
  $ I_z = (pi D^4) / 64, quad W_(f z) = (pi D^3) / 32, quad sigma_"max" = (32 abs(M_(f z))) / (pi D^3) $
- *sezione circolare cava* di diametro esterno $D$ e interno $d$ ($y_"max" = D \/ 2$):
  $ I_z = (pi (D^4 - d^4)) / 64, quad W_(f z) = (pi (D^4 - d^4)) / (32 D), quad sigma_"max" = (32 D abs(M_(f z))) / (pi (D^4 - d^4)) $

#nota[A parità di area trasversale, la sezione circolare cava concentra il materiale lontano dall'asse neutro e presenta quindi un momento d'inerzia $I_z$ e un modulo di resistenza $W_(f z)$ sensibilmente maggiori rispetto alla sezione circolare piena.]

#domanda-esame(numero: 11)[Nella flessione deviata, ricavare l'asse neutro e dimostrare in quali casi è perpendicolare all'asse di sollecitazione.]
== Flessione deviata e asse neutro

Quando su una sezione trasversale riferita agli assi principali d'inerzia $y$ e $z$ agiscono simultaneamente entrambi i momenti flettenti $M_(f z)$ e $M_(f y)$, la distribuzione delle tensioni normali si ricava, nell'ipotesi di #ipotesi[materiale elastico lineare e piccoli spostamenti], applicando il principio di sovrapposizione degli effetti:

$ sigma_(x x) = sigma_(x x, M_(f z)) + sigma_(x x, M_(f y)) = - M_(f z) / I_z y + M_(f y) / I_y z $

L'*asse neutro* è il luogo dei punti della sezione nei quali la tensione normale si annulla. Imponendo $sigma_(x x) = 0$ si ricava l'equazione della retta baricentrica che lo rappresenta:

$ - M_(f z) / I_z y + M_(f y) / I_y z = 0 ==> z = M_(f z) / M_(f y) dot I_y / I_z y $

L'asse neutro non coincide più con uno degli assi coordinati $y$ o $z$, e la sua inclinazione $beta$ rispetto all'asse $y$ è determinata dal rapporto:

$ tan beta = z / y = M_(f z) / M_(f y) dot I_y / I_z $

Il momento flettente risultante ha modulo $M_f = sqrt(M_(f z)^2 + M_(f y)^2)$ e agisce attorno a un asse inclinato rispetto all'asse $y$ di un angolo $theta$ tale che:

$ tan theta = M_(f z) / M_(f y) $

Sostituendo questa relazione nell'espressione di $tan beta$, si ottiene il legame diretto tra l'orientazione dell'asse neutro e quella del momento risultante:

$ tan beta = tan theta dot I_y / I_z $

Per verificare il rapporto tra asse neutro e *asse di sollecitazione*, consideriamo una trave a mensola di lunghezza $l$ e sezione rettangolare, caricata all'estremità libera da una forza $P$ passante per il baricentro e inclinata di un angolo $theta$ rispetto all'asse $z$. Le componenti del carico valgono $P sin theta$ lungo $-y$ e $P cos theta$ lungo $-z$, e generano all'incastro i momenti flettenti di modulo $abs(M_(f z)) = P l sin theta$ e $abs(M_(f y)) = P l cos theta$, il cui rapporto restituisce proprio $tan theta = abs(M_(f z)) \/ abs(M_(f y))$.

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Poiché l'asse di sollecitazione (retta d'azione di $P$) è inclinato di $theta$ rispetto all'asse $z$, la retta a esso perpendicolare forma il medesimo angolo $theta$ con l'asse $y$. Nella sezione rettangolare i momenti d'inerzia principali sono diversi ($I_z != I_y$), quindi $tan beta = tan theta dot (I_y \/ I_z) != tan theta$ e dunque $beta != theta$: l'asse neutro non è perpendicolare all'asse di sollecitazione e nessuno dei due coincide con gli assi principali d'inerzia. Questo regime prende il nome di *flessione deviata*.
  ],
  [
    #fig-safe(image("../../figs/materiale-c6-p5-01.jpg")) /* figura materiale-c6-p5-01, pagina 15: Mostrare la sezione rettangolare con assi principali baricentrici $y$ (verso l'alto) e $z$ */
  ],
)

Dalla relazione $tan beta = tan theta dot (I_y \/ I_z)$ discende che l'asse neutro è perpendicolare all'asse di sollecitazione ($beta = theta$, ovvero asse neutro parallelo all'asse del momento risultante $M_f$) esclusivamente in due casi:

- quando la sezione possiede momenti d'inerzia principali uguali ($I_z = I_y$), per cui $tan beta = tan theta$ per qualunque direzione del carico: è il caso delle sezioni circolari (piene o cave) e delle sezioni quadrate, nelle quali ogni asse baricentrico è principale d'inerzia e non si verifica mai flessione deviata;
- quando la sollecitazione agisce lungo uno degli assi principali d'inerzia ($M_(f z) = 0$ oppure $M_(f y) = 0$, cioè $theta = 0$ oppure $theta = 90 degree$), caso in cui si ricade nella flessione retta e l'asse neutro coincide con l'altro asse principale d'inerzia.

In ogni altra configurazione ($I_z != I_y$ con $M_(f z) != 0$ e $M_(f y) != 0$), l'orientazione dell'asse neutro dipende sia dai momenti flettenti sia dalle caratteristiche geometriche della sezione ($I_y \/ I_z$).

#domanda-esame(numero: 12)[Cosa accade all'asse neutro se alla flessione si aggiunge uno sforzo di compressione? Accompagnare la risposta con un disegno.]
== Presso-flessione e traslazione dell'asse neutro

_Integrazione (non presente nelle slide):_ quando a una flessione retta prodotta dal momento $M_(f z)$ si aggiunge uno sforzo normale assiale $N$, la trave è soggetta a *presso-flessione* (se $N < 0$, compressione) o *tenso-flessione* (se $N > 0$, trazione). Nell'ipotesi di #ipotesi[materiale elastico lineare e piccoli spostamenti], la tensione normale totale si ottiene per sovrapposizione degli effetti:

$ sigma_(x x) (y) = N / A - M_(f z) / I_z y $

L'equazione dell'asse neutro si determina imponendo $sigma_(x x) = 0$, da cui si ricava l'ordinata $y_n$ che individua la nuova posizione dell'asse neutro:

$ N / A - M_(f z) / I_z y_n = 0 ==> y_n = (N I_z) / (A M_(f z)) = (N rho_z^2) / M_(f z) $

dove $rho_z = sqrt(I_z \/ A)$ è il *raggio d'inerzia* della sezione rispetto all'asse baricentrico $z$.

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Consideriamo una flessione retta con $M_(f z) > 0$ (fibre superiori compresse per $y > 0$, fibre inferiori tese per $y < 0$) a cui si aggiunge uno sforzo normale di compressione $N < 0$. Risulta $y_n < 0$: l'asse neutro resta parallelo all'asse $z$, ma *trasla* dal baricentro $G$ verso la zona tesa. La zona compressa si amplia ($y > y_n$) con un incremento in modulo della tensione massima di compressione, mentre la zona tesa si riduce ($y < y_n$) con una diminuzione della tensione massima di trazione. Se il carico di compressione è sufficientemente elevato da rendere $abs(y_n) gt.eq abs(y''_"max")$, l'asse neutro esce dalla sezione e l'intera sezione lavora a compressione.
  ],
  [
    #img-flag("materiale-c6-p5-02", kind: "diagram", desc: "Schema di sovrapposizione delle tensioni normali per presso-flessione su sezione rettangolare alta 5 cm e larga 2.5 cm con baricentro $G$, asse $y$ verticale verso l'alto e asse $z$ orizzontale. A destra della sezione mostrare tre diagrammi affiancati uniti dai simboli $+$ e $=$: (1) diagramma rettangolare uniforme di compressione $N / A$ con frecce entranti a sinistra e segno $-$; (2) diagramma lineare a farfalla di flessione retta $- (M_(f z) / I_z) y$ passante per $G$, negativo in alto ($-$) e positivo in basso ($+$); (3) diagramma risultante lineare $sigma_(x x) = N / A - (M_(f z) / I_z) y$ con asse neutro traslato in basso a quota $y_n < 0$ (linea orizzontale tratteggiata etichettata «asse neutro» e quota $y_n$ da $G$), zona compressa superiore più estesa ($-$) e zona tesa inferiore ridotta ($+$).")
  ],
)

#nota-attenzione(titolo: "Attenzione — Asse neutro in presenza di sforzo normale")[L'asse neutro passa per il baricentro $G$ della sezione soltanto in assenza di sforzo normale ($N = 0$, flessione pura o semplice). In presenza di uno sforzo normale $N != 0$ l'asse neutro trasla parallelamente a sé stesso verso le fibre di segno opposto a $N$ e non è più baricentrico.]
