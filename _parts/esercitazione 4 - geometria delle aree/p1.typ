#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Esercitazione 4 — Geometria delle aree

== Richiami teorici: formule, metodi e derivazioni

*Metodi risolutivi, ipotesi e convenzioni.* Le caratteristiche geometriche delle sezioni composte si determinano per *scomposizione in figure elementari* (somma di aree piene con segno $+$ e sottrazione di fori con segno $-$), sfruttando l'additività degli integrali di area. Le relazioni valgono nell'ipotesi di #ipotesi[sezione piana omogenea giacente nel piano $y$–$z$] (con asse della trave $x$ ortogonale alla sezione). Nei casi con riferimento ausiliario allo spigolo inferiore destro si adotta la convenzione delle slide ($z$ verso sinistra, $y$ verso l'alto); in presenza di simmetria conviene centrare gli assi direttamente sugli assi di simmetria.

*Da dove arrivano le formule.*
- *Teorema di Huygens-Steiner (trasporto):* siano $(z_1, y_1)$ assi baricentrici della figura elementare ($S_(z_1) = integral_A y_1 dif A = 0$, $S_(y_1) = integral_A z_1 dif A = 0$) e $(z_2, y_2)$ una coppia di assi paralleli tali che $a_2 = a_1 + d$ (con $a in {z, y}$). Sviluppando il quadrato nell'integrale d'inerzia si ottiene:
  $ I_2 = integral_A (a_1 + d)^2 dif A = integral_A a_1^2 dif A + 2 d underbrace(integral_A a_1 dif A, S_1 = 0) + d^2 integral_A dif A = I_1 + A d^2 $
  Analogamente, per il momento centrifugo con $z_2 = z_1 + d_z$ e $y_2 = y_1 + d_y$, l'annullamento dei momenti statici baricentrici elimina i termini misti lineari e fornisce $I_(z_2 y_2) = I_(z_1 y_1) + A d_z d_y$.
- *Assi principali d'inerzia $(zeta, eta)$:* ruotando gli assi baricentrici $(z_G, y_G)$ di un angolo $alpha$ (positivo in senso antiorario rispetto al piano $z$–$y$ delle slide), il prodotto d'inerzia ruotato vale $I_(zeta eta) (alpha) = frac(I_(z, G) - I_(y, G), 2) sin(2 alpha) - I_(z_G y_G) cos(2 alpha)$. Imponendo $I_(zeta eta) (alpha) = 0$ si ricavano l'inclinazione principale $tan(2 alpha) = frac(2 I_(z_G y_G), I_(z, G) - I_(y, G))$ e i corrispondenti momenti d'inerzia estremali $I_zeta, I_eta$.

#nota-metodo(titolo: "Formule da usare e significato dei simboli — Geometria delle aree")[
  - *Baricentro $G(z_G, y_G)$* ($A_("tot")$ in $"mm"^2$, momenti statici $S_z, S_y$ in $"mm"^3$):
    $ A_("tot") = sum_i plus.minus A_i , quad z_G = frac(S_y, A_("tot")) = frac(sum_i plus.minus A_i z_(B_i), A_("tot")) , quad y_G = frac(S_z, A_("tot")) = frac(sum_i plus.minus A_i y_(B_i), A_("tot")) $
  - *Inerzie baricentriche (Huygens-Steiner)* con bracci $Delta z_i = z_(B_i) - z_G$, $Delta y_i = y_(B_i) - y_G$ (in $"mm"^4$; $1 "cm"^4 = 10^4 "mm"^4$):
    $ I_(z, G) = sum_i plus.minus (I_(z, B_i) + A_i Delta y_i^2) , quad I_(y, G) = sum_i plus.minus (I_(y, B_i) + A_i Delta z_i^2) , quad I_(z_G y_G) = sum_i plus.minus (I_(z y, B_i) + A_i Delta z_i Delta y_i) $
  - *Direzioni principali e momenti principali d'inerzia* (se esiste almeno un asse di simmetria parallelo a $z_G$ o $y_G$, allora $I_(z_G y_G) = 0$ e $alpha = 0 degree$):
    $ tan(2 alpha) = frac(2 I_(z_G y_G), I_(z, G) - I_(y, G)) , quad I_(zeta, eta) = frac(I_(z, G) + I_(y, G), 2) plus.minus sqrt((frac(I_(z, G) - I_(y, G), 2))^2 + I_(z_G y_G)^2) $

  #table(
    columns: (1.5fr, 1.0fr, 1.1fr, 1.1fr, 0.8fr),
    inset: (x: 5pt, y: 4pt),
    align: (left, center, center, center, center),
    fill: (_, y) => if y == 0 { c-tabella-accent } else { none },
    [*Figura elementare*], [*Area $A$*], [*$I_(z, B)$*], [*$I_(y, B)$*], [*$I_(z y, B)$*],
    [Rettangolo ($B$ lungo $z$, $H$ lungo $y$)], [$B H$], [$frac(B H^3, 12)$], [$frac(H B^3, 12)$], [$0$],
    [Cerchio pieno (raggio $R$, diam. $D$)], [$pi R^2$], [$frac(pi R^4, 4) = frac(pi D^4, 64)$], [$frac(pi R^4, 4) = frac(pi D^4, 64)$], [$0$],
    [Triangolo rettangolo (base $B$, alt. $H$)], [$frac(B H, 2)$], [$frac(B H^3, 36)$], [$frac(H B^3, 36)$], [$plus.minus frac(B^2 H^2, 72)$],
  )
]

