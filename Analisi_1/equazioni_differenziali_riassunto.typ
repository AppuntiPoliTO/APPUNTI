#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Equazioni Differenziali

#nota[
  *Notazione del capitolo.* $t in I$ indica la variabile indipendente su un intervallo $I subset.eq RR$, $y(t)$ la funzione incognita e $phi.alt(t)$ o $psi(t)$ una soluzione specifica. $(P.C.)$ indica un Problema di Cauchy con dati iniziali in $t_0 in I$. Per le equazioni lineari del primo ordine adottiamo la forma normale $y' + a(t) y = b(t)$; `log` indica il logaritmo naturale.
]

Molte leggi della fisica, della chimica e della biologia non esprimono direttamente una grandezza $y(t)$ in funzione del tempo, bensì il legame fra la grandezza stessa e la sua velocità o accelerazione di variazione ($y'(t), y''(t)$). Risolvere un'equazione differenziale significa invertire questo legame determinando l'intera famiglia delle funzioni soluzioni — e, una volta assegnate le condizioni iniziali all'istante $t_0$, isolare l'unica traiettoria compatibile con lo stato iniziale del sistema.

// ============================================================
== Equazioni differenziali: definizioni e modelli
// ============================================================

Ricordiamo che se $I subset RR$ è un intervallo e $f : I -> RR$ è continua, allora $f$ ammette primitiva su $I$. In un'*equazione differenziale ordinaria (EDO)* l'incognita è una funzione $y(t)$ derivabile $n$ volte su un intervallo $I$ e legata alle sue derivate da una relazione:
$ f(t, y, y', dots, y^((n))) = 0. $
L'*ordine* dell'equazione è il massimo ordine di derivazione di $y$ che compare ($y' = y$ è del $1 degree$ ordine, $y'' + y^3 = 0$ del $2 degree$).

=== Equazione in forma normale e soluzione

Quando è possibile isolare la derivata di ordine massimo rispetto alle derivate di ordine inferiore e alla variabile $t$, l'equazione si scrive in *forma normale*:
$ y^((n))(t) = g(t, y(t), y'(t), dots, y^((n-1))(t)). $

#block(breakable: false)[
  *Definizione 9.1.1 (Soluzione).* Una funzione $phi.alt : I -> RR$, definita su #ipotesi[un intervallo $I$] (tipicamente aperto) e ivi derivabile $n$ volte, è *soluzione* dell'equazione differenziale su $I$ se:
  $ forall t in I quad f(t, phi.alt(t), phi.alt'(t), dots, phi.alt^((n))(t)) = 0 quad ("risp." space phi.alt^((n))(t) = g(t, phi.alt(t), dots, phi.alt^((n-1))(t))). $
]
Due dettagli della definizione meritano attenzione: primo, una soluzione è sempre accompagnata dal *proprio intervallo* $I$ di definizione (che deve essere connesso); secondo, senza dati iniziali esiste in genere un'intera famiglia di soluzioni dipendente da $n$ costanti arbitrarie reali. Ad esempio, per $y'(t) = y(t)$ l'intera famiglia $phi.alt(t) = k e^t$ ($k in RR$) è soluzione su $RR$; per $y'' = -y$ ogni combinazione $phi.alt(t) = c_1 cos t + c_2 sin t$ soddisfa l'equazione su tutto $RR$.

=== Esempi dai modelli fisici e biologici

- *Caduta di un grave:* $y'' = g ==> y(t) = 1/2 g t^2 + k_1 t + k_2$; imponendo posizione iniziale $y(0) = h$ e velocità iniziale $y'(0) = v_0$ segue l'unica traiettoria $y(t) = 1/2 g t^2 + v_0 t + h$.
- *Moto armonico:* $y'' = -omega^2 y$ ha soluzione $phi.alt(t) = c_1 cos(omega t) + c_2 sin(omega t)$ di periodo $(2pi)/omega$; aggiungendo un termine di attrito viscoso proporzionale alla velocità si ottiene l'oscillatore smorzato $y'' = -omega^2 y - b y'$ ($b > 0$).
- *Modello di Malthus (1798):* in assenza di limiti di risorse, il tasso di crescita è proporzionale alla popolazione $N'(t) = epsilon.alt N(t)$ ($epsilon.alt = lambda - mu$), che con $N(t_0) = N_0$ dà la crescita esponenziale $N(t) = N_0 e^(epsilon.alt (t - t_0))$ (con tempo di raddoppio $T = (log 2)/epsilon.alt$ se $epsilon.alt > 0$).

#esempio(titolo: "Equazione logistica o di Verhulst (1837)")[
  #figrid(
    [
      Aggiungendo alla crescita malthusiana un termine competitivo ($b > 0$) si ottiene l'equazione logistica:
      $ N'(t) = epsilon.alt N(t) - b N(t)^2. $
      - $N(t) = epsilon.alt / b$ è una *soluzione costante* (capacità portante dell'ambiente);
      - le altre soluzioni tendono asintoticamente a $epsilon.alt / b$ per $t -> +infinity$ qualunque sia il dato iniziale $N_0 > 0$: crescono in modo sigmoideo se $0 < N_0 < epsilon.alt / b$, decrescono verso l'equilibrio se $N_0 > epsilon.alt / b$.
    ],
    include "figs/equazioni_differenziali_riassunto/equazioni_differenziali_riassunto-fig01.typ",
    columns: (0.9fr, 1.1fr),
  )
]

// ============================================================
== Problema di Cauchy, campo di velocità e teoremi generali
// ============================================================

Per individuare una singola soluzione tra le infinite curve integrali occorre fissare tante *condizioni iniziali* quanto è l'ordine $n$ dell'equazione: una per il primo ordine ($y(t_0) = y_0$), due per il secondo ordine ($y(t_0) = y_0$ e $y'(t_0) = y_1$).

#block(breakable: false)[
  *Definizione 9.2.1 (Problema di Cauchy).* Dato $t_0 in I$ e i valori iniziali $y_0, y_1, dots, y_(n-1)$ tali che $(t_0, y_0, dots, y_(n-1))$ appartenga al dominio di $g$, si dice *Problema di Cauchy* il sistema:
  $ (P.C.) quad cases(
    y^((n)) = g(t, y, y', dots, y^((n-1))),
    y(t_0) = y_0,
    dots.v,
    y^((n-1))(t_0) = y_(n-1).
  ) $
  Una funzione $phi.alt : I -> RR$ derivabile $n$ volte su un intervallo aperto $I$ contenente $t_0$ è *soluzione di $(P.C.)$* se soddisfa l'equazione su tutto $I$ e tutte le $n$ condizioni iniziali in $t_0$.
]

Se la soluzione di $(P.C.)$ esiste ed è unica in un intorno di $t_0$, il modello matematico si dice *deterministico*: lo stato iniziale determina univocamente l'evoluzione del sistema.

#esempio(titolo: "Esempio rapido di Problema di Cauchy")[
  Risolviamo il problema del primo ordine:
  $
    cases(
      y' = y,
      y(1) = 3.
    )
  $
  Le soluzioni generali di $y' = y$ sono $y(t) = k e^t$ ($k in RR$). Imponendo la condizione iniziale $y(1) = 3$ otteniamo $k e^1 = 3 ==> k = 3 / e$, da cui l'unica soluzione su tutto $RR$ è $y(t) = 3 e^(t-1)$.
]

=== Campo di velocità, punti di equilibrio e non unicità

Per un'equazione del $1 degree$ ordine in forma normale $y' = f(t, y)$ su $I times J subset.eq RR^2$, in ogni punto $(t, y)$ del piano è prescritta la pendenza $y'(t)$ che la retta tangente a qualsiasi curva soluzione passante per $(t, y)$ deve avere (*campo di velocità* o *campo di direzioni*). Se esiste un valore $overline(y) in J$ con $f(t, overline(y)) = 0$ per ogni $t in I$, la funzione costante $phi.alt(t) = overline(y)$ ha derivata nulla e soddisfa l'equazione su tutto $I$ (*punto di equilibrio* o *soluzione stazionaria*). \
Tuttavia, la sola continuità di $f(t, y)$ assicura l'esistenza di almeno una traiettoria ma *non* impedisce a due curve integrali distinte di toccarsi e diramarsi (*fenomeno del pennello di Peano*).

#esempio(titolo: "Controesempio di non unicità (Pennello di Peano)")[
  Consideriamo il Problema di Cauchy:
  $
    cases(
      y' = root(3, y),
      y(0) = 0.
    )
  $
  La funzione $f(t, y) = root(3, y)$ è continua su tutto $RR^2$, ma *non è lipschitziana* in $y = 0$ (la derivata $g'(y) = 1 / (3 root(3, y^2))$ tende a $+infinity$ per $y -> 0$, flesso a tangente verticale). Oltre alla soluzione costante nulla $phi.alt(t) equiv 0$, per ogni parametro $k >= 0$ anche tutte le funzioni raccordate a tratti definite da
  $
    psi_(1,2)^k (t) = cases(
      0 & "se" t <= k,
      plus.minus [(2/3)(t - k)]^(3/2) & "se" t > k
    )
  $
  restano di classe $C^1$ nel punto di raccordo $t = k >= 0$ (dove la derivata destra vale $0 = root(3, 0)$), soddisfano l'equazione ovunque e verificano la condizione iniziale $psi_(1,2)^k (0) = 0$: esistono dunque *infinite soluzioni* distinte per lo stesso dato iniziale.

  #align(center)[
    #include "figs/equazioni_differenziali_riassunto/equazioni_differenziali_riassunto-fig02.typ"
  ]
  #dida[Pennello di Peano per $y' = root(3, y)$ con $y(0) = 0$: dall'equilibrio $y equiv 0$ si staccano infinite curve soluzioni in ogni istante $t = k >= 0$.]
]

Geometricamente, questa patologia chiarisce il ruolo dell'ipotesi di lipschitzianità: in un problema ben posto come $y' = y$ oppure $y' = y(1 - y)$, le soluzioni costanti (i punti di equilibrio) fungono da *traiettorie non attraversabili* nel piano $(t, y)$: nessuna traiettoria partita con dato iniziale $y(t_0) != overline(y)$ può mai toccare o attraversare in tempo finito la retta $y = overline(y)$, altrimenti nello stesso punto passerebbero due soluzioni distinte violando l'unicità di Picard-Lindelöf. Tale vincolo di non intersezione permette di studiare qualitativamente monotonia e limitatezza delle soluzioni ancora prima di integrare l'equazione.

=== Teoremi di esistenza, unicità e intervallo massimale

I tre teoremi seguenti precisano quando un Problema di Cauchy del primo ordine è ben posto. Si noti il salto di ipotesi fra esistenza e unicità: per l'*esistenza* basta la continuità; per l'*unicità* serve che $g(y)$ cresca al più linearmente in un intorno di $y_0$ (lipschitzianità, automaticamente garantita se $g in C^1$).

#block(breakable: false)[
  *Teorema 9.2.1 (di Peano — esistenza locale).* Consideriamo il Problema di Cauchy:
  $
    cases(
      y' = f(t) g(y),
      y(t_0) = y_0.
    )
  $
  Con #ipotesi[$f$ continua in un intervallo $I in.rev t_0$ e $g$ continua in un intervallo $J in.rev y_0$], esistono un intervallo aperto $I_0 subset.eq I$ contenente $t_0$ e almeno una soluzione $phi.alt in C^1 (I_0)$.
]

#block(breakable: false)[
  *Definizione 9.2.2 (Funzione lipschitziana).* $g : J subset.eq RR -> RR$ si dice *lipschitziana* su $J$ se esiste $h > 0$ tale che $|g(y_1) - g(y_2)| <= h |y_1 - y_2|$ per ogni $y_1, y_2 in J$. _(Ogni funzione $g in C^1 (J)$ è lipschitziana su ogni intervallo chiuso contenuto in $J$, perché per Lagrange $|g'(c)| <= h$.)_
]

#block(breakable: false)[
  *Teorema 9.2.2 (di Picard-Lindelöf — esistenza e unicità locale).* Se $f$ è continua in $I_0 in.rev t_0$ e #ipotesi[$g$ è lipschitziana in $J_0 in.rev y_0$] (es. $g in C^1 (J_0)$), esiste un intervallo aperto $I_1 subset.eq I_0$ contenente $t_0$ su cui $(P.C.)$ ammette *una e una sola* soluzione $phi.alt in C^1 (I_1)$. _(Geometricamente: per un punto passa una sola traiettoria, quindi i grafici di due soluzioni distinte non possono mai intersecarsi.)_
]

