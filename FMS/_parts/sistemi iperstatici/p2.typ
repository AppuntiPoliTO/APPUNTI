#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Scelta alternativa dello schema isostatico

Nel metodo delle forze la scelta dei gradi di vincolo da sopprimere non è univoca: qualunque riduzione che renda la struttura isostatica e non labile conduce alle medesime reazioni vincolari e alle stesse caratteristiche di sollecitazione, purché si impongano le corrispondenti condizioni di congruenza cinematica. Una scelta accorta dello schema isostatico equivalente può semplificare sensibilmente il calcolo degli integrali della linea elastica e del sistema risolvente.

=== Esempio: trave doppiamente incastrata tramite trave appoggiata

Riprendiamo la trave doppiamente incastrata di lunghezza $l$, rigidezza flessionale costante $E I_z$ e carico uniformemente distribuito $q$ diretto verso il basso, già risolta nella prima alternativa. Il sistema possiede $6$ GdV e $3$ GdL, quindi $n = 3$ gradi di iperstaticità.

#figrid(
  [
    In assenza di carichi lungo l'asse della trave, liberiamo la traslazione orizzontale in $B$ e le due rotazioni agli estremi $A$ e $B$. Gli incastri si trasformano così in una cerniera in $A$ e un carrello in $B$, mentre le incognite iperstatiche flessionali sono i momenti di incastro $M_A$ e $M_B$, assunti entrambi antiorari. Il sistema si scompone nella sovrapposizione di tre travi semplicemente appoggiate, caricate rispettivamente da $q$, $M_A$ e $M_B$.
  ],
  [
    #include "../../figs/sistemi-iperstatici/materiale-c8-p2-01.typ" /* figura materiale-c8-p2-01, pagina 1: Mostrare i tre schemi sovrapposti della trave semplicemente appoggiata di luce $l$ (cernie */
  ],
)

Assumiamo l'asse $x$ da $A$ verso $B$ e la freccia $v (x)$ positiva verso l'alto, con equazione della linea elastica $(dif^2 v) / (dif x^2) = M_(f z) (x) \/ (E I_z)$. In tutti e tre i sistemi isostatici gli appoggi impongono le condizioni al contorno $v (0) = 0$ e $v (l) = 0$.

*Sistema I (carico distribuito $q$).* Per equilibrio si ha $V_A^"I" = V_B^"I" = q l \/ 2$ verso l'alto e momento flettente $M_(f z)^"I" (x) = q (l x \/ 2 - x^2 \/ 2)$. Integrando due volte la linea elastica si ottengono rotazione e freccia:

$
  (dif v^"I") / (dif x) (x) &= (q (l x^2 \/ 4 - x^3 \/ 6)) / (E I_z) + c_1 \
  v^"I" (x) &= (q (l x^3 \/ 12 - x^4 \/ 24)) / (E I_z) + c_1 x + c_2
$

Le condizioni $v^"I" (0) = 0$ e $v^"I" (l) = 0$ forniscono $c_2 = 0$ e $c_1 = - q l^3 \/ (24 E I_z)$, da cui le rotazioni agli estremi:

$ (dif v^"I") / (dif x) (0) = - (q l^3) / (24 E I_z), quad (dif v^"I") / (dif x) (l) = (q l^3) / (24 E I_z) $

*Sistema II (momento incognito $M_B$).* L'equilibrio alla traslazione verticale e alla rotazione rispetto ad $A$ fornisce $V_B^"II" = - M_B \/ l$ e $V_A^"II" = M_B \/ l$, per cui $M_(f z)^"II" (x) = M_B x \/ l$. Integrando due volte la linea elastica si ottiene:

$
  (dif v^"II") / (dif x) (x) &= (M_B x^2) / (2 E I_z l) + c_3 \
  v^"II" (x) &= (M_B x^3) / (6 E I_z l) + c_3 x + c_4
$

Imponendo $v^"II" (0) = 0$ e $v^"II" (l) = 0$ si ricavano $c_4 = 0$ e $c_3 = - M_B l \/ (6 E I_z)$, che danno le rotazioni agli estremi:

$ (dif v^"II") / (dif x) (0) = - (M_B l) / (6 E I_z), quad (dif v^"II") / (dif x) (l) = (M_B l) / (3 E I_z) $

*Sistema III (momento incognito $M_A$).* L'equilibrio fornisce $V_B^"III" = - M_A \/ l$ e $V_A^"III" = M_A \/ l$, da cui il momento flettente $M_(f z)^"III" (x) = - M_A (l - x) \/ l$. Integrando due volte la linea elastica si trova:

$
  (dif v^"III") / (dif x) (x) &= - (M_A (l x - x^2 \/ 2)) / (E I_z l) + c_5 \
  v^"III" (x) &= - (M_A (l x^2 \/ 2 - x^3 \/ 6)) / (E I_z l) + c_5 x + c_6
$

