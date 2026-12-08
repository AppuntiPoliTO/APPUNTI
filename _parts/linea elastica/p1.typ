#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Linea elastica

Nello studio della deformabilità delle travi inflesse, il calcolo della deformata consente di determinare lo spostamento trasversale massimo e la rotazione flessionale massima del sistema. Queste grandezze sono essenziali nella progettazione meccanica per evitare interferenze tra componenti che possano pregiudicare il corretto funzionamento della struttura. La trattazione si sviluppa nelle ipotesi di #ipotesi[sistema lineare elastico] e di #ipotesi[piccoli spostamenti generalizzati].

#domanda-esame(numero: 17)[A partire dall'equazione di Navier, ricavare l'equazione differenziale della linea elastica.]
== Equazione differenziale della linea elastica

Consideriamo una trave rettilinea ad asse $x$, soggetta a flessione nel piano $x y$, con asse $y$ orientato verso l'alto. La *freccia* $v (x)$ è lo spostamento verticale in direzione $y$ subito dal generico punto dell'asse passando dalla configurazione indeformata a quella deformata; la *rotazione flessionale* $theta (x)$ della generica sezione trasversale è l'angolo formato tra l'asse $x$ e la tangente alla curva deformata. Nel sistema di riferimento scelto, una freccia rivolta verso l'alto e una rotazione antioraria sono positive, mentre una freccia verso il basso e una rotazione oraria sono negative.

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Consideriamo sulla deformata due punti infinitamente vicini: il primo ad ascissa $x$, con freccia $v$ e rotazione $theta$, e il secondo ad ascissa $x + dif x$, con freccia $v + dif v$ e rotazione $theta + dif theta$. Indicata con $s$ la coordinata curvilinea lungo l'asse deformato, la distanza tra i due punti lungo la curva è $dif s$, e le normali alle due sezioni formano l'angolo $dif theta$.
  ],
  [
    #fig-safe(include "../../figs/materiale-c7-p1-01.typ") /* figura materiale-c7-p1-01, pagina 4: Schema della deformata della trave tra le ascisse $x$ e $x + dif x$ con origine nell'appog */
  ],
)

Si definiscono *raggio di curvatura* $R$ e *curvatura* $1 \/ R$ dell'asse deformato le grandezze geometriche:

$ R = (dif s) / (dif theta) quad "e" quad 1 / R = (dif theta) / (dif s) $

Nell'ipotesi di _piccoli spostamenti_, l'angolo $theta$ rimane piccolo ($cos theta approx 1$ e $tan theta approx theta$), per cui la coordinata curvilinea si confonde con l'ascissa $x$ e la rotazione coincide con la derivata prima della freccia:

$ dif s = (dif x) / (cos theta) approx dif x quad "e" quad (dif v) / (dif x) = tan theta approx theta $

Sostituendo queste approssimazioni nell'espressione della curvatura, essa risulta pari alla derivata prima della rotazione e alla derivata seconda della freccia:

$ 1 / R = (dif theta) / (dif s) = (dif theta) / (dif x) = (dif^2 v) / (dif x^2) $

Per legare la curvatura alla sollecitazione flettente, partiamo dall'equazione di Navier per la flessione retta attorno all'asse $z$. Con $y$ positivo verso l'alto e momento flettente $M_(f z)$ positivo quando tende le fibre inferiori ($y < 0$) e comprime quelle superiori ($y > 0$), la tensione normale vale $sigma_(x x) = - M_(f z) y \/ I_z$. Applicando la legge di Hooke nel caso monoassiale ($epsilon_(x x) = sigma_(x x) \/ E$) e uguagliandola alla legge cinematica delle sezioni piane di Eulero-Bernoulli ($epsilon_(x x) = - y \/ R$, con $R > 0$ per concavità verso l'alto), si ottiene il legame tra momento flettente e curvatura:

$ k_z = 1 / R = (M_(f z) (x)) / (E I_z) $

Combinando la relazione cinematica con il legame costitutivo-statico, si ricava l'*equazione differenziale della linea elastica* (in forma del primo ordine in $theta$ e del secondo ordine in $v$):

