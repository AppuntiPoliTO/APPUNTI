#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Calcolo differenziale

#nota[
  *Notazione del capitolo.* $x_0$ indica un punto interno al dominio $A = dom f$ in cui si studia la derivabilità (mentre $xbar in Rbar$ indica il punto di limite nei teoremi asintotici come de l'Hôpital), $B(x_0)$ un suo intorno, $B_delta^+(x_0) = [x_0, x_0 + delta)$ e $B_delta^-(x_0) = (x_0 - delta, x_0]$ gli intorni destro e sinistro. $Rbar = RR union {-infinity, +infinity}$ è la retta reale estesa e $log$ indica il logaritmo naturale.
]

Se il concetto di limite permette di descrivere a quale valore si avvicina una funzione e la continuità garantisce l'assenza di discontinuità, il calcolo differenziale fa un passo decisivo in più: misura *quanto velocemente* varia la funzione e sostituisce localmente una curva qualunque con una retta — la retta tangente — aprendo così la strada allo studio di monotonia, estremi locali, forme indeterminate e approssimazioni polinomiali.

// ============================================================
== Tangenti, Differenziabilità e Derivata
// ============================================================

L'idea geometrica della derivata nasce dal problema di trovare la *retta tangente* al grafico di una funzione in un punto $P_0(x_0, f(x_0))$: tracciamo una *retta secante* passante per $P_0(x_0, f(x_0))$ e un secondo punto mobile $P(x, f(x))$ sul grafico, poi facciamo tendere $x -> x_0$ osservando la posizione limite assunta dalla secante.

#align(center)[
  #include "figs/calcolo_differenziale_riassunto/calcolo_differenziale_riassunto-fig01.typ"
]
#dida[La retta secante per $P_0(x_0, f(x_0))$ e $P(x, f(x))$ ha pendenza data dal rapporto incrementale $(f(x) - f(x_0)) / (x - x_0) = tan alpha$.]

Sia dunque $f : A -> RR$ con $A = dom f$ e $x_0$ punto *interno* ad $A$ (esiste $B(x_0) subset.eq A$). Per ogni $x in B(x_0) without {x_0}$, la pendenza della secante è il *rapporto incrementale*:
$
  (f(x) - f(x_0)) / (x - x_0) = tan alpha,
$
e la retta secante passante per $P_0(x_0, f(x_0))$ e $P(x, f(x))$ ha equazione:
$
  y = f(x_0) + (f(x) - f(x_0)) / (x - x_0) (x - x_0).
$
In termini fisici, se $s = s(t)$ è la legge oraria di un moto rettilineo, il rapporto incrementale:
$
  (s(t) - s(t_0)) / (t - t_0)
$
rappresenta la *velocità media* nell'intervallo $[t_0, t]$, mentre il suo limite per $t -> t_0$ fornisce la *velocità istantanea* all'istante $t_0$.

Da questa costruzione emerge perché la derivabilità sia una proprietà *locale* su un intorno intero di $x_0$: per ruotare la retta secante fino alla tangente occorre scegliere punti $x$ sia a destra sia a sinistra di $x_0$. Inoltre, la secante converge a una retta non verticale *solo* se $Delta y = f(x) - f(x_0)$ tende a $0$ almeno con la rapidità di $Delta x = x - x_0$.

Questa osservazione anticipa l'implicazione tra derivabilità e continuità, chiarendo anche perché il viceversa sia falso: una curva continua può presentare un punto angoloso (pendenze finite ma diverse a destra e sinistra, come $|x|$) oppure un tratto istantaneamente verticale (come $root(3, x)$), casi in cui la continuità sussiste ma manca un'unica retta tangente non verticale.

=== Definizione di differenziabilità e derivata

Invece di partire dal rapporto incrementale come al liceo, partiamo dall'*approssimazione lineare* (differenziabilità) perché è l'impostazione che si estende direttamente alle funzioni di più variabili; subito dopo mostriamo che in una variabile le due definizioni sono perfettamente equivalenti.

#domanda-esame(numero: 13)[Scrivere la definizione di funzione derivabile in un punto $x_0$ del suo dominio e dimostrare che la derivabilità in $x_0$ implica la continuità in $x_0$.]

*Definizione 2.1.1 (Differenziabilità e derivata).* Sia $f : A = dom f -> RR$ e #ipotesi[$x_0$ un punto interno ad $A$]. Si dice che $f$ è *differenziabile* (o *derivabile*) in $x_0$ se esistono una costante $alpha in RR$ e un intorno $B(x_0) subset.eq A$ tali che, per ogni $x in B(x_0)$:
$
  f(x) = f(x_0) + alpha (x - x_0) + o(x - x_0) quad "per " x -> x_0.
$
L'espressione $o(x - x_0)$ indica che la differenza tra la curva $f(x)$ e la funzione affine $f(x_0) + alpha (x - x_0)$ si annulla *più velocemente* di $x - x_0$ quando $x -> x_0$. Il numero $alpha$ (che risulta unico) si chiama *derivata* di $f$ in $x_0$ e si indica con $f'(x_0) = (dif f) / (dif x) (x_0) = dif_x f(x_0)$. Ponendo $h = x - x_0$, si ottiene la *prima formula dell'incremento finito*:
$
  f(x_0 + h) = f(x_0) + f'(x_0) h + o(h) quad "per " h -> 0.
$
La retta di equazione $y = f(x_0) + f'(x_0)(x - x_0)$ si chiama *retta tangente* al grafico di $f$ nel punto $(x_0, f(x_0))$.

*Proposizione 2.1.1 (Equivalenza col rapporto incrementale).* Per funzioni di una variabile reale, $f$ è derivabile in $x_0$ (interno ad $A$) se e solo se esiste finito il limite del rapporto incrementale:
$
  f'(x_0) = lim_(x -> x_0) (f(x) - f(x_0)) / (x - x_0) = lim_(h -> 0) (f(x_0 + h) - f(x_0)) / h in RR.
$

#dimostrazione(titolo: "Dimostrazione (Proposizione 2.1.1)")[
  Per $x -> x_0$ (con $x != x_0$) dividiamo entrambi i membri della definizione di differenziabilità per $x - x_0$:
  $
    f(x) = f(x_0) + alpha(x - x_0) + o(x - x_0) <==> (f(x) - f(x_0)) / (x - x_0) = alpha + (o(x - x_0)) / (x - x_0).
  $
  Passando al limite per $x -> x_0$, poiché $(o(x - x_0)) / (x - x_0) -> 0$, si ottiene:
  $
    lim_(x -> x_0) (f(x) - f(x_0)) / (x - x_0) = alpha in RR,
  $
  che prova l'equivalenza tra le due caratterizzazioni e l'unicità di $alpha = f'(x_0)$.
]

#esempio[
  Per $f(x) = sin x$ in $x_0 = 0$, si ha $f(0) = 0$ e $f'(0) = cos 0 = 1$, quindi vicino all'origine la curva si confonde con la bisettrice $y = x$: vale $sin x = x + o(x)$ per $x -> 0$.
]

Se una funzione ammette retta tangente (non verticale) in $x_0$, non può presentare salti o interruzioni in $x_0$: questo è il significato del Teorema 2.1.1.

*Teorema 2.1.1 (Derivabilità implica continuità).* Sia #ipotesi[$x_0$ interno ad $A = dom f$]. Allora:
$
  f " derivabile in " x_0 ==> f " continua in " x_0.
$

#dimostrazione(titolo: "Dimostrazione (Teorema 2.1.1)")[
  Poiché $x_0$ è interno ad $A$, è punto di accumulazione per $A$; quindi $f$ è continua in $x_0$ se e solo se $lim_(x -> x_0) f(x) = f(x_0)$.

  Dalla derivabilità in $x_0$ vale lo sviluppo locale $f(x) = f(x_0) + f'(x_0)(x - x_0) + o(x - x_0)$ per $x -> x_0$. Passando al limite:
  $
    lim_(x -> x_0) f(x) = lim_(x -> x_0) [f(x_0) + f'(x_0)(x - x_0) + o(x - x_0)] = f(x_0) + 0 + 0 = f(x_0).
  $
  Pertanto il limite in $x_0$ coincide con $f(x_0)$ e $f$ è continua in $x_0$.
]

#nota-attenzione(titolo: "Attenzione — Definizione di derivabilità vs continuità", tag: [Feedback 07/02/2025])[
  La continuità in $x_0$ *non* fa parte della definizione di derivabilità: è una conseguenza da dimostrare (Teorema 2.1.1). Il viceversa è falso: una funzione può essere continua ma non derivabile in $x_0$ (es. $f(x) = |x|$ in $0$). Per contronominale, se $f$ *non* è continua in $x_0$, allora *non* può essere derivabile in $x_0$.
]

Dalla definizione di limite del rapporto incrementale e dai limiti notevoli del Cap. 1 discendono le derivate delle principali funzioni elementari; ad esempio, per $f(x) = x^2$:
$
  f'(x) = lim_(h -> 0) ((x + h)^2 - x^2) / h = lim_(h -> 0) (2 x h + h^2) / h = lim_(h -> 0) (2 x + h) = 2 x.
