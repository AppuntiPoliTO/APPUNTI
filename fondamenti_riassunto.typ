#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Insiemi, Numeri Reali e Funzioni

#nota[
  *Notazione del capitolo.* Indichiamo con $NN = {0, 1, 2, dots}$ l'insieme dei numeri naturali (e $NN_+ = NN without {0}$), $ZZ$ gli interi, $QQ$ i razionali, $RR$ i reali, $RR_+ = (0, +infinity)$, $RR_- = (-infinity, 0)$, $Rbar = RR union {-infinity, +infinity}$ la retta reale estesa e $CC$ i numeri complessi. Per una funzione $f : A -> B$, $dom f = A$ indica il dominio, $op("Im") f = f(A)$ l'immagine e $Gamma(f)$ il grafico.
]

Questo capitolo introduttivo fissa il linguaggio formale, le proprietà strutturali dei numeri reali (a partire dall'Assioma di Completezza) e i concetti fondamentali su relazioni e funzioni reali di variabile reale usati in tutta la trattazione successiva.

// ============================================================
== Insiemi, numeri reali, intervalli e logica
// ============================================================

Un *insieme* è una collezione di oggetti (detti *elementi*): scriviamo $x in A$ se $x$ appartiene ad $A$, $y in.not A$ in caso contrario, ed $emptyset$ per l'insieme vuoto (privo di elementi). Due insiemi coincidono ($A = B$) se hanno esattamente gli stessi elementi, ossia $A subset.eq B$ e $B subset.eq A$, dove la relazione di inclusione $A subset.eq B$ significa che ogni elemento di $A$ appartiene anche a $B$. Un insieme si può specificare elencandone gli elementi (senza ordine né ripetizioni, es. $A = {1, 2, 3}$) oppure tramite una proprietà caratterizzante: $A = {x in NN : 1 <= x <= 6}$.

Date due collezioni $A$ e $B$ (sottoinsiemi di un insieme ambiente $X$), le operazioni insiemistiche fondamentali sono:
- *unione e intersezione:* $A union B = {x : x in A " oppure " x in B}$ e $A inter B = {x : x in A " e " x in B}$;
- *differenza e complementare:* $A without B = {x : x in A " e " x in.not B}$ (in particolare $NN_+ = NN without {0}$) e il *complementare* $A^c = X without A$;
- *differenza simmetrica:* $A triangle.t B = (A without B) union (B without A) = (A union B) without (A inter B)$;
- *insieme delle parti:* $cal(P)(X)$ è l'insieme di tutti i sottoinsiemi di $X$ (inclusi $emptyset$ e $X$ stesso). Se $X$ è finito con $|X| = n$ elementi, allora $|cal(P)(X)| = 2^n$.

Per ogni $A, B subset.eq X$ valgono le *leggi di De Morgan insiemistiche* (scambio unione/intersezione passando ai complementari):
$
  (A union B)^c = A^c inter B^c, quad quad (A inter B)^c = A^c union B^c.
$

Gli insiemi numerici fondamentali formano la catena di inclusioni:
$
  NN_+ subset.eq NN subset.eq ZZ subset.eq QQ subset.eq RR subset.eq CC,
$
dove $QQ = {p / q : p, q in ZZ, space q != 0}$ raccoglie le frazioni (espansioni decimali finite o periodiche, es. $1/7 = 0","142857142857dots$), mentre $RR$ completa la retta includendo i numeri irrazionali con parte decimale infinita non periodica (come $sqrt(2)$ o $pi = 3","141592dots$).

=== Intervalli nella retta reale e retta reale estesa

Per $a, b in RR$ con $a <= b$, i sottoinsiemi connessi di $RR$ si classificano in *intervalli limitati* (aperti $(a, b)$, chiusi $[a, b]$, semiaperti $(a, b]$ e $[a, b)$) e *intervalli illimitati* (semirette aperte $(-infinity, a)$ e $(a, +infinity)$, semirette chiuse $(-infinity, a]$ e $[a, +infinity)$, oltre all'intera retta $(-infinity, +infinity) = RR$).

#nota-attenzione(titolo: [Attenzione — I simboli $plus.minus infinity$ non sono numeri reali])[
  I simboli $+infinity$ e $-infinity$ *non* appartengono a $RR$. Aggiungendoli a $RR$ si ottiene la *retta reale estesa* $Rbar = RR union {-infinity, +infinity}$, su cui si estende l'ordine convenendo che $-infinity < x < +infinity$ per ogni $x in RR$.
]

=== Prodotto cartesiano e linguaggio logico

Dati due insiemi $A$ e $B$, il loro *prodotto cartesiano* è l'insieme delle coppie ordinate:
$
  A times B = {(x, y) : x in A " e " y in B}.
$
A differenza di ${x, y} = {y, x}$, in una *coppia ordinata* l'ordine conta: $(x, y) != (y, x)$ non appena $x != y$. In particolare $RR^2 = RR times RR$ rappresenta il piano cartesiano, $RR^3 = {(x, y, z) : x, y, z in RR}$ lo spazio tridimensionale, e più in generale $RR^n$ lo spazio delle $n$-uple ordinate. Nel contesto di $RR$, la scrittura $(2, 3)$ è intenzionalmente ambigua e va interpretata dal contesto (può indicare sia l'intervallo aperto ${x in RR : 2 < x < 3}$ sia la coppia ordinata in $RR^2$).

