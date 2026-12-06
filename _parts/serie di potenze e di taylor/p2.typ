#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Somma, derivazione, integrazione e serie di Taylor

=== Somma di serie di potenze

Date due serie di potenze $sum_(n=0)^oo a_n x^n$ e $sum_(n=0)^oo b_n x^n$ con raggi di convergenza rispettivamente $R_a$ e $R_b$, la loro *serie somma* si ottiene sommando termine a termine i coefficienti delle potenze omologhe:

$ sum_(n=0)^oo (a_n + b_n) x^n $

Indicato con $R$ il raggio di convergenza della serie somma, vale in generale la stima dal basso:

$ R >= min {R_a, R_b} $

*Caso generale ($R_a != R_b$).* Se i due raggi sono distinti, la disuguaglianza diventa un'uguaglianza esatta:

$ R = min {R_a, R_b} $

Infatti, nell'intervallo più piccolo convergono entrambe le serie, mentre nella corona compresa tra i due raggi una serie converge e l'altra diverge: la somma può quindi convergere solo sull'intersezione dei due intervalli.

*Caso particolare ($R_a = R_b$).* Quando i raggi coincidono, i termini responsabili della divergenza possono elidersi e il raggio della somma può superare quello delle serie di partenza. Ad esempio, se $sum_(n=0)^oo a_n x^n$ ha raggio $3$ e $sum_(n=0)^oo b_n x^n$ ha raggio $1$, la serie somma $sum_(n=0)^oo (a_n + b_n) x^n$ ha raggio $1$; sommando quest'ultima a $sum_(n=0)^oo (-b_n) x^n$ (anch'essa di raggio $1$) si riottiene $sum_(n=0)^oo a_n x^n$, che ha raggio $3 > 1$.

*Esempio.* Determinare il raggio di convergenza della serie:

$ sum_(n=0)^oo (1 + 1 / 2^n) x^n = sum_(n=0)^oo x^n + sum_(n=0)^oo 1 / 2^n x^n $

Calcolando i raggi delle due serie addende con la formula della radice si ricava:

$ lim_(n -> oo) root(n, 1) = 1 => R_1 = 1, quad lim_(n -> oo) root(n, 1 / 2^n) = 1 / 2 => R_2 = 2 $

Poiché $R_1 != R_2$, la serie somma ha raggio $R = min {1, 2} = 1$.

#nota-esame(titolo: "Nota d'esame — Raggio della somma e serie derivate")[
  - Se $R_a != R_b$, allora *$R = min {R_a, R_b}$* esatto; solo se $R_a = R_b$ il raggio può crescere per cancellazione.
  - Moltiplicare $a_n$ per polinomi o fattori come $n$, $1/n$, $(3n+2)$ *non cambia* $R$, perché $root(n, n) arrow.r 1$.
]

=== Derivazione e integrazione delle serie di potenze

A differenza delle generiche serie di funzioni, le serie di potenze si comportano rispetto alle operazioni di derivazione e integrazione come polinomi: le due operazioni possono essere scambiate con il simbolo di somma infinita all'interno dell'intervallo di convergenza.

==== Derivazione termine a termine

Sia $sum_(n=0)^oo a_n x^n$ una serie di potenze con raggio di convergenza $R > 0$, e sia $S(x) = sum_(n=0)^oo a_n x^n$ la sua *funzione somma*, definita almeno su $(-R, R)$ (ed eventualmente negli estremi).

*Proposizione (Derivazione termine a termine).* La funzione $S(x)$ è derivabile in $(-R, R)$ e la sua derivata si calcola derivando ciascun termine della serie:

$ S'(x) = sum_(n=0)^oo n a_n x^(n-1) = sum_(n=1)^oo n a_n x^(n-1) $

Inoltre, la serie delle derivate conserva esattamente lo stesso raggio di convergenza $R$ della serie di partenza.

*Verifica sul raggio di convergenza.* Applicando la formula della radice ai coefficienti della serie derivata (il cui termine $n = 0$ è nullo), si ha:

$ lim_(n -> oo) root(n, abs(n a_n)) = lim_(n -> oo) root(n, n) dot root(n, abs(a_n)) = 1 dot 1 / R = 1 / R $

Per giustificare il passaggio $lim_(n -> oo) root(n, n) = 1$, si riscrive la radice in forma esponenziale: per ogni esponente reale $alpha in RR$ vale infatti

$ lim_(n -> oo) root(n, n^alpha) = lim_(n -> oo) e^(alpha (log n) / n) = e^0 = 1 $

Poiché il limite della radice $n$-esima coincide con $1 / R$, la serie derivata ha ancora raggio $R$.

