#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Costruzione diretta dei cerchi di Mohr

I *cerchi di Mohr* rappresentano nel piano $sigma tau$ lo stato di tensione, in generale tridimensionale, in un punto $P$ del continuo. Quando sono #ipotesi[note le tre direzioni principali] $p_1, p_2, p_3$ e le relative tensioni principali ordinate $sigma_1 gt.eq sigma_2 gt.eq sigma_3$, il diagramma si traccia per *costruzione diretta*.

Consideriamo una giacitura del fascio incardinato sulla direzione principale $p_3$, con normale $bold(n)$ inclinata di $alpha$ rispetto a $p_1$, e isoliamo il prisma elementare di lati $dif l_1 = dif l sin alpha$, $dif l_2 = dif l cos alpha$ e profondità $dif l_3$. Imponendo l'equilibrio alla traslazione in direzione parallela e perpendicolare a $bold(n)$ e semplificando $dif l dif l_3$, si ricavano le componenti normale $sigma$ e tangenziale $tau$ sulla giacitura inclinata:

$
  sigma &= sigma_1 cos^2 alpha + sigma_2 sin^2 alpha \
  tau &= (sigma_1 - sigma_2) sin alpha cos alpha
$

Applicando le formule di duplicazione si ottiene la forma parametrica:

$
  sigma - (sigma_1 + sigma_2) / 2 &= (sigma_1 - sigma_2) / 2 cos 2 alpha \
  tau &= (sigma_1 - sigma_2) / 2 sin 2 alpha
$

Quadrando e sommando membro a membro si elimina $alpha$ e si ottiene l'equazione di una circonferenza nel piano $sigma tau$:

$ (sigma - (sigma_1 + sigma_2) / 2)^2 + tau^2 = ((sigma_1 - sigma_2) / 2)^2 $

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    La circonferenza ha centro $C = ((sigma_1 + sigma_2) \/ 2, 0)$ e raggio $r = (sigma_1 - sigma_2) \/ 2$, e interseca l'asse $sigma$ nelle tensioni principali $sigma_1$ e $sigma_2$. Alla rotazione fisica $alpha$ della giacitura attorno a $p_3$ corrisponde sul cerchio un angolo al centro doppio pari a $2 alpha$.
  ],
  [
    #fig-safe(image("../../figs/materiale-c9-p3-01.jpg")) /* figura materiale-c9-p3-01, pagina 10: Cerchio di Mohr nel piano $sigma tau$ per il fascio attorno a $p_3$, con centro $C$ di asc */
  ],
)

== Stato di tensione triassiale

Ripetendo la costruzione per i fasci incardinati su $p_1$ e $p_2$, si ottengono tre circonferenze tangenti a coppie nei punti $sigma_1, sigma_2, sigma_3$ dell'asse $sigma$.

#fig-safe(image("../../figs/materiale-c9-p3-02.jpg"), caption: [I tre cerchi di Mohr nello stato triassiale: l'area tratteggiata racchiude tutte le coppie $(sigma, tau)$ possibili al variare della giacitura in $P$.]) /* figura materiale-c9-p3-02, pagina 13: Tre semicerchi di Mohr $a$, $b$, $c$ nel piano $sigma tau$ con area tratteggiata compresa  */

L'area tratteggiata tra i tre cerchi è il luogo di tutte le coppie $(sigma, tau)$ possibili per qualsiasi normale $bold(n)$ in $P$. La tensione normale varia in $[sigma_3, sigma_1]$, mentre la tensione tangenziale raggiunge il massimo assoluto sul cerchio più grande (attorno a $p_2$):

$ tau_"max" = (sigma_1 - sigma_3) / 2 $

Il massimo si ha per un angolo al centro di $90 degree$ sul cerchio, cioè su una giacitura inclinata di $45 degree$ rispetto alle direzioni principali $p_1$ e $p_3$.

== Costruzione inversa

Quando le direzioni principali non sono tutte note, i cerchi di Mohr si tracciano per *costruzione inversa* se sono note contemporaneamente #ipotesi[una direzione principale, la relativa tensione principale e le componenti di tensione su due facce ortogonali del fascio attorno a essa].

Sia $z$ la direzione principale nota (priva di tensioni tangenziali sulla relativa faccia), con tensione principale $sigma_(p 1) = sigma_(z z)$, e siano note $sigma_(x x)$, $sigma_(y y)$ e $tau_(x y) = tau_(y x)$ sulle facce ortogonali a $x$ e $y$. Il tensore delle tensioni nel riferimento $x y z$ è:

