#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Primitive e Integrali Indefiniti

#nota[
  *Notazione del capitolo.* $I subset.eq RR$ indica un intervallo aperto; $k in RR$ (o $c, h in RR$) la costante additiva arbitraria delle primitive; $log x$ il logaritmo naturale in base $e$; $integral f(x) dif x$ l'insieme di tutte le primitive di $f$ sull'intervallo considerato.
]

Il calcolo integrale nasce da due problemi storici distinti — la determinazione delle aree (integrale di Riemann, Cap. 6) e il problema inverso della derivazione: nota la velocità istantanea $f(x)$ di un fenomeno su un intervallo, risalire alla funzione $F(x)$ di partenza tale che $F'(x) = f(x)$. Questo capitolo è interamente dedicato a questa seconda operazione e alle tecniche algebriche e analitiche per calcolare le primitive in forma chiusa.

// ============================================================
== Primitiva e integrale indefinito
// ============================================================

#domanda-esame(numero: 26)[Dare la definizione di primitiva di una funzione su un intervallo aperto $I$, enunciare e dimostrare la caratterizzazione dell'insieme delle primitive su $I$ e spiegare il ruolo dell'ipotesi che il dominio sia un intervallo.]

Data una funzione $f$ definita su un intervallo aperto $I$, cerchiamo una funzione derivabile su tutto $I$ la cui derivata coincida con $f$ su $I$:

*Definizione 5.1.1 (Primitiva).* Sia #ipotesi[$I subset.eq RR$ un intervallo aperto] e sia $f : I -> RR$. Si dice *primitiva* di $f$ su $I$ una funzione $F : I -> RR$ derivabile su $I$ tale che:
$
  F'(x) = f(x) quad forall x in I.
$
Diciamo che $f$ è *integrabile in senso indefinito* su $I$ se ammette almeno una primitiva su $I$. (In virtù del Teorema 2.1.1, ogni primitiva $F$ è automaticamente continua su $I$.)

Una differenza immediata rispetto alla derivata è che la primitiva *non è mai unica*: sommando una qualunque costante $k$, la derivata di $k$ è zero e quindi $F(x) + k$ ha ancora derivata $f(x)$. Ciò che rende gestibile l'integrale indefinito su un intervallo è il fatto che *non esistono altre differenze possibili* oltre alla costante additiva.

*Proposizione 5.1.1.* Se $F$ è una primitiva di $f$ su $I$, allora per ogni $k in RR$ anche $F(x) + k$ è una primitiva di $f$ su $I$.

#dimostrazione(titolo: "Dimostrazione (Proposizione 5.1.1)", breakable: false)[
  Dall'ipotesi $F'(x) = f(x)$ e dalla linearità della derivata segue immediatamente che $(F + k)'(x) = F'(x) + 0 = f(x)$ per ogni $x in I$.
]

*Proposizione 5.1.2.* Se $F$ e $G$ sono due primitive di $f$ su uno #ipotesi[stesso intervallo $I$], allora esiste una costante $k in RR$ tale che $F(x) - G(x) = k$ per ogni $x in I$.

#dimostrazione(titolo: "Dimostrazione (Proposizione 5.1.2)", breakable: false)[
  Per ipotesi $F'(x) = G'(x) = f(x)$ per ogni $x in I$, dunque $(F - G)'(x) = 0$ per ogni $x in I$. Poiché $I$ è un *intervallo* connesso, per il corollario del Teorema di Lagrange sulle funzioni a derivata nulla esiste una costante $k in RR$ tale che $F(x) - G(x) = k$ per ogni $x in I$.
]

*Teorema 5.1.1 (Caratterizzazione delle primitive su un intervallo).* Sia $f$ integrabile in senso indefinito su un #ipotesi[intervallo aperto $I$] e sia $F$ una sua primitiva su $I$. Allora l'insieme di tutte le primitive di $f$ su $I$ è:
$
  cal(P)(I) = { F(x) + k : k in RR },
$
che si indica con il simbolo di *integrale indefinito*:
$
  integral f(x) dif x = F(x) + k, quad k in RR.
$

#dimostrazione(titolo: "Dimostrazione (Teorema 5.1.1)", breakable: false)[
  La Proposizione 5.1.1 prova l'inclusione ${F(x) + k : k in RR} subset.eq cal(P)(I)$. Viceversa, per la Proposizione 5.1.2 ogni $G in cal(P)(I)$ soddisfa $G(x) = F(x) + k$ per qualche $k in RR$, il che prova $cal(P)(I) subset.eq {F(x) + k : k in RR}$ e quindi l'uguaglianza dei due insiemi.
]

