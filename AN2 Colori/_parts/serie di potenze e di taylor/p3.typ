#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi su serie parametriche e serie di potenze

// --- SOLO ESERCIZI ---

=== Esercizi sulle serie numeriche

#nota-metodo(titolo: "Strategia in 3 passi — Serie parametriche e di potenze")[
  1. *Parametriche:* isola l'ordine dominante (spesso serve Taylor al 2° ordine per cancellazioni come $alpha = 3$).
  2. *Potenze / sostituzioni:* poni $t = f(x)$, calcola $R$ in $t$ (con $|a_n|$) e verifica gli estremi $plus.minus R$.
  3. *Torna a $x$:* risolvi le disequazioni su $f(x)$, prestando attenzione a segni, valori assoluti ed esponenziali.
]

==== Criterio del rapporto con fattoriali

Si studi il carattere della serie:

$ sum_(n=1)^oo ((n!)^3) / ((3n)!) $

Trattandosi di una serie a termini positivi con fattoriali, si applica il *criterio del rapporto*: calcolato $lim_(n -> oo) a_(n+1) / a_n = ell$, la serie converge se $ell < 1$ e diverge se $ell > 1$ (il caso $ell = 1$ è inconclusivo). Raggruppando i termini omologhi si ottiene:

$ lim_(n -> oo) a_(n+1) / a_n = lim_(n -> oo) ((n + 1)!)^3 / (3(n + 1))! dot (3n)! / (n!)^3 = lim_(n -> oo) ((n + 1)! / n!)^3 dot (3n)! / (3n + 3)! $

Sfruttando le identità $(n + 1)! / n! = n + 1$ e $(3n + 3)! = (3n + 3)(3n + 2)(3n + 1)(3n)!$, i fattoriali si semplificano:

$ lim_(n -> oo) (n + 1)^3 / ((3n + 3)(3n + 2)(3n + 1)) = 1 / 27 < 1 $

Poiché il limite è strettamente minore di $1$, la serie *converge*.

==== Serie a segno alterno: convergenza assoluta e semplice

Si discuta la convergenza assoluta e la convergenza semplice della serie:

$ sum_(n=2)^oo (-1)^n (3^(1/n) - 1) $

Poiché $3^(1/n) - 1 > 0$ per ogni $n >= 2$, la serie è a termini di segno alterno. Conviene verificare dapprima la *convergenza assoluta*, poiché questa implica automaticamente quella semplice.

*Convergenza assoluta.* Si studia la serie dei valori assoluti $sum_(n=2)^oo (3^(1/n) - 1)$. Riscrivendo $3^(1/n) = e^((log 3) / n)$ e applicando lo sviluppo asintotico $e^t ~ 1 + t$ per $t = (log 3) / n -> 0$ ($n -> oo$), si ricava:

$ 3^(1/n) - 1 = e^((log 3) / n) - 1 ~ (1 + (log 3) / n) - 1 = (log 3) / n $

Poiché $(log 3) sum_(n=2)^oo 1 / n$ diverge (serie armonica), per il *criterio del confronto asintotico* la serie dei valori assoluti diverge: *non vi è convergenza assoluta*.