$

*Derivate delle funzioni elementari:*
#block(breakable: false)[
  #table(
    columns: (1fr, 1fr, 1fr, 1fr),
    fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
    text(fill: c-tabella-head-text, weight: "bold")[$f(x)$],
    text(fill: c-tabella-head-text, weight: "bold")[$f'(x)$],
    text(fill: c-tabella-head-text, weight: "bold")[$f(x)$],
    text(fill: c-tabella-head-text, weight: "bold")[$f'(x)$],
    [$k$ (costante)], [$0$], [$e^x$], [$e^x$],
    [$a x + b$], [$a$], [$a^x quad (a > 0, a != 1)$], [$(log a) a^x$],
    [$x^alpha quad (x > 0, alpha in RR)$], [$alpha x^(alpha - 1)$], [$log x quad (x > 0)$], [$display(1 / x)$],
    [$sin x$], [$cos x$], [$cos x$], [$-sin x$],
  )
]

// ============================================================
== Derivate laterali e Punti di non derivabilità
// ============================================================

Quando studiamo una funzione su un intervallo chiuso $[a, b]$ (dove agli estremi ci si può avvicinare solo da un lato) oppure analizziamo una funzione continua in un punto di giunzione o dove si annulla un argomento di modulo/radice, conviene separare il comportamento a destra e a sinistra di $x_0$.

*Definizione 2.2.1 (Derivate laterali e su intervalli chiusi).*
- Se esiste $B_delta^+(x_0) = [x_0, x_0 + delta) subset.eq dom f$, la *derivata destra* di $f$ in $x_0$ è (se esiste finita):
  $
    f'_+(x_0) = lim_(x -> x_0^+) (f(x) - f(x_0)) / (x - x_0) in RR.
  $
- Se esiste $B_delta^-(x_0) = (x_0 - delta, x_0] subset.eq dom f$, la *derivata sinistra* di $f$ in $x_0$ è (se esiste finita):
  $
    f'_-(x_0) = lim_(x -> x_0^-) (f(x) - f(x_0)) / (x - x_0) in RR.
  $
- Su $[a, b]$ ($a < b$), si dice che $f$ è *derivabile su $[a, b]$* se è derivabile su $(a, b)$ ed esistono finite $f'_+(a)$ e $f'_-(b)$.

*Proposizione 2.2.1.* Se $x_0$ è interno a $dom f$, $f$ è derivabile in $x_0$ se e solo se esistono finite e uguali le due derivate laterali: $f'_+(x_0) = f'_-(x_0) = f'(x_0)$.

Un punto $x_0$ interno a $dom f$ in cui $f$ è #ipotesi[continua ma non derivabile] si dice *punto di non derivabilità*. Calcolando i limiti destro e sinistro del rapporto incrementale (quando esistono in $Rbar$), si presentano tre situazioni geometriche tipiche:

#figrid(
  [
    *1. Punto angoloso:* esistono i limiti destro e sinistro del rapporto incrementale ma risultano diversi ($f'_+(x_0) != f'_-(x_0)$), entrambi finiti oppure uno finito e l'altro infinito ($plus.minus infinity$). Geometricamente, arrivando da sinistra e da destra il grafico forma un angolo netto con due semirette tangenti distinte. \
    _Esempio:_ $f(x) = |x|$ in $x_0 = 0$, dove $f'_-(0) = -1 != 1 = f'_+(0)$.
  ],
  include "figs/calcolo_differenziale_riassunto/calcolo_differenziale_riassunto-fig02.typ",
  columns: (0.95fr, 1.05fr),
)

#figrid(
  [
    *2. Punto di cuspide:* i limiti destro e sinistro del rapporto incrementale sono entrambi infiniti ma di *segno discorde*, cioè le due branche arrivano in $(x_0, f(x_0))$ con pendenza verticale opposta formando una punta verticale acuta:
    $
      lim_(x -> x_0^+) (f(x) - f(x_0)) / (x - x_0) &= plus.minus infinity, \
      lim_(x -> x_0^-) (f(x) - f(x_0)) / (x - x_0) &= minus.plus infinity.
    $
    _Esempio:_ $f(x) = sqrt(|x|)$ (oppure $root(3, x^2)$) in $x_0 = 0$.
  ],
  include "figs/calcolo_differenziale_riassunto/calcolo_differenziale_riassunto-fig03.typ",
  columns: (0.95fr, 1.05fr),
)

#figrid(
  [
    *3. Flesso a tangente verticale:* il limite bilaterale del rapporto incrementale esiste infinito con *segno concorde* da destra e da sinistra:
    $
      lim_(x -> x_0) (f(x) - f(x_0)) / (x - x_0) = +infinity quad ("oppure " -infinity).
    $
    La curva attraversa verticalmente la retta $x = x_0$, che diventa la retta tangente in $(x_0, f(x_0))$. \
    _Esempio:_ $f(x) = root(3, x)$ in $x_0 = 0$.
  ],
  include "figs/calcolo_differenziale_riassunto/calcolo_differenziale_riassunto-fig04.typ",
  columns: (0.95fr, 1.05fr),
)

_(Agli estremi del dominio — ad es. quando $dom f inter (x_0 - delta, x_0 + delta) = [x_0, x_0 + delta)$ — si parla analogamente di *punto a tangente verticale* se $f$ è continua in $x_0$ e $lim_(x -> x_0^+) (f(x) - f(x_0)) / (x - x_0) = plus.minus infinity$, e simmetricamente sul lato sinistro.)_



*Altri casi:* almeno uno dei limiti laterali del rapporto incrementale *non esiste* in $Rbar$, ad esempio per oscillazioni rapide attorno a $x_0$.

#esempio(titolo: [Confronto classico in $x_0 = 0$: $x sin(1/x)$ vs $x^2 sin(1/x)$])[
  - $f(x) = x sin(1/x)$ per $x != 0$, $f(0) = 0$ è *continua* in $0$ (per i due carabinieri), ma *non* è derivabile in $0$ perché il rapporto incrementale $(f(x) - f(0))/x = sin(1/x)$ oscilla senza limite tra $-1$ e $1$.
  - $g(x) = x^2 sin(1/x)$ per $x != 0$, $g(0) = 0$ ha invece rapporto incrementale $g(x)/x = x sin(1/x) -> 0$: quindi $g$ è *derivabile* in $0$ con $g'(0) = 0$, pur avendo derivata $g'(x) = 2x sin(1/x) - cos(1/x)$ priva di limite per $x -> 0$ ($g$ è derivabile ovunque ma $g in.not C^1 (RR)$).
]

#nota-attenzione(titolo: [Attenzione — Dominio di $f'$, rami puntuali e continuità per i punti singolari], tag: [Feedback 22/01/2025 · 07/02/2025])[
  1. *Sempre $dom(f') subset.eq dom f$:* non estendere mai $dom(f')$ cercando il "dominio massimale" della formula ottenuta derivando! Se un punto non sta in $dom f$, $f'$ non è definita lì e non ha senso classificarlo come cuspide o punto angoloso.
  2. *Mai derivare un ramo puntuale:* in una funzione definita a tratti con un valore isolato (es. $f(0) = 2$), *non* si può scrivere $f'(0) = (2)' = 0$! La derivata dipende da un intorno di $0$: se $f$ è discontinua in $0$, non è derivabile in $0$.
  3. *Continuità obbligatoria:* le classificazioni di punto angoloso, cuspide, tangente verticale (e il teorema del tappabuchi) si applicano *solo* se $x_0 in dom f$ e $f$ è continua in $x_0$.
]

#esempio(titolo: "Esempio svolto: analisi di un punto di raccordo")[
  Studiamo la continuità e derivabilità in $x_0 = 0$ della funzione definita su tutto $RR$:
  $
    f(x) = cases(
      x^2 + 2x & "se " x >= 0,
      sin(3x) & "se " x < 0.
    )
  $
  1. *Continuità:* in $x_0 = 0 in dom f$ si ha $f(0) = 0$, $lim_(x -> 0^+) f(x) = 0$ e $lim_(x -> 0^-) f(x) = 0$, dunque $f$ è continua in $0$ (e su tutto $RR$ perché definita da funzioni elementari sui due rami aperti).
  2. *Rapporto incrementale:*
     $
       lim_(x -> 0^+) (f(x) - f(0))/x = lim_(x -> 0^+) (x^2 + 2x)/x = 2, quad quad lim_(x -> 0^-) (f(x) - f(0))/x = lim_(x -> 0^-) (sin(3x))/x = 3.
     $
  Poiché $f'_+(0) = 2 != 3 = f'_-(0)$ (entrambi finiti), $x_0 = 0$ è un *punto angoloso*.
]

// ============================================================
== Algebra delle derivate e Derivata dell'inversa
// ============================================================

