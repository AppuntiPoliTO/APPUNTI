#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Esercitazione 5 — Tensioni normali

== Richiami teorici: formule, metodi e derivazioni

*Metodi risolutivi, ipotesi e convenzioni.* Il calcolo delle tensioni normali in travi snelle soggette a sforzo normale e flessione retta o deviata si basa sulla teoria di Saint-Venant nelle ipotesi di #ipotesi[materiale elastico lineare] (legge di Hooke $sigma_(x x) = E epsilon_(x x)$), #ipotesi[sezioni piane che si mantengono piane e ortogonali all'asse deformato] (Navier-Bernoulli), #ipotesi[piccoli spostamenti] e riferimento a una #ipotesi[terna baricentrica principale d'inerzia] $(x, y, z)$, con $x$ lungo l'asse della trave (uscente dalla sezione) e piano $y$-$z$ nel piano della sezione ($y$ verso l'alto, $z$ verso sinistra). Con questa convenzione destrorsa FMS: $N > 0$ indica trazione; un vettore momento $M_(f z)$ concorde con $+z$ comprime le fibre con $y > 0$ e tende quelle con $y < 0$; un vettore $M_(f y)$ concorde con $+y$ tende le fibre con $z > 0$ e comprime quelle con $z < 0$.

*Derivazione della formula di Navier e dell'asse neutro.* Per l'ipotesi cinematica di Navier-Bernoulli la deformazione assiale varia linearmente sulla sezione: $epsilon_(x x) (y, z) = epsilon_0 - k_z y + k_y z$, dove $epsilon_0$ è la dilatazione baricentrica e $k_z, k_y$ sono le curvature. Applicando Hooke ($sigma_(x x) = E epsilon_(x x)$) e imponendo l'equivalenza statica rispetto agli assi baricentrici principali ($integral_A y dif A = integral_A z dif A = integral_A y z dif A = 0$) si ottiene:
$ N = integral_A sigma_(x x) dif A = E A epsilon_0 , quad M_(f z) = -integral_A y sigma_(x x) dif A = E I_z k_z , quad M_(f y) = integral_A z sigma_(x x) dif A = E I_y k_y $
Ricavando $epsilon_0$, $k_z$ e $k_y$ e sostituendoli in $sigma_(x x) = E (epsilon_0 - k_z y + k_y z)$ segue la formula di Navier. L'*asse neutro* è il luogo dei punti a tensione nulla, definito da $sigma_(x x) (y, z) = 0$.

*Derivazione dello spostamento assiale.* Dalla congruenza assiale $epsilon_(x x) = (dif u) / (dif x)$ e dalla legge di Hooke ($sigma_(x x) = N (x) / A (x)$) si ha $(dif u) / (dif x) = N (x) / (E A (x))$. Integrando lungo l'asse su tratti omogenei a sezione e sforzo normale costanti si ottiene l'allungamento complessivo $Delta l_("tot") = sum_(i=1)^n (N_i L_i) / (E_i A_i)$.