$ bold(sigma) = mat(sigma_(x x), tau_(y x), 0; tau_(x y), sigma_(y y), 0; 0, 0, sigma_(z z)) $

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Fissato il verso positivo di $alpha$ attorno a $z$ con la regola della mano destra, si posizionano nel piano $sigma tau$ i punti delle facce $x$ e $y$: se $tau_(i j)$ genera una coppia concorde con $alpha$, il punto sta nel *semipiano negativo* ($tau < 0$); se discorde, nel *semipiano positivo* ($tau > 0$).
  ],
  [
    #fig-safe(image("../../figs/materiale-c9-p3-03.jpg")) /* figura materiale-c9-p3-03, pagina 16: Cubetto elementare con terna $x y z$, rotazione positiva $alpha$ attorno a $z$ e tensioni  */
  ],
)

I due punti individuano un diametro del cerchio nel piano $x y$, con centro $sigma_C = (sigma_(x x) + sigma_(y y)) \/ 2$ sull'asse $sigma$ e raggio $r$. Le intersezioni con l'asse $sigma$ forniscono le altre due tensioni principali:

$ sigma_(p 2), sigma_(p 3) = sigma_C plus.minus r = (sigma_(x x) + sigma_(y y)) / 2 plus.minus sqrt(((sigma_(x x) - sigma_(y y)) / 2)^2 + tau_(x y)^2) $

L'angolo $alpha$ tra l'asse $x$ e la direzione principale di $sigma_(p 2)$ si ricava dalla geometria del cerchio:

$ |tan 2 alpha| = abs((2 tau_(x y)) / (sigma_(x x) - sigma_(y y))) $

Il segno di $alpha$ coincide con il verso di percorrenza sul cerchio dal punto della faccia $x$ a $sigma_(p 2)$. Includendo $sigma_(z z)$, si tracciano i due cerchi rimanenti e si riordinano le tensioni principali in modo che $sigma_1 gt.eq sigma_2 gt.eq sigma_3$.

#nota-metodo(titolo: "Procedura — Cerchio di Mohr dalla costruzione inversa")[
  + Individuare la direzione principale nota (faccia senza tensioni tangenziali, ad esempio $z$) e annotare $sigma_(p 1) = sigma_(z z)$.
  + Fissare $alpha$ attorno a $z$ con la regola della mano destra e riportare i punti delle facce $x$ e $y$ ($tau < 0$ se concorde con $alpha$, $tau > 0$ se discorde).
  + Congiungere i due punti per trovare il centro $sigma_C$ sull'asse $sigma$ e calcolare il raggio $r$.
  + Ricavare $sigma_(p 2), sigma_(p 3) = sigma_C plus.minus r$ e l'inclinazione $alpha$ da $|tan 2 alpha|$, con segno letto dal verso sul cerchio.
  + Riordinare $sigma_1 gt.eq sigma_2 gt.eq sigma_3$ e tracciare i tre cerchi per determinare $tau_"max" = (sigma_1 - sigma_3) \/ 2$.
]

== Stati di tensione notevoli

Applicando la costruzione inversa ai casi più frequenti nelle strutture si ottengono subito le tensioni principali:

- *stato monoassiale* (sola $sigma_(x x) > 0$): $sigma_1 = sigma_(x x)$, $sigma_2 = sigma_3 = 0$; due cerchi coincidono e il terzo degenera nell'origine;
- *taglio puro* (torsione, sola $tau_(x y) = tau_(y x) != 0$): $sigma_1 = |tau_(x y)|$, $sigma_2 = 0$, $sigma_3 = -|tau_(x y)|$; il cerchio esterno è centrato nell'origine con raggio $|tau_(x y)|$;
- *flesso-trazione e torsione* (superficie esterna con $sigma_(x x) = sigma_n + sigma_f = sigma$, $tau_(x z) = tau$, $sigma_(y y) = 0$): $sigma_2 = 0$ e le altre due tensioni principali valgono
  $ sigma_1, sigma_3 = sigma / 2 plus.minus sqrt((sigma / 2)^2 + tau^2) $
- *stato di tensione piana* (piastra sottile con $sigma_(z z) = tau_(x z) = tau_(y z) = 0$): una tensione principale è nulla lungo $z$ e le due nel piano $x y$ seguono la formula generale della costruzione inversa.

#fig-safe(include "../../figs/materiale-c9-p3-04.typ", max-h: 4.5cm, caption: [Cerchi di Mohr per due stati notevoli d'esame: (a) flesso-torsione ($sigma_1 > 0$, $sigma_2 = 0$, $sigma_3 < 0$) e (b) stato piano con $sigma_1, sigma_2 > 0$ concordi ($sigma_3 = 0$).])

#nota-attenzione(titolo: "Attenzione — Terza tensione principale negli stati piani")[
  In uno stato di tensione piana occorre includere sempre $sigma_(z z) = 0$ nell'ordinamento $sigma_1 gt.eq sigma_2 gt.eq sigma_3$: se le due tensioni principali nel piano $x y$ hanno lo stesso segno, il cerchio più grande che fissa $tau_"max"$ è definito da $sigma_(z z) = 0$ e dalla massima tensione principale in modulo, non dal cerchio nel piano $x y$.
]
