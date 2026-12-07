#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale
// --- SOLO ESERCIZI ---

== Esercizi riepilogativi su superfici, flussi, Gauss e Stokes

Questa raccolta applica i quattro strumenti principali del calcolo integrale su superfici cartesiane: *integrali di superficie di prima specie*, *integrali di flusso* (seconda specie), *teorema di Gauss* e *teorema di Stokes*.

#nota-metodo(titolo: "Strategia in 3 passi — Superfici, Gauss e Stokes")[
  1. *Classifica l'integrale:* $integral_Sigma f dif sigma$ -> 1ª specie (serve $abs(N)$); $integral_(partial Omega) F dot arrow(n) dif sigma$ uscente da solido chiuso -> *Gauss*; $integral_Sigma "rot" F dot arrow(n) dif sigma$ -> *Stokes* lungo $partial Sigma$.
  2. *Sfrutta la forma cartesiana $z = g(x, y)$:* la normale verso l'alto è $N = (-g_x, -g_y, 1)$; l'elemento $abs(N)$ spesso semplifica la radice dell'integranda.
  3. *Verifica i segni:* in Stokes controlla se $arrow(n)$ punta *verso l'alto* ($partial Sigma$ antiorario) o *verso il basso* ($partial Sigma$ orario).
]

=== Esercizio 1: integrale di superficie di prima specie (calotta sferica)

Data una superficie cartesiana $Sigma = {(x, y, z) in RR^3 | (x, y) in D, quad z = g(x, y)}$ con $g in C^1(D)$ e una funzione scalare $f: RR^3 -> RR$, l'integrale di superficie di prima specie si riduce a un integrale doppio su $D$:

$ integral_Sigma f dif sigma = integral_D f(x, y, g(x, y)) abs(N(x, y)) dif x dif y = integral_D f(x, y, g(x, y)) sqrt(1 + abs(nabla g(x, y))^2) dif x dif y $

Si calcoli $integral_Sigma x^2 z dif sigma$, dove $Sigma$ è la parte della sfera $x^2 + y^2 + z^2 = 4$ interna al cono $z = sqrt(x^2 + y^2)$ (ossia la porzione con $z >= sqrt(x^2 + y^2)$).

*1. Espressione cartesiana e dominio $D$.* Tutti i punti della calotta $Sigma$ sopra il cono hanno quota $z > 0$; dall'equazione della sfera si ricava quindi la funzione $z = g(x, y) = sqrt(4 - x^2 - y^2)$. Il dominio piano $D$ è la proiezione della calotta sul piano $x y$, delimitata dall'intersezione tra la sfera e il cono:

$ cases(x^2 + y^2 + z^2 = 4, z = sqrt(x^2 + y^2)) => 2(x^2 + y^2) = 4 => x^2 + y^2 = 2 $

Pertanto $D = {(x, y) in RR^2 | x^2 + y^2 <= 2}$ è il cerchio di raggio $sqrt(2)$ centrato nell'origine.

*2. Modulo del vettore normale.* Calcolando le derivate parziali di $g(x, y) = sqrt(4 - x^2 - y^2)$ si ottiene il gradiente e il corrispondente fattore di deformazione superficiale:

$ nabla g(x, y) = (- x / sqrt(4 - x^2 - y^2), - y / sqrt(4 - x^2 - y^2)) => abs(nabla g(x, y))^2 = (x^2 + y^2) / (4 - x^2 - y^2) $

$ 1 + abs(nabla g(x, y))^2 = 1 + (x^2 + y^2) / (4 - x^2 - y^2) = 4 / (4 - x^2 - y^2) => abs(N(x, y)) = 2 / sqrt(4 - x^2 - y^2) $

*3. Sostituzione di $f$ e integrazione polare.* Valutando $f(x, y, z) = x^2 z$ sulla superficie si ha $f(x, y, g(x, y)) = x^2 sqrt(4 - x^2 - y^2)$. Le radici quadrate si elidono nel prodotto con $abs(N(x, y))$; passando in coordinate polari su $D$ ($theta in [0, 2 pi]$, $rho in [0, sqrt(2)]$, Jacobiano $rho$):

