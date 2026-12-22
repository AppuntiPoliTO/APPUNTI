#import "../../figs/_helpers.typ": fig-safe, img-flag

= Fondamenti di Meccanica Strutturale — Esercitazione 2-3: Reazioni vincolari e caratteristiche di sollecitazione

== Richiami teorici: formule, metodi e derivazioni

*Metodi risolutivi e ipotesi.* Nelle strutture isostatiche piane e spaziali (travi, telai, travature reticolari e alberi di trasmissione) il corpo è assunto rigido per il calcolo delle reazioni vincolari (ipotesi di piccoli spostamenti) e si applicano: (i) le *equazioni cardinali della statica* sull'intera struttura e sulle *sottostrutture* separate dalle cerniere interne; (ii) il *metodo dei nodi* (e di Ritter) per le travature reticolari a nodi cerniera con carichi concentrati nei nodi; (iii) il *metodo della sezione* per ricavare le caratteristiche di sollecitazione (CdS) $N$, $T$, $M_f$, $M_t$; (iv) la *scomposizione sui piani ortogonali* $x y$ e $x z$ per alberi 3D. Per convenzione FMS l'asse trave è $x$, la sezione giace nel piano $y$-$z$: $N > 0$ è trazione, $T > 0$ tende a ruotare il concio in senso orario, $M_f > 0$ tende le fibre inferiori (intradosso); sui montanti verticali il concio locale è ruotato di $90°$ (intradosso indicato dallo schema di riferimento del concio).

*Piccole derivazioni (da dove arrivano le formule).*
- *Relazioni differenziali tra carico, taglio e momento.* Considerando un concio infinitesimo di trave lungo $dif x$ soggetto a un carico distribuito $q(x)$ diretto verso il basso, l'equilibrio alla traslazione verticale fornisce $T - (T + dif T) - q dif x = 0 arrow.r.double (dif T) / (dif x) = -q(x)$. L'equilibrio alla rotazione attorno alla sezione destra dà $-M_f + (M_f + dif M_f) - T dif x + q dif x dot (dif x) / 2 = 0$; trascurando l'infinitesimo del secondo ordine $(dif x)^2$, si ottiene $(dif M_f) / (dif x) = T(x)$, e combinando le due relazioni $(dif^2 M_f) / (dif x^2) = -q(x)$.
- *Isostaticità delle travature reticolari.* Ciascuno degli $n$ nodi piani possiede $2$ gradi di libertà di traslazione ($2 n$ equazioni di equilibrio scalari); ogni asta trasmette unicamente uno sforzo assiale ($a$ incognite interne) e i vincoli esterni introducono $v$ reazioni incognite. La condizione necessaria di isostaticità è pertanto $a + v = 2 n$, verificata insieme alla buona disposizione dei vincoli (assenza di labilità).
- *Trasporto di forze eccentriche (alberi 3D).* Una forza tangenziale $F_t$ agente a raggio $r$ dall'asse $x$ equivale a $F_t$ sull'asse più un momento torcente $M_t = F_t dot r$; una forza assiale $F_a$ applicata a distanza $r$ dall'asse equivale a $F_a$ sull'asse più una coppia flettente di trasporto $M_("tr") = F_a dot r$ nel piano contenente l'asse e il braccio $r$.

#block(
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 2.2pt + rgb("#1e3a5f"), rest: 0.45pt + rgb("#cbd5e1")),
  inset: 9pt,
  radius: (right: 3pt),
  breakable: true,
)[
  #text(weight: "bold", fill: rgb("#1e3a5f"))[Formule da usare e significato dei simboli — Reazioni vincolari e CdS]
  #v(0.35em)
  - *Equilibrio piano (2D) e ausiliaria su cerniera interna $C$:*
    $ sum F_x = 0, quad sum F_y = 0, quad sum M_P = 0, quad sum M_C^("sx") = 0 " (oppure " sum M_C^("dx") = 0 ")" $
    dove $O_i, V_i$ sono le reazioni orizzontali e verticali ($"N"$), $M_i$ i momenti d'incastro ($"Nm"$ o $"Nmm"$).
  - *Relazioni differenziali e discontinuità delle CdS:*
    $ (dif T) / (dif x) = -q(x), quad (dif M_f) / (dif x) = T(x), quad Delta T = plus.minus F, quad Delta M_f = plus.minus C $
    dove $q(x)$ ($"N/m"$ o $"N/mm"$) è il carico distribuito, $F$ ($"N"$) una forza trasversale concentrata e $C$ ($"Nm"$) una coppia concentrata.
  - *Travature reticolari:* $a + v = 2 n$ (isostaticità); equilibrio al nodo $k$: $sum F_x = 0$, $sum F_y = 0$ con sforzi $F_(i j) > 0$ (puntone teso / tirante) e $F_(i j) < 0$ (puntone compresso).
  - *Alberi 3D con ruote dentate:* $M_t = F_t dot r$, $M_("tr") = F_a dot r$, momento flettente risultante $M_f = sqrt(M_(f, x y)^2 + M_(f, x z)^2)$.

  #v(0.25em)
  #table(
    columns: (auto, 1fr, 1fr),
    inset: 4.5pt,
    stroke: 0.4pt + rgb("#cbd5e1"),
    fill: (x, y) => if y == 0 { rgb("#e2e8f0") } else { none },
    [*Verifica*], [*Condizione statica / differenziale*], [*Controllo grafico sui diagrammi*],
    [Contorno $M_f$], [$M_f = 0$ su cerniere (esterne/interne) ed estremi liberi], [Salvo coppia concentrata applicata esattamente nel punto],
    [Nodi / salti], [$Delta T = plus.minus F$; $Delta M_f = plus.minus C$], [Continuità di $M_f$ ai nodi scarichi di coppie; equilibrio al nodo T],
    [Derivata / forma], [$T = (dif M_f)/(dif x)$; $q > 0 arrow.r.double M_f$ concavità verso l'alto], [$T = 0 arrow.r.double$ estremo locale di $M_f$; fibre tese coerenti con deformata],
  )
]

#v(0.35em)
#block(
  width: 100%,
  fill: rgb("#fdf8f8"),
  stroke: (left: 2pt + rgb("#881337")),
  inset: 8pt,
  radius: (right: 3pt),
  breakable: false,
)[
  #text(weight: "bold", fill: rgb("#881337"))[Attenzione — Errori frequenti.] Disegnare sempre il diagramma di $M_f$ dalla parte delle *fibre tese* (lato in cui il concio si allunga) e non confondere il verso della reazione di una cerniera interna tra le due sottostrutture (per azione e reazione è uguale e opposto). Negli alberi con ruota conica non dimenticare mai la coppia di trasporto $M_("tr") = F_a dot r$ nel piano $x y$.
]

#v(0.8em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 1 — Travatura reticolare (trapezoidale)

Si consideri la travatura reticolare piana trapezoidale rappresentata in figura, vincolata a terra mediante una cerniera fissa in $A$ e un carrello ad asse verticale in $C$, caricata nel nodo inferiore centrale $B$ da una forza verticale concentrata $F$ diretta verso il basso.

*Dati:*
- Luce di ciascuna semicampata inferiore: $l = 5 "m"$
- Angolo di inclinazione delle aste oblique: $alpha = 45°$
- Forza concentrata in $B$: $F = 2000 "N"$

*Quesiti:*
+ Verificare l'isostaticità della struttura.
+ Calcolare le reazioni vincolari nei vincoli $A$ e $C$.
+ Calcolare gli sforzi assiali nelle singole aste.
+ Indicare l'asta maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-01.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-01, pagina 1: Dimensioni target: 13.0 x 5.2 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità*
Contiamo i nodi, le aste e i gradi di vincolo esterni:
- numero di nodi: $n = 5$ ($A, B, C, D, E$);
- numero di aste: $a = 7$ ($A B, B C, A E, B E, B D, C D, E D$);
- gradi di vincolo esterni: $v = 2 + 1 = 3$ (cerniera in $A$ e carrello in $C$).

La condizione necessaria di isostaticità è soddisfatta:
$ a + v = 7 + 3 = 10 = 2 n = 2 dot 5 $
Poiché i vincoli esterni non sono né paralleli né concorrenti e la reticolare è costruita per triangoli adiacenti, la struttura è non labile e quindi *isostatica*.

*2) Calcolo delle reazioni vincolari*
Sostituiamo la cerniera in $A$ con le componenti $O_A, V_A$ e il carrello in $C$ con $V_C$. Scriviamo le equazioni cardinali della statica sull'intera travatura:
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad O_A = 0 "N",
  (+) arrow.t &quad V_A + V_C - F = 0,
  (+) A^("antiorario") &quad V_C dot 2 l - F dot l = 0 arrow.r.double V_C = F / 2 = 2000 / 2 = 1000 "N" (arrow.t)
) $
Sostituendo $V_C$ nella seconda equazione si ricava immediatamente (come atteso per simmetria):
$ V_A = F - V_C = 2000 - 1000 = 1000 "N" (arrow.t) $

