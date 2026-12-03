#import "../../figs/_helpers.typ": fig-safe, img-flag

Nella prima parte sono stati ricavati i *coefficienti di Fourier* $a_0$, $a_n$, $b_n$ associati a una funzione $f$ $2 pi$-periodica e integrabile su $[-pi, pi]$. Sapere quale forma debbano avere i coefficienti non chiarisce però in che senso la serie converga a $f$: per formulare risultati di convergenza occorre definire come misurare la grandezza di una funzione e la distanza tra funzioni mediante il concetto di *norma*.

== Richiami sulle norme di vettori

Una *norma* è una quantità scalare non negativa che misura quanto è grande un oggetto matematico (vettore o funzione). La norma della differenza tra due oggetti, $u - v$, rappresenta la *distanza* tra di essi.

*Norma euclidea in $RR^2$.* Dato un vettore $arrow(v) = (x, y) in RR^2$, la sua *norma euclidea* coincide con la distanza dall'origine data dal teorema di Pitagora:

$ abs(arrow(v)) = (x^2 + y^2)^(1/2) = sqrt(x^2 + y^2) $

Dati due vettori $arrow(u)$ e $arrow(v)$, la quantità $abs(arrow(u) - arrow(v))$ misura la distanza geometrica ordinaria tra i rispettivi punti nel piano.

La norma euclidea non è l'unica possibile: la scelta di una norma dipende dalla grandezza fisica o geometrica che si vuole quantificare. In $RR^2$ si definiscono, tra le infinite possibili, anche la *norma $1$* e la *norma infinito*:

$ abs(arrow(v))_1 = abs(x) + abs(y), quad abs(arrow(v))_infinity = max { abs(x), abs(y) } $

*Norma di Manhattan.* La norma $abs(arrow(v))_1$ misura il percorso lungo una griglia stradale ortogonale (come i viali nord-sud ed est-ovest di Manhattan) dall'origine $(0, 0)$ al punto $(x, y)$. Nel primo quadrante vale $abs(arrow(v))_1 = x + y$, poiché non ci si può muovere in linea d'aria attraverso gli edifici.

*Distanze non euclidee.* I vincoli operativi possono ribaltare l'ordinamento delle distanze. Immaginando di poter viaggiare solo in aereo e in assenza di un volo diretto Torino–Milano, per raggiungere Milano ($M$) da Torino ($T$) occorre fare scalo a Roma ($R$): rispetto a questo criterio di spostamento, Roma risulta più vicina a Torino di quanto non lo sia Milano.

== Norme di funzioni

Per studiare le serie di Fourier si considerano funzioni $f: [-pi, pi] -> RR$ integrabili. Come per i vettori, esistono infiniti modi di definirne la norma e la distanza; i due casi principali sono la *norma infinito* e la *norma quadratica*.

=== Norma infinito (o del massimo)

La *norma infinito* (o *norma del massimo*) associa a $f$ il massimo valore raggiunto dal suo modulo sull'intervallo $[-pi, pi]$:

$ norm(f)_infinity = max_(x in [-pi, pi]) abs(f(x)) $

Geometricamente individua il picco verticale più alto di $abs(f)$ su tutto il periodo, rilevando quindi il comportamento estremo della funzione anche in un singolo punto.

La corrispondente *distanza tra due funzioni* $f$ e $g$ in norma infinito misura il massimo scarto verticale tra i rispettivi grafici su $[-pi, pi]$:

$ norm(f - g)_infinity = max_(x in [-pi, pi]) abs(f(x) - g(x)) $

Due funzioni sono vicine secondo $norm(dot)_infinity$ soltanto se restano uniformemente prossime in ogni punto dell'intervallo.

=== Norma quadratica

*Definizione.* Sia $f: [-pi, pi] -> RR$ integrabile. Si chiama *norma quadratica* di $f$ la quantità:

$ norm(f)_2 = ( integral_(-pi)^pi abs(f(x))^2 dif x )^(1/2) $