*Perché serve che il dominio sia un intervallo?* L'ipotesi di connessione nella Proposizione 5.1.2 discende direttamente dal Teorema di Lagrange: se il dominio fosse l'unione di due intervalli disgiunti, ad esempio $RR without {0} = (-infinity, 0) union (0, +infinity)$, una funzione con derivata nulla potrebbe assumere *due costanti indipendenti* sui due rami.

Ad esempio, per $f(x) = 1/x^2$ su $RR without {0}$, la funzione
$
  G(x) = cases(
    -1/x + 1 & "se " x < 0,
    -1/x + 7 & "se " x > 0
  )
$
ha derivata $G'(x) = 1/x^2$ in ogni punto di $RR without {0}$, ma differisce da $F(x) = -1/x$ per una quantità non costante sull'intero dominio. Per questo motivo:
- l'integrale indefinito va sempre studiato separatamente su *ciascun intervallo* del dominio: nella scrittura compatta $integral 1/x dif x = log |x| + k$, la costante può assumere valori indipendenti $k_-$ su $(-infinity, 0)$ e $k_+$ su $(0, +infinity)$;
- per funzioni definite a tratti su un unico intervallo (ad es. $RR$), si calcolano le primitive $F_1(x) + k_1$ e $F_2(x) + k_2$ sui due rami aperti e poi si *impone la continuità* nel punto di raccordo $x_0$, riducendo le costanti a una sola costante libera $k$.

#block(breakable: false)[
  #figrid(
    [
      *Significato geometrico:* tutte le primitive di $f$ su un intervallo $I$ si ottengono traslando verticalmente di $k$ il grafico di una singola primitiva $F$. Alla stessa ascissa $x_0$, tutte le curve della famiglia hanno la *stessa tangente parallela*, con pendenza $F'(x_0) = f(x_0)$.

      Per individuare un'unica primitiva bisogna fissare una condizione iniziale (ad es. $F(1) = 1/2$ per $f(x) = x^3$ seleziona $F(x) = 1/4 x^4 + 1/4$).
    ],
    align(center)[
      #include "figs/primitive_riassunto/primitive_riassunto-fig01.typ"
      #v(3pt)
      #text(size: 9pt)[Famiglia $F_k (x) = frac(1, 2) x^2 + k$]
    ],
    columns: (0.9fr, 1.1fr),
  )
]
#nota-attenzione(titolo: "Attenzione — Domini sconnessi, espressioni equivalenti e raccordi")[
  1. *Il dominio deve essere un intervallo:* per $f(x) = 1/x$ su $RR without {0} = (-infinity, 0) union (0, +infinity)$, scrivere $integral 1/x dif x = log |x| + k$ sottintende *due famiglie distinte* di primitive (con costanti potenzialmente diverse $k_1$ su $x > 0$ e $k_2$ su $x < 0$).
  2. *Forme algebriche diverse della stessa primitiva:* metodi differenti possono dare espressioni che differiscono per una costante (es. $(sin x + cos x)^2 = 1 + sin 2x$).
  3. *Funzioni definite a tratti:* una primitiva su $RR$ deve essere continua e derivabile anche nei punti di raccordo (es. per $f(x) = sqrt(|x|)$, raccordando i rami $2/3 x^(3/2) + k_1$ e $-2/3 (-x)^(3/2) + k_2$ in $x = 0$ si ottiene $k_1 = k_2$).
]

// ============================================================
== Tabella delle primitive fondamentali
// ============================================================

Leggendo al contrario la tavola delle derivate elementari del Cap. 2, si ottengono le primitive fondamentali da padroneggiare a memoria ($k in RR$):

#block(breakable: false)[
  #table(
    columns: (1.05fr, 1.35fr, 1.35fr),
    fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
    align: (left + horizon, left + horizon, left + horizon),
    text(fill: c-tabella-head-text, weight: "bold")[Funzione $f(x)$],
    text(fill: c-tabella-head-text, weight: "bold")[Primitiva $integral f(x) dif x$],
    text(fill: c-tabella-head-text, weight: "bold")[Intervallo di validità],
    [$x^alpha$ ($alpha in RR without {-1}$)], [$display(frac(1, alpha + 1) x^(alpha + 1) + k)$], [$(0, +infinity)$ (o $RR$ / $RR without {0}$ secondo $alpha$)],
    [$display(frac(1, x))$], [$log |x| + k$], [$(-infinity, 0)$ oppure $(0, +infinity)$],
    [$e^x$], [$e^x + k$], [$RR$],
    [$a^x$ ($a > 0, a != 1$)], [$display(frac(a^x, log a) + k)$], [$RR$],
    [$sin x$], [$-cos x + k$], [$RR$],
    [$cos x$], [$sin x + k$], [$RR$],
    [$display(frac(1, cos^2 x)) = 1 + tan^2 x$], [$tan x + k$], [$(-pi/2 + n pi, pi/2 + n pi)$, $n in ZZ$],
    [$display(frac(1, sin^2 x)) = 1 + cot^2 x$], [$-cot x + k$], [$(n pi, (n+1) pi)$, $n in ZZ$],
    [$display(frac(1, 1 + x^2))$], [$arctan x + k$], [$RR$],
    [$display(frac(1, sqrt(1 - x^2)))$], [$arcsin x + k$], [$(-1, 1)$],
    [$sinh x$], [$cosh x + k$], [$RR$],
    [$cosh x$], [$sinh x + k$], [$RR$],
    [$display(frac(1, cosh^2 x))$], [$tanh x + k$], [$RR$],
  )
]