#nota-attenzione(titolo: "Attenzione — Errori frequenti")[
  Nel trasporto del momento centrifugo $A_i Delta z_i Delta y_i$ il segno dei bracci è decisivo (a differenza di $Delta y_i^2$ e $Delta z_i^2$ che sono sempre positivi). Per i fori vanno sottratti sia l'inerzia propria sia il termine di trasporto; prestare infine attenzione al fattore $10^4$ nel passaggio da $"mm"^4$ a $"cm"^4$.
]

== Esercizio 1 — Sezioni composte elementari

Per ciascuna delle tre sezioni piane seguenti, riferite al sistema ausiliario $z$–$y$ con origine nello spigolo inferiore destro ($z$ verso sinistra, $y$ verso l'alto), si chiede di determinare:
+ le coordinate del baricentro $G(z_G, y_G)$;
+ i momenti d'inerzia baricentrici $I_(z, G)$, $I_(y, G)$ e il momento centrifugo $I_(z_G y_G)$;
+ l'inclinazione $alpha$ degli assi principali d'inerzia e i momenti principali $I_zeta$, $I_eta$.

=== Sezione (a) — Sezione a L

#figrid(
  [
    *Dati geometrici:* sezione a L di spessori e ingombri $a = 100 "mm"$, $b = 400 "mm"$, $c = 150 "mm"$, $h = 500 "mm"$.

    L'ala orizzontale inferiore ha spessore $a$ e larghezza totale $b$; l'ala verticale destra ha larghezza $c$ e altezza totale $h$. Non essendo presenti assi di simmetria, il prodotto d'inerzia $I_(z_G y_G)$ risulta non nullo e gli assi principali $(zeta, eta)$ sono ruotati rispetto a $(z_G, y_G)$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-4---geometria-delle-aree/esercitazione-c3-p1-01.typ") /* figura esercitazione-c3-p1-01, pagina 1: Dimensioni target: 8.2 x 4.4 cm (unit: 1cm). Layout: affiancata in figrid (1fr, 1.15fr). S */
  ],
  columns: (1fr, 1.15fr),
)

==== Soluzione

Scomponiamo la sezione per sottrazione: rettangolo pieno $1$ ($B_1 = b = 400 "mm"$, $H_1 = h = 500 "mm"$) meno rettangolo vuoto $2$ in alto a sinistra ($B_2 = b - c = 250 "mm"$, $H_2 = h - a = 400 "mm"$).

*Baricentro:*
$ A_1 = 400 dot 500 = 200 thin 000 "mm"^2 , quad z_(B 1) = 200 "mm" , quad y_(B 1) = 250 "mm" $
$ A_2 = 250 dot 400 = 100 thin 000 "mm"^2 , quad z_(B 2) = c + B_2 / 2 = 275 "mm" , quad y_(B 2) = a + H_2 / 2 = 300 "mm" $
$ A_("tot") = A_1 - A_2 = 100 thin 000 "mm"^2 , quad z_G = frac(200 thin 000 dot 200 - 100 thin 000 dot 275, 100 thin 000) = 125 "mm" , quad y_G = frac(200 thin 000 dot 250 - 100 thin 000 dot 300, 100 thin 000) = 200 "mm" $

