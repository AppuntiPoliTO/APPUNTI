#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Curve e integrali curvilinei

Gli integrali curvilinei estendono il calcolo integrale a traiettorie nello spazio o nel piano, riconducendo il problema a un integrale in una sola variabile reale. Lo strumento matematico alla base di questa estensione sono le *curve parametriche*.

== Curve parametriche, regolarità e lunghezza

=== Curve parametriche e sostegno

==== Richiamo: equazione parametrica della retta

Dati un punto $P_0 = (x_0, y_0, z_0)$ e un vettore direzione $arrow(v) = (a, b, c)$ in $RR^3$, la retta passante per $P_0$ e parallela a $arrow(v)$ è l'insieme dei punti $P = (x, y, z)$ tali che il vettore spostamento $P - P_0$ sia multiplo di $arrow(v)$:

$ P - P_0 = t arrow(v), quad t in RR $

Esplicitando le coordinate si ottiene il sistema parametrico:

$ cases(x(t) = x_0 + a t, y(t) = y_0 + b t, z(t) = z_0 + c t) quad t in RR $

Le coordinate $(x, y, z)$ del punto sulla retta sono quindi *tre funzioni di una sola variabile* $t$.

==== Definizione di curva parametrica

Generalizzando l'equazione della retta a tre funzioni arbitrarie, si definisce *curva parametrica* in $RR^3$ un'applicazione definita su un intervallo chiuso $[a, b] subset.eq RR$:

$ gamma: [a, b] -> RR^3, quad gamma(t) = (x(t), y(t), z(t)) $

La variabile reale $t in [a, b]$ si chiama *parametro*, mentre $x(t)$, $y(t)$ e $z(t)$ sono le *componenti* scalari della curva (tre funzioni di una variabile reale). Se l'arrivo è in $RR^2$, ossia $gamma(t) = (x(t), y(t))$, si parla di *curva piana*.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Nell'interpretazione fisica, $t$ rappresenta il *tempo* e $gamma(t)$ descrive la *traiettoria* di un punto materiale nello spazio (ad esempio l'orbita ellittica di un pianeta attorno al Sole). All'istante iniziale $t = a$ il punto occupa la posizione $gamma(a)$ e, al crescere di $t$, percorre la curva fino all'estremo finale $gamma(b)$. Una curva $gamma$ si dice di *classe $C^1$* se tutte le sue componenti $x(t), y(t), z(t)$ sono derivabili con derivata continua su $[a, b]$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c5-p1-02.typ") /* figura appunti_an2-c5-p1-02, pagina 2: Schema dell'applicazione gamma: [a, b] -> R^3: a sinistra l'intervallo reale [a, b] sull'a */
  ],
)

==== Curva e sostegno

La *curva* è la funzione $gamma: [a, b] -> RR^3$, mentre la sua immagine $gamma([a, b])$ nello spazio o nel piano si chiama *sostegno* della curva (il luogo geometrico dei punti toccati, cioè il disegno della traiettoria). È essenziale distinguere i due concetti: dato un sostegno, esistono *infinite curve diverse* che lo descrivono, variando la legge oraria con cui esso viene percorso.

#v(0.8em)

*Esempio di parametrizzazioni distinte.* Consideriamo le due curve piane su $[0, 1]$:

$ gamma_1(t) = (t, t), quad gamma_2(t) = (t^2, t^2) $

Entrambe partono da $(0, 0)$ in $t = 0$, arrivano in $(1, 1)$ in $t = 1$ e hanno coordinate uguali per ogni $t$: il sostegno comune è il segmento sulla bisettrice del primo quadrante. Cambia però la *velocità di percorrenza*: a metà intervallo ($t = 1/2$) si ha $gamma_1(1/2) = (1/2, 1/2)$, mentre $gamma_2(1/2) = (1/4, 1/4)$ è più indietro e recupera nella seconda metà.

=== Esempi fondamentali di curve

Le curve parametriche permettono di rappresentare facilmente figure geometriche che non possono essere scritte globalmente come grafici di una singola funzione $y = f(x)$.

#v(0.8em)

*Circonferenza di raggio $R$.* La curva $gamma: [0, 2 pi] -> RR^2$ definita da:

$ gamma(t) = (R cos t, R sin t) $

soddisfa $x(t)^2 + y(t)^2 = R^2$ per ogni $t$, quindi il suo sostegno è la circonferenza di centro l'origine e raggio $R$. Parte da $gamma(0) = (R, 0)$, transita per $gamma(pi/2) = (0, R)$ e compie un giro completo in senso antiorario.

#v(0.8em)

*Spirale piana.* La curva $gamma: [0, 10] -> RR^2$ definita da:

