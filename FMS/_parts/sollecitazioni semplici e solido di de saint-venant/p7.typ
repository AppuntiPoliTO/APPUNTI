#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Taglio nel solido di De Saint-Venant

Dalla relazione differenziale di equilibrio $T_y (x) = (dif M_(f z)) / (dif x)$, una sezione è in condizioni di *taglio puro* soltanto nei punti in cui il momento flettente è nullo o attraversa lo zero. Affinché non insorga un momento torcente aggiuntivo, inoltre, la retta d'azione dello sforzo di taglio deve passare per il *centro di taglio* della sezione, punto che non sempre coincide con il baricentro.

In analogia idrodinamica con la torsione, le tensioni tangenziali prodotte dal taglio si dispongono lungo linee di flusso interne alla sezione. Uno sforzo $T_y$ genera quindi sia tensioni $tau_(x y)$ parallele alla direzione del taglio, sia componenti $tau_(x z)$ ortogonali a essa. Le equazioni di equivalenza sulla sezione di area $A$ impongono:

$ integral_A tau_(x y) dif A = T_y quad "e" quad integral_A tau_(x z) dif A = T_z = 0 $

La distribuzione delle tensioni tangenziali non è uniforme e presenta un valore medio lungo la direzione del taglio pari a $tau_m = T_y \/ A$. Nelle sezioni compatte, tali tensioni risultano in genere molto inferiori alle tensioni normali dovute alla flessione: in una mensola di lunghezza $1 "m"$ e sezione quadrata di lato $0.1 "m"$ caricata all'estremità da $1000 "N"$, all'incastro si ha $sigma_"max" = 6 "MPa"$ contro $tau_m = 0.1 "MPa"$.

Poiché il comportamento a taglio non ammette una descrizione cinematica semplice come la trazione o la flessione, lo si studia separatamente nei due piani coordinati $x y$ e $x z$, risolvendo il caso generale mediante il principio di sovrapposizione degli effetti.

#domanda-esame(numero: 16)[Introdurre la trattazione di Jourawski e descrivere l'andamento delle tensioni tangenziali da taglio nella sezione (con opportuno disegno).]
== Trattazione di Jourawski

La trattazione approssimata di Jourawski determina la distribuzione media delle tensioni tangenziali da taglio lungo una corda della sezione a partire dall'equilibrio longitudinale di un concio infinitesimo di trave soggetto a flessione non uniforme.

=== Derivazione della formula di Jourawski

Consideriamo un concio di trave di lunghezza $dif x$ privo di carico trasversale distribuito, nell'ipotesi di #ipotesi[materiale lineare elastico e assi $y, z$ principali d'inerzia]. Per l'equilibrio alla traslazione verticale, il taglio $T_y$ è uguale sulle due facce del concio, mentre il momento flettente varia da $M_(f z)$ a $M_(f z) + dif M_(f z)$, con $dif M_(f z) = T_y dif x$.

Sezioniamo la sezione trasversale con una corda di larghezza $b$ parallela all'asse $z$, isolando la porzione di area $A^*$ delimitata dalla corda e dalla superficie esterna della trave. Definiamo il *flusso della tensione tangenziale* attraverso la corda come $t_(x y) = integral_b tau_(x y) dif z$. Per la proprietà di _reciprocità delle tensioni tangenziali_ ($tau_(x y) = tau_(y x)$), lo stesso flusso $t_(y x) = t_(x y)$ agisce sul piano longitudinale ortogonale alla corda.

#figrid(
  [
    Imponiamo l'equilibrio alla traslazione lungo l'asse $x$ della porzione superiore del concio, compresa tra le due aree $A^*$ distanti $dif x$. La forza tangenziale $t_(x y) dif x$ scambiata sul piano di taglio equilibra la differenza tra le risultanti delle tensioni normali $sigma_(x x)$ agenti sulle due facce trasversali.
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig17.typ"
  ],
)

Scrivendo l'equilibrio lungo $x$ e dividendo per $dif x$ si ricava il flusso tangenziale:

$ t_(x y) dif x + integral_(A^*) sigma_(x x) dif A - integral_(A^*) (sigma_(x x) + (dif sigma_(x x)) / (dif x) dif x) dif A = 0 ==> t_(x y) = integral_(A^*) (dif sigma_(x x)) / (dif x) dif A $

Sostituendo la formula di Navier $sigma_(x x) = - M_(f z) y \/ I_z$ e ricordando che $T_y = (dif M_(f z)) / (dif x)$, si ottiene $t_(x y) = - (T_y S_z^(A^*)) / I_z$, dove il segno meno indica che per $T_y > 0$ il flusso effettivo sulla faccia inferiore della porzione $A^*$ ha verso opposto a quello assunto in figura (cioè è diretto lungo $+x$, in accordo per reciprocità con un taglio $T_y > 0$ verso il basso sulla faccia positiva). In modulo vale quindi:

$ t_(x y) = (abs(T_y) S_z^(A^*)) / I_z $

dove $S_z^(A^*) = integral_(A^*) y dif A$ è il *momento statico* della porzione $A^*$ rispetto all'asse baricentrico $z$ dell'intera sezione. Nell'ipotesi di #ipotesi[tensione tangenziale uniforme lungo la corda $b$], si ha $t_(x y) = tau_(x y) b$ e si ottiene la *formula di Jourawski*:

$ tau_(x y) (y) = (T_y S_z (y)) / (I_z b (y)) $

Procedendo in modo analogo per uno sforzo di taglio $T_z$ parallelo all'asse $z$, con una corda di larghezza $b (z)$ parallela all'asse $y$, si ottiene:

$ tau_(x z) (z) = (T_z S_y (z)) / (I_y b (z)) $

=== Andamento delle tensioni tangenziali nella sezione

La formula di Jourawski mette in evidenza le caratteristiche principali del campo tensionale indotto dal taglio lungo l'altezza della sezione:

- sulla superficie esterna della trave la porzione $A^*$ si annulla, quindi $S_z = 0$ e le tensioni tangenziali da taglio sono nulle;
- il momento statico $S_z (y)$ raggiunge il massimo in corrispondenza dell'asse baricentrico $z$ ($y = 0$), dove la tensione $tau_(x y)$ è massima se la corda non si restringe altrove;
- in presenza di una variazione brusca della corda da $b$ a $b'$ (come nel passaggio dall'ala all'anima di una sezione a I o a T), $S_z (y)$ resta continuo e il flusso $tau_(x y) b = tau'_(x y) b' = T_y S_z (y) \/ I_z$ si mantiene costante, provocando un aumento improvviso della tensione dove la corda diminuisce.

#nota[Sulla superficie esterna del solido di De Saint-Venant le tensioni da taglio sono nulle mentre risultano massime le tensioni dovute a sforzo normale, flessione e torsione; al contrario, al centro della sezione sono massime le $tau$ da taglio ma nulle le tensioni di flessione e torsione. Nelle travi a sezione piena il punto più sollecitato per la verifica si trova quindi sul contorno esterno.]

L'accuratezza dell'approssimazione dipende inoltre dallo spessore della sezione: nelle sezioni spesse la componente $tau_(x z)$ ortogonale al taglio è trascurabile rispetto a $tau_(x y)$, mentre nelle sezioni a parete sottile ($s << b$) assume valori comparabili e deve essere determinata.

#nota-attenzione(titolo: "Attenzione — Limiti della formula di Jourawski")[La formula di Jourawski fornisce il valor medio di $tau_(x y)$ lungo la corda $b$ e trascura la componente ortogonale $tau_(x z)$. Essa è pertanto accurata per sezioni spesse o a corda stretta, mentre nelle sezioni a parete sottile occorre calcolare esplicitamente anche le tensioni lungo le ali.]

== Andamento nelle sezioni notevoli

Applichiamo la formula di Jourawski alle principali geometrie di sezione per determinare la distribuzione di $tau_(x y) (y)$ e il rapporto tra tensione massima e tensione media $tau_m = T_y \/ A$.

=== Sezione rettangolare

La sezione rettangolare rappresenta il caso più diretto, poiché la larghezza della corda non varia lungo l'altezza.

#figrid(
  [
    In una sezione rettangolare di base $b$ e altezza $h$, la corda $b (y) = b$ è costante e il momento d'inerzia vale $I_z = b h^3 \/ 12$. La porzione superiore delimitata dalla coordinata $y$ ha area $b (h \/ 2 - y)$ e baricentro $G_0$ a distanza $y_0 = h \/ 4 + y \/ 2$ dall'asse $z$, per cui il suo momento statico è $S_z (y) = (b \/ 2) (h^2 \/ 4 - y^2)$.
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig18.typ" /* figura materiale-c6-p7-02, pagina 17: Sezione rettangolare $b times h$ con assi $y, z$, porzione tratteggiata $S_z (y)$ con bari */
  ],
)

Sostituendo $S_z (y)$ e $I_z$ nella formula di Jourawski si ottiene un andamento parabolico lungo $y$:

$ tau_(x y) (y) = (6 T_y) / (b h^3) (h^2 / 4 - y^2) $

La tensione si annulla ai bordi $y = plus.minus h \/ 2$ e raggiunge il massimo sull'asse baricentrico $z$ ($y = 0$):

$ tau_(x y, "max") = 3 / 2 T_y / (b h) = 3 / 2 T_y / A = 3 / 2 tau_m $

=== Sezione circolare

In una sezione circolare piena di raggio $R$, la corda $b (y)$ varia con la quota $y$ e, per assialsimmetria, il momento d'inerzia rispetto all'asse $z$ vale $I_z = I_p \/ 2 = pi R^4 \/ 4$. Sull'asse baricentrico $z$ ($y = 0$) la corda è pari al diametro $b (0) = 2 R$ e il momento statico della semicirconferenza vale $S_(z, "max") = 2 R^3 \/ 3$. Sostituendo nella formula di Jourawski si ricava la tensione tangenziale massima:

$ tau_(x y, "max") = (T_y dot 2 / 3 R^3) / ((pi R^4) / 4 dot 2 R) = 4 / 3 T_y / (pi R^2) = 4 / 3 T_y / A = 4 / 3 tau_m $

=== Sezione a doppio T e flusso

Nelle sezioni a doppio T a parete sottile ($s << b$), le componenti $tau_(x z)$ lungo le ali non sono trascurabili rispetto alle $tau_(x y)$ nell'anima. Per l'analogia idrodinamica, nel nodo in cui convergono i tratti sottili si conserva il flusso delle tensioni tangenziali:

#figrid(
  columns: (1.15fr, 0.85fr),
  gutter: 1.2em,
  [
    $ (tau b)_"in" = (tau b)_"out" $

    Assumendo positive le tensioni uscenti dal nodo e negative quelle entranti, la condizione di continuità del flusso si scrive $tau_1 b_1 + tau_2 b_2 + tau_3 b_3 = 0$. Poiché il flusso nell'anima è concorde con $T_y$ (uscente dal nodo superiore), per simmetria i flussi nelle due semiali convergono verso il nodo e alimentano l'anima verticale.
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig19.typ"
  ],
)