*Trasporto di Huygens-Steiner:* i bracci rispetto a $G$ sono $Delta z_1 = 200 - 125 = +75 "mm"$, $Delta y_1 = 250 - 200 = +50 "mm"$ e $Delta z_2 = 275 - 125 = +150 "mm"$, $Delta y_2 = 300 - 200 = +100 "mm"$. Riassumendo in tabella (valori d'inerzia in $10^6 "mm"^4$):

#table(
  columns: (1.5fr, 0.85fr, 0.7fr, 0.7fr, 1.05fr, 1.05fr, 1.05fr, 1.05fr, 1.05fr),
  inset: (x: 3.5pt, y: 4pt),
  align: (left, right, right, right, right, right, right, right, right),
  fill: (_, y) => if y == 0 { c-tabella-accent } else { none },
  [*Elemento*], [*$A$* ($"mm"^2$)], [*$z_B$* ($"mm"$)], [*$y_B$* ($"mm"$)], [*$I_(z, B)$* ($10^6 "mm"^4$)], [*$I_(y, B)$* ($10^6 "mm"^4$)], [*$I_(z, G)$* ($10^6 "mm"^4$)], [*$I_(y, G)$* ($10^6 "mm"^4$)], [*$I_(z_G y_G)$* ($10^6 "mm"^4$)],
  [1 (pieno $400 times 500$)], [$200 thin 000$], [$200$], [$250$], [$4166.67$], [$2666.67$], [$4666.67$], [$3791.67$], [$+750.00$],
  [2 (vuoto $250 times 400$)], [$100 thin 000$], [$275$], [$300$], [$1333.33$], [$520.83$], [$2333.33$], [$2770.83$], [$+1500.00$],
  [*Differenza ($1 - 2$)*], [*$100 thin 000$*], [*$125$*], [*$200$*], [—], [—], [*$2333.33$*], [*$1020.83$*], [*$-750.00$*],
)

Dividendo per $10^4$ si converte in $"cm"^4$: $I_(z, G) = 233 thin 333 "cm"^4$, $I_(y, G) = 102 thin 083 "cm"^4$, $I_(z_G y_G) = -75 thin 000 "cm"^4$.

#figrid(
  [
    *Assi principali d'inerzia:*
    $ tan(2 alpha) = frac(2 (-750.00), 2333.33 - 1020.83) = -1.1429 $
    $ ==> alpha = -24.42 degree space (-0.4260 "rad") $
    $ I_(zeta, eta) = frac(2333.33 + 1020.83, 2) plus.minus sqrt(656.25^2 + (-750)^2) $
    $ I_zeta = 267 thin 366 "cm"^4 approx 267 thin 400 "cm"^4 , quad I_eta = 68 thin 051 "cm"^4 $
  ],
  [
    #fig-safe(include "../../figs/esercitazione-4---geometria-delle-aree/esercitazione-c3-p1-01b.typ") /* figura esercitazione-c3-p1-01b, pagina 1: Dimensioni target: 7.8 x 4.4 cm (unit: 1cm). Layout: affiancata in figrid (1.05fr, 0.95fr) */
  ],
  columns: (1.05fr, 0.95fr),
)

=== Sezione (b) — Sezione a T rovesciata

#figrid(
  [
    *Dati geometrici:* sezione a T rovesciata con $a = 100 "mm"$, $b = 400 "mm"$, $c = 120 "mm"$, $h = 500 "mm"$.

    La sezione presenta un asse di simmetria verticale passante per $z = b / 2 = 200 "mm"$: ciò implica immediatamente $z_G = 200 "mm"$, $I_(z_G y_G) = 0$ e coincidenza tra assi baricentrici e principali ($alpha = 0 degree$).
  ],
  [
    #fig-safe(include "../../figs/esercitazione-4---geometria-delle-aree/esercitazione-c3-p1-02.typ") /* figura esercitazione-c3-p1-02, pagina 1: Dimensioni target: 8.2 x 4.4 cm (unit: 1cm). Layout: affiancata in figrid (1fr, 1.15fr). S */
  ],
  columns: (1fr, 1.15fr),
)

==== Soluzione

Scomponiamo la sezione come somma del rettangolo di base $1$ ($400 times 100 "mm"$) e dell'anima verticale $2$ ($120 times 400 "mm"$).

*Baricentro:* $A_1 = 40 thin 000 "mm"^2$ ($y_(B 1) = 50 "mm"$), $A_2 = 48 thin 000 "mm"^2$ ($y_(B 2) = 100 + 200 = 300 "mm"$), da cui:
$ A_("tot") = 88 thin 000 "mm"^2 , quad z_G = 200 "mm" , quad y_G = frac(40 thin 000 dot 50 + 48 thin 000 dot 300, 88 thin 000) = 186.36 "mm" approx 186 "mm" $

