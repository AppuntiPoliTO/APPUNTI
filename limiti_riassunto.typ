#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Limiti e Funzioni Continue

#nota[
  *Notazione del capitolo.* $xbar in Rbar$ indica il punto in cui si calcola un limite o si studia la continuità; $x_0$ un punto di discontinuità o singolarità. $B(xbar)$ indica un intorno generico di $xbar$, $B_delta (xbar) = (xbar - delta, xbar + delta)$ un intorno di raggio $delta > 0$, e $B_epsilon (ell) = (ell - epsilon, ell + epsilon)$ un intorno del limite $ell$. Inoltre $Rbar = RR union {-infinity, +infinity}$ è la retta reale estesa e $A = dom f$ è il dominio di $f$.
]

In questo capitolo introduciamo prima il linguaggio della *vicinanza* su $RR$ (intorni e punti di accumulazione), poi la definizione rigorosa di *limite* e le tecniche di calcolo, e infine la *continuità* con i teoremi globali sugli intervalli.

// ============================================================
== Intorni e Topologia della Retta Reale
// ============================================================

Per dire che un numero reale $x$ è «vicino» a $xbar$, misuriamo la loro distanza con il valore assoluto $|x - xbar|$. Gli insiemi di punti che distano da $xbar$ meno di una soglia $r > 0$ sono gli *intorni*.

*Definizione 1.1.1 (Intorni in $RR$ e in $Rbar$).*
- Si chiama *intorno* di centro $xbar in RR$ e raggio $r > 0$ l'intervallo aperto $B_r (xbar) = (xbar - r, xbar + r) = {x in RR : |x - xbar| < r}$. Un *intorno forato* (privato del centro) è $B_r (xbar) without {xbar}$.
- Si chiamano *intorno destro* e *intorno sinistro* di $xbar in RR$ gli intervalli $B_r^+ (xbar) = [xbar, xbar + r)$ e $B_r^- (xbar) = (xbar - r, xbar]$.
- Si chiamano *intorni di $+infinity$* e *di $-infinity$* le semirette aperte $B(+infinity) = (M, +infinity)$ e $B(-infinity) = (-infinity, -M)$ con $M > 0$.

#align(center)[
  #include "figs/limiti_riassunto/limiti_riassunto-fig10.typ"
]
#dida[I quattro tipi principali di intorni sulla retta reale estesa $Rbar$.]

#nota[
  *Uno sguardo più ampio ($RR^n$ e spazi metrici).* In $RR^n$ l'intorno $B_r (xbar)$ (da _ball_, sfera aperta) è l'insieme dei punti a distanza euclidea $d(x, y) = sqrt(sum_(i=1)^n (x_i - y_i)^2) < r$ da $xbar$; più in generale, la nozione si estende a uno *spazio metrico* $(X, d)$, dove $d : X times X -> [0, +infinity)$ soddisfa positività ($d(x, y) = 0 <==> x = y$), simmetria ($d(x, y) = d(y, x)$) e disuguaglianza triangolare ($d(x, z) <= d(x, y) + d(y, z)$).
]

=== Punti interni, isolati, di accumulazione e di frontiera

Dato un insieme $A subset.eq RR$ e un punto $xbar in Rbar$, la relazione geometrica tra $xbar$ e $A$ viene classificata attraverso quattro nozioni distinte:

- *Punto interno:* $xbar$ è *interno* ad $A$ se esiste un intorno $B(xbar)$ tale che $B(xbar) subset.eq A$. L'insieme dei punti interni si indica con $intA(A) subset.eq A$. Un punto interno appartiene sempre ad $A$ ed è «circondato» da punti di $A$ sia a destra sia a sinistra.
- *Punto isolato:* $xbar in A$ è *isolato* in $A$ se esiste un intorno $B(xbar)$ tale che $A inter B(xbar) = {xbar}$. Un punto isolato sta in $A$, ma ha attorno a sé una fascia vuota priva di altri elementi di $A$. Un insieme costituito solo da punti isolati si dice *discreto* (ad esempio $NN$ o $ZZ$).
- *Punto di accumulazione:* $xbar in Rbar$ è un *punto di accumulazione* di $A$ se ogni intorno $B(xbar)$ contiene almeno un punto di $A$ diverso da $xbar$, ovvero:
  $
    forall B(xbar), quad B(xbar) inter A without {xbar} != emptyset.
  $
  In questo caso esistono punti di $A$ arbitrariamente vicini a $xbar$, ma $xbar$ può non appartenere ad $A$. Analogamente, $xbar$ è *punto di accumulazione da destra* (risp. *da sinistra*) se ogni intorno destro $B_delta^+ (xbar)$ (risp. sinistro $B_delta^- (xbar)$) contiene punti di $A$ diversi da $xbar$.
- *Punto di frontiera:* $xbar in RR$ è un *punto di frontiera* per $A$ se ogni intorno $B(xbar)$ interseca sia $A$ sia il suo complementare $A^c = RR without A$, ovvero $A inter B(xbar) != emptyset$ e $A^c inter B(xbar) != emptyset$. L'insieme dei punti di frontiera si denota con $Fr(A)$ (o $partial A$).

Per fissare le idee, consideriamo $A = (0, 1] union {2}$: l'insieme dei punti interni è $intA(A) = (0, 1)$, i punti di frontiera sono $Fr(A) = {0, 1, 2}$, il punto $2$ è isolato (e quindi non è di accumulazione), mentre l'insieme dei punti di accumulazione finiti è $[0, 1]$ ($0 in.not A$ ma è di accumulazione da destra).

#align(center)[
  #include "figs/limiti_riassunto/limiti_riassunto-fig11.typ"
]
#dida[Classificazione topologica dei punti per l'insieme modello $A = (0, 1] union {2}$.]

Per l'insieme $QQ$, invece, ogni numero reale è sia di accumulazione sia di frontiera, poiché ogni intervallo aperto contiene sia razionali sia irrazionali. In sintesi:
- ogni punto interno appartiene ad $A$ ed è automaticamente di accumulazione;
- ogni punto isolato appartiene sia ad $A$ sia a $Fr(A)$, ma *non* è mai di accumulazione;
- i punti di accumulazione non interni appartengono sempre a $Fr(A)$ e possono stare *fuori* dal dominio $A$ (come $0$ per $(0, 1]$ o $+infinity$), situazione tipica di singolarità e asintoti.

=== Insiemi aperti, chiusi e chiusura

Le nozioni puntuali appena introdotte permettono di classificare i sottoinsiemi $A subset.eq RR$:
- *Insieme aperto:* $A$ è *aperto* se ogni suo punto è interno, ovvero $A = intA(A)$ (equivalente a $A inter Fr(A) = emptyset$). Sono aperti gli intervalli aperti $(a, b)$, $(-infinity, a)$, $(a, +infinity)$, $RR$ e $emptyset$; unioni arbitrarie e intersezioni *finite* di aperti sono ancora aperte.
- *Insieme chiuso:* $A$ è *chiuso* se il suo complementare $A^c = RR without A$ è aperto (equivalente a $Fr(A) subset.eq A$, oppure $D(A) subset.eq A$, dove $D(A)$ è l'*insieme derivato* dei punti di accumulazione in $RR$). Sono chiusi $[a, b]$, $[a, +infinity)$, $(-infinity, a]$, i singoletti ${x_0}$, $ZZ$, $RR$ e $emptyset$. _(Solo $RR$ ed $emptyset$ sono sia aperti sia chiusi; esistono insiemi né aperti né chiusi, come $(0, 1]$ e $QQ$.)_
- *Chiusura e densità:* si chiama *chiusura* di $A$ il più piccolo chiuso contenente $A$, dato da:
  $
    overline(A) = A union Fr(A) = A union D(A).
  $
  Un insieme $A subset.eq RR$ è *denso* in $RR$ se $overline(A) = RR$ (cioè ogni intervallo aperto interseca $A$: per il Teorema 0.2.2, sia $QQ$ sia $RR without QQ$ sono densi in $RR$).

*Proposizione 1.1.2 (Punti di accumulazione e cardinalità).* _Se $A subset.eq RR$ possiede almeno un punto di accumulazione $xbar in Rbar$, allora $A$ è un insieme infinito._

#dimostrazione(titolo: "Dimostrazione", breakable: false)[
  Se per assurdo $A = {a_1, dots, a_m}$ fosse finito (e supponendo $xbar in RR$; analogo per $plus.minus infinity$), posto $r = min { |xbar - a_k| : a_k != xbar } > 0$ (oppure $r = 1$ se $A without {xbar} = emptyset$), l'intorno $B_r (xbar)$ non conterrebbe alcun elemento di $A$ diverso da $xbar$, contraddicendo che $xbar$ sia di accumulazione. _(In realtà il procedimento fornisce una successione infinita di punti distinti in $A$ convergenti a $xbar$.)_
]

#esempio(titolo: [Analisi topologica completa di $A = {1 / n : n in NN_+}$])[
  Sia $A = {1, 1/2, 1/3, dots} subset.eq RR$. Tutti i punti di $A$ sono *isolati* (per ogni $n >= 1$, l'intorno di raggio $r = 1/n - 1/(n+1)$ attorno a $1/n$ contiene solo $1/n$), quindi $intA(A) = emptyset$ ($A$ non è aperto). Inoltre $0 in.not A$ è l'unico punto di accumulazione di $A$ ($D(A) = {0}$), poiché ogni intorno $(-delta, delta)$ contiene $1/n$ per $n > 1/delta$ (proprietà archimedea). Pertanto $A$ *non è chiuso*, $Fr(A) = A union {0}$ e la chiusura è $overline(A) = A union {0}$, che è invece un insieme *chiuso e limitato* in $[0, 1]$ (cioè compatto, v. Sez. 1.11.5).
]

// ============================================================
== Limiti di funzioni e teoremi generali
// ============================================================

Per studiare il comportamento di $f(x)$ quando $x$ si avvicina a $xbar$, dobbiamo essere certi di poter trovare punti del dominio $A = dom f$ arbitrariamente prossimi a $xbar$ e distinti da $xbar$: è esattamente il motivo per cui nella definizione di limite si richiede che #ipotesi[$xbar$ sia punto di accumulazione di $A$]. Su un punto isolato il limite non ha senso, perché non ci si può avvicinare da nessun lato rimanendo nel dominio.

*Definizione 1.2.1 (Limite di funzione).* Siano $f : A subset.eq RR -> RR$ con $A = dom f != emptyset$, #ipotesi[$xbar in Rbar$ punto di accumulazione di $A$], ed $ell in Rbar$.
Diciamo che $f$ ha *limite* $ell$ per $x$ che tende a $xbar$ se per ogni intorno $B(ell)$ esiste un intorno $B(xbar)$ tale che per ogni $x in B(xbar) inter A without {xbar}$ si ha $f(x) in B(ell)$:
$
  forall B(ell) quad exists B(xbar) quad : quad x in B(xbar) inter A without {xbar} ==> f(x) in B(ell)
$
e in tal caso scriviamo
$
  lim_(x -> xbar) f(x) = ell.
$
Nel caso finito ($xbar in RR, ell in RR$), usando $B_delta (xbar)$ e $B_epsilon (ell)$, la definizione assume la forma $epsilon$-$delta$:
$
  forall epsilon > 0 quad exists delta > 0 quad : quad 0 < |x - xbar| < delta and x in A ==> |f(x) - ell| < epsilon.
$

La definizione $epsilon$-$delta$ si legge come una sfida: scelto un qualunque margine di errore verticale $epsilon > 0$ attorno a $ell$ (la fascia orizzontale delimitata dalle rette bordeaux $ell plus.minus epsilon$ nel grafico), occorre esibire una finestra orizzontale $delta > 0$ attorno a $xbar$ tale che tutti i punti del dominio nella finestra (escluso al più $xbar$) abbiano immagine nella striscia. Se invece il limite è infinito o se $x -> plus.minus infinity$, gli intorni $B(ell)$ o $B(xbar)$ diventano semplicemente semirette: ad esempio $lim_(x -> xbar) f(x) = +infinity$ significa che per ogni soglia $M > 0$ esiste $delta > 0$ tale che $0 < |x - xbar| < delta, space x in A ==> f(x) > M$.

#fig-plot(
  include "figs/limiti_riassunto/limiti_riassunto-fig01.typ",
  caption: [Significato geometrico della definizione $epsilon$-$delta$: per ogni striscia orizzontale $B_epsilon (ell)$, il grafico su $B_delta (xbar) without {xbar}$ resta confinato nella fascia.],
)

#esempio(titolo: [Verifica numerica $epsilon$-$delta$])[
  Verifichiamo dalla definizione che $lim_(x -> 2) (3x - 1) = 5$. Fissato un margine arbitrario $epsilon > 0$, imponiamo:
  $
    |(3x - 1) - 5| < epsilon <==> |3x - 6| < epsilon <==> 3 |x - 2| < epsilon <==> |x - 2| < epsilon / 3.
  $
  Scegliendo quindi il raggio $delta = epsilon / 3 > 0$, ogni $x$ con $0 < |x - 2| < delta$ soddisfa $|(3x - 1) - 5| < epsilon$, che dimostra il limite.
]

Quando una funzione si avvicina a $xbar$ in modo diverso da destra e da sinistra (o è definita solo su un lato), si restringe il dominio all'intorno destro o sinistro.

*Limiti laterali:* sostituendo $B(xbar)$ con $B_delta^+ (xbar) = [xbar, xbar + delta)$ o $B_delta^- (xbar) = (xbar - delta, xbar]$ si ottengono il *limite destro* e il *limite sinistro*:
$
  lim_(x -> xbar^+) f(x), quad quad lim_(x -> xbar^-) f(x).
$
Se $xbar$ è punto di accumulazione sia da destra sia da sinistra di $A$, l'esistenza del limite globale equivale alla coincidenza dei due limiti laterali:
$
  exists lim_(x -> xbar) f(x) = ell <==> lim_(x -> xbar^+) f(x) = lim_(x -> xbar^-) f(x) = ell.
$
Se i due limiti laterali esistono ma sono diversi, il limite globale non esiste.

Prima di imparare a calcolare i limiti, occorrono tre proprietà strutturali generali: l'unicità (il risultato di un limite non può essere ambiguo), la limitatezza locale (una funzione che converge a un numero finito non può diventare illimitata vicino a $xbar$) e la permanenza del segno (il segno stretto del limite si trasmette ai valori della funzione in un intorno forato).

*Teorema 1.2.1 (Unicità del limite).* Sia $f : A -> RR$, e sia $xbar in Rbar$ un punto di accumulazione di $A = dom f$. Se esiste $lim_(x -> xbar) f(x) = ell in Rbar$, allora $ell$ è unico.