Nelle dimostrazioni si usano in modo sistematico i connettivi logici (negazione $not P$, congiunzione $P and Q$, disgiunzione inclusiva $P or Q$, implicazione $P ==> Q$ e doppia implicazione $P <==> Q$), governati dalle seguenti tavole di verità e dalle *leggi di De Morgan logiche*: $not(P and Q) <==> (not P) or (not Q)$ e $not(P or Q) <==> (not P) and (not Q)$.

#align(center)[
  #table(
    columns: 7,
    fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
    text(fill: c-tabella-head-text, weight: "bold")[$P$],
    text(fill: c-tabella-head-text, weight: "bold")[$Q$],
    text(fill: c-tabella-head-text, weight: "bold")[$not P$],
    text(fill: c-tabella-head-text, weight: "bold")[$P and Q$],
    text(fill: c-tabella-head-text, weight: "bold")[$P or Q$],
    text(fill: c-tabella-head-text, weight: "bold")[$P ==> Q$],
    text(fill: c-tabella-head-text, weight: "bold")[$P <==> Q$],
    [V], [V], [F], [V], [V], [V], [V],
    [V], [F], [F], [F], [V], [F], [F],
    [F], [V], [V], [F], [V], [V], [F],
    [F], [F], [V], [F], [F], [V], [V],
  )
]

Si osservi che $P ==> Q$ è falsa *unicamente* quando l'ipotesi $P$ è vera e la tesi $Q$ è falsa (da una premessa falsa segue qualsiasi proposizione). Ne discendono i tre *metodi dimostrativi* classici per provare $P ==> Q$:
1. *dimostrazione diretta:* si assume $P$ vera e si deduce $Q$;
2. *dimostrazione per contronominale:* poiché $(P ==> Q) <==> (not Q ==> not P)$, si assume $not Q$ e si deduce $not P$;
3. *dimostrazione per assurdo:* si assume vera $P and (not Q)$ e se ne ricava una contraddizione ($bot$).

I *quantificatori* $forall$ («per ogni») ed $exists$ («esiste almeno un», con $exists!$ «esiste ed è unico») si negano scambiandoli tra loro:
$
  not (forall x in A, space P(x)) <==> exists x in A : not P(x), quad quad
  not (exists x in A : P(x)) <==> forall x in A, space not P(x).