*Trasporto di Huygens-Steiner:* $Delta z_1 = Delta z_2 = 0$, $Delta y_1 = 50 - 186.36 = -136.36 "mm"$, $Delta y_2 = 300 - 186.36 = +113.64 "mm"$.

#table(
  columns: (1.5fr, 0.85fr, 0.7fr, 0.7fr, 1.05fr, 1.05fr, 1.05fr, 1.05fr, 0.9fr),
  inset: (x: 3.5pt, y: 4pt),
  align: (left, right, right, right, right, right, right, right, right),
  fill: (_, y) => if y == 0 { c-tabella-accent } else { none },
  [*Elemento*], [*$A$* ($"mm"^2$)], [*$z_B$* ($"mm"$)], [*$y_B$* ($"mm"$)], [*$I_(z, B)$* ($10^6 "mm"^4$)], [*$I_(y, B)$* ($10^6 "mm"^4$)], [*$I_(z, G)$* ($10^6 "mm"^4$)], [*$I_(y, G)$* ($10^6 "mm"^4$)], [*$I_(z_G y_G)$*],
  [1 (base $400 times 100$)], [$40 thin 000$], [$200$], [$50$], [$33.33$], [$533.33$], [$777.13$], [$533.33$], [$0$],
  [2 (anima $120 times 400$)], [$48 thin 000$], [$200$], [$300$], [$640.00$], [$57.60$], [$1259.83$], [$57.60$], [$0$],
  [*Somma ($1 + 2$)*], [*$88 thin 000$*], [*$200$*], [*$186.36$*], [—], [—], [*$2036.97$*], [*$590.93$*], [*$0$*],
)

*Risultati finali:* $I_(z, G) = I_zeta = 203 thin 697 "cm"^4$, $I_(y, G) = I_eta = 59 thin 093 "cm"^4$, $I_(z_G y_G) = 0$, $alpha = 0 degree$.

=== Sezione (c) — Rettangolo con foro centrale

#figrid(
  [
    *Dati geometrici:* sezione rettangolare piena di base $b = 400 "mm"$ e altezza totale $h + 2 a = 600 "mm"$ (con $a = 100 "mm"$, $h = 400 "mm"$), alleggerita da un foro rettangolare centrale di dimensioni $c times h = 100 times 400 "mm"$.

    Per doppia simmetria, il baricentro $G$ coincide con il centro geometrico di entrambi i rettangoli ($Delta z = Delta y = 0$).
  ],
  [
    #fig-safe(include "../../figs/esercitazione-4---geometria-delle-aree/esercitazione-c3-p1-03.typ") /* figura esercitazione-c3-p1-03, pagina 1: Dimensioni target: 8.2 x 4.4 cm (unit: 1cm). Layout: affiancata in figrid (1fr, 1.15fr). S */
  ],
  columns: (1fr, 1.15fr),
)

==== Soluzione

Sottraiamo al rettangolo pieno $1$ ($400 times 600 "mm"$) il foro centrale $2$ ($100 times 400 "mm"$). Poiché i baricentri coincidono in $G(200, 300) "mm"$, i termini di trasporto sono identicamente nulli e si sottraggono direttamente le inerzie proprie:

#table(
  columns: (1.5fr, 0.9fr, 0.8fr, 0.8fr, 1.25fr, 1.25fr, 0.9fr),
  inset: (x: 4pt, y: 4pt),
  align: (left, right, right, right, right, right, right),
  fill: (_, y) => if y == 0 { c-tabella-accent } else { none },
  [*Elemento*], [*$A$* ($"mm"^2$)], [*$z_B$* ($"mm"$)], [*$y_B$* ($"mm"$)], [*$I_(z, G) = I_(z, B)$* ($10^6 "mm"^4$)], [*$I_(y, G) = I_(y, B)$* ($10^6 "mm"^4$)], [*$I_(z_G y_G)$*],
  [1 (pieno $400 times 600$)], [$240 thin 000$], [$200$], [$300$], [$7200.00$], [$3200.00$], [$0$],
  [2 (vuoto $100 times 400$)], [$40 thin 000$], [$200$], [$300$], [$533.33$], [$33.33$], [$0$],
  [*Differenza ($1 - 2$)*], [*$200 thin 000$*], [*$200$*], [*$300$*], [*$6666.67$*], [*$3166.67$*], [*$0$*],
)