L'integrale $integral_(-pi)^pi abs(f(x))^2 dif x$ misura l'area compresa tra il grafico di $f(x)^2$ e l'asse delle ascisse. Dividendo per l'ampiezza $2 pi$ dell'intervallo si ottiene la media integrale $1 / (2 pi) integral_(-pi)^pi abs(f(x))^2 dif x$: a meno di fattori costanti, $norm(f)_2$ quantifica dunque un andamento *medio* della funzione su $[-pi, pi]$, anziché il suo valore estremo.

=== Confronto tra norma quadratica e norma infinito

A differenza di $norm(f)_infinity$, la norma quadratica $norm(f)_2$ *non rileva picchi molto concentrati* di $f$, poiché un sottointervallo di ampiezza trascurabile contribuisce in modo minimo al valore dell'integrale.

*Esempio.* Consideriamo su $[-pi, pi]$ la funzione costante a tratti che concentra un picco elevato su un intervallo minuscolo:

$ f(x) = cases(100 & "se " x in [0, 10^(-8)], 0 & "se " x in [-pi, pi] without [0, 10^(-8)]) $

Valutiamo la grandezza di $f$ con entrambe le norme:

$ norm(f)_infinity = max_(x in [-pi, pi]) abs(f(x)) = 100 $

$ norm(f)_2 = ( integral_(-pi)^pi abs(f(x))^2 dif x )^(1/2) = ( integral_0^(10^(-8)) 10^4 dif x )^(1/2) = (10^4 dot 10^(-8))^(1/2) = 1 / 100 $

La stessa funzione risulta grande secondo $norm(dot)_infinity$ ($100$) e piccolissima secondo $norm(dot)_2$ ($10^(-2)$). Come accade confrontando il voto massimo ottenuto in un singolo esame con la media complessiva dei voti, la norma infinito isola il picco puntuale, mentre la norma quadratica riassume il comportamento globale sull'intero periodo.

== Migliore approssimazione in norma quadratica

*Teorema (proprietà di migliore approssimazione).* Sia $f$ una funzione $2 pi$-periodica e integrabile su $[-pi, pi]$, e sia $S_N$ la ridotta $N$-esima della sua serie di Fourier:

$ S_N (x) = a_0 + sum_(n=1)^N (a_n cos(n x) + b_n sin(n x)) $

dove $a_0, a_n, b_n$ sono i coefficienti di Fourier di $f$. Allora vale la disuguaglianza:

$ norm(f - S_N)_2 <= norm(f - Q)_2 quad forall Q " polinomio trigonometrico di grado " <= N $

Il risultato ammette tre letture equivalenti:
- *Migliore approssimazione:* tra tutti i polinomi trigonometrici di grado $<= N$, $S_N$ è quello che meglio approssima $f$ in norma quadratica.
- *Distanza minima:* nella metrica indotta da $norm(dot)_2$, $S_N$ è il polinomio trigonometrico di grado $<= N$ più vicino a $f$.
- *Proprietà di minimo:* al variare di $Q$ tra i polinomi trigonometrici di grado $<= N$, lo scarto quadratico $norm(f - Q)_2$ raggiunge il proprio minimo esattamente quando $Q = S_N$.

== Calcolo di $norm(f - S_N)_2^2$ e conseguenze

Per dedurre le conseguenze fondamentali della teoria, calcoliamo esplicitamente il quadrato della distanza in norma quadratica tra $f$ e la ridotta $S_N$:

$ norm(f - S_N)_2^2 &= integral_(-pi)^pi abs(f(x) - S_N (x))^2 dif x \
&= integral_(-pi)^pi abs(f(x))^2 dif x + integral_(-pi)^pi abs(S_N (x))^2 dif x - 2 integral_(-pi)^pi f(x) S_N (x) dif x $

Il primo integrale coincide con $norm(f)_2^2$; calcoliamo separatamente gli altri due sfruttando le relazioni di ortogonalità e le formule dei coefficienti di Fourier ricavate nella prima parte.

