#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Sistemi trifase

I sistemi polifase sono reti in _regime sinusoidale_ alimentate da più sorgenti alla stessa frequenza e si analizzano pertanto mediante il metodo simbolico dei fasori. Tra tutti i sistemi polifase, il sistema trifase simmetrico è quello universalmente adottato nella produzione, nella trasmissione e nella distribuzione dell'energia elettrica per i vantaggi energetici ed economici rispetto al sistema monofase.

== Sistemi polifase e terna simmetrica

Un *sistema polifase* di generatori è costituito da $N$ generatori ideali di tensione sinusoidali isofrequenziali collegati tra loro, le cui tensioni sono sfasate di un angolo pari a:

$ theta = (2 pi) / N $

In generale, la somma vettoriale dei fasori delle tensioni di un sistema polifase è diversa da zero. Sulla base della somma e dei moduli dei fasori si introducono due definizioni fondamentali:

- un sistema polifase si dice *puro* (o a risultante nulla) quando la somma dei fasori delle $N$ tensioni è nulla, ossia $sum_(k = 1)^N overline(E)_k = 0$;
- un sistema polifase puro in cui tutte le sorgenti hanno lo stesso valore efficace ($|overline(E)_1| = |overline(E)_2| = dots.c = |overline(E)_N| = E$) si dice *simmetrico*.

Nel caso di maggiore interesse applicativo ($N = 3$) si ottiene un *sistema trifase simmetrico*, caratterizzato da tre tensioni sinusoidali di uguale valore efficace $E$ sfasate tra loro di $2 pi \/ 3 = 120 degree$, per le quali vale:

$ overline(E)_1 + overline(E)_2 + overline(E)_3 = 0 $

A seconda dell'ordine con cui i tre fasori si succedono nel piano complesso (o, equivalentemente, dell'ordine con cui le sinusoidi raggiungono il massimo nel tempo), si distinguono due possibili sequenze di fase. Assumendo $overline(E)_1$ lungo l'asse reale, si definiscono:

- *terna simmetrica diretta*:

  $ overline(E)_1 = E e^(j 0), quad overline(E)_2 = E e^(-j (2 pi) / 3), quad overline(E)_3 = E e^(j (2 pi) / 3) $

- *terna simmetrica inversa*:

  $ overline(E)_1 = E e^(j 0), quad overline(E)_2 = E e^(j (2 pi) / 3), quad overline(E)_3 = E e^(-j (2 pi) / 3) $

La proprietà di risultante nulla si riflette direttamente nel dominio del tempo: per una #ipotesi[terna simmetrica] (sia diretta sia inversa), la somma delle tre tensioni istantanee si annulla in ogni istante:

$ e_1 (t) + e_2 (t) + e_3 (t) = 0 $

_Nota: nella rete elettrica reale, l'energia è generata in forma trifase simmetrica, elevata in alta tensione (AT) per la trasmissione e ridotta in media (MT) e bassa tensione (BT) per la distribuzione._

#domanda-esame(numero: 21)[Terna simmetrica: tensioni di fase e concatenate e relazione $V = sqrt(3) E$.]
== Tensioni di fase e concatenate

Il componente elementare dei sistemi trifase è il *tripolo*, dotato di tre morsetti esterni numerati $1$, $2$ e $3$. Ciascun conduttore collegato a un morsetto è detto *fase* (o *circuito di fase*) ed è percorso dalla rispettiva *corrente di linea* $overline(I)_1$, $overline(I)_2$, $overline(I)_3$.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Un sistema trifase di generatori si realizza collegando tre generatori sinusoidali a un nodo comune $O$, detto *centro stella* (*connessione a stella*, indicata con Y). Le tensioni dei singoli generatori $overline(E)_1$, $overline(E)_2$ e $overline(E)_3$, riferite al centro stella, sono dette *tensioni di fase* (o *tensioni stellate*). Se il punto $O$ non è accessibile dall'esterno, le tensioni misurabili sono quelle tra coppie di morsetti $overline(V)_(1 2)$, $overline(V)_(2 3)$ e $overline(V)_(3 1)$, dette *tensioni concatenate* (o *tensioni di linea*).
  ],
  [
    #fig-safe(include "../../figs/slide-c5-p1-01.typ") /* figura slide-c5-p1-01, pagina 15: Mostrare lo schema completo dei tre generatori ideali di tensione collegati a stella con c */
  ],
)

Applicando la legge di Kirchhoff delle tensioni alle tre maglie formate da ciascuna coppia di generatori e dai corrispondenti morsetti di uscita, si esprimono le tensioni concatenate in funzione delle tensioni di fase:

$
  overline(V)_(1 2) &= overline(E)_1 - overline(E)_2 \
  overline(V)_(2 3) &= overline(E)_2 - overline(E)_3 \
  overline(V)_(3 1) &= overline(E)_3 - overline(E)_1
$

Sommando membro a membro le tre relazioni si osserva che $overline(V)_(1 2) + overline(V)_(2 3) + overline(V)_(3 1) = 0$ identicamente, indipendentemente dalla simmetria dei generatori.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nel piano complesso, i fasori delle tensioni concatenate congiungono gli estremi dei fasori delle tensioni di fase, formando un triangolo chiuso. Nell'ipotesi di #ipotesi[terna simmetrica diretta di tensioni di fase], i fasori $overline(E)_1$, $overline(E)_2$ e $overline(E)_3$ hanno uguale modulo $E$ e angoli di $120 degree$ tra loro, sicché il triangolo delle tensioni concatenate risulta equilatero.
  ],
  [
    #fig-safe(include "../../figs/slide-c5-p1-02.typ") /* figura slide-c5-p1-02, pagina 16: Mostrare il diagramma vettoriale della terna simmetrica diretta delle tensioni di fase $ov */
  ],
)

Per ricavare il modulo $V$ delle tensioni concatenate consideriamo il triangolo isoscele $O 1 2$ di lati $|overline(E)_1| = |overline(E)_2| = E$, angolo al vertice in $O$ pari a $120 degree$ e angoli alla base pari a $30 degree$. Tracciando l'altezza $O H$ rispetto alla base $1 2$, quest'ultima viene divisa in due segmenti uguali di lunghezza $V \/ 2$, da cui segue:

$ V / 2 = E cos 30 degree = E sqrt(3) / 2 ==> V = sqrt(3) E $

Le tre tensioni concatenate hanno dunque tutte lo stesso valore efficace $|overline(V)_(1 2)| = |overline(V)_(2 3)| = |overline(V)_(3 1)| = V = sqrt(3) E$ e costituiscono a loro volta una terna simmetrica diretta, in anticipo di $30 degree$ ($pi \/ 6$) rispetto alla corrispondente terna delle tensioni di fase:

$ overline(V)_(1 2) = sqrt(3) E e^(j pi / 6), quad overline(V)_(2 3) = sqrt(3) E e^(-j pi / 2), quad overline(V)_(3 1) = sqrt(3) E e^(j (5 pi) / 6) $

#nota-attenzione(titolo: "Attenzione — Validità della relazione tra V ed E")[
  La relazione $V = sqrt(3) E$ vale esclusivamente per una terna simmetrica di tensioni di fase. Se la terna dei generatori è dissimmetrica, le tensioni concatenate vanno calcolate fasorialmente mediante le differenze $overline(V)_(1 2) = overline(E)_1 - overline(E)_2$, $overline(V)_(2 3) = overline(E)_2 - overline(E)_3$ e $overline(V)_(3 1) = overline(E)_3 - overline(E)_1$, fermo restando che la loro somma è sempre nulla.
]