Le regole di derivazione permettono di calcolare la derivata di qualunque combinazione di funzioni elementari senza tornare ogni volta al limite del rapporto incrementale. Occorre però ricordare che tutte queste formule valgono nei punti interni in cui *tutte le funzioni componenti sono già derivabili*; eventuali punti eccezionali vanno poi verificati a parte con il rapporto incrementale o il teorema del tappabuchi.

Se $f$ e $g$ sono derivabili in un punto $x_0$ interno a $dom f inter dom g$:
1. *Linearità:* $(alpha f + beta g)'(x_0) = alpha f'(x_0) + beta g'(x_0)$ per ogni $alpha, beta in RR$.
2. *Prodotto (regola di Leibniz):* $(f dot g)'(x_0) = f'(x_0) g(x_0) + f(x_0) g'(x_0)$.
3. *Reciproco e rapporto* (se $g(x_0) != 0$):
   $
     (1 / g)'(x_0) = - (g'(x_0)) / ([g(x_0)]^2), quad quad (f / g)'(x_0) = (f'(x_0) g(x_0) - f(x_0) g'(x_0)) / ([g(x_0)]^2).
   $
   _Esempio:_ $(tan x)' = ((sin x)/(cos x))' = (cos^2 x + sin^2 x)/(cos^2 x) = 1 / (cos^2 x) = 1 + tan^2 x$.

Nella derivazione di una composizione $g compose f$, una variazione infinitesima $dif x$ provoca in $f$ una variazione proporzionale a $f'(x_0)$, che a sua volta viene amplificata da $g$ di un fattore $g'(f(x_0))$: complessivamente le velocità di variazione si *moltiplicano*.

*Teorema 2.3.1 (Derivata di funzione composta / regola della catena).* Se $f$ è derivabile in $x_0$ (interno a $dom(g compose f)$) e $g$ è derivabile in $y_0 = f(x_0)$ (interno a $dom g$), allora $g compose f$ è derivabile in $x_0$ e:
$
  (g compose f)'(x_0) = g'(f(x_0)) dot f'(x_0).
$

*Corollario (Simmetrie della derivata).* Se $f : A -> RR$ è derivabile su un dominio simmetrico (o $T$-periodico): se $f$ è *pari* allora $f'$ è *dispari*; se $f$ è *dispari* allora $f'$ è *pari*; se $f$ è *$T$-periodica* allora $f'$ è *$T$-periodica*.

#esempio(titolo: "Funzioni iperboliche, goniometriche complementari e logaritmo del modulo")[
  - *Funzioni iperboliche:* poste $sinh x = (e^x - e^(-x))/2$, $cosh x = (e^x + e^(-x))/2$, $tanh x = (sinh x)/(cosh x)$ e $coth x = (cosh x)/(sinh x)$ (legate dall'identità fondamentale $cosh^2 x - sinh^2 x = 1$), valgono le derivate:
    $
      (sinh x)' = cosh x, quad (cosh x)' = sinh x, \
      (tanh x)' = 1 / (cosh^2 x) = 1 - tanh^2 x, quad (coth x)' = -1 / (sinh^2 x) = 1 - coth^2 x.
    $
  - *Cotangente e arcocotangente:* $(cot x)' = -1 / (sin^2 x) = -1 - cot^2 x$ (per $sin x != 0$) e $(op("arccot") x)' = -1 / (1 + x^2)$.
  - *Logaritmo del modulo:* per $x > 0$ si ha $(log x)' = 1/x$; per $x < 0$, $(log(-x))' = 1 / (-x) dot (-1) = 1 / x$; dunque vale $(log |x|)' = 1 / x$ su tutto $RR without {0}$.
]

=== Derivabilità della funzione inversa

Ricordiamo dal Cap. 1 che una funzione continua e strettamente monotona su un intervallo ammette una funzione inversa continua e strettamente monotona. Geometricamente, il grafico di $f^(-1)$ è il simmetrico di quello di $f$ rispetto alla bisettrice $y = x$: riflettendo rispetto a $y = x$, una retta di pendenza $m != 0$ diventa una retta di pendenza $1/m$, mentre una tangente orizzontale ($m = 0$) si trasforma in una tangente verticale (e quindi $f^(-1)$ non risulta derivabile in $y_0 = f(x_0)$).

#domanda-esame(numero: 14, tag: [Esame 09/09/2025])[Discutere il legame tra stretta monotonia e iniettività, ed enunciare il Teorema della derivata della funzione inversa.]

*Teorema 2.3.2 (Derivata dell'inversa).* Sia $x_0$ interno a $dom f$. Se:
- #ipotesi[$f$ è continua e invertibile in $B(x_0)$],
- #ipotesi[$f$ è derivabile in $x_0$ con $f'(x_0) != 0$],
allora $y_0 = f(x_0)$ è interno a $J = f(B(x_0))$ e $f^(-1)$ è derivabile in $y_0$ con:
$
  (f^(-1))'(y_0) = 1 / (f'(f^(-1)(y_0))) = 1 / (f'(x_0)).
$
Se invece $f'(x_0) = 0$, la tangente a $f$ è orizzontale e, per simmetria rispetto a $y = x$, $f^(-1)$ ha tangente verticale in $y_0$ (non è derivabile).

*Teorema 2.3.3 (Invertibilità locale).* _Sia $f$ derivabile in un intorno $B(x_0)$, con $f'$ #ipotesi[continua in $x_0$] e $f'(x_0) != 0$. Allora esistono un intorno $B_delta (x_0) subset.eq B(x_0)$ e un intorno $J = f(B_delta (x_0))$ di $y_0 = f(x_0)$ tali che $f$ è strettamente monotona (quindi invertibile) su $B_delta (x_0)$, e la sua inversa locale $f^(-1) : J -> B_delta (x_0)$ è derivabile in $y_0$ con $(f^(-1))'(y_0) = 1 / f'(x_0)$._

_(Dimostrazione immediata: supponendo $f'(x_0) > 0$, per continuità di $f'$ e permanenza del segno esiste $B_delta (x_0)$ su cui $f'(x) > 0$; pertanto $f$ è strettamente crescente per la Sez. 2.6 — dunque continua e invertibile — su $B_delta (x_0)$, e si applica il Teorema 2.3.2. Analogo per $f'(x_0) < 0$.)_

#align(center)[
  #include "figs/calcolo_differenziale_riassunto/calcolo_differenziale_riassunto-fig05.typ"
]
#dida[Simmetria grafica tra $f$ (blu) e $f^(-1)$ (bordeaux) rispetto alla bisettrice $y = x$ (rapporto d'aspetto $1:1$).]

#nota-attenzione(titolo: "Attenzione — Iniettività vs stretta monotonia", tag: [Feedback 09/09/2025])[
  Una funzione strettamente monotona su $A$ è sempre iniettiva, ma il viceversa in generale è *falso*: ad esempio $g(x) = 1/x$ su $RR without {0}$ è iniettiva ma non monotona su tutto il dominio. L'equivalenza vale invece se $f$ è *continua su un intervallo $I$*.
]

#domanda-esame(numero: 15, tag: [Esami 2019/20 · 09/09/2025])[1. Dimostrare che la funzione $f(x) = e^x + x^3$ si annulla in un unico punto $x_0 in RR$. 2. Data $h : [0, +infinity) -> RR$ continua con $h(x) = sqrt(x) + 2x$ per $x > 0$, dimostrare che $h$ è iniettiva, determinare dominio e codominio di $h^(-1)$ e calcolare $(h^(-1))'(3)$.]

Entrambi i quesiti d'esame mostrano come monotonia, continuità e Teorema 2.3.2 permettano di invertire una funzione e calcolarne puntualmente la derivata dell'inversa senza ricavarne la formula esplicita.

#dimostrazione(titolo: "Dimostrazione e svolgimento")[
  1. *Unicità dello zero di $f(x) = e^x + x^3$:* la funzione è continua su $RR$ e soddisfa:
     $
       lim_(x -> -infinity) (e^x + x^3) = -infinity quad "e" quad lim_(x -> +infinity) (e^x + x^3) = +infinity.
     $
     Per il Teorema degli zeri esistono $a < b$ con $f(a) < 0 < f(b)$, dunque esiste almeno uno zero $x_0 in RR$. Poiché inoltre
     $
       f'(x) = e^x + 3x^2 > 0 quad forall x in RR,
     $
     $f$ è strettamente crescente su $RR$, quindi iniettiva: lo zero $x_0$ è *unico*.

  2. *Invertibilità e derivata dell'inversa di $h(x) = sqrt(x) + 2x$:* per $x > 0$ risulta
     $
       h'(x) = 1 / (2 sqrt(x)) + 2 > 0,
     $
     e poiché $h$ è continua anche in $x = 0$ con $h(0) = 0$, $h$ è strettamente crescente su tutto $[0, +infinity)$, quindi *iniettiva*. Essendo inoltre $lim_(x -> +infinity) h(x) = +infinity$, l'immagine è $h([0, +infinity)) = [0, +infinity)$, quindi l'inversa è definita come:
     $
       h^(-1) : [0, +infinity) -> [0, +infinity).
     $
     Per calcolare $(h^(-1))'(3)$ osserviamo che $h(1) = sqrt(1) + 2(1) = 3$, cioè $h^(-1)(3) = 1$. Poiché $x_0 = 1$ è interno a $[0, +infinity)$ e $h'(1) = 1/2 + 2 = 5/2 != 0$, per il Teorema 2.3.2 si ottiene:
     $
       (h^(-1))'(3) = 1 / (h'(1)) = 1 / (5 / 2) = 2 / 5,
     $
     senza dover invertire algebricamente $y = sqrt(x) + 2x$.
]