#nota-metodo(titolo: "Formule da usare e significato dei simboli — Tensioni normali")[
  - *Formula di Navier (tensoflessione deviata):* $sigma_(x x) (y, z) = N / A - (M_(f z) / I_z) y + (M_(f y) / I_y) z$
  - *Flessione retta (tensioni estreme):* $sigma_("max") = plus.minus |M_f| / W$, con modulo di resistenza $W = I / y_("max")$.
  - *Flessione deviata su sezione circolare:* $M_f = sqrt(M_(f z)^2 + M_(f y)^2)$, $quad sigma_("max") = plus.minus M_f / W$.
  - *Spostamento e allungamento assiale:* $u (x) = u (0) + integral_0^x (N (xi)) / (E A (xi)) dif xi$, $quad Delta l_("tot") = sum_(i=1)^n (N_i L_i) / (E_i A_i)$.

  #table(
    columns: (1.5fr, 1fr, 1.3fr, 1.3fr),
    inset: 4.5pt,
    align: (left, center, center, center),
    [*Sezione*], [*Area $A$*], [*Inerzie $I_z, I_y$*], [*Moduli $W_z, W_y$*],
    [Rettangolare ($b times h$)], [$b h$], [$(b h^3) / 12 , quad (h b^3) / 12$], [$(b h^2) / 6 , quad (h b^2) / 6$],
    [Quadrata (lato $h$)], [$h^2$], [$h^4 / 12$ (ogni asse baric.)], [$h^3 / 6$ (lati), $quad h^3 / (6 sqrt(2))$ (diag.)],
    [Circolare ($d = 2 r$)], [$pi r^2 = (pi d^2) / 4$], [$I_z = I_y = (pi d^4) / 64$], [$W = (pi d^3) / 32$],
  )
  *Simboli e unità:* $N$ sforzo normale [`"N"`]; $M_(f z), M_(f y)$ momenti flettenti [`"N" dot "mm"`]; $A$ area [`"mm"^2`]; $I_z, I_y$ momenti d'inerzia principali [`"mm"^4`]; $W$ modulo di resistenza [`"mm"^3`]; $E$ modulo di Young e $sigma_(x x)$ tensione normale [`"MPa" = "N/mm"^2`].
]

#nota-attenzione(titolo: "Attenzione — Errori frequenti")[
  - *Segni dei momenti:* verificare sempre fisicamente quali fibre sono tese e quali compresse con la regola della mano destra invece di affidarsi meccanicamente ai segni.
  - *Unità di misura:* convertire i momenti da `"N" dot "m"` a `"N" dot "mm"` ($times 10^3$) prima di dividere per $I$ [`"mm"^4`] o $W$ [`"mm"^3`] per ottenere direttamente `"MPa"`.
  - *Assi principali e sezione ruotata:* la formula di Navier vale solo su assi baricentrici principali; ruotando un quadrato di $45 degree$ l'inerzia $I_z = h^4 / 12$ non cambia, ma $y_("max")$ cresce di $sqrt(2)$ e la resistenza $W_z$ diminuisce.
]

== Esercizio 1 — Trave incastrata a compressione semplice

#figrid(
  [
    Una trave di sezione rettangolare ($b = 60 "mm"$, $h = 100 "mm"$), incastrata a un estremo, è soggetta all'estremità libera a una forza assiale di compressione $F = 60000 "N"$.

    *Quesito:* calcolare la tensione normale $sigma_(x x)$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-01.typ") /* figura esercitazione-c4-p1-01, pagina 1: Dimensioni target: 8.5 x 3.6 cm (unit: 1cm). Layout: affiancata in figrid (columns: (1fr,  */
  ],
  columns: (1fr, 1.15fr),
)

=== Soluzione

Lo sforzo normale è costante lungo tutta la trave e negativo (compressione): $N = -F = -60000 "N"$. L'area della sezione trasversale e la tensione normale uniforme valgono:
$ A = b dot h = 60 dot 100 = 6000 "mm"^2 , quad sigma_(x x) = frac(N, A) = frac(-60000, 6000) = -10 "MPa" $

*Risultato:* $sigma_(x x) = -10 "MPa"$.

== Esercizio 2 — Trave incastrata a flessione semplice

#figrid(
  [
    La trave di sezione rettangolare dell'Esercizio 1 ($b = 60 "mm"$, $h = 100 "mm"$) è soggetta all'estremità libera a un momento flettente $M_z = 12000 "N" dot "m"$ diretto come in figura (orario nel piano $x y$, quindi vettore momento opposto all'asse $+z$).

    *Quesiti:*
    + Tracciare l'andamento delle tensioni sulla sezione di estremità libera.
    + Calcolare le tensioni massima e minima.
    + Calcolare la tensione nel punto $P (y = -30 "mm", z = -20 "mm")$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-02.typ") /* figura esercitazione-c4-p1-02, pagina 1: Dimensioni target: 8.5 x 3.8 cm (unit: 1cm). Layout: affiancata in figrid (columns: (1fr,  */
  ],
  columns: (1fr, 1.15fr),
)