Le condizioni al contorno in $x = 0$ e $x = l$ forniscono $c_6 = 0$ e $c_5 = M_A l \/ (3 E I_z)$, quindi le rotazioni agli estremi valgono:

$ (dif v^"III") / (dif x) (0) = (M_A l) / (3 E I_z), quad (dif v^"III") / (dif x) (l) = - (M_A l) / (6 E I_z) $

*Congruenza e soluzione.* Per ripristinare i due incastri imponiamo che la rotazione complessiva sia nulla in $x = 0$ e in $x = l$:

$
  - (q l^3) / (24 E I_z) - (M_B l) / (6 E I_z) + (M_A l) / (3 E I_z) &= 0 \
  (q l^3) / (24 E I_z) + (M_B l) / (3 E I_z) - (M_A l) / (6 E I_z) &= 0
$

Scrivendo il sistema in forma matriciale (cambiando segno alla seconda equazione) si ottiene:

$ mat(l / (3 E I_z), - l / (6 E I_z); l / (6 E I_z), - l / (3 E I_z)) vec(M_A, M_B) = vec((q l^3) / (24 E I_z), (q l^3) / (24 E I_z)) $

La soluzione del sistema fornisce direttamente i due momenti di incastro:

$ M_A = (q l^2) / 12, quad M_B = - (q l^2) / 12 $

Sostituendo i valori trovati nello schema isostatico si ricavano per equilibrio le stesse reazioni verticali $V_A = V_B = q l \/ 2$ e i medesimi diagrammi del taglio e del momento flettente già determinati con la prima alternativa.

#nota[La seconda alternativa evita di dover calcolare le frecce agli estremi nelle equazioni di congruenza: le condizioni riguardano solo le rotazioni e forniscono direttamente entrambi i momenti di incastro.]

== Simmetria assiale

Un sistema strutturale possiede *simmetria assiale* se, dividendolo in due metà lungo un asse di simmetria, una metà si sovrappone esattamente all'altra mediante una rotazione di $180 degree$ attorno a tale asse. Nell'ipotesi di #ipotesi[simmetria assiale di geometria, vincoli e carichi], anche la risposta strutturale risulta simmetrica; in corrispondenza della sezione di giunzione sull'asse di simmetria valgono le seguenti proprietà:
- il momento flettente $M_(f z)$ e lo sforzo normale $N$ sono uguali e concordi in segno nelle due metà;
- il taglio $T_y$ ha andamento antisimmetrico e pertanto si annulla nella sezione di simmetria ($T_y = 0$);
- le rotazioni $psi$ e gli spostamenti ortogonali all'asse di simmetria (nel caso della trave orizzontale, lo spostamento assiale $u$) sono uguali e opposti nelle due metà, quindi si annullano sull'asse di simmetria ($u = 0$, $psi = 0$);
- gli spostamenti paralleli all'asse di simmetria (la freccia verticale $v$) sono uguali e concordi nelle due metà.

#figrid(
  [
    Sfruttando tali condizioni, lo studio di un sistema assialmente simmetrico si riduce a una sola metà della struttura, applicando in corrispondenza dell'asse di simmetria un *vincolo di simmetria* (doppio pendolo) che impedisce la traslazione ortogonale $u$ e la rotazione $psi$, lasciando libera la traslazione parallela all'asse ($T_y = 0$). Nella trave doppiamente incastrata di lunghezza $l$, la metà di luce $l \/ 2$ passa così da $3$ a $2$ gradi di iperstaticità; in assenza di carichi assiali resta una sola incognita iperstatica, il momento flettente $M_(l \/ 2)$ in mezzeria, e occorre risolvere soltanto due sistemi isostatici (uno con il carico $q$ e uno con $M_(l \/ 2)$).
  ],
  [
    #include "../../figs/sistemi-iperstatici/materiale-c8-p2-02.typ" /* figura materiale-c8-p2-02, pagina 15: Mostrare in alto la trave doppiamente incastrata di luce $l$ con carico distribuito $q$ e  */
  ],
)

Applicando i casi notevoli della mensola di lunghezza $l \/ 2$ incastrata in $A$, la condizione di rotazione nulla nel doppio pendolo di simmetria ($x = l \/ 2$) fornisce direttamente l'incognita iperstatica in mezzeria:

$ - (q (l \/ 2)^3) / (6 E I_z) + (M_(l \/ 2) (l \/ 2)) / (E I_z) = 0 quad ==> quad M_(l \/ 2) = (q l^2) / 24 $

Dall'equilibrio alla rotazione della mezza trave si ricava immediatamente anche il momento flettente all'incastro $M_(f z)(0) = M_(l \/ 2) - q (l \/ 2)^2 \/ 2 = - q l^2 \/ 12$ (corrispondente alla reazione antioraria $M_A = + q l^2 \/ 12$), ritrovando in due soli passaggi l'intera soluzione già ottenuta con il metodo delle forze.