$ integral_Sigma x^2 z dif sigma &= integral_D x^2 sqrt(4 - x^2 - y^2) dot 2 / sqrt(4 - x^2 - y^2) dif x dif y = 2 integral_D x^2 dif x dif y \
&= 2 integral_0^(2 pi) integral_0^sqrt(2) (rho^2 cos^2 theta) rho dif rho dif theta = 2 integral_0^(2 pi) cos^2 theta [rho^4 / 4]_0^sqrt(2) dif theta \
&= 2 integral_0^(2 pi) cos^2 theta dif theta = 2 pi $

(l'integrale di $cos^2 theta$ sull'intero periodo $[0, 2 pi]$ vale $pi$).

#tag-esame("Tema 9 punti")

=== Esercizio 2: integrale di flusso (superficie cartesiana)

Per un campo vettoriale $F: RR^3 -> RR^3$ e una superficie cartesiana $Sigma$ grafico di $g: D -> RR$, il flusso attraverso $Sigma$ nella direzione del versore normale $arrow(n)$ si calcola tramite il *vettore normale non normalizzato $N(x, y)$* avente lo stesso verso di $arrow(n)$:

$ integral_Sigma F dot arrow(n) dif sigma = integral_D F(x, y, g(x, y)) dot N(x, y) dif x dif y $

Si calcoli il flusso di $F(x, y, z) = (3 x^2, 2 x y, 3 z)$ attraverso $Sigma = {(x, y, z) in RR^3 | x^2 + y^2 <= 2, quad z = 2 + 4 y^2 + 3 x y}$ nella direzione del versore $arrow(n)$ tale che $arrow(n) dot arrow(k) > 0$.

*1. Scelta del vettore normale.* La superficie è già assegnata come grafico di $g(x, y) = 2 + 4 y^2 + 3 x y$ sul disco $D = {x^2 + y^2 <= 2}$ di raggio $sqrt(2)$, quindi non occorre ricavare la forma esatta di $Sigma$. La condizione $arrow(n) dot arrow(k) > 0$ richiede la normale diretta *verso l'alto*, fornita direttamente da $N = (- (partial g)/(partial x), - (partial g)/(partial y), 1)$ poiché $N dot arrow(k) = 1 > 0$:

$ N(x, y) = (-3 y, -8 y - 3 x, 1) $

(se fosse richiesto il verso opposto $arrow(n) dot arrow(k) < 0$, basterebbe cambiare segno scegliendo $-N$).

*2. Valutazione su $Sigma$ e prodotto scalare.* Sostituendo $z = g(x, y) = 2 + 4 y^2 + 3 x y$ nel campo vettoriale si ottiene $F(x, y, g(x, y)) = (3 x^2, 2 x y, 6 + 12 y^2 + 9 x y)$. Il prodotto scalare con $N(x, y)$ vale:

$ F(x, y, g(x, y)) dot N(x, y) &= -9 x^2 y - 16 x y^2 - 6 x^2 y + 6 + 12 y^2 + 9 x y \
&= -15 x^2 y - 16 x y^2 + 6 + 12 y^2 + 9 x y $

*3. Riduzione in coordinate polari.* Integrando su $D$ in coordinate polari ($theta in [0, 2 pi]$, $rho in [0, sqrt(2)]$, Jacobiano $rho$):

$ integral_Sigma F dot arrow(n) dif sigma = integral_0^(2 pi) integral_0^sqrt(2) (-15 rho^3 cos^2 theta sin theta - 16 rho^3 cos theta sin^2 theta + 6 + 12 rho^2 sin^2 theta + 9 rho^2 cos theta sin theta) rho dif rho dif theta $

I termini proporzionali a $cos^2 theta sin theta$, $cos theta sin^2 theta$ e $cos theta sin theta$ sono derivate di funzioni $2 pi$-periodiche (rispettivamente $-1 / 3 cos^3 theta$, $1 / 3 sin^3 theta$ e $1 / 2 sin^2 theta$), quindi il loro integrale su $[0, 2 pi]$ si annulla identicamente. Restano solo i termini non nulli:

$ integral_Sigma F dot arrow(n) dif sigma &= integral_0^(2 pi) integral_0^sqrt(2) (6 rho + 12 rho^3 sin^2 theta) dif rho dif theta = integral_0^(2 pi) ([3 rho^2]_0^sqrt(2) + 3 [rho^4]_0^sqrt(2) sin^2 theta) dif theta \
&= integral_0^(2 pi) (6 + 12 sin^2 theta) dif theta = 6 dot 2 pi + 12 pi = 24 pi $