$
Inoltre *l'ordine di $forall$ ed $exists$ non è commutativo*: $exists y forall x, P(x, y)$ (uno stesso $y$ vale per tutti gli $x$) è molto più forte di $forall x exists y, P(x, y)$ (dove $y$ può dipendere da $x$; ad esempio $forall x in RR, exists y in RR : y > x$ è vera, mentre $exists y in RR : forall x in RR, y > x$ è falsa).

#nota-esame(titolo: [Negare una definizione $epsilon$-$delta$])[
  Per negare una condizione quantificata come $forall epsilon > 0, space exists delta > 0 : forall x in A, space (dots ==> |f(x) - ell| < epsilon)$, si convertono in sequenza tutti i quantificatori e si nega l'implicazione finale ricordando che $not(P ==> Q) <==> P and not Q$: si ottiene così $exists epsilon > 0 : forall delta > 0, space exists x in A$ tale che le ipotesi valgono *ma* $|f(x) - ell| >= epsilon$. È lo strumento standard per provare che un limite *non* vale $ell$.
]

=== Assiomi di Peano e Principio di induzione

L'insieme dei numeri naturali $NN = {0, 1, 2, dots}$ è caratterizzato dagli *Assiomi di Peano* (esistenza dello $0$, funzione successore $n |-> n + 1$ iniettiva che non assume mai il valore $0$, e assioma di induzione). Da quest'ultimo discende lo strumento dimostrativo fondamentale per proprietà indicizzate su $NN$:

*Principio di induzione.* Sia $P(n)$ una proposizione dipendente da $n in NN$ e sia $n_0 in NN$ (tipicamente $n_0 = 0$ oppure $n_0 = 1$). Se valgono:
1. *base dell'induzione:* $P(n_0)$ è vera;
2. *passo induttivo:* per ogni $n >= n_0$, l'ipotesi induttiva $P(n)$ implica $P(n + 1)$;
allora $P(n)$ è vera per ogni $n >= n_0$.

#esempio(titolo: "Due dimostrazioni per induzione")[
  1. *Somma dei primi $n$ naturali:* proviamo che $sum_(k=1)^n k = (n(n+1)) / 2$ per ogni $n >= 1$.
     - *Base ($n = 1$):* $sum_(k=1)^1 k = 1 = (1 dot 2)/2$, vero.
     - *Passo induttivo ($n -> n + 1$):* assumendo vera la formula per $n$, sommiamo $n + 1$:
       $
         sum_(k=1)^(n+1) k = (sum_(k=1)^n k) + (n + 1) = (n(n+1)) / 2 + (n + 1) = (n + 1)(n / 2 + 1) = ((n + 1)(n + 2)) / 2.
       $
  2. *Disuguaglianza di Bernoulli:* per ogni $x >= -1$ e ogni $n in NN$ vale $(1 + x)^n >= 1 + n x$.
     - *Base ($n = 0$):* $(1 + x)^0 = 1 >= 1 + 0 dot x = 1$, vero.
     - *Passo induttivo ($n -> n + 1$):* poiché $1 + x >= 0$, moltiplicando l'ipotesi induttiva per $1 + x$ si conserva il verso:
       $
         (1 + x)^(n+1) = (1 + x)^n (1 + x) >= (1 + n x)(1 + x) = 1 + (n + 1)x + underbrace(n x^2, >= 0) >= 1 + (n + 1)x.
       $
]

// ============================================================
== Estremo superiore, Assioma di Completezza e valore assoluto
// ============================================================

Siano $A subset.eq RR$ non vuoto e $b in RR$:
- $b$ è un *maggiorante* di $A$ se $x <= b$ per ogni $x in A$; $b$ è un *minorante* di $A$ se $b <= x$ per ogni $x in A$;
- $A$ si dice *limitato superiormente* (risp. *inferiormente*) se ammette almeno un maggiorante (risp. minorante) reale, e *limitato* se lo è sia superiormente sia inferiormente (in caso contrario è *illimitato*).

