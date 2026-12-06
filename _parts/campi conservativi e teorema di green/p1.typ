#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

= Campi conservativi e Teorema di Green

== Campi conservativi, potenziale e rotore

=== Campi vettoriali conservativi e potenziale

==== Confronto tra dimensione uno e dimensioni superiori

Per una funzione continua $f: RR -> RR$, il teorema fondamentale del calcolo integrale garantisce sempre l'esistenza di una primitiva $F: RR -> RR$, costruibile come $F(x) = integral_a^x f(t) dif t$ in modo che $F'(x) = f(x)$ ovunque.

Estendendo la domanda a un campo vettoriale nel piano $F: RR^2 -> RR^2$, ci si chiede se esista una funzione scalare $U: RR^2 -> RR$ tale che $nabla U(x, y) = F(x, y)$, ossia:

$ (partial U) / (partial x) = F_1, quad (partial U) / (partial y) = F_2 $

In dimensione maggiore o uguale a due la risposta generale è *negativa*: non tutti i campi vettoriali sono il gradiente di una funzione.

#v(0.6em)

*Controesempio nel piano.* Si consideri il campo di classe $C^infinity$ definito da $F(x, y) = (-y, x)$. Se esistesse $U$ tale che $nabla U = F$, si avrebbe $U in C^2$ e varrebbero:

$ (partial U) / (partial x) = -y, quad (partial U) / (partial y) = x $

Per il teorema di Schwarz le derivate seconde miste di $U$ dovrebbero coincidere, mentre derivando si ottiene:

$ partial / (partial y) ((partial U) / (partial x)) = -1 != 1 = partial / (partial x) ((partial U) / (partial y)) $

L'assurdo dimostra che $F(x, y) = (-y, x)$ non è il gradiente di alcuna funzione.

==== Insiemi aperti e connessi