*Convergenza semplice.* Si applica il *criterio di Leibniz* alla successione $a_n = 3^(1/n) - 1 > 0$:
- *Termine infinitesimo:* $lim_(n -> oo) (3^(1/n) - 1) = 3^0 - 1 = 0$.
- *Monotonia decrescente:* poiché $1 / n > 1 / (n + 1)$ e la funzione $3^t$ è strettamente crescente, vale $3^(1/n) - 1 > 3^(1/(n+1)) - 1$ per ogni $n >= 2$ (equivalentemente, $f(x) = e^((log 3)/x)$ ha derivata $f'(x) = -((log 3)/x^2) e^((log 3)/x) < 0$ per $x > 0$).

Per il criterio di Leibniz, la serie *converge semplicemente*.

==== Serie dipendenti da un parametro

*Esempio 1.* Determinare per quali valori di $alpha in RR$ converge la serie:

$ sum_(n=1)^oo (log(n + 1) - log n) / n^alpha $

Per le proprietà dei logaritmi e lo sviluppo $log(1 + t) ~ t$ ($t -> 0$), si ha per $n -> oo$:

$ log(n + 1) - log n = log((n + 1) / n) = log(1 + 1 / n) ~ 1 / n => (log(n + 1) - log n) / n^alpha ~ (1 / n) / n^alpha = 1 / n^(alpha + 1) $

La serie armonica generalizzata $sum 1 / n^(alpha + 1)$ converge se e solo se $alpha + 1 > 1$. Per confronto asintotico, la serie assegnata converge se e solo se *$alpha > 0$* (e diverge a $+oo$ per $alpha <= 0$).

*Esempio 2.* Determinare per quali valori di $alpha in RR$ converge la serie:

$ sum_(n=1)^oo (3 log(1 + 1 / root(3, n)) + sin(4 / n))^alpha $

Indichiamo con $a_n = 3 log(1 + 1 / n^(1/3)) + sin(4 / n) > 0$ la base della potenza. Per $n -> oo$ valgono le stime:

$ 3 log(1 + 1 / n^(1/3)) ~ 3 / n^(1/3), quad sin(4 / n) ~ 4 / n $

Poiché $1 / n$ è trascurabile rispetto a $1 / n^(1/3)$ (essendo $n^(1/3) << n$), il termine dominante nella somma è $3 / n^(1/3)$:

$ a_n ~ 3 / n^(1/3) + 4 / n ~ 3 / n^(1/3) => a_n^alpha ~ (3 / n^(1/3))^alpha = 3^alpha / n^(alpha / 3) $

Per confronto asintotico con la serie armonica generalizzata, la serie converge se e solo se $alpha / 3 > 1$, ossia *$alpha > 3$* (mentre diverge per $alpha <= 3$).

*Esempio 3 (cancellazione al primo ordine).* Determinare per quali valori di $alpha in RR$ converge la serie:

$ sum_(n=1)^oo (n sin(alpha / n^2) - log(1 + 3 / n)) $

Lo sviluppo al primo ordine dà $n sin(alpha / n^2) = alpha / n + o(1 / n)$ e $log(1 + 3 / n) = 3 / n + o(1 / n)$, da cui:

$ a_n = (alpha - 3) / n + o(1 / n) $

- *Caso $alpha != 3$:* si ha $a_n ~ (alpha - 3) / n$ e, per confronto con $(alpha - 3) sum 1 / n$, la serie *diverge*.
- *Caso $alpha = 3$:* la stima si riduce a $a_n = o(1 / n)$ e non è conclusiva. Occorre raffinare gli sviluppi con $sin x = x + o(x^2)$ (per $x = alpha / n^2$) e $log(1 + x) = x - x^2 / 2 + o(x^2)$:

$ n sin(alpha / n^2) = n(alpha / n^2 + o(1 / n^4)) = alpha / n + o(1 / n^3), quad log(1 + 3 / n) = 3 / n - 9 / (2 n^2) + o(1 / n^2) $

Sottraendo termine a termine e usando l'algebra degli o-piccoli ($o(1 / n^3) + o(1 / n^2) = o(1 / n^2)$), risulta:

$ a_n = (alpha - 3) / n + 9 / (2 n^2) + o(1 / n^2) $

Per $alpha = 3$ si ottiene $a_n = 9 / (2 n^2) + o(1 / n^2) ~ 9 / (2 n^2)$. Poiché $sum 1 / n^2$ converge, la serie *converge* per $alpha = 3$ e *diverge* per $alpha != 3$.

#tag-esame("Esami 2017–2025")

=== Esercizi sulle serie di potenze

Lo studio di una serie di potenze segue sempre due passi: calcolare il *raggio di convergenza* $R$ (che garantisce convergenza assoluta su $(x_0 - R, x_0 + R)$ e non convergenza fuori da $[x_0 - R, x_0 + R]$) e analizzare singolarmente gli *estremi* $x = x_0 plus.minus R$. Agli estremi conviene controllare anzitutto la *condizione necessaria di convergenza*: se il termine generale non tende a zero in un estremo, non vi tende nemmeno nell'altro (che differisce solo per il fattore $(-1)^n$).

==== Serie centrata nell'origine

Determinare l'insieme di convergenza della serie di potenze:

$ sum_(n=0)^oo (2^n x^n) / (n + 4^n) $

I coefficienti valgono $a_n = 2^n / (n + 4^n)$.

*1. Raggio di convergenza.* Data la presenza di potenze $n$-esime, si applica la formula della radice raccogliendo il termine dominante $4^n$ a denominatore:

$ lim_(n -> oo) root(n, abs(a_n)) = lim_(n -> oo) root(n, 2^n / (4^n (1 + n / 4^n))) = lim_(n -> oo) 1 / 2 root(n, 1 / (1 + n / 4^n)) = 1 / 2 $

Il raggio di convergenza è $R = 1 / (1 / 2) = 2$: la serie converge assolutamente in $(-2, 2)$ e non converge fuori da $[-2, 2]$.

*2. Comportamento agli estremi ($x = plus.minus 2$).*
- Per $x = 2$, si ottiene $sum_(n=0)^oo 4^n / (4^n + n)$. Poiché $lim_(n -> oo) 4^n / (4^n + n) = 1 != 0$, è violata la condizione necessaria di convergenza: la serie *non converge*.
- Per $x = -2$, si ottiene $sum_(n=0)^oo (-1)^n 4^n / (4^n + n)$. Il termine generale oscilla asintoticamente tra $1$ e $-1$ e non tende a zero: la serie *non converge*.

L'*insieme di convergenza* è quindi l'intervallo aperto $(-2, 2)$.

==== Serie centrata in un punto generico

Determinare l'insieme di convergenza della serie di potenze centrata in $x_0 = 2$:

$ sum_(n=1)^oo (4^n - n^2) / (n 5^n) (x - 2)^n $

Ponendo $t = x - 2$, ci si riconduce alla serie centrata nell'origine $sum_(n=1)^oo (4^n - n^2) / (n 5^n) t^n$.

*1. Raggio di convergenza.* Applicando la formula della radice e ricordando che $lim_(n -> oo) root(n, n) = 1$:

$ lim_(n -> oo) root(n, (4^n - n^2) / (n 5^n)) = lim_(n -> oo) 4 / 5 root(n, (1 - n^2 / 4^n) / n) = 4 / 5 => R = 5 / 4 $

*2. Comportamento agli estremi ($t = plus.minus 5 / 4$).*
- Per $t = 5 / 4$, la serie diventa:

$ sum_(n=1)^oo (4^n - n^2) / (n 5^n) dot 5^n / 4^n = sum_(n=1)^oo (4^n - n^2) / (n 4^n) $

Poiché $(4^n - n^2) / (n 4^n) = (1 - n^2 / 4^n) / n ~ 1 / n$, la serie *non converge* per confronto con la serie armonica.

- Per $t = -5 / 4$, si ottiene la serie a segni alterni $sum_(n=1)^oo (-1)^n (4^n - n^2) / (n 4^n)$. Posto $b_n = (4^n - n^2) / (n 4^n) > 0$, si ha $b_n ~ 1 / n -> 0$ per $n -> oo$; inoltre la successione $b_n$ è decrescente per $n >= 1$ (verificabile tramite la derivata negativa di $f(x) = (4^x - x^2) / (x 4^x)$ per $x >= 1$). Per il criterio di Leibniz, la serie *converge* in $t = -5 / 4$.

*Ripristino della variabile.* L'intervallo di convergenza in $t$ è $[-5 / 4, 5 / 4)$, ossia $-5 / 4 <= x - 2 < 5 / 4$. Sommando $2 = 8 / 4$, l'*insieme di convergenza* in $x$ risulta:

$ [3 / 4, 13 / 4) $

coerentemente simmetrico rispetto al centro $x_0 = 2$.

==== Serie riconducibile a serie di potenze

Determinare l'insieme di convergenza della serie di funzioni:

$ sum_(n=1)^oo (3^n + n^4) / ((2n)^5 + 6^n) 2^((x - 4)n) $

La serie non è direttamente una serie di potenze in $x$, ma $2^((x - 4)n) = (2^(x - 4))^n$. Introducendo la variabile ausiliaria $t = 2^(x - 4)$ si ottiene una serie di potenze in $t$:

$ sum_(n=1)^oo (3^n + n^4) / ((2n)^5 + 6^n) t^n $

*1. Raggio di convergenza in $t$.* Poiché gli esponenziali dominano i termini polinomiali, $(3^n + n^4) / ((2n)^5 + 6^n) ~ 3^n / 6^n = (1 / 2)^n$. Con la formula della radice:

$ lim_(n -> oo) root(n, (3^n + n^4) / ((2n)^5 + 6^n)) = 1 / 2 => R = 2 $

*2. Estremi ($t = plus.minus 2$).*
- Per $t = 2$, si ottiene $sum_(n=1)^oo (6^n + n^4 2^n) / (6^n + (2n)^5)$. Poiché il termine generale tende a $1 != 0$, la serie *non converge*.
- Per $t = -2$, la serie $sum_(n=1)^oo (-1)^n (6^n + n^4 2^n) / (6^n + (2n)^5)$ *non converge* perché il termine generale non è infinitesimo.

*Ripristino della variabile.* La serie in $t$ converge su $(-2, 2)$, quindi $-2 < 2^(x - 4) < 2$. La disuguaglianza $-2 < 2^(x - 4)$ è sempre verificata essendo $2^(x - 4) > 0$ per ogni $x in RR$; da $2^(x - 4) < 2$, applicando $log_2$, segue $x - 4 < 1$, ovvero $x < 5$. L'*insieme di convergenza* in $x$ è pertanto:

$ (-oo, 5) $

Trattandosi di una serie riconducibile a serie di potenze tramite sostituzione non lineare, l'insieme di convergenza in $x$ non è più un intervallo simmetrico.

*Schema generale.* Per studiare una serie della forma $sum_(n=0)^oo a_n (f(x))^n$:
1. Si pone $t = f(x)$ per ricondursi alla serie di potenze $sum_(n=0)^oo a_n t^n$.
2. Si determina l'intervallo di convergenza in $t$ (raggio ed estremi).
3. Si sostituisce $f(x)$ nelle disuguaglianze trovate per $t$ e si risolve rispetto a $x$.

#tag-esame("Esami 2018–2025")