Se esiste in $A$ un elemento più grande (risp. più piccolo) di tutti gli altri, esso si chiama *massimo* ($max A$, il minimo dei maggioranti purché appartenga ad $A$) o *minimo* ($min A$, il massimo dei minoranti purché appartenga ad $A$). Massimo e minimo possono però non esistere: ad esempio $A = [1, 3)$ ha $min A = 1$, ma non possiede massimo perché si avvicina arbitrariamente a $3$ senza mai raggiungerlo. A colmare questa mancanza interviene la proprietà strutturale che distingue $RR$ da $QQ$.

*Definizione 0.2.1 (Estremo superiore ed estremo inferiore).* Sia $A subset.eq RR$ non vuoto:
- se $A$ è limitato superiormente, l'*estremo superiore* $sup A$ è il minimo dei maggioranti di $A$; se $A$ è illimitato superiormente si pone $sup A = +infinity$;
- se $A$ è limitato inferiormente, l'*estremo inferiore* $inf A$ è il massimo dei minoranti di $A$; se $A$ è illimitato inferiormente si pone $inf A = -infinity$.
Per l'insieme vuoto si conviene $sup emptyset = -infinity$ e $inf emptyset = +infinity$.

#dimostrazione(titolo: [Incompletezza di $QQ$: $sqrt(2) in.not QQ$], breakable: false)[
  Supponiamo per assurdo che esistano $p, q in ZZ$ con $q != 0$ primi tra loro (frazione ridotta ai minimi termini) tali che $(p / q)^2 = 2$, ossia $p^2 = 2 q^2$. Allora $p^2$ è pari, e quindi anche $p$ è pari (il quadrato di un dispari è dispari): scriviamo $p = 2 k$ con $k in ZZ$. Sostituendo si ottiene $4 k^2 = 2 q^2$, ossia $q^2 = 2 k^2$; dunque anche $q^2$ è pari e perciò $q$ è pari. Ciò contraddice l'ipotesi che $p$ e $q$ non abbiano fattori comuni diversi da $1$.
]

Il «buco» lasciato in $QQ$ da numeri come $sqrt(2)$ (si pensi all'insieme ${q in QQ : q^2 < 2}$, limitato ma privo di estremo superiore in $QQ$) è colmato dall'assioma caratteristico dei numeri reali, formulabile in modo equivalente tramite l'*elemento separatore* o tramite l'esistenza di $sup$ e $inf$:

#block(breakable: false)[
  *Assioma di Completezza (o di continuità) di $RR$.* _Siano $A, B subset.eq RR$ due sottoinsiemi non vuoti tali che $a <= b$ per ogni $a in A$ e ogni $b in B$. Allora esiste almeno un *elemento separatore* $c in RR$ tale che $a <= c <= b$ per ogni $a in A$ e ogni $b in B$._

  *Corollario (Esistenza di $sup$ e $inf$).* _Ogni sottoinsieme non vuoto $A subset.eq RR$ limitato superiormente ammette un minimo maggiorante $sup A in RR$; simmetricamente, ogni sottoinsieme non vuoto limitato inferiormente ammette un massimo minorante $inf A in RR$._
]

_(Infatti, se $A$ è limitato superiormente, l'insieme $B != emptyset$ dei suoi maggioranti verifica $a <= b$ per ogni $a in A, b in B$: l'elemento separatore $c$ garantito dalla completezza è contemporaneamente maggiorante di $A$ e minorante di $B$, ossia proprio $c = min B = sup A$.)_

#figure[
  #align(center)[
    #include "figs/fondamenti_riassunto/fondamenti_riassunto-fig01.typ"
  ]
  #dida[Confronto tra $min A$, $inf A$ e $sup A$ su $A = [a, b)$: $b$ è il minimo dei maggioranti pur non appartenendo ad $A$.]
]

