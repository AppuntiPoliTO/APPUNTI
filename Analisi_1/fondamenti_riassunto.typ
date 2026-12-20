#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Insiemi, Numeri Reali e Funzioni

#nota[
  *Notazione del capitolo.* Indichiamo con $NN = {0, 1, 2, dots}$ l'insieme dei numeri naturali (e $NN_+ = NN without {0}$), $ZZ$ gli interi, $QQ$ i razionali, $RR$ i reali, $RR_+ = (0, +infinity)$, $RR_- = (-infinity, 0)$, $Rbar = RR union {-infinity, +infinity}$ la retta reale estesa e $CC$ i numeri complessi. Per una funzione $f : A -> B$, $dom f = A$ indica il dominio, $op("Im") f = f(A)$ l'immagine e $Gamma(f)$ il grafico.
]

Questo capitolo funge da *prontuario di prerequisiti*: fissa il linguaggio formale, le proprietà strutturali dei numeri reali (a partire dall'Assioma di Completezza) e i concetti fondamentali su funzioni reali usati nei capitoli successivi. In prima lettura può essere consultato selettivamente come riferimento rapido.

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

I sottoinsiemi di $RR$ privi di interruzioni (tali cioè che ogni numero compreso tra due loro elementi appartiene anch'esso all'insieme) si chiamano *intervalli* e si classificano in *intervalli limitati* — aperti $(a, b)$ e semiaperti $(a, b]$, $[a, b)$ per $a < b$, chiusi $[a, b]$ per $a <= b$ — e *intervalli illimitati* (semirette aperte $(-infinity, a)$ e $(a, +infinity)$, semirette chiuse $(-infinity, a]$ e $[a, +infinity)$, oltre all'intera retta $(-infinity, +infinity) = RR$).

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

#nota-metodo(titolo: [Negare una definizione $epsilon$-$delta$])[
  Per negare una condizione quantificata come $forall epsilon > 0, space exists delta > 0 : forall x in A, space (dots ==> |f(x) - ell| < epsilon)$, si convertono in sequenza tutti i quantificatori e si nega l'implicazione finale ricordando che $not(P ==> Q) <==> P and not Q$: si ottiene così $exists epsilon > 0 : forall delta > 0, space exists x in A$ tale che le ipotesi valgono *ma* $|f(x) - ell| >= epsilon$. È lo strumento standard per provare che un limite *non* vale $ell$.
]

=== Assiomi di Peano e Principio di induzione

L'insieme dei numeri naturali $NN = {0, 1, 2, dots}$ è caratterizzato dagli *Assiomi di Peano* (esistenza dello $0$, funzione successore $n |-> n + 1$ iniettiva che non assume mai il valore $0$, e assioma di induzione). Da quest'ultimo discende lo strumento dimostrativo fondamentale per proprietà indicizzate su $NN$:

*Principio di induzione.* Sia $P(n)$ una proposizione dipendente da $n in NN$ e sia $n_0 in NN$ (tipicamente $n_0 = 0$ oppure $n_0 = 1$). Se valgono:
1. *base dell'induzione:* $P(n_0)$ è vera;
2. *passo induttivo:* per ogni $n >= n_0$, l'ipotesi induttiva $P(n)$ implica $P(n + 1)$;
allora $P(n)$ è vera per ogni $n >= n_0$.

#dimostrazione(titolo: "Due dimostrazioni per induzione", breakable: false)[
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
  Supponiamo per assurdo che esistano $p, q in ZZ$ ($q != 0$) primi tra loro tali che $(p/q)^2 = 2$. Ricordando che il quadrato di un numero dispari è dispari (quindi $n^2$ pari $==> n$ pari), otteniamo:
  $
    (p / q)^2 = 2 ==> p^2 = 2 q^2 ==> p = 2 k space (k in ZZ) ==> 4 k^2 = 2 q^2 ==> q^2 = 2 k^2 ==> q " pari".
  $
  Tanto $p$ quanto $q$ risultano quindi pari, contraddicendo l'ipotesi che siano primi tra loro.
]