Molti integrali apparentemente non immediati rientrano nella tabella semplicemente riconoscendo una funzione composta in cui compare già il fattore derivativo $phi'(x)$ richiesto dalla regola della catena:

#nota[
  *Estensioni immediate (funzioni composte):* se $phi$ è derivabile su $I$, per la regola della catena valgono:
  $
    integral phi'(x) [phi(x)]^alpha dif x = frac([phi(x)]^(alpha + 1), alpha + 1) + k quad (alpha != -1),
    quad quad
    integral frac(phi'(x), phi(x)) dif x = log |phi(x)| + k,
  $
  $
    integral phi'(x) e^(phi(x)) dif x = e^(phi(x)) + k,
    quad quad
    integral frac(phi'(x), 1 + [phi(x)]^2) dif x = arctan phi(x) + k.
  $
  In particolare, per $a > 0$, si incontrano frequentemente le forme riscalate:
  $
    integral frac(dif x, a^2 + x^2) = 1 / a arctan(x / a) + k,
    quad quad
    integral frac(dif x, sqrt(a^2 - x^2)) = arcsin(x / a) + k.
  $
]

// ============================================================
== Metodi di integrazione
// ============================================================

A differenza della derivazione, che è un procedimento puramente meccanico, il calcolo delle primitive non possiede un algoritmo universale. Come vedremo nel Cap. 6 con il Teorema Fondamentale del Calcolo Integrale, *ogni* funzione continua su un intervallo ammette sicuramente infinite primitive; tuttavia, per molte funzioni anche semplicissime da scrivere — come la gaussiana $e^(-x^2)$, il seno cardinale $(sin x)/x$, $e^x / x$ oppure $sqrt(1 + x^4)$ — un celebre teorema di Liouville dimostra che tali primitive *non* sono esprimibili in forma chiusa mediante un numero finito di somme, prodotti, quozienti e composizioni di polinomi, esponenziali, logaritmi e funzioni trigonometriche. Quando ciò accade, la primitiva esiste ugualmente come funzione integrale $F(x) = integral_(x_0)^x f(t) dif t$ e può essere studiata qualitativamente tramite derivata e sviluppi di Taylor. Nei casi invece risolubili elementarmente, i quattro strumenti seguenti coprono tutte le tecniche standard richieste nelle prove scritte.

=== Linearità dell'integrale

*Proposizione 5.3.1 (Linearità).* Siano $f, g$ due funzioni che ammettono primitive $F, G$ su un intervallo $I$. Allora, per ogni $alpha, beta in RR$, $alpha F + beta G$ è una primitiva di $alpha f + beta g$ su $I$:
$
  integral (alpha f(x) + beta g(x)) dif x = alpha integral f(x) dif x + beta integral g(x) dif x = alpha F(x) + beta G(x) + k.
$
Anche se compaiono due simboli di integrale, si somma un'unica costante additiva finale $k in RR$.

#dimostrazione(titolo: "Dimostrazione (Proposizione 5.3.1)", breakable: false)[
  Per linearità della derivata si ha $(alpha F + beta G)'(x) = alpha F'(x) + beta G'(x) = alpha f(x) + beta g(x)$ per ogni $x in I$.
]

#esempio(titolo: "Esempi di linearità (anche con artifici algebrici)")[
  1. $integral (2x^3 - 3x^2 + 1) dif x = 1/2 x^4 - x^3 + x + k$.
  2. Aggiungendo e togliendo $1$ per ricondursi a $(tan x)' = 1 + tan^2 x$:
     $
       integral tan^2 x dif x = integral (tan^2 x + 1 - 1) dif x = tan x - x + k.
     $
  3. Aggiungendo e togliendo $1$ al numeratore per spezzare la frazione razionale:
     $
       integral frac(x^2, 1 + x^2) dif x = integral frac(x^2 + 1 - 1, 1 + x^2) dif x = integral (1 - frac(1, 1 + x^2)) dif x = x - arctan x + k.
     $
]

=== Integrazione per parti

