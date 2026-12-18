#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Caratteristica di smagnetizzazione e retta di carico

I magneti permanenti impiegano materiali ferromagnetici duri (NdFeB, SmCo, ferriti), caratterizzati da elevato *campo coercitivo* $|H_c|$ e permeabilità incrementale $mu_m approx mu_0$. Come generatori di flusso lavorano nel secondo quadrante (*caratteristica di smagnetizzazione*), dove $H_m$ si oppone a $B_m$; nel tratto rettilineo (*plateau*) vale $B_m = B_r + mu_m H_m approx B_r + mu_0 H_m$, con $B_r$ *induzione residua*.

In un circuito con magnete ($S_m$, $l_m$) e traferro ($S_t$, $l_t$), #ipotesi[trascurando la caduta nel ferro ($mu_"fe" >> mu_0$) e i flussi dispersi], la circuitazione ($H_m l_m + H_t l_t = 0$) e la solenoidalità ($B_m S_m = B_t S_t = Phi$) forniscono la *retta di carico*:
$ B_m = - mu_0 H_m (l_m S_t) / (l_t S_m) $
Il punto di lavoro è l'intersezione tra retta di carico e caratteristica del magnete: aumentare la lunghezza del traferro $l_t$ riduce la pendenza in modulo, abbassando l'induzione $B_m$ (e $B_t$) e aumentando $|H_m|$.

== Modello circuitale e dimensionamento

#figrid(
  [
    Sostituendo $H_m = (B_m - B_r) \/ mu_m$, $B_m = Phi \/ S_m$ e $H_t l_t = Phi cal(R)_t$ nella circuitazione, si ottiene il modello circuitale del magnete:
    $ Phi (cal(R)_t + cal(R)_m) = (B_r l_m) / mu_m = F_0 $
    con riluttanza interna $cal(R)_m = l_m \/ (mu_m S_m)$. Il magnete equivale a un generatore di f.m.m. $F_0$ in serie a $cal(R)_m$, con tensione magnetica al traferro $V_(A B) = F_0 - Phi cal(R)_m$.
  ],
  [
    #include "../../figs/sorgenti-c2-p4-01.typ" /* figura sorgenti-c2-p4-01, pagina 10: A sinistra: circuito magnetico chiuso in ferro con permeabilita infinita, magnete permanen */
  ],
)

Con $mu_m approx mu_0$ e #ipotesi[sezione costante ($S_m = S_t$)], si ha $B_t = B_m = B_r l_m \/ (l_m + l_t) < B_r$ (per $B_t > B_r$ serve un *concentratore di flusso* con $S_m > S_t$). Rispetto a un elettromagnete a corrente costante (dove $B_t prop 1 \/ l_t$, per cui raddoppiare $l_t$ dimezza $B_t$ al $50%$), il magnete permanente è *molto meno sensibile a variazioni del traferro* (es. con $l_m = 4 "mm"$ e $l_t$ raddoppiato da $1$ a $2 "mm"$, $B_t$ scende solo all'$83%$). Fissati geometria del traferro ($V_t = S_t l_t$) e induzione $B_t$, il volume del magnete vale:
$ V_m = S_m l_m = (B_t^2 V_t) / (mu_0 |H_m B_m|) $
Operare nel *punto di massimo sfruttamento* (massimo $|B_m H_m|$) minimizza volume e costo del magnete a parità di $B_t$ prodotta.

== Smagnetizzazione irreversibile ed eccitazione nei motori in CC

Con un avvolgimento percorso da corrente $I$ (es. armatura in CC), la circuitazione diventa $H_m l_m + H_t l_t = N I$ e la retta di carico trasla con $N I$:
$ B_m = (mu_0 S_t) / (l_t S_m) (- H_m l_m + N I) $
Il *plateau* lineare è reversibile; se il punto di lavoro esce anche temporaneamente dal plateau oltre il ginocchio — per aumento del traferro, sovraccarico di corrente smagnetizzante ($N I < 0$) o aumento di temperatura (che abbassa $B_r$ e $|H_c|$ avvicinando il ginocchio all'origine) — il magnete subisce una *smagnetizzazione parziale irreversibile*, tornando lungo una retta di ritorno parallela al plateau con residua ridotta $B'_r < B_r$ ($a arrow.r b arrow.r a'$). Una variazione del carico può quindi generare smagnetizzazione permanente, imponendo un limite istantaneo di corrente oltre a quello termico.

#fig-safe(include "../../figs/me-c2-p4-02.typ", caption: [Caratteristica di smagnetizzazione nel II quadrante $B_m (H_m)$: retta di carico a vuoto ($a$), traslazione con $N I < 0$ oltre il ginocchio ($b$) e ciclo di smagnetizzazione irreversibile lungo la retta di ritorno fino a $a'$ ($B'_r < B_r$).])

Rispetto agli avvolgimenti alimentati in CC, l'eccitazione a magneti permanenti offre *maggiore compattezza* e rendimento (assenza di perdite Joule di eccitazione), a fronte di un flusso non regolabile. La tabella riassume i principali materiali per magneti permanenti.

#table(
  columns: (auto, 1fr, 1fr),
  table.header([*Materiale*], [*Vantaggi*], [*Limiti*]),
  [*AlNiCo*], [Costo medio; ottima stabilità ad alte temperature], [$|H_c|$ molto basso (si smagnetizza facilmente fuori dal circuito)],
  [*Ferrite*], [Costo basso; $|H_c|$ relativamente elevato], [Bassa $B_r$ ($0.3$--$0.4 "T"$); deriva termica ($-0.20% \/ degree "C"$); $|H_c|$ cala sotto $0 degree "C"$],
  [*SmCo*], [$B_r$ ($approx 1.0 "T"$) e $|H_c|$ elevati; stabile fino a $250 degree "C"$ ($-0.03% \/ degree "C"$)], [Costo molto elevato (terre rare)],
  [*NdFeB*], [$B_r$ ($1.2$--$1.4 "T"$), $|H_c|$ e $|B_m H_m|$ massimi], [Costo elevato; deriva termica ($-0.12% \/ degree "C"$) e temperature limite moderate],
)

#nota-esame(titolo: "Quiz d'esame")[
  - *58.* Una variazione del carico in una macchina a magneti permanenti: → _può generare smagnetizzazione permanente dei magneti_;
  - *60.* In un circuito magnetico a magneti, un aumento della lunghezza del traferro comporta: → _un abbassamento dell'induzione_.
]
