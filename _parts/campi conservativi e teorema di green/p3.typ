#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi su campi conservativi e Teorema di Green

// --- SOLO ESERCIZI ---

=== Esercizi sui campi conservativi e ricostruzione del potenziale

Per stabilire se un campo vettoriale $F in C^1(Omega)$ è conservativo tramite la condizione sufficiente occorrono due verifiche: controllare che $Omega = "dom" F$ sia *semplicemente connesso* e calcolare $"rot" F = 0$. Se il dominio non è semplicemente connesso, il test non permette di concludere.

#nota-metodo(titolo: "Strategia in 3 passi — Campi conservativi e Green")[
  1. *Controlla $"dom" F$:* senza buchi (semplicemente connesso)? Allora $"rot" F = 0 <==> F$ conservativo.
  2. *Potenziale vs lavoro:* se devi trovare $U$, integra componente per componente e verifica con $nabla U = F$; il lavoro diventa $U(B) - U(A)$.
  3. *Circuitazione su bordo chiuso:* controlla se $D$ ha buchi o orientamento *orario* ($-$) prima di applicare Green.
]

==== Esercizio 1: parametro di conservatività e potenziale in $RR^2$

Sia $F: RR^2 -> RR^2$ il campo vettoriale definito da:

$ F(x, y) = (sin(x + 2 y) + x cos(x + 2 y) + 3 y^2 + 5, quad 2 x cos(x + 2 y) + lambda x y), quad lambda in RR $

+ Determinare $lambda in RR$ in modo che $F$ sia conservativo.
+ Per tale valore di $lambda$, calcolare un potenziale $U$ di $F$.

*Verifica di conservatività.* Il campo è di classe $C^infinity$ su $"dom" F = RR^2$, insieme *semplicemente connesso* (privo di buchi). Per la condizione sufficiente, $F$ è conservativo se e solo se è irrotazionale, cioè $(partial F_2)/(partial x) = (partial F_1)/(partial y)$ su tutto $RR^2$. Calcolando le derivate incrociate:

$ (partial F_2) / (partial x) = 2 cos(x + 2 y) - 2 x sin(x + 2 y) + lambda y $

$ (partial F_1) / (partial y) = 2 cos(x + 2 y) - 2 x sin(x + 2 y) + 6 y $

Affinché coincidano per ogni $(x, y) in RR^2$, deve valere $lambda y = 6 y$, da cui $lambda = 6$. Con tale valore si ha $"rot" F = 0$ su $RR^2$ e dunque $F$ è *conservativo*.

*Ricostruzione del potenziale.* Posto $lambda = 6$, il campo è $F(x, y) = (sin(x + 2 y) + x cos(x + 2 y) + 3 y^2 + 5, quad 2 x cos(x + 2 y) + 6 x y)$. Si procede in due passi:

+ *Integrazione rispetto a $x$.* Da $(partial U)/(partial x) = F_1$ si ottiene $U(x, y) = integral F_1(x, y) dif x + c(y)$, dove $c(y)$ è una funzione arbitraria della sola $y$:

  $ U(x, y) &= integral (sin(x + 2 y) + x cos(x + 2 y) + 3 y^2 + 5) dif x + c(y) \
    &= - cos(x + 2 y) + x sin(x + 2 y) - integral sin(x + 2 y) dif x + 3 x y^2 + 5 x + c(y) \
    &= - cos(x + 2 y) + x sin(x + 2 y) + cos(x + 2 y) + 3 x y^2 + 5 x + c(y) \
    &= x sin(x + 2 y) + 3 x y^2 + 5 x + c(y) $

  (il termine $x cos(x + 2 y)$ è stato integrato per parti derivando $x$).

+ *Derivazione rispetto a $y$.* Si impone $(partial U)/(partial y) = F_2$ usando l'espressione aggiornata di $U$:

  $ 2 x cos(x + 2 y) + 6 x y + c'(y) = 2 x cos(x + 2 y) + 6 x y => c'(y) = 0 $

  Poiché la derivata è identicamente nulla, $c(y) = C in RR$ è costante. Tutti i potenziali del campo sono quindi dati da:

  $ U(x, y) = x sin(x + 2 y) + 3 x y^2 + 5 x + C, quad C in RR $

