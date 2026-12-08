#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Proprietà dei diagrammi di sollecitazione

Dai legami differenziali tra carico distribuito, taglio e momento flettente discendono alcune proprietà generali utili per tracciare e verificare i diagrammi delle caratteristiche di sollecitazione:

- in assenza di carichi distribuiti, lo sforzo normale $N$ e il taglio $T$ hanno derivata nulla e risultano costanti a tratti;
- nei tratti con carico distribuito, quest'ultimo coincide con la derivata prima del taglio e con la derivata seconda del momento flettente $M_f$, determinandone la concavità;
- poiché il taglio è la derivata prima di $M_f$, a un taglio costante corrisponde un momento lineare e a un momento costante un taglio nullo (la presenza di taglio implica sempre momento flettente, ma non viceversa);
- i carichi concentrati e le reazioni vincolari producono discontinuità nel diagramma di taglio (e dunque nella derivata prima di $M_f$), mentre le coppie concentrate o vincolari producono discontinuità nel diagramma di momento flettente;
- nei punti in cui il diagramma di taglio attraversa lo zero, il momento flettente assume un valore massimo o minimo;
- nelle cerniere interne il momento flettente è nullo, salvo la presenza di una coppia esterna concentrata applicata sulla cerniera, che vi introduce una discontinuità.

== Sistemi tridimensionali

Nei sistemi tridimensionali sulla generica sezione agiscono tutte e sei le caratteristiche di sollecitazione ($N$, $T_y$, $T_z$, $M_t$, $M_(f y)$ e $M_(f z)$) e le reazioni vincolari si ricavano imponendo le sei equazioni cardinali della statica:

$
  sum F_x &= 0 quad & sum M_x &= 0 \
  sum F_y &= 0 quad & sum M_y &= 0 \
  sum F_z &= 0 quad & sum M_z &= 0
$

Lo studio si conduce separatamente nei due piani coordinati $x y$ e $x z$. Nel caso di un albero di cambio automobilistico supportato da cuscinetti e sollecitato dalle componenti di forza trasmesse dagli ingranaggi, la scomposizione nei piani $x y$ e $x z$ consente di determinare le reazioni vincolari ai cuscinetti e i diagrammi di $N$, $T_y$, $T_z$, $M_(f z)$ e $M_(f y)$.