La formula di integrazione per parti inverte esattamente la regola di Leibniz per la derivata del prodotto $(f g)' = f' g + f g'$: invece di integrare $f g'$, spostiamo la derivata sul fattore $f$, sperando che il nuovo integrale $integral f' g$ risulti più semplice di quello iniziale.

*Teorema 5.3.1 (Integrazione per parti).* Siano $f, g$ #ipotesi[derivabili su un intervallo aperto $I$]. Se $f'(x) g(x)$ ammette primitive su $I$, allora anche $f(x) g'(x)$ ammette primitive su $I$ e vale:
$
  integral f(x) g'(x) dif x = f(x) g(x) - integral f'(x) g(x) dif x, quad forall x in I.
$

#dimostrazione(titolo: "Dimostrazione (Teorema 5.3.1)", breakable: false)[
  Sia $H(x)$ una primitiva di $f'(x) g(x)$ su $I$, ovvero $H'(x) = f'(x) g(x)$ per ogni $x in I$. Derivando $f(x) g(x) - H(x)$ con la regola del prodotto:
  $
    [f(x) g(x) - H(x)]' = f'(x) g(x) + f(x) g'(x) - H'(x) = f(x) g'(x) quad forall x in I,
  $
  da cui segue che $f(x) g(x) - H(x)$ è una primitiva di $f(x) g'(x)$ su $I$.
]

#nota-metodo(titolo: "Scelta del fattore finito e del fattore differenziale")[
  Scegli come $f(x)$ (da derivare) il fattore la cui derivata si semplifica (in presenza di $log x$, $arctan x$, $arcsin x$ li si sceglie come $f(x)$, eventualmente affiancando $g'(x) = 1$), e come $g'(x)$ (da integrare) il fattore con primitiva immediata.
]

È utile capire perché questa scelta funzioni sistematicamente nei tre casi tipici:
- *Logaritmi e funzioni trigonometriche inverse ($log x, arctan x, arcsin x$):* hanno derivate *puramente algebriche* ($1/x$, $1/(1 + x^2)$, $1/sqrt(1 - x^2)$); spostando su di esse la derivata in $f'(x) g(x)$, la funzione trascendente scompare lasciando una funzione razionale o algebrica.
- *Prodotti polinomio $times$ esponenziale o seno/coseno ($x^k e^x$, $x^k sin x$):* derivare $f(x) = x^k$ abbassa di $1$ il grado a ogni passo, fino a farlo scomparire dopo $k$ iterazioni.
- *Integrali ciclici ($e^(a x) sin(b x)$, $e^(a x) cos(b x)$):* nessuno dei due fattori sparisce derivando, ma dopo *due* integrazioni per parti coerenti si ritrova un multiplo dell'integrale iniziale $I = A - lambda I$ (con $lambda = b^2/a^2 > 0 != -1$); spostando $-lambda I$ a primo membro si ricava $I = A / (1 + lambda) + k$.

#esempio(titolo: "Esempi notevoli di integrazione per parti")[
  1. *Singola applicazione:* $integral x e^x dif x$ con $f(x) = x$, $g'(x) = e^x$ dà $x e^x - integral e^x dif x = x e^x - e^x + k$.
  2. *Fattore $1$ nascosto:* per $integral log x dif x = integral 1 dot log x dif x$ scegliamo $f(x) = log x$, $g'(x) = 1$:
     $
       integral log x dif x = x log x - integral x dot 1/x dif x = x log x - x + k.
     $
  3. *Applicazione ripetuta:* integrando due volte $integral x^2 e^x dif x$ si abbassa il grado da $2$ a $1$ e poi a $0$, ottenendo $(x^2 - 2x + 2) e^x + k$.
  4. *Integrale ciclico ($e^x sin x$):* integrando due volte con $f = sin x$, $g' = e^x$ si ritorna all'integrale di partenza cambiato di segno:
     $
       integral e^x sin x dif x = e^x (sin x - cos x) - integral e^x sin x dif x ==> integral e^x sin x dif x = frac(e^x (sin x - cos x), 2) + k.
     $
  5. *Potenze pari trigonometriche ($sin^2 x$):* integrando per parti con $f = sin x$, $g' = sin x$ e usando $cos^2 x = 1 - sin^2 x$:
     $
       integral sin x dot sin x dif x = -sin x cos x + integral (1 - sin^2 x) dif x ==> integral sin^2 x dif x = frac(x - sin x cos x, 2) + k.
     $
     _(Ragionamento analogo vale per $cos^2 x$, $sinh^2 x$, $cosh^2 x$.)_
]

=== Integrazione per sostituzione

La formula di sostituzione inverte la derivazione delle funzioni composte: riconoscendo una sottoespressione $y = phi(x)$ accompagnata (o ricostruibile algebricamente) dalla propria derivata $phi'(x) dif x = dif y$, si cambia variabile per semplificare l'integranda.

