#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Convergenza assoluta, Leibniz e serie di funzioni

=== Serie a termini di segno qualunque

I cinque criteri precedenti si applicano esclusivamente alle serie a termini positivi. Quando una serie $sum_(n = 0)^oo a_n$ presenta termini reali $a_n in RR$ di *segno qualunque*, positivi e negativi, lo studio diventa molto più complesso e dispone di pochi risultati generali; la prima strategia consiste nel ricondursi a una serie a termini positivi tramite il valore assoluto.

*Definizione (Convergenza assoluta e semplice).* Una serie $sum_(n = 0)^oo a_n$ si dice *assolutamente convergente* (o *converge assolutamente*) se converge la serie dei valori assoluti:

$ sum_(n = 0)^oo abs(a_n) < +oo $

Poiché $abs(a_n) >= 0$ per ogni $n$, la serie dei valori assoluti è a termini positivi e può essere analizzata con i criteri già visti. Per contrapposizione, la convergenza ordinaria della serie di partenza $sum_(n = 0)^oo a_n$ viene spesso chiamata *convergenza semplice*.

*Esempio 1 (Serie assolutamente convergente).* Si consideri la serie:

$ sum_(n = 1)^oo (-1)^(n + 1) / n^2 = 1 - 1 / 4 + 1 / 9 - 1 / 16 + dots $

Prendendo il valore assoluto del termine generale i segni scompaiono e si ottiene la serie armonica generalizzata con esponente $alpha = 2 > 1$:

$ sum_(n = 1)^oo abs((-1)^(n + 1) / n^2) = sum_(n = 1)^oo 1 / n^2 < +oo $

Poiché la serie dei valori assoluti converge, la serie data *converge assolutamente*.

*Teorema (Convergenza assoluta implica convergenza semplice).* Se una serie $sum_(n = 0)^oo a_n$ converge assolutamente, allora converge anche semplicemente:

$ sum_(n = 0)^oo abs(a_n) < +oo ==> sum_(n = 0)^oo a_n "converge" $

*Dimostrazione.* Si introduce la serie ausiliaria $sum_(n = 0)^oo (a_n + abs(a_n))$. Per la disuguaglianza $-abs(a_n) <= a_n <= abs(a_n)$ valgono entrambe le stime:
1. $a_n + abs(a_n) >= 0$ per ogni $n$, quindi la serie ausiliaria è a termini positivi;
2. $a_n + abs(a_n) <= abs(a_n) + abs(a_n) = 2 abs(a_n)$ per ogni $n$.

Per ipotesi $sum_(n = 0)^oo abs(a_n)$ converge, dunque converge anche $sum_(n = 0)^oo 2 abs(a_n) = 2 sum_(n = 0)^oo abs(a_n)$. Per il criterio del confronto converge allora $sum_(n = 0)^oo (a_n + abs(a_n))$. Riscrivendo $a_n = (a_n + abs(a_n)) - abs(a_n)$, per linearità si ha:

$ sum_(n = 0)^oo a_n = sum_(n = 0)^oo (a_n + abs(a_n)) - sum_(n = 0)^oo abs(a_n) $

Essendo differenza di due serie convergenti, la serie $sum_(n = 0)^oo a_n$ converge.

*Relazione tra gli insiemi.* Il teorema stabilisce che l'insieme delle serie *assolutamente convergenti* è contenuto in quello delle serie *convergenti* (semplicemente). Come mostrerà il controesempio della serie armonica a segni alterni, tale inclusione è *stretta*: la convergenza assoluta è una proprietà più forte della convergenza semplice.

=== Serie a termini di segno alterno

Quando una serie non converge assolutamente, lo studio della convergenza semplice nel caso di segni qualunque è in generale difficile. Fa eccezione la classe fondamentale delle *serie a termini di segno alterno*, in cui i segni $+$ e $-$ si alternano regolarmente.

Per evitare ambiguità, una serie a termini di segno alterno si scrive mettendo in evidenza il fattore oscillante $(-1)^n$ (oppure $(-1)^(n + 1)$ se si parte con segno positivo da $n = 1$) accanto a una successione positiva:

$ sum_(n = 0)^oo (-1)^n a_n quad "con" quad a_n > 0 quad forall n $

*Teorema (Criterio di Leibniz).* Sia $sum_(n = 0)^oo (-1)^n a_n$ una serie a termini di segno alterno ($a_n > 0$ per ogni $n$). Se valgono:
1. #ipotesi[tendenza a zero:] $lim_(n -> oo) a_n = 0$;
2. #ipotesi[decrescenza definitiva:] $a_(n + 1) <= a_n$ per ogni $n >= N$;

allora la serie *converge* (dimostrazione omessa).

*Esempio 2 (Serie armonica a segno alterno).* Si studi il carattere della serie:

$ sum_(n = 1)^oo (-1)^(n + 1) / n = 1 - 1 / 2 + 1 / 3 - 1 / 4 + dots $

- *Convergenza assoluta:* la serie dei valori assoluti è $sum_(n = 1)^oo 1 / n = +oo$ (serie armonica), quindi la serie *non converge assolutamente*.
- *Convergenza semplice:* ponendo $a_n = 1 / n > 0$, si verifica immediatamente che $lim_(n -> oo) 1 / n = 0$ e che $1 / (n + 1) <= 1 / n$ per ogni $n >= 1$. Per il criterio di Leibniz, la serie *converge semplicemente*.

Questo esempio conferma che esistono serie convergenti semplicemente ma non assolutamente.

==== Verifica pratica della decrescenza

Nell'applicazione del criterio di Leibniz, verificare $a_n -> 0$ si riduce a un calcolo di limite, mentre controllare direttamente la disuguaglianza discreta $a_(n + 1) <= a_n$ può risultare algebricamente scomodo. Conviene allora passare a una *funzione continua ausiliaria* $f(x)$ tale che $f(n) = a_n$ e studiarne la derivata prima: se $f'(x) < 0$ per $x >= x_0$, la funzione decresce su $[x_0, +oo)$ e la successione $a_n$ è definitivamente decrescente.

*Esempio 3 (Studio tramite derivata).* Si consideri $sum_(n = 0)^oo (-1)^n n^2 e^(-n)$, con $a_n = n^2 e^(-n)$. Poiché $lim_(n -> oo) n^2 e^(-n) = 0$, resta da verificare la monotonia tramite $f(x) = x^2 e^(-x)$:

$ f'(x) = 2 x e^(-x) - x^2 e^(-x) = x e^(-x) (2 - x) $

Per $x > 2$ i fattori $x$ ed $e^(-x)$ sono positivi mentre $(2 - x) < 0$, perciò $f'(x) < 0$. La funzione $f$ è decrescente su $[2, +oo)$, quindi $a_n = n^2 e^(-n)$ è decrescente per ogni $n >= 2$ e la serie *converge* per il criterio di Leibniz.

*Limiti della tendenza a zero.* Se $f(x) > 0$ e $lim_(x -> +oo) f(x) = 0$, la funzione non è automaticamente decrescente in modo definitivo: può oscillare infinite volte mentre tende a zero, causando infiniti cambi di segno di $f'(x)$ (e infiniti zeri di $f'(x) = 0$). Ciò richiede però la presenza di termini oscillanti come $sin x$ o $cos x$.

Per funzioni razionali o prive di termini trigonometrici il cambio di segno è invece limitato. Ad esempio, per $sum (-1)^n (n^2 + 3 n + 2) / (n^3 + 6 n + 9)$ la derivata di $f(x) = (x^2 + 3 x + 2) / (x^3 + 6 x + 9)$ ha numeratore di grado $4$ (al più $4$ radici reali), quindi $a_n$ è definitivamente decrescente.

#mappa-decisionale([Mappa 5 — Albero decisionale per le serie numeriche])[
  #table(
    columns: (1.2fr, 1.4fr, 1.4fr),
    inset: 4.5pt,
    [*Passo / Struttura di $a_n$*], [*Criterio da usare*], [*Esito*],
    [*1. Test preliminare*], [Calcola $lim_(n->oo) a_n$], [Se $!= 0$ o non esiste $=>$ *non converge*],
    [*2. Segno costante: fattoriali*], [*Rapporto:* $lim a_(n+1)/a_n = ell$], [$ell < 1$ conv., $ell > 1$ div., $ell = 1$ dubbio],
    [*3. Segno costante: potenze $(dots)^n$*], [*Radice:* $lim root(n, a_n) = ell$], [$ell < 1$ conv., $ell > 1$ div., $ell = 1$ dubbio],
    [*4. Segno costante: polinomi / Taylor*], [*Confronto asintotico* $a_n tilde.op c/n^alpha$], [Conv. $<=>$ $alpha > 1$ (o Taylor al 2° ordine!)],
    [*5. Segno costante con $log n$*], [*Integrale* (o $sum 1 / (n log^beta n)$)], [Conv. $<=>$ $beta > 1$],
    [*6. Segno variabile / alterno*], [Prima *assoluta* ($sum |a_n|$); poi *Leibniz*], [Assol. conv. $=>$ conv.; Leibniz per $(-1)^n a_n$],
  )
]

#nota-attenzione(titolo: "Trappole d'esame — Serie numeriche")[
  - *Non spezzare mai* $sum (a_n + b_n)$ in $sum a_n + sum b_n$ prima di sapere che *entrambe* convergono!
  - *Indice iniziale:* la somma della serie geometrica $1/(1-q)$ vale solo partendo da $n = 0$; se parte da $n = 1$ o $n = 2$, sottrai i primi termini mancanti.
  - *Confronto asintotico:* richiede termini di *segno costante* (definitivamente): con $(-1)^n$ o $sin n$ non si usa direttamente il confronto asintotico senza valore assoluto o cancellazione!
]