#dimostrazione(titolo: "Dimostrazione (caso finito)")[
  Supponiamo per assurdo che esistano due limiti distinti $ell_1, ell_2 in RR$ con $ell_1 != ell_2$, e scegliamo come raggio comune:
  $
    epsilon = 1 / 3 |ell_1 - ell_2| > 0,
  $
  in modo che gli intorni $B_epsilon (ell_1)$ e $B_epsilon (ell_2)$ siano disgiunti ($B_epsilon (ell_1) inter B_epsilon (ell_2) = emptyset$).

  Per la definizione di limite applicata rispettivamente a $ell_1$ e a $ell_2$:
  - esiste $B_1 (xbar)$ tale che $x in B_1 (xbar) inter A without {xbar} ==> f(x) in B_epsilon (ell_1)$;
  - esiste $B_2 (xbar)$ tale che $x in B_2 (xbar) inter A without {xbar} ==> f(x) in B_epsilon (ell_2)$.

  Considerando l'intorno intersezione $B(xbar) = B_1 (xbar) inter B_2 (xbar)$, poiché $xbar$ è punto di accumulazione di $A$, l'insieme $B(xbar) inter A without {xbar}$ è non vuoto e per ogni suo elemento $x$ varrebbe:
  $
    f(x) in B_epsilon (ell_1) inter B_epsilon (ell_2) = emptyset,
  $
  che è assurdo. I casi con $ell_1$ o $ell_2$ infiniti si provano in modo analogo scegliendo due intorni disgiunti in $Rbar$.
]

*Teorema 1.2.2 (Limitatezza locale).* Se $xbar$ è punto di accumulazione di $A = dom f$ ed esiste finito
$
  lim_(x -> xbar) f(x) = ell in RR,
$
allora esiste un intorno $B(xbar)$ tale che la restrizione $f|_(A inter B(xbar) without {xbar})$ è limitata, cioè esiste $M > 0$ tale che $|f(x)| <= M$ per ogni $x in B(xbar) inter A without {xbar}$.

#dimostrazione(breakable: false)[
  Fissato $epsilon = 1$, in corrispondenza dell'intorno $B_1 (ell) = (ell - 1, ell + 1)$ esiste un intorno $B(xbar)$ tale che per ogni $x in B(xbar) inter A without {xbar}$ si ha:
  $
    ell - 1 < f(x) < ell + 1 ==> |f(x)| < |ell| + 1.
  $
  Pertanto $f$ è localmente limitata in un intorno forato di $xbar$ con costante $M = |ell| + 1$.
]

*Teorema 1.2.3 (Permanenza del segno).* Se $xbar$ è punto di accumulazione di $A = dom f$ ed $exists lim_(x -> xbar) f(x) = ell > 0$ (o $ell = +infinity$), allora:
$
  exists B(xbar) quad "tale che" quad forall x in B(xbar) inter A without {xbar} " si ha " f(x) > 0.
$
*Corollario:* Se esiste $B(xbar)$ tale che $forall x in B(xbar) inter A without {xbar}$ si ha $f(x) >= 0$, ed $exists lim_(x -> xbar) f(x) = ell in Rbar$, allora $ell >= 0$.

Si noti la differenza cruciale tra verso diretto e corollario: una disuguaglianza *debole* ($f(x) >= 0$) si conserva sempre al limite ($ell >= 0$), mentre una disuguaglianza *stretta* ($f(x) > 0$) può affievolirsi passando al limite (ad esempio $1/x > 0$ ma $lim_(x -> +infinity) 1/x = 0$).

#dimostrazione(titolo: "Dimostrazione (Teorema 1.2.3 e Corollario)")[
  - *Teorema (caso $ell > 0$ finito):* scegliamo $epsilon = ell / 2 > 0$. Per definizione di limite esiste $B(xbar)$ tale che, per ogni $x in B(xbar) inter A without {xbar}$,
    $
      f(x) in (ell / 2, (3 ell) / 2) ==> f(x) > ell / 2 > 0.
    $
    Se invece $ell = +infinity$, basta scegliere l'intorno $B(+infinity) = (M, +infinity)$ con una qualunque soglia $M > 0$.

  - *Corollario (per assurdo):* se fosse $ell < 0$, allora la funzione $-f(x)$ avrebbe limite $-ell > 0$; applicando il Teorema 1.2.3 a $-f(x)$ esisterebbe un intorno $B'(xbar)$ su cui $-f(x) > 0$, ossia $f(x) < 0$, contro l'ipotesi $f(x) >= 0$.

  Ciò dimostra sia il teorema sia il suo corollario.
]

Un errore concettuale frequente consiste nel pensare che la permanenza del segno imponga qualcosa anche al valore assunto esattamente nel punto limite: poiché la definizione di limite esclude $xbar$, può benissimo accadere che $lim_(x -> xbar) f(x) = ell > 0$, quindi $f(x) > 0$ su tutto un intorno forato $B(xbar) without {xbar}$, mentre nel punto singolo vale $f(xbar) <= 0$ (oppure $xbar in.not dom f$). Solo quando $f$ è *continua* in $xbar$ il valore puntuale $f(xbar) = ell$ eredita automaticamente lo stesso segno stretto del limite.

#nota[
  *Perché $epsilon = ell/2$ e $epsilon = 1/3 |ell_1 - ell_2|$?* Nella permanenza del segno, $epsilon = ell/2$ (o qualunque $epsilon in (0, ell)$) garantisce che l'intervallo $(ell - epsilon, ell + epsilon)$ resti separato da $0$ da un margine positivo. Nell'unicità del limite, $epsilon = 1/3 |ell_1 - ell_2|$ (anziché $1/2$) lascia una fascia di separazione netta tra $B_epsilon (ell_1)$ e $B_epsilon (ell_2)$.
]

*Proprietà di località e legame con il valore assoluto:*
- *Località (restrizione):* se $B(xbar)$ è un intorno di $xbar$ e $S = A inter B(xbar) without {xbar}$, allora $lim_(x -> xbar) f(x) = ell <==> lim_(x -> xbar) f|_S (x) = ell$. Di conseguenza, due funzioni che coincidono in un intorno forato di $xbar$ condividono esistenza e valore del limite (analogo risultato vale per i limiti destro e sinistro).
- *Limiti e valore assoluto:* per $ell in RR$, $lim_(x -> xbar) f(x) = ell <==> lim_(x -> xbar) |f(x) - ell| = 0$; in particolare, $lim_(x -> xbar) f(x) = 0 <==> lim_(x -> xbar) |f(x)| = 0$.

// ============================================================
== Continuità in un punto
// ============================================================

Mentre il limite analizza solo i punti *vicini* a $xbar$, la continuità richiede che la funzione sia definita *nel* punto $xbar$ e che non presenti discontinuità tra i valori circostanti e $f(xbar)$.

#block(breakable: false)[
  *Definizione 1.3.1 (Continuità in $xbar$).* Sia $f : A -> RR$ e sia #ipotesi[$xbar in A = dom f$]. Diciamo che $f$ è *continua* in $xbar$ se:
  $
    forall B(f(xbar)) quad exists B(xbar) quad : quad x in B(xbar) inter A ==> f(x) in B(f(xbar)),
  $
]
cioè, in forma $epsilon$-$delta$:
$
  forall epsilon > 0 quad exists delta > 0 quad "tale che" quad forall x in A, quad |x - xbar| < delta ==> |f(x) - f(xbar)| < epsilon.
$
Si noti che qui non compare la condizione $x != xbar$, perché per $x = xbar$ la disuguaglianza $|f(xbar) - f(xbar)| = 0 < epsilon$ è sempre banalmente vera. Ciò porta a distinguere due casi topologici:
1. Se $xbar$ è un *punto isolato* di $A$, $f$ è *automaticamente continua* in $xbar$: basta prendere un intorno $B(xbar)$ abbastanza piccolo da avere $B(xbar) inter A = {xbar}$, e la condizione $|f(x) - f(xbar)| < epsilon$ diventa $0 < epsilon$.
2. Se $xbar$ è un *punto di accumulazione* di $A$, la condizione di continuità equivale esattamente alla coincidenza tra limite e valore della funzione:
   $
     f " continua in " xbar <==> lim_(x -> xbar) f(x) = f(xbar).
   $
Analogamente si definiscono la *continuità da destra* e *da sinistra*:
$
  lim_(x -> xbar^+) f(x) = f(xbar), quad quad lim_(x -> xbar^-) f(x) = f(xbar).
$

#domanda-esame(numero: 1, tag: [Esame 2019/20])[Sia $f : RR -> RR$ una funzione continua in un punto $a in RR$ che soddisfa la proprietà $(x - a)^3 f(x) > 0$ per ogni $x != a$. Esibire un esempio di funzione continua su $RR$ con tale proprietà e dimostrare che necessariamente $f(a) = 0$.]

Un esempio immediato di funzione continua su tutto $RR$ che verifica la proprietà è $f(x) = x - a$: per ogni $x != a$ risulta infatti
$
  (x - a)^3 f(x) = (x - a)^4 > 0.
$
Per mostrare che la condizione $f(a) = 0$ vale in generale, si combinano la continuità in $a$ con il corollario della permanenza del segno applicato separatamente a sinistra e a destra di $a$.

#dimostrazione(titolo: "Dimostrazione")[
  Analizziamo il segno di $f(x)$ nei due semintorni di $a$:

  - *Per $x < a$:* si ha $(x - a)^3 < 0$; poiché $(x - a)^3 f(x) > 0$, deve risultare necessariamente $f(x) < 0$. Essendo $f$ continua in $a$, per il corollario della permanenza del segno (applicato al limite sinistro):
    $
      f(a) = lim_(x -> a^-) f(x) <= 0.
    $

  - *Per $x > a$:* si ha $(x - a)^3 > 0$, dunque dall'ipotesi $(x - a)^3 f(x) > 0$ segue $f(x) > 0$. Passando al limite destro, ancora per continuità e permanenza del segno:
    $
      f(a) = lim_(x -> a^+) f(x) >= 0.
    $

  Confrontando le due disuguaglianze $f(a) <= 0$ e $f(a) >= 0$, si conclude necessariamente che $f(a) = 0$.
]

// ============================================================
== Algebra dei limiti (schema rapido)
// ============================================================

Quando due funzioni tendono entrambe a limiti noti, ci si chiede se si possa calcolare il limite della loro somma, prodotto o quoziente combinando direttamente i due limiti. La risposta è positiva ogni volta che l'operazione su $Rbar$ è ben definita; nei pochi casi in cui i contributi competono o si compensano (le *forme indeterminate*), il risultato dipende dal comportamento fine delle singole funzioni.

#block(breakable: false)[
  Siano $f, g$ definite su un dominio comune $A = dom f inter dom g$ e $xbar in Rbar$ punto di accumulazione di $A$. Se #ipotesi[esistono entrambi i limiti]
  $
    lim_(x -> xbar) f(x) = ell_1 in Rbar, quad quad lim_(x -> xbar) g(x) = ell_2 in Rbar,
  $
]
allora valgono le seguenti regole (salvo le *forme indeterminate*):

- *Somma:*
  $
    lim_(x -> xbar) (f(x) + g(x)) = ell_1 + ell_2 quad ("forma indeterminata: " +infinity - infinity).
  $
- *Prodotto:*
  $
    lim_(x -> xbar) (f(x) dot g(x)) = ell_1 dot ell_2 quad ("forma indeterminata: " 0 dot infinity).
  $
- *Reciproco:* se $g(x) != 0$ in un intorno forato di $xbar$:
  #block(above: 0.45em, below: 0.45em)[
    #set list(spacing: 1.15em)
    - se $ell_2 in RR without {0}$, allora $lim_(x -> xbar) 1 / g(x) = 1 / ell_2$;
    - se $ell_2 = plus.minus infinity$, allora $lim_(x -> xbar) 1 / g(x) = 0$;
    - se $ell_2 = 0$ e $g(x) > 0$ (risp. $g(x) < 0$) in $B(xbar) inter A without {xbar}$, il limite vale $+infinity$ (risp. $-infinity$); se invece $g$ cambia segno in ogni intorno forato di $xbar$, il limite di $1/g(x)$ non esiste (vale comunque $lim_(x -> xbar) |1/g(x)| = +infinity$).
  ]
- *Rapporto:*
  $
    lim_(x -> xbar) f(x) / g(x) = ell_1 / ell_2 quad ("forme indeterminate: " 0 / 0 " e " infinity / infinity).
  $

#nota-attenzione(titolo: [Attenzione — Limiti in $Rbar$ e ipotesi dell’Algebra dei limiti], tag: [Feedback 22/01/2025 · 07/02/2025])[
  1. Il limite di una funzione, se esiste, è un elemento di $Rbar = RR union {-infinity, +infinity}$: *non scrivere mai* $lim g(x) = 0^+$ o $lim g(x) = 0^-$ come valore del limite (ad esempio $0^- != 0^+$ è falso, entrambi i limiti valgono $0$!). Per studiare $1/g(x)$ quando $lim g(x) = 0$ va precisato separatamente il segno di $g(x)$ in un intorno forato di $xbar$.
  2. La regola della somma $lim(f + g) = lim f + lim g$ vale *solo se esistono entrambi i limiti* (e non si ha $+infinity - infinity$): non si può spezzare la somma se uno dei due limiti non esiste (ad es. $lim_(x -> +infinity) (x^5 M(3x) + root(3, x))$, dove $M$ è la mantissa).
]

*Corollario:* Somma, prodotto e rapporto (con denominatore diverso da $0$) di funzioni continue in $xbar$ sono ancora funzioni continue in $xbar$.

=== Perché esistono sette forme indeterminate

A prima vista può sembrare strano che operazioni come $+infinity + (+infinity) = +infinity$ o $ell / (+infinity) = 0$ abbiano un risultato universale, mentre $+infinity - infinity$, $0 dot infinity$, $0 / 0$, $infinity / infinity$, $1^infinity$, $0^0$ e $infinity^0$ risultino *indeterminate*. La ragione sta nel fatto che $infinity$ non è un numero reale, bensì un comportamento asintotico: il limite di una combinazione dipende da *quale dei due fattori o addendi cresce o decresce più rapidamente*.

Per vederlo in concreto sulla forma $infinity / infinity$ (per $x -> +infinity$), consideriamo tre rapporti con numeratore e denominatore entrambi tendenti a $+infinity$:
$
  lim_(x -> +infinity) x / x^2 = 0, quad quad lim_(x -> +infinity) (3 x^2) / x^2 = 3, quad quad lim_(x -> +infinity) x^3 / x^2 = +infinity.
$
Pur partendo tutti dalla stessa etichetta formale $infinity / infinity$, i risultati sono rispettivamente zero, una costante finita arbitraria o infinito. Analogamente:
- nella forma $0 dot infinity$ per $x -> 0^+$, la coppia $f(x) dot g(x)$ può annullarsi ($x^2 dot 1/x -> 0$), stabilizzarsi su una costante ($x dot (5/x) -> 5$) oppure divergere ($x dot 1/x^2 -> +infinity$);
- nella forma $+infinity - infinity$ per $x -> +infinity$, differenze come $(x + 4) - x = 4$, $(x^2 - x) -> +infinity$ o $(sqrt(x^2 + 1) - x) -> 0$ mostrano che i due termini possono bilanciarsi, prevalere l'uno sull'altro oppure elidersi completamente.

