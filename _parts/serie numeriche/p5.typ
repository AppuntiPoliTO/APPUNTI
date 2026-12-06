#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale
// --- SOLO ESERCIZI ---

== Esercizi sulle serie numeriche

Questa sezione raccoglie lo svolgimento sistematico di esercizi sui principali criteri di convergenza e sul calcolo della somma delle serie numeriche.

#nota-metodo(titolo: "Strategia in 3 passi — Serie numeriche")[
  1. *Verifica $a_n arrow.r 0$:* se fallisce, concludi subito che la serie non converge.
  2. *Scegli il criterio:* Taylor/$o$-piccoli per differenze e funzioni elementari; rapporto per fattoriali; radice per $(dots)^n$.
  3. *Segni variabili:* verifica prima la convergenza assoluta ($sum abs(a_n)$), altrimenti applica Leibniz.
]

=== Condizione necessaria di convergenza (Esercizio 2.1)

Se una serie qualunque $sum_(n = 0)^oo a_n$ converge, il suo termine generale tende a zero ($lim_(n -> oo) a_n = 0$). Operativamente questa condizione si usa in forma contronominale per individuare le serie che *non convergono*: se il limite di $a_n$ è diverso da $0$ (o non esiste), la serie non può convergere; se invece il limite è $0$, non si può concludere nulla.

*Esempio 1.* Si verifichi se converge la serie:

$ sum_(n = 1)^oo n^2 (e^(1 / n) - cos(1 / n) - 1 / n) $

Poiché per $n -> oo$ l'argomento $x = 1 / n$ tende a $0$, si applicano gli sviluppi di Taylor centrati in $x = 0$:

$ e^x = 1 + x + 1 / 2 x^2 + o(x^2), quad cos x = 1 - x^2 / 2 + o(x^2) quad (x -> 0) $

Sostituendo $x = 1 / n$, per $n -> oo$ si ottiene:

$ e^(1 / n) = 1 + 1 / n + 1 / (2 n^2) + o(1 / n^2), quad cos(1 / n) = 1 - 1 / (2 n^2) + o(1 / n^2) $

Inserendo gli sviluppi nel termine generale $a_n$, i termini di ordine inferiore si elidono:

$ a_n &= n^2 (1 + 1 / n + 1 / (2 n^2) - 1 + 1 / (2 n^2) - 1 / n + o(1 / n^2)) \ &= n^2 (1 / n^2 + o(1 / n^2)) = 1 + n^2 dot o(1 / n^2) = 1 + o(1) $

Ricordando l'equivalenza $f(x) = g(x) + o(g(x)) <==> f(x) tilde.op g(x)$, l'espressione $a_n = 1 + o(1)$ implica $a_n tilde.op 1$, cioè:

$ lim_(n -> oo) a_n / 1 = 1 ==> lim_(n -> oo) a_n = 1 != 0 $

La condizione necessaria è violata, quindi la serie *non converge*.

=== Calcolo della somma: serie geometriche (Esercizio 3.1)

Determinare il carattere di una serie significa stabilire se converge, diverge o oscilla. Il valore esatto della *somma* si può invece calcolare in generale soltanto in due casi: quando la serie è riconducibile a una *serie geometrica* o a una *serie telescopica*.

*Esempio 2.* Si studi il carattere e si calcoli l'eventuale somma di:

$ sum_(n = 0)^oo (4^n + 5^n) / 10^n $

Spezzare una serie nella somma di due serie ($sum (a_n + b_n) = sum a_n + sum b_n$) è lecito *solo se entrambe convergono*. Si analizzano quindi separatamente i due addendi:
- *Primo addendo:* $sum_(n = 0)^oo 4^n / 10^n = sum_(n = 0)^oo (2 / 5)^n$ è una serie geometrica di ragione $q = 2 / 5 < 1$, quindi *converge* a $1 / (1 - 2 / 5) = 5 / 3$.
- *Secondo addendo:* $sum_(n = 0)^oo 5^n / 10^n = sum_(n = 0)^oo (1 / 2)^n$ è una serie geometrica di ragione $q = 1 / 2 < 1$, quindi *converge* a $1 / (1 - 1 / 2) = 2$.

Poiché entrambe le serie convergono, la scomposizione è valida e la somma vale:

$ sum_(n = 0)^oo (4^n + 5^n) / 10^n = sum_(n = 0)^oo (2 / 5)^n + sum_(n = 0)^oo (1 / 2)^n = 5 / 3 + 2 = 11 / 3 $

*Attenzione all'indice iniziale.* La formula standard $sum_(n = 0)^oo q^n = 1 / (1 - q)$ per $abs(q) < 1$ vale *esclusivamente* quando la somma parte da $n = 0$. Se l'indice parte da un valore successivo, occorre aggiungere e sottrarre i termini mancanti per ricondursi al caso base:

$ sum_(n = 1)^oo q^n &= (1 + q + q^2 + dots) - 1 = sum_(n = 0)^oo q^n - 1 = 1 / (1 - q) - 1 = q / (1 - q) \ sum_(n = 2)^oo q^n &= sum_(n = 0)^oo q^n - 1 - q = 1 / (1 - q) - 1 - q = q^2 / (1 - q) $