#block(breakable: false)[
  *Teorema 9.2.3 (Intervallo massimale).* Sotto le ipotesi di Picard-Lindelöf su $I times J$, esiste un unico *intervallo massimale* aperto $I_m = (alpha, beta) subset.eq I$ su cui è prolungabile la soluzione $phi.alt(t)$ con $phi.alt(t_0) = y_0$. Al tendere di $t$ agli estremi finiti di $I_m$, la curva $(t, phi.alt(t))$ raggiunge la frontiera del dominio $I times J$ (in particolare, se $I = J = RR$, agli estremi finiti di $I_m$ la soluzione esplode a $plus.minus infinity$).
]

// ============================================================
== Equazioni del primo ordine a variabili separabili
// ============================================================

#domanda-esame(numero: 37, tag: [Esame 21/01/2026])[Dare la definizione di soluzione dell'equazione differenziale a variabili separabili $y' = g(x) h(y)$ su un intervallo $I$ e descrivere la procedura risolutiva di un Problema di Cauchy.]

Un'equazione differenziale del $1 degree$ ordine si dice *a variabili separabili* se la derivata prima si fattorizza nel prodotto di una funzione della sola variabile indipendente per una funzione della sola incognita:
$ y' = f(t) dot g(y), $
dove $f$ è continua su un intervallo $I subset.eq RR$ e $g$ è continua su un intervallo $J subset.eq RR$. Una funzione $phi.alt : I_0 -> J$ derivabile sull'#ipotesi[intervallo $I_0 subset.eq I$] è *soluzione* su $I_0$ se $phi.alt'(t) = f(t) g(phi.alt(t))$ per ogni $t in I_0$.

