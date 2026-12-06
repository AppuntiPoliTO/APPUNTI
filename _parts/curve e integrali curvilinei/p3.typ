#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi sugli integrali curvilinei e baricentri

=== Esercizi sugli integrali curvilinei di prima specie

#nota-metodo(titolo: "Strategia in 3 passi — Integrali curvilinei")[
  1. *Riconosci la specie:* se vedi $dif s$ è prima specie ($abs(gamma'(t))$); se vedi $F dot dif ell$ (o $F dot dif P$) è seconda specie ($F(gamma(t)) dot gamma'(t)$).
  2. *Scegli l'arma migliore:* per 2ª specie su curva complicata, verifica prima se $F$ è *conservativo* (Cap. 6: $U(B) - U(A)$) o se la curva è chiusa (Green/Stokes).
  3. *Controlla spigoli e verso:* spezza sugli spigoli; se inverti la parametrizzazione nella 2ª specie, metti un segno $-$ davanti.
]

==== Richiamo operativo e scelta della parametrizzazione

Data una curva regolare $gamma: [a, b] -> RR^3$ e una funzione continua $f: RR^3 -> RR$, l'integrale curvilineo di prima specie vale:

$ integral_gamma f(x, y, z) dif s = integral_a^b f(gamma(t)) abs(gamma'(t)) dif t $

L'integrale *non dipende dal verso di percorrenza* del sostegno di $gamma$: nel parametrizzare una curva geometrica si può quindi scegliere l'orientazione più comoda senza alterare il risultato.

#v(0.8em)

==== Semicirconferenza superiore

Si calcoli $integral_gamma x^2 y dif s$, dove $f(x, y) = x^2 y$ e $gamma$ è il sostegno della circonferenza di centro $(0, 0)$ e raggio $2$ ristretto al semipiano $y >= 0$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Parametrizzazione e vettore tangente.* Il sostegno è la semicirconferenza superiore tra $(-2, 0)$ e $(2, 0)$, descritta in senso antiorario da $gamma: [0, pi] -> RR^2$, $gamma(t) = (2 cos t, 2 sin t)$. Derivando si ricava $gamma'(t) = (-2 sin t, 2 cos t)$, di norma costante:

    $ abs(gamma'(t)) = sqrt(4 sin^2 t + 4 cos^2 t) = 2 $

    In generale, per ogni arco di circonferenza $gamma(t) = (R cos t, R sin t)$ di raggio $R$, vale sempre $abs(gamma'(t)) = R$.
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c5-p3-02.typ") /* figura appunti_an2-c5-p3-02, pagina 2: Piano cartesiano (x, y) con la semicirconferenza superiore gamma di centro (0, 0) e raggio */
  ],
)

#v(0.8em)

*2. Valutazione di $f$ e calcolo dell'integrale.* Sostituendo $x(t) = 2 cos t$ e $y(t) = 2 sin t$ nell'integranda si ottiene $f(gamma(t)) = (2 cos t)^2 dot 2 sin t = 8 cos^2 t sin t$. Applicando la formula di definizione si integra rispetto a $t$ su $[0, pi]$:

$ integral_gamma x^2 y dif s &= integral_0^pi (8 cos^2 t sin t) dot 2 dif t = 16 integral_0^pi cos^2 t sin t dif t \
&= 16 [- 1 / 3 cos^3 t]_0^pi = 16 (- 1 / 3) (-1 - 1) = 32 / 3 $

==== Bordo di uno spicchio circolare (curva regolare a tratti)

Si calcoli $integral_gamma x y dif s$, dove $gamma = partial D$ è il bordo del dominio piano:

$ D = {(x, y) in RR^2 | x^2 + y^2 <= 2, quad x >= 0, quad y >= 0, quad y >= x} $

#v(0.6em)

*1. Analisi del dominio e spigoli.* La disequazione $x^2 + y^2 <= 2$ individua il cerchio di raggio $sqrt(2)$; le condizioni $x >= 0$ e $y >= 0$ lo restringono al primo quadrante, mentre $y >= x$ seleziona la regione sopra la bisettrice. Il bordo $partial D$ presenta tre spigoli nei vertici $(0, 0)$, $(1, 1)$ e $(0, sqrt(2))$, quindi *non è una curva regolare*.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *2. Scomposizione per additività.* Intersecando $y = x$ con $x^2 + y^2 = 2$ si ricava $2x^2 = 2$, ossia il vertice $(1, 1)$ nel primo quadrante. Spezzando $partial D$ nei tre archi regolari $gamma_1$, $gamma_2$ e $gamma_3$, l'integrale si somma sui singoli tratti:

    $ integral_gamma x y dif s = integral_(gamma_1) x y dif s + integral_(gamma_2) x y dif s + integral_(gamma_3) x y dif s $
  ],
  [
    #fig-safe(include "../../figs/appunti_an2-c5-p3-04.typ") /* figura appunti_an2-c5-p3-04, pagina 3: Piano cartesiano (x, y) con il dominio D nel primo quadrante delimitato dalla circonferenz */
  ],
)