*Teorema 5.3.2 (Integrazione per sostituzione).* Siano $f$ definita su un intervallo aperto $J$ che ammette una primitiva $F$ su $J$, e #ipotesi[$phi : I -> J$ di classe $C^1$ sull'intervallo aperto $I$]. Allora $F(phi(x))$ è una primitiva di $f(phi(x)) phi'(x)$ su $I$:
$
  integral f(phi(x)) phi'(x) dif x = F(phi(x)) + k, quad k in RR, quad forall x in I.
$

#dimostrazione(titolo: "Dimostrazione (Teorema 5.3.2)", breakable: false)[
  Per definizione $F'(t) = f(t)$ per ogni $t in J$. Per il teorema di derivazione delle funzioni composte, $F(phi(x))$ è derivabile su $I$ con:
  $
    frac(dif, dif x) F(phi(x)) = F'(phi(x)) dot phi'(x) = f(phi(x)) phi'(x) quad forall x in I,
  $
  che prova la tesi su tutto $I$.
]

*Uso pratico (notazione differenziale):* in un integrale indefinito si possono seguire due strategie complementari:
- *Sostituzione diretta ($y = phi(x)$):* quando nell'integranda è già presente $phi(x)$ moltiplicata per la sua derivata, si pone $dif y = phi'(x) dif x$, ci si riconduce a $integral f(y) dif y = F(y) + k$ e infine si sostituisce $y = phi(x)$.
- *Sostituzione inversa ($x = psi(t)$):* utile in presenza di radicali o esponenziali ($sqrt(a^2 - x^2)$, $sqrt(x + 1)$, $e^x$); si sceglie una funzione invertibile con $dif x = psi'(t) dif t$ che elimini la radice — in particolare, per radicali quadratici con $a > 0$: $sqrt(a^2 - x^2) |-> x = a sin t$, $sqrt(a^2 + x^2) |-> x = a sinh t$, $sqrt(x^2 - a^2) |-> x = a cosh t$ (oppure $t = sqrt(x + 1) ==> x = t^2 - 1$, $dif x = 2 t dif t$) — si calcola la primitiva in $t$ e si ritorna a $x$ tramite $t = psi^(-1)(x)$.

#esempio(titolo: "Esempi di integrazione per sostituzione")[
  1. $display(integral frac(log x, x) dif x)$: con $y = log x$ ($dif y = 1/x dif x$) diventa $integral y dif y = 1/2 log^2 x + k$.
  2. $display(integral tan x dif x = integral frac(sin x, cos x) dif x)$: con $y = cos x$ ($dif y = -sin x dif x$) si ottiene $-log |cos x| + k$.
  3. $display(integral frac(2x, 1 + x^4) dif x)$: con $y = x^2$ ($dif y = 2x dif x$) diventa $display(integral frac(dif y, 1 + y^2) = arctan(x^2) + k)$.
  4. $display(integral x^2 e^(-x^3) dif x)$: ponendo $y = -x^3$ ($dif y = -3 x^2 dif x$) segue $-1/3 e^(-x^3) + k$.
  5. *Potenze dispari trigonometriche:* per $integral sin^5 x dif x$ si isola un fattore $sin x$ e si trasforma il resto con $sin^2 x = 1 - cos^2 x$:
     $
       integral sin^5 x dif x = integral (1 - cos^2 x)^2 sin x dif x,
     $
     e posto $y = cos x$ ($dif y = -sin x dif x$) si ottiene $-cos x + 2/3 cos^3 x - 1/5 cos^5 x + k$.
  6. $display(integral frac(1, sqrt(5 - 2x)) dif x)$ ($x < 5/2$): con $y = 5 - 2x$ si ha $-sqrt(5 - 2x) + k$.
  7. *Sostituzione inversa per eliminare una radice:* in $display(integral frac(x, sqrt(1 + x)) dif x)$ ($x > -1$) poniamo $t = sqrt(1 + x) > 0$, sicché $x = t^2 - 1$ e $dif x = 2 t dif t$; il fattore $t$ si semplifica col denominatore lasciando un semplice polinomio:
     $
       integral frac(t^2 - 1, t) dot 2 t dif t = 2 integral (t^2 - 1) dif t = 2/3 t^3 - 2 t + k = 2/3 (1 + x)^(3/2) - 2 sqrt(1 + x) + k.
     $
  8. $display(integral e^x log(1 + e^x) dif x)$: con $y = 1 + e^x$ ($dif y = e^x dif x$) ci si riconduce a $integral log y dif y = (1 + e^x) log(1 + e^x) - e^x + k$.
]

