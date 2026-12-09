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
    #include "../../figs/p2-fig01.typ" /* figura materiale-c6-p2-01, pagina 3: Mostrare il provino prismatico indeformato (linea continua, lunghezza $l$ e larghezza $a$) */
  ],
)

Se la forza $P$ cresce lentamente da zero al valore finale (_carico statico_, privo di effetti dinamici), il lavoro di deformazione corrisponde all'area sottesa alla retta nel piano $P$--$Delta l$, cioè $L = (1 \/ 2) P Delta l = (P^2 l) \/ (2 E A)$. Introducendo il volume $V = A l$ della trave, il *lavoro specifico di deformazione* (per unità di volume) risulta:

$ L_V = L / V = 1 / 2 sigma_(x x) epsilon_(x x) = (sigma_(x x)^2) / (2 E) = 1 / 2 E epsilon_(x x)^2 $

== Deformazioni termiche

In una trave non vincolata soggetta a una variazione di temperatura uniforme $Delta T$ rispetto alla temperatura ambiente, l'allungamento è proporzionale a $Delta T$ e alla lunghezza iniziale secondo $Delta l_T = alpha l Delta T$. La *deformazione termica* vale quindi $epsilon_T = alpha Delta T$, dove il *coefficiente di dilatazione termica* $alpha$ (in $degree "C"^(-1)$) dipende dal materiale: vale circa $11.7 dot 10^(-6)$ per gli acciai, $23.5 dot 10^(-6)$ per le leghe di alluminio, $9.0 dot 10^(-6)$ per le leghe di titanio, $16.9 dot 10^(-6)$ per le leghe di rame e $166 dot 10^(-6)$ per il poliestere.

Quando una barra è soggetta contemporaneamente a un carico assiale $P$ e a una variazione termica uniforme $Delta T$, per sovrapposizione degli effetti la deformazione e l'allungamento complessivi sono la somma dei contributi meccanico e termico:

$ epsilon = epsilon_"mec" + epsilon_T = sigma / E + alpha Delta T quad arrow.r.double quad Delta l = (P l) / (E A) + alpha l Delta T $

== Materiali strutturali

I materiali impiegati nella progettazione meccanica si distinguono in materiali metallici, generalmente _omogenei_ (proprietà uguali in tutti i punti) e _isotropi_ (proprietà uguali in tutte le direzioni), e materiali compositi, spesso anisotropi od ortotropi.

=== Materiali metallici