La lacuna lasciata in $QQ$ da numeri come $sqrt(2)$ (si pensi all'insieme ${q in QQ : q^2 < 2}$, limitato ma privo di estremo superiore in $QQ$) è colmata dall'assioma caratteristico dei numeri reali, formulabile in modo equivalente tramite l'*elemento separatore* o tramite l'esistenza di $sup$ e $inf$:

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

Dall'Assioma di Completezza discende che i numeri naturali non sono limitati superiormente in $RR$ (*Proprietà archimedea*: per ogni $x in RR$ esiste $n in NN_+$ tale che $n > x$; equivalentemente, per ogni $epsilon > 0$ esiste $n in NN_+$ con $1/n < epsilon$). Da questa proprietà discendono il limite di $1/n$ e la densità di $QQ$ in $RR$:

*Teorema 0.2.2 (Densità di $QQ$ in $RR$).* _Per ogni coppia di reali $x < y$, esiste almeno un numero razionale $q in QQ$ tale che $x < q < y$._

#dimostrazione(titolo: "Dimostrazione (Densità di Q in R e esempio su inf)")[
  1. *Esistenza di $q in QQ$ in $(x, y)$:* poiché $y - x > 0$, per la proprietà archimedea esiste $n in NN_+$ tale che $n (y - x) > 1$, ossia $1 / n < y - x$. Scelto poi il più piccolo intero $m in ZZ$ strettamente maggiore di $n x$, vale $m - 1 <= n x < m$. Dividendo per $n > 0$:
     $
       x < m / n <= x + 1 / n < x + (y - x) = y,
     $
     quindi $q = m / n in QQ$ soddisfa $x < q < y$.
  2. *Esempio applicativo ($inf {1 / n : n in NN_+} = 0$):* l'insieme $S = {1 / n : n in NN_+}$ è limitato inferiormente da $0$ ($1/n > 0$ per ogni $n$). Fissato qualunque $epsilon > 0$, per la proprietà archimedea esiste $n in NN_+$ con $1 / n < epsilon = 0 + epsilon$: per la caratterizzazione con $epsilon$, risulta esattamente $inf S = 0$.
]

=== Valore assoluto e disuguaglianze triangolari

Dato $x in RR$, il *valore assoluto* (o modulo) è $|x| = x$ se $x >= 0$, e $|x| = -x$ se $x < 0$. Per ogni $x, y in RR$ valgono:
1. $|x| >= 0$, con $|x| = 0 <==> x = 0$; $quad$ 2. $|-x| = |x|$; $quad$ 3. $|x y| = |x| |y|$;
4. *disuguaglianza triangolare:* $|x + y| <= |x| + |y|$;
5. *disuguaglianza triangolare inversa:* $abs(|x| - |y|) <= |x + y|$ (e quindi anche $abs(|x| - |y|) <= |x - y|$).

Per ogni $a > 0$ e $x_0 in RR$, le disequazioni con valore assoluto traducono direttamente l'appartenenza a intervalli o semirette:
$
  |x| <= a <==> x in [-a, a], quad |x| >= a <==> x in (-infinity, -a] union [a, +infinity), quad |x - x_0| <= a <==> x in [x_0 - a, x_0 + a].
$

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
3. $log_a (x^r) = r log_a x$; $quad$ 4. *cambio di base:* $log_a x = (log_b x) / (log_b a)$ (in particolare $log_a x = (log x) / (log a)$).

Nel corso, salvo diversa indicazione esplicita della base, $log x = ln x = log_e x$ indica il *logaritmo naturale* in base $e approx 2","71828dots$ (numero di Nepero).

// ============================================================
== Relazioni, funzioni, invertibilità e composizione
// ============================================================

Una *relazione* tra due insiemi $A$ e $B$ è un qualunque sottoinsieme $R subset.eq A times B$ (ad esempio la relazione d'ordine $x < y$ corrisponde a ${(x, y) in RR^2 : x < y}$).

Una *funzione* $f : A -> B$ è una particolare corrispondenza che associa a *ogni* elemento $x in A$ (*dominio* $dom f = A$) *uno e un solo* elemento $f(x) in B$ (*codominio*), detto *immagine* di $x$ tramite $f$. L'insieme di tutti i valori effettivamente assunti costituisce l'*immagine* della funzione: $op("Im") f = f(A) = {f(x) : x in A} subset.eq B$, mentre il *grafico* è il sottoinsieme di $A times B$ definito da $Gamma(f) = {(x, y) in A times B : y = f(x)}$. Più in generale, per ogni $I subset.eq A$ e $J subset.eq B$ si definiscono:
- l'*immagine di $I$:* $f(I) = {f(x) : x in I} subset.eq B$;
- la *controimmagine di $J$:* $f^(-1)(J) = {x in A : f(x) in J} subset.eq A$ (definita anche quando $f$ non è invertibile).

Le proprietà di invertibilità di $f : A -> B$ dipendono dal numero di controimmagini in $A$ di ciascun elemento $y in B$:
1. $f$ è *iniettiva* se $x != x' ==> f(x) != f(x')$ (ogni $y in B$ ha *al più una* controimmagine in $A$);
2. $f$ è *suriettiva* se $f(A) = B$ (ogni $y in B$ ha *almeno una* controimmagine in $A$);
3. $f$ è *biiettiva* se è iniettiva e suriettiva (ogni $y in B$ ha *esattamente una* controimmagine in $A$).