*3) Sforzi assiali nelle aste (metodo dei nodi)*
Assumiamo positivi gli sforzi di *trazione* (uscenti dal nodo). Per la perfetta simmetria geometrica e di carico rispetto all'asse verticale passante per $B$, valgono $F_(A B) = F_(B C)$, $F_(A E) = F_(C D)$ e $F_(B E) = F_(B D)$. È sufficiente quindi risolvere i nodi $A$ ed $E$ (e verificare il nodo $B$).

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Nodo $A$:* imponendo l'equilibrio verticale e orizzontale con $alpha = 45°$ ($sin 45° = cos 45° = sqrt(2) / 2$):
    $ cases(
      gap: #0.8em,
      (+) arrow.t &quad V_A + F_(A E) sin 45° = 0 arrow.r.double F_(A E) = - V_A / (sin 45°) = -1414,2 "N",
      (+) arrow.r &quad F_(A B) + F_(A E) cos 45° = 0 arrow.r.double F_(A B) = -F_(A E) cos 45° = +1000 "N"
    ) $
    Quindi $F_(A E) = F_(C D) = -1414,2 "N"$ (compressione) e $F_(A B) = F_(B C) = +1000 "N"$ (trazione).
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es1-nodo-a.typ") /* figura es1-nodo-a: Dimensioni target: 7.2 x 4.2 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Nodo $E$:* scriviamo le equazioni di equilibrio con gli sforzi $F_(A E)$, $F_(B E)$ e $F_(E D)$ uscenti dal nodo:
    $ cases(
      gap: #0.8em,
      (+) arrow.t &quad -F_(A E) sin 45° - F_(B E) sin 45° = 0 arrow.r.double F_(B E) = -F_(A E) = +1414,2 "N",
      (+) arrow.r &quad F_(E D) - F_(A E) cos 45° + F_(B E) cos 45° = 0
    ) $
    Dalla seconda equazione ricaviamo:
    $ F_(E D) = (F_(A E) - F_(B E)) cos 45° = (-1414,2 - 1414,2) dot sqrt(2) / 2 = -2000 "N" $
    Per simmetria $F_(B D) = F_(B E) = +1414,2 "N"$ (trazione). *Verifica al nodo $B$:* $F_(B E) sin 45° + F_(B D) sin 45° - F = 1000 + 1000 - 2000 = 0$ (verificato).
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es1-nodo-e.typ") /* figura es1-nodo-e: Dimensioni target: 7.2 x 4.2 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.5em)

*4) Asta maggiormente caricata e diagramma dello sforzo normale $N$*
L'asta maggiormente sollecitata è il corrente superiore $E D$, soggetto a una compressione pari a $|F_(E D)| = 2000 "N"$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-02.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-02, pagina 8: Dimensioni target: 14.0 x 5.8 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 2 — Travatura reticolare (triangolare)

Si consideri la travatura reticolare piana triangolare rappresentata in figura, di base $A B C$ lunga $2 l$ e altezza $B E = l$, vincolata con una cerniera fissa in $A$ e un carrello ad asse verticale in $C$. I nodi intermedi $D$ ed $F$ sui puntoni inclinati sono collegati al nodo inferiore centrale $B$, ove agisce una forza verticale concentrata $F$ diretta verso il basso.

*Dati:*
- Lunghezza caratteristica: $l = 3 "m"$
- Angolo caratteristico: $alpha = 45°$
- Forza concentrata in $B$: $F = 10 "kN" = 10000 "N"$

*Quesiti:*
+ Verificare l'isostaticità della struttura.
+ Calcolare le reazioni vincolari in $A$ e $C$.
+ Calcolare gli sforzi assiali in tutte le aste.
+ Indicare l'asta maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-03.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-03, pagina 1: Dimensioni target: 13.0 x 6.0 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Verifica di isostaticità*
Contiamo gli elementi della travatura:
- numero di nodi: $n = 6$ ($A, B, C, D, E, F$);
- numero di aste: $a = 9$ ($A B, B C, A D, D E, E F, F C, B D, B F, B E$);
- gradi di vincolo esterni: $v = 2 + 1 = 3$ (cerniera in $A$ e carrello in $C$).

Poiché $a + v = 9 + 3 = 12 = 2 n = 2 dot 6$ e i vincoli sono ben disposti, la struttura è *isostatica*.

*2) Calcolo delle reazioni vincolari*
Dall'equilibrio globale della travatura simmetrica si ottiene:
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad O_A = 0 "N",
  (+) A^("antiorario") &quad V_C dot 2 l - F dot l = 0 arrow.r.double V_C = F / 2 = 5000 "N" (arrow.t),
  (+) arrow.t &quad V_A + V_C - F = 0 arrow.r.double V_A = 5000 "N" (arrow.t)
) $

*3) Sforzi assiali nelle aste (metodo dei nodi)*
Osserviamo preliminarmente la geometria dei nodi intermedi $D$ ed $F$: in ciascuno confluiscono due aste allineate ($A D$ e $D E$ nel nodo $D$; $C F$ ed $E F$ nel nodo $F$) e una terza asta non allineata ($B D$ e $B F$, ortogonali ai rispettivi puntoni), in assenza di carichi esterni applicati al nodo.

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Nodi scarichi $D$ ed $F$:* proiettando le forze al nodo $D$ lungo la direzione $eta$ perpendicolare all'asta $A E$ e lungo $xi$ parallela ad $A E$:
    $ cases(
      gap: #0.8em,
      sum F_eta = 0 &quad F_(B D) = 0 "N",
      sum F_xi = 0 &quad F_(D E) - F_(A D) = 0 arrow.r.double F_(D E) = F_(A D)
    ) $
    Analogamente al nodo $F$: $F_(B F) = 0 "N"$ e $F_(E F) = F_(C F)$. Le due aste $B D$ e $B F$ sono quindi *aste scariche*.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es2-nodi-df.typ") /* figura es2-nodi-df: Dimensioni target: 7.0 x 4.2 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

*Nodo $A$:* imponendo l'equilibrio verticale e orizzontale ($alpha = 45°$):
$ cases(
  gap: #0.8em,
  (+) arrow.t &quad V_A + F_(A D) sin 45° = 0 arrow.r.double F_(A D) = - 5000 / (sqrt(2) / 2) = -7071 "N" quad ("compressione"),
  (+) arrow.r &quad F_(A B) + F_(A D) cos 45° = 0 arrow.r.double F_(A B) = +5000 "N" quad ("trazione")
) $
Dall'uguaglianza ricavata nei nodi $D, F$ e dalla simmetria strutturale segue:
$ F_(A D) = F_(D E) = F_(C F) = F_(E F) = -7071 "N", wide F_(A B) = F_(C B) = +5000 "N" $

*Nodo $B$:* poiché $F_(B D) = F_(B F) = 0$, l'equilibrio verticale fornisce direttamente lo sforzo nel montante centrale $B E$:
$ (+) arrow.t quad F_(B E) - F = 0 arrow.r.double F_(B E) = +10000 "N" quad ("trazione") $
*Verifica al nodo $E$:* $-F_(D E) sin 45° - F_(E F) sin 45° - F_(B E) = 5000 + 5000 - 10000 = 0$ (verificato).

*4) Asta maggiormente caricata e diagramma dello sforzo normale $N$*
L'asta maggiormente sollecitata è il montante verticale centrale $B E$, sottoposto a una trazione pari a $F_(B E) = +10000 "N"$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-04.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-04, pagina 8: Dimensioni target: 14.0 x 6.5 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 3 — Trave appoggiata con coppia concentrata

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si consideri la trave rettilinea appoggiata $A C$ di lunghezza $l$, vincolata con una cerniera fissa in $A$ e un carrello in $C$, sollecitata da una coppia flettente concentrata $M$ (antioraria) applicata nella sezione $B$ a distanza $a$ da $A$.

    *Dati:*
    - Lunghezza totale: $l = 50 "mm"$
    - Posizione coppia: $a = 40 "mm"$ ($b = l - a = 10 "mm"$)
    - Coppia concentrata: $M = 4000 "Nmm"$ (antioraria)

    *Quesiti:*
    + Calcolare le reazioni vincolari in $A$ e $C$.
    + Tracciare i diagrammi di taglio $T$ e momento flettente $M_f$ e verificarne la coerenza.
    + Indicare la sezione maggiormente caricata.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-05.typ") /* figura esercitazione-c2-p1-05, pagina 2: Dimensioni target: 8.6 x 4.2 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
Sostituiamo i vincoli con le incognite $O_A, V_A$ in $A$ e $V_C$ in $C$. Scriviamo le equazioni cardinali della statica:
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad O_A = 0 "N",
  (+) A^("antiorario") &quad V_C dot l + M = 0 arrow.r.double V_C = - M / l = - 4000 / 50 = -80 "N" quad (arrow.b),
  (+) arrow.t &quad V_A + V_C = 0 arrow.r.double V_A = -V_C = +80 "N" quad (arrow.t)
) $
Le due reazioni $V_A = 80 "N" (arrow.t)$ e $V_C = 80 "N" (arrow.b)$ formano una coppia resistente oraria di momento $80 dot 50 = 4000 "Nmm"$ che equilibra esattamente la coppia esterna antioraria $M$.