*Risultati finali:* $z_G = 200 "mm"$, $y_G = 300 "mm"$, $I_(z, G) = I_zeta = 666 thin 667 "cm"^4$, $I_(y, G) = I_eta = 316 thin 667 "cm"^4$, $I_(z_G y_G) = 0$, $alpha = 0 degree$.

== Esercizio 2 — Profilo a Z

#figrid(
  [
    *Testo e dati:* si consideri un profilo a Z di spessore costante $s = 10 "mm"$, altezza totale $L = 120 "mm"$ e larghezza di ciascuna ala $H = 60 "mm"$ (ingombro orizzontale complessivo $B_("tot") = 2 H - s = 110 "mm"$). Riferimento ausiliario $z$–$y$ sullo spigolo inferiore destro ($z$ verso sinistra, $y$ verso l'alto).

    *Quesiti:*
    + determinare la posizione del baricentro $G(z_G, y_G)$;
    + calcolare $I_(z, G)$, $I_(y, G)$ e $I_(z_G y_G)$;
    + ricavare l'inclinazione $alpha$ e i momenti principali d'inerzia $I_zeta$, $I_eta$.
  ],
  [
    #fig-safe(include "../../figs/esercitazione-4---geometria-delle-aree/esercitazione-c3-p1-04.typ") /* figura esercitazione-c3-p1-04, pagina 2: Dimensioni target: 8.2 x 4.4 cm (unit: 1cm). Layout: affiancata in figrid (1fr, 1.15fr). S */
  ],
  columns: (1fr, 1.15fr),
)

=== Soluzione

La sezione è *emisimmetrica* rispetto al proprio centro geometrico $G$: per simmetria centrale il baricentro cade immediatamente a metà degli ingombri, $z_G = 110 / 2 = 55 "mm"$ e $y_G = 120 / 2 = 60 "mm"$. Non esistendo assi di simmetria ortogonali, il momento centrifugo $I_(z_G y_G)$ è diverso da zero.

Scomponiamo il profilo sottraendo al rettangolo pieno circoscritto $1$ ($110 times 120 "mm"$) i due rettangoli vuoti simmetrici $2$ (in alto a destra) e $3$ (in basso a sinistra), ciascuno di base $H - s = 50 "mm"$ e altezza $L - s = 110 "mm"$. I rispettivi bracci rispetto a $G(55, 60) "mm"$ valgono:
$ (Delta z_1, Delta y_1) = (0, 0) , quad (Delta z_2, Delta y_2) = (25 - 55, 65 - 60) = (-30, +5) "mm" , quad (Delta z_3, Delta y_3) = (85 - 55, 55 - 60) = (+30, -5) "mm" $

Entrambi i vuoti generano lo stesso prodotto centrifugo negativo $A_2 Delta z_2 Delta y_2 = 5500 dot (-30)(+5) = -825 thin 000 "mm"^4$; sottraendoli al rettangolo pieno si ottiene un contributo complessivo positivo ($I_(z_G y_G) = 0 - 2(-825 thin 000) = +1.65 dot 10^6 "mm"^4$).

#table(
  columns: (1.5fr, 0.75fr, 0.65fr, 0.65fr, 1.05fr, 1.05fr, 1.05fr, 1.05fr, 1.05fr),
  inset: (x: 3.5pt, y: 4pt),
  align: (left, right, right, right, right, right, right, right, right),
  fill: (_, y) => if y == 0 { c-tabella-accent } else { none },
  [*Elemento*], [*$A$* ($"mm"^2$)], [*$z_B$* ($"mm"$)], [*$y_B$* ($"mm"$)], [*$I_(z, B)$* ($"mm"^4$)], [*$I_(y, B)$* ($"mm"^4$)], [*$I_(z, G)$* ($"mm"^4$)], [*$I_(y, G)$* ($"mm"^4$)], [*$I_(z_G y_G)$* ($"mm"^4$)],
  [1 (pieno $110 times 120$)], [$13 thin 200$], [$55$], [$60$], [$15 thin 840 thin 000$], [$13 thin 310 thin 000$], [$15 thin 840 thin 000$], [$13 thin 310 thin 000$], [$0$],
  [2 (vuoto $50 times 110$)], [$5 thin 500$], [$25$], [$65$], [$5 thin 545 thin 833$], [$1 thin 145 thin 833$], [$5 thin 683 thin 333$], [$6 thin 095 thin 833$], [$-825 thin 000$],
  [3 (vuoto $50 times 110$)], [$5 thin 500$], [$85$], [$55$], [$5 thin 545 thin 833$], [$1 thin 145 thin 833$], [$5 thin 683 thin 333$], [$6 thin 095 thin 833$], [$-825 thin 000$],
  [*Diff. ($1 - 2 - 3$)*], [*$2 thin 200$*], [*$55$*], [*$60$*], [—], [—], [*$4 thin 473 thin 333$*], [*$1 thin 118 thin 333$*], [*$+1 thin 650 thin 000$*],
)

