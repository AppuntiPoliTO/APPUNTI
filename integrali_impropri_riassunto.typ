#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Integrali Impropri

#nota[
  *Notazione del capitolo.* $t$ indica l'estremo mobile di integrazione nei passaggi al limite ($t -> +infinity$, $t -> -infinity$, $t -> b^-$, $t -> a^+$) e $F(t)$ la funzione integrale associata. $B(b)$ indica un intorno generico di $b$, $Rbar = RR union {-infinity, +infinity}$ e $dom f$ il dominio di $f$. $log$ è il logaritmo naturale; $f(x) asymp g(x)$ significa $f(x)/g(x) -> ell in RR without {0}$, mentre $o(dot)$ e $cal(O)(dot)$ sono i simboli di Landau.
]

L'integrale definito di Riemann del Cap. 6 richiede necessariamente due ipotesi restrittive: che l'intervallo $[a, b]$ sia *chiuso e limitato*, e che la funzione $f$ sia *limitata* su $[a, b]$. Negli integrali impropri (o generalizzati) rimuoviamo una o entrambe queste ipotesi: il valore dell'integrale si definisce calcolando prima l'integrale di Riemann su un sottointervallo regolare variabile $[a, t]$ e passando poi al limite per l'estremo $t$. Un concetto chiave da chiarire subito è il *ribaltamento delle soglie di convergenza*: su intervalli illimitati ($x -> +infinity$) convergono le funzioni che vanno a zero *abbastanza velocemente* ($1/x^alpha$ con $alpha > 1$), mentre vicino a una singolarità verticale ($x -> a^+$) convergono le funzioni che esplodono *abbastanza lentamente* ($1/(x - a)^alpha$ con $alpha < 1$).

// ============================================================
== Integrali impropri di prima specie
// ============================================================

Quando cade la prima ipotesi di Riemann — l'intervallo è una semiretta illimitata oppure l'intera retta reale — parliamo di *integrali impropri di prima specie*.

*Definizione 7.1.1 (Prima specie su $[a, +infinity)$).* Sia $f : [a, +infinity) -> RR$ #ipotesi[localmente integrabile] sull'intervallo (cioè Riemann-integrabile su ogni sottointervallo chiuso e limitato $[c, d] subset.eq [a, +infinity)$). Per ogni $t >= a$ è ben definita la funzione integrale
$
  F(t) = integral_a^t f(x) dif x,
$
e si definisce l'*integrale improprio* di $f$ su $[a, +infinity)$ tramite il limite:
$
  integral_a^(+infinity) f(x) dif x = lim_(t -> +infinity) integral_a^t f(x) dif x.
$

#block(breakable: false)[
#align(center)[
  #include "figs/integrali_impropri_riassunto/integrali_impropri_riassunto-fig01.typ"
]
#dida[Integrale improprio di prima specie su $[a, +infinity)$: si calcola l'area $F(t)$ su $[a, t]$ e si passa al limite per $t -> +infinity$.]
]

In base al risultato del limite, distinguiamo il *carattere* (o *comportamento*) dell'integrale improprio:
- *converge* a $ell in RR$ se $lim_(t -> +infinity) integral_a^t f(x) dif x = ell in RR$ (e si scrive $integral_a^(+infinity) f(x) dif x = ell$);
- *diverge positivamente* (risp. *negativamente*) se il limite è $+infinity$ (risp. $-infinity$);
- è *indeterminato* se il limite non esiste (cosa possibile solo quando $f$ cambia segno infinite volte, come vedremo).

La buona definizione degli integrali impropri agli estremi di un intervallo poggia su due proprietà strutturali che legano la funzione integrale all'integrale proprio di Riemann:

#block(breakable: false)[
  *Proposizione 7.1.2 (Continuità della funzione integrale).* Sia $f : I -> RR$ #ipotesi[localmente integrabile su un intervallo $I$] e sia $x_0 in I$. Allora la funzione integrale
  $
    F(x) = integral_(x_0)^x f(t) dif t
  $
  è *continua* su tutto $I$.
]

*Corollario 7.1.3 (Coerenza con l'integrale di Riemann).* _Se $f : [a, b] -> RR$ è Riemann-integrabile su $[a, b]$, allora vale l'identità limite agli estremi:_
$
  integral_a^b f(x) dif x = lim_(c -> a^+) integral_c^b f(x) dif x = lim_(c -> b^-) integral_a^c f(x) dif x.
$
_(Di conseguenza, l'integrale improprio estende in modo coerente l'integrale proprio di Riemann senza creare discontinuità nel valore dell'integrale.)_

#esempio(titolo: "Esempi introduttivi")[
  1. Potenza con $alpha = 2 > 1$:
     $
       integral_1^(+infinity) 1/x^2 dif x = lim_(t -> +infinity) [-1/x]_1^t = lim_(t -> +infinity) (1 - 1/t) = 1 quad ==> quad "converge a " 1.
     $
  2. Caso critico $alpha = 1$:
     $
       integral_1^(+infinity) 1/x dif x = lim_(t -> +infinity) [log x]_1^t = lim_(t -> +infinity) log t = +infinity quad ==> quad "diverge positivamente".
     $
  3. Integranda oscillante senza decadimento:
     $
       integral_0^(+infinity) sin x dif x = lim_(t -> +infinity) (1 - cos t) quad ==> quad "il limite non esiste (è indeterminato)".
     $
]

Calcolando la primitiva $1/(1 - alpha) x^(1 - alpha)$ per $alpha != 1$ si verifica immediatamente l'*integrale campione di prima specie* su $[1, +infinity)$ (e su ogni semiretta $[a, +infinity)$ con $a > 0$ per invarianza dell'estremo inferiore):
$
  integral_1^(+infinity) 1/x^alpha dif x = cases(
    display("converge a " 1/(alpha - 1)) & "se" alpha > 1,
    "diverge positivamente" & "se" 0 < alpha <= 1.
  )
$
L'esponente $alpha = 1$ funge da spartiacque esatto: una regione illimitata di lunghezza infinita può avere area finita solo se l'altezza $1/x^alpha$ scende più rapidamente di $1/x$.

// ============================================================
== Proprietà degli integrali impropri
// ============================================================

Le proprietà seguenti valgono su $[a, +infinity)$ e si estendono analogamente a tutti gli altri intervalli impropri.