Ancora più istruttive sono le tre forme indeterminate esponenziali: riscrivendo $f(x)^(g(x)) = e^(g(x) log f(x))$, tutte e tre si trasformano immediatamente nel prodotto all'esponente $g(x) log f(x)$ della forma $0 dot infinity$:
- in $1^infinity$ si ha $f(x) -> 1$ (quindi $log f(x) -> 0$) e $g(x) -> plus.minus infinity$: confrontando $(1 + 1/x)^x -> e$, $(1 + 1/x)^(x^2) -> +infinity$ e $(1 + 1/x^2)^x -> 1$ per $x -> +infinity$, l'esito dipende dall'equilibrio tra base ed esponente;
- in $0^0$ si ha $f(x) -> 0^+$ ($log f(x) -> -infinity$) e $g(x) -> 0$; in $infinity^0$ si ha $f(x) -> +infinity$ ($log f(x) -> +infinity$) e $g(x) -> 0$.

Al contrario, espressioni come $0^(+infinity) = 0$ (la base piccola viene elevata a potenza enorme) oppure $(+infinity)^(+infinity) = +infinity$ o $(1/2)^(+infinity) = 0$ *non* sono forme indeterminate perché i due contributi agiscono nella stessa direzione. Prima di avviare qualsiasi scomposizione o sviluppo asintotico, il primo passo è dunque sempre verificare se si tratti di una forma determinata oppure indeterminata.

// ============================================================
== Limite di funzione composta e funzioni $f(x)^(g(x))$
// ============================================================

Per le funzioni elementari possiamo valutare i limiti per continuità oppure analizzandone il comportamento asintotico agli estremi del dominio.

#esempio(titolo: "Esempio: funzione esponenziale")[
  Prendiamo $f(x) = 2^x$ definita su tutto $RR$ e calcoliamo i limiti per $x -> plus.minus infinity$:
  #align(center)[
    #include "figs/limiti_riassunto/limiti_riassunto-fig02.typ"
  ]
  $
    lim_(x -> +infinity) 2^x = +infinity, quad quad lim_(x -> -infinity) 2^x = 0.
  $
]

Nel calcolo dei limiti tramite cambio di variabile $y = f(x)$, è naturale chiedersi quando valga la sostituzione $lim_(x -> xbar) g(f(x)) = lim_(y -> y_0) g(y)$. In realtà serve una cautela precisa: la definizione di limite di $g(y)$ in $y_0$ *non controlla il valore $g(y_0)$*.

Ad esempio, se $g(y) = 0$ per $y != 0$ e $g(0) = 1$, mentre $f(x) equiv 0$, si ha $lim_(x -> 0) f(x) = 0$ e $lim_(y -> 0) g(y) = 0$, ma $g(f(x)) = g(0) = 1 --> 1 != 0$. A escludere questa anomalia serve l'ipotesi tecnica del punto 3 seguente.

*Teorema 1.5.1 (Limite della funzione composta).* Siano $f : dom f -> RR$ e $g : dom g -> RR$ tali che $xbar$ sia punto di accumulazione di $dom(g compose f)$. Se:
1. $exists lim_(x -> xbar) f(x) = y_0 in Rbar$;
2. $exists lim_(y -> y_0) g(y) = ell in Rbar$;
3. #ipotesi[*Ipotesi tecnica:* $g$ è continua in $y_0$, *oppure* esiste un intorno forato di $xbar$ in cui $f(x) != y_0$];

allora:
$
  lim_(x -> xbar) g(f(x)) = lim_(x -> xbar) (g compose f)(x) = ell.
$
_Precisazione tecnica:_ nel punto 1 si assume che $y_0$ sia di accumulazione per $dom g$; se invece $y_0 in dom g$ è un punto isolato (dove $g$ è automaticamente continua), si intende $ell = g(y_0)$.
#dimostrazione(titolo: "Dimostrazione (Teorema 1.5.1)")[
  Sia $B(ell)$ un intorno arbitrario di $ell$. Costruiamo l'intorno cercato di $xbar$ in tre passaggi:

  1. *Controllo su $g$ attorno a $y_0$:* per l'ipotesi (2) esiste un intorno $B(y_0)$ tale che
     $
       forall y in B(y_0) inter dom g without {y_0} ==> g(y) in B(ell)
     $
     (e, se $g$ è continua in $y_0$, l'appartenenza $g(y) in B(ell)$ vale anche per $y = y_0$).

  2. *Controllo su $f$ attorno a $xbar$:* per l'ipotesi (1), in corrispondenza dell'intorno $B(y_0)$ appena trovato esiste un intorno $B_1 (xbar)$ tale che
     $
       forall x in B_1 (xbar) inter dom f without {xbar} ==> f(x) in B(y_0).
     $

  3. *Composizione mediante l'ipotesi (3):* poniamo $B'(xbar) = B_1 (xbar) inter B(xbar)$, dove $B(xbar)$ è l'intorno fornito dalla condizione (3) se $g$ non è continua in $y_0$ (altrimenti $B'(xbar) = B_1 (xbar)$). Preso un qualunque $x in B'(xbar) inter dom(g compose f) without {xbar}$:
     - se $f(x) != y_0$, allora $f(x) in B(y_0) inter dom g without {y_0}$, quindi $g(f(x)) in B(ell)$;
     - se $f(x) = y_0$, la (3) assicura che $g$ è continua in $y_0$, quindi $g(f(x)) = g(y_0) in B(ell)$.

  In entrambi i casi risulta $g(f(x)) in B(ell)$, completando la dimostrazione.
]

*Corollario:* La composizione di funzioni continue è anch'essa una funzione continua.

=== Funzioni del tipo $f(x)^(g(x))$
Quando la base e l'esponente dipendono entrambi da $x$ (con la condizione essenziale #ipotesi[$f(x) > 0$]), non esistono regole dirette di algebra dei limiti sulla potenza; occorre trasformare l'espressione mediante l'identità esponenziale:
$
  f(x)^(g(x)) = e^(g(x) log f(x)).
$
In questo modo ci si riconduce allo studio del prodotto $g(x) log f(x)$ applicando poi la continuità (e i limiti agli estremi) della funzione esponenziale. Le corrispondenti *forme indeterminate esponenziali* nascono tutte dalla forma indeterminata $0 dot infinity$ all'esponente:
$
  1^infinity, quad quad 0^0, quad quad infinity^0.
$

#esempio(titolo: [Esempio svolto: riscrittura esponenziale di $f(x)^(g(x))$])[
  Calcoliamo $display(lim_(x -> +infinity) (3 + 1/x)^(2/x))$ riscrivendo in base $e$:
  $
    (3 + 1/x)^(2/x) = e^((2/x) log(3 + 1/x)).
  $
  Per $x -> +infinity$ si ha $log(3 + 1/x) -> log 3 in RR$ e $2/x -> 0$, quindi l'esponente tende a $0 dot log 3 = 0$. Per continuità di $e^y$ in $y = 0$, il limite vale $e^0 = 1$. _(I casi indeterminati come $(1 + 2/x)^x$, forma $1^infinity$, si risolvono con i limiti notevoli della Sez. 1.8.)_
]

// ============================================================
== Teoremi del confronto
// ============================================================

Molte funzioni oscillanti o complesse (come $x sin(1/x)$ o espressioni con la funzione mantissa) non ammettono un calcolo diretto per algebra dei limiti, ma si lasciano facilmente *maggiorare e minorare* mediante funzioni più semplici di cui conosciamo il limite. I teoremi del confronto traducono questo controllo geometrico in teoremi di passaggio al limite.

=== Primo teorema del confronto
Se in un intorno di $xbar$ una funzione sta sempre al di sotto di un'altra ed entrambe convergono, la disuguaglianza si mantiene nel limite. Come già visto per la permanenza del segno, anche una disuguaglianza stretta ($f < g$) garantisce al limite soltanto $ell_1 <= ell_2$.

*Teorema 1.6.1.* Siano $f, g : A -> RR$, $xbar in Rbar$ punto di accumulazione di $A$. Se:
1. $exists B(xbar)$ tale che $forall x in B(xbar) inter A without {xbar}$ valga $f(x) <= g(x)$;
2. #ipotesi[$exists lim_(x -> xbar) f(x) = ell_1 in Rbar$ ed $exists lim_(x -> xbar) g(x) = ell_2 in Rbar$];

allora $ell_1 <= ell_2$.

#dimostrazione(titolo: "Dimostrazione (caso finito)")[
  Supponiamo per assurdo che sia $ell_1 > ell_2$, e scegliamo come raggio comune:
  $
    epsilon = (ell_1 - ell_2) / 3 > 0.
  $
  In tal modo gli intorni $B_epsilon (ell_1) = (ell_1 - epsilon, ell_1 + epsilon)$ e $B_epsilon (ell_2) = (ell_2 - epsilon, ell_2 + epsilon)$ sono disgiunti e soddisfano $ell_2 + epsilon < ell_1 - epsilon$.

  Per definizione di limite esistono due intorni $B_1 (xbar)$ e $B_2 (xbar)$ tali che, sull'intorno comune $B'(xbar) = B(xbar) inter B_1 (xbar) inter B_2 (xbar)$ (escluso $xbar$), valgono simultaneamente $f(x) in B_epsilon (ell_1)$ e $g(x) in B_epsilon (ell_2)$, ossia:
  $
    g(x) < ell_2 + epsilon < ell_1 - epsilon < f(x),
  $
  in contraddizione con l'ipotesi $f(x) <= g(x)$ in un intorno forato di $xbar$.
]

#esempio[
  Prendiamo $f(x) = sin(x) + 10$ e $g(x) = e^(-x) + 100$: poiché $f(x) <= 11 < 100 < g(x)$ per ogni $x in RR$, se entrambe ammettono limite per $x -> xbar$, il limite di $f$ risulta minore o uguale a quello di $g$.
  #align(center)[
    #include "figs/limiti_riassunto/limiti_riassunto-fig03.typ"
  ]
]

*Caso infinito:* se $f(x) >= g(x)$ in un intorno forato di $xbar$ e $lim_(x -> xbar) g(x) = +infinity$, allora anche $f$ diverge a $+infinity$, cioè $lim_(x -> xbar) f(x) = +infinity$. Analogamente, se $f(x) <= g(x)$ e $lim_(x -> xbar) g(x) = -infinity$, allora $lim_(x -> xbar) f(x) = -infinity$. In questo caso basta dunque una sola disuguaglianza.

=== Secondo teorema del confronto (dei due carabinieri)

A differenza del Primo teorema del confronto — che richiede come ipotesi l'esistenza di entrambi i limiti — il Teorema dei due carabinieri è uno strumento *costruttivo di esistenza*: anche se a priori non sappiamo se $g(x)$ abbia limite, il fatto che resti intrappolata tra due funzioni convergenti allo *stesso* valore $ell$ la costringe a convergere a sua volta ad $ell$.

#domanda-esame(numero: 2, tag: [Esami 2017/18 · 22/01/2025])[Enunciare e dimostrare il Teorema del confronto (dei due carabinieri) nel caso di limite finito, ed enunciare la versione per il limite $+infinity$.]

#block(breakable: false)[
  *Teorema 1.6.2 (dei due carabinieri).* Siano $f, g, h : A -> RR$ e $xbar in Rbar$ punto di accumulazione di $A$. Supponiamo che:
  1. esistano #ipotesi[uguali] i limiti delle funzioni «esterne»:
     $
       lim_(x -> xbar) f(x) = lim_(x -> xbar) h(x) = ell in Rbar;
     $
  2. esista $B(xbar)$ tale che $forall x in B(xbar) inter A without {xbar}$ si abbia $f(x) <= g(x) <= h(x)$.

  Allora:
  $
    exists lim_(x -> xbar) g(x) = ell.
  $
]
_(Caso $+infinity$: se $g(x) >= f(x)$ in $B(xbar) inter A without {xbar}$ e $lim_(x -> xbar) f(x) = +infinity$, allora $lim_(x -> xbar) g(x) = +infinity$.)_

#dimostrazione(titolo: "Dimostrazione (caso finito)")[
  Fissato un intorno arbitrario $B_epsilon (ell) = (ell - epsilon, ell + epsilon)$, utilizziamo la definizione di limite per le due funzioni esterne:
  - esiste $B_1 (xbar)$ tale che $x in B_1 (xbar) inter A without {xbar} ==> ell - epsilon < f(x) < ell + epsilon$;
  - esiste $B_2 (xbar)$ tale che $x in B_2 (xbar) inter A without {xbar} ==> ell - epsilon < h(x) < ell + epsilon$.

  Consideriamo ora l'intorno comune $B'(xbar) = B(xbar) inter B_1 (xbar) inter B_2 (xbar)$. Per ogni $x in B'(xbar) inter A without {xbar}$ valgono sia le stime su $f$ e $h$, sia lo schiacciamento $f <= g <= h$:
  $
    ell - epsilon < f(x) <= g(x) <= h(x) < ell + epsilon ==> g(x) in B_epsilon (ell).
  $
  Poiché ciò vale per ogni $epsilon > 0$, è provata l'esistenza e l'uguaglianza $lim_(x -> xbar) g(x) = ell$.
]

In pratica la funzione $g$ è compressa tra le due funzioni $f$ e $h$, che si toccano in corrispondenza del limite: non le resta alcuno spazio per oscillare. Ne discende subito uno degli strumenti più usati nel calcolo dei limiti (*infinitesima per limitata*): se $lim_(x -> xbar) f(x) = 0$ e $g$ è limitata in un intorno forato di $xbar$ (cioè $|g(x)| <= M$), allora $-M|f(x)| <= f(x)g(x) <= M|f(x)|$, e poiché entrambi gli estremi tendono a $0$, per i due carabinieri segue:
$
  lim_(x -> xbar) f(x) g(x) = 0.
$

#fig-plot(
  include "figs/limiti_riassunto/limiti_riassunto-fig04.typ",
  caption: [Schiacciamento bilaterale: $f(x) <= g(x) <= h(x)$ con $lim_(x -> xbar) f(x) = lim_(x -> xbar) h(x) = ell$.],
)

#nota-attenzione(titolo: "Attenzione — Il Teorema dei Carabinieri non prova mai la non esistenza", tag: [Feedback 22/01/2025])[
  Da una disuguaglianza $f(x) <= g(x) <= h(x)$ con $lim f(x) != lim h(x)$ (ad es. $0 <= M(x) <= 1$ per la mantissa) *non* si può dedurre che $lim g(x)$ non esista: il teorema fornisce solo l'implicazione verso l'esistenza ($lim f = lim h = ell ==> lim g = ell$). Per dimostrare che un limite non esiste occorre il *teorema del limite sequenziale* esibendo due successioni con limiti distinti.
]

Per vedere il teorema dei carabinieri all'opera in due situazioni fondamentali del corso, seguiamo passo dopo passo come si costruiscono le maggiorazioni dall'alto e dal basso:

1. *Prodotto infinitesima per limitata ($lim_(x -> 0) x sin(1/x) = 0$):* per $x -> 0$ il fattore $sin(1/x)$ oscilla infinitamente tra $-1$ e $1$ e quindi *non* ammette limite; perciò l'algebra dei limiti non è applicabile. Tuttavia per ogni $x != 0$ vale $-1 <= sin(1/x) <= 1$; moltiplicando per $|x| > 0$ otteniamo la catena esplicita di disuguaglianze:
   $
     -|x| <= x sin(1/x) <= |x| quad (forall x in RR without {0}).
   $
   Poiché $lim_(x -> 0) (-|x|) = lim_(x -> 0) |x| = 0$, il Teorema 1.6.2 garantisce subito che esiste il limite centrale e vale $0$.
2. *Limite notevole trigonometrico ($lim_(x -> 0) (sin x)/x = 1$):* sulla circonferenza goniometrica, per ogni arco $x in (0, pi/2)$, confrontando le aree del triangolo inscritto $O A P$, del settore circolare di raggio $1$ e ampiezza $x$, e del triangolo rettangolo circoscritto $O A T$ si ottiene $1/2 sin x < 1/2 x < 1/2 tan x$ (ossia la catena di lunghezze $sin x < x < tan x$). Dividendo per $sin x > 0$ e passando ai reciproci si ottiene la stima bilaterale (valida per parità anche su $(-pi/2, 0)$):
   $
     cos x <= (sin x) / x <= 1 quad (0 < |x| < pi / 2).
   $
   Poiché per continuità $lim_(x -> 0) cos x = 1 = lim_(x -> 0) 1$, entrambe le funzioni di confronto convergono a $1$, fissando $(sin x)/x -> 1$.

#block(breakable: false)[
  #align(center)[
    #cetz.canvas(length: 2.2cm, {
      import cetz.draw: *
      let ang = 44deg
      let cx = calc.cos(ang)
      let sy = calc.sin(ang)
      let ty = calc.tan(ang)

      line((0, 0), (1, 0), (1, ty), close: true, fill: rgb("#f1f5f9"), stroke: none)
      arc((1, 0), start: 0deg, stop: ang, radius: 1, mode: "PIE", fill: c-fluido, stroke: none)
      line((0, 0), (1, 0), (cx, sy), close: true, fill: rgb("#b8d4f2"), stroke: none)

      line((-0.25, 0), (1.38, 0), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
      line((0, -0.22), (0, 1.25), stroke: 0.75pt + c-geo, mark: (end: "stealth", fill: c-geo, scale: 0.7))
      content((1.45, 0), text(size: 8.5pt)[$x$])
      content((0, 1.33), text(size: 8.5pt)[$y$])

      arc((1, 0), start: 0deg, stop: 90deg, radius: 1, stroke: 1.0pt + c-norm)
      arc((1, 0), start: 0deg, stop: ang, radius: 1, stroke: 1.9pt + c-norm)

      line((0, 0), (1, ty), stroke: 0.85pt + c-geo)
      line((1, 0), (cx, sy), stroke: 1.0pt + c-norm)

      line((cx - 0.06, 0), (cx - 0.06, 0.06), (cx, 0.06), stroke: 0.55pt + c-forza)
      line((cx, 0), (cx, sy), stroke: (paint: c-forza, dash: "dashed", thickness: 1.35pt))
      line((1, 0), (1, ty), stroke: 1.5pt + c-vel)

      arc((0.26, 0), start: 0deg, stop: ang, radius: 0.26, stroke: 0.75pt + c-geo)
      content((0.35, 0.14), text(size: 8pt)[$x$])

      for pt in ((0, 0), (1, 0), (cx, sy), (cx, 0), (1, ty)) {
        circle(pt, radius: 0.025, fill: c-geo, stroke: none)
      }

      content((-0.11, -0.11), text(size: 8pt)[$O$])
      content((cx - 0.05, -0.11), text(size: 8pt)[$H$])
      content((1.09, -0.11), text(size: 8pt)[$A(1,0)$])
      content((cx - 0.07, sy + 0.10), text(size: 8pt)[$P$])
      content((1.09, ty + 0.06), text(size: 8pt)[$T$])

      content((cx - 0.16, sy * 0.45), text(size: 8pt, fill: c-forza)[$sin x$])
      content((1.19, ty * 0.50), text(size: 8pt, fill: c-vel)[$tan x$])
      content((0.96, 0.61), text(size: 8pt, fill: c-norm)[$x$])
    })
  ]
  #dida[Confronto geometrico sulla circonferenza goniometrica per $x in (0, pi/2)$: $"Area"(O A P) < "Area"("settore" O A P) < "Area"(O A T)$, da cui $sin x < x < tan x$.]
]

#domanda-esame(numero: 3, tag: [Esami 2017/18 · 2020/21 · Feedback 22/01/2025])[Siano $f, g$ definite in un intorno forato di $xbar in Rbar$ con $f$ limitata e $lim_(x -> xbar) g(x) = +infinity$. Cosa si può affermare sui limiti di $f + g$, $f dot g$ e $f / g$? Dimostrare inoltre con i teoremi del confronto che se $lim_(x -> +infinity) h(x) = 0$ allora $lim_(x -> +infinity) h(x) M(x) = 0$, e se $lim_(x -> +infinity) h(x) = +infinity$ allora $lim_(x -> +infinity) (h(x) + M(x)) = +infinity$, dove $M$ è la mantissa.]

Poiché $f$ è limitata, esiste $K > 0$ tale che $-K <= f(x) <= K$ nell'intorno forato considerato. Non possiamo applicare l'algebra dei limiti perché $f$ non ha necessariamente limite, ma i teoremi del confronto danno subito risposte nette:

- *Somma $f + g$:* dalla disuguaglianza $f(x) + g(x) >= -K + g(x)$ e dal fatto che $-K + g(x) -> +infinity$, per il primo teorema del confronto segue $lim_(x -> xbar) (f(x) + g(x)) = +infinity$.
- *Quoziente $f / g$:* per $g(x) > 0$ (definitivamente in un intorno di $xbar$), vale la stima bilaterale
  $
    -K / g(x) <= f(x) / g(x) <= K / g(x).
  $
  Poiché entrambi gli estremi tendono a $0$, per il Teorema 1.6.2 (carabinieri) risulta $lim_(x -> xbar) f(x) / g(x) = 0$.
- *Prodotto $f dot g$:* non si può concludere nulla in generale, perché l'esito dipende da $f$ (può valere $0$ se $f equiv 0$, $+infinity$ se $f equiv 2$, oppure non esistere se $f(x) = sin x$ oscilla di segno mentre $g(x) -> +infinity$).

#dimostrazione(titolo: "Dimostrazione delle due proprietà con la mantissa")[
  Ricordiamo che la mantissa $M(x) = x - floor(x)$ soddisfa $0 <= M(x) < 1$ per ogni $x in RR$ (pur non ammettendo limite per $x -> +infinity$).

  - *Caso $lim_(x -> +infinity) h(x) = 0$:* per ogni $x in dom h$, essendo $M(x) >= 0$, moltiplicando $0 <= M(x) <= 1$ per $|h(x)| >= 0$ si ottiene $0 <= |h(x) M(x)| = |h(x)| M(x) <= |h(x)|$, da cui segue la doppia disuguaglianza:
    $
      -|h(x)| <= h(x) M(x) <= |h(x)|.
    $
    Poiché $lim_(x -> +infinity) (-|h(x)|) = lim_(x -> +infinity) |h(x)| = 0$, per il Teorema dei due carabinieri esiste ed è nullo il limite centrale: $lim_(x -> +infinity) h(x) M(x) = 0$.

  - *Caso $lim_(x -> +infinity) h(x) = +infinity$:* utilizzando la sola limitazione dal basso $M(x) >= 0$, per ogni $x in dom h$ risulta:
    $
      h(x) + M(x) >= h(x).
    $
    Essendo $lim_(x -> +infinity) h(x) = +infinity$, per il teorema del confronto nel caso infinito segue immediatamente che $lim_(x -> +infinity) (h(x) + M(x)) = +infinity$.

  Si noti come il risultato valga senza spezzare mai il limite mediante l'algebra dei limiti, che non sarebbe applicabile proprio perché $lim_(x -> +infinity) M(x)$ non esiste.
]

// ============================================================
== Successioni, Criteri e Numero $e$
// ============================================================

Una *successione* è una funzione $a : NN -> RR$ (o definita su ${n in NN : n >= n_0}$), indicata con $a_n$. L'unico punto di accumulazione di $NN$ in $Rbar$ è $+infinity$, quindi per le successioni ha senso studiare esclusivamente $lim_(n -> +infinity) a_n$. Tutte le definizioni di limite e i teoremi generali già visti valgono immutati scegliendo intorni $B(+infinity) = (M, +infinity)$.

- *Proprietà definitiva e frequente:* una successione soddisfa una proprietà *definitivamente* se esiste $N in NN$ tale che la proprietà vale per ogni $n > N$ (i primi finiti termini non alterano mai il limite); la soddisfa *frequentemente* se per ogni $N in NN$ esiste almeno un indice $n > N$ in cui essa vale.
- *Limitatezza e sottosuccessioni:* ogni successione *convergente* è necessariamente *limitata*. Una *sottosuccessione* $a_(n_k)$ è estratta tramite una successione strettamente crescente di indici $n_1 < n_2 < dots$: se $a_n -> ell in Rbar$, ogni sua sottosuccessione converge a $ell$; inoltre *ogni successione reale ammette almeno una sottosuccessione monotona*. Vale in particolare il *criterio pari/dispari*: $exists lim_(n -> +infinity) a_n = ell <==> lim_(k -> +infinity) a_(2k) = lim_(k -> +infinity) a_(2k+1) = ell$ (chiave per $(-1)^n$ e $q^n$ con $q <= -1$).
- *Teorema di Bolzano-Weierstrass:* ogni successione *limitata* ammette almeno una sottosuccessione convergente. (Questo risultato sostituisce, sui numeri reali, l'assenza di limite quando una successione oscilla dentro un intervallo chiuso e limitato, ed è la chiave della dimostrazione di Weierstrass.)
- *Successioni monotone:* una successione monotona $(a_n)$ ammette sempre limite in $Rbar$ (uguale a $sup_(n in NN) a_n$ se crescente, a $inf_(n in NN) a_n$ se decrescente); in particolare, ogni successione (definitivamente) monotona e limitata converge.

*Proposizione (Limite della successione geometrica).* Sia $q in RR$. Al variare della base $q$ risulta:
$
  lim_(n -> +infinity) q^n = cases(
    +infinity & "se " q > 1,
    1 & "se " q = 1,
    0 & "se " |q| < 1,
    text("non esiste (indeterminata)") & "se " q <= -1.
  )
$

=== Criterio del rapporto
Per successioni a termini positivi (tipiche con fattoriali ed esponenziali), il rapporto fra termini consecutivi misura la velocità di crescita geometrica. Sia #ipotesi[$a_n > 0$ definitivamente] e supponiamo che esista il limite:
$
  lim_(n -> +infinity) a_(n+1) / a_n = ell in Rbar.
$
Allora:
- se $ell > 1 ==> lim_(n -> +infinity) a_n = +infinity$;
- se $ell < 1 ==> lim_(n -> +infinity) a_n = 0$.
_(Se $ell = 1$ il criterio non dà informazioni: ad es. $a_n = n$ e $b_n = 1/n$ hanno entrambe rapporto tendente a $1$.)_

#dimostrazione(titolo: "Dimostrazione (Criterio del rapporto)")[
  - *Caso $ell < 1$:* scegliamo $epsilon > 0$ tale che $q = ell + epsilon < 1$. Esiste $n_0$ tale che per ogni $n >= n_0$ vale $0 < a_(n+1) < q a_n$, da cui iterando $n - n_0 + 1$ volte si ottiene:
    $
      0 < a_(n+1) < q^(n - n_0 + 1) a_(n_0).
    $
    Poiché $0 < q < 1$, si ha $q^(n - n_0 + 1) -> 0$ per $n -> +infinity$; per i due carabinieri $lim_(n -> +infinity) a_n = 0$.
  - *Caso $ell > 1$:* se $ell in RR$, scegliamo $epsilon > 0$ tale che $q = ell - epsilon > 1$; se $ell = +infinity$, fissiamo direttamente un qualunque $q > 1$ (per definizione di limite $+infinity$). In entrambi i casi esiste $n_0$ tale che per ogni $n >= n_0$ vale $a_(n+1) > q a_n$, ossia:
    $
      a_(n+1) > q^(n - n_0 + 1) a_(n_0) --> +infinity quad (n -> +infinity).
    $

  Restano così dimostrati entrambi i casi del criterio.
]

#esempio(titolo: [Esempio svolto (Criterio del rapporto)])[
  Calcoliamo $display(lim_(n -> +infinity) 2^n / (n!))$. Poiché $a_n = 2^n / (n!) > 0$, studiamo il rapporto consecutivo:
  $
    a_(n+1) / a_n = (2^(n+1) / ((n+1)!)) dot (n! / 2^n) = 2 / (n + 1) --> 0 < 1 quad (n -> +infinity),
  $
  quindi per il criterio del rapporto $lim_(n -> +infinity) 2^n / (n!) = 0$.
]

=== Criterio della radice
#block(breakable: false)[
  Sia #ipotesi[$a_n >= 0$ definitivamente] e supponiamo che esista il limite:
  $
    lim_(n -> +infinity) root(n, a_n) = ell in Rbar.
  $
  Allora:
  - se $ell > 1 ==> lim_(n -> +infinity) a_n = +infinity$;
  - se $ell < 1 ==> lim_(n -> +infinity) a_n = 0$.
]

#dimostrazione(titolo: "Dimostrazione (Criterio della radice)")[
  - *Caso $ell < 1$:* scegliamo $epsilon > 0$ tale che $q = ell + epsilon < 1$. Esiste $n_0$ tale che per ogni $n >= n_0$ vale $0 <= root(n, a_n) < q$, quindi:
    $
      0 <= a_n < q^n --> 0 quad (n -> +infinity),
    $
    e per i due carabinieri risulta $a_n -> 0$.
  - *Caso $ell > 1$:* se $ell in RR$, scegliamo $epsilon > 0$ tale che $q = ell - epsilon > 1$; se $ell = +infinity$, fissiamo direttamente un qualunque $q > 1$ (per definizione di limite $+infinity$). Definitivamente vale $root(n, a_n) > q$, da cui $a_n > q^n -> +infinity$.

  Ciò completa la dimostrazione del criterio.
]

#esempio(titolo: [Esempio svolto (Criterio della radice)])[
  Calcoliamo $display(lim_(n -> +infinity) (n / (2n + 1))^n)$. Essendo $a_n >= 0$, la radice $n$-esima elimina subito l'esponente:
  $
    root(n, a_n) = n / (2n + 1) --> 1/2 < 1 quad (n -> +infinity),
  $
  dunque per il criterio della radice $lim_(n -> +infinity) (n / (2n + 1))^n = 0$.
]