$ gamma(t) = (t cos t, t sin t) $

verifica $abs(gamma(t))^2 = t^2$, ossia la distanza dall'origine cresce linearmente con $t$. Partendo da $gamma(0) = (0, 0)$, i fattori $cos t$ e $sin t$ imprimono una rotazione continua mentre il raggio si dilata, tracciando una spirale nel piano.

#v(0.8em)

*Elica cilindrica in $RR^3$.* La curva $gamma: [0, 2 pi] -> RR^3$ definita da:

$ gamma(t) = (cos t, sin t, t) $

ha proiezione $(x(t), y(t))$ sul piano $x y$ vincolata alla circonferenza unitaria $x^2 + y^2 = 1$. Partendo da $gamma(0) = (1, 0, 0)$, mentre la proiezione ruota attorno all'asse $z$, la terza componente $z(t) = t$ cresce in modo uniforme e genera un'elica nello spazio.

=== Vettore tangente e proprietà delle curve

==== Vettore tangente (o vettore velocità)

Data una curva derivabile $gamma: [a, b] -> RR^3$, si chiama *vettore tangente* (o *vettore velocità* nell'interpretazione cinematica) il vettore formato dalle derivate delle componenti:

$ gamma'(t) = (x'(t), y'(t), z'(t)) $

Applicato al punto $gamma(t)$, il vettore $gamma'(t)$ risulta tangente al sostegno ed è orientato nel verso di percorrenza crescente di $t$.

#v(0.8em)

*Verifica sulla circonferenza.* Per $gamma(t) = (R cos t, R sin t)$, derivando componente per componente si ottiene:

$ gamma'(t) = (-R sin t, R cos t) $

In $t = 0$ si trova $gamma'(0) = (0, R)$, vettore verticale diretto verso l'alto nel punto $(R, 0)$; in $t = pi/2$ si trova $gamma'(pi/2) = (-R, 0)$, diretto orizzontalmente verso sinistra in $(0, R)$, in accordo con la rotazione antioraria.

==== Curve regolari e regolari a tratti

Una curva $gamma: [a, b] -> RR^3$ si dice *regolare* se soddisfa entrambe le condizioni:
1. $gamma$ è #ipotesi[di classe $C^1$ su $[a, b]$] (componenti derivabili con derivate continue);
2. #ipotesi[$gamma'(t) != (0, 0, 0)$ per ogni $t in [a, b]$] (il vettore tangente non è mai nullo).

L'ipotesi $gamma'(t) != arrow(0)$ impedisce arresti istantanei, inversioni di marcia o la formazione di cuspidi lungo il sostegno. Tuttavia, molte curve di interesse applicativo presentano spigoli e richiedono una definizione più ampia.

#v(0.8em)

Una curva $gamma: [a, b] -> RR^3$ si dice *regolare a tratti* se l'intervallo $[a, b]$ può essere suddiviso in un numero finito di sottointervalli sui quali la restrizione di $gamma$ è regolare. Nel caso più semplice di due tratti, esiste $c in (a, b)$ tale che $gamma$ è regolare su $[a, c]$ e su $[c, b]$: nel punto di giunzione $gamma(c)$ compare uno spigolo dove la derivata $gamma'(c)$ non esiste, ma ciascun arco preso singolarmente resta regolare.

#v(0.8em)

*Caso tipico: bordi di poligoni.* Il contorno di un triangolo, di un pentagono o di un qualunque poligono non è una curva regolare a causa dei vertici, nei quali la direzione tangente cambia bruscamente. Esso è però *regolare a tratti*, perché ogni singolo lato è un segmento rettilineo di classe $C^1$ con vettore tangente costante e non nullo.

==== Curve semplici e curve chiuse

Una curva $gamma: [a, b] -> RR^3$ si dice *semplice* se la funzione $gamma$ è iniettiva:

$ t_1 != t_2 => gamma(t_1) != gamma(t_2) $

Geometricamente, il sostegno non possiede *autointersezioni*: la traiettoria non transita mai due volte dallo stesso punto. Se invece esistono due istanti distinti $t_1 < t_2$ tali che $gamma(t_1) = gamma(t_2)$, la curva *non è semplice*.

#v(0.8em)

Una curva $gamma: [a, b] -> RR^3$ si dice *chiusa* se il punto iniziale coincide con quello finale, cioè:

$ gamma(a) = gamma(b) $

Per le curve chiuse la perdita di iniettività agli estremi $a$ e $b$ è ammessa per definizione: una curva chiusa si dice *chiusa semplice* se non ha ulteriori autointersezioni per valori interni di $t$.

#v(0.8em)