=== Soluzione

Il momento applicato tende le fibre superiori ($y > 0$, lato $A B$) e comprime le fibre inferiori ($y < 0$, lato $C D$). Essendo il vettore momento diretto lungo $-z$, nella formula di Navier si pone $M_z^("vett") = -12000 "N" dot "m" = -12 times 10^6 "N" dot "mm"$.

Il momento d'inerzia e il modulo di resistenza rispetto all'asse baricentrico $z$ sono:
$ I_z = frac(b h^3, 12) = frac(60 dot 100^3, 12) = 5 times 10^6 "mm"^4 , quad W_z = frac(I_z, h / 2) = frac(b h^2, 6) = 10^5 "mm"^3 $

*1) Andamento delle tensioni.* La distribuzione è lineare in $y$, nulla sull'asse neutro baricentrico $z$ ($y = 0$) e indipendente da $z$:
$ sigma_(x x) (y) = -frac(M_z^("vett"), I_z) y = frac(12 times 10^6, 5 times 10^6) y = 2.4 y quad ["MPa", " con " y " in mm"] $

#figrid(
  [
    *2) Tensioni estreme.* Ai lembi estremi $y = plus.minus h / 2 = plus.minus 50 "mm"$:
    $ sigma_("max") = +frac(|M_z|, W_z) = +frac(12 times 10^6, 10^5) = +120 "MPa" $
    $ sigma_("min") = -frac(|M_z|, W_z) = -120 "MPa" $

    *3) Tensione nel punto $P (-30 "mm", -20 "mm")$.* La coordinata $z$ non interviene nella flessione retta attorno a $z$:
    $ sigma_(x x) (-30, -20) = 2.4 dot (-30) = -72 "MPa" $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-03.typ") /* figura esercitazione-c4-p1-03: Dimensioni target: 7.8 x 4.4 cm (unit: 1cm). Layout: affiancata in figrid (columns: (1.05f */
  ],
  columns: (1.05fr, 0.95fr),
)

*Risultati:* $sigma_("max") = +120 "MPa"$, $quad sigma_("min") = -120 "MPa"$, $quad sigma_(x x) (-30, -20) = -72 "MPa"$.

== Esercizio 3 — Tensoflessione deviata su sezione rettangolare

#figrid(
  [
    Una sezione rettangolare ($b = 40 "mm"$, $h = 80 "mm"$) è soggetta contemporaneamente ai momenti flettenti $M_z = 10000 "N" dot "m"$ e $M_y = 4000 "N" dot "m"$ e a uno sforzo normale di trazione $N = 64000 "N"$, orientati come in figura.

    *Quesito:* calcolare le tensioni normali nei quattro vertici $A$, $B$, $C$, $D$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-04.typ") /* figura esercitazione-c4-p1-04, pagina 2: Dimensioni target: 8.0 x 4.2 cm (unit: 1cm). Layout: affiancata in figrid (columns: (1fr,  */
  ],
  columns: (1fr, 1.15fr),
)

=== Soluzione

Le caratteristiche geometriche della sezione rispetto agli assi baricentrici principali $y, z$ sono:
$ A = b h = 3200 "mm"^2 , quad I_z = frac(b h^3, 12) = 1.707 times 10^6 "mm"^4 , quad I_y = frac(h b^3, 12) = 4.267 times 10^5 "mm"^4 $

Si valutano separatamente il contributo assiale e i moduli dei contributi flessionali ai lembi estremi ($|y| = h / 2 = 40 "mm"$, $|z| = b / 2 = 20 "mm"$):
$ sigma_N = frac(N, A) = frac(64000, 3200) = +20.0 "MPa" $
$ |sigma_(M_z)| = frac(M_z, W_z) = frac(10 times 10^6, (40 dot 80^2) / 6) = 234.38 "MPa" , quad |sigma_(M_y)| = frac(M_y, W_y) = frac(4 times 10^6, (80 dot 40^2) / 6) = 187.50 "MPa" $