_Esempio rapido:_ $f : RR -> RR$, $f(x) = x^2$ non è iniettiva ($f(-2) = f(2) = 4$, quindi $f^(-1)({4}) = {-2, 2}$ e $f^(-1)([0, 4]) = [-2, 2]$) né suriettiva ($f^(-1)({-1}) = emptyset$); ristretta a $[0, +infinity) -> [0, +infinity)$ diventa invece biiettiva.

Data $f : A -> B$, si usano quattro operazioni fondamentali:
- *restrizione e prolungamento:* se $I subset.eq A$, la *restrizione* $f|_I : I -> B$ è definita da $f|_I (x) = f(x)$ per ogni $x in I$; viceversa, se $A subset.eq tilde(A)$, una funzione $tilde(f) : tilde(A) -> B$ tale che $tilde(f)|_A = f$ si dice *prolungamento* (o estensione) di $f$ ad $tilde(A)$;
- *composizione:* date $f : A -> B$ e $g : C -> D$, la funzione composta $g compose f$ è definita sul *massimo dominio di composizione* $dom(g compose f) = {x in A : f(x) in C} = A inter f^(-1)(C)$ tramite $(g compose f)(x) = g(f(x))$ (se $f(A) subset.eq C$, allora $dom(g compose f) = A$);
- *funzione inversa:* se $f : A -> B$ è *iniettiva*, si definisce l'*inversa* $f^(-1) : f(A) -> A$ ponendo $f^(-1)(y) = x <==> f(x) = y$ (soddisfa $f^(-1) compose f = op("id")_A$, dove $op("id")_A (x) = x$ è l'identità su $A$). Se sia $f : A -> B$ sia $g : B -> C$ sono biiettive, anche $g compose f$ è biiettiva e l'inversa inverte l'ordine: $(g compose f)^(-1) = f^(-1) compose g^(-1)$.

=== Funzioni notevoli e inverse elementari

Oltre alle potenze, esponenziali, logaritmi e funzioni trigonometriche, nei temi d'esame ricorrono tre funzioni reali definite a tratti:
- *segno:* $sgn(x) = 1$ se $x > 0$, $sgn(0) = 0$, $sgn(x) = -1$ se $x < 0$ (immagine ${-1, 0, 1}$);
- *parte intera:* $floor(x)$ (talvolta scritta anche $[x]$) indica il più grande intero $<= x$, ad es. $floor(2","7) = 2$ e $floor(-1","3) = -2$ (immagine $ZZ$);
- *mantissa (o parte frazionaria):* $M(x) = x - floor(x)$, compresa in $[0, 1)$ per ogni $x in RR$ e $1$-periodica (immagine $[0, 1)$).

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.8em,
    align: center,
    [
      #cetz.canvas(length: 0.78cm, {
        import cetz.draw: *
        line((-2.2, 0), (2.3, 0), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
        line((0, -1.5), (0, 1.6), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
        content((2.42, -0.18), text(size: 7.5pt)[$x$])
        content((0.20, 1.62), text(size: 7.5pt)[$y$])
        line((-2.0, -1), (0, -1), stroke: 1.45pt + c-norm)
        line((0, 1), (2.0, 1), stroke: 1.45pt + c-norm)
        circle((0, -1), radius: 0.08, fill: white, stroke: 0.9pt + c-norm)
        circle((0, 1), radius: 0.08, fill: white, stroke: 0.9pt + c-norm)
        circle((0, 0), radius: 0.08, fill: c-norm, stroke: 0.9pt + c-norm)
        content((-0.25, 1.0), text(size: 7.5pt)[$1$], anchor: "east")
        content((0.22, -1.0), text(size: 7.5pt)[$-1$], anchor: "west")
      })
      #v(2pt)
      #text(size: 8.5pt)[*$sgn(x)$*]
    ],
    [
      #cetz.canvas(length: 0.72cm, {
        import cetz.draw: *
        line((-2.3, 0), (2.6, 0), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
        line((0, -2.2), (0, 2.4), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
        content((2.72, -0.22), text(size: 7.5pt)[$x$])
        content((0.22, 2.42), text(size: 7.5pt)[$y$])
        for k in (-2, -1, 0, 1) {
          line((k, k), (k + 1, k), stroke: 1.4pt + c-norm)
          circle((k, k), radius: 0.075, fill: c-norm, stroke: 0.8pt + c-norm)
          circle((k + 1, k), radius: 0.075, fill: white, stroke: 0.8pt + c-norm)
        }
        content((1, -0.34), text(size: 7.5pt)[$1$])
        content((-0.25, 1), text(size: 7.5pt)[$1$], anchor: "east")
      })
      #v(2pt)
      #text(size: 8.5pt)[*$floor(x)$*]
    ],
    [
      #cetz.canvas(length: 0.78cm, {
        import cetz.draw: *
        line((-2.3, 0), (2.6, 0), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
        line((0, -0.5), (0, 1.6), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
        content((2.72, -0.18), text(size: 7.5pt)[$x$])
        content((0.20, 1.62), text(size: 7.5pt)[$y$])
        line((-2.0, 1), (2.2, 1), stroke: (paint: c-aux, dash: "dotted", thickness: 0.6pt))
        for k in (-2, -1, 0, 1) {
          line((k, 0), (k + 1, 1), stroke: 1.35pt + c-norm)
          circle((k, 0), radius: 0.075, fill: c-norm, stroke: 0.8pt + c-norm)
          circle((k + 1, 1), radius: 0.075, fill: white, stroke: 0.8pt + c-norm)
        }
        content((0.20, 1.08), box(fill: white, inset: (x: 1.5pt, y: 0.5pt), text(size: 7.5pt)[$1$]), anchor: "west")
      })
      #v(2pt)
      #text(size: 8.5pt)[*$M(x) = x - floor(x)$*]
    ],
  )
]

