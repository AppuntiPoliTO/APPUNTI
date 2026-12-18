#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Integrali di Riemann

#nota[
  *Notazione del capitolo.* Data $f : [a, b] -> RR$ limitata, $cal(P) = {x_0, x_1, dots, x_n}$ con $a = x_0 < x_1 < dots < x_n = b$ indica una partizione di $[a, b]$; $H_f^+$ e $H_f^-$ indicano gli insiemi delle funzioni maggioranti e minoranti a scala di $f$; $intsup_([a, b]) f$ e $intinf_([a, b]) f$ sono gli integrali superiore e inferiore; $i = inf_(x in [a, b]) f(x)$ e $s = sup_(x in [a, b]) f(x)$.
]

Il calcolo dell'area di figure delimitate da curve richiede una definizione rigorosa che non dipenda dal saper trovare una primitiva elementare di $f(x)$ (molte funzioni continue non ne possiedono una). L'idea di Riemann — raffinata nella formulazione di Darboux — consiste nell'approssimare la funzione mediante *funzioni a scala*, cioè somme finite di rettangoli di cui conosciamo l'area esattamente, e verificare quando le stime per eccesso e per difetto convergono allo stesso numero. Il *Teorema Fondamentale del Calcolo Integrale* collegherà poi rigorosamente questo problema geometrico al calcolo delle primitive del Cap. 5.

// ============================================================
== Funzioni a scala
// ============================================================

*Definizione 6.1.1 (Partizione e raffinamento).* Dato un intervallo chiuso e limitato $[a, b]$, consideriamo $n + 1$ punti ordinati tali che:
$ a = x_0 < x_1 < x_2 < dots < x_(n-1) < x_n = b. $
Questi punti determinano una *partizione* $cal(P)$ dell'intervallo in $n$ sottointervalli $[x_(i-1), x_i]$ per $i = 1, dots, n$. Si dice *raffinamento* di $cal(P)$ una partizione $cal(P)'$ che contiene tutti i punti di $cal(P)$ (cioè $cal(P) subset.eq cal(P)'$, ottenuta aggiungendo eventuali nuovi nodi intermedi).

*Definizione 6.1.2 (Funzione a scala).* Una funzione $f : [a, b] -> RR$ si dice *funzione a scala adattata a una partizione* $cal(P)$ se è costante su ciascun sottointervallo aperto $(x_(i-1), x_i)$:
$ f(x) = c_i quad forall x in (x_(i-1), x_i), quad c_1, dots, c_n in RR. $
I valori assunti nei singoli nodi $x_i$ possono essere arbitrari: modificare un numero finito di punti non cambia le aree dei rettangoli né l'integrale. Inoltre, se $f$ è adattata a $cal(P)$, lo è automaticamente anche rispetto a ogni raffinamento $cal(P)'$, semplicemente ripetendo la stessa costante $c_i$ sui sottointervalli più piccoli in cui $(x_(i-1), x_i)$ viene suddiviso.

Quando si devono confrontare o combinare due funzioni a scala $f$ (adattata a $cal(Q)$) e $g$ (adattata a $cal(R)$), si prende il *raffinamento comune* $cal(P) = cal(Q) union cal(R)$ di punti $a = x_0 < x_1 < dots < x_n = b$: su ciascun sottointervallo comune $(x_(i-1), x_i)$, entrambe risultano costanti, rendendo immediate le relazioni $f = g$, $f <= g$ e la combinazione lineare $alpha f + beta g$.

#block(breakable: false)[
#align(center)[
  #include "figs/integrali_riemann_riassunto/integrali_riemann_riassunto-fig01.typ"
]
#dida[Esempio di funzione a scala adattata a una partizione $cal(P) = {x_0, x_1, x_2, x_3, x_4, x_5}$: costante sugli intervalli aperti, con contributo positivo sopra l'asse $x$ e negativo sotto.]
]

*Proposizione 6.1.3 (Combinazione lineare).* Se $f$ e $g$ sono funzioni a scala su $[a, b]$, allora per ogni $alpha, beta in RR$ anche $alpha f + beta g$ è una funzione a scala su $[a, b]$.

*Definizione 6.1.4 (Integrale di una funzione a scala).* Sia $f$ una funzione a scala su $I = [a, b]$ adattata alla partizione $cal(P) = {x_0, x_1, dots, x_n}$. Il suo *integrale definito* su $I$ è la somma delle aree con segno dei rettangoli determinati dai sottointervalli:
$ integral_I f = underbrace(c_1, text("valore su ") (x_0, x_1)) dot underbrace((x_1 - x_0), text("ampiezza")) + c_2 (x_2 - x_1) + dots + c_n (x_n - x_(n-1)) = sum_(i=1)^n c_i (x_i - x_(i-1)). $

*Proposizione 6.1.5 (Proprietà dell'integrale di funzioni a scala).* Per funzioni a scala $f, g$ su $I = [a, b]$ valgono quattro proprietà intuitive di misura:
+ *Indipendenza dalla partizione:* il valore di $integral_I f$ non dipende dalla particolare partizione $cal(P)$ scelta per rappresentare $f$ (un eventuale raffinamento spezza ciascun rettangolo in rettangoli più stretti di uguale altezza totale).
+ *Positività:* se $f >= 0$ su $I$, allora $integral_I f >= 0$ e coincide con l'area geometrica di $Q = {(x, y) : a <= x <= b, space 0 <= y <= f(x)}$.
+ *Linearità:* $forall alpha, beta in RR$, $integral_I (alpha f + beta g) = alpha integral_I f + beta integral_I g$.
+ *Monotonia:* se $f <= g$ su $I$ (almeno sugli intervalli aperti), allora $integral_I f <= integral_I g$.

#esempio(titolo: "Esempi di funzioni a scala")[
  + Sia $f$ a scala su $[0, 2]$ con $f(x) = -3$ su $(0, 1/2)$, $f(x) = 1$ su $(1/2, 1)$ e $f(x) = 5$ su $(1, 2)$. Allora $integral_([0, 2]) f = (-3) dot 1/2 + 1 dot 1/2 + 5 dot 1 = 4$.
  + La funzione parte intera $floor(x)$ è a scala su $[0, 4]$: vale $0$ su $(0,1)$, $1$ su $(1,2)$, $2$ su $(2,3)$, $3$ su $(3,4)$, quindi $integral_([0, 4]) floor(x) dif x = 0 dot 1 + 1 dot 1 + 2 dot 1 + 3 dot 1 = 6$.
]

// ============================================================
== Integrale di Riemann
// ============================================================

Estendiamo ora la nozione di integrale a funzioni generali $f : [a, b] -> RR$ schiacciando il grafico fra funzioni a scala che stanno sempre al di sopra e funzioni a scala che stanno sempre al di sotto. Affinché possano esistere funzioni a scala sopra e sotto $f$, è indispensabile richiedere preliminarmente che $f$ sia #ipotesi[limitata su $[a, b]$], cioè che esistano finiti entrambi gli estremi $i = inf_(x in [a, b]) f(x) in RR$ e $s = sup_(x in [a, b]) f(x) in RR$: le funzioni costanti $g_0 (x) equiv i$ e $h_0 (x) equiv s$ garantiscono infatti che le due famiglie seguenti siano certamente non vuote.

*Definizione 6.2.1 (Maggioranti e minoranti a scala).* Sia $f : [a, b] -> RR$ limitata e $cal(P) = {a = x_0, x_1, dots, x_n = b}$ una partizione. Una funzione a scala adattata a $cal(P)$ si dice:
- *maggiorante a scala* di $f$ se $f(x) <= h(x)$ per ogni $x in [a, b] without cal(P)$;
- *minorante a scala* di $f$ se $f(x) >= g(x)$ per ogni $x in [a, b] without cal(P)$.