*2) Espressioni analitiche delle CdS e conci di equilibrio*
Lo sforzo normale è ovunque nullo ($N(x) = 0$) perché non agiscono forze assiali.

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Tratto I ($0 < x < a = 40 "mm"$):* tagliando la trave a sinistra di $B$, l'equilibrio del concio di sinistra fornisce:
    - $T(x) = +V_A = +80 "N"$ (costante);
    - $M_f (x) = +V_A dot x = 80 x$:
      $ M_f (0) = 0 "Nmm", wide M_f (40^-) = +3200 "Nmm" $

    *Tratto II ($0 < x' < b = 10 "mm"$ da $C$ verso $B$):* tagliando da destra (dove $V_C = 80 "N" arrow.b$):
    - $T(x') = +80 "N"$ (costante);
    - $M_f (x') = -80 x'$:
      $ M_f (C) = 0 "Nmm", wide M_f (B^+) = -800 "Nmm" $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es3-conci.typ") /* figura es3-conci: Dimensioni target: 7.8 x 4.8 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.5em)

*Verifiche dei diagrammi:* (i) $M_f$ si annulla sulle due cerniere $A$ e $C$; (ii) in $B$ il momento presenta un salto $Delta M_f = M_f (B^+) - M_f (B^-) = -800 - 3200 = -4000 "Nmm" = -M$, coerente con la coppia antioraria applicata; (iii) su entrambi i tratti $(dif M_f) / (dif x) = +80 "N" = T$; (iv) le fibre tese sono inferiori in $A B$ (concavità verso l'alto) e superiori in $B C$ (concavità verso il basso), producendo una deformata a S compatibile con la rotazione antioraria impressa in $B$.

*3) Sezione maggiormente caricata e diagrammi quotati*
La sezione maggiormente sollecitata è $B^-$ (immediatamente a sinistra della coppia $M$), dove $|M_f| = 3200 "Nmm"$ e $|T| = 80 "N"$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-06.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-06, pagina 8: Dimensioni target: 15.5 x 4.5 cm (unit: 1cm). Layout: piena larghezza centrata. Tre pannel */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 4 — Struttura a L con carico concentrato

Si consideri la struttura piana a L rappresentata in figura, costituita da un montante verticale $A B C$ di altezza complessiva $h + s$ (vincolato con una cerniera fissa in $A$ e un carrello ad asse orizzontale in $B$ a quota $h$ da $A$) e da un traverso orizzontale $C D$ a sbalzo di lunghezza $L$, caricato all'estremo libero $D$ da una forza verticale concentrata $P$ diretta verso il basso.

*Dati:*
- Distanza $B C$: $s = 100 "mm" = 0,1 "m"$
- Luce dello sbalzo $C D$: $L = 400 "mm" = 0,4 "m"$
- Altezza $A B$: $h = 1000 "mm" = 1,0 "m"$
- Forza concentrata in $D$: $P = 1500 "N"$

*Quesiti:*
+ Calcolare le reazioni vincolari sui supporti $A$ e $B$.
+ Tracciare i diagrammi di $N$, $T$ e $M_f$ con i valori nei punti significativi.
+ Verificare i diagrammi (coerenza di $N$ sul tratto verticale, continuità di $M_f$ sui due lati di $C$, salti di $T$, derivata e deformata) risolvendo l'esercizio con *due sistemi di riferimento* posti alle due estremità ($A$ e $D$).
+ Indicare la sezione maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-07.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-07, pagina 2: Dimensioni target: 12.2 x 6.5 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
Sostituiamo la cerniera in $A$ con $O_A, V_A$ e il carrello in $B$ con la reazione orizzontale $O_B$ (ipotizzata verso sinistra). Le equazioni cardinali della statica forniscono:
$ cases(
  gap: #0.8em,
  (+) arrow.t &quad V_A - P = 0 arrow.r.double V_A = 1500 "N" (arrow.t),
  (+) A^("antiorario") &quad O_B dot h - P dot L = 0 arrow.r.double O_B = (P dot L) / h = (1500 dot 0,4) / 1,0 = 600 "N" (arrow.l),
  (+) arrow.r &quad O_A - O_B = 0 arrow.r.double O_A = 600 "N" (arrow.r)
) $

*2) Espressioni delle CdS con doppio sistema di riferimento*
Adottiamo la convenzione del concio di riferimento verticale ruotato di $90°$ in senso antiorario (intradosso a destra, cioè $M_f > 0$ con fibre tese a destra e $T > 0$ verso destra sulla faccia superiore).

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Sistema 1 — partendo dall'estremo $A$ verso $C$:*
    - *Tratto $A B$ ($0 < y < h = 1,0 "m"$):*
      $ N = -V_A = -1500 "N", quad T = -O_A = -600 "N" $
      $ M_f (y) = -O_A dot y = -600 y arrow.r.double M_f (A) = 0, quad M_f (B) = -600 "Nm" $
    - *Tratto $B C$ ($0 < y_2 < s = 0,1 "m"$ da $B$):*
      $ N = -1500 "N", quad T = -O_A + O_B = 0 "N" $
      $ M_f (y_2) = -O_A (h + y_2) + O_B y_2 = -600 "Nm" quad ("costante") $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es4-conci.typ") /* figura es4-conci: Dimensioni target: 7.8 x 5.2 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

*Sistema 2 — partendo dall'estremo libero $D$ verso $A$:*
- *Tratto $D C$ ($0 < x' < L = 0,4 "m"$ da $D$ verso $C$):*
  $ N = 0 "N", quad T = +P = +1500 "N", quad M_f (x') = -P dot x' = -1500 x' $
  con $M_f (D) = 0 "Nm"$ e $M_f (C^+) = -1500 dot 0,4 = -600 "Nm"$ (fibre tese superiori).
- *Tratto $C B$ ($0 < y' < s$ scendendo da $C$):* $N = -P = -1500 "N"$, $T = 0$, $M_f = -P L = -600 "Nm"$ costante (fibre tese a sinistra).
- *Tratto $B A$ ($0 < y'' < h$ scendendo da $B$):* $N = -1500 "N"$, $T = -O_B = -600 "N"$, $M_f (y'') = -600 + 600 y''$, che si annulla in $A$ ($y'' = 1,0 "m"$).

I due sistemi di riferimento forniscono diagrammi identici su tutta la struttura.

*3) Verifiche e sezione maggiormente caricata*
Lo sforzo normale sul montante ($-1500 "N"$) equilibra esattamente il carico verticale $P$; il momento si annulla sulla cerniera $A$ e sull'estremo libero $D$ ed è continuo al nodo $C$ ($-600 "Nm"$ su entrambi i lati, fibre tese esterne); il taglio presenta in $B$ un salto pari a $O_B = 600 "N"$. La sezione maggiormente sollecitata si trova in corrispondenza del nodo d'angolo $C$ (dove $|M_f| = 600 "Nm"$, affiancato da $|T| = 1500 "N"$ sul lato traverso e $|N| = 1500 "N"$ sul tratto $B C$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-08.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-08, pagina 9: Dimensioni target: 16.0 x 6.2 cm (unit: 1cm). Layout: piena larghezza centrata. Tre pannel */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 5 — Trave a sbalzo con carico distribuito parziale

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si consideri la trave a sbalzo $A B C$ di lunghezza totale $L$, incastrata all'estremo sinistro $A$, scarica sul tratto iniziale $A B$ di lunghezza $l$ e soggetta a un carico distribuito uniforme $q$ (verso il basso) sul tratto $B C$ di lunghezza $L - l$.

    *Dati:*
    - Lunghezza tratto scarico: $l = 0,5 "m"$
    - Lunghezza totale: $L = 1,2 "m"$ ($L - l = 0,7 "m"$)
    - Carico distribuito: $q = 50 "N/m"$

    *Quesiti:*
    + Calcolare le reazioni vincolari all'incastro $A$ e tracciare i diagrammi di $T$ e $M_f$.
    + Verificare la correttezza dei diagrammi (in particolare la curvatura di $M_f$ sul tratto caricato).
    + Indicare la sezione maggiormente caricata.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-09.typ") /* figura esercitazione-c2-p1-09, pagina 3: Dimensioni target: 8.6 x 4.4 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
La risultante del carico distribuito vale $Q = q (L - l) = 50 dot 0,7 = 35 "N"$, applicata nel baricentro del tratto caricato, cioè a distanza $x_Q = l + (L - l) / 2 = 0,5 + 0,35 = 0,85 "m"$ dall'incastro $A$. Scriviamo le equazioni cardinali:
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad O_A = 0 "N",
  (+) arrow.t &quad V_A - Q = 0 arrow.r.double V_A = 35 "N" (arrow.t),
  (+) A^("antiorario") &quad M_A - Q dot x_Q = 0 arrow.r.double M_A = 35 dot 0,85 = 29,75 "Nm" quad ("antiorario")
) $

*2) Espressioni analitiche delle CdS e verifiche*
Lo sforzo normale è nullo ovunque ($N = 0$).

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Tratto I ($0 <= x <= l = 0,5 "m"$ da $A$):*
    $ T(x) = +V_A = +35 "N" $
    $ M_f (x) = -M_A + V_A dot x = -29,75 + 35 x $
    con $M_f (0) = -29,75 "Nm"$ e $M_f (0,5) = -12,25 "Nm"$.

    *Tratto II ($0 <= x' <= L - l = 0,7 "m"$ dall'estremo libero $C$):*
    $ T(x') = +q dot x' = 50 x' arrow.r.double T(0) = 0, quad T(0,7) = +35 "N" $
    $ M_f (x') = - (q (x')^2) / 2 = -25 (x')^2 arrow.r.double M_f (0) = 0, quad M_f (0,7) = -12,25 "Nm" $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es5-conci.typ") /* figura es5-conci: Dimensioni target: 7.6 x 4.6 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

*Verifica della curvatura:* sul tratto II si ha $(dif^2 M_f) / (dif x^2) = -q < 0$; poiché il diagramma è disegnato dalla parte delle fibre tese (verso l'alto per $M_f < 0$), la parabola rivolge la concavità verso il basso (pancia verso l'alto, tangente orizzontale in $C$ dove $T = 0$) e si raccorda con continuità di valore ($-12,25 "Nm"$) e pendenza ($T = +35 "N"$) al tratto lineare I.

*3) Sezione maggiormente caricata e diagrammi quotati*
La sezione maggiormente sollecitata è la sezione d'incastro $A$, dove $|M_f| = 29,75 "Nm"$ e $|T| = 35 "N"$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-10.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-10, pagina 9: Dimensioni target: 11.5 x 3.8 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]
#v(0.4em)
#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-11.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-11, pagina 9: Dimensioni target: 11.5 x 4.0 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 6 — Trave appoggiata con sbalzo, carico distribuito e coppia

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si consideri la trave orizzontale $A B C$ vincolata con cerniera fissa in $A$ e carrello in $B$ (campata $a$), dotata di uno sbalzo $B C$ di lunghezza $b$. Sulla seconda metà della campata $A B$ agisce un carico distribuito uniforme $q$ verso il basso; all'estremo libero $C$ è applicata una coppia concentrata antioraria $M$.

    *Dati:*
    - Campata: $a = 0,8 "m"$ ($a / 2 = 0,4 "m"$)
    - Sbalzo: $b = 0,3 "m"$
    - Carico distribuito: $q = 80 "N/m"$
    - Coppia concentrata in $C$: $M = 100 "Nm"$ (antioraria)

    *Quesiti:*
    + Calcolare le reazioni vincolari in $A$ e $B$.
    + Ricavare le espressioni analitiche e i diagrammi di $T$ e $M_f$ con doppio sistema di riferimento.
    + Indicare la sezione maggiormente caricata e spiegare perché $M_f != 0$ in $B$ e in $C$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-12.typ") /* figura esercitazione-c2-p1-12, pagina 3: Dimensioni target: 8.8 x 4.6 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
La risultante del carico distribuito è $Q = q dot (a / 2) = 80 dot 0,4 = 32 "N"$, applicata a distanza $x_Q = 3 a / 4 = 0,6 "m"$ da $A$. Imponiamo l'equilibrio globale:
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad O_A = 0 "N",
  (+) A^("antiorario") &quad V_B dot a + M - Q dot (3 a) / 4 = 0 arrow.r.double 0,8 V_B = 32 dot 0,6 - 100 = -80,8 arrow.r.double V_B = -101 "N" (arrow.b),
  (+) arrow.t &quad V_A + V_B - Q = 0 arrow.r.double V_A = 32 + 101 = +133 "N" (arrow.t)
) $

*2) Espressioni analitiche delle CdS (doppio sistema di riferimento)*
Lo sforzo normale è nullo ovunque ($N = 0$).

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Sistema 1 (da $A$ verso $B$):*
    - *Tratto I ($0 <= x <= 0,4 "m"$):*
      $ T(x) = +133 "N", quad M_f (x) = 133 x $
      ($M_f (0) = 0$, $M_f (0,4) = +53,2 "Nm"$).
    - *Tratto II ($0,4 <= x <= 0,8 "m"$):*
      $ T(x) = 133 - 80(x - 0,4) $
      ($T(0,4) = +133 "N"$, $T(0,8^-) = +101 "N"$).
      $ M_f (x) = 133 x - 40(x - 0,4)^2 $
      ($M_f (0,4) = +53,2 "Nm"$, $M_f (0,8) = +100 "Nm"$).
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es6-conci.typ") /* figura es6-conci: Dimensioni target: 7.8 x 4.8 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

*Sistema 2 (da $C$ verso $A$):*
- *Sbalzo $C B$ ($0 <= x' <= 0,3 "m"$ da $C$):* $T(x') = 0 "N"$, $M_f (x') = +M = +100 "Nm"$ (costante, fibre tese inferiori).
- *Tratto $B$-$D$ ($0 <= x'' <= 0,4 "m"$ a sinistra di $B$, con $V_B = 101 "N" arrow.b$):* $T(x'') = +101 + 80 x''$ (da $+101 "N"$ in $B^-$ a $+133 "N"$ a metà campata), $M_f (x'') = 100 - 101 x'' - 40 (x'')^2$ ($M_f (0) = +100 "Nm"$, $M_f (0,4) = +53,2 "Nm"$). I due sistemi coincidono perfettamente.

*3) Verifica concettuale, sezione critica e diagrammi*
Il momento flettente *non si annulla sul carrello $B$* perché $B$ è un appoggio intermedio e lo sbalzo $B C$ vi trasmette la coppia costante $+100 "Nm"$; *non si annulla sull'estremità libera $C$* perché proprio in $C$ è applicata la coppia concentrata esterna $M = 100 "Nm"$. La sezione maggiormente caricata è $B^-$ (immediatamente a sinistra del carrello $B$), dove $M_f = +100 "Nm"$ e $T = +101 "N"$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-13.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-13, pagina 10: Dimensioni target: 13.5 x 6.4 cm (unit: 1cm). Layout: piena larghezza centrata. Due diagra */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 7 — Portale asimmetrico con forza concentrata e carico distribuito

Si consideri il portale piano asimmetrico $A C D B$ rappresentato in figura, costituito da un montante verticale sinistro $A C$ di altezza $l$ (cerniera fissa in $A$), un traverso orizzontale $C D$ di lunghezza $l$ soggetto a carico distribuito uniforme $q$ verso il basso, e un montante destro $D B$ di altezza $l / 2$ (carrello ad asse verticale in $B$). Sul nodo d'angolo $D$ agisce inoltre una forza orizzontale concentrata $F$ diretta verso sinistra.

*Dati:*
- Lunghezza caratteristica: $l = 1 "m"$ ($l / 2 = 0,5 "m"$)
- Forza orizzontale in $D$: $F = 25 "N"$ (verso sinistra)
- Carico distribuito sul traverso: $q = 70 "N/m"$

*Quesiti:*
+ Calcolare le reazioni vincolari in $A$ e $B$ e tracciare i diagrammi di $N$, $T$ e $M_f$.
+ Verificare la correttezza dei diagrammi ottenuti.
+ Indicare la sezione maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-14.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-14, pagina 3: Dimensioni target: 12.2 x 5.8 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
La risultante del carico distribuito è $Q = q dot l = 70 "N"$, applicata in mezzeria del traverso ($x = l / 2 = 0,5 "m"$). Scriviamo le equazioni cardinali:
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad O_A - F = 0 arrow.r.double O_A = 25 "N" (arrow.r),
  (+) A^("antiorario") &quad V_B dot l + F dot l - (q l) dot l / 2 = 0 arrow.r.double V_B = 70 dot 0,5 - 25 = 10 "N" (arrow.t),
  (+) arrow.t &quad V_A + V_B - q l = 0 arrow.r.double V_A = 70 - 10 = 60 "N" (arrow.t)
) $

