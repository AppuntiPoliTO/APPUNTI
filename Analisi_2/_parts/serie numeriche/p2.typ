#import "../../figs/_helpers.typ": fig-safe, img-flag

== Serie telescopiche e proprietà algebriche

Oltre alla serie geometrica, un secondo caso in cui la somma ridotta $S_N$ ammette un'espressione compatta è costituito dalle *serie telescopiche*.

=== Serie telescopiche

Una serie $sum_(n = 0)^oo a_n$ si dice *telescopica* se il suo termine generale può essere riscritto come differenza di due termini consecutivi di una successione ausiliaria $b_n$:

$ a_n = b_(n + 1) - b_n quad "oppure" quad a_n = b_n - b_(n + 1) $

Nel primo caso, esplicitando la somma ridotta $N$-esima, tutti i termini intermedi si elidono a coppie:

$ S_N = sum_(n = 0)^N (b_(n + 1) - b_n) = (b_1 - b_0) + (b_2 - b_1) + dots + (b_(N + 1) - b_N) = b_(N + 1) - b_0 $

Passando al limite per $N -> oo$, lo studio della serie si riduce al calcolo del limite della successione nota $b_n$:

$ lim_(N -> oo) S_N = lim_(N -> oo) b_(N + 1) - b_0 $

*Esempio (Serie di Mengoli).* Si studi il carattere e si calcoli la somma della serie:

$ sum_(n = 1)^oo 1 / (n (n + 1)) = 1 / (1 dot 2) + 1 / (2 dot 3) + 1 / (3 dot 4) + dots $

Scomponendo il termine generale per fratti semplici si riconosce la struttura $a_n = b_n - b_(n + 1)$ con $b_n = 1 / n$:

$ 1 / (n (n + 1)) = 1 / n - 1 / (n + 1) $

Calcolando la somma parziale $S_N$, i termini interni si cancellano lasciando soltanto il primo e l'ultimo addendo:

$ S_N = sum_(n = 1)^N (1 / n - 1 / (n + 1)) = (1 - 1 / 2) + (1 / 2 - 1 / 3) + dots + (1 / N - 1 / (N + 1)) = 1 - 1 / (N + 1) $

Poiché $lim_(N -> oo) S_N = lim_(N -> oo) (1 - 1 / (N + 1)) = 1$, la serie di Mengoli *converge* e ha somma uguale a $1$.

=== Linearità delle serie convergenti

Le operazioni elementari di somma e moltiplicazione per uno scalare si estendono alle serie sotto precise ipotesi di convergenza:

- *Somma di due serie convergenti.* Se $sum_(n = 0)^oo a_n$ e $sum_(n = 0)^oo b_n$ convergono, la serie somma converge alla somma dei rispettivi valori:
  $ sum_(n = 0)^oo a_n + sum_(n = 0)^oo b_n = sum_(n = 0)^oo (a_n + b_n) $
  L'ipotesi di convergenza evita forme indeterminate del tipo $+oo - oo$ quando si sommano serie divergenti di segno opposto.
- *Prodotto per uno scalare.* Per ogni costante $lambda in RR$ (con $lambda != 0$), moltiplicare tutti i termini per $lambda$ equivale a moltiplicare la serie per $lambda$, estendendo la proprietà distributiva alle somme infinite:
  $ lambda sum_(n = 0)^oo a_n = sum_(n = 0)^oo lambda a_n $

== Serie a termini positivi

Una serie $sum_(n = 0)^oo a_n$ si dice *a termini positivi* se $a_n > 0$ per ogni $n$ (o definitivamente). Questa classe di serie presenta un comportamento molto più regolare rispetto al caso generale.

*Teorema (Alternativa convergenza-divergenza).* Una serie a termini positivi *o converge oppure diverge a $+oo$*; non può in alcun caso oscillare né divergere a $-oo$.

*Dimostrazione.* Poiché $a_(N + 1) > 0$, la successione delle somme ridotte soddisfa $S_(N + 1) = S_N + a_(N + 1) > S_N$ per ogni $N$, risultando strettamente crescente. Per il teorema di monotonia, $lim_(N -> oo) S_N$ esiste sempre ed è finito (serie convergente) oppure uguale a $+oo$ (serie divergente).

Per stabilire il carattere di una serie a termini positivi senza calcolare $S_N$, si ricorre ai *criteri di convergenza*, che deducono il comportamento della serie direttamente dalle proprietà del termine generale $a_n$.

== Criterio del confronto

Il *criterio del confronto* permette di determinare il carattere di una serie a termini positivi confrontandone il termine generale con quello di una serie nota.