=== Serie telescopiche (Esercizio 4.1)

Una serie si dice *telescopica* quando il termine generale assume la forma $a_n = b_(n + 1) - b_n$ (oppure $b_n - b_(n + 1)$) per un'opportuna successione $b_n$. Le somme parziali $S_N$ si semplificano a catena lasciando solo i termini estremi:

$ S_N = sum_(n = 1)^N (b_(n + 1) - b_n) = (b_2 - b_1) + (b_3 - b_2) + dots + (b_(N + 1) - b_N) = b_(N + 1) - b_1 $

*Esempio 3.* Si discuta la convergenza della serie:

$ sum_(n = 1)^oo (sqrt(n + 1) - sqrt(n)) $

Posto $b_n = sqrt(n)$, si riconosce la struttura telescopica $a_n = b_(n + 1) - b_n$. La somma parziale $N$-esima vale:

$ S_N = sum_(n = 1)^N (sqrt(n + 1) - sqrt(n)) = (sqrt(2) - 1) + (sqrt(3) - sqrt(2)) + dots + (sqrt(N + 1) - sqrt(N)) = sqrt(N + 1) - 1 $

Passando al limite si ottiene $lim_(N -> oo) S_N = lim_(N -> oo) (sqrt(N + 1) - 1) = +oo$: la serie *diverge* a $+oo$.

=== Criterio del confronto asintotico (Esercizio 5.1)

Date due serie a *termini positivi* $sum a_n$ e $sum b_n$, se $a_n tilde.op b_n$ per $n -> oo$ (ossia $lim_(n -> oo) a_n / b_n = 1$), le due serie hanno lo stesso carattere: o convergono entrambe o divergono entrambe a $+oo$.

*Esempio 4.* Si determini il carattere della serie:

$ sum_(n = 2)^oo (n - sqrt(n)) / (n^3 + 3 n) $

Isolando il termine dominante al numeratore e al denominatore per $n -> oo$ si ha $n - sqrt(n) = n + o(n)$ e $n^3 + 3 n = n^3 + o(n^3)$. Applicando la proprietà $(f + o(f)) / (g + o(g)) tilde.op f / g$:

$ a_n = (n + o(n)) / (n^3 + o(n^3)) tilde.op n / n^3 = 1 / n^2 $

Poiché la serie armonica generalizzata $sum 1 / n^2$ converge ($alpha = 2 > 1$), per il confronto asintotico la serie data *converge*.

*Esempio 5.* Si studi la convergenza di:

$ sum_(n = 0)^oo (log(n + 3) - log(n + 1)) $

Lo sviluppo $log(1 + x) = x + o(x) tilde.op x$ ($x -> 0$) non si applica direttamente finché gli argomenti divergono. Sfruttando le proprietà dei logaritmi si riscrive $a_n$ in modo da far comparire una quantità infinitesima:

$ a_n = log((n + 3) / (n + 1)) = log((n + 1 + 2) / (n + 1)) = log(1 + 2 / (n + 1)) tilde.op 2 / (n + 1) quad (n -> oo) $

La serie $sum_(n = 0)^oo 2 / (n + 1) = 2 sum_(n = 0)^oo 1 / (n + 1)$ *diverge* perché proporzionale alla serie armonica; per il confronto asintotico diverge anche la serie di partenza.

#tag-esame("Esami 2016–2025")

=== Criterio del confronto (Esercizio 6.1)

Per due serie a termini positivi $sum a_n$ e $sum b_n$ con $a_n <= b_n$ definitivamente: se la serie maggiorante $sum b_n$ converge, converge anche $sum a_n$; se la serie minorante $sum a_n$ diverge a $+oo$, diverge anche $sum b_n$. Occorre scegliere un maggiorante o minorante abbastanza preciso: una disuguaglianza vera ma troppo lasca, come $1 / n^2 <= n$, è inutile perché sapere che $sum n = +oo$ non dà informazioni su $sum 1 / n^2$.

*Esempio 6.* Si studi la serie $sum_(n = 0)^oo e^(cos n) / (n^2 + 1)$. Poiché $-1 <= cos n <= 1$, il numeratore è limitato superiormente da $e^1 = e$. Eliminando inoltre il termine positivo $+1$ al denominatore per $n >= 1$ si ottiene:

$ e^(cos n) / (n^2 + 1) <= e / (n^2 + 1) < e / n^2 $

La serie maggiorante $sum_(n = 1)^oo e / n^2 = e sum_(n = 1)^oo 1 / n^2$ converge, dunque la serie data *converge*.

*Esempio 7 (Confronto e stima della somma).* Si consideri $sum_(n = 1)^oo 3^n / (n dot 4^n)$. Per ogni $n >= 1$ la presenza di $n$ a denominatore riduce il termine generale rispetto alla serie geometrica corrispondente:

$ 3^n / (n dot 4^n) <= (3 / 4)^n $

