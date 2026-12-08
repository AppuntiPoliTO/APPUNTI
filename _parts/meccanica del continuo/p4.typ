#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

#domanda-esame(numero: 22)[Definire le componenti di deformazione e di spostamento e ricavare le equazioni di congruenza per piccoli spostamenti: qual è il loro significato?]
== Stato di deformazione e congruenza

Sotto l'azione dei carichi esterni un corpo solido cambia forma rispetto alla configurazione iniziale. Per descrivere tale variazione si introducono un riferimento cartesiano indeformato $X Y Z$, in cui la posizione di un generico punto $P$ è data dal vettore $bold(X)^T = (X, Y, Z)$, e un riferimento deformato $x y z$, in cui lo stesso punto si porta nella posizione $p$ di coordinate $bold(x)^T = (x, y, z)$. Lo *spostamento* del punto è il vettore differenza tra le due configurazioni:

$ bold(u) = vec(u, v, w) = vec(x - X, y - Y, z - Z) $

Il moto complessivo di un corpo si scompone in due contributi:

- *moto rigido*, in cui le distanze relative tra i punti restano inalterate, suddiviso in _traslazione rigida_ (componenti $u, v, w$ uguali per tutti i punti) e _rotazione rigida_ (spostamenti variabili da punto a punto ma compatibili con l'indeformabilità);
- *moto di deformazione*, in cui variano le distanze relative tra i punti, suddiviso in _dilatazione_ (variazione delle lunghezze senza variazione di orientazione, associata a variazioni di volume) e _scorrimento_ (variazione degli angoli tra i lati senza variazione di lunghezza, associata a variazioni di forma).

La sola conoscenza degli spostamenti non è sufficiente a caratterizzare lo stato di deformazione locale, poiché essi dipendono dalle dimensioni complessive del corpo. Analogamente a quanto fatto per le tensioni, si definiscono quindi grandezze locali adimensionali: la *dilatazione* $epsilon$ e lo *scorrimento* $gamma$. Nel seguito si assume l'ipotesi di #ipotesi[piccoli spostamenti] rispetto alle dimensioni caratteristiche del corpo, che consente di linearizzare le relazioni cinematiche.

=== Dilatazione e scorrimento

Consideriamo un segmento di lunghezza iniziale $l$ che congiunge due punti $P$ e $Q$ del corpo; a seguito della deformazione essi si spostano in $p$ e $q$ e la lunghezza del segmento diventa $l'$. La dilatazione media è il rapporto tra l'allungamento $u = l' - l$ e la lunghezza iniziale $l$. Per rendere la definizione locale e indipendente dalla lunghezza del segmento, si passa alle grandezze infinitesime:

$ epsilon = (dif l' - dif l) / (dif l) = (dif u) / (dif l) $

Per definire lo scorrimento si considerano due segmenti inizialmente ortogonali uscenti da uno stesso punto $O$, sottoposti a distorsione nel piano che li contiene.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Siano $O P$ e $O Q$ due segmenti ortogonali di lunghezze $l$ e $h$. Durante la deformazione i punti $O, P, Q$ si portano in $o, p, q$ e i segmenti ruotano degli angoli $alpha$ e $beta$ rispetto alle direzioni originarie. Nell'ipotesi di #ipotesi[piccoli spostamenti], gli angoli si approssimano con $alpha approx v \/ l$ e $beta approx u \/ h$.
  ],
  [
    #fig-safe(image("../../figs/materiale-c9-p4-01.jpg")) /* figura materiale-c9-p4-01, pagina 10: Schema dello scorrimento: a sinistra i segmenti ortogonali O P (lunghezza $l$) e O Q (lung */
  ],
)

Lo *scorrimento angolare* $gamma$ è il complemento a $pi \/ 2$ dell'angolo compreso tra i due segmenti nella configurazione deformata, ossia la diminuzione dell'angolo retto iniziale:

$ gamma = alpha + beta = v / l + u / h $

Passando anche in questo caso alle grandezze infinitesime per ottenere una grandezza locale, si ricava:

$ gamma = (dif v) / (dif l) + (dif u) / (dif h) $

=== Gradiente degli spostamenti e tensore delle deformazioni

