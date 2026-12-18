#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Materiali conduttori ed effetto pelle

I *materiali conduttori* realizzano gli avvolgimenti delle macchine elettriche: hanno bassa resistività $rho$, sono amagnetici ($mu_r approx 1$) e ottimi conduttori termici. Il riferimento è il *rame* ($rho = 17 dot 10^(-9) "Ω·m"$ a $20 degree "C"$, densità $gamma = 8900 "kg" \/ "m"^3$), affiancato dall'*alluminio* ($rho = 28 dot 10^(-9) "Ω·m"$, $gamma = 2700 "kg" \/ "m"^3$) quando il costo o il peso prevalgono sull'ingombro: a parità di lunghezza e perdite, l'alluminio richiede sezione quasi doppia ma pesa circa la metà.

In #ipotesi[corrente continua con densità uniforme sulla sezione $S$], la resistenza di un conduttore lungo $l$ è $R = rho l \/ S$. Nel campo operativo $rho$ cresce linearmente con la temperatura $theta$ ($+0.43 % \/ degree "C"$ per il rame, $+0.42 % \/ degree "C"$ per l'alluminio); per il rame vale:
$ rho_2 / rho_1 = (234.5 + theta_2) / (234.5 + theta_1) $
con temperatura critica $-234.5 degree "C"$ ($-230 degree "C"$ per l'alluminio). Dalla misura di resistenza in DC si stima quindi la temperatura dell'avvolgimento: $theta_2 = (R_2 \/ R_1) (theta_1 + 234.5) - 234.5$.

Con la *densità di corrente* $delta = I \/ S$ (tipicamente $2 div 10 "A" \/ "mm"^2$), le perdite Joule e le *perdite Joule specifiche* per unità di massa risultano:
$ P_j = R I^2 = rho delta^2 V, quad P_(j, "sp") = P_j / M = (rho delta^2) / gamma $
dove $V$ è il volume e $M = gamma V$ la massa. Poiché $rho$ cresce con $theta$, il riscaldamento ha reazione positiva e impone un'adeguata estrazione del calore.

In corrente alternata la densità di corrente non è uniforme per l'*effetto pelle*: il campo magnetico alternato interno conferisce agli strati interni un'induttanza maggiore rispetto alla periferia. All'aumentare della frequenza cresce l'impedenza interna e la corrente si addensa verso il bordo del conduttore, riducendo la sezione utile e generando perdite addizionali ($R_"add"$). Il fenomeno è rilevante alle alte frequenze (dove si usano nastri sottili o *filo Litz*) e nei conduttori di grande sezione, come le *linee elettriche di trasmissione dell'energia*.

== Materiali isolanti e classi termiche

I *materiali isolanti* separano elettricamente gli avvolgimenti dal nucleo ferromagnetico, dalla carcassa e tra spire distinte. Sono amagnetici, hanno resistività elevatissima ($10^9 div 10^(19) "Ω·m"$), perdite dielettriche trascurabili alle frequenze delle macchine e pessima conducibilità termica. La prestazione elettrica è definita dalla *rigidità dielettrica*, ossia il massimo campo elettrico sopportabile prima della scarica (da $2 div 3 "kV" \/ "mm"$ in aria secca a $50 div 100 "kV" \/ "mm"$ nella mica).

#figrid(
  [
    Gli isolanti rappresentano il primo limite termico delle macchine elettriche. Le *classi di isolamento* (CEI EN 62114) li distinguono in base alla *capacità di resistere alla temperatura* massima di esercizio (Y $90 degree "C"$, A $105 degree "C"$, E $120 degree "C"$, B $130 degree "C"$, F $155 degree "C"$, H $180 degree "C"$, fino a $250 degree "C"$). Un isolante garantisce le sue prestazioni per $20000 "h"$ #ipotesi[se non supera mai la sua temperatura di classe] (criteri convenzionali di fine vita: perdita del $10%$ di materiale organico, dimezzamento della resistenza a flessione o della rigidità dielettrica). Secondo la *legge di invecchiamento*, un aumento di circa $10 degree "C"$ dimezza la vita utile attesa (e una riduzione di $10 degree "C"$ la raddoppia).
  ],
  [
    #include "../../figs/sorgenti-c2-p2-01.typ" /* figura sorgenti-c2-p2-01, pagina 24: Grafico semilogaritmico qualitativo della legge di invecchiamento degli isolanti: asse ori */
  ],
)

#nota-esame(titolo: "Quiz d'esame")[
  - *17.* In presenza del fenomeno dell'effetto pelle: → _La corrente si addensa sul bordo all'aumentare della frequenza_;
  - *18.* Qualitativamente, secondo la legge di invecchiamento di un isolante, un aumento di circa $10 degree "C"$ può diminuire la vita utile: → _Della metà_.
]