*Formule parametriche universali (sostituzione $t = tan(x/2)$):* quando compare un'espressione razionale in $sin x$ e $cos x$ non riducibile con sostituzioni dirette $y = sin x$ o $y = cos x$ (come $display(1 / (1 + sin x))$ o $display(1 / (sin x))$), si pone $t = tan(x / 2)$ ($x in (-pi, pi)$):
$
  sin x = frac(2 t, 1 + t^2), quad quad cos x = frac(1 - t^2, 1 + t^2), quad quad dif x = frac(2, 1 + t^2) dif t.
$
Ad esempio, per calcolare $display(integral frac(1, 1 + sin x) dif x)$ su $(-pi/2, pi)$ ci si riconduce a una semplicissima funzione razionale in $t$:
$
  integral frac(1, 1 + frac(2t, 1 + t^2)) dot frac(2, 1 + t^2) dif t = integral frac(2, (1 + t)^2) dif t = - frac(2, 1 + t) + k = - frac(2, 1 + tan(x/2)) + k.
$

=== Integrazione di funzioni razionali (fratti semplici)

Qualunque funzione razionale $f(x) = P(x)/Q(x)$ (rapporto di due polinomi a coefficienti reali) ammette sempre una primitiva elementare esprimibile mediante polinomi, logaritmi e arcotangenti. È fondamentale rispettare sempre l'*ordine gerarchico delle due fasi* seguenti: solo quando il numeratore ha grado *strettamente inferiore* al denominatore funziona la decomposizione in fratti semplici senza perdere il termine polinomiale!

1. *Riduzione del grado (obbligatoria se $deg P >= deg Q$):* si esegue la divisione polinomiale tra $P(x)$ e $Q(x)$, scrivendo $P(x) = Q(x) D(x) + R(x)$ con $deg R < deg Q$, sicché:
   $
     integral frac(P(x), Q(x)) dif x = integral D(x) dif x + integral frac(R(x), Q(x)) dif x,
   $
   riducendosi sempre al caso in cui il numeratore ha grado strettamente minore del denominatore.