*2) Espressioni analitiche delle CdS per ciascun tratto*

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Montante $A C$ ($0 <= y <= 1 "m"$ da $A$ a $C$):*
    $ N = -V_A = -60 "N", quad T = -O_A = -25 "N" $
    $ M_f (y) = -O_A dot y = -25 y arrow.r.double M_f (A) = 0, quad M_f (C) = -25 "Nm" $
    (fibre tese a sinistra).

    *Traverso $C D$ ($0 <= x <= 1 "m"$ da $C$ a $D$):*
    $ N = -O_A = -25 "N", quad T(x) = 60 - 70 x $
    ($T(C) = +60 "N"$, $T(D) = -10 "N"$; $T = 0$ per $x_0 = 60 / 70 = 6 / 7 approx 0,857 "m"$).
    $ M_f (x) = -25 + 60 x - 35 x^2 $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es7-conci.typ") /* figura es7-conci: Dimensioni target: 7.8 x 5.2 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

Valutiamo $M_f (x)$ nei punti notevoli del traverso $C D$:
- $M_f (0) = -25 "Nm"$ (continuità al nodo $C$);
- $M_f (x) = 0$ per $7 x^2 - 12 x + 5 = 0 arrow.r.double x = 5 / 7 approx 0,714 "m"$ e $x = 1 "m"$ (estremo $D$);
- massimo positivo a $x_0 = 6 / 7 "m"$: $M_f (6 / 7) = -25 + 60 (6 / 7) - 35 (36 / 49) = +5 / 7 approx +0,71 "Nm"$.

*Montante destro $B D$ ($0 <= y' <= 0,5 "m"$ da $B$ a $D$):*
$ N = -V_B = -10 "N", quad T = 0 "N", quad M_f = 0 "Nm" $

*3) Sezione maggiormente caricata e diagrammi quotati*
La sezione maggiormente sollecitata è il nodo d'angolo $C$, dove $|M_f| = 25 "Nm"$ (con $|T| = 60 "N"$ sul traverso e $|N| = 60 "N"$ sul montante).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-15.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-15, pagina 10: Dimensioni target: 16.0 x 6.0 cm (unit: 1cm). Layout: piena larghezza centrata. Tre pannel */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 8 — Telaio a L rovesciata con coppia sul nodo d'angolo

Si consideri il telaio piano $A D B$ rappresentato in figura, costituito da un montante verticale $A D$ di altezza $2 l$ vincolato in basso da un carrello ad asse verticale in $A$ e caricato a metà altezza da una forza orizzontale $P$ verso destra, e da un traverso orizzontale $D B$ di lunghezza $a$ con carico distribuito uniforme $q$ verso il basso e cerniera fissa in $B$. Sul nodo d'angolo $D$ è applicata una coppia concentrata $C$ in senso orario.

*Dati:*
- Semialtezza montante: $l = 10 "m"$ ($2 l = 20 "m"$)
- Luce traverso: $a = 7 "m"$
- Carico distribuito: $q = 8000 "N/m"$
- Forza concentrata: $P = 1000 "N"$
- Coppia sul nodo $D$: $C = 600 "Nm"$ (oraria)

*Quesiti:*
+ Calcolare le reazioni vincolari, le espressioni analitiche e i diagrammi di $N$, $T$ e $M_f$.
+ Verificare i diagrammi e spiegare perché $M_f$ non assume lo stesso valore sui due lati del nodo d'angolo $D$.
+ Indicare la sezione maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-16.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-16, pagina 4: Dimensioni target: 12.0 x 6.5 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
La risultante del carico distribuito è $Q = q dot a = 8000 dot 7 = 56000 "N"$, applicata a $a / 2 = 3,5 "m"$ da $B$. Scriviamo le equazioni cardinali (scegliendo $B$ come polo dei momenti):
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad P - O_B = 0 arrow.r.double O_B = 1000 "N" (arrow.l),
  (+) B^("antiorario") &quad -V_A dot a + P dot l - C + Q dot a / 2 = 0,
  (+) arrow.t &quad V_A + V_B - Q = 0
) $
Dalla seconda equazione ricaviamo $V_A$:
$ V_A = (P dot l - C + q a^2 / 2) / a = (1000 dot 10 - 600 + 8000 dot 49 / 2) / 7 = 205400 / 7 = 29342,9 approx 29343 "N" (arrow.t) $
e dalla terza:
$ V_B = 56000 - 29342,9 = 26657,1 approx 26657 "N" (arrow.t) $

