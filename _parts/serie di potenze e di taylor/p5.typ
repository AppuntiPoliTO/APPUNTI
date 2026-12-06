#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Sviluppi per sostituzione, fratti semplici e derivate

=== Serie riconducibili a serie di potenze per sostituzione

Una serie di funzioni della forma $sum_(n=0)^oo a_n (f(x))^n$ non è in generale una serie di potenze in $x$, ma si studia come *serie di potenze nella variabile ausiliaria $t = f(x)$*. Trovato l'insieme di convergenza rispetto a $t$, si impone la condizione risultante su $f(x)$ e la si risolve rispetto a $x$.

=== Sviluppi in serie di Taylor mediante serie note

Per determinare la *serie di Taylor* di una funzione assegnata *non si calcolano le derivate di ordine $n$*: si manipola algebricamente la funzione per ricondursi agli *sviluppi notevoli centrati nell'origine*, conservando tutti gli infiniti termini (senza resto $o(x^N)$).

==== Sviluppi logaritmici centrati nell'origine

L'unico sviluppo elementare per il logaritmo è quello centrato in $0$ di $log(1 + t)$, valido per $abs(t) < 1$:

$ log(1 + t) = sum_(n=1)^oo (-1)^(n+1) t^n / n = t - t^2 / 2 + t^3 / 3 - dots $

Per applicarlo, occorre riscrivere gli argomenti dei logaritmi nella forma $1 + t$, con $t -> 0$ al tendere di $x$ al centro dello sviluppo.

==== Sviluppi centrati in $x_0 != 0$: cambio di variabile

Quando il centro $x_0$ è diverso da zero, si cerca una serie di potenze in $(x - x_0)^n$: $sum_(n=0)^oo a_n (x - x_0)^n$. Per ricondursi agli sviluppi notevoli centrati in $0$, si introduce il *cambio di variabile* $t = x - x_0$ (cioè $x = t + x_0$), così che $x -> x_0 <==> t -> 0$; si sviluppa la funzione in potenze di $t$ e al termine si risostituisce $t = x - x_0$.

==== Funzioni razionali: serie geometrica e fratti semplici

Per funzioni razionali prive di logaritmi, esponenziali o funzioni goniometriche, lo sviluppo di riferimento è la *serie geometrica* letta in senso inverso (valida per $abs(q) < 1$):

$ 1 / (1 - q) = sum_(n=0)^oo q^n, quad 1 / (1 + q) = 1 / (1 - (-q)) = sum_(n=0)^oo (-1)^n q^n $

==== Calcolo di derivate di ordine elevato

Confrontando lo sviluppo in serie trovato per via algebrica con la definizione astratta di serie di Taylor si possono calcolare derivate di ordine qualsiasi in $x_0$ senza derivare direttamente la funzione.

*Esempio (lettura di derivate di ordine alto).* Data $f(x) = 1 / (x^2 - 5x + 6)$, calcolare $f^((10))(-1)$.

Poniamo $t = x + 1$ (cioè $x = t - 1$), così che $x^2 - 5x + 6 = t^2 - 7t + 12 = (t - 3)(t - 4)$. Scomponendo in fratti semplici e applicando la serie geometrica ($abs(t) < 3$):

$ f(x) = 1 / (3 - t) - 1 / (4 - t) = 1 / 3 dot 1 / (1 - t / 3) - 1 / 4 dot 1 / (1 - t / 4) = sum_(n=0)^oo (1 / 3^(n+1) - 1 / 4^(n+1)) (x + 1)^n $

Poiché la serie di Taylor di $f$ centrata in $x_0 = -1$ ha forma generale $f(x) = sum_(n=0)^oo (f^((n))(-1)) / n! (x + 1)^n$, l'uguaglianza tra i coefficienti di $(x + 1)^n$ fornisce direttamente:

$ (f^((n))(-1)) / n! = 1 / 3^(n+1) - 1 / 4^(n+1) ==> f^((n))(-1) = (1 / 3^(n+1) - 1 / 4^(n+1)) n! $

Valutando l'espressione per $n = 10$ si ricava immediatamente la derivata decima in $x_0 = -1$:

$ f^((10))(-1) = (1 / 3^11 - 1 / 4^11) dot 10! $

#tag-esame("Esami 2022–2025")