$ (dif theta) / (dif x) = (M_(f z) (x)) / (E I_z) quad "e" quad (dif^2 v) / (dif x^2) = (M_(f z) (x)) / (E I_z) $

#nota-attenzione(titolo: "Attenzione — Coerenza dei segni")[
  Il segno positivo a secondo membro di $(dif^2 v) \/ (dif x^2) = M_(f z) (x) \/ (E I_z)$ è valido solo con $y$ rivolto verso l'alto e $M_(f z) > 0$ che tende le fibre inferiori (concavità verso l'alto, quindi derivata seconda positiva). Se si inverte l'orientamento di $y$ o la convenzione del momento flettente, occorre verificare il segno dell'equazione prima di integrare.
]

== Integrazione e condizioni al contorno

Nota la caratteristica di sollecitazione $M_(f z) (x)$ lungo la trave, la rotazione flessionale e la freccia si ottengono mediante una doppia integrazione dell'equazione differenziale. Integrando una prima volta si ricava la rotazione:

$ theta (x) = (dif v (x)) / (dif x) = integral_0^x (M_(f z) (xi)) / (E I_z) dif xi + C_1 $

Integrando una seconda volta si ottiene l'espressione della linea elastica:

$ v (x) = integral_0^x theta (xi) dif xi + C_2 = integral_0^x (integral_0^xi (M_(f z) (eta)) / (E I_z) dif eta) dif xi + C_1 x + C_2 $

Le costanti di integrazione $C_1$ e $C_2$ si determinano imponendo le *condizioni al contorno* (o condizioni di vincolo), cioè i valori noti di spostamento trasversale e rotazione nei punti in cui sono applicati i vincoli:

- in corrispondenza di un incastro sono nulli sia la freccia sia la rotazione ($v = 0$, $theta = 0$);
- in corrispondenza di un appoggio fisso (cerniera) o mobile (carrello) è nulla la freccia ($v = 0$).

Qualora la funzione $M_(f z) (x)$ presenti discontinuità lungo l'asse (ad esempio in presenza di carichi concentrati o cambi di sezione), l'integrazione di $theta (x)$ e $v (x)$ va svolta separatamente su ciascun tratto continuo della trave, imponendo le condizioni di continuità tra tratti adiacenti.

#nota[
  Se la trave ha sezione trasversale uniforme e materiale omogeneo, la rigidezza flessionale $E I_z$ è costante e può essere portata a primo membro scrivendo $E I_z (dif^2 v) \/ (dif x^2) = M_(f z) (x)$, semplificando il calcolo delle costanti.
]

#domanda-esame(numero: 18)[Ricavare con l'equazione differenziale la freccia di una trave inflessa (con opportuno disegno).]
== Schemi notevoli di trave inflessa

Applichiamo il metodo di integrazione della linea elastica a due schemi isostatici fondamentali a sezione uniforme (rigidezza flessionale $E I_z$ costante) e lunghezza $L$: la trave a mensola caricata all'estremità libera e la trave semplicemente appoggiata con carico uniformemente distribuito.

=== Esempio: trave a mensola incastrata

Consideriamo una trave a mensola $A B$ di lunghezza $L$, incastrata nell'estremità $B$ ($x = L$) e soggetta a un carico verticale concentrato $P$ rivolto verso il basso nell'estremità libera $A$ ($x = 0$). Si vogliono determinare l'equazione della linea elastica, la freccia $v_A$ e la rotazione $theta_A$ nel punto $A$.

#fig-safe(include "../../figs/materiale-c7-p1-02.typ", caption: [Trave a mensola con carico concentrato all'estremità libera: schema di carico e deformata.]) /* figura materiale-c7-p1-02, pagina 12: Due schemi affiancati della mensola $A B$ di lunghezza $L$, con origine in $A$ e incastro  */

Con origine del sistema di riferimento in $A$, il momento flettente lungo tutta la trave tende le fibre superiori ed è quindi negativo: $M_(f z) (x) = - P x$. Sostituendo nell'equazione differenziale della linea elastica si scrive:

$ E I_z (dif^2 v) / (dif x^2) = - P x $

Integrando una prima volta si ottiene la legge delle rotazioni a meno della costante $C_1$:

$ E I_z (dif v) / (dif x) = - 1 / 2 P x^2 + C_1 $

All'incastro in $B$ ($x = L$) la rotazione è impedita, per cui $theta (L) = (dif v \/ dif x)_B = 0$; sostituendo si ricava $C_1 = P L^2 \/ 2$ e dunque:

$ E I_z (dif v) / (dif x) = - 1 / 2 P x^2 + 1 / 2 P L^2 $

Integrando una seconda volta rispetto a $x$ si ottiene l'espressione della freccia:

$ E I_z v (x) = - 1 / 6 P x^3 + 1 / 2 P L^2 x + C_2 $

Imponendo la seconda condizione d'incastro $v (L) = 0$ si ricava $C_2 = - P L^3 \/ 3$. L'equazione della linea elastica della mensola è pertanto:

$ E I_z v (x) = - 1 / 6 P x^3 + 1 / 2 P L^2 x - 1 / 3 P L^3 $

Valutando le espressioni ottenute all'estremità libera $A$ ($x = 0$), si ricavano la freccia e la rotazione massime:

$ v_A = - (P L^3) / (3 E I_z) quad "e" quad theta_A = (P L^2) / (2 E I_z) $

Il segno negativo di $v_A$ conferma lo spostamento verso il basso, mentre il segno positivo di $theta_A$ indica una rotazione antioraria della sezione $A$.

=== Esempio: trave appoggiata con carico distribuito

Consideriamo una trave $A B$ di lunghezza $L$, semplicemente appoggiata agli estremi $A$ ($x = 0$) e $B$ ($x = L$), sottoposta a un carico uniformemente distribuito $q$ rivolto verso il basso. Si vogliono ricavare l'equazione della linea elastica e la freccia massima $v_"max"$.

#fig-safe(include "../../figs/materiale-c7-p1-03.typ", caption: [Trave semplicemente appoggiata con carico uniformemente distribuito: schema di carico e deformata.]) /* figura materiale-c7-p1-03, pagina 16: Due schemi affiancati della trave semplicemente appoggiata $A B$ di lunghezza $L$ (cernier */

Le reazioni verticali agli appoggi valgono per simmetria $R_A = R_B = q L \/ 2$. Il momento flettente tende le fibre inferiori ed ha espressione parabolica $M_(f z) (x) = q L x \/ 2 - q x^2 \/ 2$; sostituendolo nell'equazione differenziale si ha:

$ E I_z (dif^2 v) / (dif x^2) = - 1 / 2 q x^2 + 1 / 2 q L x $

Integrando una prima volta si ottiene la legge delle rotazioni:

$ E I_z (dif v) / (dif x) = - 1 / 6 q x^3 + 1 / 4 q L x^2 + C_1 $

Integrando una seconda volta si ottiene la legge della freccia:

$ E I_z v (x) = - 1 / 24 q x^4 + 1 / 12 q L x^3 + C_1 x + C_2 $

Le condizioni di vincolo impongono spostamento verticale nullo in entrambi gli appoggi:

- in $A$ ($x = 0$): $v (0) = 0 arrow.r C_2 = 0$;
- in $B$ ($x = L$): $v (L) = 0 arrow.r - q L^4 \/ 24 + q L^4 \/ 12 + C_1 L = 0 arrow.r C_1 = - q L^3 \/ 24$.

Sostituendo le costanti e raccogliendo il fattore comune, si ricava l'equazione della linea elastica:

$ v (x) = q / (24 E I_z) (- x^4 + 2 L x^3 - L^3 x) $

Per simmetria del sistema, lo spostamento massimo si raggiunge in corrispondenza della mezzeria ($x = L \/ 2$), dove la rotazione flessionale si annulla ($theta (L \/ 2) = 0$):

$ v_"max" = q / (24 E I_z) (- L^4 / 16 + 2 L dot L^3 / 8 - L^3 dot L / 2) = - (5 q L^4) / (384 E I_z) $