*Proposizione 7.2.1 (Invarianza dell'estremo inferiore).* Sia $f$ localmente integrabile su $[a, +infinity)$. Per ogni $b >= a$, gli integrali $integral_a^(+infinity) f(x) dif x$ e $integral_b^(+infinity) f(x) dif x$ hanno lo *stesso comportamento*; in caso di convergenza vale l'additività:
$
  integral_a^(+infinity) f(x) dif x = integral_a^b f(x) dif x + integral_b^(+infinity) f(x) dif x.
$
In pratica, la convergenza dipende esclusivamente dal *comportamento all'infinito* (definitivo) della funzione: modificare $f$ su un tratto iniziale finito $[a, b]$ cambia eventualmente il valore numerico dell'integrale, ma *mai* il suo carattere.

#dimostrazione(titolo: "Dimostrazione (Proposizione 7.2.1)", breakable: false)[
  1. *Spezzamento per additività:* per ogni $t >= b >= a$, poiché $f$ è integrabile secondo Riemann su $[a, b]$ e $[b, t]$, vale:
     $
       integral_a^t f(x) dif x = integral_a^b f(x) dif x + integral_b^t f(x) dif x.
     $
  2. *Passaggio al limite:* il termine $integral_a^b f(x) dif x in RR$ è una costante reale indipendente da $t$, dunque per $t -> +infinity$ i due integrali impropri condividono esistenza, finitezza o divergenza.

  La convergenza dipende pertanto unicamente dal comportamento asintotico di $f$ all'infinito.
]

Quando l'integranda non cambia segno, la funzione cumulativa $F(t)$ risulta monotona: per il teorema sul limite delle funzioni monotone, un integrale di segno costante *non può mai oscillare indeterminatamente*!

*Proposizione 7.2.2 (Funzioni di segno costante).* Sia $f$ localmente integrabile su $[a, +infinity)$ con #ipotesi[$f(x) >= 0$] su $[a, +infinity)$ (salvo al più un insieme localmente finito). Allora $integral_a^(+infinity) f(x) dif x$ o *converge* a $ell >= 0$ oppure *diverge positivamente* a $+infinity$ (non è mai indeterminato).

#dimostrazione(titolo: "Dimostrazione (Proposizione 7.2.2)", breakable: false)[
  1. *Monotonia della funzione integrale:* per ogni $a <= t_1 <= t_2$, per additività e positività si ha:
     $
       F(t_2) - F(t_1) = integral_(t_1)^(t_2) f(x) dif x >= 0,
     $
     dunque $F(t) = integral_a^t f(x) dif x >= 0$ è *crescente* su $[a, +infinity)$.
  2. *Esistenza del limite:* per il teorema sul limite delle funzioni monotone, esiste necessariamente il limite:
     $
       lim_(t -> +infinity) F(t) = sup {F(t) : t >= a} in [0, +infinity].
     $

  L'integrale può quindi soltanto convergere a un valore non negativo oppure divergere a $+infinity$.
]

#domanda-esame(numero: 32)[Dimostrare che se $f >= 0$, gli integrali impropri $integral_0^(+infinity) f(x) dif x$ (di prima specie) e $integral_0^1 f(x) dif x$ (di seconda specie, con singolarità in $0^+$) non possono essere indeterminati. Fornire inoltre un esempio di funzione continua $f : [1, +infinity) -> RR$ con $lim_(x -> +infinity) f(x) = +infinity$ tale che $integral_1^(+infinity) e^(-f(x)) dif x$ diverga.]

#dimostrazione(titolo: [Dimostrazione (esistenza del limite per $f >= 0$ e controesempio)])[
  1. *Prima specie ($integral_0^(+infinity) f(x) dif x$):* per la Proposizione 7.2.2, $F(t) = integral_0^t f(x) dif x$ è crescente su $[0, +infinity)$, sicché $lim_(t -> +infinity) F(t) = sup_(t >= 0) F(t) in [0, +infinity]$ esiste sempre.
  2. *Seconda specie ($integral_0^1 f(x) dif x$, illimitata in $0^+$):* per $t in (0, 1]$ definiamo $G(t) = integral_t^1 f(x) dif x >= 0$. Scelti $0 < t_1 <= t_2 <= 1$, per positività vale:
     $
       G(t_1) - G(t_2) = integral_(t_1)^(t_2) f(x) dif x >= 0 ==> G(t_1) >= G(t_2),
     $
     ossia $G$ è *decrescente* su $(0, 1]$; per il teorema sul limite delle funzioni monotone a destra di $0$, esiste necessariamente:
     $
       lim_(t -> 0^+) G(t) = sup_(t in (0, 1]) G(t) in [0, +infinity].
     $
  3. *Controesempio con $f -> +infinity$:* affinché $integral_1^(+infinity) e^(-f(x)) dif x$ diverga pur crescendo $f$ a $+infinity$, basta che $f$ cresca abbastanza lentamente da mantenere $e^(-f(x))$ almeno dell'ordine di $1/x$. Scegliendo $f(x) = log x$ su $[1, +infinity)$ (continua con $lim_(x -> +infinity) log x = +infinity$), si ottiene $e^(-f(x)) = e^(-log x) = 1/x$, e quindi:
     $
       integral_1^(+infinity) e^(-f(x)) dif x = integral_1^(+infinity) 1 / x dif x = +infinity.
     $

  Entrambe le proprietà e il controesempio richiesto risultano così dimostrati.
]
#tag-esame[Esami 2014/15 · 2022/23]

#block(breakable: false)[
  *Proposizione 7.2.3 (Test di divergenza).* Sia $f$ localmente integrabile su $[a, +infinity)$:
  1. se $f(x) >= ell > 0$ definitivamente (oppure $lim_(x -> +infinity) f(x) = ell > 0$), $integral_a^(+infinity) f(x) dif x$ *diverge positivamente*;
  2. se $f(x) <= k < 0$ definitivamente (oppure $lim_(x -> +infinity) f(x) = k < 0$), $integral_a^(+infinity) f(x) dif x$ *diverge negativamente*.
]