Operativamente, $sup A$ e $inf A$ si individuano e si usano nelle dimostrazioni tramite la loro *caratterizzazione con $epsilon$*:
- $s = sup A <==> (forall x in A, space x <= s) " e " (forall epsilon > 0, space exists x in A : x > s - epsilon)$ _(nessun numero più piccolo di $s$ è ancora maggiorante)_;
- $i = inf A <==> (forall x in A, space x >= i) " e " (forall epsilon > 0, space exists x in A : x < i + epsilon)$ _(nessun numero più grande di $i$ è ancora minorante)_.

=== Proprietà archimedea e densità di $QQ$ in $RR$

Dall'Assioma di Completezza discende che i numeri naturali non sono limitati superiormente in $RR$ (*Proprietà archimedea*: per ogni $x in RR$ esiste $n in NN_+$ tale che $n > x$; equivalentemente, per ogni $epsilon > 0$ esiste $n in NN_+$ con $1/n < epsilon$). Su questa proprietà poggiano il limite di $1/n$ e la distribuzione capillare dei razionali lungo tutta la retta reale:

*Teorema 0.2.2 (Densità di $QQ$ in $RR$).* _Per ogni coppia di reali $x < y$, esiste almeno un numero razionale $q in QQ$ tale che $x < q < y$._

#dimostrazione(titolo: "Dimostrazione (Densità di Q in R e esempio su inf)")[
  1. *Esistenza di $q in QQ$ in $(x, y)$:* poiché $y - x > 0$, per la proprietà archimedea esiste $n in NN_+$ tale che $n (y - x) > 1$, ossia $1 / n < y - x$. Sempre per la proprietà archimedea (applicata a $|n x|$), esiste un intero $m in ZZ$ tale che $m - 1 <= n x < m$ (scegliendo il più piccolo intero strettamente maggiore di $n x$). Dividendo per $n > 0$ si ottiene $x < m / n <= x + 1 / n < x + (y - x) = y$, quindi $q = m / n in QQ$ soddisfa $x < q < y$.
  2. *Esempio applicativo ($inf {1 / n : n in NN_+} = 0$):* l'insieme $S = {1 / n : n in NN_+}$ è limitato inferiormente da $0$ ($1/n > 0$ per ogni $n$). Fissato qualunque $epsilon > 0$, per la proprietà archimedea esiste $n in NN_+$ con $1 / n < epsilon = 0 + epsilon$: per la caratterizzazione con $epsilon$, risulta esattamente $inf S = 0$.
]

=== Valore assoluto e disuguaglianze triangolari

Dato $x in RR$, il *valore assoluto* (o modulo) è $|x| = x$ se $x >= 0$, e $|x| = -x$ se $x < 0$. Per ogni $x, y in RR$ valgono:
1. $|x| >= 0$, con $|x| = 0 <==> x = 0$; $quad$ 2. $|-x| = |x|$; $quad$ 3. $|x y| = |x| |y|$;
4. *disuguaglianza triangolare:* $|x + y| <= |x| + |y|$;
5. *disuguaglianza triangolare inversa:* $abs(|x| - |y|) <= |x + y|$ (e quindi anche $abs(|x| - |y|) <= |x - y|$).

// ============================================================
== Potenze, fattoriale, binomio di Newton, radici e logaritmi
// ============================================================

Per $a in RR$ e $n in NN_+$, la potenza $a^n$ indica il prodotto di $n$ fattori uguali ad $a$; per $a != 0$ si estende ad esponenti interi ponendo $a^0 = 1$ e $a^(-n) = 1 / a^n$. Valgono la monotonia ($a < b <==> a^n < b^n$ per $a, b > 0$, e $a^n < a^m <==> n < m$ per $a > 1$) e le consuete proprietà algebriche $(a b)^n = a^n b^n$, $a^(n+m) = a^n a^m$, $(a^n)^m = a^(n m)$.