Consideriamo nel riferimento cartesiano $x y z$ un segmento vettore infinitesimo $dif bold(X)$ che, a seguito del moto complessivo, si trasforma nel vettore $dif bold(x)$. Nell'ipotesi di #ipotesi[campo di spostamenti continuo e derivabile], se il primo estremo di $dif bold(X)$ subisce lo spostamento $bold(U)$, il secondo estremo subisce lo spostamento $bold(U) + dif bold(U)$.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Dalla chiusura del poligono vettoriale mostrato in figura vale $bold(U) + dif bold(x) = dif bold(X) + bold(U) + dif bold(U)$, da cui segue $dif bold(x) = dif bold(X) + dif bold(U)$. Semplificare il vettore $bold(U)$ comune ai due estremi equivale a depurare il moto dalla traslazione rigida, ininfluente sulla deformazione; in $dif bold(U)$ restano attivi la rotazione rigida, la dilatazione e lo scorrimento.
  ],
  [
    #fig-safe(image("../../figs/materiale-c9-p4-02.jpg")) /* figura materiale-c9-p4-02, pagina 12: Poligono vettoriale del segmento infinitesimo prima e dopo lo spostamento: vettore inferio */
  ],
)

Esprimendo il differenziale $dif bold(U)$ mediante le derivate parziali delle componenti di spostamento rispetto alle coordinate, si introduce la *matrice jacobiana* (o *gradiente degli spostamenti*) $bold(J)$:

$
  dif bold(U) = vec(dif u, dif v, dif w) = mat(
    (partial u) / (partial x), (partial u) / (partial y), (partial u) / (partial z);
    (partial v) / (partial x), (partial v) / (partial y), (partial v) / (partial z);
    (partial w) / (partial x), (partial w) / (partial y), (partial w) / (partial z)
  ) vec(dif X, dif Y, dif Z) = bold(J) dif bold(X)
$

Sottraendo e sommando il termine $(1 \/ 2) bold(J)^T$, ogni matrice quadrata si scompone in modo unico nella somma di una parte emisimmetrica $bold(Omega)$ e di una parte simmetrica $bold(epsilon)$:

$ bold(J) = (1 / 2 bold(J) - 1 / 2 bold(J)^T) + (1 / 2 bold(J) + 1 / 2 bold(J)^T) = bold(Omega) + bold(epsilon) $

La matrice emisimmetrica $bold(Omega)$ rappresenta il contributo allo spostamento relativo $dif bold(U)$ dovuto alla *rotazione rigida* infinitesima dell'intorno del punto:

$
  bold(Omega) = mat(
    0, 1 / 2 ((partial u) / (partial y) - (partial v) / (partial x)), 1 / 2 ((partial u) / (partial z) - (partial w) / (partial x));
    1 / 2 ((partial v) / (partial x) - (partial u) / (partial y)), 0, 1 / 2 ((partial v) / (partial z) - (partial w) / (partial y));
    1 / 2 ((partial w) / (partial x) - (partial u) / (partial z)), 1 / 2 ((partial w) / (partial y) - (partial v) / (partial z)), 0
  )
$

La matrice simmetrica $bold(epsilon)$ rappresenta invece la quota di spostamento relativo dovuta al solo *moto di deformazione* (dilatazione e scorrimento) ed è definita *tensore delle deformazioni*:

$
  bold(epsilon) = mat(
    (partial u) / (partial x), 1 / 2 ((partial u) / (partial y) + (partial v) / (partial x)), 1 / 2 ((partial u) / (partial z) + (partial w) / (partial x));
    1 / 2 ((partial v) / (partial x) + (partial u) / (partial y)), (partial v) / (partial y), 1 / 2 ((partial v) / (partial z) + (partial w) / (partial y));
    1 / 2 ((partial w) / (partial x) + (partial u) / (partial z)), 1 / 2 ((partial w) / (partial y) + (partial v) / (partial z)), (partial w) / (partial z)
  )
$

=== Relazioni spostamenti-deformazioni e congruenza

Confrontando le entrate del tensore $bold(epsilon)$ con le definizioni geometriche di dilatazione e scorrimento, si ottengono le sei *relazioni spostamenti-deformazioni* (dette anche *equazioni differenziali indefinite di congruenza* per piccoli spostamenti), lineari nelle derivate prime degli spostamenti:

$
  epsilon_(x x) &= (partial u) / (partial x), & quad gamma_(x y) &= (partial u) / (partial y) + (partial v) / (partial x) \
  epsilon_(y y) &= (partial v) / (partial y), & quad gamma_(y z) &= (partial v) / (partial z) + (partial w) / (partial y) \
  epsilon_(z z) &= (partial w) / (partial z), & quad gamma_(x z) &= (partial u) / (partial z) + (partial w) / (partial x)
$

Il tensore delle deformazioni si scrive dunque in forma compatta come matrice reale e simmetrica di sei componenti indipendenti (vale la reciprocità $gamma_(i j) = gamma_(j i)$):

$
  bold(epsilon) = mat(
    epsilon_(x x), 1 / 2 gamma_(x y), 1 / 2 gamma_(x z);
    1 / 2 gamma_(x y), epsilon_(y y), 1 / 2 gamma_(y z);
    1 / 2 gamma_(x z), 1 / 2 gamma_(y z), epsilon_(z z)
  )