Prima di dividere per $g(y)$ occorre sempre cercare eventuali zeri di $g$: se infatti $g(k) = 0$, la retta orizzontale $y equiv k$ è subito soluzione, e quando vale l'unicità di Picard-Lindelöf nessun'altra soluzione può mai attraversare la retta $y = k$.

#block(breakable: false)[
  *Proposizione 9.3.1 (Soluzioni costanti).* Una funzione costante $phi.alt(t) = k$ è soluzione di $y' = f(t) g(y)$ su $I$ se e solo se $g(k) = 0$ (assumendo $f$ non identicamente nulla su $I$). Gli zeri di $g$ sono dunque esattamente le soluzioni stazionarie.
]

#dimostrazione(titolo: "Dimostrazione (Proposizione 9.3.1)")[
  1. *Implicazione diretta ($==>$):* se $phi.alt(t) = k$ è soluzione su $I$, allora $0 = phi.alt'(t) = f(t) g(k)$ per ogni $t in I$; poiché $f$ non è identicamente nulla, esiste almeno un $t in I$ con $f(t) != 0$, da cui segue $g(k) = 0$.
  2. *Implicazione inversa ($<==$):* se $g(k) = 0$, per la funzione costante $phi.alt(t) = k$ vale $phi.alt'(t) = 0 = f(t) dot 0 = f(t) g(phi.alt(t))$ per ogni $t in I$.

  Ciò dimostra l'equivalenza caratteristica delle soluzioni costanti.
]

=== Metodo risolutivo pratico

#figrid(
  [
    Per risolvere $y' = f(t) g(y)$ con $y(t_0) = y_0$:
    1. *Soluzioni costanti:* trova gli zeri $g(k) = 0$. Se $g(y_0) = 0$, allora $phi.alt(t) = y_0$ è subito l'unica soluzione su tutto $I$ (sotto Picard-Lindelöf).
    2. *Separazione delle variabili:* se $g(y_0) != 0$, in un intorno di $y_0$ vale $g(y) != 0$; dividendo per $g(y)$ e integrando rispetto a $t$ si ottiene:
       $ (y'(t))/g(y(t)) = f(t) ==> G(y(t)) = F(t) + k, $
       dove $G' = 1/g$ e $F' = f$. Poiché $G'$ ha segno costante vicino a $y_0$, $G$ è invertibile: $y(t) = G^(-1)(F(t) + k)$.
    3. *Condizione iniziale e intervallo massimale:* determina la costante $k = G(y_0) - F(t_0)$ e scegli come dominio il *più grande intervallo aperto* contenente $t_0$ su cui l'espressione esplicita resta definita (e assume valori in $J$).
  ],
  nota-metodo(titolo: "Schema mnemonico")[
    $ (dif y)/(dif t) &= f(t) g(y) \
      ==> (dif y)/g(y) &= f(t) dif t \
      ==> integral (dif y)/g(y) &= integral f(t) dif t $
  ],
  columns: (1.25fr, 0.75fr),
)

#nota-attenzione(titolo: "Attenzione — Soluzioni costanti e intervallo massimale")[
  1. Non dividere mai per $g(y)$ senza avere prima elencato le soluzioni costanti $g(k) = 0$.
  2. La soluzione di un Problema di Cauchy è sempre definita su un *intervallo*: scegli *solo* la componente connessa che contiene $t_0$ (es. $(-sqrt(2), sqrt(2))$ per $t_0 = 0$, mai $RR without {plus.minus sqrt(2)}$!).
]

È fondamentale insistere su questa seconda precauzione, perché nelle equazioni non lineari accade spesso che una soluzione diverga all'infinito in un *tempo finito* (esplosione in tempo finito), fenomeno impossibile nelle equazioni lineari a coefficienti continui.

Ad esempio, consideriamo il problema autonomo:
$
  cases(
    y' = y^2,
    y(0) = 1.
  )
$
Separando le variabili per $y != 0$ si ottiene $-1/y = t + k$, e imponendo $y(0) = 1$ segue $k = -1$, da cui $y(t) = 1 / (1 - t)$:
- la formula razionale $1/(1 - t)$ è algebricamente definita su $RR without {1}$, ma la soluzione che parte da $t_0 = 0$ può prolungarsi soltanto fino all'asintoto verticale in $t = 1$, quindi l'intervallo massimale è $I_m = (-infinity, 1)$ (mentre il ramo $(1, +infinity)$ appartiene a una traiettoria distinta);
- se invece il dato iniziale fosse $y(0) = 0$, dividere per $y^2$ farebbe perdere l'unica soluzione costante $y(t) equiv 0$ definita su tutto $RR$.

=== Esempi svolti con studio qualitativo e intervallo massimale

#esempio(titolo: [Esempio 1: $y' = t y^2$ (studio qualitativo e intervallo massimale)])[
  Qui $f(t) = t in C(RR)$ e $g(y) = y^2 in C^1 (RR)$, quindi vale ovunque il teorema di esistenza e unicità di Picard-Lindelöf. Unica soluzione costante: $y = 0$. Separando le variabili per $y != 0$:
  $ integral 1/y^2 dif y = integral t dif t ==> -1/y = 1/2 t^2 + k ==> y(t) = - 2/(t^2 + c) quad (c = 2k in RR). $
  Esaminiamo come varia l'intervallo massimale al variare del dato iniziale in $t_0 = 0$:
  - se $y(0) = 0 ==> phi.alt(t) = 0$ su $I_m = RR$;
  - se $y(0) = -1 ==> c = 2$, quindi $y(t) = -2/(t^2 + 2)$ non ha singolarità reali e vale su tutto $I_m = RR$;
  - se $y(0) = 1 ==> c = -2$, quindi:
    $
      y(t) = - 2 / (t^2 - 2) quad "con asintoti verticali in " t = plus.minus sqrt(2),
    $
    perciò l'intervallo massimale contenente $t_0 = 0$ è l'unica componente connessa $I_m = (-sqrt(2), sqrt(2))$, dove $lim_(t -> plus.minus sqrt(2)^minus.plus) y(t) = +infinity$ (la soluzione esplode in tempo finito).
]