Per sviluppare potenze di binomi o manipolare formule di Taylor e successioni occorrono il *fattoriale* e i *coefficienti binomiali*:
- *fattoriale* ($n in NN$): $0! = 1$ e $n! = n (n - 1) dots.c 2 dot 1$ per $n >= 1$ (numero di permutazioni di $n$ oggetti distinti);
- *coefficiente binomiale* ($0 <= k <= n$):
  $
    binom(n, k) = frac(n!, k! (n - k)!),
  $
  che conta i sottoinsiemi di $k$ elementi estraibili da un insieme di $n$ elementi;
- *formula del binomio di Newton:* per ogni $a, b in RR$ e $n in NN$,
  $
    (a + b)^n = sum_(k=0)^n binom(n, k) a^(n-k) b^k.
  $

=== Radici $n$-esime, potenze reali e logaritmi

Dato $x >= 0$ ed $n in NN_+$, esiste un unico reale non negativo $y >= 0$ tale che $y^n = x$, definito tramite completezza come $y = sup {t in [0, +infinity) : t^n <= x}$: tale numero è la *radice $n$-esima aritmetica* $root(n, x)$. Occorre distinguere la parità di $n$:
- se $n$ è *pari* e $x > 0$, l'equazione $y^n = x$ ha *due* soluzioni reali, $plus.minus root(n, x)$ (mentre per $x < 0$ non ne ha nessuna in $RR$);
- se $n$ è *dispari*, per ogni $x in RR$ esiste un'unica radice reale $root(n, x)$, ponendo $root(n, x) = -root(n, -x)$ quando $x < 0$.

Per una base positiva $x in RR_+$ si definisce la potenza a esponente razionale $r = p / q in QQ$ ($q in NN_+$) tramite $x^r = root(q, x^p)$, estendendola poi a qualunque esponente *reale* $r in RR$ per approssimazione:
$
  x^r = cases(
    sup {x^q : q in QQ, space q < r} & "se " x > 1,
    1 & "se " x = 1,
    (1 / x)^(-r) & "se " 0 < x < 1.
  )
$
Le proprietà algebriche delle potenze e le regole di monotonia ($r < s ==> x^r < x^s$ se $x > 1$, verso opposto se $0 < x < 1$; $x < y ==> x^r < y^r$ se $r > 0$, verso opposto se $r < 0$) restano valide per tutti gli esponenti reali $r, s in RR$.

*Logaritmi.* Fissata una base $a in RR_+ without {1}$ e un argomento $b in RR_+$, esiste un *unico* esponente reale $x in RR$ tale che $a^x = b$: esso è il *logaritmo in base $a$ di $b$*, indicato con $log_a b$. Per $r in RR$, $x, y in RR_+$ e $a, b in RR_+ without {1}$ valgono le quattro proprietà operative:
1. $log_a (x y) = log_a x + log_a y$; $quad$ 2. $log_a (1 / x) = -log_a x$;
3. $log_a (x^r) = r log_a x$; $quad$ 4. *cambio di base:* $log_b x = (log_b a)(log_a x)$.

Nel corso, salvo diversa indicazione esplicita della base, $log x = ln x = log_e x$ indica il *logaritmo naturale* in base $e approx 2","71828dots$ (numero di Nepero).

// ============================================================
== Relazioni, funzioni, invertibilità e composizione
// ============================================================

Una *relazione* tra due insiemi $A$ e $B$ è un qualunque sottoinsieme $R subset.eq A times B$ (ad esempio la relazione d'ordine $x < y$ corrisponde a ${(x, y) in RR^2 : x < y}$).

Una *funzione* $f : A -> B$ è una particolare corrispondenza che associa a *ogni* elemento $x in A$ (*dominio* $dom f = A$) *uno e un solo* elemento $f(x) in B$ (*codominio*), detto *immagine* di $x$ tramite $f$. L'insieme di tutti i valori effettivamente assunti costituisce l'*immagine* della funzione: $op("Im") f = f(A) = {f(x) : x in A} subset.eq B$, mentre il *grafico* è il sottoinsieme di $A times B$ definito da $Gamma(f) = {(x, y) in A times B : y = f(x)}$. Più in generale, per ogni $I subset.eq A$ e $J subset.eq B$ si definiscono:
- l'*immagine di $I$:* $f(I) = {f(x) : x in I} subset.eq B$;
- la *controimmagine di $J$:* $f^(-1)(J) = {x in A : f(x) in J} subset.eq A$ (definita anche quando $f$ non è invertibile!).

Le proprietà di invertibilità di $f : A -> B$ dipendono dal numero di controimmagini in $A$ di ciascun elemento $y in B$:
1. $f$ è *iniettiva* se $x != x' ==> f(x) != f(x')$ (ogni $y in B$ ha *al più una* controimmagine in $A$);
2. $f$ è *suriettiva* se $f(A) = B$ (ogni $y in B$ ha *almeno una* controimmagine in $A$);
3. $f$ è *biiettiva* se è iniettiva e suriettiva (ogni $y in B$ ha *esattamente una* controimmagine in $A$).

