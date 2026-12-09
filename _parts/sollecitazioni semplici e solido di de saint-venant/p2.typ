#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Legame elastico lineare e lavoro di deformazione

Nell'ipotesi di #ipotesi[piccoli allungamenti e comportamento lineare elastico], la maggior parte dei materiali soddisfa la *legge di Hooke*, che stabilisce una proporzionalità diretta tra tensione e deformazione normale:

$ sigma_(x x) = E epsilon_(x x) $

La costante fisica $E$, determinata sperimentalmente, è il *modulo di elasticità normale* (o *modulo di Young*) e ha le dimensioni di una tensione ($"N/mm"^2 = "MPa"$), poiché $epsilon_(x x)$ è adimensionale. Sostituendo $sigma_(x x) = P \/ A$ ed $epsilon_(x x) = Delta l \/ l$ per una trave di sezione $A$ e lunghezza $l$ soggetta a forza assiale $P$, si ricavano l'allungamento assoluto e la relazione forza-spostamento:

$ Delta l = (P l) / (E A) quad arrow.r.double quad P = (E A) / l Delta l $

dove il rapporto $E A \/ l$ definisce la *rigidezza assiale* della trave.

#figrid(
  [
    Sperimentalmente, all'allungamento longitudinale si accompagna una contrazione trasversale proporzionale, descritta dalla deformazione:
    $ epsilon_(y y) = -(Delta a) / a = -nu epsilon_(x x) = -nu / E sigma_(x x) $
    La costante adimensionale $nu$ è il *coefficiente di Poisson*, compreso tra $0.25$ e $0.35$ per i materiali metallici.
  ],
  [
    #include "../../figs/sollecitazioni-semplici-e-solido-di-de-saint-venant/sollecitazioni-semplici-e-solido-di-de-saint-venant-fig03.typ" /* figura materiale-c6-p2-01, pagina 3: Mostrare il provino prismatico indeformato (linea continua, lunghezza $l$ e larghezza $a$) */
  ],
)

Se la forza $P$ cresce lentamente da zero al valore finale (_carico statico_, privo di effetti dinamici), il lavoro di deformazione corrisponde all'area sottesa alla retta nel piano $P$--$Delta l$, cioè $L = (1 \/ 2) P Delta l = (P^2 l) \/ (2 E A)$. Introducendo il volume $V = A l$ della trave, il *lavoro specifico di deformazione* (per unità di volume) risulta:

$ L_V = L / V = 1 / 2 sigma_(x x) epsilon_(x x) = (sigma_(x x)^2) / (2 E) = 1 / 2 E epsilon_(x x)^2 $

== Deformazioni termiche

In una trave non vincolata soggetta a una variazione di temperatura uniforme $Delta T$ rispetto alla temperatura ambiente, l'allungamento è proporzionale a $Delta T$ e alla lunghezza iniziale secondo $Delta l_T = alpha l Delta T$. La *deformazione termica* vale quindi $epsilon_T = alpha Delta T$, dove il *coefficiente di dilatazione termica* $alpha$ (in $degree "C"^(-1)$) dipende dal materiale: vale circa $11.7 dot 10^(-6)$ per gli acciai, $23.5 dot 10^(-6)$ per le leghe di alluminio, $9.0 dot 10^(-6)$ per le leghe di titanio, $16.9 dot 10^(-6)$ per le leghe di rame e $166 dot 10^(-6)$ per il poliestere.

Quando una barra è soggetta contemporaneamente a un carico assiale $P$ e a una variazione termica uniforme $Delta T$, per sovrapposizione degli effetti la deformazione e l'allungamento complessivi sono la somma dei contributi meccanico e termico:

$ epsilon = epsilon_"mec" + epsilon_T = sigma / E + alpha Delta T quad arrow.r.double quad Delta l = (P l) / (E A) + alpha l Delta T $

