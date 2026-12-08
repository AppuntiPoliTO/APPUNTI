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

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Lo studio si conduce riducendo tutte le azioni sull'asse $x$ dell'albero e scomponendo l'equilibrio nei due piani coordinati $x y$ e $x z$. Nel caso tipico di un *albero di cambio automobilistico* supportato da cuscinetti e dotato di ruote dentate elicoidali di raggio primitivo $r$, ogni ingranaggio trasmette sul dente tre componenti di forza:
    - la forza tangenziale $F_t$, che genera il momento torcente $M_t = F_t r$ e flette l'albero in un piano;
    - la forza radiale $F_r$, che flette l'albero nel piano ortogonale;
    - la forza assiale $F_x$, che oltre a sollecitare l'albero a sforzo normale $N$ introduce una *coppia flettente concentrata di trasporto* $M_"tr" = F_x r$ quando viene trasportata dal raggio primitivo $r$ all'asse dell'albero.
  ],
  [
    #fig-safe(include "../../figs/materiale-c4-p3-01.typ")
  ],
)

La coppia concentrata di trasporto $M_"tr" = F_x r$ genera un *salto* nel diagramma del momento flettente ($M_(f z)$ oppure $M_(f y)$) in corrispondenza della sezione della ruota dentata, di entità pari a $F_x r$ e di segno determinato dal verso della coppia. Tracciati i diagrammi nei due piani $x y$ ($T_y$, $M_(f z)$) e $x z$ ($T_z$, $M_(f y)$), nelle sezioni circolari — dove ogni asse baricentrico è principale d'inerzia — i due momenti flettenti si compongono nel momento flettente risultante:

$ M_f (x) = sqrt(M_(f z) (x)^2 + M_(f y) (x)^2) $