Se oltre alla chiusura $gamma(a) = gamma(b)$ il sostegno si incrocia in almeno un punto interno al percorso, la curva è detta *chiusa non semplice* (come un cappio intrecciato o una figura a otto).

=== Parametrizzazione di un sostegno e curve cartesiane

Dato un sostegno geometrico assegnato nello spazio o nel piano, determinare una funzione $gamma$ che lo abbia come immagine significa *parametrizzare* la curva. Il problema ammette infinite soluzioni equivalenti (ad esempio, la circonferenza di raggio $2$ centrata nell'origine si parametrizza con $gamma: [0, 2 pi] -> RR^2$, $gamma(t) = (2 cos t, 2 sin t)$).

#v(0.8em)

*Curve cartesiane.* Un caso immediato è costituito dai grafici di funzioni scalari $f: [a, b] -> RR$. Poiché ogni punto del grafico ha coordinate $(x, f(x))$, la parametrizzazione canonica si ottiene ponendo $x = t$:

$ gamma: [a, b] -> RR^2, quad gamma(t) = (t, f(t)) $

Tale curva $gamma$ ha esattamente come sostegno il grafico di $f$ sull'intervallo $[a, b]$.

#v(0.8em)

*Esempio.* Per parametrizzare il grafico della funzione $f(x) = log x$ sull'intervallo $[1, 2]$, si sceglie la curva piana $gamma: [1, 2] -> RR^2$ definita da:

$ gamma(t) = (t, log t) $

Essa descrive il tratto di curva logaritmica da $(1, 0)$ a $(2, log 2)$ in senso crescente delle ascisse.

=== Lunghezza di una curva parametrica

In senso stretto si misura la lunghezza del *sostegno* della curva, ma per brevità si parla di lunghezza di $gamma$. Sia $gamma: [a, b] -> RR^3$ una curva *regolare a tratti*; la sua lunghezza è definita dall'integrale in una variabile della norma euclidea del vettore tangente:

$ "Lungh"(gamma) = integral_a^b abs(gamma'(t)) dif t = integral_a^b sqrt((x'(t))^2 + (y'(t))^2 + (z'(t))^2) dif t $

La definizione si estende immediatamente alle curve piane in $RR^2$ omettendo la terza componente $z'(t)$.

#v(0.8em)

*Giustificazione della formula.* Si suddivide l'intervallo $[a, b]$ in sottointervalli piccoli $[t_n, t_(n+1)]$, ai quali corrispondono sulla curva piccoli archetti $A_n$ tra $gamma(t_n)$ e $gamma(t_(n+1))$. Quando i due istanti sono molto vicini, la lunghezza dell'archetto $A_n$ è approssimata dalla lunghezza della corda vettoriale $gamma(t_(n+1)) - gamma(t_n)$. Moltiplicando e dividendo per $t_(n+1) - t_n > 0$ emerge il rapporto incrementale di $gamma$:

$ "Lungh"(A_n) approx abs(gamma(t_(n+1)) - gamma(t_n)) = abs((gamma(t_(n+1)) - gamma(t_n)) / (t_(n+1) - t_n)) (t_(n+1) - t_n) approx abs(gamma'(t_n)) (t_(n+1) - t_n) $

Sommando i contributi di tutti gli archetti e mandando il numero di suddivisioni all'infinito (con ampiezza $t_(n+1) - t_n -> 0$), la somma di Riemann converge all'integrale definito:

$ "Lungh"(gamma) = lim_(n -> oo) sum_n abs(gamma'(t_n)) (t_(n+1) - t_n) = integral_a^b abs(gamma'(t)) dif t $

*Esempio: lunghezza della circonferenza.* Per la circonferenza di raggio $R$, $gamma: [0, 2 pi] -> RR^2$ con $gamma(t) = (R cos t, R sin t)$, il vettore tangente è $gamma'(t) = (-R sin t, R cos t)$. La sua norma è costante lungo l'intero percorso:

$ abs(gamma'(t)) = sqrt((-R sin t)^2 + (R cos t)^2) = sqrt(R^2 (sin^2 t + cos^2 t)) = R $

Integrando su $[0, 2 pi]$ si ritrova esattamente la lunghezza nota della circonferenza:

$ "Lungh"(gamma) = integral_0^(2 pi) R dif t = 2 pi R $

#nota-attenzione(titolo: "Trappola d'esame — Prima specie vs lunghezza")[
  Non confondere la *curva* (funzione $gamma$) con il *sostegno* (insieme geometrico $gamma([a, b])$): la lunghezza non dipende dalla parametrizzazione scelta, purché $gamma$ sia iniettiva (o almeno percorra il sostegno una sola volta). Ricorda sempre la norma $abs(gamma'(t))$ sotto il segno di integrale!
]