*2) Espressioni analitiche delle CdS ed equilibrio al nodo $D$*

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Montante inferiore ($0 <= y <= 10 "m"$ da $A$ a $P$):*
    $ N = -29343 "N", quad T = 0 "N", quad M_f = 0 "Nm" $

    *Montante superiore ($0 <= y_2 <= 10 "m"$ da $P$ a $D^-$):*
    $ N = -29343 "N", quad T = -P = -1000 "N" $
    $ M_f (y_2) = -1000 y_2 arrow.r.double M_f (D^-) = -10000 "Nm" $

    *Salto al nodo $D$:* la coppia concentrata oraria $C = 600 "Nm"$ introduce una discontinuità nell'equilibrio alla rotazione del nodo:
    $ M_f (D^+) = M_f (D^-) + C = -10000 + 600 = -9400 "Nm" $
    Per questo motivo il momento flettente assume valori diversi sui due lati dell'angolo ($-10000 "Nm"$ sul montante e $-9400 "Nm"$ sul traverso).
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es8-nodo-d.typ") /* figura es8-nodo-d: Dimensioni target: 7.4 x 4.6 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

*Traverso $D B$ ($0 <= x <= 7 "m"$ da $D$ verso $B$):*
$ N = -P = -1000 "N", quad T(x) = 29342,9 - 8000 x $
Il taglio vale $+29343 "N"$ in $D$, $-26657 "N"$ in $B$ e si annulla in $x_0 = 29342,9 / 8000 = 3,668 "m"$.
$ M_f (x) = -9400 + 29342,9 x - 4000 x^2 $
Valutazione nei punti notevoli: $M_f (0) = -9400 "Nm"$, $M_f (7) = 0 "Nm"$ (verifica sulla cerniera $B$), e massimo positivo in $x_0$:
$ M_f (x_0) = -9400 + (29342,9)^2 / (2 dot 8000) = +44413 "Nm" $
_(Nota: nella pagina dei risultati del PDF compare il valore arrotondato $44409 "Nm"$, dovuto a un leggero arrotondamento intermedio della coordinata $x_0$.)_

*3) Sezione maggiormente caricata e diagrammi quotati*
La sezione maggiormente sollecitata si trova sul traverso $D B$ a $x_0 = 3,67 "m"$ dal nodo $D$, dove $M_f = +44413 "Nm"$ (con $T = 0$ e $N = -1000 "N"$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-17.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-17, pagina 11: Dimensioni target: 16.0 x 6.4 cm (unit: 1cm). Layout: piena larghezza centrata. Tre pannel */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 9 — Struttura con nodo a T e forze concentrate

Si consideri la struttura piana rappresentata in figura, costituita da una trave orizzontale lunga $5 l$ (sbalzo sinistro $D A = l$, cerniera fissa in $A$, tratto $A E = 2 l$, tratto $E B = l$, carrello in $B$, sbalzo destro $B H = l$) e da un'appendice verticale $E G$ di altezza $h$ saldata nel nodo a T in $E$. Agiscono la forza verticale $F_1$ verso l'alto in $D$ e la forza orizzontale $F_2$ verso sinistra in $G$.

*Dati:*
- Passo orizzontale: $l = 0,4 "m"$
- Altezza appendice verticale: $h = 0,15 "m"$
- Forze concentrate: $F_1 = 80 "N"$ (verso l'alto in $D$), $F_2 = 120 "N"$ (verso sinistra in $G$)

*Quesiti:*
+ Calcolare le reazioni vincolari, le espressioni analitiche e i diagrammi di $N$, $T$ e $M_f$.
+ Verificare l'equilibrio al nodo a T in $E$ tra tratto orizzontale e tratto verticale.
+ Indicare la sezione maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-18.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-18, pagina 4: Dimensioni target: 13.5 x 5.2 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
Scriviamo le equazioni cardinali sull'intera struttura:
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad O_A - F_2 = 0 arrow.r.double O_A = 120 "N" (arrow.r),
  (+) A^("antiorario") &quad -F_1 dot l + F_2 dot h + V_B dot 3 l = 0,
  (+) arrow.t &quad F_1 + V_A + V_B = 0
) $
Sostituendo i dati numerici ($l = 0,4 "m"$, $3 l = 1,2 "m"$, $h = 0,15 "m"$):
$ V_B = (F_1 dot l - F_2 dot h) / (3 l) = (80 dot 0,4 - 120 dot 0,15) / 1,2 = (32 - 18) / 1,2 = 11,67 "N" (arrow.t) $
$ V_A = -F_1 - V_B = -80 - 11,67 = -91,67 "N" quad (arrow.b) $

*2) Espressioni analitiche delle CdS ed equilibrio al nodo $E$*
- *Sbalzo sinistro $D A$ ($0 <= x <= 0,4 "m"$ da $D$):* $N = 0$, $T = +F_1 = +80 "N"$, $M_f (x) = 80 x$ ($M_f (D) = 0$, $M_f (A) = +32 "Nm"$).
- *Tratto $A E$ ($0 <= x_2 <= 0,8 "m"$ da $A$):*
  $ N = -O_A = -120 "N", quad T = F_1 - 91,67 = -11,67 "N" $
  $ M_f (x_2) = 32 - 11,67 x_2 arrow.r.double M_f (A) = +32 "Nm", quad M_f (E^-) = 32 - 11,67 dot 0,8 = +22,67 "Nm" $
