#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Metodo circuitale

== Modello a parametri concentrati

I fenomeni elettromagnetici sono governati dalle equazioni di Maxwell, un sistema di equazioni differenziali alle derivate parziali la cui risoluzione diretta richiede metodi numerici onerosi, poco pratici per l'analisi corrente dei sistemi elettrici.

Il *modello a parametri concentrati* (o *modello circuitale*) semplifica il problema confinando i campi elettrici e magnetici di ciascun fenomeno fisico entro una _superficie limite_ che racchiude un componente ideale puntiforme, detto *bipolo*, accessibile solo attraverso due morsetti e descritto da due sole grandezze scalari dipendenti dal tempo: tensione e corrente. Nel passaggio al modello si perdono le variabili spaziali interne (la cui validità va verificata a posteriori); sotto l'#ipotesi[ipotesi di estensione spaziale trascurabile dei fenomeni elettromagnetici rispetto alla loro scala temporale di variazione], le derivate spaziali scompaiono e le equazioni alle derivate parziali si riducono a equazioni differenziali ordinarie nel solo tempo.

== Grandezze elettriche fondamentali

La *corrente elettrica* misura il flusso di carica elettrica $Q$ che attraversa una sezione $S$ di un conduttore nell'unità di tempo:

$ i (t) = lim_(Delta t arrow.r 0) (Delta Q) / (Delta t) = (dif Q) / (dif t) $

Nel Sistema Internazionale l'unità di misura è l'ampere ($1 #u("A") = 1 #u("C/s")$). La corrente è una grandezza scalare con segno: il verso positivo si assegna convenzionalmente con una freccia sul conduttore (non necessariamente coincidente con il moto effettivo dei portatori) e si misura inserendo lo strumento in serie (amperometro).

La *tensione elettrica* tra due punti $A$ e $B$ è il lavoro $L_(A B)$ necessario per spostare una carica unitaria da $A$ a $B$ in un campo elettrico, ovvero $v_(A B) = L_(A B) \/ q$. Sotto l'#ipotesi[ipotesi di campo elettrico conservativo] (condizioni statiche o quasi-stazionarie), il lavoro dipende solo dagli estremi; si definisce quindi un *potenziale elettrico* $u$ in ogni punto e si scrive la tensione come differenza di potenziale:

$ v_(A B) = u (A) - u (B) $

L'unità di misura è il volt ($1 #u("V") = 1 #u("J/C")$). Anche la tensione è una grandezza scalare con segno: il verso di riferimento positivo si indica con i simboli $+$ e $-$ ai morsetti oppure con una freccia la cui punta indica il morsetto assunto a potenziale maggiore. Si misura collegando lo strumento in parallelo tra i due punti (voltmetro).

La *potenza elettrica istantanea* scambiata da un bipolo è il prodotto della tensione ai suoi morsetti per la corrente che lo attraversa:

$ p (t) = v (t) i (t) $

L'unità di misura è il watt ($1 #u("W") = 1 #u("V") dot 1 #u("A")$). Poiché dipende dal prodotto di $v (t)$ e $i (t)$, la potenza è una grandezza *non lineare*: in generale non si può calcolare sommando gli effetti separati di più cause.

L'*energia elettrica* scambiata dal bipolo nell'intervallo $[t_1, t_2]$ è l'integrale della potenza nel tempo:

$ w (t_1, t_2) = integral_(t_1)^(t_2) p (t) dif t = integral_(t_1)^(t_2) v (t) i (t) dif t $

L'unità di misura è il joule ($1 #u("J") = 1 #u("W") dot 1 #u("s")$). Nei componenti elettrici l'energia può essere immagazzinata in modo reversibile (nei campi elettrici o magnetici) oppure dissipata in modo irreversibile in calore.

#domanda-esame(numero: 1)[Convenzione degli utilizzatori e dei generatori: quando un bipolo assorbe e quando eroga potenza? Un generatore può assorbire potenza?]

== Convenzioni di segno e potenza scambiata

Poiché i versi di riferimento di tensione e corrente sono arbitrari, il segno di $p (t) = v (t) i (t)$ acquista significato fisico solo dopo avere fissato la relazione tra i due versi sul bipolo.

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Si adottano due convenzioni di riferimento:
    - *convenzione degli utilizzatori*: la corrente $i (t)$ entra nel morsetto assunto a potenziale positivo (freccia di $i (t)$ discorde rispetto alla freccia di $v (t)$); allora $p (t) > 0$ indica potenza *assorbita* dal bipolo e $p (t) < 0$ potenza *erogata* (ceduta all'esterno);
    - *convenzione dei generatori*: la corrente $i (t)$ esce dal morsetto assunto a potenziale positivo (freccia di $i (t)$ concorde con la freccia di $v (t)$); allora $p (t) > 0$ indica potenza *erogata* dal bipolo e $p (t) < 0$ potenza *assorbita*.
  ],
  [
    #fig-safe(include "../../figs/slide-c1-p1-01.typ") /* figura slide-c1-p1-01, pagina 24: Due bipoli verticali affiancati dalla pagina 24, eliminando tutte le annotazioni a mano in */
  ],
)

