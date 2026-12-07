#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi svolti su sostituzioni e sviluppi di Taylor

=== Serie per sostituzione razionale

Determinare l'insieme di convergenza della serie di funzioni:

$ sum_(n=1)^oo (n^2 6^n + n 3^n) / (2 + 16 x^2)^n $

Riscriviamo il termine generale evidenziando la potenza di una funzione di $x$: il fattore $(2 + 16 x^2)^(-n)$ equivale a $(1 / (2 + 16 x^2))^n$. Ponendo $t = 1 / (2 + 16 x^2)$, la serie diventa una serie di potenze in $t$:

$ sum_(n=1)^oo (n^2 6^n + n 3^n) t^n $

*1. Raggio di convergenza in $t$.* Applichiamo il criterio della radice raccogliendo il termine dominante $6^n$:

$ lim_(n -> oo) root(n, n^2 6^n + n 3^n) = lim_(n -> oo) 6 root(n, n^2 + n / 2^n) = 6 $

poiché $n / 2^n -> 0$ e $root(n, n^2) -> 1$ per $n -> oo$. Il raggio di convergenza rispetto a $t$ è quindi $R = 1 / 6$: la serie converge assolutamente per $t in (-1 / 6, 1 / 6)$ e non converge per $abs(t) > 1 / 6$.

*2. Analisi degli estremi $t = plus.minus 1 / 6$.*
- *Caso $t = 1 / 6$.* Sostituendo nella serie in $t$ e semplificando $6^n$, si ottiene:

  $ sum_(n=1)^oo (n^2 6^n + n 3^n) / 6^n = sum_(n=1)^oo (n^2 + n / 2^n) $

  La serie diverge a $+oo$, perché $n^2 + n / 2^n >= n^2$ (o perché il termine generale tende a $+oo != 0$).
- *Caso $t = -1 / 6$.* Si ottiene la serie a segni alterni:

  $ sum_(n=1)^oo (-1)^n (n^2 + n / 2^n) $

  Il termine generale non tende a $0$ per $n -> oo$ (oscilla con modulo divergente), dunque la serie non converge.

L'insieme di convergenza nella variabile ausiliaria è pertanto l'intervallo aperto $-1 / 6 < t < 1 / 6$.

*3. Ritorno alla variabile $x$.* Sostituiamo $t = 1 / (2 + 16 x^2)$ nella condizione trovata:

$ - 1 / 6 < 1 / (2 + 16 x^2) < 1 / 6 $

La disuguaglianza di sinistra è sempre verificata per ogni $x in RR$, poiché $1 / (2 + 16 x^2) > 0 > -1 / 6$, e non impone alcun vincolo su $x$. Resta da risolvere la disuguaglianza di destra, moltiplicando per i denominatori positivi:

$ 1 / (2 + 16 x^2) < 1 / 6 <==> 6 < 2 + 16 x^2 <==> 16 x^2 > 4 <==> x^2 > 1 / 4 <==> abs(x) > 1 / 2 $

L'insieme di convergenza rispetto a $x$ è dunque l'unione di due semirette aperte:

$ (-oo, -1 / 2) union (1 / 2, +oo) $

A differenza delle serie di potenze in $x$ (il cui insieme di convergenza è sempre un singolo intervallo), qui la convergenza avviene all'esterno dell'intervallo $[-1 / 2, 1 / 2]$ perché la serie è espressa in potenze della funzione non lineare $f(x) = 1 / (2 + 16 x^2)$.

#tag-esame("Esami 2018–2024")

=== Sviluppo logaritmico centrato in $x_0 = 0$

Sviluppare in serie di Taylor centrata in $x_0 = 0$ la funzione $f(x) = log((2 + 4x) / (3 + 3x))$.

Applicando le proprietà dei logaritmi e raccogliendo le costanti per far comparire l'addendo $1$, si ottiene:

$ f(x) &= log(2 + 4x) - log(3 + 3x) = log(2(1 + 2x)) - log(3(1 + x)) \
&= log 2 + log(1 + 2x) - log 3 - log(1 + x) \
&= log(2 / 3) + log(1 + 2x) - log(1 + x) $

Sostituendo $t = 2x$ nel primo sviluppo (valido per $abs(2x) < 1$, ossia $abs(x) < 1 / 2$) e $t = x$ nel secondo (valido per $abs(x) < 1$), risulta:

$ f(x) = log(2 / 3) + sum_(n=1)^oo (-1)^(n+1) (2x)^n / n - sum_(n=1)^oo (-1)^(n+1) x^n / n = log(2 / 3) + sum_(n=1)^oo ((-1)^(n+1) (2^n - 1)) / n x^n $

Il termine noto $a_0 = log(2 / 3)$ rimane isolato all'esterno della sommatoria perché non segue la formula generale dei coefficienti $a_n$ per $n >= 1$. Lo sviluppo vale sull'intersezione dei due intervalli, ossia per $abs(x) < 1 / 2$ ($R = 1 / 2$).

#v(0.6em)

=== Fattorizzazione nell'argomento del logaritmo

Sviluppare in serie di Taylor centrata in $x_0 = 0$ la funzione $f(x) = log(x^2 + 3x + 2)$ e determinarne il *raggio di convergenza*.

*Errore da evitare.* Raccogliendo direttamente $2$ nell'argomento si otterrebbe $log 2 + log(1 + x^2 / 2 + 3x / 2)$. Anche se $t = x^2 / 2 + 3x / 2 -> 0$ per $x -> 0$, la sostituzione nella serie del logaritmo produrrebbe potenze $(x^2 / 2 + 3x / 2)^n$, impedendo di leggere esplicitamente i coefficienti $a_n$ di $x^n$.

*Procedimento tramite fattorizzazione.* Risolviamo $x^2 + 3x + 2 = 0$:

$ x = (-3 plus.minus sqrt(9 - 8)) / 2 = (-3 plus.minus 1) / 2 ==> x_1 = -2, quad x_2 = -1 $

Il polinomio si fattorizza come $(x + 2)(x + 1)$; spezzando il logaritmo del prodotto e raccogliendo $2$ nel primo fattore si ottiene:

$ f(x) &= log((x + 2)(x + 1)) = log(x + 2) + log(x + 1) \
&= log(2(1 + x / 2)) + log(1 + x) = log 2 + log(1 + x / 2) + log(1 + x) $

Applicando lo sviluppo noto di $log(1 + t)$ con $t = x / 2$ e $t = x$ e riunendo le due serie per $n >= 1$:

$ f(x) = log 2 + sum_(n=1)^oo (-1)^(n+1) / n (x / 2)^n + sum_(n=1)^oo (-1)^(n+1) x^n / n = log 2 + sum_(n=1)^oo (-1)^(n+1) / n (1 / 2^n + 1) x^n $

*Raggio di convergenza.* Lo sviluppo di $log(1 + t)$ ha raggio $1$ ($abs(t) < 1$). Le due sostituzioni richiedono rispettivamente $abs(x) < 1$ (per $t = x$) e $abs(x / 2) < 1 <==> abs(x) < 2$ (per $t = x / 2$). Poiché entrambe devono valere simultaneamente, si considera l'intersezione $abs(x) < 1$, da cui *raggio di convergenza $R = 1$*.

#tag-esame("Esami 2019–2024")

=== Sviluppo logaritmico centrato in $x_0 = 1$

Sviluppare in serie di Taylor centrata in $x_0 = 1$ la funzione $f(x) = log(sqrt(x) / (4 - x))$.

Ponendo $t = x - 1$, ossia $x = t + 1$, la funzione si riscrive in funzione di $t$:

$ f(x) = log(sqrt(t + 1) / (4 - (t + 1))) = log(sqrt(t + 1) / (3 - t)) = 1 / 2 log(1 + t) - log(3 - t) $

Mettendo in evidenza $3$ nel secondo logaritmo per far comparire $1 - t / 3$:

$ f(x) = 1 / 2 log(1 + t) - log(3(1 - t / 3)) = -log 3 + 1 / 2 log(1 + t) - log(1 - t / 3) $

Applichiamo lo sviluppo di $log(1 + u)$ con $u = t$ nel primo logaritmo e $u = -t / 3$ nel secondo; poiché $(-1)^(n+1) (-t / 3)^n = (-1)^(2n+1) t^n / 3^n = - t^n / 3^n$, il segno negativo esterno rende positivi tutti i termini della seconda serie:

$ f(x) &= -log 3 + 1 / 2 sum_(n=1)^oo (-1)^(n+1) t^n / n - sum_(n=1)^oo (-1)^(n+1) / n (- t / 3)^n \
&= -log 3 + sum_(n=1)^oo (-1)^(n+1) t^n / (2n) + sum_(n=1)^oo t^n / (n 3^n) = -log 3 + sum_(n=1)^oo ((-1)^(n+1) / (2n) + 1 / (n 3^n)) t^n $

Risostituendo $t = x - 1$ si ottiene lo sviluppo cercato (valido sull'intersezione di $abs(t) < 1$ e $abs(t / 3) < 1$, ossia $abs(x - 1) < 1$):

$ log(sqrt(x) / (4 - x)) = -log 3 + sum_(n=1)^oo ((-1)^(n+1) / (2n) + 1 / (n 3^n)) (x - 1)^n $

=== Sviluppo razionale in $x_0 = -1$ con fratti semplici

Sviluppare in serie di Taylor centrata in $x_0 = -1$ la funzione $f(x) = 1 / (x^2 - 5x + 6)$ e determinare l'*intervallo di convergenza*.

*1. Cambio di variabile.* Poiché il centro è $x_0 = -1$, cerchiamo potenze di $x + 1$. Poniamo $t = x + 1$, cioè $x = t - 1$:

$ f(x) = 1 / ((t - 1)^2 - 5(t - 1) + 6) = 1 / (t^2 - 2t + 1 - 5t + 5 + 6) = 1 / (t^2 - 7t + 12) $

*2. Scomposizione in fratti semplici.* Troviamo le radici del denominatore $t^2 - 7t + 12 = 0$:

$ t = (7 plus.minus sqrt(49 - 48)) / 2 = (7 plus.minus 1) / 2 ==> t_1 = 4, quad t_2 = 3 $

Fattorizzando $t^2 - 7t + 12 = (t - 4)(t - 3)$, cerchiamo due costanti $A, B in RR$ tali che:

$ 1 / ((t - 4)(t - 3)) = A / (t - 4) + B / (t - 3) = ((A + B) t - 3A - 4B) / ((t - 4)(t - 3)) $

Uguagliando i polinomi a numeratore per ogni $t$:

$ cases(A + B = 0, -3A - 4B = 1) ==> cases(A = -B, 3B - 4B = 1) ==> B = -1, quad A = 1 $

Riscriviamo quindi la funzione in forma adatta alla serie geometrica:

$ 1 / (t^2 - 7t + 12) = 1 / (t - 4) - 1 / (t - 3) = 1 / (3 - t) - 1 / (4 - t) = 1 / 3 dot 1 / (1 - t / 3) - 1 / 4 dot 1 / (1 - t / 4) $

*3. Sviluppo e ritorno a $x$.* Applicando $1 / (1 - q) = sum_(n=0)^oo q^n$ con $q = t / 3$ e $q = t / 4$:

$ 1 / (t^2 - 7t + 12) = 1 / 3 sum_(n=0)^oo (t / 3)^n - 1 / 4 sum_(n=0)^oo (t / 4)^n = sum_(n=0)^oo (1 / 3^(n+1) - 1 / 4^(n+1)) t^n $

Sostituendo $t = x + 1$ si ricava la serie di Taylor centrata in $x_0 = -1$:

$ 1 / (x^2 - 5x + 6) = sum_(n=0)^oo (1 / 3^(n+1) - 1 / 4^(n+1)) (x + 1)^n $

*4. Raggio e intervallo di convergenza.* Le due serie geometriche convergono rispettivamente per $abs(t / 3) < 1$ ($abs(t) < 3$) e $abs(t / 4) < 1$ ($abs(t) < 4$). L'intersezione è $abs(t) < 3$, quindi il raggio è $R = 3$. In termini di $x$ risulta $abs(x + 1) < 3$, cioè $-4 < x < 2$: lo sviluppo vale nell'intervallo aperto $(-4, 2)$, *centrato in $x_0 = -1$*.

#tag-esame("Esami 2022–2025")

#ponte[Dalle somme infinite di potenze $(x - x_0)^n$ si passa nel Capitolo 10 alle somme trigonometriche di seni e coseni: le *serie di Fourier*.]