Poiché $M_z$ è concorde con $+z$ (comprime $y > 0$, tende $y < 0$) e $M_y$ è concorde con $+y$ (tende $z > 0$, comprime $z < 0$), si applica la sovrapposizione $sigma_(x x) (y, z) = sigma_N - (M_z / I_z) y + (M_y / I_y) z$:

#table(
  columns: (0.7fr, 1.15fr, 2.25fr, 0.9fr),
  inset: 5pt,
  align: (center, center, left, right),
  [*Vertice*], [*Coordinate $(y, z)$*], [*Sovrapposizione dei contributi [`"MPa"`]*], [*$sigma_(x x)$ [`"MPa"`]*],
  [$A$], [$(+40, +20) "mm"$], [$+20.0 - 234.38 + 187.50$], [$-26.9$],
  [$B$], [$(+40, -20) "mm"$], [$+20.0 - 234.38 - 187.50$], [$-401.9$],
  [$C$], [$(-40, -20) "mm"$], [$+20.0 + 234.38 - 187.50$], [$+66.9$],
  [$D$], [$(-40, +20) "mm"$], [$+20.0 + 234.38 + 187.50$], [$+441.9$],
)

*Risultati:* $sigma_(x, A) = -26.9 "MPa"$, $quad sigma_(x, B) = -401.9 "MPa"$, $quad sigma_(x, C) = +66.9 "MPa"$, $quad sigma_(x, D) = +441.9 "MPa"$.

== Esercizio 4 — Flessione deviata su sezione circolare

Una sezione circolare piena di diametro $d = 50 "mm"$ è soggetta ai momenti flettenti $M_z = 5000 "N" dot "m"$ e $M_y = 3000 "N" dot "m"$.

*Quesito:* calcolare le tensioni normali massima e minima.

=== Soluzione

Per la simmetria polare della sezione circolare, ogni diametro è asse principale d'inerzia con uguale momento d'inerzia e uguale modulo di resistenza:
$ I = frac(pi d^4, 64) = frac(pi dot 50^4, 64) = 3.068 times 10^5 "mm"^4 , quad W = frac(pi d^3, 32) = frac(pi dot 50^3, 32) = 1.227 times 10^4 "mm"^3 $

Componendo i due momenti ortogonali si ottiene il momento flettente risultante $M_f$ (il cui vettore coincide con l'asse neutro baricentrico):
$ M_f = sqrt(M_z^2 + M_y^2) = sqrt(5000^2 + 3000^2) = 5831 "N" dot "m" = 5.831 times 10^6 "N" dot "mm" $

Le tensioni estreme agiscono nei due punti del contorno a distanza massima $r = d / 2 = 25 "mm"$ dall'asse neutro:
$ sigma_("max") = +frac(M_f, W) = +frac(5.831 times 10^6, 1.227 times 10^4) approx +475 "MPa" , quad sigma_("min") = -475 "MPa" $

*Risultati:* $sigma_("max") = +475 "MPa"$, $quad sigma_("min") = -475 "MPa"$.

== Esercizio 5 — Asta in acciaio con carichi assiali multipli

#figrid(
  [
    Un'asta in acciaio ($E = 210000 "MPa"$) a sezione circolare costante di raggio $r = 25 "mm"$ è suddivisa in tre tratti di lunghezze $L_1 = 400 "mm"$, $L_2 = 800 "mm"$ e $L_1 = 400 "mm"$, ed è caricata assialmente da due forze di trazione alle estremità $Q = 30000 "N"$ e da due forze interne $P = 10000 "N"$ rivolte verso il centro.

    *Quesito:* calcolare la massima tensione normale $sigma_(x x)$ e l'allungamento totale $Delta l_("tot")$ dell'asta.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-05.typ") /* figura esercitazione-c4-p1-05, pagina 2: Dimensioni target: 8.5 x 3.2 cm (unit: 1cm). Layout: affiancata in figrid (columns: (1fr,  */
  ],
  columns: (1fr, 1.15fr),
)