=== Il numero $e$ e Gerarchie degli infiniti
La successione $a_n = (1 + 1/n)^n$ è strettamente crescente e limitata superiormente (compresa tra $2$ e $3$), quindi per il teorema sulle successioni monotone converge a un limite finito, il *numero di Nepero* $e$:
$
  lim_(n -> +infinity) (1 + 1/n)^n = e approx 2","71828...
$
Dal confronto tra crescita logaritmica, polinomiale, esponenziale e fattoriale discende la scala delle *gerarchie tra infiniti*, verificabile rapidamente tramite il criterio del rapporto.

#nota-metodo(titolo: "Gerarchie tra infiniti")[
  - *Successioni ($n -> +infinity$):*
    $
      (log_a n)^p << n^q << c^n << n! << n^n quad (a > 1, space p > 0, space q > 0, space c > 1).
    $
  - *Funzioni ($x -> +infinity$):*
    $
      (log_a x)^p << x^q << c^x << x^x quad (a > 1, space p > 0, space q > 0, space c > 1).
    $
]

=== Teorema ponte e funzioni periodiche

Il risultato seguente crea il ponte fondamentale fra limiti di funzioni reali e limiti di successioni: in positivo è raramente comodo perché richiede la verifica su *tutte* le successioni convergenti a $xbar$, ma in negativo è lo strumento canonico per provare che un limite non esiste.

*Teorema 1.7.1 (Limite sequenziale — Ponte tra funzioni e successioni).* Sia $f : A -> RR$ e $xbar in Rbar$ punto di accumulazione di $A$. Allora:
$
  lim_(x -> xbar) f(x) = ell <==> forall (x_n) subset.eq A without {xbar} " con " x_n -> xbar " si ha " f(x_n) -> ell.
$
_(Utilizzo in negativo: se si individuano due successioni $x_n -> xbar$ e $y_n -> xbar$ tali che $f(x_n)$ e $f(y_n)$ tendono a limiti diversi, oppure una successione per cui $f(x_n)$ non ha limite, allora $lim_(x -> xbar) f(x)$ non esiste.)_

#domanda-esame(numero: 4, tag: [Esame 22/01/2025])[Fornire la definizione di funzione periodica $g : RR -> RR$ e dimostrare che per una funzione periodica non costante (es. la mantissa $M(x)$ o $M(2x)$) non esiste $lim_(x -> +infinity) g(x)$.]

*Definizione 1.7.2 (Funzione periodica) e non esistenza del limite.* Una funzione $g : RR -> RR$ si dice *periodica* di periodo $T > 0$ se $g(x + T) = g(x)$ per ogni $x in RR$ (da cui per induzione $g(x + n T) = g(x)$ per ogni $n in NN$). \
*Proposizione:* Se $g : RR -> RR$ è periodica di periodo $T > 0$ e #ipotesi[non costante] su $RR$, allora $lim_(x -> +infinity) g(x)$ *non esiste*.

#dimostrazione(titolo: "Dimostrazione")[
  1. *Scelta di due valori distinti:* poiché $g$ non è costante su $RR$, esistono due punti $x_1, x_2 in RR$ tali che $g(x_1) != g(x_2)$.

  2. *Costruzione delle due successioni:* definiamo $a_n = x_1 + n T$ e $b_n = x_2 + n T$. Per $n -> +infinity$ entrambe divergono a $+infinity$, ma per periodicità risultano costanti con valori distinti:
     $
       g(a_n) = g(x_1) quad "e" quad g(b_n) = g(x_2) quad forall n in NN.
     $

  3. *Conclusione sequenziale:* passando al limite sulle due successioni si ottiene
     $
       lim_(n -> +infinity) g(a_n) = g(x_1) != g(x_2) = lim_(n -> +infinity) g(b_n),
     $
     dunque per il Teorema 1.7.1 il limite $lim_(x -> +infinity) g(x)$ non esiste. _(Per la mantissa $M(alpha x)$ con $alpha > 0$ di periodo $T = 1/alpha$, basta scegliere $x_1 = 0$ e $x_2 = 1/(2 alpha)$, ottenendo $M(0) = 0 != 1/2 = M(1/2)$.)_
]

=== Limiti laterali di funzioni monotone

#block(breakable: false)[
  Per una funzione $f : A -> RR$ monotona su un semintorno forato $U without {xbar} subset.eq A$ (dove $U$ è un intorno laterale di $xbar in RR$ oppure un intorno di $plus.minus infinity$), il limite laterale esiste sempre in $Rbar$ e coincide con $sup$ o $inf$ su $U without {xbar}$ secondo lo schema seguente:
  #v(0.4em)
  #table(
    columns: (auto, 1fr, 1fr),
    align: (left, center, center),
    fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
    table.header(
      text(fill: c-tabella-head-text, weight: "bold")[Monotonia di $f$],
      text(fill: c-tabella-head-text, weight: "bold")[Limite da sinistra ($x -> xbar^-$) o $x -> +infinity$],
      text(fill: c-tabella-head-text, weight: "bold")[Limite da destra ($x -> xbar^+$) o $x -> -infinity$],
    ),
    [*Crescente*], [$sup f$], [$inf f$],
    [*Decrescente*], [$inf f$], [$sup f$],
  )
]

In particolare, per una funzione monotona su un intervallo $(a, b)$, in ogni punto interno $xbar in (a, b)$ esistono *finiti* sia il limite sinistro $f(xbar^-)$ sia il limite destro $f(xbar^+)$, e vale:
$
  f(xbar^-) <= f(xbar) <= f(xbar^+) quad ("se " f " è crescente; versi opposti " f(xbar^-) >= f(xbar) >= f(xbar^+) " se " f " è decrescente").
$
Una funzione monotona *non può quindi oscillare* né avere discontinuità di seconda specie interne, ma solo al più salti dove $f(xbar^-) != f(xbar^+)$ (in quantità al più numerabile). Agli estremi $a^+$ e $b^-$ esistono sempre i limiti in $Rbar$, finiti se e solo se $f$ è limitata su $(a, b)$.

*Corollario (Limite di funzione monotona da una sola successione).* _Se $f$ è monotona in un intorno laterale di $xbar$ ed esiste una successione $(x_n)$ convergente a $xbar$ da quel lato ($x_n != xbar$) tale che $lim_(n -> +infinity) f(x_n) = ell in Rbar$, allora $lim_(x -> xbar^plus.minus) f(x) = ell$._ _(Infatti il limite laterale di $f$ esiste a priori per monotonia, e per il teorema ponte deve coincidere con il limite lungo $(x_n)$.)_

#domanda-esame(numero: 5, tag: [Esami 2015/16 · 2017/18])[Dimostrare che se $f$ è crescente su $(0, 1]$, allora $lim_(x -> 1^-) f(x) <= f(1)$, e mostrare che la disuguaglianza stretta $<$ è falsa in generale. Esibire poi un controesempio a «$f$ strettamente decrescente e positiva su $(0, 1) ==> lim_(x -> 1^-) f(x) > 0$» e dimostrare che se $f$ è crescente su $(3, 5)$, allora $lim_(x -> 3^+) f(x)$ non può essere $+infinity$.]

#dimostrazione(titolo: "Dimostrazione e controesempi")[
  1. *Funzione crescente su $(0, 1]$:* poiché $f$ è crescente, esiste certamente $lim_(x -> 1^-) f(x) in Rbar$; inoltre per ogni $x in (0, 1)$ vale la maggiorazione $f(x) <= f(1)$. Passando al limite per $x -> 1^-$ (corollario della permanenza del segno / confronto) si ottiene:
     $
       lim_(x -> 1^-) f(x) <= f(1).
     $
     L'eventuale disuguaglianza stretta $<$ è *falsa* in generale: ad esempio per $f(x) = x$ (crescente e continua su $(0, 1]$) vale $lim_(x -> 1^-) x = 1 = f(1)$.

  2. *Controesempio con stretta decrescenza e positività su $(0, 1)$:* la funzione $f(x) = 1 - x$ è strettamente decrescente e strettamente positiva ($1 - x > 0$) per ogni $x in (0, 1)$, ma
     $
       lim_(x -> 1^-) (1 - x) = 0,
     $
     quindi il limite non è strettamente positivo.

  3. *Funzione crescente su $(3, 5)$ ed estremo sinistro:* essendo $f$ crescente su $(3, 5)$, esiste certamente $ell = lim_(x -> 3^+) f(x) in Rbar$. Fissato ad esempio $x_0 = 4 in (3, 5)$, per ogni $x in (3, 4)$ risulta $f(x) <= f(4)$. Passando al limite per $x -> 3^+$ segue:
     $
       lim_(x -> 3^+) f(x) <= f(4) in RR,
     $
     dunque $lim_(x -> 3^+) f(x)$ non può in alcun caso valere $+infinity$.
]

// ============================================================
== Limiti notevoli
// ============================================================

#block(breakable: false)[
  Dal limite fondamentale del numero $e$ e dal teorema del limite sequenziale si ricavano i tre limiti fondamentali che governano le forme $1^infinity$:
  $
    lim_(n -> +infinity) (1 + 1/n)^n = e ==> cases(
      display(lim_(x -> +infinity) (1 + 1/x)^x = e),
      display(lim_(x -> -infinity) (1 + 1/x)^x = e),
      display(lim_(x -> 0) (1 + x)^(1/x) = e).
    )
  $
]

#dimostrazione(titolo: [Dimostrazione per $x -> -infinity$], breakable: false)[
  Poniamo $t = -x$, quindi per $x -> -infinity$ si ha $t -> +infinity$:
  $
    lim_(x -> -infinity) (1 + 1/x)^x &= lim_(t -> +infinity) (1 - 1/t)^(-t) = lim_(t -> +infinity) (t/(t - 1))^t \
    &= lim_(t -> +infinity) (1 + 1/(t - 1))^(t - 1 + 1) = lim_(t -> +infinity) underbrace((1 + 1/(t - 1))^(t - 1), -> e) dot underbrace((1 + 1/(t - 1)), -> 1) = e,
  $
  come volevasi dimostrare.
]

Più in generale, negli esercizi compaiono continuamente forme $1^infinity$ del tipo $(1 + k / x)^(c x + d)$ per $x -> plus.minus infinity$ (con $k, c, d in RR$). Conviene capire subito perché la traslazione additiva $d$ all'esponente non alteri il risultato mentre $k$ e $c$ si moltiplicano: per $k != 0$ e $x -> plus.minus infinity$, riscrivendo
$
  (1 + k / x)^(c x + d) = [(1 + 1 / (x / k))^(x / k)]^(c k) dot underbrace((1 + k / x)^d, -> 1^d = 1) --> e^(c k)
$
_(per $k = 0$ il limite vale banalmente $1 = e^0$)_.
Analogamente, tutta la colonna destra della tavola seguente discende dalla linearizzazione locale attorno a $x = 0$: affermare che $sin(x)/x -> 1$, $(e^x - 1)/x -> 1$ oppure $log(1 + x)/x -> 1$ significa geometricamente che in $(0, f(0))$ le tre curve $sin x$, $e^x - 1$ e $log(1 + x)$ sono tutte tangenti alla bisettrice $y = x$, mentre $1 - cos x tilde x^2 / 2$ si appiattisce tangenzialmente sull'asse $x$ in modo quadratico.