Le proprietà meccaniche dei metalli sono caratterizzate da *resistenza* (da prova di trazione), *durezza* (resistenza locale misurata al durometro) e *duttilità o tenacità* (energia assorbita prima della rottura, legata all'area sottesa alla curva $sigma$--$epsilon$). Le famiglie principali di interesse strutturale sono:

- *acciai* (leghe $"Fe"$-$"C"$ con $"C" < 2%$): distinti per tenore di carbonio in dolci ($0.15%$--$0.25%$), semiduri ($0.25%$--$0.50%$) e duri ($0.50%$--$0.75%$), e per impiego o lega (da costruzione, da bonifica, da cementazione, per molle); tra i legati spiccano gli *inossidabili* ($"Cr"$-$"Mo"$), protetti dalla corrosione da uno strato passivante di ossido di cromo e suddivisi in austenitici (più resistenti a corrosione) e martensitici (più altoresistenziali). Secondo la designazione europea *UNI EN 10027*, le sigle ricorrenti distinguono gli acciai non legati al carbonio (es. `C40`, con tenore di carbonio $approx 0.40%$), gli acciai da costruzione (es. `S235`, `S355`, dove il numero indica $R_p$ minimo in $"MPa"$) e gli acciai legati da bonifica (es. `34CrMo4`);
- *ghise* (leghe $"Fe"$-$"C"$ con $2.1% < "C" < 4.6%$): grigie, sferoidali, bianche e malleabili, con comportamento fragile privo di snervamento netto;
- *leghe di alluminio*: leghe $"Al"$-$"Cu"$ (Avional, Duralluminio) e $"Al"$-$"Zn"$ (Ergal), impiegate in ambito aeronautico e veicolistico per il favorevole rapporto resistenza/peso dopo bonifica;
- *leghe di titanio e magnesio*: il titanio unisce eccellente resistenza, biocompatibilità, amagneticità e massa inferiore del $40%$ rispetto all'acciaio; il magnesio ha la densità più bassa tra i metalli strutturali ($1.8 thin "g/cm"^3$), con buona lavorabilità e saldabilità.

#table(
  columns: (1.7fr, 0.9fr, 0.55fr, 0.85fr, 1.05fr, 1.05fr),
  align: (left, center, center, center, center, center),
  [*Materiale*], [$E$ [$"MPa"$]], [$nu$], [$rho$ [$"kg/m"^3$]], [$R_m$ [$"MPa"$]], [$R_p$ [$"MPa"$]],
  [Acciai da costruzione], [$2.1 dot 10^5$], [$0.30$], [$7800$], [$360$--$510$], [$235$--$350$],
  [Acciai da bonifica / inox], [$2.1 dot 10^5$], [$0.30$], [$7800$], [$500$--$1200$], [$350$--$900$],
  [Acciai per molle], [$2.1 dot 10^5$], [$0.30$], [$7800$], [$1200$--$1800$], [$900$--$1300$],
  [Ghise], [$1.6 dot 10^5$], [$0.30$], [$7000$], [$350$--$500$], [---],
  [Leghe $"Al"$-$"Cu"$ / $"Al"$-$"Zn"$], [$7.2 dot 10^4$], [$0.34$], [$2500$], [$400$--$700$], [$250$--$500$],
  [Leghe di magnesio], [$4.6 dot 10^4$], [$0.34$], [$1800$], [$200$--$300$], [$160$--$250$],
  [Leghe $"Cu"$-$"Sn"$ (bronzi)], [$1.1 dot 10^5$], [$0.30$], [$8000$], [$300$--$400$], [$150$--$200$],
  [Leghe di titanio], [$1.1 dot 10^5$], [$0.34$], [$4500$], [$600$--$1200$], [$400$--$800$],
)

=== Materiali compositi

Un *materiale composito* combina due o più costituenti insolubili: una *matrice* e delle *cariche* di rinforzo (tipicamente fibre). Si classificano in base alla matrice in compositi a matrice polimerica (PMC, alte proprietà specifiche), metallica (MMC, resistenza ad alta temperatura) e ceramica (CMC, maggiore tenacità); le matrici polimeriche si distinguono a loro volta in *termoindurenti* (come le epossidiche, usate in aeronautica) e *termoplastiche* (Nylon, PEEK, PEI, PPS). In base alla forma delle cariche si ottengono compositi isotropi (particelle sferiche), isotropi nel piano (a piattello) oppure _ortotropi_ (fibre corte o lunghe, unidirezionali o laminati). Le fibre più diffuse sono:

- *vetro*: buona resistenza ($2$--$5 "GPa"$) e tenacità, basso costo, modulo elastico contenuto ($70$--$80 "GPa"$), densità $2.5$--$2.8 thin "g/cm"^3$;
- *carbonio*: elevata resistenza ($3.1$--$4.5 "GPa"$) e altissimo modulo elastico ($220$--$800 "GPa"$), bassa densità ($1.7$--$2.1 thin "g/cm"^3$), costo elevato e bassa tenacità;
- *aramidiche* (Kevlar, Nomex): buona resistenza ($3.0$--$4.5 "GPa"$), alta tenacità, modulo intermedio ($130$--$150 "GPa"$), densità inferiore a $1.5 thin "g/cm"^3$.

Le proprietà del manufatto decrescono al crescere della frazione di matrice; per un composito a fibre unidirezionali con frazione volumetrica di fibra $phi$, il modulo elastico longitudinale è dato dalla regola delle miscele:

$ E = E_f phi + E_m (1 - phi) $