Per definire le inverse delle funzioni elementari non iniettive su tutto il dominio naturale, si restringe il dominio a un intervallo di stretta monotonia:

#block(breakable: false)[
  #align(center)[
    #table(
      columns: (auto, auto, auto, 1fr),
      fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
      table.header(
        text(fill: c-tabella-head-text, weight: "bold")[Funzione],
        text(fill: c-tabella-head-text, weight: "bold")[Dominio],
        text(fill: c-tabella-head-text, weight: "bold")[Immagine],
        text(fill: c-tabella-head-text, weight: "bold")[Restrizione invertita e proprietà chiave],
      ),
      [$sqrt(x)$], [$[0, +infinity)$], [$[0, +infinity)$], [Inversa di $x^2$ su $[0, +infinity)$; strettamente crescente.],
      [$log x$], [$(0, +infinity)$], [$RR$], [Inversa di $e^x$; strettamente crescente, $log(1) = 0$.],
      [$arcsin x$], [$[-1, 1]$], [$[-pi/2, pi/2]$], [Inversa di $sin$ su $[-pi/2, pi/2]$; dispari, strett. crescente.],
      [$arccos x$], [$[-1, 1]$], [$[0, pi]$], [Inversa di $cos$ su $[0, pi]$; strett. decrescente, $arccos x + arcsin x = pi/2$.],
      [$arctan x$], [$RR$], [$(-pi/2, pi/2)$], [Inversa di $tan$ su $(-pi/2, pi/2)$; dispari, strett. crescente, limitata.],
    )
  ]
]

// ============================================================
== Funzioni reali: dominio naturale, limitatezza, monotonia e simmetrie
// ============================================================

Una funzione si dice *reale di variabile reale* quando $A subset.eq RR$ e $B subset.eq RR$ (o *di $n$ variabili reali* se $A subset.eq RR^n$). Quando una funzione è assegnata mediante una formula analitica senza specificarne il dominio (ad es. $f(x) = (3x^2 + 5) / (x - 5)$, definita per $x != 5$, oppure $g(x) = log_2 sqrt(x + 1)$, definita per $x > -1$), si sottintende il *dominio naturale*, ossia il più grande sottoinsieme di $RR$ in cui l'espressione ha significato.

Per una funzione $f : A -> RR$ e un sottoinsieme $I subset.eq A$:
- *limitatezza ed estremi:* si pongono $sup_I f = sup f(I)$, $inf_I f = inf f(I)$, $max_I f = max f(I)$ e $min_I f = min f(I)$ (scrivendo semplicemente $sup f, inf f, dots$ quando $I = A$). Dalla caratterizzazione di $sup$ e $inf$ segue che $M = sup_I f in RR <==> (forall x in I, space f(x) <= M) and (forall epsilon > 0, space exists x in I : f(x) > M - epsilon)$, e simmetricamente $m = inf_I f in RR <==> (forall x in I, space f(x) >= m) and (forall epsilon > 0, space exists x in I : f(x) < m + epsilon)$. Inoltre $f$ è limitata superiormente $<==> sup f < +infinity$, limitata inferiormente $<==> inf f > -infinity$, e *limitata* se valgono entrambe;
- *monotonia:* su $I subset.eq A$, $f$ è *crescente* se $x <= x' ==> f(x) <= f(x')$, *strettamente crescente* se $x < x' ==> f(x) < f(x')$, *decrescente* se $x <= x' ==> f(x) >= f(x')$, *strettamente decrescente* se $x < x' ==> f(x) > f(x')$; si dice *(strettamente) monotona* se verifica uno dei due andamenti.

*Proposizione 0.5.1 (Stretta monotonia e iniettività).* _Ogni funzione $f : I -> RR$ strettamente monotona è iniettiva._

