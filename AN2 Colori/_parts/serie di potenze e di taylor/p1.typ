#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Serie di potenze e di Taylor

Le *serie di potenze* sono serie di funzioni i cui termini generali sono potenze di $(x - x_0)$. A differenza delle serie di funzioni generiche, la loro struttura algebrica permette di determinare in modo completo l'insieme dei punti in cui convergono, riducendo lo studio al calcolo di un unico parametro reale: il *raggio di convergenza*.

== Insieme e raggio di convergenza

=== Definizione e insieme di convergenza

Una *serie di potenze* centrata in $x_0 in RR$ è una serie di funzioni della forma:

$ sum_(n=0)^oo a_n (x - x_0)^n $

dove i coefficienti $a_n in RR$ sono numeri reali assegnati e il punto $x_0$ è detto *centro della serie*. Mediante la traslazione $t = x - x_0$, lo studio di una serie centrata in $x_0$ si riconduce senza perdita di generalità al caso $x_0 = 0$:

$ sum_(n=0)^oo a_n x^n = a_0 + a_1 x + a_2 x^2 + dots $

Una serie di potenze può essere interpretata come un *polinomio di grado infinito*. Sostituendo un valore fissato alla variabile $x$, si ottiene una serie numerica a termini reali di segno qualunque, poiché né $a_n$ né $x$ hanno vincoli di segno.

*Convergenza nel centro.* Ogni serie di potenze converge nel proprio centro $x = 0$ (assumendo la convenzione $0^0 = 1$ per il termine $n = 0$): tutti i termini con $n >= 1$ si annullano e la somma vale $a_0$.

L'obiettivo principale dello studio è determinare l'*insieme di convergenza* della serie, definito come l'insieme dei valori reali per i quali la serie numerica corrispondente converge:

$ E = {x in RR | sum_(n=0)^oo a_n x^n "converge"} $

=== Struttura dell'insieme di convergenza

Poiché i termini $a_n x^n$ possono cambiare segno, lo strumento naturale per analizzare la convergenza è la *convergenza assoluta*. Il risultato seguente governa l'intera geometria dell'insieme di convergenza.

*Lemma fondamentale.* Se la serie $sum_(n=0)^oo a_n x^n$ #ipotesi[converge in un punto $r != 0$], allora converge *assolutamente* in tutto l'intervallo aperto $(-abs(r), abs(r))$, ossia:

$ sum_(n=0)^oo abs(a_n x^n) "converge" quad forall x in (-abs(r), abs(r)) $

*Dimostrazione.* Sia $x in (-abs(r), abs(r))$, cioè $abs(x) < abs(r)$. Per ipotesi la serie numerica $sum_(n=0)^oo a_n r^n$ converge, quindi per la *condizione necessaria di convergenza* il suo termine generale è infinitesimo: $a_n r^n -> 0$ per $n -> oo$.

Ogni successione convergente è *limitata*: esiste dunque una costante $C > 0$ tale che $abs(a_n r^n) <= C$ per ogni $n >= 0$. Moltiplicando e dividendo il termine generale di $sum_(n=0)^oo abs(a_n x^n)$ per $r^n$ (lecito poiché $r != 0$), si ottiene:

$ sum_(n=0)^oo abs(a_n x^n) = sum_(n=0)^oo abs(a_n r^n x^n / r^n) = sum_(n=0)^oo abs(a_n r^n) abs(x / r)^n <= C sum_(n=0)^oo abs(x / r)^n $

Poiché $abs(x) < abs(r)$, la ragione $abs(x / r)$ soddisfa $abs(x / r) < 1$: la serie a secondo membro è una *serie geometrica convergente*. Per il *criterio del confronto*, anche $sum_(n=0)^oo abs(a_n x^n)$ converge. $square$

*Conseguenza geometrica.* Se la serie converge in $x = 5$, converge assolutamente in $(-5, 5)$; se converge in $x = -4$, converge assolutamente in $(-4, 4)$. Pertanto l'*insieme di convergenza* di una serie di potenze è sempre un *intervallo centrato nell'origine* (o in $x_0$ nel caso traslato): non può mai essere formato da punti isolati o intervalli disgiunti.

=== Raggio di convergenza e teorema fondamentale

Data la serie di potenze $sum_(n=0)^oo a_n x^n$, si chiama *raggio di convergenza* il numero reale esteso $R in [0, +oo]$ definito come l'estremo superiore dell'insieme di convergenza:

$ R = sup {x in RR | sum_(n=0)^oo a_n x^n "converge"} $

Si adotta l'estremo superiore anziché il massimo perché l'intervallo di convergenza può essere aperto agli estremi (ad esempio $sup (-5, 5) = 5$). Poiché ogni serie di potenze converge almeno in $x = 0$, risulta sempre $R >= 0$; se la serie converge su tutto $RR$, si ha $R = +oo$.

*Caso limite e origine del termine «raggio».* Se $R = 0$, l'intervallo di convergenza degenera nel solo centro $x = 0$. Nel campo complesso ($sum_(n=0)^oo a_n z^n$ con $a_n, z in CC$), la disuguaglianza $abs(z) <= R$ individua invece un cerchio centrato nell'origine: in $CC$ il parametro $R$ è proprio il raggio geometrico del disco di convergenza.

