#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Classificazione dei bipoli e resistore

Un *bipolo* è un componente a due morsetti descritto dalla tensione $v (t)$ e dalla corrente $i (t)$, legate dall'*equazione costitutiva* $v = v (i, t)$ o $i = i (v, t)$ (la cui curva nel piano $v$–$i$ è la _caratteristica esterna_). Secondo un criterio energetico distinguiamo i *componenti attivi* (_generatori_), che convertono un'altra forma di energia in potenza elettrica, dai *componenti passivi* (_carichi_), divisi in tre classi:
- componenti che dissipano energia elettrica in calore (_resistori_);
- componenti che immagazzinano energia nel campo elettrico (_condensatori_);
- componenti che immagazzinano energia nel campo magnetico (_induttori_).

=== Resistore

Il *resistore* modella la dissipazione per effetto Joule tramite la *prima legge di Ohm*. In convenzione degli utilizzatori, per un #ipotesi[resistore lineare tempo-invariante (LTI)] di *resistenza* costante $R > 0$ (in ohm, $Omega$):

$ v (t) = R i (t), wide i (t) = G v (t) $

dove $G = 1 \/ R$ è la *conduttanza* (in siemens, $"S"$). Per un conduttore rettilineo omogeneo di lunghezza $l$, sezione $S$ e resistività $rho$ vale $R = rho l \/ S$. La caratteristica esterna è una retta per l'origine con pendenza $tan alpha = R$; se $R = R (i)$ il resistore è non lineare, ma per passività la curva passa comunque per l'origine ($i = 0 ==> v = 0$). La potenza istantanea assorbita e l'energia dissipata in $[t_1, t_2]$ sono:

$ p (t) = v (t) i (t) = R i (t)^2 = (v (t)^2) / R gt.eq 0, wide w (t_1, t_2) = integral_(t_1)^(t_2) R i (t)^2 dif t $

In convenzione dei generatori si ha invece $v (t) = -R i (t)$ e $p (t) = -R i (t)^2 lt.eq 0$: il segno negativo conferma che, poiché $R > 0$, il resistore dissipa sempre potenza e non può mai erogarla.

#domanda-esame(numero: 3)[Condensatore e induttore: corrente con una tensione a rampa o costante ai morsetti, ed energia immagazzinata.]
== Condensatore e induttore

Condensatore e induttore sono bipoli passivi conservativi governati da equazioni costitutive differenziali, capaci di immagazzinare e restituire energia.

=== Condensatore

Il *condensatore* immagazzina energia nel campo elettrico tra due armature isolate, accumulando carica $Q (t) = C v (t)$, con *capacità* $C$ in farad ($"F"$); per un condensatore piano di superficie $S$, distanza $d$ e permittività $varepsilon$ vale $C = varepsilon S \/ d$. Nell'ipotesi di #ipotesi[capacità $C$ costante], in convenzione degli utilizzatori l'equazione costitutiva e la sua forma integrale da un istante $t_0$ sono:

$ i (t) = (dif Q) / (dif t) = C (dif v) / (dif t), wide v (t) = v (t_0) + 1 / C integral_(t_0)^t i (t') dif t' $

#grid(
  columns: (1.1fr, 0.9fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    La corrente è proporzionale alla derivata della tensione ai morsetti:
    - con tensione _costante_, $dif v \/ dif t = 0 ==> i (t) = 0$ (il condensatore si comporta come un _circuito aperto_);
    - con tensione _a rampa_ da $v_1$ a $v_2$ in $[t_1, t_2]$, la corrente è _costante_, $i (t) = C (v_2 - v_1) \/ (t_2 - t_1)$, la potenza cresce linearmente e l'energia parabolicamente.
  ],
  [
    #fig-safe(include "../../figs/slide-c1-p2-01.typ") /* figura slide-c1-p2-01, pagina 24: Mantieni i quattro grafici impilati nel tempo di tensione $v$, corrente $i$, potenza $p$ e */
  ],
)

La potenza istantanea $p (t) = C v (t) dif v \/ dif t$ è positiva in carica (assorbita) e negativa in scarica (ceduta). Poiché $dif w = C v dif v$, integrando da tensione nulla si ottiene l'energia immagazzinata e, tra due stati generici con tensioni $v_1$ e $v_2$, la variazione di energia scambiata:

$ w_C (t) = integral_0^(v (t)) C v' dif v' = 1 / 2 C v (t)^2, wide Delta W_C = 1 / 2 C (v_2^2 - v_1^2) $

Se il condensatore parte già carico ($v_1 != 0$), $Delta W_C > 0$ indica energia assorbita e $Delta W_C < 0$ energia ceduta al circuito.

Una variazione istantanea a gradino di $v (t)$ richiederebbe corrente e potenza infinite, fisicamente impossibili: la tensione $v_C (t)$ è quindi _continua_ nel tempo ed è la *variabile di stato* del condensatore.

=== Induttore