#v(0.8em)

*3. Tratto $gamma_1$ (segmento sulla bisettrice).* Il segmento da $(0, 0)$ a $(1, 1)$ è parametrizzato da $gamma_1: [0, 1] -> RR^2$, $gamma_1(t) = (t, t)$. Poiché $f(gamma_1(t)) = t dot t = t^2$ e $gamma_1'(t) = (1, 1)$ ha norma $abs(gamma_1'(t)) = sqrt(2)$, risulta:

$ integral_(gamma_1) x y dif s = integral_0^1 t^2 sqrt(2) dif t = sqrt(2) [t^3 / 3]_0^1 = sqrt(2) / 3 $

#v(0.8em)

*4. Tratto $gamma_2$ (arco di circonferenza).* L'arco ha raggio $sqrt(2)$ e varia dall'angolo della bisettrice ($pi / 4$) all'asse delle ordinate ($pi / 2$):

$ gamma_2: [pi / 4, pi / 2] -> RR^2, quad gamma_2(t) = (sqrt(2) cos t, sqrt(2) sin t) $

Qui $abs(gamma_2'(t)) = sqrt(2)$ e $f(gamma_2(t)) = 2 cos t sin t$.

#v(0.6em)

Integrando sull'intervallo angolare $[pi / 4, pi / 2]$, dove $2 cos t sin t$ è la derivata di $sin^2 t$, si ottiene:

$ integral_(gamma_2) x y dif s = integral_(pi / 4)^(pi / 2) 2 cos t sin t dot sqrt(2) dif t = sqrt(2) [sin^2 t]_(pi / 4)^(pi / 2) = sqrt(2) (1 - 1 / 2) = sqrt(2) / 2 $

*5. Tratto $gamma_3$ (segmento sull'asse $y$) e somma finale.* Il segmento verticale da $(0, 0)$ a $(0, sqrt(2))$ si parametrizza con $gamma_3: [0, sqrt(2)] -> RR^2$, $gamma_3(t) = (0, t)$. Lungo $gamma_3$ si ha $x = 0$, quindi $f(gamma_3(t)) = 0 dot t = 0$ e il contributo è nullo ($integral_(gamma_3) x y dif s = 0$). Il risultato totale vale pertanto:

$ integral_gamma x y dif s = sqrt(2) / 3 + sqrt(2) / 2 + 0 = (5 sqrt(2)) / 6 $

=== Esercizi sugli integrali curvilinei di seconda specie

==== Orientazione e cambio di segno

Dato un campo vettoriale continuo $F: RR^3 -> RR^3$ e una curva regolare $gamma: [a, b] -> RR^3$, l'integrale di seconda specie misura il *lavoro* compiuto da $F$ lungo $gamma$:

$ integral_gamma F dot dif ell = integral_a^b F(gamma(t)) dot gamma'(t) dif t $

#v(0.6em)

A differenza della prima specie, il risultato *dipende dal verso di percorrenza*: se una curva $overline(gamma)$ percorre il medesimo sostegno di $gamma$ in senso opposto, l'integrale cambia segno:

$ integral_gamma F dot dif ell = - integral_(overline(gamma)) F dot dif ell $

Negli esercizi si può quindi parametrizzare un tratto nel verso più comodo $overline(gamma)$ e poi invertire il segno del risultato.

#v(0.8em)

==== Lavoro lungo una curva assegnata in $RR^3$

Si calcoli il lavoro compiuto dal campo $F: RR^3 -> RR^3$ definito da:

$ F(x, y, z) = (2 e^(2x), 3 e^(3 z^2), e^(2y) - e^(2 x^2)) $

lungo la curva $gamma: [0, 1] -> RR^3$, $gamma(t) = (t, t^2, t)$.

*Osservazione sul verso di percorrenza.* Quando la traccia assegna esplicitamente la funzione parametrizzante $gamma(t)$ (e non un semplice sostegno geometrico), l'orientazione non va specificata a parte perché è già *indotta dalla funzione* stessa al crescere di $t$.

*Calcolo del prodotto scalare e integrazione.* Valutando $F$ su $gamma(t)$ e derivando la curva si trova:

$ F(gamma(t)) = (2 e^(2t), 3 e^(3 t^2), e^(2 t^2) - e^(2 t^2)) = (2 e^(2t), 3 e^(3 t^2), 0), quad gamma'(t) = (1, 2t, 1) $

Il prodotto scalare elimina la terza componente e produce due termini immediatamente integrabili su $[0, 1]$:

$ F(gamma(t)) dot gamma'(t) = (2 e^(2t), 3 e^(3 t^2), 0) dot (1, 2t, 1) = 2 e^(2t) + 6 t e^(3 t^2) $

$ integral_gamma F dot dif ell = integral_0^1 (2 e^(2t) + 6 t e^(3 t^2)) dif t = [e^(2t) + e^(3 t^2)]_0^1 = e^2 + e^3 - 1 - 1 = e^2 + e^3 - 2 $

#tag-esame("Esami 2017–2024")

==== Lavoro sul bordo di una semiellisse

Si calcoli il lavoro compiuto dal campo $F(x, y) = (x y, y)$ lungo il bordo di:

$ D = {(x, y) in RR^2 | x^2 / 9 + y^2 / 4 <= 1, quad x >= 0} $

percorso in *verso antiorario*.

#v(0.6em)

*1. Scomposizione del contorno.* Il dominio $D$ è la metà destra ($x >= 0$) dell'ellisse centrata nell'origine di semiassi $a = 3$ e $b = 2$. A causa degli spigoli in $(0, -2)$ e $(0, 2)$, il bordo viene diviso nell'arco ellittico $gamma_1$ e nel segmento verticale $gamma_2$, percorsi in senso antiorario:

$ integral_gamma F dot dif ell = integral_(gamma_1) F dot dif ell + integral_(gamma_2) F dot dif ell $

#v(0.8em)

*2. Arco di ellisse $gamma_1$.* Per un'ellisse $x^2 / a^2 + y^2 / b^2 = 1$, la parametrizzazione canonica in senso antiorario è $gamma(t) = (a cos t, b sin t)$. Nel semipiano $x >= 0$, partendo da $(0, -2)$ fino a $(0, 2)$, si sceglie $gamma_1: [-pi / 2, pi / 2] -> RR^2$, $gamma_1(t) = (3 cos t, 2 sin t)$, da cui:

$ F(gamma_1(t)) = (6 cos t sin t, 2 sin t), quad gamma_1'(t) = (-3 sin t, 2 cos t) $

$ F(gamma_1(t)) dot gamma_1'(t) = -18 sin^2 t cos t + 4 sin t cos t $

Poiché $sin t cos t$ è dispari sull'intervallo simmetrico $[-pi / 2, pi / 2]$, il secondo addendo ha integrale nullo e resta:

$ integral_(gamma_1) F dot dif ell = -18 integral_(-pi / 2)^(pi / 2) sin^2 t cos t dif t + 4 integral_(-pi / 2)^(pi / 2) sin t cos t dif t = -18 [1 / 3 sin^3 t]_(-pi / 2)^(pi / 2) + 0 = -6 (1 + 1) = -12 $

#v(0.8em)

*3. Segmento verticale $gamma_2$ con inversione del verso.* Il verso antiorario richiede di scendere da $(0, 2)$ a $(0, -2)$. Risulta però più immediato parametrizzare il segmento dal basso verso l'alto tramite la curva opposta $overline(gamma)_2: [-2, 2] -> RR^2$, $overline(gamma)_2(t) = (0, t)$, e poi cambiare segno al risultato.

#v(0.6em)

Su $overline(gamma)_2$ si ha $F(overline(gamma)_2(t)) = (0, t)$ e $overline(gamma)_2'(t) = (0, 1)$, quindi il prodotto scalare vale $F(overline(gamma)_2(t)) dot overline(gamma)_2'(t) = t$. Invertendo il segno per risalire a $gamma_2$:

$ integral_(gamma_2) F dot dif ell = - integral_(overline(gamma)_2) F dot dif ell = - integral_(-2)^2 t dif t = - [t^2 / 2]_(-2)^2 = 0 $

Sommando i due contributi si ottiene il lavoro totale $integral_gamma F dot dif ell = -12 + 0 = -12$.

==== Inversione sistematica della parametrizzazione

Assegnata una curva $gamma: [a, b] -> RR^3$, per costruire sullo stesso intervallo $[a, b]$ una parametrizzazione $overline(gamma)$ che percorra lo stesso sostegno in senso opposto si pone:

$ overline(gamma): [a, b] -> RR^3, quad overline(gamma)(t) = gamma(a + b - t) $

Agli estremi si verifica infatti $overline(gamma)(a) = gamma(b)$ e $overline(gamma)(b) = gamma(a)$.

#v(0.6em)

*Esempio.* Data la curva piana $gamma: [1, 2] -> RR^2$ definita da $gamma(t) = (t, e^t)$, la parametrizzazione inversa sullo stesso intervallo $[1, 2]$ è:

$ overline(gamma)(t) = gamma(1 + 2 - t) = gamma(3 - t) = (3 - t, e^(3 - t)) $

=== Baricentro di lamine, solidi e curve

Il *baricentro* $G$ di un corpo continuo rappresenta la media delle coordinate dei suoi punti pesata rispetto alla distribuzione di massa, generalizzando agli integrali la media ponderata di masse discrete.

==== Lamine piane e solidi tridimensionali

*1. Lamina piana $D subset.eq RR^2$.* Se $D$ possiede densità superficiale di massa $sigma: D -> RR$, le coordinate del baricentro $G = (x_G, y_G)$ si calcolano tramite integrali doppi:

$ x_G = (integral.double_D x sigma(x, y) dif x dif y) / (integral.double_D sigma(x, y) dif x dif y), quad y_G = (integral.double_D y sigma(x, y) dif x dif y) / (integral.double_D sigma(x, y) dif x dif y) $

Il denominatore fornisce la *massa totale* della lamina $D$. Se $D$ è *omogeneo* ($sigma(x, y) = sigma_0$ costante), il fattore $sigma_0$ si semplifica tra numeratore e denominatore e il baricentro coincide con il centroide geometrico:

$ x_G = 1 / ("area"(D)) integral.double_D x dif x dif y, quad y_G = 1 / ("area"(D)) integral.double_D y dif x dif y $

*2. Solido $Omega subset.eq RR^3$.* Con densità volumica $sigma(x, y, z)$, le tre coordinate di $G = (x_G, y_G, z_G)$ seguono la stessa struttura tramite integrali tripli (sostituendo $x$ con $y$ o $z$ al numeratore):

$ x_G = (integral.triple_Omega x sigma(x, y, z) dif x dif y dif z) / (integral.triple_Omega sigma(x, y, z) dif x dif y dif z) $

Nel caso di solido *omogeneo* ($sigma$ costante), il denominatore si riduce al volume del solido:

$ x_G = 1 / ("vol"(Omega)) integral.triple_Omega x dif x dif y dif z $

==== Baricentro di una curva (filo nello spazio)

*3. Curva $gamma: [a, b] -> RR^3$.* Se il sostegno di $gamma$ modella un filo materiale nello spazio con *densità lineare di massa* $sigma(x, y, z)$, le coordinate di $G = (x_G, y_G, z_G)$ si ottengono mediante integrali curvilinei di prima specie (e analogamente in $RR^2$ omettendo $z$):

$ x_G = (integral_gamma x sigma(x, y, z) dif s) / (integral_gamma sigma(x, y, z) dif s) $

#v(0.6em)

Sostituendo $x$ con $y$ o $z$ al numeratore si ricavano $y_G$ e $z_G$. Quando il filo è *omogeneo* ($sigma$ costante), la densità si elide e il denominatore si riduce alla lunghezza $integral_gamma 1 dif s = "Lungh"(gamma)$:

$ x_G = 1 / ("Lungh"(gamma)) integral_gamma x dif s $

#ponte[Quando l'integrale di seconda specie $integral_gamma F dot dif ell$ non dipende dal cammino ma solo dagli estremi, il campo $F$ è *conservativo* (Cap. 6).]
