#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#block(breakable: false)[
  == Topologia di un circuito

  Le equazioni costitutive descrivono ogni bipolo isolato, ma per analizzare un circuito occorrono anche le relazioni imposte dalle connessioni tra i componenti, indipendenti dalla loro natura fisica. Nel modello a parametri concentrati le lunghezze dei collegamenti non compaiono nelle equazioni: ciò che conta non è la geometria del disegno, ma la *topologia*, descritta da quattro entità:
  - *nodo*: punto di connessione tra più terminali di componenti;
  - *lato*: insieme di componenti collegati in sequenza senza nodi intermedi;
  - *maglia*: qualsiasi insieme di lati che forma un percorso chiuso;
  - *maglia elementare* (o *anello*): maglia che non contiene altre maglie al suo interno.
]

#domanda-esame(numero: 5)[Leggi di Kirchhoff: a cosa si applicano, perché non dipendono dal tipo di componente e quante sono le equazioni indipendenti.]
== Leggi di Kirchhoff

Le *leggi di Kirchhoff* valgono per qualunque topologia e qualunque componente e nel metodo circuitale sono assunte come assiomi. Non dipendono dal tipo di bipolo perché esprimono solo i vincoli topologici delle connessioni, mentre il legame fisico tra tensione e corrente sul singolo elemento rimane affidato alla sua equazione costitutiva.

=== Legge di Kirchhoff delle correnti (LKC)

La *legge di Kirchhoff delle correnti (LKC)* si applica ai nodi e stabilisce che, a ogni istante, la somma algebrica delle correnti afferenti a un nodo è nulla, attribuendo segni opposti a correnti entranti e uscenti. Per un nodo con correnti entranti $i_1 (t)$, $i_2 (t)$ e uscenti $i_3 (t)$, $i_4 (t)$ (entranti positive):

$ i_1 (t) + i_2 (t) - i_3 (t) - i_4 (t) = 0 $

Essendo l'equazione lineare e omogenea, invertire la convenzione sui segni la lascia invariata.

=== Legge di Kirchhoff delle tensioni (LKT)

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    La *legge di Kirchhoff delle tensioni (LKT)* si applica alle maglie chiuse e stabilisce che, a ogni istante, la somma algebrica delle tensioni lungo la maglia è nulla. Fissato un verso di percorrenza (in figura, antiorario), si attribuisce segno positivo alle tensioni concordi e segno negativo a quelle discordi.
  ],
  [
    #fig-safe(include "../../figs/slide-c1-p3-01.typ") /* figura slide-c1-p3-01, pagina 9: Maglia chiusa con cinque bipoli rettangolari, frecce curve di tensione etichettate $v_1$,  */
  ],
)

Per la maglia illustrata, con $v_1$, $v_2$ concordi al verso antiorario e $v_3$, $v_4$, $v_5$ discordi, si ottiene (indipendentemente dal verso di percorrenza scelto):

$ v_1 (t) + v_2 (t) - v_3 (t) - v_4 (t) - v_5 (t) = 0 $

=== Numero di equazioni indipendenti

In un #ipotesi[circuito connesso] con $n$ nodi e $l$ lati, le LKC scritte a tutti gli $n$ nodi hanno somma identicamente nulla (ogni corrente di lato entra in un nodo ed esce da un altro), quindi le LKC linearmente indipendenti sono $n - 1$. Le LKT indipendenti sono $l - (n - 1) = l - n + 1$ (nei circuiti planari corrispondono alle maglie elementari). In totale le leggi di Kirchhoff forniscono $(n - 1) + (l - n + 1) = l$ equazioni topologiche che, unite alle $l$ equazioni costitutive, formano un sistema di $2 l$ equazioni nelle $2 l$ incognite (tensioni e correnti di lato).

#nota[Le leggi di Kirchhoff valgono a ogni istante $t$ per circuiti lineari o non lineari, tempo-invarianti o tempo-varianti, in regime stazionario, sinusoidale o transitorio.]

== Ipotesi fondamentale del metodo circuitale

Le leggi di Kirchhoff impongono un bilancio istantaneo, ma i segnali elettromagnetici si propagano a velocità finita, prossima a quella della luce nel vuoto $c approx 3 dot 10^8 #u("m/s")$. Su una struttura di dimensione caratteristica $L$, il ritardo di propagazione è $Delta tau = L \/ c$: se $Delta tau$ è confrontabile con il periodo $T = 1 \/ f$ del segnale, le variazioni non raggiungono simultaneamente tutti i lati e le leggi di Kirchhoff decadono. L'ipotesi fondamentale del metodo circuitale è quindi la propagazione istantanea, ovvero che la #ipotesi[dimensione fisica del circuito sia trascurabile rispetto alla lunghezza d'onda] $lambda = c T = c \/ f$:

$ L << lambda = c T = c / f $

A frequenza industriale ($f = 50 #u("Hz")$) risulta $lambda = 6000 #u("km")$ e la condizione è quasi sempre soddisfatta negli impianti di potenza, mentre può venir meno ad alta frequenza o su linee di trasmissione molto estese. Ad esempio, su una linea lunga $L = 1 #u("m")$, il ritardo $Delta tau approx 3.3 #u("ns")$ è del tutto trascurabile a $50 #u("Hz")$ ($T = 20 #u("ms")$), ma rappresenta circa $1 \/ 3$ del periodo a $100 #u("MHz")$ ($T = 10 #u("ns")$).