Indichiamo con $H_f^+$ e $H_f^-$ rispettivamente gli insiemi di tutte le maggioranti e minoranti a scala di $f$.

#block(breakable: false)[
#align(center)[
  #include "figs/integrali_riemann_riassunto/integrali_riemann_riassunto-fig02.typ"
]
#dida[Stima dell'area tramite funzioni a scala: $g in H_f^-$ approssima per difetto (bordeaux), $h in H_f^+$ per eccesso (blu).]
]

*Definizione 6.2.2 (Integrale superiore, inferiore e di Riemann).* Data $f : [a, b] -> RR$ limitata, si definiscono la migliore stima per eccesso (*integrale superiore*) e la migliore stima per difetto (*integrale inferiore*):
$ intsup_([a, b]) f = inf { integral_([a, b]) h : h in H_f^+ }, quad quad intinf_([a, b]) f = sup { integral_([a, b]) g : g in H_f^- }. $

*Proposizione 6.2.3.* Se $f$ è limitata su $[a, b]$, allora entrambi gli integrali superiore e inferiore sono numeri reali finiti e vale sempre:
$ intinf_([a, b]) f <= intsup_([a, b]) f. $

#dimostrazione(titolo: "Dimostrazione (Proposizione 6.2.3)", breakable: false)[
  1. *Confronto puntuale su raffinamento comune:* fissate comunque $g in H_f^-$ e $h in H_f^+$, sia $cal(P)$ una partizione comune adattata a entrambe. Su $[a, b] without cal(P)$ si ha $g(x) <= f(x) <= h(x)$, quindi per monotonia degli integrali di funzioni a scala vale:
     $
       integral_([a, b]) g <= integral_([a, b]) h.
     $
  2. *Passaggio a estremo inferiore e superiore:* fissata $g in H_f^-$, l'insieme ${integral_([a, b]) h : h in H_f^+}$ è inferiormente limitato da $integral_([a, b]) g$ (e non vuoto, poiché contiene la costante $s$), quindi ammette estremo inferiore finito con:
     $
       integral_([a, b]) g <= intsup_([a, b]) f in RR.
     $
  Passando infine al $sup$ su $g in H_f^-$ (insieme anch'esso non vuoto e superiormente limitato da $intsup_([a, b]) f$), segue $intinf_([a, b]) f <= intsup_([a, b]) f$.
]

Quando lo scarto tra la migliore approssimazione dall'alto e la migliore approssimazione dal basso si annulla, le due stime individuano un unico numero ben definito, che chiamiamo integrale di Riemann.

*Definizione 6.2.4 (Funzione Riemann-integrabile).* Una funzione $f : [a, b] -> RR$ limitata si dice *Riemann-integrabile* su $[a, b]$ se:
$ intinf_([a, b]) f = intsup_([a, b]) f. $
Tale valore comune è l'*integrale di Riemann* di $f$ su $[a, b]$, denotato con $integral_([a, b]) f$ oppure $integral_a^b f(x) dif x$.

Per verificare l'integrabilità in una dimostrazione teorica risulta molto più pratico usare il criterio equivalente seguente: invece di calcolare effettivamente $intinf f$ e $intsup f$, basta trovare una maggiorante e una minorante a scala la cui differenza integrale possa essere resa arbitrariamente piccola.

#block(breakable: false)[
  *Teorema 6.2.5 (Criterio di integrabilità di Riemann).* Sia $f : [a, b] -> RR$ limitata. $f$ è Riemann-integrabile su $[a, b]$ se e solo se:
  $ forall epsilon > 0 quad exists h in H_f^+, space exists g in H_f^- quad text("tali che") quad integral_([a, b]) h - integral_([a, b]) g < epsilon. $
]

#figrid(
  [
    Geometricamente, per ogni funzione a scala $f_s >= 0$, l'integrale $integral_a^b f_s$ è la somma delle aree dei rettangoli $R_1, R_2, R_3$. Se $f >= 0$ è integrabile, $integral_a^b f$ rappresenta l'area del trapezoide compreso tra l'asse $x$, le rette verticali $x = a$, $x = b$ e il grafico di $f$. Se invece $f$ cambia segno su $[a, b]$, l'integrale misura l'area *algebrica* con segno, mentre l'area geometrica totale è data da $integral_a^b |f(x)| dif x$.
  ],
  include "figs/integrali_riemann_riassunto/integrali_riemann_riassunto-fig03.typ",
  columns: (0.9fr, 1.1fr),
)

#nota-attenzione(titolo: "Attenzione — Non tutte le funzioni limitate sono integrabili")[
  La *funzione di Dirichlet* su $[0, 1]$, definita da $f(x) = 1$ se $x in QQ$ e $f(x) = 0$ se $x in RR without QQ$, è limitata ma *non* Riemann-integrabile su $[0, 1]$: in ogni sottointervallo $(x_(i-1), x_i)$ cadono sia razionali che irrazionali, quindi ogni maggiorante soddisfa $h >= 1$ e ogni minorante $g <= 0$, da cui $intinf_([0, 1]) f = 0 != 1 = intsup_([0, 1]) f$.
]

*Perché la costruzione di Riemann fallisce sulla funzione di Dirichlet ma riesce per funzioni continue o monotone:*
- nella funzione di Dirichlet, per quanto sottile si scelga la partizione, la densità sia di $QQ$ sia di $RR without QQ$ mantiene l'oscillazione $s_i - i_i = 1$ su *ogni* rettangolo, quindi lo scarto tra area superiore e inferiore resta sempre almeno $(b - a) dot 1 = 1$;
- per le *funzioni continue* su $[a, b]$, invece, la continuità sull'intervallo chiuso garantisce che su intervallini abbastanza stretti l'oscillazione $s_i - i_i$ diventa piccola ovunque;
- per le *funzioni monotone*, infine, tutti gli scarti si sommano telescopicamente in un unico salto globale finito $f(b) - f(a)$.

// ============================================================
== Classi di funzioni integrabili
// ============================================================

Fortunatamente, tutte le funzioni continue, monotone o continue a tratti incontrate nell'analisi elementare risultano sempre integrabili secondo Riemann. Il teorema seguente raccoglie le quattro classi principali:

*Teorema 6.3.1.* Sono Riemann-integrabili su $[a, b]$:
1. le funzioni continue su $[a, b]$;
2. le funzioni continue su $(a, b)$ e limitate;
3. le funzioni continue a tratti su $[a, b]$, oppure continue a tratti e limitate su $(a, b)$;
4. le funzioni monotone su $[a, b]$, oppure monotone e limitate su $(a, b)$ (o monotone a tratti limitate).

La dimostrazione nel caso di una funzione monotona su $[a, b]$ illustra con chiarezza il meccanismo del Criterio 6.2.5: dividendo $[a, b]$ in $n$ parti uguali, i termini intermedi nello scarto fra maggioranti e minoranti si elidono in una *somma telescopica*.

#dimostrazione(titolo: "Dimostrazione (caso f monotona su [a, b])", breakable: false)[
  Supponiamo $f$ crescente su $[a, b]$ (il caso decrescente segue invertendo i ruoli degli estremi in ciascun sottointervallo).

  1. *Costruzione delle funzioni a scala:* dividiamo $[a, b]$ in $n$ sottointervalli uguali tramite la partizione $a = x_0 < x_1 < dots < x_n = b$ di passo $x_i - x_(i-1) = (b - a)/n$, e poniamo su ogni aperto $(x_(i-1), x_i)$:
     $
       h(x) = f(x_i) in H_f^+, quad quad g(x) = f(x_(i-1)) in H_f^-.
     $
  2. *Calcolo telescopico e conclusione:* la differenza tra gli integrali di $h$ e $g$ vale:
     $
       integral_([a, b]) h - integral_([a, b]) g = (b - a) / n sum_(i=1)^n [f(x_i) - f(x_(i-1))] = (b - a) / n (f(b) - f(a)).
     $
     Poiché $0 <= intsup_([a, b]) f - intinf_([a, b]) f <= (b - a)/n (f(b) - f(a)) -> 0$ per $n -> +infinity$, si ottiene $intsup_([a, b]) f = intinf_([a, b]) f$.

  Dunque ogni funzione monotona su $[a, b]$ è Riemann-integrabile su $[a, b]$.
]