#tag-esame("Tema 9 punti")

==== Esercizio 2: campo conservativo, potenziale e lavoro in $RR^3$

Sia $F: RR^3 -> RR^3$ il campo vettoriale definito da:

$ F(x, y, z) = (e^y + alpha y, quad x e^y + e^z + 2 x + beta y z, quad y e^z + 3 y^2), quad alpha, beta in RR $

+ Determinare $alpha, beta in RR$ in modo che $F$ sia conservativo.
+ Per tali valori, trovare un potenziale $U$ di $F$.
+ Calcolare il lavoro compiuto da $F$ lungo la curva $gamma: [0, 1] -> RR^3$, $gamma(t) = (t, sin((pi t)/2), sqrt(t))$.
+ Determinare il potenziale che vale $10$ nel punto $(1, 0, 2)$.

*Verifica di conservatività.* Il campo è di classe $C^infinity$ su $"dom" F = RR^3$, che è semplicemente connesso. Basta imporre $"rot" F = (0, 0, 0)$ calcolando il determinante formale:

$ "rot" F &= det mat(delim: "|", arrow(i), arrow(j), arrow(k); partial_x, partial_y, partial_z; e^y + alpha y, x e^y + e^z + 2 x + beta y z, y e^z + 3 y^2) \
  &= ((e^z + 6 y) - (e^z + beta y), quad 0 - 0, quad (e^y + 2) - (e^y + alpha)) \
  &= ((6 - beta) y, quad 0, quad 2 - alpha) $

Uguagliando tutte le componenti a zero per ogni $(x, y, z) in RR^3$ si ricava $alpha = 2$ e $beta = 6$. Per questi valori $F$ è irrotazionale su $RR^3$ e quindi *conservativo*.

*Ricostruzione del potenziale.* Per $alpha = 2$ e $beta = 6$, si ha $F(x, y, z) = (e^y + 2 y, quad x e^y + e^z + 2 x + 6 y z, quad y e^z + 3 y^2)$ e si eseguono tre passi:

+ *Integrazione rispetto a $x$.* Da $(partial U)/(partial x) = F_1$ si introduce una funzione arbitraria $C(y, z)$ costante in $x$:

  $ U(x, y, z) = integral (e^y + 2 y) dif x + C(y, z) = x e^y + 2 x y + C(y, z) $

+ *Derivazione e integrazione rispetto a $y$.* Imponendo $(partial U)/(partial y) = F_2$ sull'espressione aggiornata:

  $ x e^y + 2 x + (partial C) / (partial y) = x e^y + e^z + 2 x + 6 y z => (partial C) / (partial y) = e^z + 6 y z $

  Integrando rispetto a $y$, la costante di integrazione può dipendere ancora da $z$:

  $ C(y, z) = integral (e^z + 6 y z) dif y = y e^z + 3 y^2 z + k(z) $

  Aggiornando $U$ si ottiene $U(x, y, z) = x e^y + 2 x y + y e^z + 3 y^2 z + k(z)$.

+ *Derivazione rispetto a $z$.* Imponendo $(partial U)/(partial z) = F_3$:

  $ y e^z + 3 y^2 + k'(z) = y e^z + 3 y^2 => k'(z) = 0 => k(z) = K in RR $

Tutti i potenziali di $F$ hanno pertanto la forma:

$ U(x, y, z) = x e^y + 2 x y + y e^z + 3 y^2 z + K, quad K in RR $

*Lavoro lungo la curva.* Poiché $F$ è conservativo, il calcolo diretto dell'integrale curvilineo $integral_0^1 F(gamma(t)) dot gamma'(t) dif t$ è superfluo e proibitivo; il lavoro dipende solo dagli estremi $gamma(0) = (0, 0, 0)$ e $gamma(1) = (1, 1, 1)$:

$ L = U(gamma(1)) - U(gamma(0)) = U(1, 1, 1) - U(0, 0, 0) = (e + 2 + e + 3) - 0 = 2 e + 5 $

(la costante additiva $K$ si elide nella differenza).

*Potenziale particolare.* Imponendo la condizione al punto $(1, 0, 2)$ si fissa il valore di $K$:

$ U(1, 0, 2) = 1 dot e^0 + 0 + 0 + 0 + K = 1 + K = 10 => K = 9 $

Il potenziale cercato è $U(x, y, z) = x e^y + 2 x y + y e^z + 3 y^2 z + 9$.

#tag-esame("Tema 9 punti")

=== Esercizi sul Teorema di Green

==== Richiamo operativo e orientamento del bordo

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Dato un campo $F: D -> RR^2$ di classe $C^1$ su una regione di Jordan $D subset.eq RR^2$, il Teorema di Green trasforma la circuitazione lungo il bordo $partial D$ in un integrale doppio su $D$:
    $ integral.cont_(partial D) F dot dif ell = integral_D ((partial F_2) / (partial x) - (partial F_1) / (partial y)) dif x dif y $
    La formula richiede l'*orientamento positivo* di $partial D$: chi percorre il bordo deve lasciare sempre $D$ alla propria sinistra (verso *antiorario* sul bordo esterno, *orario* sugli eventuali buchi).
  ],
  [#img-flag("appunti_an2-c6-p3-01", pagina: 8, src: "page_7_image_1.jpg", kind: "diagram", desc: "Regione di Jordan D in R^2 con due buchi interni e orientamento positivo del bordo dD: frecce in verso antiorario lungo il bordo esterno e in verso orario lungo i buchi interni, mantenendo D sempre alla propria sinistra")],
)

#v(0.6em)

*Criterio di scelta.* Ogni volta che una circuitazione è richiesta su un dominio $D$ il cui bordo è formato da più lati o tratti distinti (anche due o tre, come rettangoli o settori), il calcolo diretto comporta la parametrizzazione di ciascun tratto; applicare il Teorema di Green riduce il problema a un unico integrale doppio su $D$.

==== Esercizio 3: circuitazione su un quarto di ellisse

Calcolare la circuitazione $integral.cont_(partial D) F dot dif ell$ per il campo

$ F(x, y) = (e^(x^2) - y, quad x^4 / 4 + e^y) $

dove $partial D$ è il bordo dell'insieme $D = {(x, y) in RR^2 mid(|) 9 x^2 + y^2 <= 9, quad x >= 0, quad y >= 0}$, percorso in verso *antiorario*.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    Dividendo per $9$ si riconosce l'ellisse $x^2 + y^2/9 <= 1$: l'insieme $D$ è il quarto di ellisse nel primo quadrante di semiassi $1$ e $3$. Il bordo $partial D$ è composto da tre archi regolari (due segmenti sugli assi e l'arco di ellisse) ed è già orientato positivamente in verso *antiorario*. Anziché parametrizzare tre curve, si applica direttamente il Teorema di Green.
  ],
  [#img-flag("appunti_an2-c6-p3-02", pagina: 9, src: "page_8_image_0.jpg", kind: "diagram", desc: "Piano cartesiano con assi x e y, dominio D = {(x, y) in R^2 : x^2 + y^2/9 <= 1, x >= 0, y >= 0} nel primo quadrante (quarto di ellisse di semiassi 1 su x e 3 su y, vertici in (0, 0), (1, 0) e (0, 3)); bordo dD orientato positivamente in verso antiorario lungo i due segmenti sugli assi e l'arco di ellisse")],
)

#v(0.8em)

Calcolando le derivate parziali incrociate si eliminano i termini esponenziali non integrabili elementarmente:

$ integral.cont_(partial D) F dot dif ell = integral_D ((partial F_2) / (partial x) - (partial F_1) / (partial y)) dif x dif y = integral_D (x^3 + 1) dif x dif y $