2. *Decomposizione del denominatore quadratico ($deg R < deg Q$ con $Q(x) = a x^2 + b x + c$, $a != 0$):* si distinguono tre casi in base al discriminante $Delta = b^2 - 4 a c$:
   - *$Delta > 0$ (radici reali distinte $x_1, x_2$):* si cercano due costanti $A, B in RR$ tali che:
     $
       frac(R(x), a(x - x_1)(x - x_2)) = frac(A, x - x_1) + frac(B, x - x_2),
     $
     dando origine alla somma di due logaritmi $A log |x - x_1| + B log |x - x_2|$.
   - *$Delta = 0$ (radice reale doppia $x_0$):* il polinomio è un quadrato perfetto $a(x - x_0)^2$, e si decompone come:
     $
       frac(R(x), a(x - x_0)^2) = frac(A, x - x_0) + frac(B, (x - x_0)^2),
     $
     dando un logaritmo $A log |x - x_0|$ più una potenza razionale $-B / (x - x_0)$. (Attenzione: non dimenticare entrambi gli addendi se $x_0$ è doppia!)
   - *$Delta < 0$ (nessuna radice reale, polinomio irriducibile su $RR$):* se al numeratore compare un polinomio lineare $R(x) = m x + q$, prima si fa comparire la derivata $Q'(x) = 2 a x + b$ scrivendo $R(x) = alpha Q'(x) + beta$: il termine $display(alpha frac(Q'(x), Q(x)))$ si integra subito in $alpha log |Q(x)|$, mentre per la costante residua $display(frac(beta, Q(x)))$ si *completa il quadrato* riscrivendo $Q(x) = a[(x + h)^2 + omega^2]$, che si integra in un'$arctan$.

3. *Decomposizione generale e frazioni «modello» di ordine $n >= 2$:* per un denominatore di grado arbitrario fattorizzato su $RR$ in fattori distinti (radici reali $alpha_i$ di molteplicità $m_i$ e trinomi monici irriducibili $x^2 + p_j x + q_j$ con $p_j^2 - 4 q_j < 0$ di molteplicità $n_j$),
   $
     B(x) = c product_(i=1)^r (x - alpha_i)^(m_i) product_(j=1)^s (x^2 + p_j x + q_j)^(n_j),
   $
   la frazione propria $R(x) / B(x)$ (con $deg R < deg B$) si decompone in modo unico come somma di fratti semplici fino alle rispettive molteplicità:
   $
     frac(R(x), B(x)) = sum_(i=1)^r sum_(ell=1)^(m_i) frac(A_(i,ell), (x - alpha_i)^ell) + sum_(j=1)^s sum_(t=1)^(n_j) frac(B_(j,t) x + C_(j,t), (x^2 + p_j x + q_j)^t).
   $
   Ad esempio, per un denominatore con una radice reale doppia e un trinomio irriducibile doppio si imposta:
   $
     frac(P(x), (x - 1)^2 (x^2 + 1)^2) = frac(A, x - 1) + frac(B, (x - 1)^2) + frac(C x + D, x^2 + 1) + frac(E x + F, (x^2 + 1)^2).
   $
   Dopo eventuale traslazione lineare e completamento del quadrato, ogni addendo di ordine $n >= 2$ si riduce a tre *frazioni «modello»* (con $k in RR$):
   $
     integral frac(1, x^n) dif x = - frac(1, (n - 1) x^(n - 1)) + k quad (x != 0), quad quad integral frac(x, (1 + x^2)^n) dif x = - frac(1, 2(n - 1)(1 + x^2)^(n - 1)) + k,
   $
   mentre per $I_n = integral (1 + x^2)^(-n) dif x$, integrando per parti $I_(n-1)$ con fattore finito $(1 + x^2)^(-(n-1))$ e fattore differenziale $1$, si ottiene la *formula ricorsiva*:
   $
     I_n = frac(x, 2(n - 1)(1 + x^2)^(n - 1)) + frac(2n - 3, 2n - 2) I_(n - 1) quad (n >= 2), quad quad "con " I_1 = arctan x + k.
   $

#esempio(titolo: "Esempi svolti di decomposizione in fratti semplici")[
  1. *Caso $Delta > 0$:* per $display(integral frac(1, x^2 - 1) dif x)$, scomponiamo $x^2 - 1 = (x - 1)(x + 1)$ e imponiamo $1/(x^2 - 1) = A/(x - 1) + B/(x + 1)$, ottenendo $A = 1/2, B = -1/2$:
     $
       integral frac(1, x^2 - 1) dif x = integral (frac(1/2, x - 1) - frac(1/2, x + 1)) dif x = 1/2 log abs(frac(x - 1, x + 1)) + k.
     $
  2. *Caso completo con divisione polinomiale ($deg P >= deg Q$) e $Delta < 0$:* calcoliamo
     $
       integral frac(x^3 + 2 x^2 + 7 x + 4, x^2 + 2 x + 5) dif x.
     $
     Poiché $deg P = 3 >= 2 = deg Q$, eseguiamo prima la divisione polinomiale osservando che $x(x^2 + 2x + 5) = x^3 + 2x^2 + 5x$, da cui resta il resto lineare $R(x) = 2x + 4$:
     $
       frac(x^3 + 2 x^2 + 7 x + 4, x^2 + 2 x + 5) = x + frac(2 x + 4, x^2 + 2 x + 5).
     $
     Il denominatore $Q(x) = x^2 + 2x + 5$ ha discriminante $Delta = 4 - 20 = -16 < 0$ (irriducibile). Isoliamo quindi $Q'(x) = 2x + 2$ al numeratore del resto ($2x + 4 = (2x + 2) + 2$) e completiamo il quadrato $x^2 + 2x + 5 = (x + 1)^2 + 4$:
     $
       integral frac(x^3 + 2 x^2 + 7 x + 4, x^2 + 2 x + 5) dif x &= integral x dif x + integral frac(2 x + 2, x^2 + 2 x + 5) dif x + 2 integral frac(dif x, 4 [((x + 1)/2)^2 + 1]) \
       &= 1/2 x^2 + log(x^2 + 2x + 5) + arctan(frac(x + 1, 2)) + k.
     $
]

=== Esempi guidati combinati (più tecniche in sequenza)

Negli esercizi d'esame raramente un integrale si risolve con un solo passaggio: quasi sempre occorre prima una sostituzione per eliminare una radice o un argomento composto, e solo in un secondo momento applicare parti oppure i fratti semplici. Vediamo due svolgimenti completi passo per passo.

1. *Sostituzione seguita da integrazione per parti:* calcoliamo per $x > 0$
   $
     I = integral arctan sqrt(x) dif x.
   $
   La presenza di $sqrt(x)$ dentro l'arcotangente suggerisce la sostituzione inversa $t = sqrt(x) > 0$, ovvero $x = t^2$ e $dif x = 2 t dif t$. L'integrale si trasforma così in un prodotto tra un polinomio e un'arcotangente:
   $
     I = integral 2 t arctan t dif t.
   $
   Applicando ora l'integrazione per parti con fattore finito $f(t) = arctan t$ (la cui derivata diventa razionale) e fattore differenziale $g'(t) = 2t$ (con primitiva $g(t) = t^2$), otteniamo:
   $
     I = t^2 arctan t - integral frac(t^2, 1 + t^2) dif t.
   $
   Per l'ultimo integrale razionale usiamo l'artificio $t^2 = (t^2 + 1) - 1$:
   $
     integral frac(t^2 + 1 - 1, 1 + t^2) dif t = integral (1 - frac(1, 1 + t^2)) dif t = t - arctan t + c.
   $
   Riunendo i termini e tornando alla variabile originale $t = sqrt(x)$ (poiché $x = t^2$), ricaviamo infine:
   $
     integral arctan sqrt(x) dif x = (x + 1) arctan sqrt(x) - sqrt(x) + k quad (k in RR, space x > 0).
   $

2. *Divisione polinomiale e fratti semplici con polo doppio:* calcoliamo su ciascuno degli intervalli $(-infinity, 0)$, $(0, 1)$ e $(1, +infinity)$
   $
     J = integral frac(x^3 + 1, x(x - 1)^2) dif x.
   $
   Poiché il numeratore e il denominatore hanno entrambi grado $3$ ($x(x - 1)^2 = x^3 - 2x^2 + x$), dobbiamo eseguire preliminarmente la divisione polinomiale:
   $
     x^3 + 1 = 1 dot (x^3 - 2x^2 + x) + (2x^2 - x + 1) ==> frac(x^3 + 1, x(x - 1)^2) = 1 + frac(2x^2 - x + 1, x(x - 1)^2).
   $
   Scomponiamo ora la frazione propria in fratti semplici tenendo conto sia della radice semplice $x = 0$ sia della radice *doppia* $x = 1$:
   $
     frac(2x^2 - x + 1, x(x - 1)^2) = frac(A, x) + frac(B, x - 1) + frac(C, (x - 1)^2) = frac(A(x - 1)^2 + B x(x - 1) + C x, x(x - 1)^2).
   $
   Uguagliando i numeratori e valutando prima nei nodi comodi:
   - per $x = 0$ si ottiene $1 = A(-1)^2 ==> A = 1$;
   - per $x = 1$ si ottiene $2 - 1 + 1 = C dot 1 ==> C = 2$;
   - confrontando i coefficienti di $x^2$ nei due membri ($2 = A + B$) segue $B = 2 - 1 = 1$.
   Integrando termine a termine su ciascun intervallo del dominio otteniamo quindi:
   $
     integral frac(x^3 + 1, x(x - 1)^2) dif x = x + log |x| + log |x - 1| - frac(2, x - 1) + k.
   $

#mappa-decisionale("Scelta rapida della tecnica di integrazione")[
  - *Immediata o composta ($phi'(x)$ visibile):* applica la tavola delle primitive composte.
  - *Prodotto polinomio $times$ ($e^x, sin x, cos x$) o presenza di $log x, arctan x, arcsin x$:* *integrazione per parti*.
  - *Funzione composta / radici o potenze dispari di $sin x, cos x$:* *sostituzione* ($y = phi(x)$).
  - *Rapporto di polinomi $P(x)/Q(x)$:* divisione se $deg P >= deg Q$, poi *fratti semplici* secondo il segno di $Delta$.
]

=== Raccordo continuo di primitive per funzioni definite a tratti

Concludiamo con una situazione tipica in cui torna decisiva la struttura per intervalli delle primitive: determinare *l'unica* primitiva $F$ su tutto $RR$ di una funzione definita a tratti che soddisfi una condizione iniziale assegnata. Consideriamo:
$
  f(x) = cases(
    e^x & "se " x < 0,
    frac(1, 1 + x^2) & "se " x >= 0,
  )
$
e imponiamo $F(1) = 2$. Si noti anzitutto che $lim_(x -> 0^-) e^x = 1 = lim_(x -> 0^+) 1/(1 + x^2)$, quindi $f$ è *continua su tutto $RR$* e ammette primitive su tutto $RR$.
1. Integrando separatamente sui due intervalli aperti $(-infinity, 0)$ e $(0, +infinity)$, otteniamo *due* costanti additive potenzialmente distinte:
   $
     F(x) = cases(
       e^x + k_1 & "se " x < 0,
       arctan x + k_2 & "se " x >= 0.
     )
   $
2. La condizione iniziale $F(1) = 2$ ricade sul ramo $x >= 0$, quindi fissa subito $k_2$:
   $
     arctan 1 + k_2 = 2 ==> k_2 = 2 - pi / 4.
   $
3. Poiché una primitiva su $RR$ deve essere derivabile — e quindi *continua* — anche nel punto di raccordo $x_0 = 0$, imponiamo $lim_(x -> 0^-) F(x) = F(0)$:
   $
     1 + k_1 = 0 + k_2 ==> k_1 = k_2 - 1 = 1 - pi / 4.
   $
Verificando infine le derivate laterali ($F'_-(0) = e^0 = 1 = 1/(1 + 0^2) = F'_+(0)$), la funzione trovata appartiene a $C^1 (RR)$ ed è la sola primitiva richiesta.