La teoria dei campi conservativi si formula su domini $Omega subset.eq RR^3$ (o $RR^2$) *aperti* e *connessi*. L'apertura assicura che tutti i punti siano interni e consente di calcolare le derivate parziali; la connessione garantisce intuitivamente che l'insieme sia *formato da un solo pezzo*, cioè che due punti qualsiasi in $Omega$ siano sempre collegabili da una curva continua interamente contenuta in $Omega$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 1em,
  align: (center + top, center + top, center + top),
  [#img-flag("appunti_an2-c6-p1-01", pagina: 2, src: "page_1_image_5.jpg", kind: "diagram", desc: "Insieme aperto e connesso Omega in R^2 (bordo tratteggiato, un solo pezzo senza buchi) con due punti in Omega collegati da una curva continua interamente contenuta in Omega")],
  [#img-flag("appunti_an2-c6-p1-02", pagina: 2, src: "page_1_image_7.jpg", kind: "diagram", desc: "Insieme aperto e connesso Omega in R^2 (bordo tratteggiato) con un buco interno: l'insieme resta formato da un solo pezzo e due punti in Omega sono collegabili da una curva continua che aggira il buco restando in Omega")],
  [#img-flag("appunti_an2-c6-p1-03", pagina: 2, src: "page_1_image_9.jpg", kind: "diagram", desc: "Insieme aperto ma non connesso Omega in R^2 (bordo tratteggiato) formato da due componenti disgiunte: due punti situati nei due pezzi separati non sono collegabili da una curva continua contenuta in Omega")],
)

==== Definizione di campo conservativo e potenziale

Sia $Omega subset.eq RR^3$ un insieme #ipotesi[aperto e connesso] e sia $F: Omega -> RR^3$ un campo vettoriale continuo. Si dice che $F$ è *conservativo in $Omega$* se esiste una funzione scalare $U: Omega -> RR$, detta *potenziale* di $F$, tale che:

$ nabla U(x, y, z) = F(x, y, z) quad forall (x, y, z) in Omega $

Esplicitando le tre componenti, ciò equivale al sistema di equazioni alle derivate parziali:

$ (partial U) / (partial x) = F_1, quad (partial U) / (partial y) = F_2, quad (partial U) / (partial z) = F_3 $

Se $U$ è un potenziale di $F$ su $Omega$, allora anche $U + C$ è un potenziale di $F$ per ogni costante $C in RR$, poiché $nabla(U + C) = nabla U + 0 = F$. Come in una variabile, quando il potenziale esiste ne esistono infiniti che differiscono per una costante additiva.

=== Lavoro di un campo conservativo e caratterizzazione

==== Richiamo: derivata lungo una curva

Sia $U: RR^3 -> RR$ una funzione di classe $C^1$ e sia $gamma: [a, b] -> RR^3$, $gamma(t) = (x(t), y(t), z(t))$, una curva derivabile. Applicando la regola di derivazione delle funzioni composte alla funzione $t |-> U(gamma(t))$, si ottiene:

$ dif / (dif t) U(gamma(t)) = (partial U) / (partial x)(gamma(t)) x'(t) + (partial U) / (partial y)(gamma(t)) y'(t) + (partial U) / (partial z)(gamma(t)) z'(t) = nabla U(gamma(t)) dot gamma'(t) $

La derivata di $U$ lungo $gamma$ coincide quindi con il prodotto scalare tra il gradiente di $U$ calcolato lungo la traiettoria e il vettore tangente $gamma'(t)$.

==== Calcolo del lavoro di un campo conservativo

*Teorema (Calcolo del lavoro).* Siano $F: Omega -> RR^3$ un campo #ipotesi[conservativo in $Omega$] con potenziale $U$, e $gamma: [a, b] -> Omega$ una curva #ipotesi[regolare]. Il lavoro compiuto da $F$ lungo $gamma$ dipende solo dai valori di $U$ agli estremi:

$ integral_gamma F dot dif ell = U(gamma(b)) - U(gamma(a)) $

#v(0.6em)

*Dimostrazione.* Per definizione di integrale curvilineo di seconda specie e sostituendo $F = nabla U$, si riconduce l'integrale a quello di una derivata esatta in $t$:

$ integral_gamma F dot dif ell &= integral_a^b F(gamma(t)) dot gamma'(t) dif t = integral_a^b nabla U(gamma(t)) dot gamma'(t) dif t \
&= integral_a^b dif / (dif t) U(gamma(t)) dif t = [U(gamma(t))]_a^b = U(gamma(b)) - U(gamma(a)) $

Il passaggio chiave è la sostituzione $F = nabla U$, valida unicamente quando il campo è conservativo.

==== Caratterizzazione mediante cammini e circuitazioni

*Teorema (Condizioni equivalenti di conservatività).* Sia $F: Omega -> RR^3$ un campo vettoriale continuo su un aperto connesso $Omega$. Le tre affermazioni seguenti sono equivalenti:
1. *Esistenza del potenziale.* $F$ è conservativo in $Omega$.
2. *Indipendenza dal cammino.* Per ogni coppia di curve regolari a tratti $gamma_1, gamma_2$ in $Omega$ aventi gli stessi estremi (stesso punto iniziale $P$ e stesso punto finale $Q$), vale $integral_(gamma_1) F dot dif ell = integral_(gamma_2) F dot dif ell$.
3. *Circuitazione nulla.* Per ogni curva chiusa regolare a tratti $gamma$ contenuta in $Omega$, il lavoro lungo $gamma$ è nullo: $integral.cont_gamma F dot dif ell = 0$.

#v(0.6em)

*Implicazione $1 => 2$.* Se $F$ ammette potenziale $U$, il teorema precedente fornisce per entrambe le curve $gamma_1$ e $gamma_2$ con estremi $P$ e $Q$ lo stesso valore $U(Q) - U(P)$, indipendentemente dal percorso intermedio seguito in $Omega$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *Implicazione $2 => 3$.* Data una curva chiusa $gamma$, si fissano su di essa due punti $P$ e $Q$ che la dividono in un arco $gamma_1$ (da $P$ a $Q$) e in un arco $gamma_2$ (da $Q$ a $P$). Detto $overline(gamma)_2$ l'arco $gamma_2$ percorso in senso inverso da $P$ a $Q$, l'ipotesi 2 impone:

    $ integral_(gamma_1) F dot dif ell = integral_(overline(gamma)_2) F dot dif ell = - integral_(gamma_2) F dot dif ell $

    Sommando i due contributi si conclude $integral.cont_gamma F dot dif ell = integral_(gamma_1) F dot dif ell + integral_(gamma_2) F dot dif ell = 0$.
  ],
  [#img-flag("appunti_an2-c6-p1-06", pagina: 7, src: "page_6_image_4.jpg", kind: "diagram", desc: "Curva chiusa gamma divisa dai punti P e Q nell'arco gamma_1 orientato da P a Q e nell'arco gamma_2 orientato da Q a P, con indicato l'arco inverso gamma_2 segnato (overline(gamma)_2) orientato da P a Q")],
)

#v(0.6em)

L'implicazione inversa $3 => 2$ segue con il medesimo argomento applicato a due curve con gli stessi estremi chiuse in un unico circuito; la dimostrazione di $2 => 1$ richiede invece la costruzione esplicita del potenziale tramite integrale di linea e viene omessa.

=== Ricostruzione del potenziale

==== Procedimento generale in $RR^2$

Dato un campo conservativo $F = (F_1, F_2)$ nel piano, la ricerca di un potenziale $U$ tale che $nabla U = F$ avviene per integrazioni successive:
1. *Integrazione nella prima variabile.* Si impone $(partial U) / (partial x) = F_1$ e si integra indefinitamente rispetto a $x$, introducendo una funzione arbitraria della sola $y$:

   $ U(x, y) = integral F_1(x, y) dif x + C(y) $

2. *Determinazione della funzione residua.* Si deriva rispetto a $y$ l'espressione trovata e la si uguaglia alla seconda componente $F_2$:

   $ partial / (partial y) (integral F_1(x, y) dif x) + C'(y) = F_2(x, y) $

   Poiché i termini in $x$ si elidono, si ricava $C'(y)$ e, integrando rispetto a $y$, si ottiene $C(y)$ a meno di una costante reale.

==== Esempio in $RR^2$

Si determini l'insieme dei potenziali del campo conservativo:

$ F(x, y) = (2 x sin y, 3 y^2 + x^2 cos y) $

*1. Imposizione della prima componente.* Da $(partial U) / (partial x) = 2 x sin y$, integrando rispetto a $x$ si trova:

$ U(x, y) = integral 2 x sin y dif x + C(y) = x^2 sin y + C(y) $

*2. Imposizione della seconda componente e verifica.* Derivando rispetto a $y$ l'espressione aggiornata di $U$ e uguagliando a $F_2$ si ottiene:

$ x^2 cos y + C'(y) = 3 y^2 + x^2 cos y => C'(y) = 3 y^2 => C(y) = y^3 + k, quad k in RR $

Tutti i potenziali di $F$ sono dunque dati da $U(x, y) = x^2 sin y + y^3 + k$ ($k in RR$). Derivando parzialmente rispetto a $x$ e a $y$ si verifica immediatamente $nabla U = F$.

==== Esempio in $RR^3$

Si trovi un potenziale del campo conservativo tridimensionale:

$ F(x, y, z) = (e^y, x e^y, z + e^z) $

*1. Integrazione rispetto a $x$.* Imponendo $(partial U) / (partial x) = e^y$, una costante rispetto a $x$ dipende in generale dalle altre due variabili $y$ e $z$:

$ U(x, y, z) = integral e^y dif x + C(y, z) = x e^y + C(y, z) $

*2. Imposizione della seconda componente.* Imponendo $(partial U) / (partial y) = F_2$ (usando la derivata parziale su $C$, funzione di due variabili), si ottiene:

$ x e^y + (partial C) / (partial y)(y, z) = x e^y => (partial C) / (partial y) = 0 $

La funzione $C$ non dipende quindi da $y$ e si riduce a una funzione della sola variabile $z$, ossia $C(y, z) = K(z)$ e $U(x, y, z) = x e^y + K(z)$.

*3. Imposizione della terza componente.* Derivando rispetto a $z$ e uguagliando a $F_3$ segue:

$ K'(z) = z + e^z => K(z) = 1 / 2 z^2 + e^z + H, quad H in RR $

La famiglia completa dei potenziali è pertanto $U(x, y, z) = x e^y + 1 / 2 z^2 + e^z + H$ con $H in RR$.

=== Condizione necessaria di conservatività e rotore

==== Test delle derivate miste

Sia $F: Omega -> RR^3$ un campo di classe $C^1$. Se $F$ è conservativo, esiste un potenziale $U in C^2(Omega)$ tale che $nabla U = F$. Per il teorema di Schwarz, l'uguaglianza delle derivate seconde miste di $U$ si traduce in tre condizioni necessarie sulle derivate parziali delle componenti di $F$:

$ (partial F_3) / (partial x) = (partial F_1) / (partial z), quad (partial F_2) / (partial x) = (partial F_1) / (partial y), quad (partial F_2) / (partial z) = (partial F_3) / (partial y) $

*Esempio di non conservatività.* Per il campo $F(x, y, z) = (-y, x^2, z^2)$ si ha $(partial F_1) / (partial y) = -1$, mentre $(partial F_2) / (partial x) = 2x$. Poiché $-1 != 2x$, il campo non soddisfa il test e quindi *non è conservativo*.

==== Rotore e campi irrotazionali

Per organizzare le tre uguaglianze precedenti in un unico operatore, si definisce il *rotore* di un campo $F: Omega -> RR^3$ di classe $C^1$ tramite il determinante formale:

$ "rot" F = nabla times F = det mat(delim: "|", arrow(i), arrow(j), arrow(k); partial_x, partial_y, partial_z; F_1, F_2, F_3) = ((partial F_3) / (partial y) - (partial F_2) / (partial z), (partial F_1) / (partial z) - (partial F_3) / (partial x), (partial F_2) / (partial x) - (partial F_1) / (partial y)) $

Le tre componenti di $"rot" F$ coincidono con le differenze tra le derivate parziali incrociate che devono annullarsi quando $F$ ammette un potenziale. Un campo $F$ di classe $C^1$ tale che $"rot" F = (0, 0, 0)$ in ogni punto di $Omega$ si dice *irrotazionale*.

==== Condizione necessaria di conservatività

*Teorema (Condizione necessaria).* Sia $F: Omega -> RR^3$ un campo #ipotesi[di classe $C^1$]. Se $F$ è conservativo in $Omega$, allora $F$ è *irrotazionale* in $Omega$:

$ F = nabla U => "rot" F = 0 $

#nota-attenzione(titolo: "Solo necessaria — Non basta rot F = 0!")[
  $"rot" F = 0$ esclude la conservatività quando non è soddisfatta ($"rot" F != 0 =>$ non conservativo), ma *da sola non garantisce* l'esistenza del potenziale senza ipotesi topologiche sul dominio (vedi sezione seguente).
]

Tutti i campi conservativi di classe $C^1$ sono dunque irrotazionali. Il risultato si impiega in senso contrario per escludere la conservatività: se in almeno un punto di $Omega$ risulta $"rot" F != 0$, allora $F$ non può essere conservativo.

#v(0.6em)

*Esempio applicativo.* Dato il campo $F(x, y, z) = (x y^2, -z x, z^3)$, si calcola la prima componente del rotore:

$ ("rot" F)_1 = (partial F_3) / (partial y) - (partial F_2) / (partial z) = 0 - (-x) = x $

Poiché la prima componente è non nulla, $"rot" F != 0$: $F$ non è irrotazionale e pertanto *non è conservativo*.