#dimostrazione(titolo: "Dimostrazione (Proposizione 7.2.3)", breakable: false)[
  1. *Caso positivo ($ell > 0$):* se $f(x) >= ell > 0$ per $x >= b$ (ipotesi assicurata anche dalla permanenza del segno con $ell/2$ se $f -> ell$), allora per ogni $t >= b$:
     $
       integral_b^t f(x) dif x >= ell(t - b) -> +infinity quad (t -> +infinity).
     $
     Per la Prop. 7.2.1 diverge positivamente anche $integral_a^(+infinity) f(x) dif x$.
  2. *Caso negativo ($k < 0$):* applicando il punto 1 alla funzione $-f >= -k > 0$, si conclude per linearità che $integral_a^(+infinity) f = -infinity$.

  Restano così provati entrambi i casi del test di divergenza.
]

#nota[
  La condizione $lim_(x -> +infinity) f(x) = 0$ è *né sufficiente* ($1/x -> 0$, ma l'integrale diverge) *né necessaria* (esistono funzioni continue non negative con «picchi» di altezza $1$ e base via via più stretta, ad esempio di area $1/n^2$ centrati negli interi $n$, il cui integrale converge a $sum 1/n^2 < +infinity$ pur non esistendo il limite all'infinito).
]

*Proposizione 7.2.4 (Linearità e algebra).* Siano $f, g$ localmente integrabili su $[a, +infinity)$:
- per ogni $alpha != 0$, $integral_a^(+infinity) alpha f = alpha integral_a^(+infinity) f$ (con $alpha < 0$ si inverte il segno della divergenza);
- per la somma $integral_a^(+infinity) (f + g)$ valgono le regole dell'algebra dei limiti applicate a $F(t) + G(t)$:

#block(breakable: false)[
  #table(
    columns: (1fr, 1fr, 1.2fr),
    fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
    align: (center + horizon, center + horizon, center + horizon),
    text(fill: c-tabella-head-text, weight: "bold")[$display(integral_a^(+infinity) f(x) dif x)$],
    text(fill: c-tabella-head-text, weight: "bold")[$display(integral_a^(+infinity) g(x) dif x)$],
    text(fill: c-tabella-head-text, weight: "bold")[$display(integral_a^(+infinity) (f(x) + g(x)) dif x)$],
    [$ell in RR$], [$m in RR$], [converge a $ell + m$],
    [div. $+infinity$ (risp. $-infinity$)], [$m in RR$], [div. $+infinity$ (risp. $-infinity$)],
    [div. $+infinity$ (risp. $-infinity$)], [div. $+infinity$ (risp. $-infinity$)], [div. $+infinity$ (risp. $-infinity$)],
    [div. $+infinity$], [div. $-infinity$], [forma indeterminata ($?$)],
    [indeterminato], [$m in RR$], [indeterminato],
  )
]

// ============================================================
== Criterio del confronto e convergenza assoluta
// ============================================================

Nella maggior parte degli esercizi non è possibile determinare una primitiva elementare di $f$: per stabilire se l'integrale improprio converge o diverge, si confronta quindi $f$ con integrali campione di comportamento noto. Per funzioni *non negative*, se il grafico di $f$ sta al di sotto di quello di una funzione $g$ ad area finita, anche l'area di $f$ è finita; se invece sta sopra una funzione ad area infinita, diverge anch'essa.

#domanda-esame(numero: 33)[Enunciare e dimostrare il Criterio del confronto per integrali impropri ed enunciare il Criterio del confronto asintotico (richiamando le definizioni delle Sez. 7.1 e 7.6).]

*Teorema 7.3.1 (Criterio del confronto).* Siano $f, g : [a, +infinity) -> RR$ localmente integrabili tali che:
$
  #ipotesi[$0 <= f(x) <= g(x) quad forall x in [a, +infinity)$] quad (text("salvo al più un insieme loc. finito ") E).
$
Allora:
1. se $integral_a^(+infinity) g(x) dif x$ converge a $m$, allora $integral_a^(+infinity) f(x) dif x$ converge a un limite $ell <= m$;
2. se $integral_a^(+infinity) f(x) dif x$ diverge, allora $integral_a^(+infinity) g(x) dif x$ diverge.

#block(breakable: false)[
#align(center)[
  #include "figs/integrali_impropri_riassunto/integrali_impropri_riassunto-fig02.typ"
]
#dida[Criterio del confronto ($0 <= f(x) <= g(x)$): se l'area sotto $g$ è finita, anche quella sotto $f$ lo è; se l'area sotto $f$ è infinita, quella sotto $g$ diverge.]
]

#dimostrazione(titolo: "Dimostrazione (Teorema 7.3.1)")[
  1. *Disuguaglianza sugli integrali parziali:* per ogni $t >= a$, poiché $0 <= f(x) <= g(x)$ su $[a, t]$ (al più fuori da un insieme finito), per la monotonia dell'integrale di Riemann vale:
     $
       0 <= integral_a^t f(x) dif x <= integral_a^t g(x) dif x.
     $
  2. *Caso di convergenza di $g$:* poiché $f >= 0$, per la Proposizione 7.2.2 il limite $lim_(t -> +infinity) integral_a^t f(x) dif x$ esiste necessariamente in $[0, +infinity]$. Se $lim_(t -> +infinity) integral_a^t g(x) dif x = m in RR$, per il teorema del confronto sui limiti segue $lim_(t -> +infinity) integral_a^t f(x) dif x = ell <= m < +infinity$.
  3. *Caso di divergenza di $f$:* se $lim_(t -> +infinity) integral_a^t f(x) dif x = +infinity$, per il confronto nel caso infinito segue $lim_(t -> +infinity) integral_a^t g(x) dif x = +infinity$.

  Restano così provati entrambi i punti del criterio del confronto.
]
#tag-esame[Esami 22/01/2025 · 21/01/2026 · 06/02/2026]

#esempio(titolo: "Esempi sul criterio del confronto")[
  - Per $display(integral_1^(+infinity) 1/(x^2 + x) dif x)$: per ogni $x >= 1$ si ha $0 <= 1/(x^2 + x) <= 1/x^2$, e poiché $integral_1^(+infinity) 1/x^2 dif x = 1$, l'integrale converge a $ell <= 1$.
  - Per $display(integral_2^(+infinity) 1/(log x) dif x)$: poiché $0 < log x <= x$ per $x >= 2$, passando ai reciproci si ottiene $1/x <= 1/(log x)$, e poiché $integral_2^(+infinity) 1/x dif x$ diverge, anche l'integrale dato diverge.
]

