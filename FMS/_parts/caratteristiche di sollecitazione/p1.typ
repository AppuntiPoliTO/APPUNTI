#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Caratteristiche di sollecitazione

#domanda-esame(numero: 3)[Descrivere le ipotesi del modello di trave di Eulero-Bernoulli e definire le caratteristiche di sollecitazione.]
== Modello di trave e caratteristiche di sollecitazione

Si definisce *trave* un corpo snello in cui le dimensioni trasversali sono molto più piccole di quella longitudinale. L'*asse geometrico* è la linea luogo dei baricentri delle *sezioni rette*, ossia perpendicolari all'asse stesso; nella maggior parte delle applicazioni l'asse è piano o rettilineo e la sezione è costante.

_Integrazione (non presente nelle slide):_ nel modello di trave di Eulero-Bernoulli si assume l'ipotesi cinematica di #ipotesi[conservazione delle sezioni piane e ortogonali all'asse deformato], ossia le sezioni rette rimangono piane, indeformate nel proprio piano e perpendicolari alla linea elastica deformata (trascurando la deformabilità a taglio), in regime di #ipotesi[piccoli spostamenti e materiale elastico lineare isotropo].

Consideriamo una generica trave in equilibrio sotto i carichi esterni e le reazioni vincolari note e separiamola idealmente in due tronchi in corrispondenza di una sezione retta $S$. Perché ciascun tronco resti in equilibrio, l'altro tronco deve trasmettergli attraverso $S$ un sistema di azioni interne dette *caratteristiche di sollecitazione*, che per il principio di azione e reazione sono uguali e contrarie sui due tronchi adiacenti.

#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    Nello spazio, fissata una terna locale $(x, y, z)$ con l'asse $x$ tangente all'asse longitudinale della trave e gli assi $y$ e $z$ nel piano della sezione retta, le caratteristiche di sollecitazione sono sei: tre componenti di forza e tre componenti di momento.
  ],
  [
    #include "../../figs/caratteristiche-di-sollecitazione/materiale-c4-p1-01.typ" /* figura materiale-c4-p1-01, pagina 7: Tronco di trave 3D con sezione retta e terna locale $x$, $y$, $z$ (asse $x$ longitudinale) */
  ],
)

In dettaglio, le sei caratteristiche e il loro effetto meccanico sono:

- lo *sforzo normale* $N_x$ (o $N$), lungo $x$, che produce allungamento se di trazione (uscente dal tronco) e accorciamento se di compressione (entrante);
- gli *sforzi di taglio* $T_y$ e $T_z$, nel piano della sezione, che tendono a tagliare la trave secondo le direzioni $y$ e $z$;
- il *momento torcente* $M_t$ (o $M_x$), attorno a $x$, che fa ruotare una sezione rispetto a quella adiacente disponendo le fibre longitudinali secondo eliche;
- i *momenti flettenti* $M_y$ e $M_z$, attorno agli assi della sezione, che incurvano la trave allungando alcune fibre longitudinali e accorciandone altre.

In una generica sezione $S$, le forze interne ($N$, $T_y$, $T_z$) sono le somme delle componenti secondo $x$, $y$ e $z$ di tutte le forze che precedono $S$, mentre i momenti ($M_t$, $M_y$, $M_z$) sono le somme dei rispettivi momenti di tutte le azioni a monte di $S$; per l'equilibrio globale si ottengono gli stessi valori considerando il tronco a valle.

== Convenzione dei segni nel piano

Quando l'asse della trave e tutte le azioni esterne giacciono nel piano $x$-$y$, le caratteristiche di sollecitazione si riducono a tre: sforzo normale $N$, sforzo di taglio $T$ (o $T_y$) e momento flettente $M_f$ (o $M_z$), a cui si affianca eventualmente il momento torcente $M_t$.

#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    Per assegnare univocamente i segni, si definisce *faccia positiva* ($+$) la sezione la cui normale uscente è concorde con il versore dell'asse $x$ (sezione destra del tronco) e *faccia negativa* ($-$) la sezione con normale discorde (sezione sinistra).
  ],
  [
    #include "../../figs/caratteristiche-di-sollecitazione/materiale-c4-p1-02.typ" /* figura materiale-c4-p1-02, pagina 15: Concio rettangolare di trave nel piano con asse longitudinale tratteggiato, coordinata $x$ */
  ],
)

Con riferimento al concio elementare in figura, si adottano le seguenti convenzioni:

- lo sforzo normale $N$ è positivo se di trazione (uscente da entrambe le facce);
- lo sforzo di taglio $T$ è positivo se diretto verso il basso sulla faccia positiva e verso l'alto sulla faccia negativa;
- il momento flettente $M_f$ è positivo se tende le fibre inferiori e comprime quelle superiori (antiorario sulla faccia positiva, orario sulla faccia negativa).

Per convenzione grafica, i diagrammi del momento flettente si tracciano dalla parte delle fibre tese (sotto l'asse per $M_f > 0$, sopra per $M_f < 0$).

#nota-attenzione(titolo: "Attenzione — Convenzione dei segni")[
  Per il principio di azione e reazione, isolando il tronco a destra della sezione $S$ (faccia negativa) i versi positivi sono opposti rispetto alla faccia positiva: $N$ verso sinistra, $T$ verso l'alto e $M_f$ orario. Mantenere i versi della faccia positiva inverte il segno del taglio o del momento.
]