*1. Calcolo di $integral_(-pi)^pi abs(S_N (x))^2 dif x$.* Sostituendo l'espressione esplicita di $S_N (x)$ e sviluppando il quadrato della somma finita si ottiene:

$ integral_(-pi)^pi abs(S_N (x))^2 dif x = integral_(-pi)^pi a_0^2 dif x + sum_(n=1)^N ( a_n^2 integral_(-pi)^pi cos^2(n x) dif x + b_n^2 integral_(-pi)^pi sin^2(n x) dif x ) + "doppi prodotti" $

Per le relazioni di ortogonalità su $[-pi, pi]$, tutti gli integrali dei doppi prodotti ($a_0 cos(n x)$, $a_0 sin(n x)$, $cos(n x) cos(k x)$ e $sin(n x) sin(k x)$ con $n != k$, $cos(n x) sin(k x)$) sono nulli. Restano soltanto $integral_(-pi)^pi a_0^2 dif x = 2 pi a_0^2$ e $integral_(-pi)^pi cos^2(n x) dif x = integral_(-pi)^pi sin^2(n x) dif x = pi$, da cui:

$ integral_(-pi)^pi abs(S_N (x))^2 dif x = 2 pi a_0^2 + pi sum_(n=1)^N (a_n^2 + b_n^2) $

*2. Calcolo di $integral_(-pi)^pi f(x) S_N (x) dif x$.* Sfruttando la linearità dell'integrale si ha:

$ integral_(-pi)^pi f(x) S_N (x) dif x = a_0 integral_(-pi)^pi f(x) dif x + sum_(n=1)^N ( a_n integral_(-pi)^pi f(x) cos(n x) dif x + b_n integral_(-pi)^pi f(x) sin(n x) dif x ) $

Dalle definizioni dei coefficienti di Fourier seguono $integral_(-pi)^pi f(x) dif x = 2 pi a_0$, $integral_(-pi)^pi f(x) cos(n x) dif x = pi a_n$ e $integral_(-pi)^pi f(x) sin(n x) dif x = pi b_n$. Sostituendo si trova il medesimo risultato:

$ integral_(-pi)^pi f(x) S_N (x) dif x = 2 pi a_0^2 + pi sum_(n=1)^N (a_n^2 + b_n^2) $

*3. Identità risultante.* Ricombinando i tre contributi nella formula di partenza si ottiene:

$ norm(f - S_N)_2^2 = norm(f)_2^2 + (2 pi a_0^2 + pi sum_(n=1)^N (a_n^2 + b_n^2)) - 2 (2 pi a_0^2 + pi sum_(n=1)^N (a_n^2 + b_n^2)) = norm(f)_2^2 - 2 pi a_0^2 - pi sum_(n=1)^N (a_n^2 + b_n^2) $

Riordinando i termini si ricava l'identità fondamentale valida per ogni $N >= 1$:

$ 2 pi a_0^2 + pi sum_(n=1)^N (a_n^2 + b_n^2) = norm(f)_2^2 - norm(f - S_N)_2^2 $

=== Convergenza della serie dei quadrati dei coefficienti

Dall'identità precedente discende, senza alcuna ipotesi aggiuntiva oltre alla $2 pi$-periodicità e all'integrabilità di $f$ su $[-pi, pi]$, che la serie numerica:

$ sum_(n=1)^infinity (a_n^2 + b_n^2) $

*converge* sempre.

*Dimostrazione.* Indichiamo con $C_N = sum_(n=1)^N (a_n^2 + b_n^2)$ la somma parziale $N$-esima. Poiché ogni addendo $a_n^2 + b_n^2$ è non negativo, la successione $(C_N)$ è *crescente* ($C_(N+1) >= C_N$). Inoltre, trascurando i termini non negativi $2 pi a_0^2$ e $norm(f - S_N)_2^2$ nell'identità precedente, vale la maggiorazione uniforme:

$ pi C_N <= 2 pi a_0^2 + pi C_N = norm(f)_2^2 - norm(f - S_N)_2^2 <= norm(f)_2^2 quad ==> quad C_N <= 1 / pi norm(f)_2^2 quad forall N >= 1 $

Essendo crescente e superiormente limitata da una costante indipendente da $N$, la successione $(C_N)$ converge a un limite finito, provando la convergenza della serie. Nelle applicazioni fisiche e dei segnali, $a_n^2 + b_n^2$ è proporzionale all'energia dell'$n$-esima armonica elementare: la serie delle energie delle componenti armoniche converge quindi sempre.

=== Lemma di Riemann-Lebesgue

Poiché la serie $sum_(n=1)^infinity (a_n^2 + b_n^2)$ converge, per la condizione necessaria di convergenza il suo termine generale tende a zero:

$ a_n^2 + b_n^2 -> 0 quad (n -> infinity) quad ==> quad a_n -> 0 " e " b_n -> 0 quad (n -> infinity) $

Esplicitando i coefficienti di Fourier si ottiene il *lemma di Riemann-Lebesgue*: per ogni funzione $f$ $2 pi$-periodica e integrabile su $[-pi, pi]$, vale:

$ lim_(n -> infinity) integral_(-pi)^pi f(x) cos(n x) dif x = 0, quad lim_(n -> infinity) integral_(-pi)^pi f(x) sin(n x) dif x = 0 $

*Effetto di cancellazione delle aree.* Il significato geometrico del lemma emerge osservando il prodotto tra $f(x)$ e l'onda oscillante $cos(n x)$, il cui grafico resta compreso tra gli inviluppi $plus.minus f(x)$.

Per $n = 1$, la funzione $f(x) cos x$ presenta poche oscillazioni su $[-pi, pi]$: le aree positive e negative comprese tra il grafico e l'asse $x$ non si compensano e l'integrale risulta in generale diverso da zero.

Al crescere di $n$ ($n -> infinity$), il fattore $cos(n x)$ oscilla sempre più rapidamente tra gli inviluppi $plus.minus f(x)$: le regioni positive e negative adiacenti diventano strette e quasi uguali in valore assoluto, cancellandosi a vicenda fino ad annullare l'integrale al limite.

== Convergenza in norma quadratica

*Teorema (convergenza in norma quadratica).* Sia $f$ una funzione $2 pi$-periodica e integrabile su $[-pi, pi]$. Allora la serie di Fourier di $f$ *converge a $f$ in norma quadratica*, ossia:

$ lim_(N -> infinity) norm(f - S_N)_2 = 0 $

Esplicitando la definizione di norma quadratica (o equivalentemente il suo quadrato), il teorema afferma che:

$ lim_(N -> infinity) integral_(-pi)^pi abs(f(x) - S_N (x))^2 dif x = 0 $

Le uniche ipotesi richieste sono la $2 pi$-periodicità e l'integrabilità di $f$ su $[-pi, pi]$, cioè le condizioni minime indispensabili per definire i coefficienti di Fourier. La quantità numerica $norm(f - S_N)_2$ misura la distanza media tra $f$ e la sua ridotta $S_N$ e si annulla al crescere di $N$ per qualunque funzione integrabile, anche discontinua.

*Confronto con la norma infinito e significato fisico.* Se si misura invece lo scarto tra $f$ e $S_N$ mediante la norma del massimo,

$ norm(f - S_N)_infinity = max_(x in [-pi, pi]) abs(f(x) - S_N (x)) $

tale distanza *in generale non tende a zero* per $N -> infinity$. La norma quadratica costituisce quindi l'ambiente naturale per le serie di Fourier, sia perché garantisce la convergenza delle ridotte $S_N$ a $f$, sia perché nelle applicazioni $norm(f)_2^2$ misura l'energia totale del segnale: lo scarto energetico tra $f$ e la sovrapposizione finita di armoniche $S_N$ si riduce a zero al limite.