#figrid(
  [
    *Assi e momenti principali d'inerzia:*
    $ tan(2 alpha) = frac(2 dot 1.650 dot 10^6, (4.473 - 1.118) dot 10^6) = 0.9836 $
    $ ==> alpha = 22.3 degree space (0.3886 "rad") $
    $ I_(zeta, eta) = (2.796 plus.minus sqrt(1.678^2 + 1.650^2)) dot 10^6 "mm"^4 $
    $ I_zeta = 5.15 dot 10^6 "mm"^4 , quad I_eta = 4.43 dot 10^5 "mm"^4 $
    _Nota: con gli arrotondamenti intermedi delle slide ($I_(z, G) approx 4.47 dot 10^6 "mm"^4$, $I_(y, G) approx 1.12 dot 10^6 "mm"^4$) si riporta $I_zeta approx 5.14 dot 10^6 "mm"^4$._
  ],
  [
    #fig-safe(include "../../figs/esercitazione-4---geometria-delle-aree/esercitazione-c3-p1-04b.typ") /* figura esercitazione-c3-p1-04b, pagina 2: Dimensioni target: 7.8 x 4.4 cm (unit: 1cm). Layout: affiancata in figrid (1.05fr, 0.95fr) */
  ],
  columns: (1.05fr, 0.95fr),
)

== Esercizio 3 — Profilato estruso in alluminio

#figrid(
  [
    *Testo e dati:* un profilato estruso in alluminio ha sezione a U capovolta con larghezza $b = 100 "mm"$, altezza $h = 50 "mm"$ e spessore uniforme $s = 5 "mm"$.

    *Quesiti:*
    + individuare la posizione del baricentro $G$;
    + calcolare i momenti d'inerzia baricentrici principali $I_(z, G)$ e $I_(y, G)$.
  ],
  [
    #fig-safe(image("../../figs/esercitazione-c3-p1-05.jpg")) /* figura esercitazione-c3-p1-05, pagina 2: Dimensioni target: 8.0 x 3.8 cm (unit: 1cm). Layout: affiancata in figrid (1fr, 1.15fr). S */
  ],
  columns: (1fr, 1.15fr),
)

=== Soluzione

Fissiamo l'asse ausiliario $z$ lungo il lembo inferiore e l'asse $y$ lungo un bordo verticale. Per simmetria rispetto alla verticale mediana si ha $z_G = b / 2 = 50 "mm"$ e $I_(z_G y_G) = 0$. Scomponiamo la sezione come differenza tra il rettangolo pieno $1$ ($100 times 50 "mm"$) e la cavità interna $2$ ($(b - 2 s) times (h - s) = 90 times 45 "mm"$):
$ A_1 = 100 dot 50 = 5000 "mm"^2 , quad y_(B 1) = 25 "mm" ; quad A_2 = 90 dot 45 = 4050 "mm"^2 , quad y_(B 2) = 22.5 "mm" $

*Baricentro:*
$ A_("tot") = 5000 - 4050 = 950 "mm"^2 , quad y_G = frac(5000 dot 25 - 4050 dot 22.5, 950) = frac(33 thin 875, 950) = 35.66 "mm" $

*Momenti d'inerzia baricentrici:* i bracci verticali risultano $Delta y_1 = 25 - 35.66 = -10.66 "mm"$ e $Delta y_2 = 22.5 - 35.66 = -13.16 "mm"$, mentre $Delta z_1 = Delta z_2 = 0$. Applicando Huygens-Steiner per sottrazione:
$ I_(z, G) = (frac(100 dot 50^3, 12) + 5000 dot 10.658^2) - (frac(90 dot 45^3, 12) + 4050 dot 13.158^2) = 1 thin 609 thin 620 - 1 thin 384 thin 615 = 225 thin 005 "mm"^4 $
$ I_(y, G) = frac(50 dot 100^3, 12) - frac(45 dot 90^3, 12) = 4 thin 166 thin 667 - 2 thin 733 thin 750 = 1 thin 432 thin 917 "mm"^4 $