Applicando il Teorema 2.3.2 alle restrizioni invertibili di seno, coseno e tangente si ottengono le *derivate delle funzioni trigonometriche inverse*:
$
  (arcsin y)' &= 1 / sqrt(1 - y^2) && quad (y in (-1, 1)), \
  (arccos y)' &= - 1 / sqrt(1 - y^2) && quad (y in (-1, 1)), \
  (arctan y)' &= 1 / (1 + y^2) && quad (y in RR).
$

Nel caso dell'arcoseno si restringe $f(x) = sin x$ a $[-pi/2, pi/2]$ (dove $f'(x) = cos x > 0$ nell'aperto); posto $y = sin x in (-1, 1)$, si ottiene:
$
  (arcsin y)' = 1 / (cos(arcsin y)) = 1 / sqrt(1 - sin^2(arcsin y)) = 1 / sqrt(1 - y^2),
$
scegliendo la radice positiva perché $cos x > 0$ su $(-pi/2, pi/2)$. Agli estremi $y = plus.minus 1$ corrispondono $x = plus.minus pi/2$, dove $cos(plus.minus pi/2) = 0$: per simmetria la tangente orizzontale si ribalta in tangente verticale, quindi $arcsin$ è continua su $[-1, 1]$ ma derivabile solo sull'aperto $(-1, 1)$. Analogo discorso vale per $arccos y$ su $[0, pi]$, mentre $(tan x)' = 1 + tan^2 x$ fornisce direttamente $(arctan y)' = 1 / (1 + y^2)$ su tutto $RR$.

// ============================================================
== Estremi locali e Teorema di Fermat
// ============================================================

Passiamo ora alle proprietà globali e variazionali: come si individuano i punti in cui una funzione raggiunge un massimo o un minimo locale? Il Teorema di Fermat stabilisce una condizione necessaria semplice ed espressiva per i punti di estremo *interni* nei quali la funzione è *derivabile*.

#domanda-esame(numero: 16, tag: [Esami 07/02/2025 · 06/02/2026])[Dare la definizione di punto di massimo e minimo locale, enunciare e dimostrare il Teorema di Fermat, e discutere tramite controesempi perché il viceversa è falso.]

Sia $x_0 in A = dom f$:
- $x_0$ è punto di *massimo* (risp. *minimo*) *locale* o *relativo* se esiste un intorno $B(x_0)$ tale che $f(x) <= f(x_0)$ (risp. $f(x) >= f(x_0)$) per ogni $x in B(x_0) inter A$.
- $x_0$ è punto di *massimo* (risp. *minimo*) *globale* o *assoluto* se la disuguaglianza vale per ogni $x in A$.
- Se $x_0$ è interno ad $A$, $f$ è derivabile in $x_0$ e $f'(x_0) = 0$, si dice che $x_0$ è un *punto critico* (o *stazionario*) di $f$.

Intuitivamente, se $f$ ha in un punto interno $x_0$ un massimo locale e ammette retta tangente, questa non può essere né inclinata verso l'alto (altrimenti subito a destra $f$ crescerebbe sopra $f(x_0)$) né verso il basso (altrimenti subito a sinistra $f$ sarebbe più alta): la tangente deve dunque essere orizzontale.

#block(breakable: false)[
  *Teorema 2.4.1 (di Fermat).* _In corrispondenza dei punti di estremo locale interni e derivabili, la tangente è orizzontale._ \
  Sia $f : I -> RR$ con #ipotesi[$x_0$ interno ad $I$]. Se $x_0$ è punto di estremo locale di $f$ ed #ipotesi[$f$ è derivabile in $x_0$], allora:
  $
    f'(x_0) = 0.
  $
]

#dimostrazione(titolo: "Dimostrazione (Teorema di Fermat)", breakable: false)[
  Supponiamo che $x_0$ sia punto di massimo locale: poiché $x_0$ è interno ad $I$, esiste $B(x_0) subset.eq I$ tale che:
  $
    f(x) - f(x_0) <= 0 quad forall x in B(x_0).
  $
  Analizziamo il segno del rapporto incrementale nei due semintorni di $x_0$ (escluso $x_0$):
  - *A destra ($x > x_0$):* il numeratore è $<= 0$ e il denominatore $x - x_0 > 0$, dunque
    $
      (f(x) - f(x_0)) / (x - x_0) <= 0 ==> f'(x_0) = lim_(x -> x_0^+) (f(x) - f(x_0)) / (x - x_0) <= 0;
    $
  - *A sinistra ($x < x_0$):* il numeratore è $<= 0$ e il denominatore $x - x_0$ è strettamente $< 0$, dunque
    $
      (f(x) - f(x_0)) / (x - x_0) >= 0 ==> f'(x_0) = lim_(x -> x_0^-) (f(x) - f(x_0)) / (x - x_0) >= 0.
    $

  Poiché $f$ è derivabile in $x_0$, i due limiti laterali coincidono con $f'(x_0)$, perciò $0 <= f'(x_0) <= 0$, da cui $f'(x_0) = 0$. Il caso di minimo locale segue analogamente invertendo i segni delle disuguaglianze.
]

#nota-attenzione(titolo: "Attenzione — Estremi locali, punti critici e tre categorie di Fermat", tag: [Feedback 07/02/2025 · 09/09/2025 · 06/02/2026])[
  1. *La continuità non è richiesta* nella definizione di estremo locale. Inoltre i punti di estremo *globale* sono un sottoinsieme dei punti di estremo *locale* ("locale" non esclude "globale").
  2. *Il viceversa di Fermat è falso:* un punto critico $f'(x_0) = 0$ non è necessariamente un estremo locale (es. $f(x) = x^3$ ha $f'(0) = 0$ ma è strettamente crescente).
  3. *Tre categorie per i candidati estremi:* per il Teorema di Fermat, i punti di estremo locale di $f$ vanno cercati fra i punti critici ($f'=0$), i punti di *non derivabilità* e i punti *non interni* al dominio (ad es. gli estremi di $[0, +infinity)$ o punti isolati). Non avere punti stazionari *non* implica non avere massimi o minimi!
]

=== Determinare MAX e min assoluti di funzioni continue su $[a, b]$
Per il teorema di Weierstrass esistono certamente $x_m$ (minimo assoluto) e $x_M$ (massimo assoluto) in $[a, b]$. Poiché un estremo globale è in particolare un estremo locale, per il Teorema di Fermat ogni candidato appartiene necessariamente a una delle seguenti tre categorie:
1. i *punti critici* interni ad $(a, b)$ dove $f'(x) = 0$;
2. i *punti interni di non derivabilità* (dove non si applica Fermat perché cade l'ipotesi di derivabilità);
3. gli *estremi* $a$ e $b$ dell'intervallo (dove non si applica Fermat perché non sono punti interni), insieme a eventuali punti isolati o di discontinuità nel caso di domini generali.
Valutando $f$ in ciascuno dei punti candidati individuati, il valore più grande sarà il massimo assoluto e il più piccolo il minimo assoluto.

#esempio(titolo: "Esempio svolto: ricerca degli estremi assoluti su un compatto")[
  Determiniamo massimi e minimi assoluti di $f(x) = 1/2 x^2 - 2 |x|$ sull'intervallo chiuso e limitato $[-1, 5]$. Poiché $f$ è continua su $[-1, 5]$, il Teorema di Weierstrass garantisce l'esistenza di entrambi gli estremi globali; esaminiamo tutte e tre le categorie di Fermat:
  1. *Punti di non derivabilità interni:* l'argomento del modulo si annulla in $x = 0 in (-1, 5)$, dove le derivate laterali valgono $f'_-(0) = +2$ e $f'_+(0) = -2$: $x = 0$ è dunque un punto angoloso candidato (con valore $f(0) = 0$).
  2. *Punti stazionari interni:* per $x in (-1, 0)$ si ha $f(x) = 1/2 x^2 + 2x$ con $f'(x) = x + 2 > 0$ (nessuno zero in $(-1, 0)$); per $x in (0, 5)$ si ha $f(x) = 1/2 x^2 - 2x$ con $f'(x) = x - 2 = 0 <==> x = 2 in (0, 5)$ (candidato con valore $f(2) = 2 - 4 = -2$).
  3. *Estremi dell'intervallo:* calcoliamo $f(-1) = 1/2 - 2 = -3/2$ e $f(5) = 25/2 - 10 = 5/2$.

  Confrontando tutti i valori ottenuti — $f(-1) = -3/2$, $f(0) = 0$, $f(2) = -2$, $f(5) = 5/2$ — concludiamo che $x_m = 2$ è il *minimo assoluto* ($m = -2$) e $x_M = 5$ è il *massimo assoluto* ($M = 5/2$), mentre il punto angoloso $x = 0$ costituisce un *massimo locale* pur non essendo derivabile.
]