$

Le componenti di deformazione sono adimensionali e nella pratica ingegneristica si esprimono spesso in $mu "m" \/ "m"$, indicati come _microstrain_ ($mu epsilon$).

#nota-attenzione(titolo: "Attenzione — Fattore 1/2 fuori diagonale")[
  Nel tensore delle deformazioni $bold(epsilon)$ i termini fuori diagonale non sono gli scorrimenti ingegneristici $gamma_(i j)$, bensì la loro metà $gamma_(i j) \/ 2$. Lo stesso fattore $1 \/ 2$ compare sull'asse delle ordinate nei cerchi di Mohr delle deformazioni.
]

_Integrazione (non presente nelle slide):_ Poiché le sei componenti di deformazione derivano da sole tre componenti di spostamento $u, v, w$, esse non possono essere assegnate in modo indipendente. Eliminando gli spostamenti mediante derivazioni incrociate del secondo ordine si ottengono le *equazioni di congruenza* (o *condizioni di compatibilità di Saint-Venant*), che nel caso piano si riducono a $(partial^2 epsilon_(x x)) / (partial y^2) + (partial^2 epsilon_(y y)) / (partial x^2) = (partial^2 gamma_(x y)) / (partial x partial y)$. Il loro significato fisico è garantire che il campo di deformazione sia integrabile in un campo di spostamenti continuo e univoco, evitando la formazione di vuoti, lacerazioni o sovrapposizioni di materia nel continuo deformato.

== Deformazioni principali e cerchi di Mohr

Essendo il tensore $bold(epsilon)$ una matrice reale e simmetrica al pari del tensore delle tensioni $bold(sigma)$, esso ammette in ogni punto tre autovalori reali, detti *deformazioni principali* ($epsilon_1 gt.eq epsilon_2 gt.eq epsilon_3$), e tre autovettori mutuamente ortogonali, detti *direzioni principali di deformazione*. Nel sistema di riferimento principale gli scorrimenti sono nulli e il tensore assume forma diagonale: fisicamente, i segmenti infinitesimi orientati lungo le direzioni principali subiscono soltanto dilatazioni pure senza distorsioni angolari ($gamma = 0$), a meno di eventuali rotazioni rigide.

Note le componenti di $bold(epsilon)$ in un generico riferimento cartesiano, le deformazioni e le direzioni principali si determinano per via analitica risolvendo l'autoproblema in forma canonica:

$ (bold(epsilon) - epsilon_p bold(I)) bold(n) = bold(0) $

Imponendo l'annullamento del determinante del sistema omogeneo si ottiene l'equazione caratteristica cubica:

$
  det (bold(epsilon) - epsilon_p bold(I)) = det mat(
    epsilon_(x x) - epsilon_p, 1 / 2 gamma_(x y), 1 / 2 gamma_(x z);
    1 / 2 gamma_(x y), epsilon_(y y) - epsilon_p, 1 / 2 gamma_(y z);
    1 / 2 gamma_(x z), 1 / 2 gamma_(y z), epsilon_(z z) - epsilon_p
  ) = 0
$

Sviluppando il determinante si ricava il polinomio caratteristico i cui coefficienti sono gli *invarianti dello stato di deformazione* $I_1^*, I_2^*, I_3^*$, indipendenti dal sistema di riferimento scelto:

$ epsilon_p^3 - I_1^* epsilon_p^2 + I_2^* epsilon_p - I_3^* = 0 $

In alternativa, deformazioni principali e giaciture si determinano per via grafica mediante i *cerchi di Mohr delle deformazioni*, con le stesse costruzioni diretta e inversa già viste per lo stato di tensione. L'unica avvertenza consiste nel riportare sull'asse delle ascisse la dilatazione $epsilon$ e sull'asse delle ordinate la metà dello scorrimento $gamma \/ 2$. Le deformazioni estreme $epsilon_1$ ed $epsilon_3$ rappresentano rispettivamente la massima e la minima dilatazione che un segmento infinitesimo passante per il punto può subire mantenendo inalterata la propria orientazione.

#nota[
  L'analogia formale tra stato di tensione e stato di deformazione è completa: tutte le proprietà tensoriali (autoproblema, invarianti, scomposizione in parte sferica e deviatorica e costruzione dei cerchi di Mohr) si trasferiscono da $bold(sigma)$ a $bold(epsilon)$ sostituendo $sigma_(i i)$ con $epsilon_(i i)$ e $tau_(i j)$ con $gamma_(i j) \/ 2$.
]