*Teorema (Caratterizzazione tramite il raggio di convergenza).* Sia $R$ il raggio di convergenza della serie $sum_(n=0)^oo a_n x^n$. Valgono le seguenti tre proprietà:
1. Se $R = 0$, la serie converge *soltanto* in $x = 0$.
2. Se $0 < R < +oo$, la serie *converge assolutamente* in $(-R, R)$ e *non converge* fuori da $[-R, R]$.
3. Se $R = +oo$, la serie *converge assolutamente* su tutto $RR$.

*Dimostrazione.*
- *Caso 1 ($R = 0$).* Se per assurdo la serie convergesse in un punto $r != 0$, per il Lemma convergerebbe in $(-abs(r), abs(r))$, quindi si avrebbe $R >= abs(r) > 0$, contraddicendo l'ipotesi $R = 0$.
- *Caso 2, parte interna ($0 < R < +oo$).* Sia $x in (-R, R)$, cioè $abs(x) < R$. Per definizione di estremo superiore esiste almeno un punto $r$ appartenente all'insieme di convergenza tale che $abs(x) < r <= R$ (altrimenti $R$ non sarebbe il più piccolo maggiorante). Poiché la serie converge in $r$, per il Lemma converge assolutamente in $(-r, r)$, quindi anche in $x$.
- *Caso 2, parte esterna ($0 < R < +oo$).* Supponiamo per assurdo che la serie converga in un punto $t$ esterno a $[-R, R]$, ad esempio $t > R$ (per $t < -R$ si ragiona analogamente sfruttando la simmetria del Lemma). Poiché $R$ è l'estremo superiore dell'insieme di convergenza, dovrebbe valere $R >= t$, in contraddizione con $t > R$.
- *Caso 3 ($R = +oo$).* La dimostrazione è analoga al caso 2: per qualsiasi $x in RR$ esiste un punto di convergenza $r > abs(x)$, dal quale il Lemma assicura la convergenza assoluta in $x$. $square$

*Strategia operativa per l'insieme di convergenza.* Noto un raggio finito $R > 0$ (ad esempio $R = 4$), il teorema descrive il comportamento della serie ovunque tranne negli *estremi* $x = -R$ e $x = R$. Sulla frontiera il raggio non fornisce informazioni: serie con lo stesso raggio possono convergere in entrambi gli estremi, in uno solo o in nessuno. Sostituendo $x = R$ e $x = -R$ si ottengono due *serie numeriche* ($sum_(n=0)^oo a_n R^n$ e $sum_(n=0)^oo a_n (-R)^n$) da studiare separatamente con i criteri per le serie numeriche.

=== Calcolo del raggio di convergenza

Sebbene la definizione di $R$ tramite estremo superiore non sia costruttiva, il calcolo effettivo del raggio si riconduce a un limite sui coefficienti $a_n$. Data la serie $sum_(n=0)^oo a_n x^n$, valgono due formule equivalenti.

1. *Formula della radice (Cauchy-Hadamard).* Se esiste il limite
   $ lim_(n -> oo) root(n, abs(a_n)) = ell in [0, +oo] $
   allora il raggio di convergenza vale:
   $ R = cases(+oo & "se" ell = 0, 1 / ell & "se" 0 < ell < +oo, 0 & "se" ell = +oo) $

2. *Formula del rapporto (d'Alembert).* Se $a_n != 0$ definitivamente ed esiste il limite
   $ lim_(n -> oo) abs(a_(n+1) / a_n) = ell in [0, +oo] $
   allora vale la stessa relazione sintetica $R = 1 / ell$, con le convenzioni $1 / 0 = +oo$ e $1 / (+oo) = 0$.

In entrambi i limiti il *valore assoluto* è indispensabile perché i coefficienti $a_n$ hanno segno arbitrario. Nei calcoli conviene usare la formula del rapporto in presenza di *fattoriali* (che si semplificano nel quoziente) e quella della radice quando compaiono *potenze $n$-esime*.

*Verifica della formula della radice.* Fissato $x in RR$ e supposto $0 < ell < +oo$, si applica il criterio della radice alla serie numerica dei moduli $sum_(n=0)^oo abs(a_n x^n)$:

$ lim_(n -> oo) root(n, abs(a_n x^n)) = lim_(n -> oo) abs(x) root(n, abs(a_n)) = abs(x) lim_(n -> oo) root(n, abs(a_n)) = abs(x) ell $

Per il criterio della radice:
- se $abs(x) ell < 1$, ossia $abs(x) < 1 / ell$, la serie converge assolutamente;
- se $abs(x) ell > 1$, ossia $abs(x) > 1 / ell$, il termine generale non è infinitesimo e la serie non converge.

La serie converge quindi in $(-1 / ell, 1 / ell)$ e non converge fuori da $[-1 / ell, 1 / ell]$, provando che $R = 1 / ell$.

#nota-attenzione(titolo: "Trappole d'esame — Estremi e potenze non standard")[
  - *Studia sempre entrambi gli estremi* $x_0 - R$ e $x_0 + R$ sostituendoli nella serie: il raggio $R$ non decide cosa accade sulla frontiera!
  - *Valore assoluto obbligatorio* in $root(n, abs(a_n))$ e $|a_(n+1)/a_n|$.
  - Se il testo contiene $(2x - 3)^n$, $x^(2n)$ o $e^(n x)$, poni prima *$t = f(x)$*, trova l'intervallo di convergenza in $t$ (con estremi!) e poi risolvi rispetto a $x$.
]