Quando $f$ oscilla o cambia segno, il criterio del confronto non è direttamente applicabile. La strategia standard consiste nello studiare l'integrale del modulo $|f|$ (che è sempre non negativo!): se converge la somma delle aree positive e negative prese in valore assoluto, a maggior ragione converge l'integrale con segno grazie a possibili cancellazioni.

*Definizione 7.3.2 (Convergenza assoluta).* Una funzione $f : [a, +infinity) -> RR$ localmente integrabile si dice *assolutamente integrabile* (o che l'integrale *converge assolutamente*) se $integral_a^(+infinity) |f(x)| dif x$ converge.

*Proposizione 7.3.3.* Se $integral_a^(+infinity) f(x) dif x$ converge assolutamente, allora $integral_a^(+infinity) f(x) dif x$ *converge* (semplicemente) e vale la stima:
$
  abs(integral_a^(+infinity) f(x) dif x) <= integral_a^(+infinity) |f(x)| dif x.
$

#dimostrazione(titolo: "Dimostrazione (Proposizione 7.3.3)")[
  1. *Decomposizione positiva e negativa:* definiamo $f_+ (x) = max(f(x), 0) >= 0$ e $f_- (x) = max(-f(x), 0) >= 0$; in ogni punto $x >= a$ si ha:
     $
       f(x) = f_+ (x) - f_- (x), quad quad |f(x)| = f_+ (x) + f_- (x).
     $
  2. *Confronto e linearità:* poiché $0 <= f_+ <= |f|$ e $0 <= f_- <= |f|$ e per ipotesi $integral_a^(+infinity) |f|$ converge, per il Teorema 7.3.1 convergono sia $integral_a^(+infinity) f_+$ sia $integral_a^(+infinity) f_-$. Per linearità (Prop. 7.2.4) converge dunque anche $integral_a^(+infinity) f = integral_a^(+infinity) f_+ - integral_a^(+infinity) f_-$.

  La disuguaglianza triangolare segue infine passando al limite per $t -> +infinity$ nella stima $abs(integral_a^t f) <= integral_a^t |f|$.
]

#nota-attenzione(titolo: "Attenzione — Segno costante e convergenza assoluta vs semplice")[
  1. I criteri del confronto e del confronto asintotico richiedono *segno costante* ($f, g >= 0$ almeno definitivamente): se l'integranda oscilla di segno, passa a $|f|$ o integra per parti.
  2. Non vale il viceversa della Prop. 7.3.3: se $integral |f|$ diverge, $integral f$ può comunque *convergere semplicemente*.
]

#esempio(titolo: [Esempio classico: l’integrale di Dirichlet])[
  Integrando per parti su $[1, t]$ si abbassa l'esponente a denominatore da $x$ a $x^2$:
  $
    integral_1^t (sin x)/x dif x = [- (cos x)/x]_1^t - integral_1^t (cos x)/x^2 dif x = cos 1 - (cos t)/t - integral_1^t (cos x)/x^2 dif x.
  $
  Poiché $|(cos x)/x^2| <= 1/x^2$ (convergente assolutamente per confronto) e $(cos t)/t -> 0$, l'integrale $integral_1^(+infinity) (sin x)/x dif x$ *converge*. Tuttavia l'integrale del modulo $integral_1^(+infinity) abs((sin x)/x) dif x$ *diverge*, perché:
  $
    (abs(sin x)) / x >= (sin^2 x)/x = 1/(2x) - (cos 2x)/(2x),
  $
  che è la somma di un termine divergente ($1/(2x)$) e di uno convergente integrabile per parti ($(cos 2x)/(2x)$).
]