#esempio(titolo: [Esempio 2: $y' = y(1 - y)$ (curve integrali che non si intersecano)], breakable: true)[
  Poiché $f = 1$ e $g(y) = y - y^2$ appartengono a $C^infinity (RR)$, vale l'unicità locale ovunque: due soluzioni distinte non possono mai toccarsi.
  1. *Soluzioni costanti:* $y = 0$ e $y = 1$ dividono il piano in tre strisce invarianti ($y < 0$, $0 < y < 1$, $y > 1$).
  2. *Monotonia:* studiando il segno di $g(y)$ si legge subito $y' > 0$ per $0 < y < 1$ (tutte le soluzioni che partono nella striscia $(0, 1)$ restano confinate tra $0$ e $1$, sono crescenti e definite su tutto $I_m = RR$); viceversa $y' < 0$ per $y < 0$ o $y > 1$.
  3. *Integrale generale per $y != 0, 1$:* decomponendo in fratti semplici $display(1/(y(1 - y)) = 1/y + 1/(1 - y))$:
     $
       integral 1/(y(1 - y)) dif y = integral dif t ==> log abs(y / (1 - y)) = t + tilde(c) ==> y(t) = 1 - 1 / (1 + k e^t) quad (k != 0).
     $
     Valutando tre dati iniziali rappresentativi in $t_0 = 0$:
     $
       y(0) = 2 &==> k = -2, &&quad y(t) = 1 - frac(1, 1 - 2 e^t) &&quad "su " I_m = (log(1 slash 2), +infinity), \
       y(0) = 1/2 &==> k = 1, &&quad y(t) = 1 - frac(1, 1 + e^t) &&quad "su " I_m = RR, \
       y(0) = -2 &==> k = -2/3, &&quad y(t) = 1 - frac(1, 1 - (2 slash 3) e^t) &&quad "su " I_m = (-infinity, log(3 slash 2)).
     $


  #block(breakable: false)[
    #align(center)[
      #include "figs/equazioni_differenziali_riassunto/equazioni_differenziali_riassunto-fig03.typ"
    ]
    #dida[Curve integrali di $y' = y(1 - y)$: le rette costanti $y = 0$ e $y = 1$ separano la striscia limitata dai rami con asintoti verticali finiti.]
  ]
]

#domanda-esame(numero: 38, tag: [Esami 2016/17 · 2019/20 · 2023/24 · 21/01/2026])[Che cos'è un'equazione differenziale autonoma $y' = h(y)$? Dimostrare che se $y(x)$ è soluzione su un intervallo $I$, allora per ogni $k in RR$ la funzione traslata $y_k (x) = y(x + k)$ è ancora soluzione (sull'intervallo traslato). Spiegare infine come determinare la retta tangente al grafico di una soluzione in un punto $(x_0, y_0)$ e la natura di un eventuale punto critico ($y'(x_0) = 0$) senza integrare la EDO.]

Un'equazione differenziale ordinaria del primo ordine in forma normale $y' = f(x, y)$ si dice *autonoma* quando il secondo membro *non dipende esplicitamente dalla variabile indipendente $x$*, ossia ha la forma $y' = h(y)$ con $h : J -> RR$.

#dimostrazione(titolo: "Dimostrazione (invarianza per traslazione delle EDO autonome)", breakable: false)[
  Sia $y : I -> J$ una soluzione di $y' = h(y)$ sull'intervallo aperto $I$, e fissiamo $k in RR$.

  1. *Dominio e derivabilità di $y_k$:* definiamo la funzione traslata $y_k (x) = y(x + k)$ sull'intervallo traslato:
     $
       I_k = { x in RR : x + k in I } = I - k.
     $
     Essendo composizione della traslazione $x |-> x + k$ (con derivata $1$) e della funzione derivabile $y$, $y_k$ è derivabile su $I_k$.

  2. *Sostituzione nella EDO:* per ogni $x in I_k$ il punto $t = x + k$ appartiene a $I$, dove $y'(t) = h(y(t))$. Applicando la regola della catena si ha dunque:
     $
       y'_k (x) = y'(x + k) dot 1 = h(y(x + k)) = h(y_k (x)) quad forall x in I_k.
     $

  Ogni traslazione orizzontale $y_k (x) = y(x + k)$ di una soluzione è pertanto ancora una soluzione dell'equazione autonoma su $I_k$.
]

Per quanto riguarda lo *studio qualitativo puntuale senza risolvere esplicitamente la EDO* (data $y' = g(x, y)$ con condizione iniziale $y(x_0) = y_0$):
- *Retta tangente in $(x_0, y_0)$:* il coefficiente angolare si legge direttamente dall'equazione valutata nel punto iniziale, $m = y'(x_0) = g(x_0, y_0)$; pertanto la retta tangente è $y = y_0 + g(x_0, y_0)(x - x_0)$.
- *Natura di un punto critico ($y'(x_0) = 0$) tramite derivazione implicita:* se $g in C^1$, si derivano entrambi i membri della EDO rispetto a $x$ esprimendo $y''(x)$ in funzione di $x, y(x), y'(x)$, e si valuta in $(x_0, y_0)$ ponendo $y'(x_0) = 0$:
  - $y''(x_0) > 0 ==> x_0$ è punto di *minimo locale*; $quad y''(x_0) < 0 ==> x_0$ è punto di *massimo locale*;
  - se $y''(x_0) = 0$ occorre calcolare le derivate successive $y^((k))(x_0)$ fino alla prima non nulla (Criterio 4.3.1);
  - se l'equazione è *autonoma* ($y' = h(y)$ con $h in C^1$) e vale $h(y_0) = 0$, allora $y equiv y_0$ è soluzione costante e, per l'unicità di Picard-Lindelöf, nessuna soluzione non costante può avere derivata nulla (mentre per una EDO non autonoma come $y' = (x - 1) e^y$ con $y(1) = 0$, derivando implicitamente si trova $y'' = e^y + (x - 1) e^y y' ==> y''(1) = e^0 = 1 > 0$, quindi $x_0 = 1$ è un *minimo locale*).

// ============================================================
== Equazioni differenziali lineari del primo ordine
// ============================================================

A differenza delle equazioni non lineari — le cui soluzioni possono esplodere in tempo finito — un'equazione *lineare* del primo ordine garantisce sempre l'esistenza e unicità *globale* su tutto l'intervallo $I$ in cui i coefficienti $a(t)$ e $b(t)$ sono continui: nessuna soluzione può esplodere prima del bordo di $I$.

Un'equazione differenziale lineare del $1 degree$ ordine *completa* ha la forma normale:
$ y' + a(t) y = b(t) $
con $a(t), b(t)$ continue su un intervallo aperto $I subset.eq RR$ (se $b(t) equiv 0$, $y' + a(t)y = 0$ si dice *omogenea*).

#block(breakable: false)[
  *Teorema 9.4.1 (Esistenza e unicità globale).* Se $a(t)$ e $b(t)$ sono #ipotesi[continue su un intervallo aperto $I$ contenente $t_0$], allora per ogni valore iniziale $y_0 in RR$ esiste *una e una sola* soluzione $phi.alt : I -> RR$ derivabile su *tutto* $I$ del Problema di Cauchy:
  $
    cases(
      y' + a(t) y = b(t),
      y(t_0) = y_0.
    )
  $
]

=== Equazione omogenea e completa (variazione delle costanti)

Sia $A(t) = integral a(t) dif t$ una qualsiasi primitiva di $a(t)$ su $I$:
1. *Equazione omogenea* $y' + a(t) y = 0$: l'*integrale generale dell'omogenea* è la famiglia lineare:
   $
     { y(t) = C e^(-A(t)) : C in RR, space t in I }.
   $
   Imponendo $y(t_0) = y_0$ si trova subito la formula chiusa $y(t) = y_0 e^(-(A(t) - A(t_0)))$.
2. *Equazione completa* $y' + a(t) y = b(t)$: applicando il metodo della *variazione delle costanti arbitrarie* (cercando una soluzione della forma $y(t) = C(t) e^(-A(t))$ dove la costante $C$ diventa una funzione incognita $C(t)$), si ottiene l'*integrale generale della completa*:
   $ y(t) = e^(-A(t)) integral e^(A(t)) b(t) dif t = C e^(-A(t)) + y_p (t) quad (C in RR), $
   che mostra la struttura fondamentale *integrale generale dell'omogenea associata + una soluzione particolare $y_p (t)$*. _(Attenzione al segno: se l'equazione è scritta nella forma $y' = a(t) y + b(t)$ anziché $y' + a(t) y = b(t)$, i segni davanti ad $A(t)$ si invertono.)_