#block(breakable: false)[
  #table(
    columns: (1fr, 1fr),
    fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
    text(fill: c-tabella-head-text, weight: "bold")[Esponenziali e logaritmici],
    text(fill: c-tabella-head-text, weight: "bold")[Potenze e trigonometrici],
    [#stack(spacing: 7pt, [$display(lim_(x -> +infinity) (1 + k/x)^x = e^k) quad (k in RR)$], [$display(lim_(x -> +infinity) (1 + 1/(x+a))^x = e) quad (a in RR)$])],
    [$display(lim_(x -> 0) ((1 + x)^alpha - 1) / x = alpha) quad (forall alpha in RR)$],
    [#stack(spacing: 7pt, [$display(lim_(x -> 0) (log(1 + x)) / x = 1)$], [$display(lim_(x -> 0) (log_a (1 + x)) / x = 1 / (log a)) quad (a > 0, space a != 1)$])],
    [#stack(spacing: 7pt, [$display(lim_(x -> 0) sin(x) / x = 1)$], [$display(lim_(x -> 0) tan(x) / x = 1)$])],
    [#stack(spacing: 7pt, [$display(lim_(x -> 0) (e^x - 1) / x = 1)$], [$display(lim_(x -> 0) (a^x - 1) / x = log a) quad (a > 0)$])],
    [#stack(spacing: 7pt, [$display(lim_(x -> 0) (1 - cos x) / x^2 = 1/2)$], [$display(lim_(x -> 0) arctan(x) / x = 1)$])],
  )
]

Dalla gerarchia tra esponenziali, potenze e logaritmi (unita all'identità $A^B = e^(B log A)$ per $A > 0, space B in RR$) seguono inoltre, per ogni $alpha > 0$ e $a > 1$:
$
  lim_(x -> -infinity) |x|^alpha a^x = 0, quad quad lim_(x -> 0^+) x^alpha log_a x = 0.
$

#esempio(titolo: "Esempi rapidi con i limiti notevoli")[
  1. $lim_(x -> +infinity) (1 + 2/x)^x = e^2$ (dalla formula $(1 + k/x)^x -> e^k$ con $k = 2$).
  2. Per il rapporto tra seno e logaritmo per $x -> 0$:
     $
       lim_(x -> 0) frac(sin(3x), log(1 + 2x)) = lim_(x -> 0) frac(sin(3x), 3x) dot frac(2x, log(1 + 2x)) dot 3/2 = 1 dot 1 dot 3/2 = 3/2.
     $
]

// ============================================================
== Simboli di Landau, Ordini e Parte Principale
// ============================================================

Quando due espressioni tendono entrambe a zero o all'infinito, i simboli di Landau forniscono una notazione compatta per descrivere la *velocità relativa* con cui si annullano o divergono, isolando il termine dominante (*parte principale*) ed eliminando gli errori trascurabili.

Sia $A$ il dominio comune alle funzioni considerate e ai loro reciproci, e sia $xbar in Rbar$ un punto di accumulazione di $A$.

=== Simboli di Landau ($tilde$, $asymp$, $cal(O)$, $o$)
1. *Stesso ordine di grandezza ($asymp$):* $f asymp g$ per $x -> xbar <==> display(lim_(x -> xbar) f(x) / g(x) = k in RR without {0})$. Significa che $f$ e $g$ crescono o decrescono con la stessa scala asintotica, a meno di un fattore costante non nullo $k$.
2. *Equivalenza asintotica ($tilde$):* $f tilde g$ per $x -> xbar <==> display(lim_(x -> xbar) f(x) / g(x) = 1)$. È il caso particolare $k = 1$ ed è una vera relazione di equivalenza.
3. *$cal(O)$ grande:* $f in cal(O)(g)$ per $x -> xbar$ se esistono $M > 0$ e $B(xbar)$ tali che $|f(x)| <= M |g(x)|$ per ogni $x in B(xbar) inter A without {xbar}$. Esprime il fatto che $f$ resta *dominata* da $g$, anche se il rapporto $f/g$ oscilla senza avere limite. In particolare $cal(O)(1)$ indica le funzioni localmente limitate in $xbar$.
4. *$o$ piccolo:* $f in o(g)$ (spesso scritto $f = o(g)$) per $x -> xbar$ se $display(lim_(x -> xbar) f(x) / g(x) = 0)$, ossia $f$ è *strettamente trascurabile* rispetto a $g$ vicino a $xbar$. In particolare, $o(1)$ è l'insieme delle funzioni infinitesime per $x -> xbar$, e vale la riscrittura fondamentale:
   $
     f tilde g " per " x -> xbar <==> f = g + o(g) " per " x -> xbar.
   $
   *Relazioni strutturali, algebra di $cal(O)$ e $o$, Formula di Stirling:*
   - *Catena di implicazioni:* per $x -> xbar$, $f tilde g ==> f asymp g ==> f in cal(O)(g) <== f in o(g)$, e vale inoltre $f asymp g <==> (f in cal(O)(g) " e " g in cal(O)(f))$.
   - *Proprietà algebriche di $cal(O)$ e $o$:*
     #block(breakable: false, above: 0.4em, below: 0.4em)[
       #table(
         columns: (auto, 1fr),
         fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
         table.header(
           text(fill: c-tabella-head-text, weight: "bold")[Operazione],
           text(fill: c-tabella-head-text, weight: "bold")[Identità valide per $x -> xbar$ ($lambda in RR$)],
         ),
         [Somma e scalari], [$o(g) + o(g) = o(g)$, $quad cal(O)(g) + cal(O)(g) = cal(O)(g)$, $quad lambda dot o(g) = o(g)$, $quad lambda dot cal(O)(g) = cal(O)(g)$],
         [Prodotti], [$cal(O)(g_1) dot cal(O)(g_2) = cal(O)(g_1 g_2)$, $quad o(g_1) dot cal(O)(g_2) = o(g_1 g_2)$, $quad f dot o(g) = o(f g)$],
         [Transitività], [$f_1 = o(f_2) and f_2 = cal(O)(g) ==> f_1 = o(g)$],
         [Compatibilità], [$tilde$ e $asymp$ sono compatibili con prodotti e quozienti (non con le somme con cancellazione)],
       )
     ]
   - *Cautela con l'esponenziale:* in generale da $f_1 tilde f_2$ *non* segue $e^(f_1) tilde e^(f_2)$ (es. $x + 1 tilde x$ per $x -> +infinity$, ma $e^(x+1) / e^x = e != 1$).
   - *Formula di Stirling ($n -> +infinity$):* $display(n! tilde sqrt(2 pi n) (n / e)^n)$.

=== Ordini di infinitesimo e di infinito
#block(breakable: false)[
  #set list(spacing: 0.9em)
  - Due funzioni $f, g$ si dicono *infinitesime* in $xbar$ se $lim_(x -> xbar) f(x) = lim_(x -> xbar) g(x) = 0$:
    - se $lim_(x -> xbar) f(x)/g(x) = 0$ ($f in o(g)$), $f$ tende a zero più velocemente ed ha *ordine superiore* rispetto a $g$;
    - se $lim_(x -> xbar) |f(x)/g(x)| = +infinity$ ($g in o(f)$), $f$ ha *ordine inferiore* rispetto a $g$.
]
#block(breakable: false)[
  #set list(spacing: 0.9em)
  - Due funzioni $f, g$ si dicono *infinite* in $xbar$ se $lim_(x -> xbar) |f(x)| = lim_(x -> xbar) |g(x)| = +infinity$:
    - se $lim_(x -> xbar) f(x)/g(x) = 0$ ($f in o(g)$), $f$ diverge più lentamente ed ha *ordine inferiore* rispetto a $g$;
    - se $lim_(x -> xbar) |f(x)/g(x)| = +infinity$ ($g in o(f)$), $f$ ha *ordine superiore* rispetto a $g$.
]
- Se $lim_(x -> xbar) |f(x)/g(x)|$ non esiste (es. $x sin(1/x)$ rispetto a $x$ per $x -> 0$), le due funzioni sono *non confrontabili*.

#esempio[
  Per $x -> 0$, siano $p(x) = x^2$ e $q(x) = x^10$: entrambe sono infinitesime e
  $
    lim_(x -> 0) q(x) / p(x) = lim_(x -> 0) x^8 = 0,
  $
  dunque $q(x) = o(p(x))$ ($q$ è un infinitesimo di ordine superiore). Per $x -> +infinity$, invece, $p(x)/q(x) -> 0$, quindi $p(x) = o(q(x))$: in tal caso $x^2$ è un infinito di ordine inferiore rispetto a $x^10$.
]

=== Parte principale di una funzione

#domanda-esame(numero: 6, tag: [Esame 07/02/2025])[Definire cosa si intende per ordine di infinitesimo (o di infinito) e parte principale di una funzione $f$ rispetto a una funzione campione $g$ per $x -> xbar$.]

Per misurare quantitativamente l'ordine rispetto a una scala fissa scegliamo una funzione campione $g(x)$ dipendente dal punto limite $xbar$:
1. per $xbar in RR$: infinitesimo campione $g(x) = abs(x - xbar)$ (oppure $x - xbar$ quando $alpha in NN_+$), infinito campione $g(x) = 1 / abs(x - xbar)$ (oppure $1 / (x - xbar)$ quando $alpha in NN_+$);
2. per $xbar = plus.minus infinity$: infinitesimo campione $g(x) = 1 / abs(x)$, infinito campione $g(x) = abs(x)$.

*Definizione 1.9.1 (Ordine e parte principale).* Siano $f, g in o(1)$ per $x -> xbar$ (oppure entrambe infinite per $x -> xbar$), con $g(x) > 0$ in un intorno forato di $xbar$ quando $alpha in.not ZZ$. Se esiste $alpha > 0$ tale che:
$
  lim_(x -> xbar) f(x) / ([g(x)]^alpha) = k in RR without {0} quad ("ossia " f(x) = k [g(x)]^alpha + o([g(x)]^alpha)),
$
allora $alpha$ è l'*ordine* di infinitesimo (risp. di infinito) di $f$ rispetto al campione $g$, e la funzione $p(x) = k [g(x)]^alpha$ si dice *parte principale* di $f$ in $xbar$.

Occorre ricordare che non tutte le funzioni possiedono un ordine reale rispetto al campione potenza: ad esempio $e^x$ cresce più velocemente di qualsiasi $x^alpha$ per $x -> +infinity$, mentre $log x$ cresce più lentamente di qualsiasi $x^alpha$ ($alpha > 0$), e $x sin(1/x)$ oscilla impedendo l'esistenza del limite per $x -> 0$.

=== Principio di eliminazione dei termini trascurabili (P.E.T.T.)
Il *P.E.T.T.* formalizza una regola intuitiva fondamentale: dentro una somma, un termine infinitesimo (o infinito) di ordine strettamente più piccolo rispetto a quello dominante non incide sul comportamento asintotico di un prodotto o di un quoziente:
$
  lim_(x -> xbar) (f(x) + o(f(x))) / (g(x) + o(g(x))) = lim_(x -> xbar) f(x) / g(x).
$

#dimostrazione(titolo: "Dimostrazione (P.E.T.T.)", breakable: false)[
  Scriviamo $f_1 (x) = f(x)(1 + h_1 (x))$ con $h_1 (x) -> 0$ e $g_1 (x) = g(x)(1 + h_2 (x))$ con $h_2 (x) -> 0$ per $x -> xbar$. Raccogliendo le parti principali:
  $
    lim_(x -> xbar) (f(x) + o(f(x))) / (g(x) + o(g(x))) = lim_(x -> xbar) f(x) / g(x) dot (1 + h_1 (x)) / (1 + h_2 (x)) = lim_(x -> xbar) f(x) / g(x),
  $
  che giustifica l'eliminazione degli $o$-piccolo a numeratore e denominatore.
]

#esempio[
  1. Calcoliamo $display(lim_(x -> +infinity) (e^x + x) / (e^(2x) + log x))$. Poiché $x = o(e^x)$ e $log x = o(e^(2x))$ per la gerarchia degli infiniti, applicando il P.E.T.T.:
     $
       lim_(x -> +infinity) (e^x + o(e^x)) / (e^(2x) + o(e^(2x))) = lim_(x -> +infinity) e^x / e^(2x) = lim_(x -> +infinity) 1 / e^x = 0.
     $
  2. Determiniamo ordine e parte principale per $x -> 0$ di $f(x) = 1 - cos x + x^3$: dal limite notevole $1 - cos x = x^2 / 2 + o(x^2)$ e dal fatto che $x^3 = o(x^2)$, segue $f(x) = x^2 / 2 + o(x^2)$. Pertanto $f$ è un infinitesimo di ordine $alpha = 2$ con parte principale $p(x) = x^2 / 2$.
]

#nota-attenzione(titolo: "Attenzione — P.E.T.T. nelle somme vs prodotti", tag: [Feedback 13/06/2025])[
  Il P.E.T.T. si applica ai singoli *addendi* rispetto alla parte dominante della somma ($x + log x = x + o(x)$ per $x -> +infinity$), *mai nei prodotti* ($lim (x log x)/x = lim log x = +infinity != 1$), e *non* può essere applicato sostituendo separatamente i termini di una somma in cui i termini dominanti si cancellano ($f tilde f_1, g tilde g_1$ non implica $f + g tilde f_1 + g_1$).
]

*Perché la sostituzione asintotica fallisce nelle somme:* consideriamo per $x -> 0$ il limite:
$
  lim_(x -> 0) (e^x - 1 - x) / x^2.
$
Sostituendo meccanicamente $e^x - 1 tilde x$, si otterrebbe $(x - x)/x^2 = 0$, perdendo il termine quadratico reale $x^2 / 2$.

Scrivere invece correttamente $e^x - 1 = x + o(x)$ produce il rapporto $o(x) / x^2$, che è indeterminato e segnala subito che l'arresto al primo ordine non è sufficiente. Sviluppando al secondo ordine $e^x = 1 + x + x^2/2 + o(x^2)$ _(anticipando la formula di Taylor del Cap. 3)_ si ricava il risultato corretto $1/2$: l'$o$-piccolo impedisce di perdere termini significativi dopo una cancellazione.

=== Proprietà degli $o$-piccoli e somma di infinitesimi

#domanda-esame(numero: 7, tag: [Esami 2016/17 · 2020/21 · 2021/22])[Date due funzioni $f, g$ infinitesime dello stesso ordine rispetto a $phi.alt (x)$ per $x -> xbar$, è vero o falso che la somma $f + g$ è sempre un infinitesimo dello stesso ordine? Dimostrare inoltre che per $x -> +infinity$ e $k in ZZ$, se $f(x) = o(x^k)$ allora $f(x) = o(x^(k+1))$, e stabilire se da $f(x) = o(2x^2 - 1)$ per $x -> +infinity$ segue $e^(f(x)) = o(e^(2x^2 - 1))$.]

La prima affermazione è *falsa*, perché nella somma $f + g$ le parti principali possono elidersi esattamente lasciando sopravvivere un resto di ordine superiore (o la funzione nulla).

Ad esempio, per $x -> 0$ rispetto al campione $phi.alt (x) = x$, le funzioni
$
  f(x) = x + x^2 quad "e" quad g(x) = -x + x^2
$
sono entrambe infinitesime di ordine $1$ (risultando $f(x)/x -> 1$ e $g(x)/x -> -1$), ma la loro somma è $(f + g)(x) = 2x^2$, che ha ordine $2 != 1$.

#dimostrazione(titolo: "Dimostrazione delle due proprietà con gli o-piccoli")[
  1. *Scala delle potenze ($o(x^k) ==> o(x^(k+1))$ per $x -> +infinity$):* per ipotesi vale
     $
       lim_(x -> +infinity) f(x) / x^k = 0.
     $
     Riscrivendo il quoziente per $x^(k+1)$ come prodotto di due fattori convergenti:
     $
       lim_(x -> +infinity) f(x) / x^(k+1) = lim_(x -> +infinity) (f(x) / x^k dot 1 / x) = 0 dot 0 = 0,
     $
     il che prova che $f(x) = o(x^(k+1))$ per $x -> +infinity$.

  2. *Esponenziale di un $o$-piccolo ($e^(f(x)) = o(e^(2x^2 - 1))$):* la relazione è *vera*. Infatti, per l'ipotesi $f(x) = o(2x^2 - 1)$ si ha $lim_(x -> +infinity) f(x) / (2x^2 - 1) = 0$; studiando il rapporto dei due esponenziali otteniamo:
     $
       e^(f(x)) / e^(2x^2 - 1) = exp(f(x) - (2x^2 - 1)) = exp((2x^2 - 1) (f(x) / (2x^2 - 1) - 1)).
     $
     Poiché per $x -> +infinity$ si ha $2x^2 - 1 -> +infinity$ e $f(x)/(2x^2 - 1) - 1 -> -1$, l'esponente tende a $+infinity dot (-1) = -infinity$, e pertanto
     $
       lim_(x -> +infinity) e^(f(x)) / e^(2x^2 - 1) = 0 ==> e^(f(x)) = o(e^(2x^2 - 1)).
     $

  Entrambe le proprietà sugli ordini all'infinito restano così dimostrate.
]

// ============================================================
== Asintoti
// ============================================================

Gli asintoti descrivono le rette alle quali il grafico $y = f(x)$ si avvicina indefinitamente in corrispondenza dei bordi del dominio (finiti o infiniti).

Sia $f : A -> RR$:
- *Asintoto verticale:* se $x_0 in RR$ è punto di accumulazione da destra di $A$ e $lim_(x -> x_0^+) f(x) = plus.minus infinity$, la retta $x = x_0$ è *asintoto verticale destro*; analogamente da sinistra ($lim_(x -> x_0^-) f(x) = plus.minus infinity$). Se entrambi i limiti laterali sono infiniti (anche con segno opposto), $x = x_0$ è *asintoto verticale*.
- *Asintoto orizzontale:* la retta $y = ell in RR$ è asintoto orizzontale per $x -> +infinity$ (risp. $-infinity$) se:
  $
    lim_(x -> +infinity) f(x) = ell quad (text("risp. ") lim_(x -> -infinity) f(x) = ell).
  $