#tag-esame("Tema 9 punti")

=== Esercizio 3: teorema di Gauss (flusso uscente da uno spicchio di cono)

Quando un esercizio richiede il *flusso uscente* da un solido $Omega subset.eq RR^3$, si applica il *teorema di Gauss (o della divergenza)* per evitare di calcolare separatamente gli integrali di flusso su ciascuna faccia del bordo $partial Omega$:

$ integral_(partial Omega) F dot arrow(n) dif sigma = integral_Omega op("div") F dif x dif y dif z, quad op("div") F = (partial F_1)/(partial x) + (partial F_2)/(partial y) + (partial F_3)/(partial z) $

Si calcoli il flusso di $F(x, y, z) = (1 / 2 y z^4, 1 / 4 x^4 y^2, 1 / 2 x^4 y z)$ uscente dal solido:

$ Omega = {(x, y, z) in RR^3 | x >= 0, quad y >= 0, quad 2 <= z <= 9 - 7 sqrt(x^2 + y^2)} $

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Geometria di $Omega$ e divergenza.* La disuguaglianza $2 <= z <= 9 - 7 sqrt(x^2 + y^2)$ individua la porzione di cono con vertice in $(0, 0, 9)$ situata sopra il piano $z = 2$; le condizioni $x >= 0$ e $y >= 0$ la restringono al *primo ottante* (un quarto di cono). Il campo è di classe $C^1$ su $RR^3$ e ha divergenza:

    $ op("div") F = 0 + 1 / 2 x^4 y + 1 / 2 x^4 y = x^4 y $
  ],
  [
    #img-flag("appunti_an2-c7-p3-03", pagina: 9, src: "page_8_image_3.jpg", kind: "diagram", desc: "Spazio xyz nel primo ottante (x >= 0, y >= 0): solido Omega (quarto di cono) con vertice in (0, 0, 9), superficie conica z = 9 - 7 sqrt(x^2 + y^2) e base sul piano z = 2 di raggio 1, con relativa proiezione D (quarto di cerchio unitario, 0 <= rho <= 1, 0 <= theta <= pi/2) sul piano xy")
  ],
)

#v(0.8em)

*2. Proiezione $D$ e coordinate cilindriche.* Intersecando il bordo conico con la base $z = 2$ si ricava il raggio della proiezione sul piano $x y$:

$ 2 = 9 - 7 sqrt(x^2 + y^2) => 7 sqrt(x^2 + y^2) = 7 => sqrt(x^2 + y^2) = 1 $

Nel primo quadrante ($x >= 0, y >= 0$), $D$ è il quarto di cerchio unitario. Passando in coordinate cilindriche si ottiene:

$ 0 <= rho <= 1, quad 0 <= theta <= pi / 2, quad 2 <= z <= 9 - 7 rho $

*3. Calcolo dell'integrale triplo.* Inserendo lo Jacobiano $rho$ e integrando prima rispetto a $z$ (che non compare nell'integranda $x^4 y = rho^5 cos^4 theta sin theta$):

$ integral_(partial Omega) F dot arrow(n) dif sigma &= integral_Omega x^4 y dif x dif y dif z = integral_0^(pi / 2) integral_0^1 integral_2^(9 - 7 rho) (rho^4 cos^4 theta)(rho sin theta) rho dif z dif rho dif theta \
&= integral_0^(pi / 2) integral_0^1 rho^6 cos^4 theta sin theta (7 - 7 rho) dif rho dif theta \
&= (integral_0^(pi / 2) cos^4 theta sin theta dif theta) dot integral_0^1 (7 rho^6 - 7 rho^7) dif rho \
&= [- 1 / 5 cos^5 theta]_0^(pi / 2) dot [rho^7 - 7 / 8 rho^8]_0^1 = 1 / 5 dot (1 - 7 / 8) = 1 / 40 $

#tag-esame("Tema 9 punti")

=== Esercizio 4: teorema di Stokes (flusso del rotore su una calotta sferica)

La richiesta del *flusso del rotore* attraverso una superficie $Sigma$ (con normale $arrow(n)$ verso l'alto) segnala l'uso del *teorema di Stokes*, che trasforma l'integrale di superficie nella *circuitazione di $F$ lungo il bordo $partial Sigma$* percorso in *verso antiorario* (visto dall'alto):