#dimostrazione(titolo: "Dimostrazione (Omogenea, variazione delle costanti e unicità)", breakable: false)[
  1. *Equazione omogenea ($b equiv 0$):* per $y != 0$, separando le variabili si ottiene:
     $
       integral 1 / y dif y = - integral a(t) dif t ==> log |y| = -A(t) + k ==> |y(t)| = tilde(C) e^(-A(t)) quad (tilde(C) > 0).
     $
     Poiché per unicità nessuna soluzione non nulla può intersecare la soluzione stazionaria $y equiv 0$, sciogliendo il valore assoluto e includendo anche la soluzione nulla ($C = 0$) si ricava l'intera famiglia $y(t) = C e^(-A(t))$ ($C in RR$).

  2. *Equazione completa (variazione delle costanti):* cercando una soluzione della forma $y(t) = C(t) e^(-A(t))$ e sostituendo in $y' + a(t)y = b(t)$ (ricordando $A'(t) = a(t)$), i termini $plus.minus a(t) C(t) e^(-A(t))$ si semplificano lasciando:
     $
       C'(t) e^(-A(t)) = b(t) ==> C'(t) = e^(A(t)) b(t) ==> C(t) = H(t) + C,
     $
     dove $H(t)$ indica una primitiva di $e^(A(t)) b(t)$ su $I$.

  3. *Unicità per il Problema di Cauchy:* imponendo $y(t_0) = e^(-A(t_0)) [H(t_0) + C] = y_0$, la costante resta univocamente fissata in $C = y_0 e^(A(t_0)) - H(t_0)$.

  Ciò dimostra le formule risolutive esplicite e l'unicità globale della soluzione su tutto $I$.
]

=== Principio di sovrapposizione ed esempi
Se il termine noto è una somma $b(t) = b_1(t) + b_2(t)$, per linearità la somma di una soluzione di $y' + a(t)y = b_1(t)$ e di una soluzione di $y' + a(t)y = b_2(t)$ è soluzione dell'equazione con termine noto $b_1(t) + b_2(t)$.

#esempio(titolo: "Esempi: equazioni lineari del primo ordine")[
  1. $y' + a y = b$ ($a, b in RR, a != 0$): $A(t) = a t$, quindi:
     $
       y(t) = e^(-a t) integral e^(a t) b dif t = b/a + C e^(-a t) quad (C in RR, space t in RR).
     $
  2. $y' + 1/t y = t^2$ su $I = (0, +infinity)$: qui $a(t) = 1/t$, dunque scegliamo $A(t) = log t$ ($e^(A(t)) = t$), da cui:
     $
       y(t) = 1/t integral t dot t^2 dif t = 1/4 t^3 + C/t quad (C in RR, space t in (0, +infinity)).
     $
]

// ============================================================
== Equazioni differenziali lineari del secondo ordine
// ============================================================

Un'equazione differenziale lineare del $2 degree$ ordine ha la forma:
$ y'' + a(t) y' + b(t) y = f(t) $
con $a(t), b(t), f(t)$ definite su un intervallo $I subset.eq RR$ (*omogenea* se $f equiv 0$, *completa* altrimenti).

#block(breakable: false)[
  *Teorema 9.5.1 (Esistenza e unicità globale).* Se #ipotesi[$a(t), b(t), f(t)$ sono continue su un intervallo aperto $I in.rev t_0$], allora per ogni coppia di dati iniziali $y_0, y_1 in RR$ esiste *una e una sola* soluzione $phi.alt in C^2 (I)$ del Problema di Cauchy:
  $
    cases(
      y'' + a(t) y' + b(t) y = f(t),
      y(t_0) = y_0,
      y'(t_0) = y_1.
    )
  $
]

=== Indipendenza lineare e struttura dell'integrale generale

Perché lo spazio delle soluzioni dell'equazione omogenea del secondo ordine ha dimensione $2$? L'intuizione viene dal Teorema 9.5.1: una soluzione è univocamente fissata da una coppia di numeri reali $(y_0, y_1)$ — esattamente *due gradi di libertà*. Se quindi riusciamo a trovare due soluzioni «non proporzionali» (*linearmente indipendenti*), tutte le altre soluzioni dell'omogenea saranno combinazioni lineari di quelle due.

#domanda-esame(numero: 39, tag: [Esami 2017/18 · 09/09/2025])[Dimostrare che se $phi.alt_1, phi.alt_2$ sono soluzioni di un'equazione differenziale lineare omogenea del secondo ordine, ogni loro combinazione lineare $c_1 phi.alt_1 + c_2 phi.alt_2$ è soluzione, e definire l'integrale generale.]

Due funzioni $phi.alt_1, phi.alt_2$ definite su $I$ si dicono *linearmente indipendenti* su $I$ se l'unica combinazione lineare identicamente nulla è quella con tutti i coefficienti nulli:
$
  c_1 phi.alt_1(t) + c_2 phi.alt_2(t) = 0 quad forall t in I <==> c_1 = c_2 = 0.
$
Coppie linearmente indipendenti tipiche su $RR$ sono $(e^(a t), e^(b t))$ per $a != b$, $(e^(a t), t e^(a t))$ e $(cos beta t, sin beta t)$ per $beta != 0$.

- *Integrale generale dell'omogenea:* se $phi.alt_1, phi.alt_2$ sono due soluzioni linearmente indipendenti di $y'' + a(t) y' + b(t) y = 0$ su $I$, l'*integrale generale* (famiglia di *tutte* le soluzioni dell'equazione) è:
  $
    { c_1 phi.alt_1(t) + c_2 phi.alt_2(t) : c_1, c_2 in RR }.
  $