- *Appendice verticale $G E$ ($0 <= y' <= 0,15 "m"$ scendendo da $G$ verso $E$):*
  $ N = 0 "N", quad T = -F_2 = -120 "N", quad M_f (y') = +120 y' $
  con $M_f (G) = 0$ e $M_f (E^("vert")) = +18 "Nm"$ (fibre tese a destra).

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Equilibrio al nodo a T ($E$):*
    - *Forze orizzontali:* $N(E^-) = -120 "N"$ (verso destra sul nodo) equilibra $T(E^("vert")) = -120 "N"$ (verso sinistra sul nodo): $120 - 120 = 0$.
    - *Forze verticali:* $T(E^-) = T(E^+) = -11,67 "N"$ (continuo).
    - *Momenti:* il tratto sinistro applica $+22,67 "Nm"$ in senso antiorario, l'appendice applica $18 "Nm"$ in senso orario; per l'equilibrio il tratto destro deve equilibrare la differenza:
      $ M_f (E^+) = 22,67 - 18 = +4,67 "Nm" $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es9-nodo-e.typ") /* figura es9-nodo-e: Dimensioni target: 7.4 x 4.6 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

- *Tratto $E B$ ($0 <= x_3 <= 0,4 "m"$ da $E$ a $B$):* $N = 0$, $T = -11,67 "N"$, $M_f (x_3) = 4,67 - 11,67 x_3$ ($M_f (E^+) = +4,67 "Nm"$, $M_f (B) = 0 "Nm"$).
- *Sbalzo destro $B H$:* scarico ($N = T = M_f = 0$).

*3) Sezione maggiormente caricata e diagrammi quotati*
La sezione maggiormente sollecitata è quella in corrispondenza della cerniera $A$, dove $M_f = +32 "Nm"$ (con $|T| = 80 "N"$ sul lato $A^-$ e $|N| = 120 "N"$ sul lato $A^+$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-19.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-19, pagina 11: Dimensioni target: 13.5 x 7.8 cm (unit: 1cm). Layout: piena larghezza centrata. Tre diagra */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 10 — Struttura a T ribaltata

Si consideri la struttura piana a T ribaltata rappresentata in figura, costituita da un montante verticale $A C B$ di altezza $L$ (vincolato con un carrello ad asse orizzontale in basso in $A$ e una cerniera fissa in alto in $B$) e da un traverso orizzontale $C D$ a sbalzo di lunghezza $s$, innestato nel nodo $C$ a distanza $L / 3$ sotto $B$ e caricato uniformemente da un carico distribuito $q$ diretto verso il basso.

*Dati:*
- Carico distribuito: $q = 1,5 "N/mm" = 1500 "N/m"$
- Altezza montante: $L = 3000 "mm" = 3 "m"$ ($L / 3 = 1 "m"$, $2 L / 3 = 2 "m"$)
- Lunghezza traverso: $s = 2000 "mm" = 2 "m"$

*Quesiti:*
+ Calcolare le reazioni vincolari in $A$ e $B$ e tracciare i diagrammi di $N$, $T$ e $M_f$.
+ Verificare l'equilibrio al nodo di intersezione $C$.
+ Indicare la sezione maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-20.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-20, pagina 5: Dimensioni target: 12.2 x 6.4 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
La risultante del carico distribuito è $Q = q dot s = 1500 dot 2 = 3000 "N"$, applicata a $s / 2 = 1 "m"$ a destra del montante. Scriviamo le equazioni cardinali (polo in $B$):
$ cases(
  gap: #0.8em,
  (+) arrow.t &quad V_B - Q = 0 arrow.r.double V_B = 3000 "N" (arrow.t),
  (+) B^("antiorario") &quad O_A dot L - Q dot s / 2 = 0 arrow.r.double O_A = (3000 dot 1) / 3 = 1000 "N" (arrow.r),
  (+) arrow.r &quad O_A - O_B = 0 arrow.r.double O_B = 1000 "N" (arrow.l)
) $

*2) Espressioni analitiche delle CdS ed equilibrio al nodo $C$*
- *Tratto verticale inferiore $A C$ ($0 <= y <= 2 "m"$ da $A$ a $C$):*
  $ N = 0 "N", quad T = -O_A = -1000 "N", quad M_f (y) = -1000 y $
  con $M_f (A) = 0$ e $M_f (C^("inf")) = -2000 "Nm"$ (fibre tese a sinistra).
- *Tratto verticale superiore $B C$ ($0 <= y' <= 1 "m"$ da $B$ a $C$):*
  $ N = +V_B = +3000 "N" quad ("trazione"), quad T = -O_B = -1000 "N", quad M_f (y') = +1000 y' $
  con $M_f (B) = 0$ e $M_f (C^("sup")) = +1000 "Nm"$ (fibre tese a destra).
- *Traverso $D C$ ($0 <= x' <= 2 "m"$ da $D$ verso $C$):*
  $ N = 0 "N", quad T(x') = +q x' = 1500 x' arrow.r.double T(D) = 0, quad T(C^("dx")) = +3000 "N" $
  $ M_f (x') = - (q (x')^2) / 2 = -750 (x')^2 arrow.r.double M_f (D) = 0, quad M_f (C^("dx")) = -3000 "Nm" $

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Verifica dell'equilibrio al nodo $C$:*
    - *Orizzontale:* i tagli dei due tratti verticali ($1000 "N"$ verso destra da $A C$ e $1000 "N"$ verso sinistra da $B C$) si equilibrano.
    - *Verticale:* la trazione del montante superiore ($+3000 "N"$ verso l'alto) equilibra il taglio del traverso ($3000 "N"$ verso il basso).
    - *Rotazione:* il momento trasmesso dal traverso ($3000 "Nm"$ orario) è esattamente bilanciato dalla somma dei momenti dei due rami verticali ($2000 + 1000 = 3000 "Nm"$ antiorari).
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es10-nodo-c.typ") /* figura es10-nodo-c: Dimensioni target: 7.4 x 4.6 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

*3) Sezione maggiormente caricata e diagrammi quotati*
La sezione maggiormente sollecitata è la sezione d'incastro del traverso al nodo $C$ ($C^("dx")$), dove $|M_f| = 3000 "Nm"$ e $|T| = 3000 "N"$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-21.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-21, pagina 12: Dimensioni target: 16.0 x 6.4 cm (unit: 1cm). Layout: piena larghezza centrata. Tre pannel */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 11 — Trave Gerber articolata con cerniera interna

Si consideri la trave Gerber orizzontale $A B C D$ rappresentata in figura, vincolata con un carrello in $A$, una cerniera fissa esterna in $C$ e un carrello in $D$, articolata mediante una cerniera interna in $B$. Sulla struttura agiscono due forze verticali concentrate uguali $F$ dirette verso il basso, poste rispettivamente in mezzeria del tratto $A B$ (a $2 a$ da $A$) e in mezzeria del tratto $C D$ (a $b$ da $C$).

*Dati:*
- Modulo sinistro: $a = 1,2 "m"$ ($2 a = 2,4 "m"$)
- Modulo destro: $b = 2 "m"$
- Forze concentrate: $F = 50 "N"$

*Quesiti:*
+ Calcolare le reazioni vincolari esterne (in $A, C, D$) e alla cerniera interna $B$.
+ Tracciare i diagrammi di $N$, $T$ e $M_f$ risolvendo con due sistemi di riferimento alle estremità ($A$ e $D$).
+ Verificare i diagrammi e indicare la sezione maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-22.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-22, pagina 5: Dimensioni target: 14.5 x 4.6 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Calcolo delle reazioni vincolari (scomposizione alla cerniera interna $B$)*
Separiamo la trave nella sottostruttura portata $A B$ (lunga $4 a = 4,8 "m"$) e nella sottostruttura portante $B C D$ (lunga $a + 2 b = 5,2 "m"$), esplicitando le reazioni uguali e opposte $O_B, V_B$ alla cerniera interna $B$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es11-sottostrutture.typ", max-h: 9.5cm) /* figura es11-sottostrutture: Dimensioni target: 14.5 x 4.4 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]
#v(0.6em)

*Sottostruttura $A B$* (semplicemente appoggiata con carico $F$ in mezzeria):
$ O_B = 0 "N", wide V_A = F / 2 = 25 "N" (arrow.t), wide V_B^("su " A B) = F / 2 = 25 "N" (arrow.t) $
Per il principio di azione e reazione, sul tratto $B C D$ agisce una forza verticale $V_B^("su " B C D) = 25 "N" (arrow.b)$.

*Sottostruttura $B C D$:*
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad O_C = 0 "N",
  (+) C^("antiorario") &quad V_B dot a - F dot b + V_D dot 2 b = 0 arrow.r.double 25 dot 1,2 - 50 dot 2 + 4 V_D = 0 arrow.r.double V_D = 17,5 "N" (arrow.t),
  (+) arrow.t &quad -V_B + V_C - F + V_D = 0 arrow.r.double V_C = 25 + 50 - 17,5 = 57,5 "N" (arrow.t)
) $

*2) Espressioni analitiche delle CdS (doppio sistema di riferimento)*
Lo sforzo normale è nullo ovunque ($N = 0$).
- *Da sinistra ($A$ verso $C$):*
  - $0 <= x < 2,4 "m"$ ($A$-$F_1$): $T = +25 "N"$, $M_f (x) = 25 x$ ($M_f (0) = 0$, $M_f (2,4) = +60 "Nm"$).
  - $2,4 < x < 6,0 "m"$ ($F_1$-$C$): $T = +25 - 50 = -25 "N"$, $M_f (x) = 60 - 25(x - 2,4)$ ($M_f (B) = M_f (4,8) = 0 "Nm"$, $M_f (C) = M_f (6,0) = -30 "Nm"$).
- *Da destra ($D$ verso $C$):*
  - $0 <= x' < 2,0 "m"$ ($D$-$F_2$): $T = -V_D = -17,5 "N"$, $M_f (x') = 17,5 x'$ ($M_f (D) = 0$, $M_f (2,0) = +35 "Nm"$).
  - $2,0 < x' < 4,0 "m"$ ($F_2$-$C$): $T = -17,5 + 50 = +32,5 "N"$, $M_f (x') = 35 - 32,5(x' - 2,0)$ ($M_f (C) = 35 - 65 = -30 "Nm"$, identico al sistema da sinistra; $M_f = 0$ a $0,923 "m"$ a destra di $C$).

*3) Verifiche, sezione critica e diagrammi quotati*
Il momento si annulla su $A$, $B$ e $D$; il taglio salta esattamente di $-50 "N"$ sotto le due forze $F$ e di $+57,5 "N"$ su $C$. La sezione maggiormente sollecitata è la mezzeria del tratto $A B$ (sotto la prima forza $F$), dove $M_f = +60 "Nm"$ e $|T| = 25 "N"$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-23.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-23, pagina 12: Dimensioni target: 13.5 x 2.0 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]
#v(0.35em)
#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-24.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-24, pagina 12: Dimensioni target: 13.5 x 3.6 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]
#v(0.35em)
#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-25.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-25, pagina 12: Dimensioni target: 13.5 x 4.0 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 12 — Struttura a L incastrata con cerniera interna

Si consideri la struttura piana a L rappresentata in figura, composta da un montante verticale $A B$ di altezza $b$ incastrato all'estremo superiore $A$, collegato tramite una cerniera interna nel nodo d'angolo $B$ al traverso orizzontale $B C$ di lunghezza $a$ appoggiato su un carrello in $C$. Sul montante agisce una forza orizzontale $F_2$ verso destra a distanza $b / 3$ sopra $B$; sul traverso agisce una forza verticale $F_1$ verso il basso in mezzeria ($a / 2$).

*Dati:*
- Lunghezza traverso: $a = 80 "mm"$ ($a / 2 = 40 "mm"$)
- Altezza montante: $b = 60 "mm"$ ($b / 3 = 20 "mm"$)
- Forze concentrate: $F_1 = 200 "N"$, $F_2 = 150 "N"$

*Quesiti:*
+ Calcolare le reazioni vincolari all'incastro $A$ e al carrello $C$.
+ Tracciare i diagrammi di $N$, $T$ e $M_f$ e verificarne la coerenza.
+ Indicare la sezione maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-26.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-26, pagina 6: Dimensioni target: 12.0 x 6.0 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Calcolo delle reazioni vincolari (sottostrutture separate in $B$)*

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Sottostruttura orizzontale $B C$:*
    $ O_B = 0 "N", wide V_B^("su " B C) = V_C = F_1 / 2 = 100 "N" (arrow.t) $

    *Sottostruttura verticale $A B$:* è soggetta a $F_2 = 150 "N" (arrow.r)$ a distanza $2 b / 3 = 40 "mm"$ sotto $A$ e alla reazione della cerniera $V_B^("su " A B) = 100 "N" (arrow.b)$ in $B$:
    $ cases(
      gap: #0.8em,
      (+) arrow.r &quad F_2 - O_A = 0 arrow.r.double O_A = 150 "N" (arrow.l),
      (+) arrow.t &quad V_A - V_B = 0 arrow.r.double V_A = 100 "N" (arrow.t),
      (+) A^("antiorario") &quad F_2 dot (2 b) / 3 - M_A = 0 arrow.r.double M_A = 150 dot 40 = 6000 "Nmm" quad ("orario")
    ) $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es12-sottostrutture.typ") /* figura es12-sottostrutture: Dimensioni target: 7.8 x 5.2 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

*2) Espressioni analitiche delle CdS e verifiche*
- *Montante $A B$ (scendendo da $A$ verso $B$, $0 <= y <= 60 "mm"$):*
  - $N = +V_A = +100 "N"$ (trazione, coerente con la forza verso il basso trasmessa dalla cerniera $B$).
  - Tratto superiore ($0 <= y <= 40 "mm"$): $T = -150 "N"$, $M_f (y) = 6000 - 150 y$ (fibre tese a sinistra: $M_f (A) = 6000 "Nmm"$, $M_f (40) = 0 "Nmm"$).
  - Tratto inferiore ($40 <= y <= 60 "mm"$): $T = 0 "N"$, $M_f = 0 "Nmm"$ (si annulla già nel punto di applicazione di $F_2$ e resta nullo fino alla cerniera $B$).