== Esempi sulla trave a mensola

Applichiamo le definizioni precedenti a una mensola rettilinea di lunghezza $l$, incastrata in $A$ ($x = 0$) e libera in $x = l$, isolando il tronco a sinistra della sezione generica $S^+$ posta a distanza $x$ dall'incastro.

=== Esempio: Mensola con carico concentrato di estremità

Per una forza verticale $P$ verso il basso in $x = l$, l'equilibrio globale ($sum F_x = 0$, $sum F_y = 0$, $sum M_z = 0$ rispetto ad $A$) fornisce le reazioni $H_A = 0$, $V_A = P$ (verso l'alto) e $M_A = P l$ (antiorario). Dall'equilibrio del tratto di lunghezza $x$ chiuso su $S^+$ si ottiene:

$ N (x) = -H_A = 0, quad T (x) = V_A = P, quad M_f (x) = -M_A + V_A x = -P (l - x) $

Il taglio è costante e positivo, mentre il momento flettente varia linearmente da $-P l$ in $A$ fino a $0$ in $x = l$ (fibre superiori tese). Isolando il tratto a destra di $S$ (faccia negativa) si giunge allo stesso risultato senza calcolare prima le reazioni in $A$.

=== Esempio: Mensola con carico uniformemente distribuito

Per un carico distribuito uniforme $q$ verso il basso su tutta la luce $l$, l'equilibrio globale dà $H_A = 0$, $V_A = integral_0^l q dif x = q l$ e $M_A = integral_0^l q x dif x = q l^2 \/ 2$. Sul tratto di lunghezza $x$ chiuso su $S^+$, la risultante $q x$ ha braccio $x \/ 2$ rispetto a $S^+$:

$
  N (x) &= -H_A = 0 \
  T (x) &= V_A - q x = q (l - x) \
  M_f (x) &= -M_A + V_A x - q x^2 / 2 = -q (l - x)^2 / 2
$

Il taglio varia linearmente da $q l$ in $A$ a $0$ in $x = l$, mentre il momento flettente ha andamento parabolico negativo, da $-q l^2 \/ 2$ all'incastro fino a $0$ con tangente orizzontale all'estremità libera.

#fig-safe(include "../../figs/caratteristiche-di-sollecitazione/materiale-c4-p1-04.typ", max-h: 6.2cm, caption: [Diagrammi di taglio $T$ e momento flettente $M_f$ (lato fibre tese) per la mensola con carico concentrato $P$ (a) e carico uniformemente distribuito $q$ (b).])

#domanda-esame(numero: 4)[Ricavare le equazioni indefinite di equilibrio al taglio e al momento flettente per l'elemento trave (con opportuno disegno).]
== Equazioni indefinite di equilibrio

Per ricavare i legami differenziali tra le caratteristiche di sollecitazione e il carico esterno, studiamo l'equilibrio di un elemento di trave di lunghezza infinitesima $dif x$.

#figrid(
  columns: (1.1fr, 0.9fr),
  gutter: 1.2em,
  [
    Consideriamo un concio infinitesimo di lunghezza $dif x$ soggetto a un carico trasversale distribuito $q (x)$, assunto positivo se diretto verso l'alto (concorde con l'asse $y$). Procedendo nel verso positivo di $x$, taglio e momento flettente subiscono gli incrementi infinitesimi $dif T$ e $dif M_f$ tra la faccia negativa e la faccia positiva.
  ],
  [
    #include "../../figs/caratteristiche-di-sollecitazione/materiale-c4-p1-03.typ" /* figura materiale-c4-p1-03, pagina 27: Concio infinitesimo di trave di lunghezza $dif x$ con faccia sinistra «-» ($N$, $T$ verso  */
  ],
)

Scrivendo l'equilibrio alla traslazione verticale del concio (verso discendente positivo) e dividendo per $dif x$, si ottiene la prima *equazione indefinita di equilibrio*:

$ (T + dif T) - T - q dif x = 0 ==> (dif T) / (dif x) = q $

Imponendo quindi l'equilibrio alla rotazione rispetto al baricentro della faccia positiva $S^+$ (senso antiorario positivo):

$ (M_f + dif M_f) - M_f - T dif x - q (dif x)^2 / 2 = 0 $

Trascurando il termine $q (dif x)^2 \/ 2$, infinitesimo di ordine superiore, e dividendo per $dif x$ si ricava la seconda *equazione indefinita di equilibrio*:

$ (dif M_f) / (dif x) = T $

Derivando rispetto a $x$ questa relazione e sostituendovi l'equazione al taglio, si ottiene infine il legame differenziale del secondo ordine tra carico distribuito e momento flettente:

$ (dif^2 M_f) / (dif x^2) = (dif T) / (dif x) = q $

#nota[
  Il taglio $T$ rappresenta la pendenza del diagramma del momento flettente: dove $T = 0$ il momento presenta un punto stazionario (massimo o minimo locale). Se il carico distribuito $q$ è assunto positivo verso il basso (come negli esempi della mensola), le equazioni diventano $dif T \/ dif x = -q$ e $dif^2 M_f \/ dif x^2 = -q$.
]