Il contrasto appena visto mette in luce la differenza concettuale tra *convergenza assoluta* e *convergenza semplice (o condizionata)*:
- per funzioni di *segno costante*, l'area cumulativa è monotona e la convergenza equivale al restare limitati;
- quando $f$ *oscilla cambiando segno* infinite volte (come $(sin x)/x$), i lobi positivi e negativi si compensano parzialmente consentendo all'integrale di stabilizzarsi verso un limite finito pur con $integral |f| = +infinity$;
- tale compensazione richiede però un decadimento (o un'oscillazione integrabile per parti): se questo manca (come in $sin x$), le aree si riformano di continuo generando un integrale indeterminato.

// ============================================================
== Criterio del confronto asintotico (prima specie)
// ============================================================

In pratica conviene sostituire espressioni complicate con la loro *parte principale* (sviluppi di Taylor o gerarchie degli infiniti) per $x -> +infinity$ e confrontare direttamente gli ordini di infinitesimo rispetto a $1/x^alpha$.

*Teorema 7.4.1 (Confronto asintotico su $[a, +infinity)$).* Siano $f, g$ localmente integrabili su $[a, +infinity)$:
1. se #ipotesi[$f(x) >= 0, g(x) > 0$] su $[a, +infinity)$ e $f(x) asymp g(x)$ per $x -> +infinity$ (cioè $lim_(x -> +infinity) f(x)/g(x) = ell in (0, +infinity)$), allora $integral_a^(+infinity) f$ e $integral_a^(+infinity) g$ *hanno lo stesso comportamento*;
2. se $f(x) >= 0$ e $f$ ha *ordine di infinitesimo $<= 1$* rispetto a $1/x$ per $x -> +infinity$, allora $integral_a^(+infinity) f$ *diverge positivamente*;
3. se esiste $beta > 1$ tale che $f(x) in o(1/x^beta)$ per $x -> +infinity$ (o ordine $>= alpha > 1$ rispetto a $1/x$), allora $integral_a^(+infinity) f$ *converge assolutamente*.

#dimostrazione(titolo: "Dimostrazione (Teorema 7.4.1)")[
  1. *Equivalenza asintotica:* fissato $epsilon = ell/2 > 0$, dalla definizione di limite esiste $b >= a$ tale che per ogni $x > b$ valga:
     $
       0 < ell / 2 g(x) < f(x) < (3 ell) / 2 g(x).
     $
     Applicando il criterio del confronto (Teorema 7.3.1) e l'invarianza dell'estremo inferiore (Prop. 7.2.1), $integral_a^(+infinity) f$ e $integral_a^(+infinity) g$ hanno lo stesso carattere (la Prop. 7.2.2 esclude l'indeterminatezza).
  2. *Ordine di infinitesimo $<= 1$:* se $f$ ha ordine $1$, si ha $f asymp 1/x$ e diverge per il punto 1; se ha ordine $< 1$, vale $f(x)/(1/x) -> +infinity$, sicché $f(x) > 1/x$ definitivamente e diverge per confronto.
  3. *Ordine di infinitesimo $> 1$:* poiché $f(x) = o(1/x^beta)$ con $beta > 1$, definitivamente vale $|f(x)| < 1/x^beta$, il cui integrale converge; dunque converge $integral |f|$ e, per la Prop. 7.3.3, converge anche $integral f$.

  Restano così provati tutti e tre i punti del criterio del confronto asintotico.
]

*Corollario 7.4.2 (Criterio in notazione $cal(O)$ grande).* _Sia $f$ localmente integrabile su $[a, +infinity)$. Se esiste $alpha > 1$ tale che $f(x) in cal(O)(1 / x^alpha)$ per $x -> +infinity$ (ossia $|f(x)| <= M / x^alpha$ definitivamente per un'opportuna costante $M > 0$), allora $integral_a^(+infinity) f(x) dif x$ converge assolutamente. Analogamente, in un intorno destro (risp. sinistro) di una singolarità finita $c$, se esiste $alpha < 1$ tale che $f(x) in cal(O)(1 / |x - c|^alpha)$ per $x -> c$, allora l'integrale di seconda specie converge assolutamente._

Quando l'integranda si annulla proprio come $1/x$ moltiplicata per una potenza di $log x$, il confronto con $1/x^beta$ non conclude perché $1/(x log x)$ sta strettamente tra $1/x$ e $1/x^(1+epsilon)$: il calcolo diretto della primitiva fornisce la scala logaritmica di riferimento.

#nota[
  *Caso critico logaritmico su $[2, +infinity)$:* per $display(f_alpha (x) = 1 / (x log^alpha x))$, integrando esplicitamente per sostituzione con $u = log x$ ($dif u = (dif x) / x$, estremi $log 2 -> +infinity$):
  $
    integral_2^t 1 / (x log^alpha x) dif x = integral_(log 2)^(log t) 1 / u^alpha dif u ==> integral_2^(+infinity) 1 / (x log^alpha x) dif x = cases(
      "converge" & "se" alpha > 1,
      "diverge" & "se" alpha <= 1.
    )
  $
]

#esempio(titolo: "Esempi con il confronto asintotico")[
  1. $display(integral_1^(+infinity) e^(-x^2) dif x)$ *converge*: per la gerarchia degli infiniti, $e^(-x^2)$ decade più rapidamente di qualsiasi potenza inversa, quindi $e^(-x^2) in o(1/x^2)$ per $x -> +infinity$ (con $beta = 2 > 1$).
  2. $display(integral_2^(+infinity) (x^3 + sin x)/(3 x^4 + cos x) dif x)$ *diverge*: poiché $sin x$ e $cos x$ restano limitati, per $x -> +infinity$ la parte principale al numeratore è $x^3$ e al denominatore $3 x^4$:
     $
       (x^3 + sin x) / (3 x^4 + cos x) tilde x^3 / (3 x^4) = 1 / (3 x) asymp 1 / x quad ==> quad "ordine " 1 " (diverge)".
     $
  3. $display(integral_2^(+infinity) (sqrt(x) + e)/(x^2 log x) dif x)$ *converge*: raccogliendo le parti dominanti,
     $
       (sqrt(x) + e) / (x^2 log x) tilde sqrt(x) / (x^2 log x) = 1 / (x^(3/2) log x) in o(1 / x^(5/4)) quad "per " x -> +infinity,
     $
     poiché $log x -> +infinity$ accelera ulteriormente la decrescita oltre l'esponente $beta = 5/4 > 1$ (basta un qualsiasi esponente tra $1$ e $3/2$).
  4. $display(integral_2^(+infinity) 1/(sqrt(x) + sin x) dif x)$ *diverge*: per $x -> +infinity$ l'integranda è asintotica a $1/sqrt(x)$, di ordine $1/2 < 1$ rispetto a $1/x$.
]

Conviene infine segnalare due cautele ricorrenti quando si applica il confronto asintotico con potenze e logaritmi:
- *Cancellazione di singolarità apparenti:* in integrali come $display(integral_0^1 (sin x) / x^(3/2) dif x)$ non basta guardare solo il denominatore $x^(3/2)$! Vicino a $0^+$ si ha $sin x tilde x$, quindi l'integranda equivale a $x / x^(3/2) = 1 / x^(1/2)$, di ordine $1/2 < 1$ rispetto a $1/x$, e pertanto l'integrale *converge*.
- *Scala logaritmica in seconda specie:* vicino a $x = 0^+$ sull'intervallo $(0, 1/2]$, mediante il cambio di variabile $u = -log x$ ($dif u = -(dif x) / x$, con $u -> +infinity$ quando $x -> 0^+$), si riconduce l'integrale campione logaritmico alla prima specie:
  $
    integral_t^(1/2) frac(1, x abs(log x)^alpha) dif x = integral_(log 2)^(-log t) 1 / u^alpha dif u ==> integral_0^(1/2) frac(1, x abs(log x)^alpha) dif x " converge" <==> alpha > 1.
  $

// ============================================================
== Integrali su $(-infinity, a]$ e su $(-infinity, +infinity)$
// ============================================================