- *Traverso $B C$ ($0 <= x <= 80 "mm"$ da $B$ a $C$):*
  - $N = 0 "N"$.
  - Prima metà ($0 <= x < 40 "mm"$): $T = +100 "N"$, $M_f (x) = +100 x$ ($M_f (B) = 0$, $M_f (40) = +4000 "Nmm"$).
  - Seconda metà ($40 < x <= 80 "mm"$): $T = -100 "N"$, $M_f (x) = 4000 - 100(x - 40)$ ($M_f (C) = 0$).

_(Nota: nella figura riassuntiva a pagina 13 del PDF il picco del traverso è etichettato $4000 "Nm"$ per un refuso tipografico; con $a = 80 "mm"$ il valore corretto è $4000 "Nmm"$.)_

*3) Sezione maggiormente caricata e diagrammi quotati*
La sezione maggiormente sollecitata è la sezione d'incastro $A$, dove $|M_f| = 6000 "Nmm"$, $|T| = 150 "N"$ e $N = +100 "N"$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-27.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-27, pagina 13: Dimensioni target: 16.0 x 5.8 cm (unit: 1cm). Layout: piena larghezza centrata. Tre pannel */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 13 — Trave Gerber con carico distribuito

Si consideri la trave Gerber orizzontale $A D B C$ rappresentata in figura, costituita da tre tratti di uguale lunghezza $l$ sottoposti a un carico distribuito uniforme $q$ diretto verso il basso. La trave è vincolata mediante un carrello in $A$, una cerniera fissa esterna in $B$ (a distanza $2 l$ da $A$) e un carrello in $C$ (a distanza $3 l$ da $A$), con una cerniera interna $D$ posta a distanza $l$ da $A$.

*Dati (simbolici):*
- Lunghezza di ciascun tratto: $l$ (lunghezza totale $3 l$)
- Carico distribuito uniforme: $q$ (verso il basso)

*Quesiti:*
+ Calcolare le reazioni vincolari in $A, B, C$ (e alla cerniera interna $D$).
+ Tracciare i diagrammi di $N$, $T$ e $M_f$, verificando la curvatura parabolica di $M_f$ e la coerenza della deformata.
+ Indicare la sezione maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-28.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-28, pagina 6: Dimensioni target: 14.0 x 4.4 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Calcolo delle reazioni vincolari (sottostrutture separate in $D$)*
Separiamo la trave nella campata portata $A D$ (lunga $l$) e nella trave con sbalzo $D B C$ (lunga $2 l$).

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Sottostruttura $A D$:* trave appoggiata di luce $l$ con carico uniforme $q$:
    $ O_D = 0, wide V_A = (q l) / 2 (arrow.t), wide V_D^("su " A D) = (q l) / 2 (arrow.t) $
    Sul tratto $D B C$ la cerniera trasmette $V_D^("su " D B C) = (q l) / 2 (arrow.b)$.

    *Sottostruttura $D B C$* (polo in $B$):
    $ cases(
      gap: #0.8em,
      (+) arrow.r &quad O_B = 0,
      (+) B^("antiorario") &quad V_D dot l + (q l) l / 2 - (q l) l / 2 + V_C dot l = 0 arrow.r.double V_C = - (q l) / 2 (arrow.b),
      (+) arrow.t &quad - (q l) / 2 + V_B - 2 q l - (q l) / 2 = 0 arrow.r.double V_B = 3 q l (arrow.t)
    ) $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es13-sottostrutture.typ") /* figura es13-sottostrutture: Dimensioni target: 7.8 x 4.4 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

*2) Espressioni analitiche delle CdS e verifiche*
Lo sforzo normale è nullo ovunque ($N = 0$).
- *Tratto $A B$ ($0 <= x <= 2 l$ da $A$ verso $B$):*
  $ T(x) = (q l) / 2 - q x arrow.r.double T(0) = + (q l) / 2, quad T(l / 2) = 0, quad T(l) = - (q l) / 2, quad T(2 l^-) = - (3 q l) / 2 $
  $ M_f (x) = (q l) / 2 x - (q x^2) / 2 arrow.r.double M_f (0) = 0, quad M_f (l / 2) = + (q l^2) / 8, quad M_f (l) = 0, quad M_f (2 l) = -q l^2 $
- *Tratto $C B$ ($0 <= x' <= l$ da $C$ verso $B$, con $V_C = q l / 2 arrow.b$):*
  $ T(x') = + (q l) / 2 + q x' arrow.r.double T(C) = + (q l) / 2, quad T(B^+) = + (3 q l) / 2 $
  $ M_f (x') = - (q l) / 2 x' - (q (x')^2) / 2 arrow.r.double M_f (C) = 0, quad M_f (B) = -q l^2 $

*Verifiche:* in $B$ il taglio salta di $+3 q l / 2 - (-3 q l / 2) = +3 q l = V_B$; il momento è parabolico con pancia verso il basso su tutti i tratti (poiché $q$ è verso il basso), presenta massimo positivo $+q l^2 / 8$ a $x = l / 2$, si annulla sulla cerniera interna $D$ ($x = l$) e forma una cuspide negativa $-q l^2$ sull'appoggio $B$.

*3) Sezione maggiormente caricata e diagrammi quotati*
La sezione maggiormente sollecitata è quella sull'appoggio intermedio $B$, dove $|M_f| = q l^2$ e $|T| = 3 q l / 2$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-29.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-29, pagina 13: Dimensioni target: 14.5 x 7.5 cm (unit: 1cm). Layout: piena larghezza centrata. Due diagra */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 14 — Portale a tre cerniere con coppia adiacente alla cerniera interna

Si consideri il portale simmetrico a tre cerniere $A B C D E$ rappresentato in figura, costituito da due montanti verticali $A B$ ed $E D$ di altezza $h$ (vincolati alla base da due cerniere fisse $A$ ed $E$) e da un traverso orizzontale $B D$ di luce totale $2 l$, interrotto in mezzeria da una cerniera interna $C$. Immediatamente *a sinistra* della cerniera interna $C$ è applicata una coppia concentrata $M$ in senso orario.

*Dati:*
- Semiluce del traverso: $l = 3 "m"$ ($2 l = 6 "m"$)
- Altezza dei montanti: $h = 2 "m"$
- Coppia concentrata (a sinistra di $C$): $M = 1000 "Nm"$ (oraria)

*Quesiti:*
+ Calcolare le reazioni vincolari in $A$ ed $E$ e tracciare i diagrammi di $N$, $T$ e $M_f$.
+ Spiegare perché il diagramma di momento non si annulla a sinistra della cerniera interna $C$.
+ Indicare la sezione maggiormente caricata.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-30.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-30, pagina 7: Dimensioni target: 13.0 x 5.6 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
Scriviamo le tre equazioni cardinali globali affiancate dall'equazione ausiliaria di equilibrio alla rotazione attorno alla cerniera interna $C$ per la sottostruttura di destra $C D E$ (che è scarica di carichi esterni):
$ cases(
  gap: #0.8em,
  (+) arrow.r &quad O_A - O_E = 0 arrow.r.double O_A = O_E,
  (+) A^("antiorario") &quad V_E dot 2 l - M = 0 arrow.r.double V_E = M / (2 l) = 1000 / 6 = 166,7 "N" (arrow.t),
  (+) arrow.t &quad V_A + V_E = 0 arrow.r.double V_A = -166,7 "N" (arrow.b),
  "AUX" arrow.r C^("dx") &quad V_E dot l - O_E dot h = 0 arrow.r.double O_E = V_E dot l / h = 166,7 dot 3 / 2 = 250 "N" (arrow.l)
) $
Dalla prima equazione segue $O_A = 250 "N" (arrow.r)$.

*2) Espressioni analitiche delle CdS e comportamento alla cerniera $C$*

#grid(
  columns: (1.05fr, 0.95fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    - *Montante sinistro $A B$ ($0 <= y <= 2 "m"$ da $A$):*
      $ N = +166,7 "N", quad T = -250 "N", quad M_f (y) = -250 y $
      ($M_f (A) = 0$, $M_f (B) = -500 "Nm"$, fibre tese esterne).
    - *Semitraverso sinistro $B C^-$ ($0 <= x <= 3 "m"$ da $B$):*
      $ N = -250 "N", quad T = -166,7 "N" $
      $ M_f (x) = -500 - 166,7 x arrow.r.double M_f (C^-) = -1000 "Nm" $
    - *Semitraverso destro $C^+ D$ e montante $D E$:*
      in $C$ la coppia oraria $M = 1000 "Nm"$ provoca un salto $+1000 "Nm"$ portando $M_f (C^+) = 0 "Nm"$; su $C^+ D$: $N = -250 "N"$, $T = -166,7 "N"$, $M_f (x_2) = -166,7 x_2$ ($M_f (D) = -500 "Nm"$); su $E D$ (da $E$ a $D$): $N = -166,7 "N"$, $T = +250 "N"$, $M_f (y') = -250 y'$ ($M_f (E) = 0$, $M_f (D) = -500 "Nm"$).
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es14-conci.typ") /* figura es14-conci: Dimensioni target: 7.8 x 5.0 cm (unit: 1cm). Layout: affiancata in grid (1.05fr, 0.95fr).  */
  ],
)
#v(0.4em)

*Verifica concettuale:* il momento *non si annulla a sinistra della cerniera $C$* perché la coppia concentrata $M = 1000 "Nm"$ agisce sul ramo sinistro immediatamente prima del perno della cerniera; il salto $+1000 "Nm"$ annulla esattamente il momento in corrispondenza del perno ($M_f (C^+) = 0$), garantendo che la cerniera non trasmetta momento flettente.

*3) Sezione maggiormente caricata e diagrammi quotati*
La sezione maggiormente sollecitata è $C^-$ (immediatamente a sinistra della cerniera interna $C$), dove $|M_f| = 1000 "Nm"$ (con $N = -250 "N"$ e $T = -166,7 "N"$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-31.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-31, pagina 14: Dimensioni target: 12.5 x 4.4 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]
#v(0.35em)
#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-32.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-32, pagina 14: Dimensioni target: 12.5 x 4.4 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]
#v(0.35em)
#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-33.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-33, pagina 14: Dimensioni target: 13.0 x 5.0 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 15 — Albero incastrato soggetto a torsione

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    Si consideri l'albero rettilineo di lunghezza $l$ incastrato all'estremo sinistro $A$, soggetto a due coppie torcenti concentrate concordi: $2 M_t$ applicata in mezzeria ($x = l / 2$) e $M_t$ applicata all'estremo libero ($x = l$).

    *Dati (simbolici):*
    - Lunghezza albero: $l$
    - Coppie torcenti concordi: $2 M_t$ in $x = l / 2$, $M_t$ in $x = l$

    *Quesiti:*
    + Calcolare le reazioni vincolari all'incastro $A$.
    + Tracciare il diagramma del momento torcente $M_t (x)$.
    + Indicare la sezione (o il tratto) maggiormente caricata.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-34.typ") /* figura esercitazione-c2-p1-34, pagina 7: Dimensioni target: 8.6 x 4.4 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Sch */
  ],
)

