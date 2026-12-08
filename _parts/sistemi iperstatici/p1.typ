#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Sistemi iperstatici

Un sistema strutturale si dice *iperstatico* quando il numero di gradi di vincolo (GdV) supera il numero di gradi di libertà (GdL), per cui le incognite vincolari sono più numerose delle equazioni di equilibrio disponibili. Per determinare le reazioni vincolari occorre affiancare alle equazioni cardinali della statica opportune equazioni ausiliarie di congruenza cinematica.

== Definizione e metodi di risoluzione

Nello studio che segue ci limitiamo al caso di _iperstaticità esterna_, assumendo le ipotesi di #ipotesi[sistema lineare elastico] e di #ipotesi[piccoli spostamenti], che garantiscono la validità del principio di sovrapposizione degli effetti. Le principali strategie di risoluzione di un sistema iperstatico sono tre:
- *metodo delle forze*: si sopprimono i gradi di vincolo sovrabbondanti, si introducono le corrispondenti forze generalizzate incognite e si impone che gli spostamenti complessivi dovuti ai carichi esterni e alle incognite iperstatiche siano nulli in corrispondenza dei vincoli eliminati;
- *metodo degli spostamenti*: si impone un numero di condizioni cinematiche pari al grado di iperstaticità del sistema e le si utilizza per formulare condizioni di equilibrio addizionali che consentono di calcolare le reazioni incognite;
- *principio dei lavori virtuali*: si eguaglia il lavoro di deformazione complessivo alla somma dei lavori prodotti dalle diverse forze generalizzate, imponendo che esso sia nullo dove un vincolo impedisce lo spostamento corrispondente.

== Metodo delle forze

Nel metodo delle forze un sistema di grado di iperstaticità $n = "GdV" - "GdL"$ viene ricondotto alla sovrapposizione di $n + 1$ sistemi isostatici equivalenti, ciascuno risolubile tramite l'equazione della linea elastica.

#nota-metodo(titolo: "Procedura — Metodo delle forze")[
  + sopprimere gli $n$ gradi di vincolo sovrabbondanti e sostituirli con le corrispondenti reazioni vincolari incognite;
  + scomporre la struttura in $n + 1$ sistemi isostatici equivalenti, uno soggetto ai soli carichi esterni effettivi e gli altri $n$ caricati singolarmente da ciascuna incognita iperstatica;
  + risolvere la linea elastica per ogni sistema isostatico e calcolare frecce e rotazioni in corrispondenza dei vincoli soppressi;
  + sommare i contributi per sovrapposizione degli effetti e imporre la condizione di congruenza (freccia e/o rotazione complessive nulle in corrispondenza dei vincoli soppressi), ottenendo un sistema lineare di $n$ equazioni nelle $n$ incognite iperstatiche;
  + risolvere il sistema per determinare le reazioni iperstatiche;
  + applicare le reazioni iperstatiche ora note insieme ai carichi esterni al sistema reso isostatico, determinare le rimanenti reazioni vincolari per equilibrio e tracciare i diagrammi delle caratteristiche di sollecitazione.
]

=== Esempio: trave doppiamente incastrata con carico distribuito

Consideriamo una trave rettilinea di lunghezza $l$, modulo elastico $E$ e momento d'inerzia $I_z$ costanti, incastrata agli estremi $A$ ($x = 0$) e $B$ ($x = l$) e soggetta a un carico uniformemente distribuito $q$ diretto verso il basso.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nel piano la trave possiede $3$ GdL e $6$ GdV (tre per ciascun incastro), quindi il grado di iperstaticità è $n = 6 - 3 = 3$. Come prima alternativa di risoluzione eliminiamo completamente l'incastro in $B$, sostituendolo con le tre reazioni incognite $V_B$, $O_B$ e $M_B$. Otteniamo così $n + 1 = 4$ mensole isostatiche incastrate in $A$: la prima caricata da $q$ e le successive caricate rispettivamente da $V_B$, $O_B$ e $M_B$.
  ],
  [
    #fig-safe(include "../../figs/materiale-c8-p1-01.typ") /* figura materiale-c8-p1-01, pagina 7: Mostrare lo schema della trave doppiamente incastrata con carico distribuito $q$ e luce $l */
  ],
)

Assumiamo l'asse $x$ lungo la trave da $A$ verso $B$ e la freccia $v (x)$ positiva verso l'alto, così che l'equazione della linea elastica si scrive $(dif^2 v) / (dif x^2) = M_(f z) (x) \/ (E I_z)$. In tutti e quattro i sistemi l'incastro in $A$ impone le condizioni al contorno $v (0) = 0$ e $(dif v) / (dif x) (0) = 0$, che annullano sempre entrambe le costanti di integrazione.

*Sistema I (carico distribuito $q$).* L'equilibrio fornisce $V_A^"I" = q l$, $O_A^"I" = 0$ e $M_A^"I" = q l^2 \/ 2$ (antiorario). Il momento flettente lungo la trave è:

$ M_(f z)^"I" (x) = - M_A^"I" + V_A^"I" x - q x^2 / 2 = - q (l^2 / 2 - l x + x^2 / 2) $

