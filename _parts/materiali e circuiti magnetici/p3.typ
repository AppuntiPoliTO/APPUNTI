#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Elettromagnete con traferro e legge di Hopkinson

Per ottenere induzioni elevate ($0.2 div 2 "T"$) senza correnti eccessive si usa un *elettromagnete*: un nucleo ferromagnetico ($mu_r >> 1$) convoglia come *tubo di flusso* il campo prodotto da una bobina di $N$ spire percorsa da corrente $I$. Nelle macchine rotanti il nucleo è interrotto da un *traferro* in aria per consentire la rotazione. Poiché $mu_"Fe" \/ mu_0$ è finito ($10^2 div 10^4$), al *flusso principale* $Phi_p$ nel nucleo si affianca un *flusso disperso* $Phi_d$ richiuso in aria.

#figrid(
  [
    Dividiamo il nucleo in tratti a sezione costante ($S_f, l_f$ nel ferro; $S_t, l_t$ al traferro) #ipotesi[assumendo $H$ uniforme e ortogonale alla sezione]. Per la legge di Ampère lungo la linea media:
    $ N I = H_f l_f + H_t l_t $
    dove $N I$ è la *forza magnetomotrice* (f.m.m., in ampere-spire), somma della *caduta nel ferro* $H_f l_f$ e *al traferro* $H_t l_t$.
  ],
  [
    #include "../../figs/sorgenti-c2-p3-01.typ" /* figura sorgenti-c2-p3-01, pagina 13: A sinistra: schema dell'elettromagnete con nucleo ferromagnetico a C dotato di traferro, l */
  ],
)

Con $H = B \/ mu$ e $B = Phi \/ S$ si ottiene la *legge di Hopkinson*:
$ N I = (l_f / (mu_f S_f) + l_t / (mu_0 S_t)) Phi = (cal(R)_f + cal(R)_t) Phi = cal(R)_"eq" Phi $
dove $cal(R) = l \/ (mu S)$ (in $"H"^(-1)$) è la *riluttanza magnetica* di un tubo di flusso a sezione costante: è *inversamente proporzionale alla permeabilità* $mu$ e, nel ferro, *dipende dall'induzione* $B$ tramite $mu = mu (B)$. A sezione variabile $S (l)$ si ha $cal(R) = integral_l dif l \/ (mu S (l))$.

Il circuito magnetico equivale così a una rete elettrica risolvibile con Kirchhoff ($sum Phi = 0$ ai nodi; $sum_k N_k I_k = sum_"tratti" cal(R)_"tratto" Phi_"tratto"$ alle maglie):

#table(
  columns: (1fr, 1fr),
  [*Circuito elettrico*], [*Circuito magnetico*],
  [Tensione $V$ ($"V"$)], [Forza magnetomotrice $N I$ ($"A"$ o ampere-spire)],
  [Corrente $I$ ($"A"$)], [Flusso magnetico $Phi$ ($"Wb"$)],
  [Resistenza $R = l \/ (sigma S)$ ($"Ω"$)], [Riluttanza magnetica $cal(R) = l \/ (mu S)$ ($"H"^(-1)$)],
  [Densità di corrente $J$ ($"A" \/ "m"^2$)], [Induzione magnetica $B$ ($"T"$ o $"Wb" \/ "m"^2$)],
  [Conducibilità elettrica $sigma$ ($"S" \/ "m"$)], [Permeabilità magnetica $mu$ ($"H" \/ "m"$)],
)

Rispetto alle reti elettriche lineari, la dipendenza $mu (B)$ rende il circuito *non lineare* (richiedendo soluzione *iterativa* o grafica) e il modesto rapporto $mu_"Fe" \/ mu_0 approx 10^2 div 10^3$ (contro $sigma_"cond" \/ sigma_"isol" approx 10^(12) div 10^(19)$) rende i *flussi dispersi* non sempre trascurabili.

== Caratteristica di eccitazione e saturazione

Data la non linearità di $mu_f (B)$, la *caratteristica di eccitazione* $Phi (N I)$ si costruisce *a ritroso*: fissato $Phi$, si calcolano $B_t = Phi \/ S_t approx B_f = Phi \/ S_f$ #ipotesi[trascurando dispersioni e allargamento al traferro], si ricavano $H_t = B_t \/ mu_0$ e $H_f = H_f (B_f)$ dalla curva del lamierino, e infine $N I = H_f l_f + H_t l_t$.