#dimostrazione(titolo: "Dimostrazione (e controesempi al viceversa)")[
  Siano $x_1, x_2 in I$ con $x_1 != x_2$; a meno di scambiarne i nomi, possiamo supporre $x_1 < x_2$. Se $f$ è strettamente crescente risulta $f(x_1) < f(x_2)$, mentre se è strettamente decrescente risulta $f(x_1) > f(x_2)$: in entrambi i casi $f(x_1) != f(x_2)$, dunque $f$ è iniettiva.

  Il *viceversa è falso in generale* quando il dominio non è un intervallo oppure quando $f$ non è continua:
  1. $f(x) = 1/x$ su $RR without {0}$ è iniettiva, ma non è monotona sull'intero dominio (infatti $-1 < 1$ e $f(-1) = -1 < 1 = f(1)$, mentre su $(0, +infinity)$ decresce);
  2. la funzione $f : RR -> RR$ definita ponendo $f(x) = x$ se $x in QQ$ e $f(x) = -x$ se $x in RR without QQ$ è biiettiva su tutto $RR$, ma non è monotona su alcun intervallo aperto.
]

- *parità e disparità:* se $A$ è simmetrico rispetto all'origine ($x in A ==> -x in A$), $f$ è *pari* se $f(-x) = f(x)$ (grafico simmetrico rispetto all'asse $y$) e *dispari* se $f(-x) = -f(x)$ (simmetrico rispetto all'origine). In particolare, se $f$ è *dispari e definita in $0$*, vale necessariamente $f(0) = -f(0) ==> f(0) = 0$.
  - *Algebra:* somma, differenza e combinazione lineare di funzioni pari sono pari (di dispari sono dispari); prodotto e quoziente di due funzioni con la *stessa* parità sono pari, mentre con parità *opposta* sono dispari.
  - *Composizione $g compose f$* (supposto $op("Im") f subset.eq dom g$ con domini simmetrici rispetto a $0$):
    #block(breakable: false, above: 0.4em, below: 0.4em)[
      #table(
        columns: (auto, 1fr, 1fr),
        fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
        table.header(
          text(fill: c-tabella-head-text, weight: "bold")[Interna $f$ \\ Esterna $g$],
          text(fill: c-tabella-head-text, weight: "bold")[$g$ pari],
          text(fill: c-tabella-head-text, weight: "bold")[$g$ dispari],
        ),
        [*$f$ pari*], table.cell(colspan: 2, align: center)[pari (per qualunque $g$)],
        [*$f$ dispari*], [pari], [dispari],
      )
    ]
- *periodicità:* dato $T > 0$, $f$ è *$T$-periodica* su $A$ se per ogni $x in A$ si ha $x plus.minus T in A$ e $f(x + T) = f(x)$. Il più piccolo $T > 0$ per cui ciò vale, se esiste, è detto *periodo minimo* (o *fondamentale*) di $f$ (la funzione costante o la funzione di Dirichlet non possiedono periodo minimo).

*Proposizione 0.5.2 (Periodi multipli e riscalamento).* _Se $f : A -> RR$ è $T$-periodica, allora $f$ è anche $(k T)$-periodica per ogni $k in NN_+$. Inoltre, per ogni $alpha != 0$, la funzione $g(x) = f(alpha x)$ definita su $A / alpha = {x in RR : alpha x in A}$ è periodica di periodo $T / abs(alpha)$ (e, se $T$ è il periodo minimo di $f$, allora $T / abs(alpha)$ è il periodo minimo di $g$)._