Per calcolare l'integrale doppio sul quarto di ellisse si adottano le coordinate ellittiche:

$ cases(x = rho cos theta, y = 3 rho sin theta), quad |J| = 3 rho, quad D: 0 <= rho <= 1, quad 0 <= theta <= pi / 2 $

Sostituendo nell'integrale doppio e integrando prima in $rho$:

$ integral_D (x^3 + 1) dif x dif y &= integral_0^(pi/2) integral_0^1 (rho^3 cos^3 theta + 1) dot 3 rho dif rho dif theta \
  &= 3 integral_0^(pi/2) integral_0^1 (rho^4 cos^3 theta + rho) dif rho dif theta \
  &= 3 integral_0^(pi/2) [rho^5 / 5 cos^3 theta + 1 / 2 rho^2]_0^1 dif theta = 3 integral_0^(pi/2) (1 / 5 cos^3 theta + 1 / 2) dif theta $

Scrivendo $cos^3 theta = cos theta dot cos^2 theta = cos theta (1 - sin^2 theta)$ per rendere immediata la primitiva:

$ 3 integral_0^(pi/2) (1 / 5 cos theta - 1 / 5 cos theta sin^2 theta + 1 / 2) dif theta &= 3 [1 / 5 sin theta - 1 / 15 sin^3 theta + 1 / 2 theta]_0^(pi/2) \
  &= 3 (1 / 5 - 1 / 15 + pi / 4) = 2 / 5 + (3 pi) / 4 $

#tag-esame("Esami 2016–2025")

==== Esercizio 4: orientamento orario e inversione del segno

Sia $D = {(x, y) in RR^2 mid(|) x >= 0, quad y >= 0, quad (2 x + 1)(2 y + 1) <= 4}$ e sia $F(x, y) = (x + y, quad 3 x)$. Calcolare $integral.cont_(partial D) F dot dif ell$ con $partial D$ orientato in senso *orario*.

#v(0.8em)

*Descrizione del dominio.* Poiché $x >= 0$, si ha $2 x + 1 > 0$ e si può dividere la disequazione mantenendo il verso:

$ 2 y + 1 <= 4 / (2 x + 1) => y <= 2 / (2 x + 1) - 1 / 2 $

Nel primo quadrante $D$ è delimitato dagli assi coordinati e dal ramo di iperbole compreso tra $(0, 3/2)$ e $(3/2, 0)$.

#v(0.8em)

*Gestione dell'orientamento.* Il Teorema di Green richiede il bordo percorso in senso *antiorario* (positivo). Indicando con $gamma = partial D$ il bordo percorso in senso *orario* (richiesto dal testo) e con $overline(gamma)$ lo stesso bordo percorso in senso *antiorario*, l'inversione del verso cambia il segno alla circuitazione:

$ integral.cont_gamma F dot dif ell = - integral.cont_(overline(gamma)) F dot dif ell $

#v(0.8em)

Applicando il Teorema di Green a $overline(gamma)$ e mantenendo il segno meno davanti all'integrale doppio:

$ integral.cont_gamma F dot dif ell = - integral.cont_(overline(gamma)) F dot dif ell = - integral_D ((partial F_2) / (partial x) - (partial F_1) / (partial y)) dif x dif y = - integral_D (3 - 1) dif x dif y = -2 integral_D dif x dif y $

Integrando per verticali ($D$ è $y$-semplice per $0 <= x <= 3/2$):

$ integral.cont_gamma F dot dif ell &= -2 integral_0^(3/2) integral_0^(2 / (2 x + 1) - 1 / 2) dif y dif x = -2 integral_0^(3/2) (2 / (2 x + 1) - 1 / 2) dif x \
  &= -2 [log(2 x + 1) - 1 / 2 x]_0^(3/2) = -2 (log 4 - 3 / 4) = 3 / 2 - 2 log 4 $

#ponte[In $RR^3$, il passaggio da circuitazioni lungo curve a integrali di rotore su superfici è generalizzato dal *Teorema di Stokes* (Cap. 7).]