$ integral_Sigma op("rot") F dot arrow(n) dif sigma = integral.cont_(partial Sigma) F dot dif ell $

Si calcoli il flusso di $op("rot") F$ per $F(x, y, z) = (2 x + 4 y, y^3, z sin x - y cos z)$ attraverso la superficie:

$ Sigma = {(x, y, z) in RR^3 | x^2 + y^2 + z^2 = 6, quad z >= sqrt(2)} $

nella direzione del versore normale $arrow(n)$ con $arrow(n) dot arrow(k) > 0$.

*1. Geometria della calotta e orientazione.* La superficie $Sigma$ è la calotta superiore della sfera di raggio $sqrt(6)$ tagliata dal piano $z = sqrt(2)$. I punti interni del cerchio piatto a quota $z = sqrt(2)$ *non* appartengono a $Sigma$ (che è composta esclusivamente da punti sferici). Poiché $arrow(n)$ punta verso l'alto ($arrow(n) dot arrow(k) > 0$), il bordo $partial Sigma$ va orientato in *verso antiorario*.

*2. Equazione del bordo $partial Sigma$.* Il bordo della calotta coincide con l'intersezione tra la sfera e il piano di taglio $z = sqrt(2)$:

$ partial Sigma : cases(x^2 + y^2 + z^2 = 6, z = sqrt(2)) => cases(x^2 + y^2 = 4, z = sqrt(2)) $

Si tratta della circonferenza di raggio $2$ giacente sul piano orizzontale $z = sqrt(2)$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *3. Parametrizzazione tramite proiezione.* Proiettando $partial Sigma$ sul piano $x y$ ($z = 0$) si ottiene la circonferenza $x^2 + y^2 = 4$, parametrizzata in verso antiorario da $overline(gamma): [0, 2 pi] -> RR^2$, $overline(gamma)(t) = (2 cos t, 2 sin t)$. Sollevando la curva a quota $z = sqrt(2)$ si ricava la parametrizzazione coerente di $partial Sigma$:

    $ gamma: [0, 2 pi] -> RR^3, quad gamma(t) = (2 cos t, 2 sin t, sqrt(2)) $
  ],
  [
    #img-flag("appunti_an2-c7-p3-07", pagina: 13, src: "page_12_image_1.jpg", kind: "diagram", desc: "Spazio xyz: proiezione sul piano xy (z = 0) della circonferenza x^2 + y^2 = 4 di raggio 2 parametrizzata da gamma segnato(t) = (2 cos t, 2 sin t) in verso antiorario, e sollevamento verticale a quota z = sqrt(2) sulla curva bordo dSigma parametrizzata da gamma(t) = (2 cos t, 2 sin t, sqrt(2)) con t in [0, 2 pi] e orientazione antioraria concorde")
  ],
)

#v(0.8em)

*4. Calcolo della circuitazione.* Derivando $gamma(t)$ si ottiene $gamma'(t) = (-2 sin t, 2 cos t, 0)$. Poiché la terza componente di $gamma'(t)$ è nulla, la terza componente di $F(gamma(t))$ non contribuisce al prodotto scalare:

$ F(gamma(t)) &= (4 cos t + 8 sin t, 8 sin^3 t, F_3(gamma(t))) \
F(gamma(t)) dot gamma'(t) &= (4 cos t + 8 sin t)(-2 sin t) + (8 sin^3 t)(2 cos t) + 0 \
&= -8 sin t cos t - 16 sin^2 t + 16 sin^3 t cos t $

Integrando su $[0, 2 pi]$, i termini $-8 sin t cos t = -4 (sin^2 t)'$ e $16 sin^3 t cos t = 4 (sin^4 t)'$ sono derivate di funzioni periodiche e hanno integrale nullo sul periodo. Rimane soltanto:

$ integral_Sigma op("rot") F dot arrow(n) dif sigma = integral.cont_(partial Sigma) F dot dif ell = integral_0^(2 pi) (-16 sin^2 t) dif t = -16 pi $

#tag-esame("Tema 9 punti")

#ponte[Con Gauss e Stokes si chiude la parte di Analisi 2 dedicata al calcolo integrale in più dimensioni; i Capitoli 8–10 aprono l'analisi delle *serie numeriche, di potenze e di Fourier*.]