=== Serie di funzioni

Le serie numeriche costituiscono la base tecnica per studiare le *serie di funzioni*, strumento fondamentale nelle applicazioni ingegneristiche. Data una successione di funzioni reali di una variabile definite sullo stesso dominio $A subset RR$, ossia $f_0, f_1, f_2, dots$ con $f_n: A -> RR$, si definisce *serie di funzioni* la somma formale:

$ sum_(n = 0)^oo f_n (x) $

Fissato un punto $x_0 in A$, ogni termine $f_n (x_0)$ è un numero reale e la serie valutata in $x_0$, cioè $sum_(n = 0)^oo f_n (x_0)$, si riduce a una *serie numerica*. Ad esempio, per $f_n (x) = n / (x^n + 1)$ su $[0, +oo)$, scegliendo $x_0 = 2$ si ottiene la serie numerica $sum_(n = 0)^oo n / (2^n + 1)$.

*Definizione (Convergenza puntuale e funzione somma).*
- La serie $sum_(n = 0)^oo f_n (x)$ *converge nel punto* $x_0 in A$ se converge la serie numerica $sum_(n = 0)^oo f_n (x_0)$, ovvero se esiste finito il limite delle somme parziali $lim_(N -> oo) sum_(n = 0)^N f_n (x_0) in RR$.
- La serie *converge nell'insieme* $A subset RR$ se converge in ogni punto $x_0 in A$. Su tale insieme resta definita la *funzione somma* $S: A -> RR$:
  $ S(x) = sum_(n = 0)^oo f_n (x) quad forall x in A $

*Esempio 4 (Serie geometrica come serie di funzioni).* La serie geometrica numerica $sum_(n = 0)^oo q^n$ converge per $abs(q) < 1$ alla somma $1 / (1 - q)$. Sostituendo il parametro $q$ con la variabile $x$, si ottiene la serie di funzioni:

$ sum_(n = 0)^oo x^n = 1 + x + x^2 + x^3 + dots $

Essa converge sull'insieme $A = (-1, 1)$, dove definisce esattamente la funzione razionale:

$ sum_(n = 0)^oo x^n = 1 / (1 - x) quad forall x in (-1, 1) $

Il problema centrale nello studio di una serie di funzioni consiste nel determinarne l'*insieme di convergenza*, ossia l'insieme degli $x in RR$ per cui la serie converge:

$ { x in RR mid(|) sum_(n = 0)^oo f_n (x) "converge" } $

=== Serie di potenze

Una classe particolarmente importante e trattabile di serie di funzioni è quella delle *serie di potenze*, in cui i termini generali hanno la forma $f_n (x) = a_n (x - x_0)^n$:

$ sum_(n = 0)^oo a_n (x - x_0)^n = a_0 + a_1 (x - x_0) + a_2 (x - x_0)^2 + dots $

Qui $a_n in RR$ sono i *coefficienti* e $x_0 in RR$ è il *centro* della serie. Per $a_n = 1$ per ogni $n$ e $x_0 = 0$ si ritrova la serie geometrica $sum_(n = 0)^oo x^n$.

*Riduzione al centro nell'origine.* Data una serie centrata in $x_0$, il cambio di variabile $t = x - x_0$ la trasforma in una serie centrata in $0$:

$ sum_(n = 0)^oo a_n (x - x_0)^n limits(arrow.r)^(t = x - x_0) sum_(n = 0)^oo a_n t^n $

Questa sostituzione non comporta alcuna perdita di informazione: se la serie in $t$ converge in un punto $t_0$, la serie di partenza converge per $x - x_0 = t_0$, cioè in $x = x_0 + t_0$, e viceversa. L'insieme di convergenza in $x$ coincide quindi con quello in $t$ traslato di $x_0$.

*Esempio 5 (Traslazione dell'insieme di convergenza).* Se la serie $sum_(n = 0)^oo a_n t^n$ converge nell'intervallo $(-2, 2)$, allora la serie centrata in $x_0 = 4$, ossia $sum_(n = 0)^oo a_n (x - 4)^n$, converge quando $x - 4 in (-2, 2)$, vale a dire per $x in (2, 6)$.

Senza perdita di generalità, la teoria si concentra quindi sulle *serie di potenze centrate in $x_0 = 0$*, con l'obiettivo di caratterizzarne sistematicamente l'insieme di convergenza:

$ sum_(n = 0)^oo a_n x^n, quad { x in RR mid(|) sum_(n = 0)^oo a_n x^n "converge" } $