#dimostrazione(titolo: "Dimostrazione", breakable: false)[
  - *Periodi multipli:* per induzione su $k >= 1$,
    $
      f(x + (k + 1) T) = f((x + k T) + T) = f(x + k T) = f(x).
    $
  - *Riscalamento $T' = T / abs(alpha) > 0$:* per ogni $x in A / alpha$ si ha $alpha x in A$, dunque $alpha(x plus.minus T') = alpha x plus.minus sgn(alpha) T in A$ (cioè $x plus.minus T' in A / alpha$) e:
    $
      g(x + T') = f(alpha x + sgn(alpha) T) = f(alpha x) = g(x).
    $
  - *Minimalità:* se $g$ avesse un periodo $0 < T_1 < T'$, applicando il risultato a $f(y) = g(y / alpha)$ si otterrebbe per $f$ il periodo $abs(alpha) T_1 < T$, assurdo se $T$ è minimo.
]

// ============================================================
== Trasformazioni elementari di grafici
// ============================================================

A partire dal grafico noto di una funzione elementare $y = f(x)$ (definita su $A = dom f$), le operazioni algebriche sull'argomento $x$ o sul valore $f(x)$ producono trasformazioni geometriche dirette del grafico $Gamma(f)$:

#block(breakable: false)[
  #let c-base = luma(165)
  #table(
    columns: (auto, auto, 1fr, auto),
    align: (left, left, left, center + horizon),
    fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
    table.header(
      text(fill: c-tabella-head-text, weight: "bold")[Espressione],
      text(fill: c-tabella-head-text, weight: "bold")[Dominio],
      text(fill: c-tabella-head-text, weight: "bold")[Effetto geometrico su $Gamma(f)$],
      text(fill: c-tabella-head-text, weight: "bold")[Schema],
    ),
    [$f(x) + k$], [$A$], [Traslazione verticale di $+k$ (alto se $k > 0$, basso se $k < 0$).],
    [#cetz.canvas(length: 0.45cm, {
      import cetz.draw: *
      line((-1.4, 0), (1.4, 0), stroke: 0.5pt + c-geo)
      line((0, -0.7), (0, 1.5), stroke: 0.5pt + c-geo)
      bezier((-1.1, 0.2), (1.1, 0.2), (0, -0.5), stroke: (paint: c-base, dash: "dashed", thickness: 0.8pt))
      bezier((-1.1, 0.9), (1.1, 0.9), (0, 0.2), stroke: 1.35pt + c-vel)
    })],
    [$f(x + k)$], [$A - k$], [Traslazione orizzontale di $-k$ (sinistra se $k > 0$, destra se $k < 0$).],
    [#cetz.canvas(length: 0.45cm, {
      import cetz.draw: *
      line((-1.6, 0), (1.6, 0), stroke: 0.5pt + c-geo)
      line((0, -0.5), (0, 1.4), stroke: 0.5pt + c-geo)
      bezier((-0.6, 0.9), (1.2, 0.9), (0.3, -0.3), stroke: (paint: c-base, dash: "dashed", thickness: 0.8pt))
      bezier((-1.3, 0.9), (0.5, 0.9), (-0.4, -0.3), stroke: 1.35pt + c-vel)
    })],
    [$k f(x)$ ($k > 0$)], [$A$], [Dilatazione ($k > 1$) o contrazione ($0 < k < 1$) verticale.],
    [#cetz.canvas(length: 0.45cm, {
      import cetz.draw: *
      line((-1.4, 0), (1.4, 0), stroke: 0.5pt + c-geo)
      line((0, -0.5), (0, 1.5), stroke: 0.5pt + c-geo)
      bezier((-1.1, 0.6), (1.1, 0.6), (0, -0.2), stroke: (paint: c-base, dash: "dashed", thickness: 0.8pt))
      bezier((-1.1, 1.3), (1.1, 1.3), (0, -0.2), stroke: 1.35pt + c-vel)
    })],
    [$f(k x)$ ($k > 0$)], [$A / k$], [Contrazione ($k > 1$) o dilatazione ($0 < k < 1$) orizzontale.],
    [#cetz.canvas(length: 0.45cm, {
      import cetz.draw: *
      line((-1.5, 0), (1.5, 0), stroke: 0.5pt + c-geo)
      line((0, -0.5), (0, 1.4), stroke: 0.5pt + c-geo)
      bezier((-1.3, 1.1), (1.3, 1.1), (0, -0.3), stroke: (paint: c-base, dash: "dashed", thickness: 0.8pt))
      bezier((-0.7, 1.1), (0.7, 1.1), (0, -0.3), stroke: 1.35pt + c-vel)
    })],
    [$-f(x)$], [$A$], [Simmetria rispetto all'asse $x$ (ribaltamento alto-basso).],
    [#cetz.canvas(length: 0.45cm, {
      import cetz.draw: *
      line((-1.4, 0), (1.4, 0), stroke: 0.5pt + c-geo)
      line((0, -1.2), (0, 1.2), stroke: 0.5pt + c-geo)
      line((-1.1, 0.2), (1.1, 1.0), stroke: (paint: c-base, dash: "dashed", thickness: 0.8pt))
      line((-1.1, -0.2), (1.1, -1.0), stroke: 1.35pt + c-vel)
    })],
    [$f(-x)$], [$-A$], [Simmetria rispetto all'asse $y$ (ribaltamento destra-sinistra).],
    [#cetz.canvas(length: 0.45cm, {
      import cetz.draw: *
      line((-1.4, 0), (1.4, 0), stroke: 0.5pt + c-geo)
      line((0, -0.6), (0, 1.3), stroke: 0.5pt + c-geo)
      line((-0.4, 0.2), (1.2, 1.1), stroke: (paint: c-base, dash: "dashed", thickness: 0.8pt))
      line((0.4, 0.2), (-1.2, 1.1), stroke: 1.35pt + c-vel)
    })],
    [$-f(-x)$], [$-A$], [Simmetria centrale rispetto all'origine $(0, 0)$.],
    [#cetz.canvas(length: 0.45cm, {
      import cetz.draw: *
      line((-1.4, 0), (1.4, 0), stroke: 0.5pt + c-geo)
      line((0, -1.2), (0, 1.2), stroke: 0.5pt + c-geo)
      line((-0.2, 0.2), (1.1, 1.0), stroke: (paint: c-base, dash: "dashed", thickness: 0.8pt))
      line((0.2, -0.2), (-1.1, -1.0), stroke: 1.35pt + c-vel)
    })],
    [$|f(x)|$], [$A$], [Mantiene la parte $f >= 0$; ribalta rispetto all'asse $x$ la parte $f < 0$.],
    [#cetz.canvas(length: 0.45cm, {
      import cetz.draw: *
      line((-1.5, 0), (1.5, 0), stroke: 0.5pt + c-geo)
      line((0, -1.0), (0, 1.2), stroke: 0.5pt + c-geo)
      line((-1.2, -0.7), (0.1, 0.8), (1.2, -0.4), stroke: (paint: c-base, dash: "dashed", thickness: 0.8pt))
      line((-1.2, 0.7), (-0.56, 0), (0.1, 0.8), (0.83, 0), (1.2, 0.4), stroke: 1.35pt + c-vel)
    })],
    [$f(|x|)$], [$A^+ union (-A^+)$], [Posto $A^+ = A inter [0, +infinity)$, conserva $f$ su $A^+$ e la riflette su $-A^+$.],
    [#cetz.canvas(length: 0.45cm, {
      import cetz.draw: *
      line((-1.5, 0), (1.5, 0), stroke: 0.5pt + c-geo)
      line((0, -0.7), (0, 1.3), stroke: 0.5pt + c-geo)
      line((-1.1, -0.4), (0, 0.3), stroke: (paint: c-base, dash: "dashed", thickness: 0.8pt))
      line((-1.1, 1.1), (0, 0.3), (1.1, 1.1), stroke: 1.35pt + c-vel)
    })],
  )
]