=== Soluzione

L'area della sezione trasversale è costante lungo l'intera asta:
$ A = pi r^2 = pi dot 25^2 = 1963.5 "mm"^2 $

*1) Sforzo normale e tensione massima.* Sezionando progressivamente l'asta da sinistra verso destra (equilibrio alla traslazione assiale):
- *Tratti laterali* ($L_1 = 400 "mm"$): $N_1 = N_3 = +Q = +30000 "N"$ (trazione).
- *Tratto centrale* ($L_2 = 800 "mm"$): la forza interna $P$ riduce la trazione, quindi $N_2 = Q - P = 30000 - 10000 = +20000 "N"$.

La tensione normale massima si raggiunge nei due tratti laterali:
$ sigma_(x, "max") = frac(N_1, A) = frac(30000, 1963.5) = 15.3 "MPa" $

*2) Allungamento totale.* Sommando gli allungamenti elastici dei tre tratti:
$ Delta l_1 = Delta l_3 = frac(N_1 L_1, E A) = frac(30000 dot 400, 210000 dot 1963.5) = 0.0291 "mm" , quad Delta l_2 = frac(N_2 L_2, E A) = frac(20000 dot 800, 210000 dot 1963.5) = 0.0388 "mm" $
$ Delta l_("tot") = 2 Delta l_1 + Delta l_2 = 2 (0.0291) + 0.0388 = 0.097 "mm" $

*Risultati:* $sigma_(x, "max") = 15.3 "MPa"$, $quad Delta l_("tot") = 0.097 "mm"$.

== Esercizio 6 — Asta a gradino incastrata soggetta a trazione

#figrid(
  [
    Una trave in acciaio ($E = 210000 "MPa"$) incastrata a sinistra è costituita da due tratti di uguale lunghezza $L = 300 "mm"$: il tratto 1 (lato incastro) ha area $A = 375 "mm"^2$, il tratto 2 (lato libero) ha area $2 A = 750 "mm"^2$. All'estremità libera agisce una forza assiale di trazione $F = 50000 "N"$.

    *Quesito:* determinare la legge di variazione dello sforzo normale $N (x)$, della tensione normale $sigma_(x x) (x)$ e dello spostamento assiale $u (x)$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-06.typ") /* figura esercitazione-c4-p1-06, pagina 2: Dimensioni target: 8.5 x 3.4 cm (unit: 1cm). Layout: affiancata in figrid (columns: (1fr,  */
  ],
  columns: (1fr, 1.15fr),
)

=== Soluzione

*1) Sforzo normale $N (x)$.* In assenza di forze assiali intermedie, lo sforzo normale è costante lungo tutta l'asta ($0 lt.eq x lt.eq 2 L$):
$ N (x) = +F = +50000 "N" = +50 "kN" $

#fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-07.typ") /* figura esercitazione-c4-p1-07, pagina 4: Dimensioni target: 11.5 x 3.0 cm (unit: 1cm). Layout: piena larghezza. Diagramma rettangol */

*2) Tensione normale $sigma_(x x) (x)$.* È costante a tratti con un salto al cambio di sezione in $x = L$:
$ sigma_1 = frac(F, A) = frac(50000, 375) = 133.3 "MPa" approx 133 "N/mm"^2 , quad sigma_2 = frac(F, 2 A) = frac(50000, 750) = 66.7 "MPa" approx 67 "N/mm"^2 $

#fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-08.typ") /* figura esercitazione-c4-p1-08, pagina 4: Dimensioni target: 11.5 x 3.2 cm (unit: 1cm). Layout: piena larghezza. Diagramma a gradino */