- *Su $(-infinity, a]$:* se $f$ è localmente integrabile su $(-infinity, a]$, si pone:
  $
    integral_(-infinity)^a f(x) dif x = lim_(t -> -infinity) integral_t^a f(x) dif x,
  $
  con le stesse definizioni e gli stessi criteri di confronto per $x -> -infinity$ (confrontando l'integranda con il campione $display(1 / abs(x)^alpha)$).
- *Su $(-infinity, +infinity)$:* se $f$ è localmente integrabile su tutto $RR$, non è lecito far tendere contemporaneamente entrambi gli estremi all'infinito: occorre spezzare in un punto arbitrario $a in RR$ (tipicamente $a = 0$) e studiare *separatamente* $I_1 = integral_(-infinity)^a f(x) dif x$ e $I_2 = integral_a^(+infinity) f(x) dif x$. Si presentano allora quattro esiti possibili:
  + *convergente:* entrambi $I_1, I_2 in RR$ (e in tal caso $integral_(-infinity)^(+infinity) f(x) dif x = I_1 + I_2$);
  + *divergente positivamente ($+infinity$):* almeno uno dei due vale $+infinity$ e l'altro appartiene a $RR union {+infinity}$;
  + *divergente negativamente ($-infinity$):* almeno uno dei due vale $-infinity$ e l'altro appartiene a $RR union {-infinity}$;
  + *indeterminato:* uno vale $+infinity$ e l'altro $-infinity$ (forma $(+infinity) + (-infinity)$), oppure almeno uno dei due rami è indeterminato.

#esempio(titolo: "Esempio: integrale gaussiano")[
  Studiamo la convergenza di $display(integral_(-infinity)^(+infinity) e^(-x^2) dif x)$: spezzando in $a = 0$, poiché $e^(-x^2) in o(1/x^2)$ sia per $x -> -infinity$ sia per $x -> +infinity$, entrambi gli integrali $integral_(-infinity)^0 e^(-x^2) dif x$ e $integral_0^(+infinity) e^(-x^2) dif x$ convergono (anzi per parità sono uguali); dunque l'integrale su tutto $RR$ converge.
]

// ============================================================
== Integrali impropri di seconda specie
// ============================================================

Quando l'intervallo di integrazione è *limitato* ma la funzione diventa *illimitata* in prossimità di un estremo (o di un punto interno), parliamo di *integrali impropri di seconda specie*. Diciamo che $f : [a, b) -> RR$ è *localmente illimitata in $b$* se per ogni $M > 0$ e per ogni intorno $B(b)$ esiste $x in B(b) inter [a, b)$ con $|f(x)| > M$.

#figrid(
  [
    *Definizione 7.6.1 (Seconda specie).*
    - Se $f$ è loc. integrabile su $[a, b)$ e illimitata in $b$:
      $
        integral_a^b f(x) dif x = lim_(t -> b^-) integral_a^t f(x) dif x.
      $
    - Se $f$ è loc. integrabile su $(a, b]$ e illimitata in $a$:
      $
        integral_a^b f(x) dif x = lim_(t -> a^+) integral_t^b f(x) dif x.
      $
    Anche qui l'integrale può convergere a $ell in RR$, divergere positivamente/negativamente o essere indeterminato.
  ],
  include "figs/integrali_impropri_riassunto/integrali_impropri_riassunto-fig03.typ",
  columns: (0.95fr, 1.05fr),
)

*Singolarità interna $x_0 in (a, b)$:* se $f$ è localmente integrabile su $[a, x_0) union (x_0, b]$ ed è illimitata in $x_0$, occorre spezzare l'intervallo in $x_0$: $integral_a^b f(x) dif x$ *converge* se e solo se *convergono entrambi* $integral_a^(x_0) f(x) dif x$ e $integral_(x_0)^b f(x) dif x$.

#nota-attenzione(titolo: "Attenzione — Vietato il limite simmetrico sugli integrali impropri")[
  Non si possono far tendere gli estremi insieme in modo simmetrico: $integral_(-1)^1 1/x dif x$ *non converge* perché $integral_(-1)^0 1/x dif x = -infinity$ e $integral_0^1 1/x dif x = +infinity$. Calcolare $lim_(t -> 0^+) (integral_(-1)^(-t) 1/x dif x + integral_t^1 1/x dif x) = 0$ (valore principale) *non* dimostra la convergenza dell'integrale improprio.
]

*Perché le soglie si invertono tra prima e seconda specie?* Il grafico seguente mette a confronto le tre curve $1/x^(1/2)$, $1/x$ e $1/x^2$: vicino a $x = 0^+$ (seconda specie), $1/x^(1/2)$ è la curva più *bassa* (esplode più lentamente e racchiude area finita contro l'asintoto verticale!), mentre $1/x^2$ esplode più rapidamente; all'infinito (prima specie), invece, le posizioni si scambiano esattamente e $1/x^2$ schiaccia la coda orizzontale più velocemente.

#block(breakable: false)[
#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.4em,
  align: (center + top, center + top),
  [
    #include "figs/integrali_impropri_riassunto/integrali_impropri_riassunto-fig04.typ"
    #v(2pt)
    #text(size: 9pt, weight: "bold")[Seconda specie su $(0, 1]$ ($alpha < 1$ converge)]
  ],
  [
    #include "figs/integrali_impropri_riassunto/integrali_impropri_riassunto-fig05.typ"
    #v(2pt)
    #text(size: 9pt, weight: "bold")[Prima specie su $[1, +infinity)$ ($alpha > 1$ converge)]
  ],
)
]

Questo scambio di ruoli è trasparente anche attraverso il cambio di variabile $u = 1/x$ (che trasforma $0^+$ in $+infinity$ e ha differenziale $dif x = -(dif u) / u^2$): infatti
$
  integral_t^1 1 / x^alpha dif x = integral_1^(1/t) u^alpha dot (dif u) / u^2 = integral_1^(1/t) 1 / u^(2 - alpha) dif u.
$
Così l'integrale di seconda specie vicino a $0$ di $1/x^alpha$ converge se e solo se converge l'integrale di prima specie all'infinito con esponente $2 - alpha > 1$, cioè esattamente per $alpha < 1$, mentre l'esponente di spartiacque $alpha = 1$ resta fisso in entrambi i regimi e diverge logaritmicamente!

*Integrale campione su $(a, b]$ o $[a, b)$:* integrando $1/(x - a)^alpha$ su $(a, b]$ (e analogamente $1/(b - x)^alpha$ su $[a, b)$) per $alpha in RR$:
$
  integral_a^b 1/(x - a)^alpha dif x = cases(
    "converge" & "se" alpha < 1,
    "diverge" & "se" alpha >= 1,
  )
  quad quad
  integral_a^b 1/(b - x)^alpha dif x = cases(
    "converge" & "se" alpha < 1,
    "diverge" & "se" alpha >= 1.
  )
$
_(Per $alpha <= 0$ la funzione resta limitata agli estremi ed è già integrabile secondo Riemann; tra gli esponenti non negativi $alpha >= 0$ la convergenza vale esattamente per $alpha in [0, 1)$.)_

Tutte le proposizioni della sezione 7.2, il criterio del confronto e la convergenza assoluta valgono immutati anche nella seconda specie; nel *confronto asintotico* le soglie semplicemente si invertono:

*Teorema 7.6.2 (Confronto asintotico su $[a, b)$, illimitata in $b$).* Siano $f, g$ loc. integrabili su $[a, b)$ e illimitate in $b$:
1. se $f, g >= 0$ e $f(x) asymp g(x)$ per $x -> b^-$, $integral_a^b f$ e $integral_a^b g$ hanno lo stesso comportamento;
2. se $lim_(x -> b^-) |f(x)| = +infinity$:
   - se $f$ ha *ordine di infinito $>= 1$* rispetto a $1/(|x - b|)$ per $x -> b^-$, allora $integral_a^b f$ *diverge*;
   - se esiste $beta < 1$ (in particolare $beta in [0, 1)$) tale che $f(x) in cal(O)(1/(|x - b|^beta))$ per $x -> b^-$, allora $integral_a^b f$ *converge* (assolutamente).
_(Regole identiche valgono su $(a, b]$ per $x -> a^+$ confrontando con $1/(|x - a|)$.)_

#esempio(titolo: "Esempi di seconda specie")[
  1. $integral_0^1 e^(1 slash x) dif x$: per $x -> 0^+$ si ha $e^(1 slash x) slash (1 slash x) -> +infinity$ (ordine $> 1$), quindi *diverge*. _(Invece $integral_(-1)^0 e^(1 slash x) dif x$ è un normale integrale di Riemann perché $lim_(x -> 0^-) e^(1 slash x) = 0$.)_

  2. $integral_0^1 (1 slash sqrt(x)) sin(1 slash x) dif x$: poiché $abs(1 slash sqrt(x) dot sin(1 slash x)) <= 1 slash sqrt(x)$ ($alpha = 1/2 < 1$), *converge assolutamente*.

  3. $integral_0^1 (x^2 + x) / (x^4 + 5 x^2) dif x$: per $x -> 0^+$, l'integranda è $tilde 1 / (5 x)$ (ordine $1$), quindi *diverge*.
]

// ============================================================
== Integrali multi-impropri
// ============================================================

Un integrale è *multi-improprio* quando presenta più punti di improprietà (estremi infiniti e/o punti di illimitatezza). La regola tassativa consiste nello spezzare l'intervallo di integrazione in sottointervalli contenenti *un solo* punto improprio ciascuno, ottenendo una decomposizione in $k$ pezzi $I = I_1 + dots.c + I_k$:
- *convergente:* tutti i sottointegrali $I_j$ convergono a valori finiti (con somma $sum_(j=1)^k I_j$);
- *divergente positivamente ($+infinity$):* nessun sottointegrale vale $-infinity$ né è indeterminato, e almeno uno diverge a $+infinity$;
- *divergente negativamente ($-infinity$):* nessun sottointegrale vale $+infinity$ né è indeterminato, e almeno uno diverge a $-infinity$;
- *indeterminato:* compaiono insieme $+infinity$ e $-infinity$ (forma $(+infinity) + (-infinity)$) oppure almeno un sottointegrale è indeterminato.

#esempio(titolo: "Esempio 1: integrale multi-improprio su tre zone")[
  Studiamo la convergenza dell'integrale:
  $
    integral_0^(+infinity) frac(1, (1 + x) root(3, x - 1)) dif x.
  $
  Qui vi sono tre punti di improprietà: $x = 1^-$ (seconda specie), $x = 1^+$ (seconda specie) e $x = +infinity$ (prima specie). Spezziamo in $[0, 1)$, $(1, 2]$ e $[2, +infinity)$:
  1. *Su $[0, 1)$ ($x -> 1^-$):* $1 / ((1 + x) root(3, x - 1)) tilde - 1 / (2 (1 - x)^(1/3))$ con $alpha = 1/3 < 1$ (2ª specie) $==> "converge"$.
  2. *Su $(1, 2]$ ($x -> 1^+$):* $1 / ((1 + x) root(3, x - 1)) tilde 1 / (2 (x - 1)^(1/3))$ con $alpha = 1/3 < 1$ (2ª specie) $==> "converge"$.
  3. *Su $[2, +infinity)$ ($x -> +infinity$):* $1 / ((1 + x) root(3, x - 1)) tilde 1 / x^(4/3)$ con $alpha = 4/3 > 1$ (1ª specie) $==> "converge"$.
  Convergono tutti e tre i sottointegrali, quindi l'integrale iniziale *converge*.
]

#esempio(titolo: "Esempio 2 (d'esame): integrale parametrico multi-improprio")[
  Determiniamo per quali $alpha in RR$ converge l'integrale:
  $
    I(alpha) = integral_0^(+infinity) 1 / (x^alpha (1 + x^2)) dif x.
  $
  La funzione è positiva e continua su $(0, +infinity)$, ma impropria sia in $0^+$ (se $alpha > 0$) sia a $+infinity$. Spezziamo ad esempio in $c = 1$: $I(alpha) = integral_0^1 f(x) dif x + integral_1^(+infinity) f(x) dif x$.
  - *Vicino a $x = 0^+$ (2ª specie):* poiché $1 + x^2 -> 1$, l'integranda è asintotica a $1/x^alpha$, che converge su $(0, 1]$ se e solo se $alpha < 1$ (in particolare per $alpha <= 0$ la funzione è addirittura limitata in $0^+$).
  - *Per $x -> +infinity$ (1ª specie):* l'integranda è asintotica a $1 / x^(alpha + 2)$, che converge su $[1, +infinity)$ se e solo se $alpha + 2 > 1 <==> alpha > -1$.
  Affinché entrambi i rami convergano simultaneamente occorre $-1 < alpha < 1$.
]

