#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Macchina in corrente continua

La macchina in corrente continua (DC) è un convertitore elettromeccanico reversibile: opera da *motore* quando trasforma energia elettrica continua in energia meccanica, e da *generatore* (*dinamo*) nel verso opposto. Oggi è impiegata quasi solo come motore: l'uso tradizionale del motore DC ad *eccitazione avvolta* è la *trazione elettrica*, mentre permangono applicazioni in piccole macchine utensili, robotica, automotive e, nella variante del *motore universale* (alimentabile in alternata monofase), negli elettrodomestici.

== Struttura e circuito magnetico

La macchina è composta da tre parti: lo *statore* (induttore), formato da giogo, nuclei ed *espansioni polari* sagomate per avere traferro costante $l_t$, che genera un campo magnetico stazionario; il *rotore* (indotto o *armatura*), sede dei conduttori attivi; il *collettore a lamelle* con le *spazzole* in grafite, che ne penalizza ingombro e manutenzione per usura e scintillio. Il flusso può essere prodotto da *eccitazione avvolta* (bobine percorse da corrente continua $I_e$) o da *magneti permanenti* (struttura più compatta e priva di perdite di eccitazione, ma non regolabile, soggetta a smagnetizzazione e dipendente dalla temperatura). Con $p$ *paia poli* alternati N e S, il *passo polare* è $tau_p = pi \/ p$: crescere in $p$ riduce lo spessore del giogo, ma raramente si superano $4$--$8$ poli. Poiché il rotore ruota in un campo fisso, vede un flusso alternato e va laminato; per semplicità costruttiva si lamina anche lo statore.

#figrid(
  [
    In una macchina bipolare ($p = 1$) con $N_e$ spire di eccitazione per polo, si definiscono *asse polare* l'asse lungo i poli N e S e *asse neutro* l'asse ortogonale ($alpha = 0$). Applicando la legge della circuitazione magnetica lungo una linea di campo chiusa che attraversa il ferro e due traferri $l_t$:
    $ H_"fe" l_"fe" + 2 H_t l_t = 2 N_e I_e $
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c5-p1-01.typ") /* figura sorgenti-c5-p1-01, pagina 13: Sezione di macchina DC bipolare con statore, rotore cilindrico, espansioni polari N e S, b */
  ],
)

== Distribuzione al traferro, f.e.m. mozionale e collettore

Nell'ipotesi #ipotesi[di caduta di f.m.m. nel ferro trascurabile] ($H_"fe" l_"fe" approx 0$, assenza di saturazione), sotto le espansioni polari il campo e l'induzione al traferro risultano:
$ H_t approx (N_e I_e) / l_t , quad B_t = mu_0 H_t approx mu_0 (N_e I_e) / l_t $
Le linee di campo attraversano il traferro ortogonalmente alle superfici ferromagnetiche: $B_t (alpha)$ è pressoché costante sotto i poli (positiva sotto N, negativa sotto S) e *si annulla in corrispondenza dell'asse neutro*.

#fig-safe(include "../../figs/sorgenti-c5-p1-02.typ", caption: [Distribuzione spaziale dell'induzione al traferro $B_t (alpha)$ lungo un giro meccanico ($p = 1$).]) /* figura sorgenti-c5-p1-02, pagina 15: Grafico della distribuzione spaziale dell'induzione al traferro B_t in funzione di alpha d */

Un singolo conduttore attivo di lunghezza assiale $l$, posto sul rotore a raggio $r$ e in rotazione a velocità angolare $omega$ ($v = r omega$), è sempre ortogonale a $B_t (alpha)$ ed è sede per la legge di Lorentz della f.e.m. mozionale:
$ e (t) = B_t (alpha) l v = B_t (alpha) l r omega $
Transitando ciclicamente sotto i poli N e S, #ipotesi[a velocità angolare costante ($omega = "cost"$)] la f.e.m. indotta sul singolo lato attivo ha *andamento alternato* con frequenza elettrica $f = p omega / (2 pi)$.

Per ottenere una tensione continua ai morsetti si impiegano *spazzole* e *collettore lamellare*, il cui ruolo è *raddrizzare la tensione* della macchina. Il principio è dato dall'*anello di Pacinotti*: un avvolgimento chiuso distribuito su un rotore toroidale su cui strisciano due spazzole A e B sull'asse neutro. Le spazzole dividono l'avvolgimento in due vie in parallelo di conduttori in serie (una sotto N e una sotto S); percorrendo le due vie da B ad A i lati sotto S sono presi in verso opposto, così tutte le f.e.m. si sommano con lo stesso segno dando una tensione $E_(A B)$ *quasi continua* con lieve ondulazione. Poiché $e = B_t l r omega$, il *segno della f.e.m. raddrizzata* dipende dal *verso di rotazione della macchina* (invertendo $omega$ si inverte la polarità alle spazzole). Nelle macchine reali i lati interni inattivi dell'anello sono portati nelle *cave* del rotore a distanza di un passo polare, formando un *avvolgimento embricato a doppio strato* di bobine da $z$ conduttori in serie ($z \/ 2$ spire) connesse alle lamelle isolate del collettore.

#nota-esame(titolo: "Quiz d'esame")[
  - *62.* In una macchina DC la f.e.m. indotta su un lato attivo del conduttore a $omega = "cost"$ ha andamento → _Alternato_;
  - *64.* Il segno della f.e.m. raddrizzata in una macchina DC dipende da → _Verso di rotazione della macchina_;
]