*Teorema (Criterio del confronto).* Date due serie a termini positivi $sum a_n$ e $sum b_n$ tali che $a_n <= b_n$ per ogni $n$ (oppure definitivamente):
1. se $sum b_n$ converge, allora converge anche $sum a_n$;
2. se $sum a_n$ diverge, allora diverge anche $sum b_n$.

*Dimostrazione.* Dette $S_N = sum_(n = 0)^N a_n$ e $T_N = sum_(n = 0)^N b_n$ le rispettive somme parziali, dalla disuguaglianza $a_n <= b_n$ segue $S_N <= T_N$ definitivamente. Poiché $S_N$ e $T_N$ sono successioni crescenti, entrambi i limiti esistono e conservano la disuguaglianza:

$ sum_(n = 0)^oo a_n = lim_(N -> oo) S_N <= lim_(N -> oo) T_N = sum_(n = 0)^oo b_n $

Se la serie maggiorante $sum b_n$ ha somma finita, anche $sum a_n$ è finita e converge; viceversa, se $sum a_n = +oo$, la serie maggiorante è costretta a divergere a $+oo$.

*Esempio 1 (Convergenza di $sum_(n = 1)^oo 1 / n^2$).* Poiché $1 / n^2 <= 1 / (n (n + 1))$ è falsa, si maggiora invece $1 / n^2$ con il doppio del termine della serie di Mengoli:

$ 1 / n^2 <= 2 / (n (n + 1)) <==> n^2 + n <= 2 n^2 <==> n^2 >= n $

La disuguaglianza vale per ogni $n >= 1$. Poiché $sum_(n = 1)^oo 2 / (n (n + 1)) = 2 sum_(n = 1)^oo 1 / (n (n + 1)) = 2$, per il criterio del confronto la serie $sum_(n = 1)^oo 1 / n^2$ *converge* e la sua somma soddisfa $sum_(n = 1)^oo 1 / n^2 <= 2$.

=== La serie armonica

Si chiama *serie armonica* la somma dei reciproci degli interi positivi:

$ sum_(n = 1)^oo 1 / n = 1 + 1 / 2 + 1 / 3 + 1 / 4 + dots $

Per determinarne il carattere si sfrutta la disuguaglianza elementare $log(1 + x) <= x$, valida per ogni $x > -1$ in quanto la retta $y = x$ è tangente nell'origine al grafico concavo di $y = log(1 + x)$ e lo sovrasta ovunque. Sostituendo $x = 1 / n$ si ottiene:

$ log(1 + 1 / n) <= 1 / n quad forall n >= 1 $

Poiché la serie minorante $sum_(n = 1)^oo log(1 + 1 / n)$ diverge a $+oo$, il criterio del confronto assicura che anche la serie armonica *diverge*:

$ sum_(n = 1)^oo 1 / n = +oo $

Questo risultato conferma che $a_n = 1 / n -> 0$ non è sufficiente a garantire la convergenza: i termini tendono a zero troppo lentamente per rendere finita la somma.

=== Altri esempi e limiti del criterio

*Esempio 2.* Per studiare $sum_(n = 1)^oo (log n) / n^3$ si utilizza la maggiorazione $log x <= x$ (valida per ogni $x > 0$). Ponendo $x = n$ si ha:

$ (log n) / n^3 <= n / n^3 = 1 / n^2 quad forall n >= 1 $

Poiché $sum_(n = 1)^oo 1 / n^2$ converge, per il criterio del confronto anche $sum_(n = 1)^oo (log n) / n^3$ *converge*.

*Esempio 3.* Si consideri $sum_(n = 1)^oo (2 + sin(n)) / n$. Poiché $sin(n) >= -1$ per ogni $n$, vale $2 + sin(n) >= 1$ e quindi:

$ (2 + sin(n)) / n >= 1 / n quad forall n >= 1 $

Essendo $sum_(n = 1)^oo 1 / n = +oo$, per confronto diverge positivamente anche $sum_(n = 1)^oo (2 + sin(n)) / n$.

*Caso inconclusivo.* Se $a_n <= b_n$ e la serie maggiorante $sum b_n$ diverge, il criterio non fornisce alcuna informazione su $sum a_n$ (sapere che una somma è $<= +oo$ non distingue tra convergenza e divergenza). Analogamente, la convergenza della minorante $sum a_n$ non dice nulla su $sum b_n$.

== Criterio del confronto asintotico

Il criterio del confronto asintotico supera l'unidirezionalità delle disuguaglianze confrontando gli ordini di grandezza dei termini generali tramite un limite.

*Teorema (Criterio del confronto asintotico).* Date due serie a termini positivi $sum a_n$ e $sum b_n$, se il limite del rapporto è finito e non nullo:

$ lim_(n -> oo) a_n / b_n = ell in (0, +oo) $

allora le due serie hanno *lo stesso carattere*: o convergono entrambe oppure divergono entrambe.

*Dimostrazione.* Dalla definizione di limite con $epsilon = ell / 2 > 0$ segue che definitivamente vale:

$ 1 / 2 ell <= a_n / b_n <= 3 / 2 ell ==> 1 / 2 ell b_n <= a_n <= 3 / 2 ell b_n $

Se $sum b_n$ converge, converge anche $sum (3 / 2 ell b_n) = 3 / 2 ell sum b_n$ e, per il criterio del confronto sulla seconda disuguaglianza, converge anche $sum a_n$. Se $sum b_n$ diverge, diverge anche $sum (1 / 2 ell b_n)$ e la prima disuguaglianza forza la divergenza di $sum a_n$.

*Esempio (Funzione razionale).* Per studiare $sum_(n = 1)^oo (n^3 + 2n + 3) / (3n^5 + n^2 + 1)$ si confrontano i gradi massimi di numeratore e denominatore ($n^3 / n^5 = 1 / n^2$) e si sceglie $b_n = 1 / n^2$:

$ a_n / b_n = (n^3 + 2n + 3) / (3n^5 + n^2 + 1) dot n^2 = (n^5 + 2n^3 + 3n^2) / (3n^5 + n^2 + 1) arrow.r_(n -> oo) 1 / 3 != 0 $

Poiché il limite è finito e non nullo e $sum 1 / n^2$ converge, anche la serie data *converge*.

=== Uso dei simboli di Landau

Il confronto asintotico si applica agilmente tramite le relazioni asintotiche e gli $o$-piccoli per $n -> oo$:

- *Equivalenza asintotica:* $a_n tilde.op b_n$ significa $lim_(n -> oo) a_n / b_n = 1$, equivalente a scrivere $a_n = b_n + o(b_n)$.
- *Infinitesimo di ordine superiore:* $a_n = o(b_n)$ significa $lim_(n -> oo) a_n / b_n = 0$.
- *Semplificazione dei quozienti:* per $n -> oo$ vale la regola operativa $(a_n + o(a_n)) / (b_n + o(b_n)) tilde.op a_n / b_n$.

In particolare, se $a_n$ e $b_n$ sono positivi e $a_n tilde.op b_n$, il criterio del confronto asintotico vale con $ell = 1$ e le serie $sum a_n$ e $sum b_n$ hanno lo stesso carattere.

=== Esempi con equivalenze e sviluppi di Taylor

*Esempio 1.* Si studi $sum_(n = 1)^oo (4n^2 + 2n + e^(-n)) / (log n + n^3 + 5)$. Raccogliendo i termini dominanti a numeratore e denominatore per $n -> oo$ si trova:

$ a_n = (4n^2 + o(n^2)) / (n^3 + o(n^3)) tilde.op (4n^2) / n^3 = 4 / n $

Poiché $sum 4 / n = 4 sum 1 / n$ diverge (serie armonica), per il criterio del confronto asintotico anche la serie di partenza *diverge*.

*Esempio 2.* Si consideri $sum_(n = 1)^oo 1 / n sin(1 / n)$. Poiché $1 / n -> 0$ per $n -> oo$ e $sin x tilde.op x$ per $x -> 0$, risulta:

$ 1 / n sin(1 / n) tilde.op 1 / n dot 1 / n = 1 / n^2 $

Essendo convergente $sum 1 / n^2$, anche la serie data *converge*.

*Esempio 3.* Si determini il carattere di $sum_(n = 1)^oo (e^(1 / n) - 1 + n sin(1 / n^2))$. Ricordando gli sviluppi di Maclaurin per $x -> 0$, $e^x = 1 + x + x^2 / 2 + o(x^2)$ e $sin x = x + o(x^2)$, per $n -> oo$ si ottiene:

$ e^(1 / n) = 1 + 1 / n + 1 / (2n^2) + o(1 / n^2), quad sin(1 / n^2) = 1 / n^2 + o(1 / n^2) $

Sostituendo nel termine generale e semplificando i termini di ordine inferiore in $o(1 / n)$:

$ a_n &= (1 + 1 / n + 1 / (2n^2) + o(1 / n^2)) - 1 + n (1 / n^2 + o(1 / n^2)) \
&= 1 / n + 1 / (2n^2) + 1 / n + o(1 / n) = 2 / n + o(1 / n) tilde.op 2 / n $

Poiché $sum 2 / n = 2 sum 1 / n$ diverge, per il criterio del confronto asintotico la serie *diverge*.