- *Integrale generale della completa:* è dato da $y(t) = c_1 phi.alt_1(t) + c_2 phi.alt_2(t) + y_p (t)$ ($c_1, c_2 in RR$), dove $y_p$ è una qualunque soluzione particolare della completa.
- *Principio di sovrapposizione:* per coefficienti continui $a(t), b(t)$ qualunque (non necessariamente costanti), se $psi_1$ risolve $y'' + a(t) y' + b(t) y = f_1 (t)$ e $psi_2$ risolve $y'' + a(t) y' + b(t) y = f_2 (t)$ su $I$, allora $psi_1 + psi_2$ risolve $y'' + a(t) y' + b(t) y = f_1 (t) + f_2 (t)$.

#dimostrazione(titolo: "Dimostrazioni (Linearità dell'omogenea, completa e sovrapposizione)")[
  1. *Combinazione lineare dell'omogenea:* posto $phi.alt(t) = c_1 phi.alt_1 (t) + c_2 phi.alt_2 (t)$ con $phi.alt_1, phi.alt_2$ soluzioni dell'omogenea a coefficienti continui $a(t), b(t)$, per linearità delle derivate prima e seconda vale:
     $
       phi.alt'' + a(t) phi.alt' + b(t) phi.alt = c_1 (phi.alt''_1 + a(t) phi.alt'_1 + b(t) phi.alt_1) + c_2 (phi.alt''_2 + a(t) phi.alt'_2 + b(t) phi.alt_2) = c_1 dot 0 + c_2 dot 0 = 0.
     $
  2. *Struttura dell'integrale generale della completa:* se $psi_1$ e $y_p$ risolvono entrambe l'equazione completa, la differenza $psi_1 - y_p$ verifica $(psi_1 - y_p)'' + a(t)(psi_1 - y_p)' + b(t)(psi_1 - y_p) = f(t) - f(t) = 0$, quindi risolve l'omogenea associata e si scrive nella forma $c_1 phi.alt_1 + c_2 phi.alt_2$.
  3. *Principio di sovrapposizione:* per linearità della derivazione, $(psi_1 + psi_2)'' + a(t)(psi_1 + psi_2)' + b(t)(psi_1 + psi_2) = f_1 (t) + f_2 (t)$.

  Restano così provate le proprietà strutturali delle equazioni lineari del secondo ordine a coefficienti continui.
]

#nota-esame(titolo: [Nota d’esame — Significato di «integrale generale»], tag: [Feedback 09/09/2025])[
  Quando la traccia chiede di determinare l'*integrale generale* di una EDO, si riferisce alla famiglia di *tutte* le soluzioni dell'equazione al variare delle costanti arbitrarie (ad es. $y(t) = c_1 + c_2 e^t$, $c_1, c_2 in RR$, per $y'' - y' = 0$), *non* a una sola soluzione particolare.
]

=== Equazioni omogenee a coefficienti costanti

Per $y'' + a y' + b y = 0$ ($a, b in RR$), cerchiamo soluzioni esponenziali complesse della forma $phi.alt(t) = e^(z t)$ con $z = alpha + i beta in CC$. Dalla formula di Eulero $e^(z t) = e^(alpha t)(cos(beta t) + i sin(beta t))$ discende la regola di derivazione:
$
  frac(dif, dif t) e^(z t) = e^(alpha t)[(alpha cos(beta t) - beta sin(beta t)) + i(alpha sin(beta t) + beta cos(beta t))] = z e^(z t).
$
Sostituendo nell'equazione e raccogliendo $e^(z t) != 0$ si ottiene l'*equazione caratteristica* algebrica di secondo grado:
$
  z^2 + a z + b = 0 quad "con discriminante " Delta = a^2 - 4b.
$
In base al segno di $Delta$ si presentano tre casi:

1. *$Delta > 0$ (radici reali distinte $z_1 != z_2$):*
   $
     y_0 (t) = c_1 e^(z_1 t) + c_2 e^(z_2 t), quad c_1, c_2 in RR.
   $
2. *$Delta = 0$ (radice reale doppia $z_1 = -a/2$):*
   $
     y_0 (t) = c_1 e^(z_1 t) + c_2 t e^(z_1 t), quad c_1, c_2 in RR.
   $
3. *$Delta < 0$ (radici complesse coniugate $z_(1,2) = alpha plus.minus i beta$, $beta != 0$):* passando dalle combinazioni di $e^((alpha plus.minus i beta)t)$ alle funzioni reali $e^(alpha t) cos(beta t)$ ed $e^(alpha t) sin(beta t)$ tramite le formule di Eulero:
   $
     y_0 (t) = c_1 e^(alpha t) cos(beta t) + c_2 e^(alpha t) sin(beta t), quad c_1, c_2 in RR.
   $

#nota[
  *Estensione alle EDO lineari di ordine $n$:*
  1. *Esistenza, unicità e integrale generale:* per $y^((n)) + a_(n-1)(t) y^((n-1)) + dots.c + a_0(t) y = f(t)$ con $a_k, f in C(I)$, il Problema di Cauchy con $y^((k))(t_0) = y_k$ ($k = 0, dots, n - 1$) ammette un'unica soluzione globale $phi.alt in C^n (I)$, e l'integrale generale è ${c_1 phi.alt_1 + dots.c + c_n phi.alt_n + y_p : c_k in RR}$ con $phi.alt_1, dots, phi.alt_n$ base dell'omogenea.
  2. *Base a coefficienti costanti:* per $y^((n)) + a_(n-1) y^((n-1)) + dots.c + a_0 y = 0$, ogni radice reale $r$ di molteplicità $m$ di $P_n (z) = z^n + a_(n-1) z^(n-1) + dots.c + a_0 = 0$ genera $e^(r t), t e^(r t), dots, t^(m-1) e^(r t)$; ogni coppia complessa coniugata $alpha plus.minus i beta$ di molteplicità $m$ genera $t^k e^(alpha t) cos(beta t)$ e $t^k e^(alpha t) sin(beta t)$ ($k = 0, dots, m - 1$).
]

#dimostrazione(titolo: [Verifica del Caso 2 ($Delta = 0$): $phi.alt_2(t) = t e^(z_1 t)$ è soluzione], breakable: false)[
  Calcolando $phi.alt'_2(t) = e^(z_1 t)(1 + z_1 t)$ e $phi.alt''_2(t) = e^(z_1 t)(2 z_1 + z_1^2 t)$ e sostituendo nell'equazione omogenea:
  $
    phi.alt''_2 + a phi.alt'_2 + b phi.alt_2 = e^(z_1 t) [ t(z_1^2 + a z_1 + b) + (2 z_1 + a) ] = 0,
  $
  poiché $z_1 = -a/2$ è radice doppia e soddisfa sia $z_1^2 + a z_1 + b = 0$ sia $2 z_1 + a = 0$.
]