Data $f : A -> B$, si usano tre operazioni fondamentali:
- *restrizione:* se $I subset.eq A$, $f|_I : I -> B$ è definita da $f|_I (x) = f(x)$ per ogni $x in I$;
- *composizione:* se $f : A -> B$ e $g : C -> D$ verificano $f(A) subset.eq C$, la funzione composta $g compose f : A -> D$ è definita da $(g compose f)(x) = g(f(x))$;
- *funzione inversa:* se $f : A -> B$ è *iniettiva*, si definisce l'*inversa* $f^(-1) : f(A) -> A$ ponendo $f^(-1)(y) = x <==> f(x) = y$ (soddisfa $f^(-1) compose f = op("id")_A$, dove $op("id")_A (x) = x$ è l'identità su $A$).

// ============================================================
== Funzioni reali: dominio naturale, limitatezza, monotonia e simmetrie
// ============================================================

Una funzione si dice *reale di variabile reale* quando $A subset.eq RR$ e $B subset.eq RR$ (o *di $n$ variabili reali* se $A subset.eq RR^n$). Quando una funzione è assegnata mediante una formula analitica senza specificarne il dominio (ad es. $f(x) = (3x^2 + 5) / (x - 5)$, definita per $x != 5$, oppure $g(x) = log_2 sqrt(x + 1)$, definita per $x > -1$), si sottintende il *dominio naturale*, ossia il più grande sottoinsieme di $RR$ in cui l'espressione ha significato.

Per una funzione $f : A -> RR$ e un sottoinsieme $I subset.eq A$:
- *limitatezza ed estremi:* si pongono $sup_I f = sup f(I)$, $inf_I f = inf f(I)$, $max_I f = max f(I)$ e $min_I f = min f(I)$ (scrivendo semplicemente $sup f, inf f, dots$ quando $I = A$). Pertanto $f$ è limitata superiormente $<==> sup f < +infinity$, limitata inferiormente $<==> inf f > -infinity$, e *limitata* se valgono entrambe;
- *monotonia:* su $I subset.eq A$, $f$ è *crescente* se $x <= x' ==> f(x) <= f(x')$, *strettamente crescente* se $x < x' ==> f(x) < f(x')$, *decrescente* se $x <= x' ==> f(x) >= f(x')$, *strettamente decrescente* se $x < x' ==> f(x) > f(x')$; si dice *(strettamente) monotona* se verifica uno dei due andamenti;
- *parità e disparità:* se $A$ è simmetrico rispetto all'origine ($x in A ==> -x in A$), $f$ è *pari* se $f(-x) = f(x)$ (grafico simmetrico rispetto all'asse $y$) e *dispari* se $f(-x) = -f(x)$ (simmetrico rispetto all'origine);
- *periodicità:* dato $T > 0$, $f$ è *$T$-periodica* su $A$ se per ogni $x in A$ si ha $x plus.minus T in A$ e $f(x + T) = f(x)$. Il più piccolo $T > 0$ per cui ciò vale, se esiste, è detto *periodo minimo* (o *fondamentale*) di $f$.