// ============================================================
== Proprietà dell'integrale di Riemann
// ============================================================

Siano $f, g : [a, b] -> RR$ Riemann-integrabili su $I = [a, b]$. Dalle proprietà delle funzioni a scala si ereditano le proprietà fondamentali dell'integrale definito:
1. *Linearità:* $forall alpha, beta in RR$, $alpha f + beta g$ è integrabile su $I$ e $integral_I (alpha f + beta g) = alpha integral_I f + beta integral_I g$.
2. *Modifica in un numero finito di punti:* se $h = f$ su $[a, b]$ tranne al più in un insieme finito ${x_1, dots, x_n}$, allora $h$ è integrabile e $integral_I h = integral_I f$.
3. *Positività:* se $f >= 0$ su $I$ (a meno di finiti punti), allora $integral_I f >= 0$. Se inoltre $f$ è *continua* su $[a, b]$ e $f >= 0$, allora $integral_I f = 0 <==> f equiv 0$ su $[a, b]$ (una funzione continua non negativa ma non identicamente nulla possiede almeno un intervallino su cui è strettamente positiva, dando area $> 0$).
4. *Monotonia:* se $f <= g$ su $I$ (a meno di finiti punti), allora $integral_I f <= integral_I g$.
5. *Restrizione e incollamento:* $f$ è integrabile su ogni sottointervallo $[c, d] subset.eq [a, b]$; viceversa, se per un punto $c in [a, b]$ le restrizioni $f|_([a, c])$ e $f|_([c, b])$ sono entrambe Riemann-integrabili, allora $f$ è integrabile su $[a, b]$.
6. *Additività rispetto al dominio:* per ogni $c in (a, b)$, $integral_([a, b]) f = integral_([a, c]) f + integral_([c, b]) f$.
7. *Modulo:* $|f|$ è integrabile su $I$ e vale la disuguaglianza triangolare integrale $abs(integral_I f) <= integral_I |f|$ (poiché $-|f| <= f <= |f|$).

#dimostrazione(titolo: "Dimostrazione (Monotonia dell'integrale)", breakable: false)[
  Poiché $g(x) - f(x) >= 0$ su $[a, b] without {x_1, dots, x_n}$, per la proprietà di positività segue $integral_I (g - f) >= 0$. Per linearità si ottiene quindi $integral_I g - integral_I f >= 0$, ossia $integral_I f <= integral_I g$.
]

=== Integrale orientato e simmetrie

Finora abbiamo integrato da un estremo minore $a$ verso uno maggiore $b$. Per poter scrivere espressioni come $F(x) = integral_(x_0)^x f(t) dif t$ anche quando $x < x_0$ oppure $x = x_0$, si estende il simbolo di integrale tenendo conto del verso di percorrenza dell'intervallo.

*Definizione 6.4.1 (Integrale orientato).* Per ogni $a, b in RR$ con $f$ integrabile sull'intervallo di estremi $a$ e $b$, si pone:
$ integral_a^b f(x) dif x = cases(integral_([a, b]) f & "se" a < b, 0 & "se" a = b, -integral_([b, a]) f & "se" a > b). $
Invertire gli estremi cambia segno all'integrale: $integral_a^b f(x) dif x = -integral_b^a f(x) dif x$. Inoltre vale l'additività orientata per qualsiasi terne $a, b, c$ nell'intervallo:
$
  integral_a^b f(x) dif x = integral_a^c f(x) dif x + integral_c^b f(x) dif x,
$
e la stima sul valore assoluto va scritta con particolare attenzione al caso $a > b$ mediante il valore assoluto esterno:
$
  abs(integral_a^b f(x) dif x) <= abs(integral_a^b |f(x)| dif x).
$

*Proposizione 6.4.2 (Integrali su intervalli simmetrici).* Sia $f$ integrabile su $[-a, a]$ ($a > 0$):
- se $f$ è *pari*, $integral_(-a)^a f(x) dif x = 2 integral_0^a f(x) dif x$ (le due metà su $[-a, 0]$ e $[0, a]$ contribuiscono in modo uguale);
- se $f$ è *dispari*, $integral_(-a)^a f(x) dif x = 0$ (i contributi su $[-a, 0]$ e $[0, a]$ sono opposti e si annullano esattamente).

#domanda-esame(numero: 27, tag: [Esame 2018/19])[Dimostrare che per ogni funzione continua e pari $f : [-3, 3] -> RR$ si ha $integral_(-3)^3 f(x) sin x dif x = 0$. Dimostrare inoltre che se $g : [-3, 3] -> RR$ è continua, non negativa e soddisfa $g(0) > 0$, allora $integral_(-3)^3 g(x) dif x > 0$.]

#dimostrazione(titolo: [Dimostrazione (simmetria dispari e positività stretta su $[-3, 3]$)])[
  1. *Annullamento per simmetria:* poniamo $h(x) = f(x) sin x$ su $[-3, 3]$. Essendo prodotto di funzioni continue, $h$ è continua (dunque integrabile) su $[-3, 3]$; inoltre, poiché $f$ è pari e $sin$ è dispari:
     $
       h(-x) = f(-x) sin(-x) = f(x)(-sin x) = -h(x) quad forall x in [-3, 3].
     $
     Per la Proposizione 6.4.2, l'integrale di una funzione continua dispari su un intervallo simmetrico vale $integral_(-3)^3 f(x) sin x dif x = 0$.

  2. *Positività stretta dell'integrale:* poiché $g$ è continua in $0$ e $g(0) > 0$, applicando il teorema della permanenza del segno (con soglia $epsilon = g(0) / 2$) esiste $delta in (0, 3]$ tale che:
     $
       g(x) >= g(0) / 2 > 0 quad forall x in [-delta, delta].
     $
     Spezzando $[-3, 3]$ per additività e sfruttando la positività ($g >= 0$ sui tratti esterni) e la monotonia (sul tratto centrale):
     $
       integral_(-3)^3 g(x) dif x = underbrace(integral_(-3)^(-delta) g(x) dif x, >= 0) + integral_(-delta)^delta g(x) dif x + underbrace(integral_delta^3 g(x) dif x, >= 0) >= integral_(-delta)^delta g(0) / 2 dif x = delta g(0) > 0.
     $

  Entrambe le affermazioni risultano così dimostrate.
]

// ============================================================
== Teorema della Media Integrale
// ============================================================

Il concetto di media integrale estende la media aritmetica finita a una funzione continua o integrabile su $[a, b]$: rappresenta quel livello costante $m_f (a, b)$ che, mantenuto lungo tutto l'intervallo $[a, b]$, produce esattamente la stessa area totale sottesa da $f$.

#domanda-esame(numero: 28)[Dare la definizione di media integrale, enunciare e dimostrare il Teorema della media integrale e discutere cosa accade se cade l'ipotesi di continuità (es. funzione con salto).]

#block(breakable: false)[
  *Definizione 6.5.1 (Media integrale).* Sia $f : [a, b] -> RR$ ($a < b$) integrabile. Si chiama *media integrale* di $f$ su $[a, b]$ il numero:
  $ m_f (a, b) = 1 / (b - a) integral_a^b f(x) dif x. $
]