Poiché $sum_(n = 1)^oo (3 / 4)^n$ converge avendo ragione $q = 3 / 4 < 1$, la serie data *converge*. Sfruttando la correzione sull'indice iniziale si può anche stimare la somma:

$ sum_(n = 1)^oo (3 / 4)^n = sum_(n = 0)^oo (3 / 4)^n - 1 = 1 / (1 - 3 / 4) - 1 = 4 - 1 = 3 $

Essendo la disuguaglianza stretta già per $n >= 2$, la somma della serie di partenza soddisfa $sum_(n = 1)^oo 3^n / (n dot 4^n) < 3$.

=== Criteri del rapporto, della radice e integrale (Esercizi 7.1 e 8.2)

Per una serie a termini positivi $sum_(n = 1)^oo a_n$ ($a_n > 0$), sia il *criterio del rapporto* ($lim_(n -> oo) a_(n + 1) / a_n = ell$) sia il *criterio della radice* ($lim_(n -> oo) root(n, a_n) = ell$) portano alla stessa conclusione: la serie *converge* se $ell < 1$, *diverge* se $ell > 1$, mentre il caso $ell = 1$ è *inconclusivo*.

*Esempio 8 (Criterio del rapporto).* Si studi $sum_(n = 1)^oo (log n) / 2^n$:

$ lim_(n -> oo) a_(n + 1) / a_n = lim_(n -> oo) (log(n + 1) / 2^(n + 1)) / (log n / 2^n) = lim_(n -> oo) log(n + 1) / log(n) dot 2^n / 2^(n + 1) = 1 dot 1 / 2 = 1 / 2 < 1 $

Poiché $ell = 1 / 2 < 1$, la serie *converge*.

*Esempio 9 (Criterio della radice).* Si studi $sum_(n = 1)^oo e^(n^2) / n^n$. La presenza di potenze con esponente $n$ rende naturale la radice $n$-esima:

$ lim_(n -> oo) root(n, a_n) = lim_(n -> oo) (e^(n^2) / n^n)^(1 / n) = lim_(n -> oo) e^n / n = +oo > 1 $

Essendo il limite superiore a $1$, la serie *diverge*.

*Ruolo pratico del criterio integrale.* Negli esercizi standard il criterio integrale serve soprattutto a ricordare il carattere della serie armonica generalizzata $sum_(n = 1)^oo 1 / n^alpha$ (converge per $alpha > 1$, diverge per $alpha <= 1$, per confronto con $integral_1^(+oo) 1 / x^alpha dif x$) e a trattare varianti logaritmiche come $sum_(n = 2)^oo 1 / (n log n)$, che diverge come $integral_2^(+oo) 1 / (x log x) dif x$.

=== Criterio di Leibniz (serie a segno alterno)

Una serie a *termini di segno alterno* si scrive nella forma $sum_(n = 0)^oo (-1)^n a_n$ con $a_n > 0$ per ogni $n$. La *convergenza assoluta* ($sum abs(a_n) < +oo$) si studia applicando i criteri per serie a termini positivi; quando manca, per la *convergenza semplice* si ricorre al *criterio di Leibniz*, che richiede due ipotesi: $lim_(n -> oo) a_n = 0$ e $a_n$ definitivamente decrescente.

*Esempio 10.* Si studi la serie a segno alterno:

$ sum_(n = 0)^oo (-1)^n (n^3 + 4 n + 6) / (2 n^4 + n^3 + n + 1) $

Il termine $a_n = (n^3 + 4 n + 6) / (2 n^4 + n^3 + n + 1)$ è positivo e tende a $0$ per $n -> oo$ (grado $3$ al numeratore contro grado $4$ al denominatore). Per verificare la decrescenza definitiva si considera la funzione ausiliaria $f(x) = (x^3 + 4 x + 6) / (2 x^4 + x^3 + x + 1)$ su $[0, +oo)$:
- *Segno e comportamento asintotico:* $f(x) > 0$ e $lim_(x -> +oo) f(x) = 0$.
- *Segno della derivata prima:* senza calcolare esplicitamente i coefficienti, $f'(x)$ è una frazione con denominatore positivo $(2 x^4 + x^3 + x + 1)^2$ e numeratore polinomiale di grado $<= 6$. Tale polinomio possiede al massimo $6$ radici reali: oltre lo zero più grande, $f'(x)$ non si annulla più e mantiene segno costante.
- *Conclusione sulla monotonia:* il segno definitivo di $f'(x)$ non può essere positivo, altrimenti $f$ sarebbe crescente e non potrebbe tendere a $0$. Necessariamente $f'(x) < 0$ definitivamente, quindi $f$ e $a_n = f(n)$ sono definitivamente decrescenti.

Per Leibniz *converge semplicemente*, ma non *assolutamente* ($a_n tilde.op 1 / (2 n)$ e $sum 1 / (2 n)$ diverge).

#ponte[Questi criteri tornano subito nelle *serie di potenze* (Cap. 9) per raggio ed estremi.]