// ============================================================
== Teoremi globali: Rolle, Lagrange e Cauchy
// ============================================================

I tre teoremi classici di questo paragrafo costruiscono una catena logica unitaria: dal Teorema di Fermat si deduce *Rolle* (tangente orizzontale quando le quote agli estremi coincidono), da Rolle si ricava *Lagrange* (inclinando l'asse di riferimento lungo la secante), e da Lagrange — o direttamente da Rolle su una opportuna combinazione lineare — segue *Cauchy*, che è la base della dimostrazione della regola di de l'Hôpital.

#domanda-esame(numero: 17, tag: [Esami 2014/15 · 2023/24])[Enunciare e dimostrare il Teorema di Rolle, illustrandone il significato geometrico e l'indispensabilità di ciascuna ipotesi.]

#block(breakable: false)[
  *Teorema 2.5.1 (di Rolle).* Sia $f : [a, b] -> RR$ tale che:
  1. #ipotesi[$f$ è continua su $[a, b]$],
  2. #ipotesi[$f$ è derivabile su $(a, b)$],
  3. #ipotesi[$f(a) = f(b)$].
  Allora esiste almeno un punto $c in (a, b)$ tale che $f'(c) = 0$.
]

Geometricamente, se $f$ parte da una certa quota $f(a)$ e ritorna esattamente alla stessa quota $f(b) = f(a)$ muovendosi in modo continuo e liscio (senza salti né spigoli), deve esserci almeno un istante intermedio in cui inverte il proprio andamento o annulla la pendenza, cioè un punto con tangente orizzontale.

Tutte e tre le ipotesi sono indispensabili:
- se manca la *continuità* (es. $f(x) = x$ su $[0, 1)$ con $f(1) = 0$), la funzione salta all'estremo pur avendo $f' equiv 1$ su $(0, 1)$;
- se manca la *derivabilità interna* (es. $f(x) = |x|$ su $[-1, 1]$), si ha $f(-1) = f(1) = 1$ ma $f'(x) = plus.minus 1 != 0$ ovunque su $(-1, 1) without {0}$;
- se manca $f(a) = f(b)$, basta prendere $f(x) = x$ su $[0, 1]$.

#align(center)[
  #include "figs/calcolo_differenziale_riassunto/calcolo_differenziale_riassunto-fig06.typ"
]
#dida[Teorema di Rolle: a quote iniziali e finali uguali corrisponde almeno una tangente orizzontale interna.]

#dimostrazione(titolo: "Dimostrazione (Teorema di Rolle)", breakable: false)[
  Poiché $f$ è continua sul compatto $[a, b]$, per il Teorema di Weierstrass esistono due punti $x_m, x_M in [a, b]$ rispettivamente di minimo e massimo assoluti per $f$. Distinguiamo due casi:

  - *Caso 1 ($f$ costante su $[a, b]$):* se $f(x_m) = f(x_M)$, allora il minimo e il massimo coincidono e quindi $f$ è costante su $[a, b]$; ne segue $f'(c) = 0$ per qualsiasi punto interno $c in (a, b)$.

  - *Caso 2 ($f$ non costante su $[a, b]$):* poiché $f(a) = f(b)$, non può accadere che sia $x_m$ sia $x_M$ cadano entrambi sugli estremi $a, b$ (altrimenti massimo e minimo coinciderebbero con $f(a)$). Almeno uno tra $x_m$ e $x_M$ è dunque un punto *interno* ad $(a, b)$; chiamiamolo $c in (a, b)$. Essendo $c$ punto di estremo locale interno ed essendo $f$ derivabile in $(a, b)$, per il Teorema di Fermat risulta:
    $
      f'(c) = 0.
    $

  In entrambi i casi esiste dunque almeno un punto stazionario interno in $(a, b)$.
]

#domanda-esame(numero: 18, tag: [Esame 2014/15])[Sia $f : RR -> RR$ una funzione di classe $C^2 (RR)$ tale che l'equazione $f(x) = 5x + 13$ ammetta almeno tre soluzioni reali distinte. Dimostrare che esiste almeno un punto $c in RR$ tale che $f''(c) = 0$.]

Per trasformare tre soluzioni distinte dell'equazione in zeri della derivata seconda, si introduce la funzione ausiliaria differenza $h(x) = f(x) - 5x - 13$ e si applica *iteratamente* il Teorema di Rolle prima ad $h$ e poi ad $h'$.

#dimostrazione(titolo: "Dimostrazione")[
  1. *Funzione ausiliaria:* definiamo $h : RR -> RR$ mediante $h(x) = f(x) - 5x - 13$. Poiché $f in C^2 (RR)$, anche $h in C^2 (RR)$ e vale:
     $
       h'(x) = f'(x) - 5, quad quad h''(x) = f''(x) quad forall x in RR.
     $

  2. *Prima applicazione di Rolle (su $h$):* per ipotesi esistono almeno tre soluzioni distinte $x_1 < x_2 < x_3$ tali che $h(x_1) = h(x_2) = h(x_3) = 0$. Poiché $h$ è continua sui compatti e derivabile negli aperti $[x_1, x_2]$ e $[x_2, x_3]$, il Teorema di Rolle garantisce due punti distinti $a in (x_1, x_2)$ e $b in (x_2, x_3)$ tali che:
     $
       h'(a) = 0 quad "e" quad h'(b) = 0.
     $

  3. *Seconda applicazione di Rolle (su $h'$):* poiché $h in C^2 (RR)$, la funzione $h'$ è continua su $[a, b]$ e derivabile su $(a, b)$, con $h'(a) = h'(b) = 0$. Applicando nuovamente il Teorema di Rolle a $h'$ sull'intervallo $[a, b]$ esiste almeno un punto $c in (a, b)$ tale che:
     $
       h''(c) = 0 ==> f''(c) = 0,
     $
     che dimostra l'esistenza di almeno uno zero della derivata seconda.
]

Quando $f(a) != f(b)$, il grafico non torna alla stessa quota; tuttavia possiamo sottrarre a $f(x)$ l'equazione della retta secante passante per $(a, f(a))$ e $(b, f(b))$: in questo modo otteniamo la funzione ausiliaria $g(x)$ che misura lo «scarto verticale» tra la curva e la corda e che si annulla in $a$ e in $b$, riportandoci esattamente alle ipotesi di Rolle.

#domanda-esame(numero: 19, tag: [Esami 2016/17 · 2022/23])[Enunciare e dimostrare il Teorema di Lagrange (del valor medio), esibendo un controesempio quando cadono le ipotesi.]

#block(breakable: false)[
  *Teorema 2.5.2 (di Lagrange o del valor medio).* Sia $f : [a, b] -> RR$ #ipotesi[continua su $[a, b]$] e #ipotesi[derivabile su $(a, b)$]. Allora esiste almeno un punto $x_0 in (a, b)$ tale che:
  $
    f'(x_0) = (f(b) - f(a)) / (b - a).
  $
]

Geometricamente esiste almeno un punto interno in cui la retta tangente al grafico di $f$ è *parallela* alla retta secante che congiunge $(a, f(a))$ e $(b, f(b))$. Se cade la continuità (es. funzione a salto) o la derivabilità interna (es. $f(x) = |x|$ su $[-1, 1]$, dove la secante tra $(-1, 1)$ e $(1, 1)$ ha pendenza $0$, ma $f'(x) = plus.minus 1 != 0$ ovunque su $(-1, 1) without {0}$), il teorema può fallire. In termini cinematici, in un viaggio con velocità media $v_m$, esiste almeno un istante intermedio in cui il tachimetro segna esattamente $v_m$.

#align(center)[
  #include "figs/calcolo_differenziale_riassunto/calcolo_differenziale_riassunto-fig07.typ"
]
#dida[Teorema di Lagrange: esiste $x_0 in (a, b)$ dove la tangente è parallela alla secante per gli estremi.]

#dimostrazione(titolo: "Dimostrazione (Teorema di Lagrange)")[
  1. *Costruzione della funzione ausiliaria:* sottraiamo a $f(x)$ la retta secante passante per $(a, f(a))$ e $(b, f(b))$ definendo su $[a, b]$:
     $
       g(x) = f(x) - (f(b) - f(a)) / (b - a) (x - a).
     $

  2. *Verifica delle ipotesi di Rolle:* poiché $f$ e i polinomi di primo grado sono continui su $[a, b]$ e derivabili su $(a, b)$, anche $g$ è continua su $[a, b]$ e derivabile su $(a, b)$, con derivata
     $
       g'(x) = f'(x) - (f(b) - f(a)) / (b - a).
     $
     Agli estremi assume inoltre valori uguali:
     $
       g(a) = f(a) quad "e" quad g(b) = f(b) - (f(b) - f(a)) = f(a) ==> g(a) = g(b).
     $

  3. *Applicazione di Rolle:* esiste quindi almeno un punto $x_0 in (a, b)$ tale che $g'(x_0) = 0$, ossia:
     $
       f'(x_0) = (f(b) - f(a)) / (b - a),
     $
     che conclude la dimostrazione.
]