*3) Spostamento assiale $u (x)$.* Integrando $(dif u) / (dif x) = sigma_(x x) (x) / E$ con condizione d'incastro $u (0) = 0$, lo spostamento è lineare a tratti con pendenza dimezzata nel tratto 2 (rigidezza doppia):
- *Tratto 1* ($0 lt.eq x lt.eq L$): $u (x) = (F / (E A)) x$, da cui al cambio di sezione:
  $ u_1 = u (L) = frac(50000 dot 300, 210000 dot 375) = 0.1905 "mm" approx 0.19 "mm" $
- *Tratto 2* ($L lt.eq x lt.eq 2 L$): $u (x) = u_1 + (F / (2 E A)) (x - L)$, con allungamento proprio del tratto 2 e spostamento totale:
  $ Delta u_2 = frac(F L, 2 E A) = frac(u_1, 2) = 0.0952 "mm" approx 0.095 "mm" , quad u_("tot") = u (2 L) = u_1 + Delta u_2 = 0.286 "mm" $

#fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-09.typ") /* figura esercitazione-c4-p1-09, pagina 4: Dimensioni target: 11.5 x 3.4 cm (unit: 1cm). Layout: piena larghezza. Diagramma bilineare */

*Risultati:* $N = 50 "kN"$; $quad sigma_1 = 133 "MPa"$, $sigma_2 = 67 "MPa"$; $quad u_1 = 0.19 "mm"$, $Delta u_2 = 0.095 "mm"$, $u_("tot") = 0.286 "mm"$.

== Esercizio 7 — Orientamento ottimale di una trave a sezione quadrata

Una trave incastrata a sezione quadrata di lato $h$ è sottoposta a una forza verticale $F$ all'estremità libera. Si confrontano due orientamenti della sezione rispetto al piano di sollecitazione:
- *Possibilità a):* piano di sollecitazione parallelo ai lati del quadrato.
- *Possibilità b):* piano di sollecitazione contenente una diagonale del quadrato (sezione ruotata di $45 degree$).

#fig-safe(include "../../figs/esercitazione-5---tensioni-normali/esercitazione-c4-p1-10.typ") /* figura esercitazione-c4-p1-10, pagina 3: Dimensioni target: 15.2 x 4.6 cm (unit: 1cm). Layout: piena larghezza (figura multi-pannel */

*Quesito:* determinare l'orientamento più conveniente dal punto di vista della resistenza a flessione.

=== Soluzione

A parità di forza $F$ e luce $L$, il momento flettente massimo all'incastro $M_("max") = F L$ è identico nei due casi. Per simmetria della sezione quadrata, ogni retta baricentrica è asse principale d'inerzia con lo *stesso momento d'inerzia*:
$ I_(z, a) = I_(z, b) = frac(h^4, 12) $

Varia invece la distanza massima $y_("max")$ delle fibre più sollecitate dall'asse neutro $z$, e quindi il modulo di resistenza a flessione $W_z = I_z / y_("max")$:
- *Possibilità a)* (lati paralleli a $F$): $y_("max", a) = frac(h, 2) ==> W_(z, a) = frac(h^4 / 12, h / 2) = frac(h^3, 6)$.
- *Possibilità b)* (diagonale parallela a $F$): $y_("max", b) = frac(h sqrt(2), 2) ==> W_(z, b) = frac(h^4 / 12, h sqrt(2) / 2) = frac(h^3, 6 sqrt(2))$.

Il rapporto tra le tensioni massime nei due orientamenti vale:
$ frac(sigma_("max", b), sigma_("max", a)) = frac(W_(z, a), W_(z, b)) = frac(y_("max", b), y_("max", a)) = sqrt(2) approx 1.414 $

La *possibilità a)* è nettamente più conveniente: a parità di carico riduce la tensione massima di un fattore $sqrt(2)$ (circa $-29.3 "%"$), mentre la disposizione a rombo incrementa la tensione di picco del $+41.4 "%"$ sugli spigoli superiore e inferiore.

*Risultato:* possibilità a).
