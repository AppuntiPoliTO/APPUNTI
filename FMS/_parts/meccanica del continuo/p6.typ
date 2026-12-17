#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Deformazioni termiche vincolate

Quando un componente strutturale subisce una variazione di temperatura $Delta T$ e le *dilatazioni termiche* sono impedite da vincoli meccanici, insorgono tensioni interne elevate (come nell'_instabilità longitudinale termica_ dei binari ferroviari, evitata inserendo *giunti di dilatazione*).

Per una barra di lunghezza $L$ soggetta a una variazione termica uniforme $Delta T$, con dilatazione assiale impedita ($epsilon_(x x) = 0$) e dilatazioni trasversali libere ($sigma_(y y) = sigma_(z z) = 0$), nell'ipotesi di #ipotesi[materiale isotropo e lineare elastico] la legge di Hooke termoelastica lungo $x$ fornisce la tensione assiale indotta dal vincolo:

$
  epsilon_(x x) = 1 / E [sigma_(x x) - nu (sigma_(y y) + sigma_(z z))] + alpha Delta T = 0 quad ==> quad sigma_(x x) = - E alpha Delta T
$

Ad esempio, in una barra vincolata in acciaio ($E = 2 dot 10^5 "MPa"$, $alpha = 11.7 dot 10^(-6) degree "C"^(-1)$) soggetta a un incremento termico $Delta T = 50 degree "C"$, insorge una tensione di compressione $sigma_(x x) = - E alpha Delta T = -117 "MPa"$.

#domanda-esame(numero: 25)[Stato di deformazione piano e stato di tensione piano: quando si verificano?]
== Stati di tensione e di deformazione piani

Nella pratica ingegneristica assumono particolare rilievo due casi bidimensionali notevoli: lo *stato di tensione piano* e lo *stato di deformazione piano*. In entrambi, per #ipotesi[materiale isotropo e lineare elastico], la legge di Hooke si riduce a relazioni più compatte.

=== Stato di tensione piano

#figrid(
  [
    Nello *stato di tensione piano* le sole componenti di tensione non nulle giacciono nel piano $x y$ ($sigma_(x x) != 0$, $sigma_(y y) != 0$, $tau_(x y) != 0$), mentre tutte le componenti agenti trasversalmente a tale piano sono nulle:

    $
      sigma_(z z) = tau_(x z) = tau_(y z) = 0
    $

    La direzione $z$, normale al piano delle tensioni, risulta quindi una direzione principale a tensione nulla.
  ],
  [
    #include "../../figs/meccanica-del-continuo/materiale-c9-p6-01.typ" /* figura materiale-c9-p6-01: Cubetto elementare in stato di tensione piano */
  ],
)

Imponendo $sigma_(z z) = 0$ nella legge di Hooke nel riferimento $x y z$, le tensioni normali nel piano valgono:

$
  cases(
    sigma_(x x) &= E / (1 - nu^2) (epsilon_(x x) + nu epsilon_(y y)),
    sigma_(y y) &= E / (1 - nu^2) (nu epsilon_(x x) + epsilon_(y y))
  )
$

La tensione tangenziale nel piano è $tau_(x y) = G gamma_(x y) = E \/ (2 (1 + nu)) gamma_(x y)$. In forma inversa, il legame nel piano si scrive:

$
  mat(delim: "{", epsilon_(x x); epsilon_(y y); gamma_(x y))
  = 1 / E mat(delim: "[", 1, -nu, 0; -nu, 1, 0; 0, 0, 2 (1 + nu))
    mat(delim: "{", sigma_(x x); sigma_(y y); tau_(x y))
$

Fuori dal piano si ha $gamma_(x z) = gamma_(y z) = 0$ (poiché $tau_(x z) = tau_(y z) = 0$) e una dilatazione trasversale non nulla dovuta all'effetto di Poisson:

$
  epsilon_(z z) = - nu / E (sigma_(x x) + sigma_(y y))
$

Lo stato di tensione piano si verifica in particolare in due situazioni:
- sulla *superficie libera* di tutti gli elementi strutturali, dove la tensione normale coincide con la pressione atmosferica (o del fluido circostante), trascurabile rispetto alle tensioni nel piano tangente;
- negli *elementi in parete sottile*, anche all'interno del materiale, perché lo stato è piano sulle superfici che delimitano la parete e lo spessore piccolo impedisce a $sigma_(z z)$, $tau_(x z)$ e $tau_(y z)$ di assumere valori significativi.

=== Stato di deformazione piano

Nello *stato di deformazione piano* le condizioni riguardano le deformazioni fuori dal piano $x y$: gli scorrimenti trasversali sono nulli e la dilatazione assiale lungo $z$ è costante, mentre nel piano sono in generale non nulle $epsilon_(x x)$, $epsilon_(y y)$ e $gamma_(x y)$:

$
  gamma_(x z) = gamma_(y z) = 0, quad epsilon_(z z) = K
$

Si parla di _stato di deformazione piano generalizzato_ se $K != 0$, e di _stato di deformazione piano_ vero e proprio se $K = 0$. Dalla terza equazione di Hooke con $epsilon_(z z) = K$ si ricava $sigma_(z z) = K E + nu (sigma_(x x) + sigma_(y y))$, e in forma esplicita rispetto alle deformazioni:

$
  cases(
    sigma_(x x) &= E / ((1 + nu) (1 - 2 nu)) [(1 - nu) epsilon_(x x) + nu (epsilon_(y y) + K)],
    sigma_(y y) &= E / ((1 + nu) (1 - 2 nu)) [(1 - nu) epsilon_(y y) + nu (epsilon_(x x) + K)],
    sigma_(z z) &= E / ((1 + nu) (1 - 2 nu)) [(1 - nu) K + nu (epsilon_(x x) + epsilon_(y y))]
  )
$

Dall'annullarsi di $gamma_(x z)$ e $gamma_(y z)$ segue $tau_(x z) = tau_(y z) = 0$, mentre nel piano resta $tau_(x y) = G gamma_(x y) = E \/ (2 (1 + nu)) gamma_(x y)$.

Lo stato di deformazione piano si verifica nei *solidi assialmente lunghi* (ad esempio nei tubi), in cui le superfici che delimitano un generico tratto assiale devono rimanere piane ($epsilon_(z z) = K$) o sono bloccate ($epsilon_(z z) = 0$) sotto i carichi di lavoro.

#nota[I due stati sono duali rispetto alla direzione $z$: nello stato di tensione piano si ha $sigma_(z z) = 0$ ma $epsilon_(z z) != 0$ per effetto di Poisson; nello stato di deformazione piano si impone $epsilon_(z z) = K$ e nasce di conseguenza una tensione $sigma_(z z) != 0$ necessaria a mantenere tale vincolo cinematico.]