*Teorema 6.5.2 (Della media integrale).* Sia $f : [a, b] -> RR$ limitata e integrabile, con $i = inf_([a, b]) f$ e $s = sup_([a, b]) f$. Allora:
+ $i <= display(1 / (b - a) integral_a^b f(x) dif x) <= s$;
+ se inoltre #ipotesi[$f$ è continua su $[a, b]$], allora esiste almeno un punto $c in [a, b]$ tale che la funzione assume esattamente la propria media:
  $ f(c) = 1 / (b - a) integral_a^b f(x) dif x. $

#dimostrazione(titolo: "Dimostrazione (Teorema 6.5.2)", breakable: false)[
  1. *Stima generale fra $i$ e $s$:* poiché $i <= f(x) <= s$ per ogni $x in [a, b]$, integrando su $[a, b]$ e usando la monotonia si ottiene $(b - a) i <= integral_a^b f(x) dif x <= (b - a) s$; dividendo per $b - a > 0$ segue:
     $
       i <= 1 / (b - a) integral_a^b f(x) dif x <= s.
     $
  2. *Esistenza di $c$ nel caso continuo:* se $f$ è continua su $[a, b]$, per il Teorema di Weierstrass esistono minimo e massimo assoluti con $i = min_([a, b]) f$ e $s = max_([a, b]) f$, e per il Teorema dei valori intermedi risulta $f([a, b]) = [i, s]$. Poiché $m_f (a, b) in [i, s]$, esiste almeno un punto $c in [a, b]$ tale che $f(c) = 1 / (b - a) integral_a^b f(x) dif x$.

  Restano così provati entrambi i punti del teorema.
]

#block(breakable: false)[
#align(center)[
  #include "figs/integrali_riemann_riassunto/integrali_riemann_riassunto-fig04.typ"
]
#dida[Interpretazione geometrica della media integrale: se $f >= 0$ è continua su $[a, b]$, esiste $c in [a, b]$ tale che il rettangolo di base $b - a$ e altezza $f(c)$ ha la stessa area sottesa da $f$: $(b - a) f(c) = integral_a^b f(x) dif x$.]
]

#nota-attenzione(titolo: "Attenzione — Media integrale in presenza di un salto", tag: [Esami 2016/17 · 2017/18 · 12/06/2026])[
  La prima disuguaglianza $i <= m_f (a, b) <= s$ vale per ogni funzione limitata e integrabile, ma l'esistenza di $c in [a, b]$ tale che $f(c) = m_f (a, b)$ *richiede la continuità*: se $f$ presenta una discontinuità a salto, la media integrale può cadere proprio nell'interruzione lasciata dal salto nell'immagine della funzione.
]

Verifichiamo esplicitamente questo fenomeno su un controesempio semplice: se $f(x) = -1$ su $[-1, 0)$ e $f(x) = 1$ su $[0, 1]$, allora $f$ è continua a tratti su $[-1, 1]$ (quindi Riemann-integrabile) e il suo integrale si calcola spezzando in $x = 0$:
$
  integral_(-1)^1 f(x) dif x = integral_(-1)^0 (-1) dif x + integral_0^1 1 dif x = -1 + 1 = 0 ==> m_f (-1, 1) = 1/2 dot 0 = 0.
$
Eppure $f$ assume esclusivamente i valori $-1$ e $1$: l'immagine $f([-1, 1]) = {-1, 1}$ salta il valore $0$, dunque nessun $c in [-1, 1]$ verifica $f(c) = 0$.

Geometricamente, se $f >= 0$ descrive il profilo di un liquido contenuto su $[a, b]$, $m_f (a, b)$ è il livello orizzontale costante che il liquido raggiunge spianandosi sull'intera base $b - a$; quando $f$ è continua la curva deve attraversare questo livello d'equilibrio almeno in un punto $c in [a, b]$, mentre una discontinuità a salto permette di scavalcarlo senza mai intersecarlo.

#domanda-esame(numero: 29, tag: [Esame 12/06/2026])[Sia $h : RR -> RR$ strettamente decrescente tale che $integral_(-2)^5 h(t) dif t = 14$. Determinare quante soluzioni ha l'equazione $3 h(x) - 6 = 0$ nell'intervallo $[-2, 5]$ se $h$ è continua; costruire poi un controesempio che mostri cosa può accadere se $h$ ha una discontinuità a salto.]

Risolviamo i due casi separatamente, notando che l'equazione equivale a $h(x) = 2$ e che su $[-2, 5]$ (ampiezza $5 - (-2) = 7$) la media integrale di $h$ vale:
$
  m_h (-2, 5) = 1 / 7 integral_(-2)^5 h(t) dif t = 14 / 7 = 2.
$
1. *Caso in cui $h$ è continua su $[-2, 5]$:* per il Teorema della Media Integrale (Teorema 6.5.2), esiste almeno un punto $c in [-2, 5]$ tale che $h(c) = m_h (-2, 5) = 2$. Inoltre, poiché $h$ è *strettamente decrescente* su $RR$, è iniettiva: pertanto la soluzione è *unica*. L'equazione $3 h(x) - 6 = 0$ ammette esattamente *una* soluzione in $[-2, 5]$.
2. *Controesempio con una discontinuità a salto:* definiamo su $RR$ la funzione:
   $
     h(t) = cases(
       6 - t / 2 & "se " t < 0,
       1 / 2 - 3 / 25 t & "se " t >= 0.
     )
   $
   Verifichiamo tutte le ipotesi e la conclusione:
   - *Stretta decrescenza:* su $(-infinity, 0)$ e su $[0, +infinity)$ la pendenza è negativa ($-1/2 < 0$ e $-3/25 < 0$), e nel punto di salto $t = 0$ si ha $lim_(t -> 0^-) h(t) = 6 > 1/2 = h(0)$, dunque $h$ è strettamente decrescente su tutto $RR$.
   - *Valore dell'integrale:* essendo continua a tratti su $[-2, 5]$, $h$ è integrabile e per additività si ha:
     $
       integral_(-2)^5 h(t) dif t &= integral_(-2)^0 (6 - t / 2) dif t + integral_0^5 (1 / 2 - (3 t) / 25) dif t \
       &= [6 t - t^2 / 4]_(-2)^0 + [t / 2 - (3 t^2) / 50]_0^5 = 13 + 1 = 14.
     $
   - *Numero di soluzioni:* per ogni $x < 0$ risulta $h(x) > 6 > 2$, mentre per ogni $x >= 0$ risulta $h(x) <= 1/2 < 2$; il livello $2$ cade interamente nel salto in $0$, quindi $3 h(x) - 6 = 0$ non ammette *nessuna* soluzione.

// ============================================================
== Funzioni integrali e Teorema Fondamentale
// ============================================================

Fin qui abbiamo integrato su un intervallo fisso $[a, b]$. Se lasciamo fisso l'estremo iniziale $x_0$ e facciamo variare l'estremo superiore $x$, l'area accumulata diventa una vera *funzione integrale* $F(x)$. I risultati di questa sezione dimostrano che l'integrazione migliora la regolarità (una funzione integrabile produce sempre una funzione integrale continua; una funzione continua produce una funzione integrale derivabile) e sanciscono il legame definitivo tra area definita e primitiva indefinita.

*Definizione 6.6.1 (Funzione localmente integrabile).* Una funzione $f : I -> RR$ su un intervallo $I$ si dice *localmente integrabile* su $I$ se per ogni sottointervallo chiuso e limitato $[a, b] subset.eq I$, $f$ è Riemann-integrabile su $[a, b]$.

#block(breakable: false)[
  Fissato $x_0 in I$, per ogni $x in I$ è quindi ben definita la *funzione integrale*:
  $
    F(x) = integral_(x_0)^x f(t) dif t.
  $
]