Conviene leggere fisicamente e strutturalmente il significato dei tre casi di $Delta$ sull'oscillatore meccanico smorzato $y'' + a y' + b y = 0$ ($a, b > 0$):
- quando $Delta > 0$ (smorzamento forte, o regime *sovrasmorzato*), entrambe le radici reali $z_1, z_2$ sono negative e il sistema ritorna all'equilibrio in modo esponenziale senza compiere oscillazioni;
- quando $Delta = 0$ (smorzamento critico), le due esponenziali coincidono in una radice doppia e la seconda soluzione indipendente nasce moltiplicando per $t$, dando il ritorno più rapido verso lo zero senza oscillazioni;
- quando $Delta < 0$ (smorzamento debole), la parte reale $alpha = -a/2 < 0$ governa l'inviluppo esponenziale $e^(alpha t)$ che smorza l'ampiezza, mentre la parte immaginaria $beta$ fissa la pulsazione delle oscillazioni $cos(beta t), sin(beta t)$ (che diventano pure oscillazioni armoniche periodiche quando $a = 0$, ossia $alpha = 0$).

In tutti e tre i casi, l'insieme delle soluzioni della completa forma uno *spazio affine* di dimensione $2$ (cioè uno spazio vettoriale traslato di $y_p$): fissata una qualsiasi soluzione particolare $y_p$, ogni altra soluzione si ottiene sommando a $y_p$ lo spazio vettoriale bidimensionale delle soluzioni dell'omogenea (le quali dipendono da due costanti libere $c_1, c_2$ scelte alla fine per soddisfare $(y(t_0), y'(t_0))$).

=== Metodo di somiglianza per l'equazione completa

Quando il termine noto $f(t)$ è un polinomio, un esponenziale, una combinazione di seno/coseno o un loro prodotto, è possibile cercare una soluzione particolare $y_p (t)$ «simile» a $f(t)$, determinando i coefficienti indeterminati per sostituzione diretta. Se però l'esponente $alpha$ (o $alpha + i beta$) coincide già con una radice dell'equazione caratteristica (*caso di risonanza*), una funzione della forma $Q_n (t) e^(alpha t)$ verrebbe annullata dall'operatore omogeneo: per questo occorre moltiplicare l'ansatz per il fattore $t^m$, dove $m$ è la molteplicità della radice.

Per trovare una soluzione particolare $y_p (t)$ di $y'' + a y' + b y = f(t)$:
1. *$f(t) = P_n (t) e^(alpha t)$* ($P_n$ polinomio di grado $n$): cerca $y_p (t) = t^m Q_n (t) e^(alpha t)$, dove $Q_n$ è un polinomio generico di grado $n$ e $m in {0, 1, 2}$ è la *molteplicità di $alpha$ come radice* dell'equazione caratteristica $z^2 + a z + b = 0$ ($m = 0$ se non è radice).
2. *$f(t) = e^(alpha t) (P_n (t) cos(beta t) + Q_m (t) sin(beta t))$* con $d = max{n, m}$: cerca $y_p (t) = t^mu e^(alpha t) (R_d (t) cos(beta t) + S_d (t) sin(beta t))$, dove $mu = 0$ se $alpha + i beta$ non è radice caratteristica, oppure $mu = 1$ se $alpha + i beta$ è radice _(al 2° ordine le radici complesse vanno a coppie coniugate, quindi la molteplicità è al più $mu = 1$)_.

#esempio(titolo: "Esempio 1: Problema di Cauchy del secondo ordine (senza risonanza)")[
  Risolviamo il Problema di Cauchy del secondo ordine:
  $
    cases(
      y'' - 2 y' - 15 y = e^t,
      y(0) = -5/12,
      y'(0) = 1.
    )
  $
  - *Omogenea associata:* l'equazione caratteristica $z^2 - 2z - 15 = 0$ ha radici distinte $z_1 = 5, z_2 = -3$, da cui $y_0(t) = c_1 e^(5t) + c_2 e^(-3t)$.
  - *Soluzione particolare:* $f(t) = 1 dot e^(1 dot t)$ con $alpha = 1$ (non è radice caratteristica, quindi $m = 0$) $==> y_p (t) = k e^t$. Sostituendo si trova $(1 - 2 - 15) k e^t = e^t ==> k = -1/16$.
  - *Imposizione delle condizioni iniziali:* sull'integrale generale completo $y(t) = c_1 e^(5t) + c_2 e^(-3t) - 1/16 e^t$ calcoliamo $y'(t) = 5 c_1 e^(5t) - 3 c_2 e^(-3t) - 1/16 e^t$ e imponiamo i dati in $t = 0$:
    $
      cases(
        c_1 + c_2 - 1/16 = -5/12,
        5 c_1 - 3 c_2 - 1/16 = 1
      ) ==> c_1 = 0, quad c_2 = -17/48,
    $
    da cui l'unica soluzione è $display(y(t) = -17/48 e^(-3t) - 1/16 e^t)$.
]

#esempio(titolo: "Esempio 2: caso di risonanza con radice caratteristica semplice")[
  Cerchiamo l'integrale generale di $y'' - 3 y' + 2 y = 4 e^t$.
  - *Omogenea associata:* $z^2 - 3 z + 2 = (z - 1)(z - 2) = 0$ ha radici $z_1 = 1, z_2 = 2$, quindi $y_0 (t) = c_1 e^t + c_2 e^(2t)$.
  - *Soluzione particolare (risonanza):* qui $f(t) = 4 e^(1 dot t)$ con $alpha = 1$, che è radice *semplice* ($m = 1$) dell'equazione caratteristica. Un tentativo della forma $k e^t$ verrebbe annullato dall'omogenea; cerchiamo pertanto $y_p (t) = k t e^t$. Calcolando $y'_p = k(1 + t) e^t$ e $y''_p = k(2 + t) e^t$ e sostituendo:
    $
      [k(2 + t) - 3 k(1 + t) + 2 k t] e^t = 4 e^t ==> -k e^t = 4 e^t ==> k = -4.
    $
  L'integrale generale completo su tutto $RR$ è quindi $y(t) = c_1 e^t + c_2 e^(2t) - 4 t e^t$ ($c_1, c_2 in RR$).
]

=== Esempi guida completi: Cauchy lineare 1° ordine e risonanza trigonometrica

Concludiamo con due svolgimenti completi passo per passo che riassumono rispettivamente il calcolo integrale per le lineari del primo ordine (con analisi asintotica finale) e il metodo di somiglianza in presenza di risonanza complessa al secondo ordine.

