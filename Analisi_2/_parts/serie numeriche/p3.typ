#import "../../figs/_helpers.typ": fig-safe, img-flag

== Criterio del rapporto

A differenza del confronto asintotico, che richiede di costruire una successione ausiliaria $b_n$, i criteri del rapporto e della radice stabiliscono il carattere di una serie a termini positivi esaminando unicamente il termine generale $a_n$.

*Teorema (Criterio del rapporto).* Sia $sum_(n = 0)^oo a_n$ una serie a termini positivi ($a_n > 0$ per ogni $n$). Supponiamo che esista il limite del rapporto tra due termini consecutivi:

$ lim_(n -> oo) a_(n + 1) / a_n = ell in RR $

Allora valgono i tre casi seguenti:
- se $ell < 1$, la serie *converge*;
- se $ell > 1$, la serie *diverge* a $+oo$;
- se $ell = 1$, il criterio è *inconclusivo* e non fornisce alcuna informazione sul carattere della serie.

L'esistenza del limite è un'ipotesi effettiva: per successioni oscillanti il rapporto $a_(n + 1) / a_n$ può non ammettere limite. Inoltre l'ordine del rapporto è vincolante: al numeratore va $a_(n + 1)$ e al denominatore $a_n$.

*Dimostrazione.* Se $ell < 1$, si fissa $epsilon > 0$ abbastanza piccolo da garantire $ell + epsilon < 1$. Per definizione di limite, definitivamente vale $a_(n + 1) / a_n <= ell + epsilon$; poiché alterare un numero finito di termini non cambia il carattere della serie, si può supporre la disuguaglianza valida per ogni $n >= 0$, cioè $a_(n + 1) <= (ell + epsilon) a_n$. Iterando il passaggio:

$ a_1 <= (ell + epsilon) a_0, quad a_2 <= (ell + epsilon) a_1 <= (ell + epsilon)^2 a_0, quad dots, quad a_n <= a_0 (ell + epsilon)^n $

Il maggiorante $a_0 (ell + epsilon)^n$ è il termine generale di una serie geometrica di ragione $q = ell + epsilon in (0, 1)$, che converge; per il criterio del confronto converge anche $sum_(n = 0)^oo a_n$.

Se invece $ell > 1$, definitivamente si ha $a_(n + 1) / a_n >= 1$, ossia $a_(n + 1) >= a_n$. Iterando a partire da un indice fissato $n$, risulta $a_(n + k) >= a_n > 0$ per ogni $k >= 0$. I termini restano maggiori o uguali a una costante strettamente positiva, quindi $lim_(n -> oo) a_n != 0$: è violata la condizione necessaria di convergenza e la serie diverge a $+oo$.

*Esempio 1 (Serie con fattoriali).* Si studi $sum_(n = 1)^oo n^2 / n!$. Applicando il criterio del rapporto e ricordando che $(n + 1)! = (n + 1) n!$:

$ lim_(n -> oo) a_(n + 1) / a_n = lim_(n -> oo) ((n + 1)^2 / (n + 1)!) / (n^2 / n!) = lim_(n -> oo) (n + 1)^2 / ((n + 1) n!) dot n! / n^2 = lim_(n -> oo) (n + 1) / n^2 = 0 < 1 $

Poiché il limite è strettamente minore di $1$, la serie *converge*.

*Caso dubbio ($ell = 1$).* Quando $ell = 1$ il test non distingue serie convergenti da serie divergenti. Ad esempio:
- per $sum_(n = 1)^oo 1 / n^2$, che *converge*, si ha $lim_(n -> oo) a_(n + 1) / a_n = lim_(n -> oo) n^2 / (n + 1)^2 = 1$;
- per la serie armonica $sum_(n = 1)^oo 1 / n$, che *diverge*, si ottiene ugualmente $lim_(n -> oo) a_(n + 1) / a_n = lim_(n -> oo) n / (n + 1) = 1$.

== Criterio della radice

Il criterio della radice costituisce una variante del precedente che valuta il comportamento asintotico di un singolo termine $a_n$ tramite la sua radice $n$-esima.

*Teorema (Criterio della radice).* Sia $sum_(n = 0)^oo a_n$ una serie a termini positivi ($a_n > 0$ per ogni $n$) e supponiamo che esista il limite:

$ lim_(n -> oo) root(n, a_n) = ell in RR $

Allora:
- se $ell < 1$, la serie *converge*;
- se $ell > 1$, la serie *diverge* a $+oo$;
- se $ell = 1$, il criterio è *inconclusivo*.

*Dimostrazione.* Se $ell < 1$, si sceglie $epsilon > 0$ tale che $ell + epsilon < 1$. Definitivamente (e, senza perdita di generalità, per ogni $n >= 1$) vale $root(n, a_n) <= ell + epsilon$, da cui segue:

$ a_n <= (ell + epsilon)^n $

Poiché la serie geometrica $sum_(n = 1)^oo (ell + epsilon)^n$ converge avendo ragione minore di $1$, per il criterio del confronto converge anche $sum_(n = 1)^oo a_n$. Se invece $ell > 1$, definitivamente risulta $root(n, a_n) >= 1$ e quindi $a_n >= 1$: la condizione necessaria $a_n -> 0$ è violata e la serie diverge a $+oo$.

*Esempio 2 (Esponenti dipendenti da $n$).* Si consideri $sum_(n = 1)^oo (1 - 2 / n)^(n^2)$. Estraendo la radice $n$-esima (elevamento alla potenza $1 / n$) si ottiene:

$ lim_(n -> oo) root(n, a_n) = lim_(n -> oo) [(1 - 2 / n)^(n^2)]^(1 / n) = lim_(n -> oo) (1 - 2 / n)^n = e^(-2) < 1 $

Essendo $e^(-2) = 1 / e^2 < 1$, la serie *converge*. Il limite deriva dalla definizione del numero di Nepero $lim_(n -> oo) (1 + 1 / n)^n = e$ e dalla sua estensione $lim_(n -> oo) (1 + a / n)^n = e^a$ per ogni $a in RR$ (qui $a = -2$).

=== Scelta tra criterio del rapporto e della radice

La struttura algebrica di $a_n$ orienta la scelta del test più efficace:
- *Esponenti dipendenti da $n$* (es. potenze con esponente $n$ o $n^2$): è preferibile il *criterio della radice*, perché la potenza $1 / n$ riduce o elimina l'esponente semplificando il limite.
- *Fattoriali* (es. $n!$): è preferibile il *criterio del rapporto*, perché il quoziente $a_(n + 1) / a_n$ elimina i fattoriali tramite $(n + 1)! = (n + 1) n!$, evitando stime asintotiche più complesse come la formula di Stirling per $root(n, n!)$.

== Criterio integrale (o di Maclaurin)

Una successione a termini positivi $(a_n)_(n >= 1)$ può essere interpretata come una funzione $f: NN -> RR$ tale che $f(n) = a_n$, ovvero come la *restrizione ai numeri naturali* di una funzione reale continua definita su $[1, +oo)$.

*Successione come restrizione.* La funzione continua $f(x) = 1 / x^2$ definita su $[1, +oo)$, valutata esclusivamente sugli interi $n = 1, 2, 3, dots$, genera la successione $a_n = f(n) = 1 / n^2$. Analogamente, $a_n = (1 - 2 / n)^(n^2)$ è la restrizione di $f(x) = (1 - 2 / x)^(x^2)$. Questa corrispondenza lega la somma discreta della serie all'integrale improprio della funzione su $[1, +oo)$.