*Proposizione 6.6.2.*
+ Se $f : I -> RR$ è localmente integrabile su $I$, allora $F(x) = integral_(x_0)^x f(t) dif t$ è sempre *continua* su $I$ (anche se $f$ presenta salti o discontinuità).
+ Se inoltre $f(x) >= 0$ su $I$, allora $F$ è *crescente* su $I$, con $F(x) >= 0$ per $x >= x_0$ e $F(x) <= 0$ per $x <= x_0$ (attenzione al segno opposto quando l'integrale orientato procede all'indietro verso $x < x_0$).

#domanda-esame(numero: 30)[Enunciare e dimostrare il Teorema Fondamentale del Calcolo Integrale, dedurre il Teorema di Torricelli-Barrow e spiegare come si studia una funzione integrale.]

*Teorema 6.6.3 (Fondamentale del calcolo integrale).* Sia $f : I -> RR$ #ipotesi[continua su un intervallo aperto $I$] e sia $x_0 in I$. Allora la funzione integrale
$ F(x) = integral_(x_0)^x f(t) dif t $
è derivabile su $I$ e la sua derivata coincide esattamente con la funzione integranda:
$ F'(x) = f(x) quad forall x in I. $

#dimostrazione(titolo: "Dimostrazione (Teorema 6.6.3)")[
  Fissato $x in I$, scegliamo un incremento $h != 0$ abbastanza piccolo affinché $x + h in I$.

  1. *Rapporto incrementale per additività:* la variazione $F(x + h) - F(x)$ si riduce all'integrale orientato tra $x$ e $x + h$:
     $
       (F(x + h) - F(x)) / h = 1 / h [integral_(x_0)^(x + h) f(t) dif t - integral_(x_0)^x f(t) dif t] = 1 / h integral_x^(x + h) f(t) dif t.
     $

  2. *Applicazione del Teorema della Media Integrale:* poiché $f$ è continua sull'intervallo chiuso $I_h$ di estremi $x$ e $x + h$, per il Teorema 6.5.2 esiste almeno un punto $c_h$ compreso tra $x$ e $x + h$ tale che:
     $
       1 / h integral_x^(x + h) f(t) dif t = f(c_h)
     $
     _(anche per $h < 0$, l'inversione degli estremi $integral_x^(x+h) = -integral_(x+h)^x$ e la divisione per $h = -|h|$ elidono i due segni meno)_.

  3. *Passaggio al limite per $h -> 0$:* sia per $h > 0$ sia per $h < 0$, il punto $c_h$ resta compreso fra $x$ e $x + h$, dunque per il teorema dei due carabinieri vale $c_h -> x$. Per la continuità di $f$ in $x$ si conclude:
     $
       lim_(h -> 0) (F(x + h) - F(x)) / h = lim_(h -> 0) f(c_h) = f(x).
     $

  Resta così provata la derivabilità di $F$ su $I$ con $F'(x) = f(x)$.
]

Da questo teorema discendono cinque corollari fondamentali, che unificano l'integrale indefinito del Cap. 5 con l'integrale definito di Riemann:
- *Corollario 1:* Se $f$ è continua su $I$, $F(x) = integral_(x_0)^x f(t) dif t$ è una *primitiva* di $f$ su $I$ (in particolare è quella determinata dalla condizione iniziale $F(x_0) = 0$).
- *Corollario 2:* Ogni funzione continua su un intervallo $I$ ammette sempre primitive su $I$.
- *Corollario 3:* Se $f$ è continua su $I$ e $G$ è una qualsiasi primitiva di $f$ su $I$, allora $F(x) = G(x) - G(x_0)$.
- #block(breakable: false)[*Corollario 4 (Teorema di Torricelli-Barrow):* Sia #ipotesi[$f : [a, b] -> RR$ continua] e sia $G$ una sua qualunque primitiva su $[a, b]$. Allora:
  $ integral_a^b f(x) dif x = G(b) - G(a) = [G(x)]_a^b. $]
- *Corollario 5 (formula fondamentale integrale):* Se $f in C^1 (I)$, allora per ogni $x_0, x in I$ vale $f(x) = f(x_0) + integral_(x_0)^x f'(s) dif s$.

#dimostrazione(titolo: "Dimostrazione (Corollari 3 e 4 / Torricelli-Barrow)", tag: [Esami 2015/16 · 2017/18 · 2021/22 · 13/06/2025 · 06/02/2026])[
  1. *Corollario 3:* per il Teorema 6.6.3, $F$ è una primitiva di $f$ su $I$; poiché anche $G$ lo è sullo stesso intervallo $I$, per il Teorema 5.1.1 esiste $k in RR$ tale che $F(x) = G(x) + k$. Valutando in $x = x_0$:
     $
       0 = F(x_0) = G(x_0) + k ==> k = -G(x_0) ==> F(x) = G(x) - G(x_0).
     $
  2. *Corollario 4 (Torricelli-Barrow):* prolungando continuamente $f$ fuori da $[a, b]$ con i valori costanti $f(a)$ per $x < a$ e $f(b)$ per $x > b$ su un intervallo aperto $I supset.eq [a, b]$ (e raccordando in modo derivabile una primitiva di $f$ su tutto $I$), si applica il Corollario 3 con $x_0 = a$ e $x = b$:
     $
       integral_a^b f(t) dif t = F(b) = G(b) - G(a).
     $

  Resta così dimostrata la formula di calcolo di Torricelli-Barrow.
]

È essenziale cogliere il triangolo concettuale costruito dal Teorema 6.6.3 e dai suoi corollari, perché mette in relazione tre oggetti spesso confusi tra loro:
1. l'*integrale definito* $integral_a^b f(x) dif x$ è un *numero reale* che misura l'area con segno tra $a$ e $b$ (non dipende dal nome della variabile muta $x$);
2. la *funzione integrale* $F(x) = integral_(x_0)^x f(t) dif t$ è una *funzione* della variabile $x$ (l'estremo superiore mobile): essa è continua non appena $f$ è localmente integrabile, e laddove $f$ è continua risulta derivabile con $F'(x) = f(x)$, cioè l'integrazione *incrementa di un ordine la regolarità* della funzione integranda (da integrabile a continua, da continua a $C^1$);
3. l'*integrale indefinito* $G(x) + k$ è l'*intera famiglia* delle primitive di $f$: il TFC garantisce che ogni funzione continua ne ammetta una ($F(x)$ è proprio l'unica primitiva con $F(x_0) = 0$), mentre Torricelli-Barrow mostra che qualunque costante additiva $k$ si scelga in $G(x) + k$ scompare nella differenza $(G(b) + k) - (G(a) + k) = G(b) - G(a)$.

// ============================================================
== Calcolo di integrali definiti e applicazioni
// ============================================================

#esempio(titolo: "Esempio — Torricelli-Barrow su [0, 2]")[
  #figrid(
    [
      Calcoliamo l'area sottesa da $f(t) = t^2$ sull'intervallo $[0, 2]$:
      $ integral_0^2 t^2 dif t = [t^3 / 3]_0^2 = 8 / 3. $
      Per funzioni continue a tratti (es. con salto in $x = 1$), si spezza l'integrale nei tratti regolari e si sommano i contributi:
      $ integral_0^3 f(t) dif t = integral_0^1 f(t) dif t + integral_1^3 f(t) dif t. $
    ],
    include "figs/integrali_riemann_riassunto/integrali_riemann_riassunto-fig05.typ",
    columns: (0.95fr, 1.05fr),
  )
]

=== Regole di calcolo: parti e sostituzione
Diciamo che $f in C^1 ([a, b])$ se ammette un prolungamento $tilde(f) in C^1 (I)$ su un intervallo aperto $I supset.eq [a, b]$.

- *Integrazione per parti definita:* se $f, g in C^1 ([a, b])$, allora:
  $
    integral_a^b f(x) g'(x) dif x = [f(x) g(x)]_a^b - integral_a^b f'(x) g(x) dif x.
  $