*Teorema 2.5.3 (di Cauchy).* Siano $f, g : [a, b] -> RR$ #ipotesi[continue su $[a, b]$] e #ipotesi[derivabili su $(a, b)$]. Allora esiste $c in (a, b)$ tale che:
$
  [g(b) - g(a)] f'(c) = [f(b) - f(a)] g'(c).
$
#dimostrazione(titolo: "Dimostrazione (Teorema 2.5.3)", breakable: false)[
  Applichiamo il Teorema di Rolle alla funzione ausiliaria $h(x) = [g(b) - g(a)] f(x) - [f(b) - f(a)] g(x)$, continua su $[a, b]$ e derivabile su $(a, b)$. Poiché $h(a) = g(b) f(a) - f(b) g(a) = h(b)$, esiste $c in (a, b)$ tale che $h'(c) = 0$, ossia $[g(b) - g(a)] f'(c) = [f(b) - f(a)] g'(c)$. Se inoltre $g'(x) != 0$ su $(a, b)$, segue $g(b) != g(a)$ per Rolle e si può dividere ottenendo $(f(b) - f(a)) / (g(b) - g(a)) = (f'(c)) / (g'(c))$.
]

=== Conseguenze e applicazioni d'esame del Teorema di Lagrange
- *Seconda formula dell'incremento finito:* se $f$ è derivabile su un intervallo $I$ e $x_0, x in I$, applicando Lagrange tra $x_0$ e $x$ esiste $c(x)$ compreso tra $x_0$ e $x$ tale che $f(x) = f(x_0) + f'(c(x))(x - x_0)$.
- *Funzioni a derivata nulla su un intervallo:* se $f$ è continua su $[a, b]$, derivabile su $(a, b)$ e $f'(x) = 0$ per ogni $x in (a, b)$, allora $f$ è *costante* su $[a, b]$ (e lo stesso vale su qualunque intervallo aperto $I$). L'ipotesi che il dominio sia un *intervallo connesso* è essenziale: su un insieme sconnesso come $RR without {0}$, $f(x) = sgn(x)$ ha derivata ovunque nulla pur assumendo valori diversi ($-1$ e $+1$) sui due rami.
- *Differenza di due funzioni con uguale derivata:* se $f'(x) = g'(x)$ su un intervallo $I$, applicando il punto precedente a $h(x) = f(x) - g(x)$ segue che esiste $c in RR$ tale che $f(x) = g(x) + c$ su $I$ (lemma chiave per le primitive nel Cap. 5).
- *Dimostrazione di disuguaglianze:* applicando Lagrange tra $0$ e $x$, una maggiorazione uniforme su $f'(c)$ produce stime globali quali $log(1 + x) < x$ ($x > 0$), $e^x >= 1 + x$ ($x in RR$) e $|sin x| <= |x|$: infatti per $x != 0$ esiste $c$ tra $0$ e $x$ tale che $|sin x - sin 0| = |cos c| dot |x - 0| <= 1 dot |x| = |x|$.

#domanda-esame(numero: 20, tag: [Esame 2016/17])[Dimostrare tramite il Teorema di Lagrange che se $f : RR -> RR$ è derivabile e $f'(x) < -3$ per ogni $x in RR$, allora $lim_(x -> +infinity) f(x) = -infinity$.]

#dimostrazione(titolo: "Dimostrazione")[
  Fissato $x > 0$, la funzione $f$ è continua su $[0, x]$ e derivabile su $(0, x)$ poiché derivabile su tutto $RR$. Applicando il Teorema di Lagrange all'intervallo $[0, x]$ esiste un punto $c_x in (0, x)$ tale che:
  $
    (f(x) - f(0)) / (x - 0) = f'(c_x).
  $
  Poiché per ipotesi $f'(c_x) < -3$ ed $x > 0$, moltiplicando per $x$ si ottiene la stima dall'alto:
  $
    f(x) - f(0) = f'(c_x) dot x < -3 x ==> f(x) < f(0) - 3 x quad forall x > 0.
  $
  Passando al limite per $x -> +infinity$, poiché $lim_(x -> +infinity) (f(0) - 3 x) = -infinity$, per il teorema del confronto si conclude che $lim_(x -> +infinity) f(x) = -infinity$.
]

#domanda-esame(numero: 21, tag: [Esame 2022/23])[Data una funzione $f in C^2 (RR)$, stabilire se è possibile che soddisfi simultaneamente le condizioni $f(0) = 5$, $f(2) = 9$, $f'(0) = 1$ e $f''(x) < 0$ per ogni $x >= 0$.]

#dimostrazione(titolo: "Dimostrazione di impossibilità")[
  La risposta è *no*: le quattro condizioni sono incompatibili. Supponiamo infatti per assurdo che una tale funzione $f in C^2 (RR)$ esista:
  1. *Rapporto incrementale su $[0, 2]$:* poiché $f$ è continua e derivabile su $[0, 2]$, per il Teorema di Lagrange esiste un punto $c in (0, 2)$ tale che:
     $
       f'(c) = (f(2) - f(0)) / (2 - 0) = (9 - 5) / 2 = 2.
     $
  2. *Monotonia di $f'$:* d'altra parte $f in C^2 (RR)$ con $f''(x) < 0$ per ogni $x >= 0$, quindi la funzione derivata $f'$ è *strettamente decrescente* sull'intervallo $[0, +infinity)$.

  Poiché $c > 0$, per stretta decrescenza di $f'$ deve valere $f'(c) < f'(0) = 1$, in contraddizione con il valore $f'(c) = 2$ trovato al passo 1. Non esiste pertanto alcuna funzione $f in C^2 (RR)$ che soddisfi le condizioni assegnate.
]
// ============================================================
== Monotonia e Derivabilità
// ============================================================

Su un #ipotesi[*intervallo* $I$], il Teorema di Lagrange collega direttamente il segno della derivata alla crescita o decrescita di $f$, perché $f(x_2) - f(x_1) = f'(c)(x_2 - x_1)$ ha lo stesso segno di $f'(c)$ per $x_2 > x_1$:
1. Se $f$ è crescente (risp. decrescente) su un intervallo aperto $I$, allora $f'(x) >= 0$ (risp. $f'(x) <= 0$) per ogni $x in I$. Si noti che una funzione strettamente crescente può comunque avere punti isolati in cui $f'(x_0) = 0$, come $f(x) = x^3$ in $x_0 = 0$.
2. Viceversa (*test di monotonia*, esteso a finiti punti di non derivabilità): sia $f$ *continua su un intervallo $I$* e derivabile su $I_0 = I without {x_1, dots, x_n}$ (togliendo al più finiti punti, ad esempio angoli, cuspidi o gli estremi di $[a, b]$):
   - $f'(x) >= 0$ su $I_0$ $==>$ $f$ è *crescente* su $I$;
   - $f'(x) >= 0$ su $I_0$, con $f'(x) > 0$ tranne al più su un insieme localmente finito di punti $==>$ $f$ è *strettamente crescente* su $I$;
   - $f'(x) <= 0$ su $I_0$ $==>$ $f$ è *decrescente* su $I$;
   - $f'(x) <= 0$ su $I_0$, con $f'(x) < 0$ tranne al più su un insieme localmente finito di punti $==>$ $f$ è *strettamente decrescente* su $I$ (e $f'(x) = 0$ su $I_0 ==> f$ costante su $I$).

*Criterio della derivata prima per gli estremi locali:* sia $f$ *continua* in $x_0$ e derivabile in un intorno forato $B_delta (x_0) without {x_0}$:
- se $f'(x) <= 0$ su $(x_0 - delta, x_0)$ e $f'(x) >= 0$ su $(x_0, x_0 + delta)$ $==>$ $x_0$ è *minimo locale*;
- se $f'(x) >= 0$ su $(x_0 - delta, x_0)$ e $f'(x) <= 0$ su $(x_0, x_0 + delta)$ $==>$ $x_0$ è *massimo locale*.

*Teorema 2.6.1 (di Darboux).* Se $f$ è derivabile su un intervallo aperto $I$, allora $f'$ gode della proprietà dei valori intermedi anche se non è continua: se $ell = inf_(x in I) f'(x)$ e $m = sup_(x in I) f'(x)$, per ogni $y in (ell, m)$ esiste $c in I$ tale che $f'(c) = y$. _(In pratica, una funzione derivata $f'$ non può mai avere discontinuità di tipo salto.)_

#nota-attenzione(titolo: "Attenzione — Intervalli di monotonia (virgole, mai unione) e segno di somme", tag: [Feedback 22/01/2025 · 07/02/2025 · 13/06/2025])[
  1. Gli intervalli di monotonia vanno *elencati esplicitamente* (non basta lo schemino grafico) e separati con *virgole*, *mai con il simbolo $union$*: ad esempio $g(x) = 1/x$ è decrescente su $(-infinity, 0)$, $(0, +infinity)$, *non* su $(-infinity, 0) union (0, +infinity)$ (poiché $-1 < 1$ ma $g(-1) = -1 < 1 = g(1)$).
  2. Se una somma $A + B > 0$ ha $A >= 0$, *non* basta studiare $B > 0$: la somma può essere positiva anche dove $B < 0$.
]

// ============================================================
== Teorema di de l'Hôpital e Teorema del tappabuchi
// ============================================================

Quando un rapporto $f(x)/g(x)$ genera una forma indeterminata $0/0$ o $infinity/infinity$, il Teorema di de l'Hôpital suggerisce di confrontare le velocità con cui $f$ e $g$ variano vicino a $xbar$ studiando il limite del quoziente delle derivate $(f'(x))/(g'(x))$. È però un teorema solo *sufficiente* (e condizionato all'esistenza di $lim f'/g'$): se il limite di $f'/g'$ non esiste, non si può concludere nulla su $lim f/g$.