*Simmetrie rispetto a rette e punti traslati:* generalizzando parità e disparità rispetto all'origine, $f$ è *simmetrica rispetto alla retta verticale $x = k$* se e solo se (con dominio simmetrico rispetto a $k$) soddisfa $f(2k - x) = f(x)$ (equivalentemente $f(k + h) = f(k - h)$), mentre è *simmetrica rispetto al punto $(k, 0)$* se e solo se soddisfa $f(2k - x) = -f(x)$ (equivalentemente $f(k + h) = -f(k - h)$).

#nota-attenzione(titolo: [Attenzione — Ordine delle trasformazioni su asse $x$])[
  Per ottenere $f(a x + b)$ con $a > 0$ da $f(x)$, conviene prima fattorizzare $f(a(x + b/a))$: una traslazione seguita da un riscalamento *non* coincide con il riscalamento seguito dalla stessa traslazione. Ad esempio $f(2x - 4) = f(2(x - 2))$ contrae di $1/2$ e poi trasla a destra di $2$ (non di $4$!).
]

#esempio(titolo: "Esempio guidato: grafico di una funzione razionale con modulo e composizione")[
  Tracciamo il grafico di $g(x) = abs((2x + 1)/(x - 2))$ per $x != 2$ e discutiamone la composizione con $h(y) = arctan y$.
  1. *Divisione polinomiale:* riscriviamo l'argomento interno come funzione omografica centrata:
     $
       (2x + 1)/(x - 2) = (2(x - 2) + 5)/(x - 2) = 2 + 5 / (x - 2).
     $
  2. *Catena di trasformazioni da $1/x$:*
     - partiamo dall'iperbole equilatera $y = 1/x$;
     - dilatiamo verticalmente di un fattore $5$ ottenendo $5/x$;
     - trasliamo a destra di $2$ e in alto di $2$ ottenendo $f(x) = 2 + 5/(x - 2)$ (asintoto verticale $x = 2$, asintoto orizzontale $y = 2$, zero in $x = -1/2$ e intersezione con l'asse $y$ in $(0, -1/2)$);
     - applichiamo il modulo $|f(x)|$: per $x in (-1/2, 2)$ la funzione è negativa e viene ribaltata sopra l'asse $x$ (formando un *punto angoloso* in $(-1/2, 0)$, con vertice verso il basso e pendenze laterali $minus.plus 4/5$, e passando per $(0, 1/2)$), mentre resta invariata su $(-infinity, -1/2]$ e $(2, +infinity)$.
  3. *Composizione con $arctan$:* poiché $op("Im")(g) = [0, +infinity) subset.eq dom(arctan) = RR$ e $arctan$ è strettamente crescente su $[0, +infinity)$ con valori in $[0, pi/2)$, la composta $(arctan compose g)(x) = arctan abs((2x + 1)/(x - 2))$ mantiene gli stessi intervalli di monotonia e lo zero angoloso in $-1/2$, tende a $pi/2$ per $x -> 2$ e ad $arctan 2$ per $x -> plus.minus infinity$.
]