== Esercizio 4 — Trave composta con quattro cantonali UNI 5387

*Testo e dati:* una trave composta è costituita da un piatto rettangolare verticale ($b = 10 "mm"$, $h = 120 "mm"$) saldato simmetricamente a quattro cantonali a lati eguali UNI 5387. Ciascun cantonale ha caratteristiche tabellate $e = 5 "mm"$ (distanza del baricentro $B$ dai lati esterni), spessore $d = 11.6 "mm"$, area $A_c = 379 "mm"^2$ e momenti d'inerzia baricentrici propri $I_(z, B) = I_(y, B) = 5.43 dot 10^6 "mm"^4$.

*Quesito:* calcolare i momenti d'inerzia baricentrici principali $I_(z, G)$ e $I_(y, G)$ della sezione composta.

#fig-safe(image("../../figs/esercitazione-c3-p1-06.jpg"), max-h: 6.5cm) /* figura esercitazione-c3-p1-06, pagina 3: Dimensioni target: 12.8 x 4.5 cm (unit: 1cm). Layout: piena larghezza (due pannelli affian */

=== Soluzione

La sezione è doppiamente simmetrica: il baricentro globale $G$ coincide con il centro del piatto verticale e gli assi baricentrici $(z_G, y_G)$ sono principali d'inerzia ($I_(z_G y_G) = 0$). Inoltre i quattro cantonali occupano posizioni simmetriche nei quattro quadranti, quindi forniscono lo stesso contributo sia a $I_(z, G)$ sia a $I_(y, G)$.

*Bracci di trasporto del singolo cantonale:* rispetto al centro $G$ del piatto, il baricentro $B$ di ciascun cantonale dista:
$ |Delta y_c| = h / 2 - e = 60 - 5 = 55 "mm" , quad |Delta z_c| = b / 2 + e = 5 + 5 = 10 "mm" $

*Momenti d'inerzia baricentrici:* sommando il piatto centrale e i quattro cantonali trasportati con Huygens-Steiner:
$ I_(z, G) = frac(b h^3, 12) + 4 (I_(z, B) + A_c Delta y_c^2) = frac(10 dot 120^3, 12) + 4 (5.43 dot 10^6 + 379 dot 55^2) = 1.44 dot 10^6 + 26.306 dot 10^6 = 27.746 dot 10^6 "mm"^4 $
$ I_(y, G) = frac(h b^3, 12) + 4 (I_(y, B) + A_c Delta z_c^2) = frac(120 dot 10^3, 12) + 4 (5.43 dot 10^6 + 379 dot 10^2) = 0.01 dot 10^6 + 21.872 dot 10^6 = 21.882 dot 10^6 "mm"^4 $

== Esercizio 5 — Piatti saldati su profilato scatolato

#figrid(
  [
    *Testo e dati:* due piatti rettangolari orizzontali ($B = 240 "mm"$, $h = 20 "mm"$) sono saldati simmetricamente sopra e sotto un profilato scatolato rettangolare di ingombro esterno $b = 120 "mm"$, $H = 200 "mm"$ e spessore uniforme $s = 10 "mm"$.

    *Quesito:* determinare i momenti d'inerzia baricentrici principali $I_(z, G)$ e $I_(y, G)$ della sezione composta.
  ],
  [
    #fig-safe(image("../../figs/esercitazione-c3-p1-07.jpg")) /* figura esercitazione-c3-p1-07, pagina 3: Dimensioni target: 8.2 x 4.4 cm (unit: 1cm). Layout: affiancata in figrid (1fr, 1.15fr). S */
  ],
  columns: (1fr, 1.15fr),
)

=== Soluzione

Per doppia simmetria il baricentro $G$ è al centro geometrico dello scatolato e gli assi $(z_G, y_G)$ sono principali d'inerzia ($I_(z_G y_G) = 0$).

*Caratteristiche degli elementi:*
- ciascun piatto ha area $A_p = B h = 240 dot 20 = 4800 "mm"^2$ e baricentro distante $|Delta y_p| = (H + h) / 2 = 110 "mm"$ dall'asse $z_G$ ($Delta z_p = 0$);
- lo scatolato equivale alla differenza tra il rettangolo esterno ($120 times 200 "mm"$) e la cavità interna ($(b - 2 s) times (H - 2 s) = 100 times 180 "mm"$), entrambi centrati in $G$.