Integrando due volte l'equazione della linea elastica con costanti nulle si ricavano la rotazione e la freccia all'estremo libero $x = l$:

$ (dif v^"I") / (dif x) (l) = - (q l^3) / (6 E I_z), quad v^"I" (l) = - (q l^4) / (8 E I_z) $

*Sistema II (forza verticale $V_B$).* Con $V_B$ rivolta verso l'alto, l'equilibrio fornisce $V_A^"II" = - V_B$, $O_A^"II" = 0$ e $M_A^"II" = - V_B l$, da cui $M_(f z)^"II" (x) = V_B (l - x)$. Integrando due volte la linea elastica si ottiene:

$ (dif v^"II") / (dif x) (x) = (V_B (l x - x^2 \/ 2)) / (E I_z), quad v^"II" (x) = (V_B (l x^2 \/ 2 - x^3 \/ 6)) / (E I_z) $

Valutando le due espressioni in $x = l$ si hanno i contributi all'estremo libero:

$ (dif v^"II") / (dif x) (l) = (V_B l^2) / (2 E I_z), quad v^"II" (l) = (V_B l^3) / (3 E I_z) $

*Sistema III (forza assiale $O_B$).* La reazione orizzontale genera solo sforzo normale ($O_A^"III" = O_B$) e momento flettente nullo, $M_(f z)^"III" (x) = 0$; di conseguenza non produce né rotazione né freccia flessionale. Poiché sulla trave non agiscono carichi assiali esterni, lo sforzo normale complessivo è nullo e quindi $O_B = 0$.

*Sistema IV (momento $M_B$).* Con $M_B$ antiorario in $B$, l'equilibrio fornisce $V_A^"IV" = 0$, $O_A^"IV" = 0$ e $M_A^"IV" = - M_B$, per cui il momento flettente è costante e pari a $M_(f z)^"IV" (x) = M_B$. Integrando due volte si ottiene in $x = l$:

$ (dif v^"IV") / (dif x) (l) = (M_B l) / (E I_z), quad v^"IV" (l) = (M_B l^2) / (2 E I_z) $

*Congruenza e calcolo delle reazioni iperstatiche.* Essendo $O_B = 0$, il sistema di congruenza si riduce alle due condizioni di rotazione e freccia complessive nulle nell'incastro soppresso in $B$:

$
  - (q l^3) / (6 E I_z) + (V_B l^2) / (2 E I_z) + (M_B l) / (E I_z) &= 0 \
  - (q l^4) / (8 E I_z) + (V_B l^3) / (3 E I_z) + (M_B l^2) / (2 E I_z) &= 0
$

Semplificando il fattore costante $E I_z$ e riscrivendo il sistema in forma matriciale si ottiene:

$ mat(l^2 \/ 2, l; l^3 \/ 3, l^2 \/ 2) vec(V_B, M_B) = vec((q l^3) / 6, (q l^4) / 8) $

Risolvendo con la regola di Cramer (il determinante della matrice dei coefficienti vale $l^4 \/ 4 - l^4 \/ 3 = - l^4 \/ 12$) si trovano le reazioni iperstatiche in $B$:

$
  V_B &= mat(delim: "|", (q l^3) / 6, l; (q l^4) / 8, l^2 \/ 2) / (- l^4 \/ 12) = ((q l^5) / 12 - (q l^5) / 8) / (- l^4 \/ 12) = 1 / 2 q l \
  M_B &= mat(delim: "|", l^2 \/ 2, (q l^3) / 6; l^3 \/ 3, (q l^4) / 8) / (- l^4 \/ 12) = ((q l^6) / 16 - (q l^6) / 18) / (- l^4 \/ 12) = - 1 / 12 q l^2
$

Il segno negativo di $M_B$ indica che il momento di incastro in $B$ è in realtà orario, opposto al verso antiorario assunto inizialmente.

*Reazioni residue e caratteristiche di sollecitazione.* Applicando $V_B = q l \/ 2$ verso l'alto e $|M_B| = q l^2 \/ 12$ in senso orario all'estremo $B$ della trave incastrata in $A$, le equazioni di equilibrio globale forniscono immediatamente le reazioni in $A$:

$ V_A = q l - (q l) / 2 = (q l) / 2, quad O_A = 0, quad M_A = (q l^2) / 2 - (q l^2) / 2 + (q l^2) / 12 = (q l^2) / 12 $

Lo sforzo normale è ovunque nullo; il taglio varia linearmente da $T_y (0) = q l \/ 2$ a $T_y (l) = - q l \/ 2$ annullandosi in mezzeria; il momento flettente ha andamento parabolico con valori negativi agli incastri pari a $- q l^2 \/ 12$ e massimo positivo in mezzeria pari a $M_(f z) (l \/ 2) = q l^2 \/ 24$.

#fig-safe(include "../../figs/materiale-c8-p1-02.typ", caption: [Diagrammi del taglio $T_y$ e del momento flettente $M_(f z)$ per la trave doppiamente incastrata con carico uniformemente distribuito $q$.]) /* figura materiale-c8-p1-02, pagina 22: Ridisegnare i diagrammi sovrapposti di taglio $T_y$ (in alto, lineare da $+(q l) / 2$ a $- */