- *Asintoto obliquo:* se $lim_(x -> +infinity) |f(x)| = +infinity$, il grafico può avvicinarsi a una retta non orizzontale $y = m x + q$ ($m != 0$), cioè soddisfare $lim_(x -> +infinity) [f(x) - (m x + q)] = 0$ — equivalentemente $f(x) = m x + q + o(1)$ per $x -> +infinity$ (risp. $-infinity$). Ciò accade se e solo se esistono finiti entrambi i limiti:
  $
    m = lim_(x -> +infinity) f(x) / x in RR without {0} quad "e" quad q = lim_(x -> +infinity) (f(x) - m x) in RR
  $
  (e analogamente per $x -> -infinity$). Si noti che l'asintoto orizzontale e l'asintoto obliquo per $x -> +infinity$ si escludono a vicenda. Come *condizione necessaria*, se $f$ ammette asintoto obliquo per $x -> plus.minus infinity$ allora $f$ ha ordine di infinito $1$ rispetto a $x$; il *viceversa è falso* (ad es. $f(x) = x + log x$ ha ordine $1$ rispetto a $x$, ma $f(x) - x = log x -> +infinity$, quindi non possiede asintoto obliquo).

#esempio(titolo: "Esempio: ricerca dell'asintoto obliquo")[
  Studiamo gli asintoti di $f(x) = sqrt(x^2 + 2x)$ per $x -> +infinity$ e $x -> -infinity$. Per $x -> +infinity$ si ha $f(x) -> +infinity$, quindi cerchiamo un eventuale asintoto obliquo:
  $
    m_+ = lim_(x -> +infinity) sqrt(x^2 + 2x) / x = lim_(x -> +infinity) sqrt(1 + 2/x) = 1,
  $
  e razionalizzando per trovare $q_+$:
  $
    q_+ = lim_(x -> +infinity) (sqrt(x^2 + 2x) - x) = lim_(x -> +infinity) (2x) / (sqrt(x^2 + 2x) + x) = 1.
  $
  Dunque per $x -> +infinity$ il grafico ha asintoto obliquo $y = x + 1$. Per $x -> -infinity$, poiché $sqrt(x^2) = |x| = -x$, si ha $m_- = lim_(x -> -infinity) (-x sqrt(1 + 2/x)) / x = -1$ e razionalizzando:
  $
    q_- = lim_(x -> -infinity) (sqrt(x^2 + 2x) + x) = lim_(x -> -infinity) (2x) / (sqrt(x^2 + 2x) - x) = lim_(x -> -infinity) (2x) / (-x sqrt(1 + 2/x) - x) = -1,
  $
  con asintoto obliquo distinto $y = -x - 1$.
]

// ============================================================
== Discontinuità, Singolarità e Funzioni Continue su Intervalli
// ============================================================

=== Punti di discontinuità e singolarità

#domanda-esame(numero: 8, tag: [Esami 2017/18 · 22/01/2025 · 13/06/2025])[Dare la definizione di punto di discontinuità e di singolarità, classificarne le tipologie (eliminabile, salto, seconda specie) e definire il prolungamento per continuità.]

È essenziale distinguere se il punto critico appartiene o meno al dominio assegnato di $f$:
- Un punto $x_0 in A = dom f$ (di accumulazione per $A$) si dice *punto di discontinuità* se $lim_(x -> x_0) f(x) != f(x_0)$ oppure il limite non esiste.
- Un punto $x_0 in.not A$ tale che un intorno forato $(x_0 - delta, x_0) union (x_0, x_0 + delta)$ sia contenuto in $A$ per qualche $delta > 0$ si dice *singolarità* di $f$ (la funzione non è definita in $x_0$, ma lo è subito a destra e a sinistra).

In entrambi i casi distinguiamo tre situazioni in base al comportamento dei due limiti laterali:

1. *Discontinuità / singolarità eliminabile:* esiste finito $lim_(x -> x_0) f(x) = m in RR$ (con $m != f(x_0)$ se $x_0 in A$, oppure con $x_0 in.not A$). In tal caso l'anomalia riguarda un solo punto ed è possibile eliminarla definendo il *prolungamento per continuità*:
   $
     tilde(f)(x) = cases(
       f(x) & "se " x in A without {x_0},
       m & "se " x = x_0,
     )
   $
   che risulta continua in $x_0$ per costruzione, poiché $lim_(x -> x_0) tilde(f)(x) = m = tilde(f)(x_0)$.

#figrid(
  [
    *Esempio (prolungamento continuo):* la funzione $display(f(x) = (x^2 - 1)/(x - 1))$ non è definita in $x_0 = 1$ (singolarità eliminabile). Poiché $lim_(x -> 1) f(x) = 2$, il prolungamento continuo su tutto $RR$ è $tilde(f)(x) = x + 1$ con $tilde(f)(1) = 2$.
  ],
  include "figs/limiti_riassunto/limiti_riassunto-fig05.typ",
  columns: (0.95fr, 1.05fr),
)

#figrid(
  [
    2. *Discontinuità / singolarità di prima specie (o di tipo salto):* $x_0$ è punto di accumulazione da destra e da sinistra ed esistono finiti entrambi i limiti laterali, ma risultano diversi:
       $
         lim_(x -> x_0^-) f(x) = ell_- in RR, quad lim_(x -> x_0^+) f(x) = ell_+ in RR, quad ell_- != ell_+.
       $
       La quantità con segno $[f]_(x_0) = ell_+ - ell_- != 0$ (di ampiezza $|ell_+ - ell_-| > 0$) misura il *salto* di $f$ in $x_0$. _(Un salto non è mai eliminabile cambiando $f$ nel solo punto $x_0$.)_
  ],
  include "figs/limiti_riassunto/limiti_riassunto-fig06.typ",
  columns: (0.95fr, 1.05fr),
)

#figrid(
  [
    3. *Discontinuità / singolarità di seconda specie:* comprende tutti i casi restanti, ossia quando almeno uno dei due limiti laterali *non esiste* oppure vale $plus.minus infinity$. Ad esempio $f(x) = 1/x$ (estesa con $f(0) = 0$) in $x_0 = 0$ ha:
       $
         lim_(x -> 0^-) f(x) = -infinity, quad lim_(x -> 0^+) f(x) = +infinity.
       $
  ],
  include "figs/limiti_riassunto/limiti_riassunto-fig07.typ",
  columns: (0.95fr, 1.05fr),
)
#mappa-decisionale([Classificazione rapida di discontinuità e singolarità in $x_0$])[
  Calcola $lim_(x -> x_0^-) f(x) = ell_-$ e $lim_(x -> x_0^+) f(x) = ell_+$:
  - $ell_- = ell_+ = m in RR$: *eliminabile* ($x_0 in dom f$ con $f(x_0) != m$ è discontinuità; $x_0 in.not dom f$ è singolarità).
  - $ell_-, ell_+ in RR$ con $ell_- != ell_+$: *prima specie (salto)* di ampiezza $|ell_+ - ell_-|$.
  - almeno uno tra $ell_-, ell_+$ vale $plus.minus infinity$ oppure non esiste: *seconda specie*.
]

=== Continuità su intervalli e funzioni continue a tratti
Una funzione $f : A -> RR$ si dice *continua su $A$* se è continua in ogni punto di $A$.
In particolare, una funzione definita su un intervallo $I$ è *continua a tratti* su $I$ se è continua ovunque tranne al più in un insieme finito o *localmente finito* di punti (cioè tale che ogni intervallo chiuso e limitato $[a, b]$ ne contenga solo un numero finito, come $ZZ$) in cui ammette limiti destro e sinistro finiti (discontinuità a salto o eliminabili).

=== Esempio guidato: prolungamento continuo con parametri

Negli esercizi sulle singolarità eliminabili si chiede spesso di determinare uno o più parametri reali affinché una funzione risulti prolungabile con continuità in un punto critico. Consideriamo per $x != 0$:
$
  f(x) = frac(e^(a x) - 1 - b x, x^2) quad (a, b in RR).
$
Sviluppando l'esponenziale per $x -> 0$ al secondo ordine $e^(a x) = 1 + a x + (a^2 / 2) x^2 + o(x^2)$ _(anticipando la formula di Taylor del Cap. 3)_, il numeratore diventa:
$
  e^(a x) - 1 - b x = (a - b) x + a^2 / 2 x^2 + o(x^2).
$
Distinguendo i due possibili comportamenti del termine lineare $(a - b) x$:
- se $b != a$, il termine dominante a numeratore è $(a - b)x != 0$, quindi $f(x) tilde (a - b) / x$, che diverge a $+infinity$ e $-infinity$ con segni opposti per $x -> 0^+$ e $x -> 0^-$ (*singolarità di seconda specie*, non eliminabile);
- se invece $b = a$, il termine di primo grado si annulla esattamente lasciando:
  $
    lim_(x -> 0) f(x) = lim_(x -> 0) frac((a^2 / 2) x^2 + o(x^2), x^2) = a^2 / 2 in RR.
  $
Pertanto $f$ ammette una singolarità *eliminabile* in $x_0 = 0$ se e solo se $b = a$, e in tal caso l'unico prolungamento per continuità su tutto $RR$ si ottiene ponendo $tilde(f)(0) = a^2 / 2$.

#nota-esame(titolo: [Nota d’esame — Rigore su dominio, simmetrie e continuità])[
  Dai feedback delle prove scritte (`22/01/2025`, `07/02/2025`, `13/06/2025`, `09/09/2025`):
  - *Dominio assegnato dal testo:* se il testo specifica $f : (-2, 2) -> RR$ o $f : [0, +infinity) -> RR$, quello è il dominio di $f$ e non va mai contraddetto (ad es. escludendo $0$ quando è incluso nel testo).
  - *Spiegazioni complete:* una lista di soli valori finali di limiti o asintoti senza motivazione non riceve punteggio pieno. Se si sfrutta la parità o disparità per ridurre i calcoli, i valori di *tutti* i limiti e asintoti simmetrici vanno comunque scritti esplicitamente.
  - *Continuità globale:* anche quando il problema chiede di classificare un singolo punto eccezionale (es. $x = 0$), occorre sempre motivare perché $f$ è continua nel *resto del dominio* (somma/prodotto/composizione di funzioni continue elementari).
]

=== Teorema degli zeri e Teorema dei valori intermedi
Un punto $xbar in A$ si dice *zero* di $f$ se $f(xbar) = 0$, e *punto fisso* se $f(xbar) = xbar$. Quando una funzione continua attraversa l'asse delle ascisse su un intervallo senza salti, deve necessariamente toccarlo almeno una volta.

#domanda-esame(numero: 9, tag: [Esami 2017/18 · 2019/20 · 2020/21])[Enunciare il Teorema di esistenza degli zeri e dimostrarlo (metodo di bisezione), precisando perché nessuna ipotesi può essere omessa.]

*Teorema 1.11.1 (Esistenza degli zeri).* Sia #ipotesi[$f : [a, b] -> RR$ continua su tutto $[a, b]$]. Se #ipotesi[$f(a) dot f(b) < 0$] (segni discordi agli estremi), allora esiste almeno un punto $c in (a, b)$ tale che $f(c) = 0$.

Tutte e tre le ipotesi — continuità su tutto il chiuso $[a, b]$, dominio intervallare (privo di interruzioni) e discordanza di segno agli estremi — sono essenziali. Se manca la continuità, una funzione a salto può cambiare segno senza mai annullarsi; se il dominio è sconnesso (es. $1/x$ su $[-1, 1] without {0}$) il passaggio da negativo a positivo avviene attraversando la singolarità; inoltre il teorema garantisce l'esistenza ma *non* l'unicità dello zero (come mostrato nella figura seguente, dove compaiono tre zeri; l'unicità segue aggiungendo la stretta monotonia).

#align(center)[
  #include "figs/limiti_riassunto/limiti_riassunto-fig08.typ"
]
#dida[Teorema degli zeri: la continuità su $[a, b]$ garantisce almeno un attraversamento dell'asse $x$.]

La dimostrazione per bisezione non è soltanto teorica, ma fornisce anche un algoritmo numerico concreto per approssimare la radice: ad ogni passo si dimezza l'intervallo mantenendo la discordanza di segno ai nuovi estremi, e gli intervalli inscatolati si restringono a un unico punto $c$.

Negli esercizi d'esame, il Teorema degli zeri si applica spesso anche su intervalli *illimitati* come $RR$ o $(0, +infinity)$: se $f : RR -> RR$ è continua e soddisfa $lim_(x -> -infinity) f(x) < 0$ e $lim_(x -> +infinity) f(x) > 0$, esistono due numeri reali $a < b$ tali che $f(a) < 0$ e $f(b) > 0$, quindi il teorema applicato a $[a, b]$ assicura almeno uno zero su $RR$.

Per dimostrarne poi l'*unicità*, basta verificare la *stretta monotonia* di $f$ sull'intervallo, che implica l'iniettività. Ad esempio, $f(x) = e^x + x$ è continua su $RR$ con limiti $minus.plus infinity$ agli estremi (quindi ammette uno zero) ed è somma di due funzioni strettamente crescenti ($e^x$ e $x$); perciò è strettamente crescente e lo zero $c in (-1, 0)$ è *unico*. *(Corollario di intersezione: se $f, g$ sono continue su $[a, b]$ con $f(a) < g(a)$ e $f(b) > g(b)$, applicando il Teorema 1.11.1 a $h = f - g$ si ottiene almeno un punto $c in (a, b)$ tale che $f(c) = g(c)$.)*

#dimostrazione(titolo: "Dimostrazione (metodo di bisezione)")[
  Supponiamo $f(a) < 0$ e $f(b) > 0$ (il caso opposto segue applicando il ragionamento a $-f$), e poniamo $a_0 = a$, $b_0 = b$.

  1. *Costruzione iterativa degli intervalli dimezzati:* al passo $n$, considerato il punto medio $m_n = (a_n + b_n)/2$ di $[a_n, b_n]$:
     - se $f(m_n) = 0$, abbiamo trovato lo zero $c = m_n$ e la dimostrazione termina;
     - se $f(m_n) < 0$, scegliamo la metà destra ponendo $a_(n+1) = m_n$ e $b_(n+1) = b_n$;
     - se $f(m_n) > 0$, scegliamo la metà sinistra ponendo $a_(n+1) = a_n$ e $b_(n+1) = m_n$.

  2. *Monotonia e convergenza delle due successioni di estremi:* se l'algoritmo non si arresta in un numero finito di passi, otteniamo due successioni tali che:
     $
       a <= a_n < b_n <= b, quad f(a_n) < 0, quad f(b_n) > 0, quad b_n - a_n = (b - a) / 2^n.
     $
     Poiché $(a_n)$ è crescente e limitata superiormente da $b$, mentre $(b_n)$ è decrescente e limitata inferiormente da $a$, esistono finiti $c_1 = lim_(n -> +infinity) a_n$ e $c_2 = lim_(n -> +infinity) b_n$. Passando al limite su $b_n - a_n = (b - a)/2^n -> 0$, segue che coincidono:
     $
       c_1 = c_2 = c in [a, b].
     $

  3. *Passaggio al limite per continuità:* poiché $f$ è continua in $c$, applicando il corollario della permanenza del segno alle due successioni si ottiene:
     $
       cases(
         display(f(c) = lim_(n -> +infinity) f(a_n) <= 0),
         display(f(c) = lim_(n -> +infinity) f(b_n) >= 0)
       ) ==> f(c) = 0.
     $

  Infine $c != a$ e $c != b$ poiché $f(a) < 0$ e $f(b) > 0$, dunque $c in (a, b)$ ed è lo zero cercato.
]