L'*induttore* immagazzina energia nel campo magnetico di un avvolgimento con flusso concatenato $lambda (t) = L i (t)$, dove $L$ è l'*induttanza* in henry ($"H"$); in presenza di nucleo ferromagnetico saturabile l'induttore è non lineare, con $L = L (i)$. Per #ipotesi[induttanza $L$ costante] e in convenzione degli utilizzatori, dalla legge dell'induzione seguono l'equazione costitutiva e la sua forma integrale:

$ v (t) = (dif lambda) / (dif t) = L (dif i) / (dif t), wide i (t) = i (t_0) + 1 / L integral_(t_0)^t v (t') dif t' $

Dalla relazione integrale si ricava la corrente in risposta alla tensione ai morsetti:
- con tensione _costante_ $v (t) = V$ per $t gt.eq t_0$, la corrente cresce _a rampa_, $i (t) = i (t_0) + (V \/ L) (t - t_0)$ (dualmente, con corrente costante si ha $v = 0$, cioè un _cortocircuito_);
- con tensione _a rampa_ $v (t) = k t$, la corrente cresce in modo _parabolico_, $i (t) = i (0) + k t^2 \/ (2 L)$.

La potenza istantanea vale $p (t) = L i (t) dif i \/ dif t$, e da $dif w = L i dif i$ l'energia immagazzinata e la variazione tra due stati generici con correnti $i_1$ e $i_2$ risultano:

$ w_L (t) = integral_0^(i (t)) L i' dif i' = 1 / 2 L i (t)^2, wide Delta W_L = 1 / 2 L (i_2^2 - i_1^2) $

Per le stesse ragioni energetiche, la corrente $i_L (t)$ è _continua_ nel tempo ed è la *variabile di stato* dell'induttore.

#nota-attenzione(titolo: "Attenzione — Variabili di stato e regime stazionario")[
  La continuità nel tempo vale solo per $v_C (t)$ e $i_L (t)$, mentre $i_C (t)$ e $v_L (t)$ possono avere salti. In regime stazionario (grandezze costanti) il condensatore equivale a un circuito aperto ($i_C = 0$) e l'induttore a un cortocircuito ($v_L = 0$).
]

#domanda-esame(numero: 4)[Generatori ideali di tensione e di corrente: collegamenti in serie e in parallelo ammessi, bipoli equivalenti e segno della potenza erogata.]
== Generatori ideali e componenti reali

Un *generatore ideale* può erogare in teoria potenza arbitraria; si adotta di norma la _convenzione dei generatori_ (corrente uscente dal morsetto positivo).

#grid(
  columns: (1.2fr, 0.8fr),
  column-gutter: 1.2em,
  align: (left + horizon, center + horizon),
  [
    Il *generatore ideale di tensione* impone $v (t) = e (t)$ indipendentemente dal carico, mentre la corrente dipende dal circuito esterno. Per $e (t) = E$ la caratteristica nel piano $v$–$i$ è la retta orizzontale $v = E$; per $E = 0$ si riduce a un *cortocircuito* ($v = 0$, equivalente a $R = 0$).
  ],
  [
    #fig-safe(include "../../figs/slide-c1-p2-02.typ") /* figura slide-c1-p2-02, pagina 33: Mantieni il simbolo del generatore ideale di tensione con cerchio attraversato dal filo ve */
  ],
)

Il *generatore ideale di corrente* impone $i (t) = a (t)$ indipendentemente dal carico, mentre la tensione ai morsetti dipende dal circuito esterno. Per $a (t) = A$ la caratteristica è la retta verticale $i = A$; per $A = 0$ si riduce a un *circuito aperto* ($i = 0$, equivalente a $R arrow.r infinity$).

In convenzione dei generatori la potenza erogata è $p (t) = v (t) i (t)$: è positiva se tensione e corrente sono concordi (il generatore _eroga_ potenza) e negativa se il resto della rete forza la grandezza non imposta in verso opposto (il generatore _assorbe_ potenza, come una batteria in ricarica).

I collegamenti ammessi tra generatori ideali in serie o in parallelo e i relativi bipoli equivalenti discendono direttamente dalle leggi di Kirchhoff (con la condizione di polarità o verso concorde nei casi vincolati) e sono riassunti nella Sezione *Serie e parallelo di generatori*.

_Nota: un generatore di tensione $E$ in parallelo a qualsiasi bipolo compatibile fissa comunque $v = E$ ai morsetti; un generatore di corrente $A$ in serie a qualsiasi bipolo compatibile fissa comunque $i = A$ sul ramo._

=== Componenti reali e limiti ai morsetti

I componenti reali approssimano quelli ideali entro limiti costruttivi ai morsetti: problemi termici limitano la corrente ($-I_"max" lt.eq i lt.eq I_"max"$) e problemi dielettrici limitano la tensione ($-V_"max" lt.eq v lt.eq V_"max"$), oltre alla presenza di _effetti parassiti_.