*Regolarità $C^oo$.* La serie derivata è a sua volta una serie di potenze con raggio $R > 0$, quindi soddisfa nuovamente le ipotesi della proposizione ed è derivabile termine a termine:

$ sum_(n=0)^oo a_n x^n stretch(arrow.r, size: #1.6em)^"D" sum_(n=0)^oo n a_n x^(n-1) stretch(arrow.r, size: #1.6em)^"D" sum_(n=0)^oo n(n - 1) a_n x^(n-2) stretch(arrow.r, size: #1.6em)^"D" dots $

Iterando il procedimento indefinitamente, si conclude che *la somma di ogni serie di potenze con $R > 0$ è una funzione di classe $C^oo ((-R, R))$*, ossia derivabile infinite volte, e che *la derivata della serie coincide con la serie delle derivate*.

==== Integrazione termine a termine

*Proposizione (Integrazione termine a termine).* Sia $sum_(n=0)^oo a_n x^n$ una serie di potenze con #ipotesi[raggio di convergenza $R > 0$] e funzione somma $S(x)$. Per ogni #ipotesi[$x in (-R, R)$] vale:

$ integral_0^x S(t) dif t = integral_0^x (sum_(n=0)^oo a_n t^n) dif t = sum_(n=0)^oo a_n integral_0^x t^n dif t = sum_(n=0)^oo a_n x^(n+1) / (n + 1) $

La serie integrata conserva lo stesso raggio di convergenza $R$ (poiché $root(n, n + 1) -> 1$ per $n -> oo$).

Questa proprietà estende alle somme infinite delle serie di potenze la *linearità dell'integrale*: *l'integrale della serie è la serie degli integrali*. Per serie di funzioni generiche tale scambio non è in generale lecito.

*Esempio applicativo (sviluppo di $log(1 + x)$).* Si consideri la serie geometrica di ragione $-t$, convergente per $abs(-t) = abs(t) < 1$, ossia in $(-1, 1)$:

$ S(t) = sum_(n=0)^oo (-t)^n = 1 / (1 - (-t)) = 1 / (1 + t) quad forall t in (-1, 1) $

Fissato $x in (-1, 1)$ e integrando entrambi i membri tra $0$ e $x$ termine a termine, si ottiene:

$ integral_0^x S(t) dif t = sum_(n=0)^oo (-1)^n integral_0^x t^n dif t = sum_(n=0)^oo (-1)^n x^(n+1) / (n + 1) = x - x^2 / 2 + x^3 / 3 - x^4 / 4 + dots $

Poiché il primo membro vale direttamente $integral_0^x 1 / (1 + t) dif t = log(1 + x)$, si ricava la rappresentazione esatta su $(-1, 1)$:

$ log(1 + x) = sum_(n=0)^oo (-1)^n x^(n+1) / (n + 1) = x - x^2 / 2 + x^3 / 3 - x^4 / 4 + dots $

A differenza della formula di Taylor troncata al grado $N$ con resto $o(x^N)$, la somma dell'intera serie infinita riproduce esattamente la funzione su tutto $(-1, 1)$.

=== Serie di Taylor

Una serie di potenze $sum_(n=0)^oo a_n (x - x_0)^n$ è un caso particolare di *serie di funzioni* $sum_(n=0)^oo f_n (x)$ ottenuto scegliendo $f_n (x) = a_n (x - x_0)^n$. Fissando in modo canonico i coefficienti $a_n$ a partire dalle derivate di una funzione regolare, si ottiene la serie di Taylor.

*Definizione (Serie di Taylor).* Siano $I subset.eq RR$ un intervallo, $x_0 in I$ e $f: I -> RR$ una funzione di classe $C^oo (I)$. Si chiama *serie di Taylor* di $f$ centrata in $x_0$ la serie di potenze:

$ sum_(n=0)^oo (f^((n))(x_0)) / n! (x - x_0)^n quad (a_n = (f^((n))(x_0)) / n!) $

*Polinomi di Taylor.* La somma parziale (ridotta) di grado $N$ della serie di Taylor,

$ sum_(n=0)^N (f^((n))(x_0)) / n! (x - x_0)^n $

coincide con il *polinomio di Taylor* di $f$ di grado $N$ centrato in $x_0$.

*Esempio ($f(x) = e^x$, $x_0 = 0$).* Poiché $f^((n))(x) = e^x$ per ogni $n >= 0$, si ha $f^((n))(0) = 1$. La serie di Taylor di $e^x$ centrata nell'origine è pertanto:

$ sum_(n=0)^oo (f^((n))(0)) / n! x^n = sum_(n=0)^oo 1 / n! x^n $

==== Problemi di convergenza e controesempio

Costruita la serie di Taylor di una generica funzione $f in C^oo (I)$ in $x_0$, si pongono due questioni distinte:
1. *Convergenza non banale:* la serie di Taylor ha raggio di convergenza $R > 0$, ossia converge in un intorno di $x_0$ (oltre che nel centro)?
2. *Convergenza alla funzione:* se $R > 0$, la somma della serie coincide con $f(x)$?

La risposta a entrambe le domande è *in generale negativa*: esistono funzioni di classe $C^oo$ la cui serie di Taylor ha raggio $R = 0$ (risultato di dimostrazione complessa), ed esistono funzioni di classe $C^oo$ la cui serie di Taylor converge ovunque ma a una funzione diversa da $f$.

*Controesempio.* Si consideri la funzione $f: RR -> RR$ definita a tratti da:

$ f(x) = cases(e^(-1/x) & "se" x > 0, 0 & "se" x <= 0) $

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Andamento grafico.* La funzione è identicamente nulla per $x <= 0$, si raccorda con continuità nell'origine ($lim_(x -> 0^+) e^(-1/x) = 0$) e cresce in modo estremamente piatto per $x > 0$, tendendo all'asintoto orizzontale $y = 1$ per $x -> +oo$.
  ],
  [
    #img-flag("appunti_an2-c9-p2-01", pagina: 13, src: "page_12_chart_2.jpg", kind: "diagram", desc: "Piano cartesiano con assi x e y: grafico della funzione definita a tratti f(x) = 0 per x <= 0 e f(x) = e^(-1/x) per x > 0. La curva vale 0 sul semiasse x <= 0, si raccorda nell'origine (0, 0) in modo estremamente piatto (lim_(x -> 0^+) e^(-1/x) = 0) e cresce per x > 0 tendendo all'asintoto orizzontale tratteggiato y = 1 per x -> +infinito.")
  ],
)