#block(breakable: false)[
  *Teorema 2.7.1 (di de l'Hôpital).* Siano $xbar in Rbar$ e $f, g$ definite e derivabili in un intorno forato $B(xbar) without {xbar}$ tali che:
  1. #ipotesi[$lim_(x -> xbar) f(x) = lim_(x -> xbar) g(x) = 0$ oppure $lim_(x -> xbar) |f(x)| = lim_(x -> xbar) |g(x)| = +infinity$] (forma indeterminata $0/0$ o $infinity/infinity$),
  2. #ipotesi[$g(x) != 0$ e $g'(x) != 0$] per ogni $x in B(xbar) without {xbar}$,
  3. #ipotesi[esiste $lim_(x -> xbar) (f'(x)) / (g'(x)) = ell in Rbar$].
  Allora esiste anche il limite del rapporto iniziale e vale:
  $
    lim_(x -> xbar) (f(x)) / (g(x)) = ell.
  $
]
Il teorema resta valido anche per i limiti laterali ($x -> xbar^+$, $x -> xbar^-$) e per $x -> plus.minus infinity$, e può essere applicato iterativamente se la nuova espressione $(f'(x))/(g'(x))$ soddisfa ancora le ipotesi.

#nota-esame(titolo: [Nota d’esame — Uso consapevole di de l’Hôpital], tag: [Feedback 09/09/2025])[
  - Verificare sempre la forma indeterminata ($0/0$ o $infinity/infinity$); se $lim f'/g'$ non esiste, non si può concludere nulla su $lim f/g$ (es. $(sin x + x)/(3x + cos x) -> 1/3$ per $x -> +infinity$).
  - Evitare di applicare de l'Hôpital automaticamente quando un'identità algebrica elementare (ad es. semplificazione di potenze) risolve subito il limite.
]

Esaminiamo in dettaglio questo controesempio classico per non cadere in un errore molto comune. Consideriamo per $x -> +infinity$ il limite:
$
  lim_(x -> +infinity) (x + sin x) / x.
$
Dividendo termine a termine, il risultato esatto è immediato: $1 + (sin x)/x -> 1 + 0 = 1$ (perché $(sin x)/x$ è prodotto di un'infinitesima per una limitata). Se invece qualcuno applicasse meccanicamente la regola di de l'Hôpital alla forma $infinity / infinity$, troverebbe il rapporto delle derivate:
$
  (f'(x)) / (g'(x)) = (1 + cos x) / 1 = 1 + cos x,
$
che per $x -> +infinity$ continua a oscillare tra $0$ e $2$ e dunque *non ammette limite*. Ciò non significa affatto che il limite iniziale non esista, bensì semplicemente che cade la terza ipotesi di de l'Hôpital: la regola fornisce una condizione *sufficiente*, non necessaria. Similmente, è illecito applicare de l'Hôpital a un limite *non* indeterminato (come $(x + 1)/(x + 2)$ per $x -> 0$, il cui limite vale $1/2$ mentre il rapporto delle derivate dà $1$).

#dimostrazione(titolo: "Dimostrazione (caso elementare 0/0 in punto di derivabilità)")[
  Se $f, g$ sono derivabili in $xbar in RR$ con $f(xbar) = g(xbar) = 0$ e $g'(xbar) != 0$, dividiamo numeratore e denominatore del quoziente $f(x)/g(x)$ per $x - xbar$:
  $
    lim_(x -> xbar) (f(x)) / (g(x)) = lim_(x -> xbar) ((f(x) - f(xbar)) / (x - xbar)) / ((g(x) - g(xbar)) / (x - xbar)) = (f'(xbar)) / (g'(xbar)).
  $
  Ciò prova la regola di de l'Hôpital nel caso regolare; il caso generale senza derivabilità in $xbar$ si ottiene applicando il Teorema di Cauchy sull'intervallo $[xbar, x]$.
]

Come applicazione diretta di de l'Hôpital al rapporto incrementale $(f(x) - f(x_0))/(x - x_0)$, otteniamo uno strumento molto efficace per studiare i punti di raccordo senza calcolare ogni volta il rapporto incrementale dalla definizione: il *Teorema del «tappabuchi»*, purché sia già stata verificata la *continuità* di $f$ in $x_0$.

#block(breakable: false)[
  *Teorema 2.7.2 (del «tappabuchi»).* Sia #ipotesi[$f$ continua in $x_0 in RR$] e #ipotesi[derivabile in $B(x_0) without {x_0}$]. Se esistono $lim_(x -> x_0^-) f'(x) = ell_- in Rbar$ e $lim_(x -> x_0^+) f'(x) = ell_+ in Rbar$, allora:
  - se $ell_- = ell_+ in RR$, $f$ è derivabile in $x_0$ e $f'(x_0) = ell_- = ell_+$;
  - se $ell_- != ell_+$ (entrambi finiti, o uno finito e l'altro infinito), $x_0$ è un *punto angoloso*;
  - se $ell_-, ell_+$ sono infiniti di segno concorde, $x_0$ è un *flesso a tangente verticale*; se di segno discorde, una *cuspide*.
]

#dimostrazione(titolo: "Dimostrazione (Teorema del «tappabuchi»)")[
  1. *Forma indeterminata sul rapporto incrementale:* poiché $f$ è continua in $x_0$, vale $lim_(x -> x_0) f(x) = f(x_0)$, dunque il rapporto incrementale $(f(x) - f(x_0)) / (x - x_0)$ genera per $x -> x_0$ una forma indeterminata $0 / 0$.

  2. *Applicazione unilaterale di de l'Hôpital:* le funzioni $h(x) = f(x) - f(x_0)$ e $g(x) = x - x_0$ sono derivabili in $B(x_0) without {x_0}$ con $g'(x) = 1 != 0$. Applicando il Teorema 2.7.1 da sinistra e da destra:
     $
       lim_(x -> x_0^-) (f(x) - f(x_0)) / (x - x_0) = lim_(x -> x_0^-) (f'(x)) / 1 = ell_-, quad quad lim_(x -> x_0^+) (f(x) - f(x_0)) / (x - x_0) = lim_(x -> x_0^+) (f'(x)) / 1 = ell_+.
     $

  Ne seguono tutti i casi dell'enunciato. _(Conseguenza con il Teorema di Darboux: una funzione derivata $f'$ non può mai avere discontinuità eliminabili o di salto.)_
]

*Proposizione 2.7.3 (Discontinuità di $f'$).* _Sia $f$ derivabile su un intorno completo $B(x_0)$. Se $f'$ è discontinua in $x_0$, allora almeno uno dei due limiti laterali $lim_(x -> x_0^-) f'(x)$ o $lim_(x -> x_0^+) f'(x)$ *non esiste* (esclusi anche $plus.minus infinity$)._

#dimostrazione(titolo: "Dimostrazione", breakable: false)[
  Se per assurdo esistessero entrambi i limiti laterali $ell_-, ell_+ in Rbar$, per il teorema del tappabuchi i limiti sinistro e destro del rapporto incrementale in $x_0$ varrebbero rispettivamente $ell_-$ e $ell_+$. Poiché $f$ è *derivabile* in $x_0$, tali limiti devono essere finiti e coincidere con $f'(x_0) in RR$, da cui seguirebbe $ell_- = ell_+ = f'(x_0)$, rendendo $f'$ continua in $x_0$: contraddizione.
]

#domanda-esame(numero: 22, tag: [Esame e Feedback 07/02/2025])[Data la funzione $f(x) = (e^x tan x) dot |x - pi|$, stabilire se $f$ è derivabile in $x_0 = pi$ e se $x_0 = pi$ è un punto di estremo locale (massimo o minimo), motivando rigorosamente la risposta.]