- *Integrazione per sostituzione definita:* sia $phi.alt : [alpha, beta] -> [a, b]$ di classe $C^1$ e $f : [a, b] -> RR$ continua. Allora:
  $
    integral_alpha^beta f(phi.alt(x)) phi.alt'(x) dif x = integral_(phi.alt(alpha))^(phi.alt(beta)) f(y) dif y.
  $
  Se invece $phi.alt$ è biettiva, vale $display(integral_a^b f(y) dif y = integral_(phi.alt^(-1)(a))^(phi.alt^(-1)(b)) f(phi.alt(x)) phi.alt'(x) dif x)$. _(Il vantaggio pratico negli integrali definiti è che, trasformando subito anche gli estremi da $x$ a $y = phi.alt(x)$, non occorre più tornare indietro alla variabile iniziale.)_

#esempio(titolo: "Esempio — Sostituzione definita")[
  Calcoliamo $display(integral_0^2 x / sqrt(2 + x) dif x)$. Ponendo $t = sqrt(2 + x)$, da cui $x = t^2 - 2$ e $dif x = 2t dif t$, per $x = 0$ si ha $t = sqrt(2)$ e per $x = 2$ si ha $t = 2$:
  $
    integral_0^2 x / sqrt(2 + x) dif x &= integral_sqrt(2)^2 (t^2 - 2) / t dot 2t dif t = 2 [t^3 / 3 - 2t]_sqrt(2)^2 \
    &= 2 [(8 / 3 - 4) - ((2 sqrt(2)) / 3 - 2 sqrt(2))] = 2 (-4 / 3 + (4 sqrt(2)) / 3) = (8 (sqrt(2) - 1)) / 3.
  $
]

Si apprezza subito il vantaggio operativo della sostituzione negli integrali definiti: aggiornando immediatamente gli estremi di integrazione ($alpha |-> phi.alt(alpha)$ e $beta |-> phi.alt(beta)$), si può calcolare la primitiva direttamente nella nuova variabile senza mai doverla riconvertire nella variabile iniziale. Inoltre, nella formula $integral_alpha^beta f(phi.alt(x)) phi.alt'(x) dif x = integral_(phi.alt(alpha))^(phi.alt(beta)) f(y) dif y$ *non* è necessario richiedere l'invertibilità di $phi.alt$: anche se la sostituzione non è monotona sull'intero intervallo, il Teorema Fondamentale e la regola della catena garantiscono $G(phi.alt(beta)) - G(phi.alt(alpha)) = [G(phi.alt(x))]_alpha^beta$.