#nota-attenzione(titolo: "Attenzione — Segno della potenza e generatori")[
  Il segno di $p (t)$ non stabilisce da solo se un bipolo assorbe o eroga potenza: va sempre interpretato in base alla convenzione adottata. In particolare, un generatore (anche ideale) può assorbire potenza quando il resto del circuito impone una corrente entrante nel suo morsetto positivo ($p < 0$ in convenzione dei generatori, $p > 0$ in convenzione degli utilizzatori).
]

La convenzione scelta è puramente descrittiva e non vincola il verso reale dello scambio energetico. Per esempio, una batteria ricaricabile da $v = 1.5 #u("V")$ in convenzione dei generatori durante la scarica ha corrente uscente ($i = +0.1 #u("A")$) e potenza $p = +0.15 #u("W") > 0$ (erogata), mentre durante la ricarica ha corrente entrante ($i = -0.1 #u("A")$) e potenza $p = -0.15 #u("W") < 0$ (assorbita).

=== Misura della potenza: il wattmetro

Per misurare la potenza si utilizza il *wattmetro*, dotato di due circuiti interni: una _bobina amperometrica_ inserita in serie lungo il conduttore (resistenza ideale nulla) e una _bobina voltmetrica_ collegata in parallelo tra i due morsetti della sezione di misura (resistenza ideale infinita). I due morsetti contrassegnati con il simbolo $+$ o $*$ (uno per bobina) fissano la polarità della misura: collegando entrambi verso il lato di ingresso rispetto al carico (convenzione degli utilizzatori sul carico), lo strumento restituisce $P > 0$ se il carico assorbe potenza; invertendo i morsetti di una sola bobina il segno della lettura si inverte.

#domanda-esame(numero: 2)[Bilancio delle potenze in un circuito: somma delle potenze erogate e somma delle potenze assorbite.]

== Bilancio delle potenze

In un circuito elettrico chiuso e isolato energeticamente dall'esterno, la conservazione dell'energia impone che la potenza complessivamente generata coincida in ogni istante con quella complessivamente assorbita. Adottando per tutti gli $N$ bipoli la medesima convenzione (per esempio degli utilizzatori), la somma algebrica delle potenze istantanee è identicamente nulla:

$ sum_(k = 1)^N p_k (t) = 0 $

Separando i bipoli che erogano potenza da quelli che la assorbono (esprimendo ciascun contributo come quantità positiva), il bilancio si riscrive nella forma equivalente:

$ sum p_"erog" (t) = sum p_"ass" (t) $

La relazione vale in ogni istante per qualsiasi circuito a parametri concentrati, indipendentemente dalla natura lineare o non lineare dei componenti e dal regime di funzionamento, e fornisce una verifica immediata al termine della risoluzione di una rete.