#v(0.8em)

Per $x != 0$, la derivata prima vale $f'(x) = e^(-1/x) / x^2$ per $x > 0$ e $f'(x) = 0$ per $x < 0$. Poiché l'esponenziale prevale su qualsiasi potenza, entrambi i limiti laterali nell'origine si annullano:

$ lim_(x -> 0^-) f'(x) = 0, quad lim_(x -> 0^+) e^(-1/x) / x^2 = 0 => f "derivabile in" 0 "con" f'(0) = 0 $

Iterando il controllo sulle derivate di ordine superiore, si verifica che $f in C^oo (RR)$ e che $f^((n))(0) = 0$ per ogni $n >= 0$. Tutti i coefficienti della sua serie di Taylor centrata in $0$ risultano quindi nulli: la serie converge su tutto $RR$ ($R = +oo$) alla funzione identicamente nulla, che differisce da $f(x)$ per ogni $x > 0$:

$ sum_(n=0)^oo (f^((n))(0)) / n! x^n = sum_(n=0)^oo 0 dot x^n = 0 != f(x) quad forall x > 0 $

=== Funzioni analitiche

Le funzioni per cui entrambe le questioni precedenti hanno risposta affermativa costituiscono una classe speciale di funzioni infinitamente derivabili.

*Definizione (Funzione analitica).* Siano $I subset.eq RR$ un intervallo, $x_0 in I$ e $f: I -> RR$ di classe $C^oo (I)$. La funzione $f$ si dice *analitica in $x_0$* se la sua serie di Taylor centrata in $x_0$ converge a $f$ in un intorno di $x_0$ (con raggio $R > 0$), ossia esiste $delta > 0$ tale che:

$ sum_(n=0)^oo (f^((n))(x_0)) / n! (x - x_0)^n = f(x) quad forall x in (x_0 - delta, x_0 + delta) inter I $

Se $f$ è analitica in ogni punto $x_0 in I$, si dice che $f$ è *analitica nell'intervallo $I$*.

*Gerarchia delle classi di regolarità.* L'insieme delle funzioni analitiche è contenuto strettamente in $C^oo$, a sua volta contenuto nella catena $dots subset C^2 subset C^1 subset C^0$ delle funzioni continue. Il controesempio $e^(-1/x)$ (per $x > 0$) risiede in $C^oo \\ {"analitiche"}$, provando che la sola regolarità $C^oo$ non garantisce l'analiticità.

Stabilire se una funzione $C^oo$ sia analitica richiede criteri specifici (oggetto della lezione successiva). Tale proprietà è decisiva nelle applicazioni perché trasforma una serie formale di Taylor in una vera rappresentazione della funzione: ad esempio, una volta provato che $e^x$ è analitica, segue l'identità:

$ e^x = sum_(n=0)^oo x^n / n! $