Il Teorema dei valori intermedi generalizza immediatamente il risultato dagli zeri a qualsiasi livello intermedio $y_0$: graficamente significa che una funzione continua trasforma intervalli in intervalli, senza mai omettere alcun valore intermedio tra quelli assunti.

#domanda-esame(numero: 10, tag: [Esami 2021/22 · 2022/23])[Enunciare il Teorema dei valori intermedi e giustificarne il legame con il Teorema degli zeri e con la trasformazione di intervalli.]

*Teorema 1.11.2 (dei valori intermedi).* Se #ipotesi[$f : [a, b] -> RR$ è continua], allora assume tutti i valori compresi tra $f(a)$ e $f(b)$: per ogni $y_0$ compreso tra $f(a)$ e $f(b)$ esiste $c in [a, b]$ tale che $f(c) = y_0$. Più in generale, se $f$ è continua su un intervallo $I$, la sua immagine $f(I)$ è un intervallo.

#dimostrazione[
  Se $y_0 = f(a)$ oppure $y_0 = f(b)$, la tesi è immediata scegliendo rispettivamente $c = a$ o $c = b$.

  Supponiamo quindi $f(a) < y_0 < f(b)$ (il caso $f(b) < y_0 < f(a)$ è analogo) e introduciamo la funzione ausiliaria continua $h(x) = f(x) - y_0$ su $[a, b]$. Agli estremi essa assume segni discordi:
  $
    h(a) = f(a) - y_0 < 0 quad "e" quad h(b) = f(b) - y_0 > 0.
  $
  Per il Teorema 1.11.1 degli zeri esiste quindi $c in (a, b)$ tale che $h(c) = 0$, ossia $f(c) = y_0$.

  _(Se cade la continuità il teorema è falso: ad esempio $f(x) = x$ su $[0, 1)$ e $f(x) = 3x$ su $[1, 2]$ ha immagine $[0, 1) union [3, 6]$, che non è un intervallo.)_
]

- *Corollario (esistenza di punti fissi):* ogni funzione continua $f : [a, b] -> [a, b]$ ammette almeno un punto fisso $c in [a, b]$ (basta applicare il Teorema degli zeri a $g(x) = f(x) - x$, osservando che $g(a) = f(a) - a >= 0$ e $g(b) = f(b) - b <= 0$).
- *Corollario (radice reale dei polinomi di grado dispari):* ogni polinomio a coefficienti reali di grado dispari ammette almeno una radice reale (poiché i limiti per $x -> plus.minus infinity$ hanno segni opposti).
- *Caratterizzazione degli intervalli:* un sottoinsieme $I subset.eq RR$ è un intervallo se e solo se, per ogni $a, b, c in RR$ con $a < b < c$, da $a, c in I$ segue $b in I$.

=== Teorema di Weierstrass e Limitatezza locale

In $RR$ un sottoinsieme *chiuso e limitato* si dice *compatto* (Teorema di Heine-Borel; il prototipo è l'intervallo $[a, b]$). Mentre il Teorema dei valori intermedi assicura che l'immagine $f(I)$ è un intervallo (privo di interruzioni), il Teorema di Weierstrass garantisce che su un compatto $[a, b]$ l'immagine abbia anche un punto minimo e un punto massimo effettivamente raggiunti dalla funzione, cioè sia un intervallo chiuso $[m, M]$.

#domanda-esame(numero: 11, tag: [Esami 2015/16 · 2022/23])[Enunciare e dimostrare il Teorema di Weierstrass e mostrare con controesempi l'essenzialità di ciascuna ipotesi.]

*Teorema 1.11.3 (Weierstrass).* Se #ipotesi[$f : [a, b] -> RR$ è continua] su un #ipotesi[intervallo chiuso e limitato $[a, b]$], allora $f$ ammette almeno un punto di *minimo assoluto* $x_m in [a, b]$ e almeno un punto di *massimo assoluto* $x_M in [a, b]$:
$
  forall x in [a, b], quad m = f(x_m) <= f(x) <= f(x_M) = M.
$

La dimostrazione si articola in tre passaggi chiave: costruzione di una successione massimizzante, estrazione convergente su compatti tramite Bolzano-Weierstrass e identificazione del limite per continuità.

#dimostrazione(titolo: "Dimostrazione (Weierstrass)")[
  1. *Successione massimizzante:* sia $M = sup {f(x) : x in [a, b]} in Rbar$. Per caratterizzazione dell'estremo superiore (sia se $M in RR$ sia se $M = +infinity$), esiste una successione $(x_n) subset.eq [a, b]$ tale che:
     $
       lim_(n -> +infinity) f(x_n) = M.
     $

  2. *Estrazione tramite Bolzano-Weierstrass e chiusura:* poiché $[a, b]$ è limitato, $(x_n)$ è limitata e ammette dunque una sottosuccessione $(x_(n_k))$ convergente a un limite reale $x_M in RR$. Poiché $[a, b]$ è chiuso ($a <= x_(n_k) <= b$), per il teorema del confronto si ha $x_M in [a, b]$.

  3. *Continuità e finitezza di $M$:* essendo $f$ continua in $x_M$, per il teorema del limite sequenziale risulta:
     $
       M = lim_(k -> +infinity) f(x_(n_k)) = f(x_M) in RR.
     $

  Pertanto $M$ è finito ed è assunto in $x_M in [a, b]$, che è dunque punto di massimo assoluto. In modo del tutto analogo (a partire da $m = inf f$) si prova l'esistenza del minimo assoluto $x_m in [a, b]$.
]

*Corollario 1:* $f : [a, b] -> RR$ continua è *limitata* su $[a, b]$ e la sua immagine è esattamente $f([a, b]) = [m, M]$. \
*Corollario 2 (Variante di Weierstrass su intervalli aperti o illimitati $(a, b)$):* sia $f : (a, b) -> RR$ continua, con $-infinity <= a < b <= +infinity$ (intendendo $x -> -infinity$ se $a = -infinity$ e $x -> +infinity$ se $b = +infinity$):
- se $lim_(x -> a^+) f(x) = lim_(x -> b^-) f(x) = +infinity$, allora $f$ è limitata inferiormente e ammette *minimo assoluto*;
- se $lim_(x -> a^+) f(x) = lim_(x -> b^-) f(x) = -infinity$, allora $f$ è limitata superiormente e ammette *massimo assoluto*.


#block(breakable: false)[
  *Essenzialità delle ipotesi (controesempi):*
  - se manca la *continuità*, $f(x) = x$ per $x in [0, 1)$ e $f(1) = 0$ su $[0, 1]$ ha $sup f = 1$ ma non ammette massimo assoluto;
  - se l'intervallo *non è chiuso*, $f(x) = log x$ su $(0, 1]$ è continua ma non è limitata inferiormente (manca il minimo); analogamente $f(x) = x$ su $(0, 1)$ è limitata ma priva sia di massimo sia di minimo;
  - se l'intervallo *non è limitato*, $f(x) = arctan x$ su $[0, +infinity)$ è continua e limitata, ma non raggiunge il proprio $sup = pi/2$.
]

Questi tre controesempi chiariscono perché la dimostrazione sfrutti la *compattezza* di $[a, b]$:
- la *limitatezza* impedisce alle successioni massimizzanti di divergere all'infinito lungo un asintoto orizzontale (come per $e^(-x)$ su $[0, +infinity)$);
- la *chiusura* impedisce al punto limite $x_M$ di appartenere alla frontiera esclusa dal dominio (come in $x = 1$ per $(0, 1)$);
- la *continuità* in $x_M$ impedisce che $f$ presenti una discontinuità in $x_M$ rendendo il valore estremo irraggiungibile.

#align(center)[
  #include "figs/limiti_riassunto/limiti_riassunto-fig09.typ"
]
#dida[Esempio geometrico di Weierstrass su $[-2, 2]$: $f(x) = x^2$ raggiunge il massimo $M = 4$ agli estremi e il minimo $m = 0$ all'interno.]

*Teorema 1.11.4 (Limitatezza locale per funzioni continue).* Sia $f : A -> RR$. Se $f$ è continua in $xbar in A$, allora esiste un intorno $B(xbar)$ tale che $f|_(A inter B(xbar))$ è limitata. _(A differenza di Weierstrass, questa proprietà vale localmente attorno a un singolo punto di continuità senza richiedere un intervallo chiuso.)_

=== Applicazioni teoriche su continuità, non iniettività e composti

#domanda-esame(numero: 12, tag: [Esami 2015/16 · 2021/22 · 2022/23])[1. Dimostrare che una funzione continua $f : [1, 3] -> RR$ tale che $f(1) = -3$, $f(2) = -2$ e $f(3) = -4$ non è iniettiva. 2. Se $f$ è continua su $[a, b]$ e $g$ è crescente su $RR$, dimostrare che $g compose f$ ha massimo e minimo assoluti su $[a, b]$. 3. Stabilire se il Teorema dei valori intermedi vale su un'unione disgiunta $[a, b] union [c, d]$.]

Tutti e tre i quesiti combinano i teoremi globali sulle funzioni continue (Valori Intermedi, Zeri e Weierstrass) con l'ipotesi strutturale che il dominio sia un singolo intervallo chiuso e limitato.

#dimostrazione(titolo: "Dimostrazioni e controesempio")[
  1. *Non iniettività tramite Teorema dei valori intermedi:* consideriamo un valore intermedio tra $-3$ e $-2$, ad esempio $y_0 = -2","5$:
     - su $[1, 2]$, $f$ è continua e $f(1) = -3 < -2","5 < -2 = f(2)$, dunque esiste $c_1 in (1, 2)$ tale che $f(c_1) = -2","5$;
     - su $[2, 3]$, $f$ è continua e $f(3) = -4 < -2","5 < -2 = f(2)$, dunque esiste $c_2 in (2, 3)$ tale che $f(c_2) = -2","5$.
     Poiché $c_1 in (1, 2)$ e $c_2 in (2, 3)$ sono distinti ($c_1 != c_2$) ma $f(c_1) = f(c_2) = -2","5$, la funzione $f$ non è iniettiva.

  2. *Estremi globali di $g compose f$ con $g$ crescente:* poiché $f$ è continua sul compatto $[a, b]$, per il Teorema di Weierstrass ammette minimo assoluto $m = f(x_m)$ e massimo assoluto $M = f(x_M)$, cioè $m <= f(x) <= M$ per ogni $x in [a, b]$. Essendo $g$ crescente su $RR$ (anche senza continuità di $g$), preservando le disuguaglianze si ottiene:
     $
       g(m) <= g(f(x)) <= g(M) quad forall x in [a, b].
     $
     Poiché $g(m) = (g compose f)(x_m)$ e $g(M) = (g compose f)(x_M)$, i valori $g(m)$ e $g(M)$ sono rispettivamente il minimo e il massimo assoluti di $g compose f$ su $[a, b]$.

  3. *Fallimento su unione disgiunta di intervalli:* su $[a, b] union [c, d]$ con $b < c$ il Teorema dei valori intermedi è *falso*, perché il dominio non è un intervallo. Ad esempio $f : [0, 1] union [2, 3] -> RR$ definita da $f(x) = 0$ su $[0, 1]$ e $f(x) = 1$ su $[2, 3]$ è continua sul proprio dominio, ma la sua immagine ${0, 1}$ non contiene alcun valore intermedio in $(0, 1)$.
]

=== Funzioni continue e funzioni inverse
Sappiamo in generale che una funzione iniettiva su un insieme sconnesso può non essere monotona (ad esempio $1/x$ su $RR without {0}$). Quando però il dominio è un intervallo e la funzione è continua, il Teorema dei valori intermedi forza la monotonia stretta e assicura la continuità dell'inversa:
- Una funzione continua e iniettiva su un intervallo $I$ è necessariamente *strettamente monotona* su $I$.
- *Caratterizzazione della continuità per funzioni strettamente monotone:* se $f : I -> RR$ è strettamente monotona su un intervallo $I$, allora *$f$ è continua su $I$ se e solo se $f(I)$ è un intervallo* (una discontinuità a salto aprirebbe un'interruzione nell'immagine).
- *Continuità della funzione inversa:* se $f : I -> RR$ è continua e strettamente monotona su un intervallo $I$, allora $f^(-1) : f(I) -> I$ è anch'essa *continua* e *strettamente monotona* (dello stesso verso di $f$) sull'intervallo $J = f(I)$.

*Perché su un intervallo continuità + iniettività implicano stretta monotonia:* per assurdo, se $f$ non fosse monotona esisterebbero tre punti $x_1 < x_2 < x_3$ in $I$ che violano la monotonia (es. $f(x_1) < f(x_2)$ e $f(x_2) > f(x_3)$). Scelto un livello $y_0$ tra $max(f(x_1), f(x_3))$ e $f(x_2)$, il Teorema dei valori intermedi fornisce un punto in $(x_1, x_2)$ e uno distinto in $(x_2, x_3)$ con la stessa quota $y_0$, contraddicendo l'iniettività.

#fig-plot(
  include "figs/limiti_riassunto/limiti_riassunto-fig12.typ",
  caption: [Dimostrazione per assurdo della stretta monotonia: se $f$ non è monotona su un intervallo, una retta orizzontale $y = y_0$ interseca il grafico in almeno due punti distinti, violando l'iniettività.],
)

Se invece il dominio *non* è un intervallo (come $[0, 1) union [2, 3]$ o $RR without {0}$), una funzione continua e iniettiva può non essere monotona o avere inversa discontinua (es. $f(x) = x$ su $[0, 1)$ e $f(x) = x - 1$ su $[2, 3)$, la cui inversa ha un salto in $y = 1$). Geometricamente, il grafico di $f^(-1)$ è il simmetrico di $Gamma(f)$ rispetto alla bisettrice $y = x$.

Come esempio tipico d'esame in cui questi risultati garantiscono l'esistenza dell'inversa anche senza poterla scrivere in forma elementare, consideriamo $f(x) = x + e^x$ su tutto $RR$. Poiché sia $x$ sia $e^x$ sono funzioni continue e strettamente crescenti su $RR$, anche la loro somma $f$ è continua e strettamente crescente su $RR$ (e dunque iniettiva); inoltre:
$
  lim_(x -> -infinity) (x + e^x) = -infinity, quad quad lim_(x -> +infinity) (x + e^x) = +infinity,
$
quindi per il Teorema dei valori intermedi l'immagine coincide con l'intero asse reale $f(RR) = RR$. Esiste dunque una funzione inversa globale $f^(-1) : RR -> RR$, anch'essa continua e strettamente crescente su tutto $RR$, pur non potendo risolvere algebricamente l'equazione $x + e^x = y$ rispetto a $x$. (Nel Cap. 2 impareremo anche a calcolarne la derivata puntuale senza conoscerne la formula esplicita.)