#figrid(
  [
    Prima della saturazione $mu_f >> mu_0$: $cal(R)_f << cal(R)_t$ e la f.m.m. cade quasi tutta al traferro ($N I approx H_t l_t = cal(R)_t Phi$), lungo la *retta di traferro*. Quando il nucleo *satura*, $mu_f (B)$ crolla e *la riluttanza del ferro $cal(R)_f (Phi)$ non è più trascurabile*: crescere di flusso richiede correnti (e perdite Joule) eccessive. Le macchine lavorano quindi al *ginocchio* della curva.
  ],
  [
    #include "../../figs/sorgenti-c2-p3-02.typ" /* figura sorgenti-c2-p3-02, pagina 21: Grafico cartesiano con asse orizzontale $N I$ [A-spire] e asse verticale $Phi$ [Wb]. Retta */
  ],
)

== Autoinduttanza, induttanza di dispersione e mutuo accoppiamento

L'*autoinduttanza* di una bobina di $N$ spire è il rapporto tra flusso concatenato $lambda = N Phi$ e corrente $I$. Per Hopkinson ($Phi = N I \/ cal(R)_"eq"$):
$ L = lambda / I = (N Phi) / I = N^2 / cal(R)_"eq" $
espressa in henry ($"H"$). Su nucleo ferromagnetico $L$ non è costante: in saturazione $cal(R)_f$ cresce e $L$ decresce.

Separando flusso principale $Phi_p$ e disperso $Phi_d$, $lambda = N (Phi_p + Phi_d) = lambda_p + lambda_d$, per cui:
$ L = lambda_p / I + lambda_d / I = N^2 / cal(R)_p + N^2 / cal(R)_d = L_p + L_d $
dove $L_d = N^2 \/ cal(R)_d$ è l'*induttanza di dispersione*. Poiché $Phi_d$ si richiude in aria, $cal(R)_d$ dipende solo da geometria e $mu_0$: $L_d$ è quindi lineare e *indipendente dalla saturazione del nucleo*.

#figrid(
  [
    Nei dispositivi a più avvolgimenti (come il *trasformatore monofase*), solo $Phi_p$ accoppia primario e secondario mentre $Phi_(d 1)$ e $Phi_(d 2)$ si richiudono in aria. La *mutua induttanza* tra due bobine $A$ e $B$ ($i_A = 0$, $i_B != 0$) gode di *reciprocità*:
    $ M = L_(A B) = lambda_(A B) / I_B = (N_A Phi_(A, B)) / I_B = L_(B A) $
  ],
  [
    #include "../../figs/sorgenti-c2-p3-03.typ" /* figura sorgenti-c2-p3-03, pagina 26: Sezione schematica di un trasformatore monofase con nucleo ferromagnetico chiuso: avvolgim */
  ],
)

=== Energia, coenergia magnetica e principio dei lavori virtuali

In un materiale magnetico lineare di permeabilità $mu$, la densità di energia accumulata nel campo vale $w_m = 1 / 2 B H = B^2 / (2 mu) = 1 / 2 mu H^2 quad ["J/m"^3]$. In un circuito magnetico con traferro ($mu_"Fe" >> mu_0$), la gran parte dell'energia risiede nel volume d'aria del traferro; integrando sull'intero circuito con $lambda = L I$ si ritrova:
$ W_m = 1 / 2 (B^2 / mu_"Fe" "Vol"_"Fe" + B^2 / mu_0 "Vol"_"aria") = 1 / 2 lambda I = 1 / 2 L I^2 quad ["J"] $
Nei materiali non lineari si distinguono *energia* $w_m = integral_0^(B_"max") H dif B$ e *coenergia* $w'_m = integral_0^(H_"max") B dif H$ ($w_m != w'_m$). Dal *principio dei lavori virtuali* si ricavano forze e coppie agenti sulle parti mobili del circuito magnetico:
$ F = - (partial W_m) / (partial x) = + (partial W'_m) / (partial x), quad C = - (partial W_m) / (partial theta) = + (partial W'_m) / (partial theta) $

#nota-esame(titolo: "Quiz d'esame")[
  - *20.* L'induttanza di dispersione di una bobina avvolta su un nucleo ferromagnetico percorsa da corrente $I$ è: → _Indipendente dalla saturazione del nucleo_;
  - *22.* Nell'analogia circuiti magnetici–circuiti elettrici sono valide queste analogie: → _Tensione ↔ FMM; Corrente ↔ flusso magnetico_;
  - *24.* In un nucleo magnetico avvolto da bobine e portato a saturazione: → _La riluttanza del ferro non è trascurabile_.
]