Questo quesito d'esame mette alla prova sia il calcolo diretto del rapporto incrementale (o il corretto uso del teorema del tappabuchi senza cadere nell'errore «$0^- != 0^+$») sia la definizione di estremo locale tramite studio del segno attorno a $x_0 = pi$.

#dimostrazione(titolo: "Svolgimento rigoroso")[
  1. *Derivabilità in $x_0 = pi$:* poiché $cos pi = -1 != 0$, la funzione è definita e continua in un intorno di $pi$, con $f(pi) = 0$. Calcoliamo il rapporto incrementale per $x != pi$ distinguendo il lato destro e sinistro:
     $
       (f(x) - f(pi)) / (x - pi) = (e^x tan x dot |x - pi|) / (x - pi) = cases(
         + e^x tan x & "se " x > pi,
         - e^x tan x & "se " x < pi.
       )
     $
     Passando al limite per $x -> pi^+$ e per $x -> pi^-$, poiché $tan pi = 0$, entrambi i limiti laterali valgono:
     $
       f'_+(pi) = lim_(x -> pi^+) (e^x tan x) = 0, quad quad f'_-(pi) = lim_(x -> pi^-) (-e^x tan x) = 0.
     $
     _(Anche applicando il teorema del tappabuchi e trovando $lim_(x -> pi^-) f'(x) = 0$ e $lim_(x -> pi^+) f'(x) = 0$, i due limiti coincidono: è errato scrivere $0^- != 0^+$.)_ Dunque $f$ è *derivabile* in $x_0 = pi$ con $f'(pi) = 0$.

  2. *Natura stazionaria (estremo locale):* studiamo il segno di $f(x)$ rispetto a $f(pi) = 0$ in un intorno di $pi$:
     - per $x in (pi, pi + pi/2)$ si ha $e^x > 0$, $|x - pi| > 0$ e $tan x > 0$, quindi $f(x) > 0 = f(pi)$;
     - per $x in (pi - pi/2, pi)$ si ha $e^x > 0$, $|x - pi| > 0$ e $tan x < 0$, quindi $f(x) < 0 = f(pi)$.

  In ogni intorno di $pi$ la funzione assume valori strettamente maggiori e strettamente minori di $f(pi)$: pertanto $x_0 = pi$ *non* è un punto di estremo locale.
]

#mappa-decisionale([Scaletta rigorosa per lo studio di funzione (Es. 1 d’esame)])[
  1. *Dominio e simmetrie:* rispetta l'eventuale dominio dato dal testo; verifica parità/disparità e calcola *esplicitamente* limiti e asintoti su entrambi i lati.
  2. *Continuità e derivabilità:* motiva la continuità sull'*intero* dominio; usa sempre $dom(f') subset.eq dom f$; verifica i punti di raccordo o non derivabilità tramite rapporto incrementale o tappabuchi (solo se continua).
  3. *Monotonia ed estremi:* studia $f'(x) >= 0$; elenca gli intervalli separati da *virgole* (mai $union$); controlla tutte e tre le categorie di Fermat (stazionari, non derivabilità, frontiera).
]

// ============================================================
== Derivate successive, Classi $C^k$ e Taylor (cenni)
// ============================================================

Se $f$ è derivabile su un aperto $A$, la funzione derivata $f' : A -> RR$ può a sua volta essere derivabile in un punto $x_0 in A$: si ottengono così la derivata seconda $f''(x_0) = (dif^2 f) / (dif x^2)(x_0)$ e, ricorsivamente, la derivata $n$-esima $f^((n))(x_0) = (f^((n-1)))'(x_0)$. In virtù del Teorema 2.1.1, se $f$ è derivabile $n$ volte in $x_0$ ($n >= 2$), allora $f^((n-1))$ è necessariamente continua in $x_0$ (mentre $f^((n))$ stessa può non essere continua).

=== Classificazione delle funzioni regolari ($C^k$)
Sia $A subset.eq RR$ un insieme aperto:
- $C^0 (A) = C(A)$: funzioni continue su $A$;
- $C^1 (A)$: funzioni derivabili su $A$ con derivata prima continua su $A$;
- $C^k (A)$: funzioni derivabili $k$ volte su $A$ con derivata $k$-esima continua su $A$;
- $C^infinity (A)$: funzioni derivabili di qualsiasi ordine su $A$.

Valgono le inclusioni strette (con le classi intermedie di sola derivabilità):
$
  C^infinity (A) subset.neq dots.c subset.neq C^2 (A) subset.neq {"derivabili due volte"} subset.neq C^1 (A) subset.neq {"derivabili"} subset.neq C^0 (A).
$
Ad esempio, $f(x) = x^2 sin(1/x)$ (estesa con $f(0) = 0$) è derivabile ovunque su $RR$ con $f'(0) = 0$, ma $f'(x) = 2x sin(1/x) - cos(1/x)$ non ammette limite per $x -> 0$, dunque $f in.not C^1 (RR)$.

#esempio(titolo: [Esempio: funzione di classe $C^1 (RR)$ ma non $C^2 (RR)$])[
  Sia $f(x) = x |x|$. Allora $f'(x) = 2x$ per $x >= 0$ e $f'(x) = -2x$ per $x < 0$ (continua in $0$ con $f'(0) = 0$, quindi $f in C^1 (RR)$). Tuttavia per $x != 0$ si ha $f''(x) = 2$ se $x > 0$ e $f''(x) = -2$ se $x < 0$, quindi $f''$ ha un salto in $x = 0$ e $f$ non è derivabile due volte in $0$ ($f in.not C^2 (RR)$).
]

Nelle prove scritte compare spesso il problema inverso: determinare i parametri reali affinché una funzione definita a tratti appartenga a $C^1 (RR)$. Occorrono *due* condizioni nel punto di raccordo $x_0$: prima si impone la continuità, poi (solo *dopo* aver garantito la continuità.) si eguagliano i limiti destro e sinistro di $f'(x)$ tramite il Teorema del tappabuchi.

Ad esempio, per
$
  f(x) = cases(
    a x + b & "se " x >= 0,
    e^(2 x) & "se " x < 0,
  )
$
la continuità in $x_0 = 0$ impone $b = f(0) = lim_(x -> 0^-) e^(2 x) = 1$, mentre $f'_+(0) = a = lim_(x -> 0^-) 2 e^(2 x) = 2$ fissa $a = 2$: la funzione è in $C^1 (RR)$ se e solo se $(a, b) = (2, 1)$ (mentre $f''_+(0) = 0 != 4 = f''_-(0)$, quindi $f in.not C^2 (RR)$).

=== Calcolo della derivata dell'inversa senza formula esplicita

Riprendendo infine la funzione $f(x) = x + e^x$ incontrata nel Cap. 1, vediamo come il Teorema 2.3.2 permetta di calcolare puntualmente $(f^(-1))'(y_0)$ anche quando la funzione inversa non possiede un'espressione algebrica chiusa. Poiché $f'(x) = 1 + e^x > 0$ per ogni $x in RR$, la funzione è strettamente crescente e invertibile su tutto $RR$, con inversa $f^(-1)$ derivabile ovunque. Supponiamo di voler calcolare $(f^(-1))'(1)$ e la retta tangente al grafico di $f^(-1)$ nel punto di ascissa $y_0 = 1$:
1. cerchiamo per ispezione diretta l'unico punto $x_0 in RR$ tale che $f(x_0) = 1$, ossia $x_0 + e^(x_0) = 1$: poiché per $x_0 = 0$ si ha $0 + e^0 = 1$, troviamo $x_0 = 0$, cioè $f^(-1)(1) = 0$;
2. valutiamo la derivata di $f$ in $x_0 = 0$, ottenendo $f'(0) = 1 + e^0 = 2 != 0$;
3. applichiamo direttamente la formula dell'inversa:
   $
     (f^(-1))'(1) = frac(1, f'(f^(-1)(1))) = frac(1, f'(0)) = 1 / 2.
   $
La retta tangente al grafico di $f^(-1)$ nel punto $(1, 0)$ è dunque $y = 1/2 (x - 1)$. Allo stesso modo, la derivata seconda dell'inversa si ricava derivando nuovamente $(f^(-1))'(y) = 1 / (f'(f^(-1)(y)))$ con la regola della catena.

=== Verso il polinomio di Taylor
Riprendendo la prima formula dell'incremento finito $f(x) = f(x_0) + f'(x_0)(x - x_0) + o(x - x_0)$, per migliorare la precisione dell'approssimazione attorno a $x_0$ quando $f$ possiede derivate successive $f''(x_0), dots, f^((n))(x_0)$ si aggiungono termini polinomiali di grado via via superiore affinché il resto decada come $o((x - x_0)^n)$. La derivazione completa a partire dal grado $2$ (con il termine quadratico $1/2 f''(x_0)(x - x_0)^2$) e i relativi teoremi di approssimazione sono sviluppati sistematicamente nel Cap. 3 (Sez. 3.1).