1. *Lineare del primo ordine con fattore integrante:* risolviamo il Problema di Cauchy
   $
     cases(
       y' + frac(2t, 1 + t^2) y = frac(1, 1 + t^2),
       y(0) = 3.
     )
   $
   I coefficienti $a(t) = (2t)/(1 + t^2)$ e $b(t) = 1/(1 + t^2)$ sono continui su tutto $RR$, quindi il Teorema 9.4.1 garantisce una e una sola soluzione globale definita su tutto $RR$. Una primitiva immediata di $a(t)$ è $A(t) = log(1 + t^2)$ (poiché $1 + t^2 > 0$ ovunque, non serve il modulo), da cui il fattore integrante $e^(A(t)) = 1 + t^2$. Applicando la formula risolutiva:
   $
     y(t) = frac(1, 1 + t^2) integral (1 + t^2) dot frac(1, 1 + t^2) dif t = frac(1, 1 + t^2) (t + C) = frac(t + C, 1 + t^2) quad (C in RR).
   $
   Imponendo il dato iniziale in $t_0 = 0$ otteniamo $y(0) = C / 1 = 3 ==> C = 3$, quindi l'unica soluzione su $RR$ è $y(t) = (t + 3)/(1 + t^2)$ (la quale soddisfa inoltre $lim_(t -> plus.minus infinity) y(t) = 0$).

2. #block(breakable: false)[
     *Secondo ordine con risonanza trigonometrica:* risolviamo il Problema di Cauchy
     $
       cases(
         y'' + y = 2 cos t,
         y(0) = 1,
         y'(0) = 0.
       )
     $
   ]
   - *Omogenea associata:* l'equazione caratteristica $z^2 + 1 = 0$ ha radici complesse coniugate $z_(1,2) = plus.minus i$ ($alpha = 0, beta = 1$), dunque:
     $
       y_0 (t) = c_1 cos t + c_2 sin t quad (c_1, c_2 in RR).
     $
   - *Soluzione particolare con risonanza:* il termine noto $2 cos(1 dot t)$ corrisponde a $alpha + i beta = 0 + i dot 1 = i$, che *coincide* con una radice semplice dell'equazione caratteristica ($mu = 1$). Se provassimo $A cos t + B sin t$, entrambi i termini verrebbero azzerati dal lato sinistro $y'' + y$; moltiplichiamo quindi l'ansatz per $t$:
     $
       y_p (t) = t (A cos t + B sin t).
     $
     Calcolando derivata prima e seconda:
     $
       y'_p (t) &= (A cos t + B sin t) + t(-A sin t + B cos t), \
       y''_p (t) &= (-2 A sin t + 2 B cos t) - t(A cos t + B sin t).
     $
     Sommando $y''_p + y_p$, tutti i termini moltiplicati per $t$ si cancellano lasciando $-2 A sin t + 2 B cos t = 2 cos t$, da cui $A = 0$ e $B = 1$, ossia $y_p (t) = t sin t$.
   - *Condizioni iniziali sull'integrale generale completo:* scriviamo $y(t) = c_1 cos t + c_2 sin t + t sin t$ e deriviamo $y'(t) = -c_1 sin t + c_2 cos t + sin t + t cos t$. Imponendo i dati in $t = 0$:
     $
       cases(
         y(0) = c_1 = 1,
         y'(0) = c_2 = 0
       ) ==> y(t) = cos t + t sin t quad (t in RR).
     $
     Si noti infine il significato fisico della risonanza: la forzante $2 cos t$ oscilla alla stessa frequenza propria del sistema non smorzato, provocando un'oscillazione di ampiezza crescente linearmente nel tempo via $t sin t$.

3. *Principio di sovrapposizione con termini misti:* quando il termine noto mescola famiglie diverse (ad esempio un esponenziale risonante e un polinomio), come in
   $
     y'' - y = 2 e^t + 3,
   $
   invece di cercare un'unica espressione macchinosa conviene applicare il principio di sovrapposizione. L'equazione caratteristica $z^2 - 1 = 0$ dà radici $z_1 = 1, z_2 = -1$ (omogenea $y_0 (t) = c_1 e^t + c_2 e^(-t)$). Spezziamo quindi $f(t) = f_1(t) + f_2(t)$ con $f_1(t) = 2 e^t$ e $f_2(t) = 3$:
   - per $y'' - y = 2 e^t$, poiché $alpha = 1$ è radice semplice dell'omogenea ($m = 1$), proviamo $y_(p,1)(t) = A t e^t$: sostituendo $y''_(p,1) - y_(p,1) = 2 A e^t = 2 e^t ==> A = 1$, quindi $y_(p,1)(t) = t e^t$;
   - per $y'' - y = 3$ (esponenziale con $alpha = 0$, non radice caratteristica, $m = 0$), proviamo una costante $y_(p,2)(t) = B$: si ottiene $-B = 3 ==> B = -3$.
   Sommando i due contributi particolari all'integrale omogeneo, l'integrale generale completo su $RR$ è $y(t) = c_1 e^t + c_2 e^(-t) + t e^t - 3$.

#mappa-decisionale("Scelta rapida del metodo risolutivo per EDO")[
  - *$y' = f(t) g(y)$:* trova prima le soluzioni costanti $g(k) = 0$; poi separa le variabili e restringi al più ampio intervallo aperto contenente $t_0$.
  - *$y' + a(t) y = b(t)$ (lineare $1 degree$ ordine):* calcola $A(t) = integral a(t) dif t$ e applica $y(t) = e^(-A(t)) integral e^(A(t)) b(t) dif t$ (verifica sempre il segno di $a(t)$).
  - *$y'' + a y' + b y = f(t)$ (lineare $2 degree$ ordine a coeff. costanti):* risolvi $z^2 + a z + b = 0$ ($Delta > 0, = 0, < 0$) per $y_0(t)$, aggiungi $y_p (t)$ col metodo di somiglianza, e imponi $y(t_0), y'(t_0)$ *alla fine* sull'integrale generale completo.
]

=== Controlli finali di verifica su qualsiasi soluzione

Al termine di uno svolgimento scritto sulle equazioni differenziali, tre rapidi controlli consentono di individuare i più frequenti errori di calcolo o di dominio prima di consegnare:
1. *Verifica per sostituzione diretta:* derivare la funzione trovata $phi.alt(t)$ e sostituire $phi.alt$, $phi.alt'$ (e $phi.alt''$ nel secondo ordine) nell'equazione differenziale di partenza, controllando poi che i dati iniziali in $t_0$ siano soddisfatti esattamente (è particolarmente utile nei casi di risonanza o nei segni della variazione delle costanti).
2. *Controllo dell'intervallo massimale connesso:* assicurarsi che l'intervallo dichiarato contenga $t_0$, sia un *unico intervallo aperto* privo di interruzioni, ed escluda tanto eventuali punti di discontinuità dei coefficienti (come $t = 0$ in $y' + (1/t) y = t^2$) quanto gli asintoti verticali nati nella soluzione stessa.
3. *Coerenza con gli equilibri e i segni:* in un'equazione del primo ordine, controllare che nessuna traiettoria non costante incroci le rette di equilibrio dove vale l'unicità di Picard-Lindelöf, e che nei tratti in cui $y'(t) > 0$ la soluzione effettivamente cresca.