=== Soluzione

*1) Calcolo delle reazioni vincolari*
Poiché sull'albero agiscono unicamente coppie torcenti attorno all'asse $x$, tutte le reazioni di forza e il momento flettente all'incastro sono nulli, mentre l'equilibrio alla rotazione attorno all'asse $x$ fornisce la coppia torcente reagente $M_(t A)$:
$ H_A = 0 "N", quad V_A = 0 "N", quad M_A = 0 "Nm", quad M_(t A) = 2 M_t + M_t = 3 M_t quad ("verso opposto alle coppie esterne") $

*2) Andamento del momento torcente e tratto maggiormente caricato*
Procedendo dall'estremo libero $x = l$ verso l'incastro $A$:
- *Tratto II ($l / 2 < x <= l$):* agisce solo la coppia di estremità $arrow.r.double M_t (x) = M_t$ (costante).
- *Tratto I ($0 <= x < l / 2$):* si somma la coppia intermedia $2 M_t$ $arrow.r.double M_t (x) = M_t + 2 M_t = 3 M_t$ (costante).

Il tratto maggiormente sollecitato è l'intera prima metà dell'albero ($0 <= x <= l / 2$), soggetta al momento torcente costante $3 M_t$.

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-35.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-35, pagina 15: Dimensioni target: 11.5 x 3.6 cm (unit: 1cm). Layout: piena larghezza centrata. Diagramma  */
]

#v(1em)
#line(length: 100%, stroke: 0.4pt + luma(200))

== Esercizio 16 — Albero con ruota dentata conica a denti diritti

Si consideri l'albero di trasmissione $A D B$ di lunghezza $l = a + b$ rappresentato in figura, riferito alla terna destrorsa $(x, y, z)$ ($x$ verso destra, $y$ verso l'alto, $z$ uscente dal foglio), vincolato mediante una cerniera sferica/fissa in $A$ e un carrello cilindrico in $B$. Nella sezione $D$ (a distanza $a$ da $A$) è calettata una ruota dentata conica a denti diritti di raggio primitivo $r$, soggetta nel punto di ingranamento superiore ($y = +r$) alle tre componenti di forza: tangenziale $F_t$ (lungo $+z$, uscente), radiale $F_r$ (lungo $-y$, verso il basso) e assiale $F_a$ (lungo $-x$, verso sinistra). All'estremo $B$ è applicata la coppia resistente $C$.

*Dati:*
- Forze di ingranamento: $F_t = 2000 "N"$, $F_r = 600 "N"$, $F_a = 1000 "N"$
- Raggio primitivo: $r = 0,1 "m"$
- Geometria dell'albero: $a = 0,4 "m"$, $b = 0,8 "m"$ ($l = 1,2 "m"$)

*Quesiti:*
+ Calcolare la coppia resistente $C$ che equilibra la coppia generata dall'ingranamento.
+ Determinare le reazioni vincolari, le espressioni analitiche e i diagrammi di sollecitazione ($N$, $T$, $M_f$, $M_t$) sui due piani ortogonali ($x y$ e $x z$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-36.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-36, pagina 7: Dimensioni target: 13.5 x 6.0 cm (unit: 1cm). Layout: piena larghezza centrata. Schema str */
]
#v(0.6em)

=== Soluzione

*1) Trasporto delle forze sull'asse e calcolo della coppia resistente $C$*
Trasportiamo le tre forze dal punto di ingranamento ($y = +r$) sull'asse dell'albero ($y = 0, z = 0$) in $D$:
- $F_t$ (lungo $+z$, braccio $r$) genera sull'asse una forza $F_t = 2000 "N"$ lungo $+z$ e un *momento torcente*:
  $ M_t = F_t dot r = 2000 dot 0,1 = 200 "Nm" $
  Per l'equilibrio alla rotazione attorno all'asse $x$, la coppia resistente in $B$ vale esattamente:
  $ C = M_t = 200 "Nm" quad ("verso opposto a quello generato da " F_t) $
- $F_a$ (lungo $-x$, braccio $r$) genera sull'asse una forza assiale $F_a = 1000 "N"$ verso sinistra e una *coppia flettente di trasporto* nel piano $x y$:
  $ M_("tr") = F_a dot r = 1000 dot 0,1 = 100 "Nm" quad ("antioraria nel piano " x y) $
- $F_r$ (lungo $-y$) ha retta d'azione incidente sull'asse e rimane una pura forza trasversale $F_r = 600 "N"$ nel piano $x y$.

*2) Reazioni vincolari e CdS sui due piani ortogonali*
L'equilibrio lungo l'asse $x$ fornisce la reazione assiale in $A$:
$ (+) arrow.r quad O_A - F_a = 0 arrow.r.double O_A = 1000 "N" (arrow.r) $
Da ciò segue lo sforzo normale: $N(x) = -1000 "N"$ (compressione) nel tratto $A D$ ($0 <= x < 0,4 "m"$) e $N(x) = 0 "N"$ nel tratto $D B$ ($0,4 < x <= 1,2 "m"$).

#grid(
  columns: (1fr, 1.15fr),
  column-gutter: 1.4em,
  align: (left + horizon, center + horizon),
  [
    *Piano $x y$* (carichi: $F_r = 600 "N" arrow.b$ e coppia antioraria $M_("tr") = 100 "Nm"$ in $D$):
    $ cases(
      gap: #0.8em,
      (+) A^("antiorario") &quad V_(B, x y) dot 1,2 - 600 dot 0,4 + 100 = 0 arrow.r.double V_(B, x y) = 116,7 "N" (arrow.t),
      (+) arrow.t &quad V_(A, x y) + V_(B, x y) - 600 = 0 arrow.r.double V_(A, x y) = 483,3 "N" (arrow.t)
    ) $
    - *Tratto $A D$ ($0 <= x < 0,4 "m"$):* $T_(x y) = +483,33 "N"$, $M_(f, x y) (x) = 483,33 x$ ($M_(f, x y) (D^-) = +193,33 "Nm"$).
    - *Tratto $D B$ ($0,4 < x <= 1,2 "m"$):* $T_(x y) = -116,67 "N"$, salto di $-100 "Nm"$ in $D$ $arrow.r.double M_(f, x y) (D^+) = +93,33 "Nm"$, lineare a $0$ in $B$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/es16-piani.typ") /* figura es16-piani: Dimensioni target: 8.0 x 5.2 cm (unit: 1cm). Layout: affiancata in grid (1fr, 1.15fr). Due */
  ],
)
#v(0.4em)

*Piano $x z$* (carico: forza tangenziale $F_t = 2000 "N"$ lungo $+z$ in $D$):
$ cases(
  gap: #0.8em,
  (+) A &quad V_(B, x z) dot 1,2 - 2000 dot 0,4 = 0 arrow.r.double V_(B, x z) = 666,7 "N" quad ("verso " -z),
  sum F_z = 0 &quad V_(A, x z) = 2000 - 666,7 = 1333,3 "N" quad ("verso " -z)
) $
- *Tratto $A D$ ($0 <= x < 0,4 "m"$):* $T_(x z) = -1333,33 "N"$, $M_(f, x z) (x) = -1333,33 x$ ($M_(f, x z) (D) = -533,33 "Nm"$).
- *Tratto $D B$ ($0,4 < x <= 1,2 "m"$):* $T_(x z) = +666,67 "N"$, $M_(f, x z)$ lineare da $-533,33 "Nm"$ in $D$ a $0$ in $B$.

*Momento torcente:* $M_t (x) = 0$ nel tratto $A D$ ($0 <= x < 0,4 "m"$) e $M_t (x) = 200 "Nm"$ (costante) nel tratto $D B$ ($0,4 < x <= 1,2 "m"$).

_(Nota: nella tavola riassuntiva a pagina 15 del PDF le etichette numeriche sui due tratti dei grafici $T_("piano XY")$ e $T_("piano XZ")$ risultano graficamente invertite rispetto alle altezze dei rettangoli; i valori corretti su $A D$ e $D B$ sono quelli sopra ricavati.)_

La sezione maggiormente sollecitata è quella di calettamento della ruota dentata $D$ ($x = 0,4 "m"$), dove il momento flettente risultante raggiunge $M_f (D^-) = sqrt(193.33^2 + 533.33^2) approx 567,3 "Nm"$ (sul lato $D^+$ si ha $M_f (D^+) = sqrt(93.33^2 + 533.33^2) approx 541,4 "Nm"$ combinato con il momento torcente $M_t = 200 "Nm"$).

#align(center)[
  #fig-safe(include "../../figs/esercitazione-2-3---reazioni-vincolari-e-cds/esercitazione-c2-p1-37.typ", max-h: 9.5cm) /* figura esercitazione-c2-p1-37, pagina 15: Dimensioni target: 13.5 x 9.2 cm (unit: 1cm). Layout: piena larghezza centrata. Sei diagra */
]