Nei compiti d'esame, lo studio parametrico degli integrali multi-impropri segue sempre una sequenza fissa in quattro passi:
1. *Individuazione dei punti critici:* elencare gli estremi infiniti e tutti i poli o zeri del denominatore lungo l'intervallo.
2. *Spezzamento regolare:* scegliere un punto interno regolare $c$ così che ciascun sottointervallo contenga *un solo* problema di improprietà.
3. *Confronto asintotico ramo per ramo:* determinare i valori di $alpha$ che garantiscono la convergenza con la soglia corretta ($> 1$ all'infinito, $< 1$ al finito), controllando a parte eventuali valori che elidono fattori (come $alpha = 0$).
4. *Intersezione logica:* fare l'intersezione degli intervalli trovati, poiché la divergenza di *un solo* sottointegrale fa divergere l'intero integrale.

=== Due svolgimenti guidati d'esame

Per consolidare il metodo su situazioni più articolate delle prove scritte, seguiamo per intero due esempi che combinano asintoti al finito e all'infinito oppure integrande oscillanti non tendenti a zero.

1. *Integrale parametrico con singolarità mista:* studiamo per quali valori di $alpha in RR$ converge
   $
     I(alpha) = integral_0^(+infinity) frac(arctan x, x^alpha (1 + x)) dif x.
   $
   La funzione integranda è continua e strettamente positiva su $(0, +infinity)$, ma ha due possibili punti critici: l'estremo $0^+$ e $+infinity$. Spezziamo quindi in $c = 1$: $I(alpha) = I_1(alpha) + I_2(alpha)$ con $I_1(alpha) = integral_0^1 dots dif x$ e $I_2(alpha) = integral_1^(+infinity) dots dif x$.
   - *Comportamento in $x -> 0^+$ (2ª specie):* poiché $arctan x tilde x$ e $1 + x -> 1$, si ha:
     $
       frac(arctan x, x^alpha (1 + x)) tilde frac(x, x^alpha) = frac(1, x^(alpha - 1)).
     $
     Per il criterio del confronto asintotico di seconda specie su $(0, 1]$, $I_1(alpha)$ converge se e solo se l'esponente al denominatore è $< 1$, ossia:
     $
       alpha - 1 < 1 <==> alpha < 2.
     $
     (In particolare, per $alpha <= 1$ la funzione resta limitata attorno a $0^+$ ed è integrabile alla Riemann.)
   - *Comportamento per $x -> +infinity$ (1ª specie):* qui $arctan x -> pi / 2$ (costante non nulla!) e $1 + x tilde x$, quindi:
     $
       frac(arctan x, x^alpha (1 + x)) tilde frac(pi, 2 x^(alpha + 1)).
     $
     Per il criterio di prima specie su $[1, +infinity)$, $I_2(alpha)$ converge se e solo se:
     $
       alpha + 1 > 1 <==> alpha > 0.
     $
   Intersecando le due condizioni affinché convergano entrambi i rami, concludiamo che $I(alpha)$ *converge se e solo se $0 < alpha < 2$*.

2. *Integranda oscillante senza limite nullo all'infinito (integrale di Fresnel):* studiamo
   $
     J = integral_1^(+infinity) sin(x^2) dif x.
   $
   Attenzione all'errore classico: poiché $lim_(x -> +infinity) sin(x^2)$ *non esiste*, non si può concludere che l'integrale diverga né che sia indeterminato (la condizione $f -> 0$ non è necessaria per la convergenza!). Effettuando su $[1, t]$ il cambio di variabile $u = x^2$ ($x = sqrt(u)$, $dif x = (dif u) / (2 sqrt(u))$), l'accelerazione delle oscillazioni si trasforma in un fattore decadente $1 / sqrt(u)$:
   $
     integral_1^t sin(x^2) dif x = 1/2 integral_1^(t^2) frac(sin u, sqrt(u)) dif u.
   $
   Integrando per parti su $[1, t^2]$ ($f(u) = u^(-1/2)$, $g'(u) = sin u$):
   $
     1/2 integral_1^(t^2) frac(sin u, sqrt(u)) dif u = 1/2 [ - frac(cos u, sqrt(u)) ]_1^(t^2) - 1/4 integral_1^(t^2) frac(cos u, u^(3/2)) dif u.
   $
   Quando $t -> +infinity$, il termine finito $(cos(t^2))/t -> 0$, mentre l'integrale residuo converge *assolutamente* perché $abs((cos u)/u^(3/2)) <= 1/u^(3/2)$ con $3/2 > 1$: pertanto l'integrale $integral_1^(+infinity) sin(x^2) dif x$ *converge*!

#mappa-decisionale("Sintesi parametrica per gli integrali impropri")[
  1. *Individua tutti i punti impropri* (estremi $plus.minus infinity$ e punti in cui $|f|$ esplode) e spezza l'integrale se sono più d'uno.
  2. *Prima specie ($x -> plus.minus infinity$):* confronta con $1 / abs(x)^alpha$ (oppure $1 / (x log^alpha x)$) $==>$ *converge per $alpha > 1$*, diverge per $alpha <= 1$.
  3. *Seconda specie ($x -> x_0^plus.minus$):* confronta con $1 / abs(x - x_0)^alpha$ $==>$ *converge per $alpha < 1$*, diverge per $alpha >= 1$.
  4. *Segno variabile:* verifica $|f|$ (convergenza assoluta) oppure integra per parti (tipo Dirichlet).
]

=== Scala mista potenza-logaritmo su $[2, +infinity)$

Riassumiamo infine in un unico quadro unificato il comportamento della famiglia a due parametri che combina il campione potenza e il campione logaritmico su $[2, +infinity)$:
$
  integral_2^(+infinity) frac(1, x^alpha (log x)^beta) dif x quad (alpha, beta in RR).
$
Sfruttando il fatto che ogni potenza positiva di $x$ batte qualsiasi potenza di $log x$ nella gerarchia degli infiniti per $x -> +infinity$:
- se $alpha > 1$, si può scegliere un esponente intermedio $gamma in (1, alpha)$ tale che $1 / (x^alpha (log x)^beta) = o(1/x^gamma)$ per qualunque valore di $beta in RR$ (anche negativo!): dunque l'integrale *converge per ogni $beta in RR$*;
- se $alpha < 1$, si può scegliere $gamma in (alpha, 1)$ tale che $1/x^gamma = o(1/(x^alpha (log x)^beta))$ per qualunque $beta in RR$: dunque l'integrale *diverge positivamente per ogni $beta in RR$*;
- soltanto sul valore critico esatto $alpha = 1$ la potenza $x^1$ non basta a decidere, lasciando il verdetto all'esponente logaritmico $beta$: per il caso critico logaritmico della Sez. 7.4, l'integrale *converge se e solo se $beta > 1$*.

Questa scala bidimensionale copre rapidamente la maggior parte dei confronti asintotici parametrici all'infinito che compaiono negli esercizi scritti.