=== Applicazioni: limiti, derivate composte, aree e Taylor
1. *Calcolo di limiti (con de l'Hôpital):* se $f$ è continua intorno a $x_0$, $g$ è continua in $B(x_0)$, derivabile in $B(x_0) without {x_0}$ e $g(x) -> 0$ per $x -> x_0$ (forma $0/0$):
   $ lim_(x -> x_0) (integral_(x_0)^x f(t) dif t) / g(x) attach(=, t: "DH") lim_(x -> x_0) f(x) / (g'(x)). $
   _Esempio:_
   $
     lim_(x -> 0) (integral_0^x (e^(-t^2) - 1) dif t) / x^3 attach(=, t: "DH") lim_(x -> 0) (e^(-x^2) - 1) / (3 x^2) = -1 / 3.
   $
2. *Derivata di funzione integrale composta:* se $H(x) = integral_a^(g(x)) f(t) dif t = (F compose g)(x)$ (dove $F(u) = integral_a^u f(t) dif t$ con $F'(u) = f(u)$), per la regola della catena si ha:
   $
     H'(x) = f(g(x)) dot g'(x),
   $
   e più in generale, quando variano entrambi gli estremi tramite funzioni derivabili $a(x), b(x)$, spezzando l'integrale in un punto fisso $c$ mediante $H(x) = F(b(x)) - F(a(x))$ si ottiene la regola di derivazione generale:
   $
     dif / (dif x) integral_(a(x))^(b(x)) f(t) dif t = f(b(x)) b'(x) - f(a(x)) a'(x).
   $
   _Esempio:_ per $H(x) = integral_x^(x^2) e^(-t^2) dif t$, pur non esistendo una primitiva elementare di $e^(-t^2)$, possiamo derivare immediatamente $H$ per $x in RR$ ottenendo:
   $
     H'(x) = e^(-(x^2)^2) dot (2x) - e^(-x^2) dot 1 = 2 x e^(-x^4) - e^(-x^2),
   $
   da cui studiare facilmente monotonia e punti critici di $H$ (il che mostra ancora una volta la forza concettuale del TFC anche in assenza di primitive esplicite).
3. *Calcolo di aree (Principio di Cavalieri):* mentre l'integrale $integral_a^b f(x) dif x$ misura l'*area algebrica con segno* (le porzioni sotto l'asse $x$ contribuiscono con segno negativo), l'*area geometrica totale* compresa tra il grafico di $f$ e l'asse $x$ su $[a, b]$ è data da $"Area" = integral_a^b |f(x)| dif x$. Più in generale, per il *Principio di Cavalieri*, l'area geometrica compresa tra due curve continue $f, g : [a, b] -> RR$ si ottiene integrando l'altezza delle sezioni verticali: $"Area" = integral_a^b |f(x) - g(x)| dif x$, che si riduce a $integral_a^b (f(x) - g(x)) dif x$ quando $g(x) <= f(x)$ su tutto $[a, b]$.

#figrid(
  [
    _Esempio:_ calcoliamo l'area della regione $A = {(x, y) : 0 <= x <= 1, space x^2 <= y <= sqrt(x)}$:
    $
      "Area"(A) &= integral_0^1 (sqrt(x) - x^2) dif x \
      &= [2 / 3 x^(3/2) - x^3 / 3]_0^1 = 1 / 3.
    $
  ],
  include "figs/integrali_riemann_riassunto/integrali_riemann_riassunto-fig06.typ",
  columns: (0.95fr, 1.05fr),
)

4. *Sviluppi di Taylor tramite integrali:* se $phi.alt$ è continua in un intorno di $0$ e $phi.alt(x) = o(x^alpha)$ per $x -> 0$, allora $integral_0^x phi.alt(t) dif t = o(x^(alpha + 1))$ per $x -> 0$. Ad esempio, integrando termine a termine lo sviluppo geometrico $1 / (1 + t^2) = 1 - t^2 + t^4 - dots + (-1)^k t^(2k) + o(t^(2k + 1))$ tra $0$ e $x$ si ricava direttamente lo sviluppo di Maclaurin di $arctan x$.

=== Sintesi operativa: moduli, simmetrie ed estremi variabili

Negli esercizi di calcolo sugli integrali definiti si presentano con particolare frequenza tre situazioni in cui una piccola osservazione preliminare evita conti lunghi o errori di segno:

1. *Integrali con valore assoluto:* prima di cercare una primitiva occorre sempre sciogliere il modulo studiando il segno dell'argomento sull'intervallo di integrazione e spezzando l'integrale nei tratti in cui il segno è costante. Ad esempio, per calcolare $integral_(-1)^2 |x^2 - x| dif x$, osserviamo che $x^2 - x = x(x - 1)$ è positivo su $[-1, 0]$ e $[1, 2]$, mentre è negativo su $[0, 1]$ (dove quindi $|x^2 - x| = x - x^2$):
   $
     integral_(-1)^2 |x^2 - x| dif x &= integral_(-1)^0 (x^2 - x) dif x + integral_0^1 (x - x^2) dif x + integral_1^2 (x^2 - x) dif x \
     &= [x^3 / 3 - x^2 / 2]_(-1)^0 + [x^2 / 2 - x^3 / 3]_0^1 + [x^3 / 3 - x^2 / 2]_1^2 \
     &= (0 - (-1/3 - 1/2)) + (1/2 - 1/3) + ((8/3 - 2) - (1/3 - 1/2)) = 5/6 + 1/6 + 5/6 = 11/6.
   $
2. *Riduzione tramite simmetrie su intervalli $[-a, a]$:* davanti a un'integranda apparentemente complicata su un intervallo simmetrico rispetto all'origine, conviene sempre scomporre il numeratore nella parte pari e nella parte dispari. Ad esempio:
   $
     integral_(-pi/2)^(pi/2) frac(x^3 cos x + sin x, 1 + x^4) dif x = 0,
   $
   senza calcolare alcuna primitiva. Infatti il denominatore $1 + x^4$ è strettamente positivo e *pari*, mentre entrambi gli addendi a numeratore ($x^3 cos x$ prodotto di dispari per pari, e $sin x$) sono *dispari*; dunque l'intera frazione è continua e dispari su $[-pi/2, pi/2]$ e i contributi su $[-pi/2, 0]$ e $[0, pi/2]$ si elidono esattamente.
3. *Studio dei punti critici di una funzione integrale composta:* consideriamo $H(x) = integral_0^(x^2 - 2x) e^(-t^2) dif t$ su $RR$. Anche se non conosciamo una primitiva elementare di $f(t) = e^(-t^2)$, ponendo $F(u) = integral_0^u e^(-t^2) dif t$ ($F'(u) = e^(-u^2) > 0$) e $g(x) = x^2 - 2x$, abbiamo $H(x) = F(g(x))$. Per la regola di derivazione composta:
   $
     H'(x) = e^(-(x^2 - 2x)^2) dot (2x - 2).
   $
   Poiché l'esponenziale è sempre strettamente positivo, $H'(x)$ ha lo stesso segno di $2(x - 1)$: $H$ è strettamente decrescente su $(-infinity, 1)$ e strettamente crescente su $(1, +infinity)$, con minimo assoluto in $x = 1$ (dove $H(1) = integral_0^(-1) e^(-t^2) dif t = -integral_(-1)^0 e^(-t^2) dif t < 0$) e due zeri evidenti in $x = 0$ e $x = 2$, dove l'estremo superiore $x^2 - 2x$ si annulla.

#nota-esame(titolo: [Nota d’esame — Studio della funzione integrale $G(x)$])[
  Nelle prove scritte (`13/06/2025`, `06/02/2026`), lo studio di $G(x) = integral_(x_0)^x g(t) dif t$ (spesso costruita a partire dal prolungamento continuo $g$ di una funzione $f$ studiata in precedenza) segue quattro passi essenziali:
  1. *Dominio e continuità:* $G$ è definita (e continua) sul più ampio intervallo contenente $x_0$ in cui $g$ è localmente integrabile (eventualmente esteso tramite integrabilità impropria agli estremi);
  2. *Zeri e segno:* $G(x_0) = 0$; confrontare il segno di $g(t)$ su $(x_0, x)$ e $(x, x_0)$ tenendo conto dell'orientamento dell'integrale;
  3. *Derivata, punti critici ed estremi:* dove $g$ è continua, per il TFC $G'(x) = g(x)$ (se $g$ è un prolungamento continuo su tutto $RR$, $G'(x) = g(x)$ su tutto $RR$); studiando il segno di $g$ dal grafico già tracciato di $f$ si determinano subito punti critici, monotonia ed estremi di $G$;
  4. *Convessità e limiti agli estremi:* dove $g$ è derivabile, si ha immediatamente $G''(x) = g'(x)$ per studiare concavità e flessi di $G$; eventuali asintoti o limiti di $G(x)$ verso i bordi aperti o all'infinito si analizzano infine come integrali impropri (Cap. 7).
]

#esempio(titolo: "Esempio svolto: studio completo di una funzione integrale")[
  Studiamo la funzione integrale $G(x) = integral_0^x e^(-t^2)(t^2 - 1) dif t$ per $x in RR$.
  - *Dominio e regolarità:* l'integranda $g(t) = e^(-t^2)(t^2 - 1)$ è continua su tutto $RR$, dunque $G$ è definita, continua e derivabile su $RR$ con $G'(x) = g(x) = e^(-x^2)(x^2 - 1)$.
  - *Zeri, segno e simmetrie:* $G(0) = 0$. Poiché $g$ è *pari*, la sua primitiva nulla in $0$ è *dispari* ($G(-x) = -G(x)$). Su $(-1, 1)$ vale $g(t) < 0$: pertanto per $x in (0, 1]$ risulta $G(x) < 0$, mentre per $x in [-1, 0)$ l'orientamento inverso dà $G(x) = -integral_x^0 g(t) dif t > 0$.
  - *Monotonia ed estremi:* studiando $G'(x) >= 0 <==> x^2 - 1 >= 0$, $G$ è crescente su $(-infinity, -1)$, decrescente su $(-1, 1)$ e crescente su $(1, +infinity)$. Quindi $x = -1$ è punto di *massimo locale* ($G(-1) > 0$) e $x = 1$ è punto di *minimo locale* ($G(1) < 0$).
  - *Convessità e flessi:* derivando $G'(x) = e^(-x^2)(x^2 - 1)$ otteniamo:
    $
      G''(x) = -2 x e^(-x^2)(x^2 - 1) + 2 x e^(-x^2) = 2 x e^(-x^2)(2 - x^2).
    $
    Studiando il segno di $x(2 - x^2)$, $G$ è *strettamente convessa* su $(-infinity, -sqrt(2))$, $(0, sqrt(2))$ e *strettamente concava* su $(-sqrt(2), 0)$, $(sqrt(2), +infinity)$, con tre punti di flesso alle ascisse $x = -sqrt(2), 0, sqrt(2)$.
  - *Comportamento all'infinito:* poiché $e^(-t^2)(t^2 - 1) in o(1/t^2)$ per $t -> plus.minus infinity$, entrambi i limiti $ell_(plus.minus) = lim_(x -> plus.minus infinity) G(x)$ esistono finiti (integrali impropri convergenti, Cap. 7), con $ell_- = +ell > 0$ (per $x -> -infinity$) ed $ell_+ = -ell < 0$ (per $x -> +infinity$, ove $ell = sqrt(pi)/4$), dotando $G$ di due asintoti orizzontali simmetrici $y = ell$ (a sinistra) e $y = -ell$ (a destra).
]

#block(breakable: false)[
  #align(center)[
    #cetz.canvas(length: 1.15cm, {
      import cetz.draw: *
      let r2 = calc.sqrt(2)
      let y-top = 1.65
      let y-bot = -1.35

      let g(t) = calc.exp(-t * t) * (t * t - 1)

      let N = 160
      let xmax = 3.2
      let dx = xmax / N
      let G-pos = (0.0,)
      let acc = 0.0
      for i in range(1, N + 1) {
        let t0 = (i - 1) * dx
        let t1 = i * dx
        acc = acc + 0.5 * (g(t0) + g(t1)) * dx
        G-pos.push(acc)
      }

      for xv in (-r2, -1, 1, r2) {
        line((xv, y-bot - 0.95), (xv, y-top + 0.65), stroke: (paint: c-aux, dash: "dotted", thickness: 0.65pt))
      }

      let sy1 = 0.95
      line((-3.4, y-top), (3.55, y-top), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
      line((0, y-top - 1.15), (0, y-top + 0.75), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
      content((3.7, y-top - 0.1), text(size: 8pt)[$t$])
      content((0.96, y-top + 0.74), text(size: 8pt, weight: "bold", fill: c-norm)[$g(t) = G'(t)$])

      let pts-g = range(-N, N + 1).map(i => { let t = i * dx; (t, y-top + sy1 * g(t)) })
      line(..pts-g, stroke: 1.4pt + c-norm)

      for xv in (-1, 1) {
        circle((xv, y-top), radius: 0.06, fill: c-vel, stroke: none)
      }
      for (xv, yv) in ((-r2, g(-r2)), (0, -1), (r2, g(r2))) {
        circle((xv, y-top + sy1 * yv), radius: 0.055, fill: c-forza, stroke: none)
      }
      content((-1.08, y-top - 0.24), text(size: 7.2pt, fill: c-vel)[$-1$])
      content((1.21, y-top - 0.22), text(size: 7.2pt, fill: c-vel)[$1$])
      content((r2 + 0.34, y-top + sy1 * g(r2) + 0.2), text(size: 7pt, fill: c-forza)[$sqrt(2)$])
      content((-r2 - 0.42, y-top + sy1 * g(-r2) + 0.2), text(size: 7pt, fill: c-forza)[$-sqrt(2)$])

      let sy2 = 1.45
      let ell-val = calc.sqrt(calc.pi) / 4
      line((-3.4, y-bot), (3.55, y-bot), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
      line((0, y-bot - 1.05), (0, y-bot + 1.05), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
      content((3.7, y-bot - 0.1), text(size: 8pt)[$x$])
      content((0.55, y-bot + 1.02), text(size: 8pt, weight: "bold", fill: c-vel)[$G(x)$])

      line((-3.3, y-bot + sy2 * ell-val), (3.4, y-bot + sy2 * ell-val), stroke: (paint: c-vel, dash: "dashed", thickness: 0.65pt))
      line((-3.3, y-bot - sy2 * ell-val), (3.4, y-bot - sy2 * ell-val), stroke: (paint: c-vel, dash: "dashed", thickness: 0.65pt))
      content((3.1, y-bot - sy2 * ell-val - 0.2), text(size: 7.5pt, fill: c-vel)[$-ell$])
      content((-3.1, y-bot + sy2 * ell-val + 0.2), text(size: 7.5pt, fill: c-vel)[$+ell$])

      let pts-G = range(-N, N + 1).map(i => {
        let x = i * dx
        let val = if i >= 0 { G-pos.at(i) } else { -G-pos.at(-i) }
        (x, y-bot + sy2 * val)
      })
      line(..pts-G, stroke: 1.45pt + c-vel)

      let i1 = int(calc.round(1.0 / dx))
      let ir2 = int(calc.round(r2 / dx))
      let G1 = G-pos.at(i1)
      let Gr2 = G-pos.at(ir2)

      circle((-1, y-bot - sy2 * G1), radius: 0.06, fill: c-vel, stroke: none)
      circle((1, y-bot + sy2 * G1), radius: 0.06, fill: c-vel, stroke: none)
      circle((0, y-bot), radius: 0.055, fill: c-forza, stroke: none)
      circle((-r2, y-bot - sy2 * Gr2), radius: 0.055, fill: c-forza, stroke: none)
      circle((r2, y-bot + sy2 * Gr2), radius: 0.055, fill: c-forza, stroke: none)

      content((-1, y-bot - sy2 * G1 + 0.24), text(size: 7pt, fill: c-vel)[Max])
      content((1, y-bot + sy2 * G1 - 0.24), text(size: 7pt, fill: c-vel)[Min])
    })
  ]
  #dida[Corrispondenza grafica tra l'integranda $g(t) = e^(-t^2)(t^2 - 1)$ e la funzione integrale $G(x) = integral_0^x g(t) dif t$: gli zeri $plus.minus 1$ di $g$ danno gli estremi di $G$, mentre gli estremi $0, plus.minus sqrt(2)$ di $g$ danno i flessi di $G$.]
]

#domanda-esame(numero: 31, tag: [Esami 2017/18 · 2021/22])[Dimostrare che se $g : RR -> RR$ è continua e positiva, allora la funzione $G(x) = integral_2^x g(t) dif t$ ammette limite per $x -> +infinity$.]

#dimostrazione(titolo: [Dimostrazione (esistenza del limite di $G(x)$ per $x -> +infinity$)])[
  1. *Derivabilità tramite il Teorema Fondamentale del Calcolo Integrale:* poiché $g$ è continua su tutto l'intervallo aperto $RR$ e $x_0 = 2 in RR$, per il Teorema 6.6.3 la funzione integrale $G$ è derivabile su tutto $RR$ e soddisfa:
     $
       G'(x) = g(x) quad forall x in RR.
     $

  2. *Monotonia di $G$:* poiché per ipotesi $g(x) > 0$ per ogni $x in RR$, risulta $G'(x) > 0$ ovunque su $RR$; pertanto $G$ è *strettamente crescente* su tutto $RR$. (In alternativa, senza neppure usare le derivate: presi $x_1 < x_2$, per additività $G(x_2) - G(x_1) = integral_(x_1)^(x_2) g(t) dif t > 0$. La conclusione vale invariata anche qualora si intenda "positiva" in senso debole $g >= 0$, nel qual caso $G$ è comunque crescente in senso lato.)

  3. *Esistenza del limite:* applicando il teorema sul limite delle funzioni monotone (Cap. 1) a una funzione crescente definita su $[2, +infinity)$, segue che $G$ ammette necessariamente limite per $x -> +infinity$ in $Rbar$:
     $
       lim_(x -> +infinity) G(x) = sup_(x in RR) G(x) in Rbar.
     $

  In particolare tale limite è un numero reale finito se $G$ è superiormente limitata, oppure $+infinity$ se $G$ è illimitata superiormente.
]

Con il teorema del limite delle funzioni monotone si dimostra quindi l'*esistenza* del limite senza conoscere una primitiva di $g$; per decidere *quale* dei due esiti si verifichi servono invece i criteri sugli integrali impropri (Cap. 7): ad esempio $g(t) = e^(-t^2)$ produce un limite finito $ell in RR$ (asintoto orizzontale), mentre $g(t) = 1$ oppure $g(t) = e^(t^2)$ fa divergere $G(x)$ a $+infinity$.

=== Stime per monotonia e sviluppi locali di funzioni integrali

Anche quando un integrale definito non possiede una primitiva elementare, le proprietà di monotonia e il Teorema Fondamentale consentono sia di stimarne il valore numerico sia di calcolarne lo sviluppo di Taylor attorno a $x = 0$:
- *Disuguaglianze integrali:* sull'intervallo $[0, 1]$ vale $0 <= t^2 <= 1$, dunque $e^(-1) <= e^(-t^2) <= 1$ per ogni $t in [0, 1]$. Integrando tra $0$ e $1$ (per monotonia dell'integrale definito) si deduce immediatamente:
  $
    1 / e <= integral_0^1 e^(-t^2) dif t <= 1.
  $
  In modo analogo, sfruttando $1 - t^2 <= e^(-t^2) <= 1 - t^2 + t^4/2$ su $[0, 1]$, si raffina la stima ottenendo $2/3 <= integral_0^1 e^(-t^2) dif t <= 23/30$ senza aver mai cercato una primitiva di $e^(-t^2)$.
- *Sviluppo locale mediante integrazione termine a termine:* per ottenere lo sviluppo di Maclaurin fino all'ordine $5$ di $K(x) = integral_0^x (e^(-t^2) - 1) dif t$ per $x -> 0$, espandiamo l'integranda fino all'ordine $4$ ($e^(-t^2) - 1 = -t^2 + t^4/2 + o(t^4)$) e integriamo tra $0$ e $x$:
  $
    K(x) = integral_0^x (-t^2 + t^4 / 2 + o(t^4)) dif t = - x^3 / 3 + x^5 / 10 + o(x^5) quad (x -> 0).
  $
  Questo risultato coincide con il polinomio di Taylor calcolato dalle derivate successive di $K'(x) = e^(-x^2) - 1$, ma con una frazione del carico algebrico.