*Teorema (Criterio integrale o di Maclaurin).* Sia $f: [1, +oo) -> RR$ una funzione *continua*, *positiva* e *decrescente*, e si ponga $a_n = f(n)$ per $n >= 1$. Allora la serie $sum_(n = 1)^oo a_n$ e l'integrale improprio $integral_1^(+oo) f(x) dif x$ hanno *lo stesso carattere*: o convergono entrambi, oppure divergono entrambi a $+oo$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Dimostrazione geometrica.* Su ogni intervallo $[n, n + 1]$ di base unitaria, la decrescenza di $f$ implica $a_(n + 1) <= f(x) <= a_n$. Il rettangolo inscritto $R$ ha area $(n + 1 - n) a_(n + 1) = a_(n + 1)$, mentre il rettangolo circoscritto $R'$ ha area $a_n$. L'area sottesa al grafico di $f$ su $[n, n + 1]$ resta dunque compresa tra le due:
    $ a_(n + 1) <= integral_n^(n + 1) f(x) dif x <= a_n quad forall n >= 1 $
  ],
  [
    #img-flag("appunti_an2-c8-p3-02", pagina: 13, src: "page_12_image_1.jpg", kind: "diagram", desc: "Schema geometrico della dimostrazione del criterio integrale su [n, n + 1]: assi x e y, curva positiva e decrescente y = f(x) con valori agli estremi f(n) = a_n e f(n + 1) = a_(n + 1), rettangolo inscritto R di base [n, n + 1] e altezza a_(n + 1), regione sottesa a f(x) su [n, n + 1] di area integral_n^(n + 1) f(x) dx, e rettangolo circoscritto R' di base [n, n + 1] e altezza a_n, a illustrare a_(n + 1) <= integral_n^(n + 1) f(x) dx <= a_n.")
  ],
)

#v(0.8em)

Sommando la stima su tutti gli intervalli per $n$ da $1$ a $+oo$:

$ sum_(n = 1)^oo a_(n + 1) <= sum_(n = 1)^oo integral_n^(n + 1) f(x) dif x <= sum_(n = 1)^oo a_n $

Poiché la prima serie vale $a_2 + a_3 + dots = sum_(n = 1)^oo a_n - a_1$ e la somma degli integrali su intervalli adiacenti coincide con l'integrale su $[1, +oo)$, segue la doppia disuguaglianza:

$ sum_(n = 1)^oo a_n - a_1 <= integral_1^(+oo) f(x) dif x <= sum_(n = 1)^oo a_n $

Se la serie converge, la seconda disuguaglianza limita superiormente l'integrale assicurandone la convergenza; se la serie diverge a $+oo$, la prima disuguaglianza forza anche l'integrale a divergere (poiché $+oo - a_1 = +oo$), e viceversa.

*Esempio 3 (Convergenza con logaritmi).* Si studi $sum_(n = 2)^oo 1 / (n log n)$. Il confronto con $1 / n$ è inconclusivo perché $1 / (n log n) < 1 / n$ e la serie armonica diverge. La funzione $f(x) = 1 / (x log x)$ è continua, positiva e decrescente su $[2, +oo)$ con $f(n) = a_n$; applicando il criterio integrale (a partire da $2$) si calcola l'integrale improprio:

$ integral_2^(+oo) 1 / (x log x) dif x = lim_(R -> +oo) integral_2^R 1 / (x log x) dif x = lim_(R -> +oo) [log(log x)]_2^R = lim_(R -> +oo) (log(log R) - log(log 2)) = +oo $

Poiché l'integrale diverge a $+oo$, anche la serie $sum_(n = 2)^oo 1 / (n log n)$ *diverge*.

=== Serie armonica generalizzata

L'applicazione teorica principale del criterio integrale riguarda le serie campione del tipo $sum_(n = 1)^oo 1 / n^alpha$ con $alpha > 0$ (per $alpha <= 0$ il termine generale non tende a $0$ e la serie diverge banalmente). Su $[1, +oo)$ la funzione $f(x) = 1 / x^alpha$ è continua, positiva e decrescente; ricordando dall'Analisi 1 che:

$ integral_1^(+oo) 1 / x^alpha dif x quad cases("converge" & "se" alpha > 1, "diverge a" +oo & "se" alpha <= 1) $

dal criterio integrale discende immediatamente il carattere della *serie armonica generalizzata*:

$ sum_(n = 1)^oo 1 / n^alpha quad cases("converge" & "se" alpha > 1, "diverge a" +oo & "se" alpha <= 1) $

Si ritrovano come casi particolari la serie armonica ($alpha = 1$, divergente) e la serie $sum_(n = 1)^oo 1 / n^2$ ($alpha = 2$, convergente). Questo risultato fornisce la famiglia standard di confronto asintotico: se $a_n tilde.op 1 / n^alpha$ per $n -> oo$, la serie $sum a_n$ converge se $alpha > 1$ e diverge se $alpha <= 1$.
