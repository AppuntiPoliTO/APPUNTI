#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Stato di tensione in torsione pura

In una trave a sezione circolare piena soggetta a puro momento torcente $M_t$, ogni punto della sezione trasversale sperimenta uno stato di *taglio puro*, caratterizzato da tensioni normali nulle e da una sola componente tangenziale proporzionale alla distanza radiale dall'asse della trave. L'autoproblema delle tensioni consente di determinare le tensioni e le direzioni principali nei punti più sollecitati sul contorno esterno.

=== Esempio: trave circolare in torsione pura

Consideriamo una trave a sezione circolare piena di diametro $D = 35 "mm"$ soggetta a un momento torcente $M_t = 253 "N" dot "m"$ diretto lungo l'asse $x$. La tensione tangenziale massima si raggiunge sulla circonferenza esterna e vale:

$ tau_"max" = (16 M_t) / (pi D^3) = (16 dot 253 dot 10^3) / (pi dot 35^3) approx 30 "MPa" $

Scegliendo il punto $P$ sul contorno esterno lungo il semiasse positivo $z$ ($y = 0$, $z = D \/ 2$), la tensione tangenziale sulla sezione trasversale agisce in direzione $+y$, per cui $tau_(x y) = tau_(y x) = tau_"max" = 30 "MPa"$ e le restanti componenti sono nulle. Il tensore delle tensioni in $P$ (espresso in $"MPa"$) è:

$ bold(sigma) = mat(0, 30, 0; 30, 0, 0; 0, 0, 0) "MPa" $

Le tensioni principali si ricavano imponendo l'annullamento del determinante caratteristico:

$ det (bold(sigma) - sigma_p bold(I)) = det mat(-sigma_p, 30, 0; 30, -sigma_p, 0; 0, 0, -sigma_p) = -sigma_p (sigma_p^2 - 30^2) = 0 $

Ordinando le radici secondo la convenzione $sigma_1 gt.eq sigma_2 gt.eq sigma_3$, si ottengono le tre tensioni principali:

$ sigma_1 = 30 "MPa", quad sigma_2 = 0 "MPa", quad sigma_3 = -30 "MPa" $

Le direzioni principali si determinano risolvendo il sistema omogeneo $(bold(sigma) - sigma_i bold(I)) bold(p)_i = bold(0)$ per ciascun autovalore e normalizzando i vettori trovati:

- per $sigma_1 = 30 "MPa"$ il sistema fornisce $-30 p_x + 30 p_y = 0$ e $-30 p_z = 0$, ossia $p_x = p_y$ e $p_z = 0$, da cui $bold(p)_1 = 1 \/ sqrt(2) vec(1, 1, 0)$ (direzione ruotata di $+45 degree$ attorno a $z$);
- per $sigma_2 = 0 "MPa"$ si ottiene $30 p_y = 0$ e $30 p_x = 0$ con $p_z$ arbitrario, da cui $bold(p)_2 = vec(0, 0, 1)$ (parallela all'asse $z$);
- per $sigma_3 = -30 "MPa"$ il sistema fornisce $30 p_x + 30 p_y = 0$ e $30 p_z = 0$, ossia $p_x = -p_y$ e $p_z = 0$, da cui $bold(p)_3 = 1 \/ sqrt(2) vec(1, -1, 0)$ (direzione ruotata di $-45 degree$ attorno a $z$).

#nota[
  In torsione pura lo stato di taglio puro sulle facce ortogonali all'asse della trave equivale a uno stato biassiale di trazione e compressione di uguale intensità ($sigma_1 = -sigma_3 = tau_"max"$) agente su giaciture inclinate di $plus.minus 45 degree$ rispetto all'asse $x$.
]

== Tensore sferico e tensore deviatorico

Per separare gli effetti dello stato di tensione sulla variazione di volume da quelli sulla variazione di forma del continuo, il tensore delle tensioni $bold(sigma)$ si scompone nella somma di due contributi:

$ bold(sigma) = bold(sigma)_S + bold(sigma)_D $

dove $bold(sigma)_S$ è il *tensore sferico* (o *idrostatico*) e $bold(sigma)_D$ è il *tensore deviatorico* (o *di distorsione*). La scomposizione si basa sulla *tensione media* $sigma_m$, proporzionale al primo invariante $I_1$ dello stato di tensione e quindi invariante per rotazione del sistema di riferimento:

$ sigma_m = I_1 / 3 = (sigma_(x x) + sigma_(y y) + sigma_(z z)) / 3 = (sigma_1 + sigma_2 + sigma_3) / 3 $

Il tensore sferico ha forma diagonale con tutte le componenti sulla diagonale uguali a $sigma_m$, identica sia nel riferimento cartesiano $x y z$ sia nel riferimento principale $1 2 3$:

$ bold(sigma)_S = mat(sigma_m, 0, 0; 0, sigma_m, 0; 0, 0, sigma_m) = sigma_m bold(I) $

Per differenza, il tensore deviatorico nel riferimento cartesiano $x y z$ e nel riferimento principale $1 2 3$ si scrive rispettivamente:

$ bold(sigma)_(D, x y z) = mat(sigma_(x x) - sigma_m, tau_(x y), tau_(x z); tau_(x y), sigma_(y y) - sigma_m, tau_(y z); tau_(x z), tau_(y z), sigma_(z z) - sigma_m), quad bold(sigma)_(D, 1 2 3) = mat(sigma_1 - sigma_m, 0, 0; 0, sigma_2 - sigma_m, 0; 0, 0, sigma_3 - sigma_m) $

Poiché la sottrazione di un multiplo della matrice identità non altera gli autovettori, il tensore deviatorico possiede le stesse direzioni principali di $bold(sigma)$ e ha primo invariante identicamente nullo ($I'_1 = op("tr") (bold(sigma)_D) = 0$).

Indichiamo con $I'_2$ il *secondo invariante del tensore deviatorico*. Calcolandolo nel riferimento principale a partire da $I_2 = sigma_1 sigma_2 + sigma_2 sigma_3 + sigma_1 sigma_3$ e ricordando che $sigma_1 + sigma_2 + sigma_3 = 3 sigma_m$, si ottiene:

$
  I'_2 &= (sigma_1 - sigma_m) (sigma_2 - sigma_m) + (sigma_2 - sigma_m) (sigma_3 - sigma_m) + (sigma_1 - sigma_m) (sigma_3 - sigma_m) \
  &= I_2 - 3 sigma_m^2 = - ((sigma_1 - sigma_2)^2 + (sigma_2 - sigma_3)^2 + (sigma_1 - sigma_3)^2) / 6
$

_Nota: $I'_2$ è sempre minore o uguale a zero e si annulla soltanto in uno stato tensionale puramente idrostatico ($sigma_1 = sigma_2 = sigma_3 = sigma_m$), in cui il tensore deviatorico è nullo._

== Piani e tensioni ottaedriche

I *piani ottaedrici* sono gli otto piani passanti per il punto $P$ le cui normali formano angoli uguali con i tre assi principali $p_1, p_2, p_3$, ossia hanno coseni direttori uguali in valore assoluto.

#grid(
  columns: (1.15fr, 0.85fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Nel riferimento principale $p_1 p_2 p_3$, le otto giaciture ottaedriche definiscono le facce di un ottaedro regolare i cui vertici giacciono sugli assi principali. Considerando la faccia nel primo ottante, la normale unitaria che individua il piano ottaedrico è:

    $ bold(n) = vec(1 \/ sqrt(3), 1 \/ sqrt(3), 1 \/ sqrt(3)) $
  ],
  [
    #fig-safe(image("../../figs/materiale-c9-p2-01.jpg")) /* figura materiale-c9-p2-01, pagina 15: Ottaedro regolare centrato nell'origine del riferimento principale con assi $p_1$, $p_2$,  */
  ],
)

Applicando le relazioni per la proiezione del vettore tensione $bold(t) = bold(sigma) bold(n)$, la componente normale sul piano ottaedrico, detta *tensione normale ottaedrica* (o *idrostatica*) $sigma_"ott"$, coincide con la tensione media:

$ sigma_"ott" = bold(n)^T bold(t) = bold(n)^T bold(sigma) bold(n) = (sigma_1 + sigma_2 + sigma_3) / 3 = sigma_m = I_1 / 3 $

La tensione $sigma_"ott"$ è direttamente legata al tensore sferico $bold(sigma)_S$ e rappresenta la quota dello stato tensionale che produce una *variazione di volume* dell'elemento materiale senza modificarne la forma.

La componente tangenziale giacente sul piano ottaedrico, detta *tensione tangenziale ottaedrica* $tau_"ott"$, si ricava dal teorema di Pitagora a partire dal modulo quadro del vettore tensione $bold(t)^T bold(t) = bold(n)^T bold(sigma)^T bold(sigma) bold(n) = (sigma_1^2 + sigma_2^2 + sigma_3^2) / 3$:

$
  tau_"ott" &= sqrt(bold(t)^T bold(t) - sigma_"ott"^2) = sqrt((sigma_1^2 + sigma_2^2 + sigma_3^2) / 3 - ((sigma_1 + sigma_2 + sigma_3) / 3)^2) \
  &= 1 / 3 sqrt((sigma_1 - sigma_2)^2 + (sigma_2 - sigma_3)^2 + (sigma_1 - sigma_3)^2) = sqrt(- 2 / 3 I'_2)
$

La tensione $tau_"ott"$ è proporzionale alla radice del secondo invariante del tensore deviatorico $bold(sigma)_D$ e rappresenta la quota dello stato tensionale responsabile della *distorsione* (variazione di forma) dell'elemento.

#nota[
  L'espressione di $tau_"ott"$ in funzione delle differenze tra le tensioni principali misura direttamente l'energia di distorsione elastica e costituisce la base del *criterio di cedimento statico di von Mises* (o della $tau_"ott"$) per i materiali duttili.
]