*Momenti d'inerzia baricentrici:*
$ I_(z, G) = 2 (frac(B h^3, 12) + A_p Delta y_p^2) + frac(b H^3 - (b - 2 s)(H - 2 s)^3, 12) $
$ I_(z, G) = 2 (0.16 dot 10^6 + 58.08 dot 10^6) + (80.00 - 48.60) dot 10^6 = 116.48 dot 10^6 + 31.40 dot 10^6 = 147.88 dot 10^6 "mm"^4 $
$ I_(y, G) = 2 dot frac(h B^3, 12) + frac(H b^3 - (H - 2 s)(b - 2 s)^3, 12) = 46.08 dot 10^6 + (28.80 - 15.00) dot 10^6 = 59.88 dot 10^6 "mm"^4 $

== Esercizio 6 — Trave a doppio T rinforzata con piatto inferiore

#figrid(
  [
    *Testo e dati:* una trave a doppio T ($b = 60 "mm"$, altezza $h = 100 "mm"$, spessore anima $a = 10 "mm"$, spessore ali $p = 5 "mm"$) è saldata simmetricamente sopra un piatto rettangolare inferiore di larghezza $B = 90 "mm"$ e altezza $H = 10 "mm"$.

    *Quesiti:*
    + calcolare la distanza verticale $overline(G G_1)$ del baricentro complessivo $G$ dal baricentro $G_1$ del doppio T;
    + determinare i momenti d'inerzia baricentrici principali $I_(z, G)$ e $I_(y, G)$.
  ],
  [
    #fig-safe(image("../../figs/esercitazione-c3-p1-08.jpg")) /* figura esercitazione-c3-p1-08, pagina 4: Dimensioni target: 8.2 x 4.4 cm (unit: 1cm). Layout: affiancata in figrid (1fr, 1.15fr). S */
  ],
  columns: (1fr, 1.15fr),
)

=== Soluzione

La sezione ha un asse di simmetria verticale ($I_(z_G y_G) = 0$). Calcoliamo le aree dei due componenti e la distanza verticale tra i rispettivi baricentri $G_1$ (centro del doppio T) e $G_2$ (centro del piatto):
$ A_1 = 2 b p + (h - 2 p) a = 2 dot 60 dot 5 + 90 dot 10 = 1500 "mm"^2 , quad A_2 = B H = 90 dot 10 = 900 "mm"^2 , quad overline(G_1 G_2) = frac(h + H, 2) = 55 "mm" $

*Posizione del baricentro $G$:* ponendo l'origine verticale in $G_1$ (con coordinata rivolta verso il basso), lo scostamento di $G$ rispetto a $G_1$ vale:
$ overline(G G_1) = frac(A_2 dot overline(G_1 G_2), A_1 + A_2) = frac(900 dot 55, 1500 + 900) = 20.625 "mm" $
I bracci verticali rispetto all'asse baricentrico $z_G$ risultano quindi $Delta y_1 = +20.625 "mm"$ (doppio T) e $Delta y_2 = -(55 - 20.625) = -34.375 "mm"$ (piatto).

*Momenti d'inerzia baricentrici:* il doppio T si valuta per sottrazione dei due incavi laterali di larghezza complessiva $(b - a) = 50 "mm"$ e altezza $(h - 2 p) = 90 "mm"$:
$ I_(z, G_1) = frac(b h^3 - (b - a)(h - 2 p)^3, 12) = frac(60 dot 100^3 - 50 dot 90^3, 12) = 1 thin 962 thin 500 "mm"^4 , quad I_(z, G_2) = frac(B H^3, 12) = 7 thin 500 "mm"^4 $
Applicando Huygens-Steiner rispetto a $z_G$ e sommando direttamente le inerzie rispetto all'asse di simmetria $y_G$ ($Delta z_1 = Delta z_2 = 0$):
$ I_(z, G) = (I_(z, G_1) + A_1 Delta y_1^2) + (I_(z, G_2) + A_2 Delta y_2^2) = 2 thin 600 thin 585.9 + 1 thin 070 thin 976.6 = 3 thin 671 thin 563 "mm"^4 $
$ I_(y, G) = frac(2 p b^3 + (h - 2 p) a^3, 12) + frac(H B^3, 12) = 187 thin 500 + 607 thin 500 = 795 thin 000 "mm"^4 $