#block(breakable: false)[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1.0em,
    align: (center + bottom, center + bottom),
    [
      #cetz.canvas(length: 0.48cm, {
        import cetz.draw: *
        line((-4.2, 0), (6.5, 0), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
        line((0, -2.6), (0, 6.2), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
        content((6.7, -0.35), text(size: 7.5pt)[$x$])

        line((2, -2.4), (2, 6.0), stroke: (paint: c-vel, dash: "dashed", thickness: 0.75pt))
        line((-4.0, 2), (6.2, 2), stroke: (paint: c-vel, dash: "dashed", thickness: 0.75pt))
        content((2.35, -0.45), text(size: 7.5pt, fill: c-vel)[$2$])
        content((-0.45, 2.3), text(size: 7.5pt, fill: c-vel)[$2$])

        let pts-l = range(0, 36).map(i => { let x = -4.0 + i * 3.5 / 35; (x, 2 + 5 / (x - 2)) })
        line(..pts-l, stroke: 1.35pt + c-norm)
        let pts-neg = range(0, 28).map(i => { let x = -0.5 + i * 1.38 / 27; (x, 2 + 5 / (x - 2)) })
        line(..pts-neg, stroke: (paint: c-aux, dash: "dashed", thickness: 1.05pt))
        let pts-m = range(0, 36).map(i => { let x = -0.5 + i * 1.86 / 35; (x, calc.abs(2 + 5 / (x - 2))) })
        line(..pts-m, stroke: 1.35pt + c-norm)
        let pts-r = range(0, 36).map(i => { let x = 3.28 + i * 2.92 / 35; (x, 2 + 5 / (x - 2)) })
        line(..pts-r, stroke: 1.35pt + c-norm)

        circle((-0.5, 0), radius: 0.11, fill: c-vel, stroke: none)
        circle((0, 0.5), radius: 0.09, fill: c-norm, stroke: none)
        content((-0.92, -0.58), text(size: 7pt)[$-1/2$])
        content((0.55, 0.65), text(size: 7pt)[$1/2$])
      })
      #v(2pt)
      #text(size: 8.5pt)[$g(x) = abs((2x + 1)/(x - 2))$]
    ],
    [
      #cetz.canvas(length: 0.48cm, {
        import cetz.draw: *
        let sy = 2.8
        let pi2 = calc.pi / 2
        let at2 = calc.atan(2).rad()

        line((-4.2, 0), (6.5, 0), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
        line((0, -0.95), (0, 5.2), stroke: 0.7pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.65))
        content((6.7, -0.35), text(size: 7.5pt)[$x$])

        line((-4.0, sy * at2), (6.2, sy * at2), stroke: (paint: c-vel, dash: "dashed", thickness: 0.75pt))
        line((-0.3, sy * pi2), (2.4, sy * pi2), stroke: (paint: c-aux, dash: "dotted", thickness: 0.7pt))
        line((2, 0), (2, sy * pi2), stroke: (paint: c-aux, dash: "dotted", thickness: 0.7pt))
        content((-1.15, sy * at2 + 0.35), text(size: 7pt, fill: c-vel)[$arctan 2$])
        content((-0.65, sy * pi2 + 0.15), text(size: 7pt)[$pi/2$])
        content((2.0, -0.45), text(size: 7.5pt)[$2$])

        let pts-l = range(0, 41).map(i => { let x = -4.0 + i * 3.5 / 40; (x, sy * calc.atan(calc.abs(2 + 5 / (x - 2))).rad()) })
        line(..pts-l, stroke: 1.35pt + c-norm)
        let pts-m = range(0, 61).map(i => { let x = -0.5 + i * 2.46 / 60; (x, sy * calc.atan(calc.abs(2 + 5 / (x - 2))).rad()) })
        line(..pts-m, stroke: 1.35pt + c-norm)
        let pts-r = range(0, 61).map(i => { let x = 2.04 + i * 4.16 / 60; (x, sy * calc.atan(calc.abs(2 + 5 / (x - 2))).rad()) })
        line(..pts-r, stroke: 1.35pt + c-norm)

        circle((-0.5, 0), radius: 0.11, fill: c-vel, stroke: none)
        circle((2, sy * pi2), radius: 0.12, fill: white, stroke: 1.1pt + c-norm)
        content((-0.68, -0.68), text(size: 7pt)[$-1/2$])
      })
      #v(2pt)
      #text(size: 8.5pt)[$(arctan compose g)(x)$]
    ],
  )
  #dida[Costruzione di $g(x) = abs((2x+1)/(x-2))$ per ribaltamento del ramo negativo (tratteggiato) e sua composizione con $arctan$.]
]
