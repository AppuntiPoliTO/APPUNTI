#import "template.typ": *
// Per compilazione autonoma decommentare: #show: conf

= Formula di Taylor

#nota[
  *Notazione del capitolo.* $x_0$ indica il punto interno a $dom f$ attorno al quale centriamo lo sviluppo ($x_0 = 0$ nel caso di Maclaurin). $B(x_0)$ indica un intorno generico di $x_0$ e $B_delta (x_0) = (x_0 - delta, x_0 + delta)$ un intorno di raggio $delta > 0$. Inoltre $log$ indica il logaritmo naturale e $o((x - x_0)^n)$ il resto di Peano per $x -> x_0$.
]

La retta tangente sostituisce localmente una funzione derivabile con un polinomio di primo grado. È però un'approssimazione grossolana non appena la curva presenta curvatura, flessi o cancellazioni nei limiti ($sin x - x$, $cos x - 1 + x^2/2$). La formula di Taylor estende questa idea costruendo il polinomio di grado $n$ che riproduce tutte le derivate di $f$ fino all'ordine $n$ nel punto $x_0$, permettendo sia di calcolare limiti complessi tramite semplice algebra polinomiale, sia di classificare i punti critici quando la derivata seconda si annulla.

// ============================================================
== Dal primo ordine ai polinomi di Taylor
// ============================================================

L'idea della formula di Taylor è *approssimare localmente* una funzione $f(x)$ vicino a un punto $x_0$ mediante un polinomio $P_n (x)$ centrato in $x_0$, molto più semplice da valutare, derivare e integrare rispetto a funzioni trascendenti o irrazionali.

Finora conosciamo già tre approssimazioni di grado basso ($0$ o $1$):
1. *Continuità in $x_0$:* $f(x) = f(x_0) + o(1)$ per $x -> x_0$ (polinomio costante, grado $0$): garantisce solo che lo scarto tende a zero.
2. *Derivabilità in $x_0$ (prima formula dell'incremento finito):*
   $
     f(x) = underbrace(f(x_0) + f'(x_0)(x - x_0), "polinomio di grado 1") + underbrace(o(x - x_0), "errore") quad "per " x -> x_0.
   $
   Qui l'errore si annulla più velocemente della distanza lineare $|x - x_0|$.
3. *Seconda formula dell'incremento finito (Lagrange):* se $f$ è derivabile in un intorno $B(x_0)$, per ogni $x in B(x_0)$ esiste un punto intermedio $c$ compreso tra $x$ e $x_0$ tale che $f(x) = f(x_0) + f'(c)(x - x_0)$.

Per ridurre ulteriormente l'errore attorno a $x_0$ — portandolo a $o((x - x_0)^n)$ — occorre aumentare il grado $n$ del polinomio approssimante richiedendo a $f$ maggiore *regolarità* in $x_0$.

=== Costruzione del polinomio di secondo grado

Vediamo in concreto come nasce il coefficiente $1/(2!)$ nel caso $n = 2$. Cerchiamo una costante $a in RR$ tale che, aggiungendo il termine quadratico $a(x - x_0)^2$ alla retta tangente, l'errore si annulli più in fretta di $(x - x_0)^2$:
$
  f(x) = f(x_0) + f'(x_0)(x - x_0) + a(x - x_0)^2 + o((x - x_0)^2) quad "per " x -> x_0.
$
Per definizione di $o$-piccolo, ciò equivale al limite:
$
  lim_(x -> x_0) (f(x) - f(x_0) - f'(x_0)(x - x_0) - a(x - x_0)^2) / ((x - x_0)^2) = 0.
$
Poiché per $x -> x_0$ sia il numeratore sia il denominatore tendono a $0$, applicando una sola volta il teorema di de l'Hôpital con $f$ derivabile in un intorno di $x_0$ e due volte derivabile in $x_0$ otteniamo:
$
  lim_(x -> x_0) (f'(x) - f'(x_0) - 2 a(x - x_0)) / (2(x - x_0)) = lim_(x -> x_0) [ 1/2 dot (f'(x) - f'(x_0)) / (x - x_0) - a ] = 1/2 f''(x_0) - a = 0 ==> a = 1/2 f''(x_0).
$
Si noti un fatto sottile e importante: per determinare $a$ abbiamo applicato de l'Hôpital *una volta sola* e poi usato la definizione di $f''(x_0)$ come limite del rapporto incrementale di $f'$ — non è quindi necessaria la continuità di $f''$ in $x_0$, ma solo la sua esistenza nel punto!

#nota[
  *Formula di Taylor di grado 2.* Se $x_0 in intA(dom f)$, $f$ è derivabile in un intorno $B(x_0)$ ed esiste $f''(x_0) in RR$, allora per $x -> x_0$:
  $
    f(x) = underbrace(f(x_0) + f'(x_0)(x - x_0) + 1/2 f''(x_0)(x - x_0)^2, "Polinomio di Taylor di grado 2") + underbrace(o((x - x_0)^2), "resto di Peano").
  $
]

=== Derivate successive e classi di regolarità

Sia $f : I -> RR$ derivabile nei punti interni $intA(I)$. Procedendo ricorsivamente si definisce la *derivata $n$-esima* in $x_0 in intA(I)$:
$
  f^((n))(x_0) = (f^((n-1)))'(x_0) = lim_(x -> x_0) (f^((n-1))(x) - f^((n-1))(x_0)) / (x - x_0).
$
Su un intervallo aperto $I$, ricordiamo le classi di regolarità: $C^0 (I)$ (continue), $C^1 (I)$ (derivabili con $f'$ continua), $C^n (I)$ (derivabili $n$ volte con $f^((n))$ continua) e $C^infinity (I)$ (derivabili infinite volte, es. polinomi, $e^x$, $sin x$, $cos x$).

Come già visto nel Cap. 2 per $x |x| in C^1 (RR) without C^2 (RR)$, moltiplicando $|x|$ per potenze superiori di $x$ si guadagna un ordine di regolarità per volta:

#esempio(titolo: [Esempio: funzione in $C^2 (RR)$ ma non in $C^3 (RR)$])[
  Consideriamo $f(x) = x^2 |x|$ (pari a $x^3$ per $x >= 0$ e a $-x^3$ per $x < 0$). Le prime due derivate valgono $f'(x) = 3 x |x|$ e $f''(x) = 6 |x|$, entrambe continue su tutto $RR$ con $f'(0) = f''(0) = 0$: dunque $f in C^2 (RR)$. Tuttavia per $x != 0$ risulta $f'''(x) = 6$ per $x > 0$ e $f'''(x) = -6$ per $x < 0$: i limiti destro e sinistro di $f'''$ in $0$ differiscono, quindi $f'''(0)$ non esiste e $f in.not C^3 (RR)$.
]

// ============================================================
== Formula di Taylor con resto di Peano
// ============================================================

Generalizzando la costruzione del grado $2$ a un ordine arbitrario $n >= 1$, il coefficiente di $(x - x_0)^k$ deve compensare esattamente il fattore $k!$ che compare derivando $k$ volte la potenza $(x - x_0)^k$. È questa la proprietà che rende unico il polinomio di Taylor.

#domanda-esame(numero: 23, tag: [Esami 07/02/2025 · 06/02/2026])[Definire il polinomio di Taylor di grado $n$ centrato in $x_0$, enunciare la Formula di Taylor con resto di Peano e dimostrarla per induzione.]

#block(breakable: false)[
  *Definizione 3.2.1 (Polinomio di Taylor).* Sia $f$ #ipotesi[derivabile $n$ volte in un punto $x_0 in intA(dom f)$]. Si dice *polinomio di Taylor* di $f$ di grado $n$ centrato in $x_0$ il polinomio:
  $
    P_(n,f)(x) &= f(x_0) + f'(x_0)(x - x_0) + (f''(x_0)) / (2!) (x - x_0)^2 + dots.c + (f^((n))(x_0)) / (n!) (x - x_0)^n \
    &= sum_(k=0)^n (f^((k))(x_0)) / (k!) (x - x_0)^k.
  $
]

Prima della dimostrazione per induzione serve un lemma algebrico elementare ma decisivo: derivando il polinomio di Taylor di grado $n$ di $f$ si ottiene esattamente il polinomio di Taylor di grado $n - 1$ della funzione derivata $f'$. Questo abbassamento di grado è ciò che permette all'ipotesi induttiva su $f'$ di far scattare il passo $n$ per $f$.

*Lemma 3.2.1.* _Se $f$ è derivabile $n$ volte in $x_0 in intA(dom f)$, allora $(P_(n,f))'(x) = P_(n-1, f')(x)$ per ogni $x in RR$._

#dimostrazione(titolo: "Dimostrazione (Lemma 3.2.1)")[
  Derivando termine a termine $P_(n,f)(x)$ rispetto a $x$ (il termine costante $f(x_0)$ sparisce):
  $
    (P_(n,f))'(x) &= f'(x_0) + f''(x_0)(x - x_0) + dots.c + n / (n!) f^((n))(x_0)(x - x_0)^(n-1) \
    &= f'(x_0) + (f')'(x_0)(x - x_0) + dots.c + 1 / ((n - 1)!) (f')^((n-1))(x_0)(x - x_0)^(n-1) = P_(n-1, f')(x).
  $
  L'identità vale dunque identicamente per ogni $x in RR$.
]

*Teorema 3.2.1 (Formula di Taylor con resto di Peano).* _Sia $f$ #ipotesi[derivabile $n$ volte in $x_0 in intA(dom f)$]. Allora esiste un intorno $B(x_0) subset.eq dom f$ tale che, per $x -> x_0$:_
$
  f(x) = P_(n,f)(x) + o((x - x_0)^n) = sum_(k=0)^n (f^((k))(x_0)) / (k!) (x - x_0)^k + o((x - x_0)^n).
$

#dimostrazione(titolo: "Dimostrazione (Teorema 3.2.1, per induzione)")[
  1. *Base dell'induzione:* la tesi è già nota per $n = 1$ (definizione di differenziabilità) e per $n = 2$ (dimostrata nella Sez. 3.1.1 via de l'Hôpital).

  2. *Ipotesi induttiva:* supponiamo che la formula valga all'ordine $n - 1$ per qualunque funzione derivabile $n - 1$ volte in $x_0$. Poiché $f$ è derivabile $n$ volte in $x_0$, la funzione derivata $f'$ esiste in un intorno di $x_0$ ed è derivabile $n - 1$ volte in $x_0$: possiamo dunque applicare l'ipotesi induttiva a $f'$, ottenendo:
     $
       lim_(x -> x_0) (f'(x) - P_(n-1, f')(x)) / ((x - x_0)^(n-1)) = 0.
     $

  3. *Passo induttivo:* vogliamo dimostrare che $lim_(x -> x_0) (f(x) - P_(n,f)(x)) / ((x - x_0)^n) = 0$. Poiché $P_(n,f)(x_0) = f(x_0)$, il rapporto si presenta in forma indeterminata $0/0$. Derivando numeratore e denominatore e sfruttando il Lemma 3.2.1:
     $
       lim_(x -> x_0) (f'(x) - (P_(n,f))'(x)) / (n(x - x_0)^(n-1)) = 1 / n lim_(x -> x_0) (f'(x) - P_(n-1, f')(x)) / ((x - x_0)^(n-1)) = 0.
     $

  Per il teorema di de l'Hôpital esiste anche il limite iniziale e vale $0$, il che conclude l'induzione.
]

La differenza $R_n (x) = f(x) - P_(n,f)(x) = o((x - x_0)^n)$ è detta *resto di Peano* di ordine $n$ centrato in $x_0$. Quando $x_0 = 0$, si parla di *formula di Maclaurin* di ordine $n$:
$
  f(x) = f(0) + f'(0) x + (f''(0)) / (2!) x^2 + dots.c + (f^((n))(0)) / (n!) x^n + o(x^n) quad "per " x -> 0.
$

Qualsiasi polinomio di grado $<= n$ che approssimi $f(x)$ a meno di $o((x - x_0)^n)$ coincide necessariamente con il polinomio di Taylor calcolato con le derivate. Il teorema seguente dimostra questa proprietà di unicità, trasformando il calcolo degli sviluppi in una tecnica puramente algebrica.

*Teorema 3.2.2 (Unicità del polinomio di Taylor).* _Sia $f$ derivabile $n$ volte in $x_0 in intA(dom f)$. Se esiste un polinomio $P_n (x) = a_0 + a_1 (x - x_0) + dots.c + a_n (x - x_0)^n$ di grado $<= n$ tale che $f(x) = P_n (x) + o((x - x_0)^n)$ per $x -> x_0$, allora $P_n$ coincide necessariamente con $P_(n,f)$, ossia $a_k = (f^((k))(x_0))/(k!)$ per ogni $k = 0, dots, n$._

Nel punto $x_0$, il polinomio $P_(n,f)(x)$ condivide con la funzione $f$ la quota $f(x_0)$, la pendenza $f'(x_0)$ della retta tangente, la concavità $f''(x_0)$ e tutte le derivate fino all'ordine $n$ (*contatto di ordine almeno $n$*).

_Idea della dimostrazione:_ sottraendo $P_n (x)$ dal polinomio di Taylor $P_(n,f)(x)$ si ottiene $Q_n (x) = sum_(k=0)^n (a_k - (f^((k))(x_0)) / k!)(x - x_0)^k = o((x - x_0)^n)$; mandando $x -> x_0$ e dividendo iterativamente per $(x - x_0)^k$ ($k = 0, 1, dots, n$) si ricava che tutti i coefficienti di $Q_n$ sono nulli.

Operativamente, il Teorema 3.2.2 permette di combinare sviluppi noti tramite somme, prodotti e composizioni troncando oltre il grado $n$, con la certezza di ritrovare i coefficienti esatti di Taylor. Va però ricordata la natura *locale* dell'approssimazione: vicino a $x_0$ i polinomi $P_n$ aderiscono sempre meglio alla funzione al crescere di $n$, mentre lontano dal centro si discostano rapidamente.

#align(center)[
  #cetz.canvas(length: 1cm, {
    stile-plot()
    plot.plot(
      size: (8.4, 5.0),
      axis-style: "school-book",
      x-min: -2.2, x-max: 2.0,
      y-min: -0.7, y-max: 4.8,
      x-tick-step: 1, y-tick-step: 1,
      x-label: $x$, y-label: $y$,
      legend: "inner-north-west",
      {
        plot.add(domain: (-2.1, 1.55), samples: 200, style: (stroke: 1.5pt + c-vel), label: $e^x$, calc.exp)
        plot.add(domain: (-1.95, 1.65), samples: 200, style: (stroke: 1.25pt + c-forza), label: $P_3 (x)$, x => 1 + x + 0.5 * x * x + (x * x * x) / 6.0)
        plot.add(domain: (-2.0, 1.65), samples: 200, style: (stroke: 1.25pt + c-norm), label: $P_2 (x)$, x => 1 + x + 0.5 * x * x)
        plot.add(domain: (-1.65, 1.8), samples: 40, style: (stroke: (paint: c-aux, dash: "dashed", thickness: 1.05pt)), label: $P_1 (x)$, x => 1 + x)
        punto-plot(((0, 1),), fill: c-geo, stroke: 0.8pt + c-geo)
      },
    )
  })
]
#dida[Approssimazione locale di $e^x$ in $x_0 = 0$: al crescere del grado $n$, $P_n (x)$ aderisce sempre più a lungo vicino a $0$, ma diverge lontano dall'origine.]

// ============================================================
== Formula di Taylor con resto di Lagrange
// ============================================================

Il resto di Peano è puramente *qualitativo*: afferma che $(R_n (x)) / (x - x_0)^n -> 0$ per $x -> x_0$, ma non ci dice *quanto sia grande* l'errore in un punto fisso concreto come $x = x_0 + 0","1$. Per ottenere stime numeriche dell'errore di troncamento occorre una formula *quantitativa*, che generalizzi il Teorema di Lagrange a derivate di ordine superiore: il *resto di Lagrange*.

*Teorema 3.3.1 (Formula di Taylor con resto di Lagrange).* _Sia $f$ #ipotesi[di classe $C^n (B(x_0))$ (derivabile $n$ volte con derivata $n$-esima continua in un intorno $B(x_0)$) e derivabile $n+1$ volte in $B(x_0) without {x_0}$]. Allora per ogni $x in B(x_0) without {x_0}$ esiste un punto $c(x)$ nell'intervallo aperto di estremi $x$ e $x_0$ tale che:_
$
  f(x) = P_(n,f)(x) + (f^((n+1))(c(x))) / ((n + 1)!) (x - x_0)^(n+1).
$
Il termine $R_n (x) = (f^((n+1))(c(x))) / ((n + 1)!) (x - x_0)^(n+1)$ è il *resto di Lagrange*. Pur non conoscendo il valore esatto di $c(x)$, se si riesce a maggiorare $|f^((n+1))(t)| <= M$ su tutto l'intervallo di estremi $x_0$ e $x$, si ottiene la stima esplicita dell'errore:
$
  |R_n (x)| <= (M |x - x_0|^(n+1)) / ((n + 1)!).
$

Saper scegliere tra resto di Peano e resto di Lagrange è fondamentale nella pratica:
- il *resto di Peano* richiede soltanto che $f$ sia derivabile $n$ volte nel punto $x_0$ (una volta di meno rispetto a Lagrange) ed è lo strumento naturale per *calcolare limiti* in $x_0$ e *classificare punti critici*, dove conta il comportamento asintotico locale per $x -> x_0$;
- il *resto di Lagrange* richiede $f in C^n$ su un intorno di $x_0$ e la derivabilità fino all'ordine $n + 1$ sull'intorno forato $B(x_0) without {x_0}$, e serve ogni volta che occorra *stimare numericamente l'errore* commesso troncando lo sviluppo in un punto fissato $x != x_0$, oppure *dimostrare disuguaglianze* valide su un intervallo.

In particolare, dal segno della derivata $(n+1)$-esima discendono disuguaglianze classiche usate negli studi di funzione: ad esempio, sviluppando $e^x$ al primo ordine attorno a $0$, per ogni $x in RR$ esiste $c$ tra $0$ e $x$ tale che $e^x = 1 + x + (e^c / 2) x^2 >= 1 + x$ (poiché $e^c / 2 x^2 >= 0$ ovunque).

Un secondo punto pratico importante riguarda gli *sviluppi centrati in $x_0 != 0$*: la tavola di Maclaurin vale soltanto quando l'argomento tende a $0$, quindi per espandere una funzione attorno a un altro centro $x_0$ conviene introdurre la variabile traslata $t = x - x_0 -> 0$ e riscrivere la funzione in termini di $t$. Ad esempio, per sviluppare $f(x) = log x$ centrato in $x_0 = 1$ fino all'ordine $4$ senza calcolare quattro derivate successive, poniamo $t = x - 1$ (cioè $x = 1 + t$):
$
  log x = log(1 + (x - 1)) = (x - 1) - 1/2 (x - 1)^2 + 1/3 (x - 1)^3 - 1/4 (x - 1)^4 + o((x - 1)^4).
$
Analogamente, per sviluppare $e^x$ centrato in $x_0 = 2$ conviene fattorizzare $e^x = e^2 dot e^(x - 2)$ e sostituire $t = x - 2$ nello sviluppo di Maclaurin di $e^t$, ottenendo $e^2 sum_(k=0)^n (x - 2)^k / (k!) + o((x - 2)^n)$ con tre righe di algebra.

#esempio(titolo: "Esempio 1: stima numerica dell'errore con il resto di Lagrange")[
  Approssimiamo $e^(0","1)$ usando il polinomio di Maclaurin di $e^x$ di grado $n = 2$, cioè $P_2 (0","1) = 1 + 0","1 + (0","1)^2 / 2 = 1","105$. Poiché $f'''(t) = e^t$, sull'intervallo $[0; 0","1]$ vale $0 < f'''(c) < e^(0","1) < 3$, da cui la stima quantitativa dell'errore:
  $
    |R_2 (0","1)| = (e^c (0","1)^3) / (3!) <= (3 dot 10^(-3)) / 6 = 0","5 dot 10^(-3) = 0","0005.
  $
  Sappiamo così con certezza che $e^(0","1) in (1","105; 1","1055)$.
]

#esempio(titolo: "Esempio 2: scelta del grado minimo tramite il resto di Lagrange")[
  Vogliamo approssimare $sin(0","2)$ con errore inferiore a $10^(-5)$ usando il polinomio di Maclaurin $P_n (0","2)$ di $f(x) = sin x$. Poiché tutte le derivate di $sin x$ valgono $plus.minus sin t$ oppure $plus.minus cos t$, si ha $|f^((n+1))(c)| <= 1$ ovunque, da cui la stima esplicita:
  $
    |R_n (0","2)| <= ((0","2)^(n+1)) / ((n + 1)!).
  $
  Controlliamo i primi gradi:
  - per $n = 2$ (dove $P_2 (x) = x$), l'errore può arrivare fino a $(0","2)^3 / 6 approx 1","33 dot 10^(-3) > 10^(-5)$ (insufficiente);
  - per $n = 3$, l'errore stimato è $(0","2)^4 / 24 approx 6","67 dot 10^(-5) > 10^(-5)$ (ancora insufficiente);
  - per $n = 4$, il termine di grado $4$ di $sin x$ è nullo quindi $P_4 (x) = x - x^3/6$ coincide con $P_3 (x)$, ma il resto sale al quinto ordine:
    $
      |R_4 (0","2)| <= (0","2)^5 / (5!) = (3","2 dot 10^(-4)) / 120 approx 2","67 dot 10^(-6) < 10^(-5).
    $
  Basta dunque fermarsi al polinomio cubico $0","2 - (0","2)^3/6 approx 0","198667$ (che coincide con $P_4 (0","2)$ grazie alla simmetria dispari) per avere una precisione garantita migliore di $10^(-5)$.
]

#esempio(titolo: "Esempio 3: ordine massimo di Peano vs resto di Lagrange")[
  Calcoliamo la formula di Maclaurin di $f(x) = x^(10/3)$ fino al massimo ordine possibile:
  $
    f(0) = 0, quad f'(x) = 10/3 x^(7/3) => f'(0) = 0, \
    f''(x) = 70/9 x^(4/3) => f''(0) = 0, quad f'''(x) = 280/27 x^(1/3) => f'''(0) = 0.
  $
  Poiché $f'''$ non è derivabile in $x = 0$ (presenta un flesso a tangente verticale), l'ordine massimo con resto di Peano è $n = 3$: $f(x) = o(x^3)$ per $x -> 0$. Tuttavia, per $x != 0$ esiste $f^((4))(x) = (280)/(81) x^(-2/3)$, quindi con il resto di Lagrange possiamo scrivere per ogni $x != 0$:
  $
    f(x) = 1/(4!) dot (280)/(81) c^(-2/3) x^4
  $
  per un opportuno $c$ compreso tra $0$ e $x$.
]

Una seconda applicazione classica del resto di Lagrange è la dimostrazione di *disuguaglianze* tra una funzione e i suoi polinomi di Maclaurin. Per $f(x) = e^x$ su $(0, +infinity)$ al secondo ordine esiste $c in (0, x)$ tale che:
$
  e^x = 1 + x + x^2 / 2 + e^c / (3!) x^3 > 1 + x + x^2 / 2 quad (forall x > 0),
$
perché il resto $e^c / 6 x^3$ è strettamente positivo su tutto $(0, +infinity)$. Analogamente, per $f(x) = sin x$ su $[0, +infinity)$ vale la doppia disuguaglianza $x - x^3 / 6 <= sin x <= x$ (con uguaglianza in $x = 0$):
- *stima dall'alto ($sin x <= x$):* al primo ordine con resto di Lagrange, per $x in (0, pi]$ esiste $c_1 in (0, x)$ con $sin c_1 > 0$ tale che $sin x = x - 1/2 (sin c_1) x^2 <= x$, mentre per $x > pi$ vale banalmente $sin x <= 1 < x$;
- *stima dal basso ($sin x >= x - x^3 / 6$):* al secondo ordine ($f''(0) = 0$ e $f'''(c_2) = -cos c_2 >= -1$), per ogni $x > 0$ esiste $c_2 in (0, x)$ tale che $sin x = x + ((-cos c_2) / 6) x^3 >= x - x^3 / 6$.

// ============================================================
== Sviluppi di Maclaurin notevoli e simmetria
// ============================================================

Prima di presentare la tavola degli sviluppi fondamentali attorno all'origine, osserviamo come la parità o disparità della funzione dimezzi i calcoli e migliori gratis di un'unità l'ordine del resto di Peano.

#block(breakable: false)[
  *Proposizione 3.4.1 (Parità e sviluppi di Maclaurin).* _Sia $f$ derivabile $n$ volte in $x = 0$:_
  - _Se $f$ è *pari*, allora $f^((2k+1))(0) = 0$ per ogni $2k+1 <= n$; lo sviluppo contiene solo potenze pari e l'ordine $2k <= n - 1$ ammette resto $o(x^(2k+1))$._
  - _Se $f$ è *dispari*, allora $f^((2k))(0) = 0$ per ogni $2k <= n$; lo sviluppo contiene solo potenze dispari e l'ordine $2k+1 <= n - 1$ ammette resto $o(x^(2k+2))$._
]

#dimostrazione(titolo: "Dimostrazione (Proposizione 3.4.1)")[
  1. *Caso $f$ pari:* derivando $f(-x) = f(x)$ su $B(0)$ con la regola della catena:
     $
       f(-x) = f(x) ==> -f'(-x) = f'(x) quad ("dispari, quindi " f'(0) = 0) ==> f''(-x) = f''(x) quad ("pari").
     $
     Per induzione tutte le derivate di ordine dispari $2k + 1 <= n$ sono dispari e si annullano in $0$, quindi lo sviluppo d'ordine $2k$ ha resto $o(x^(2k+1))$.
  2. *Caso $f$ dispari:* analogamente,
     $
       f(-x) = -f(x) ==> f'(-x) = f'(x) quad ("pari") ==> -f''(-x) = f''(x) quad ("dispari, quindi " f''(0) = 0).
     $
     Per induzione tutte le derivate di ordine pari $2k <= n$ si annullano in $0$, lasciando solo le potenze dispari di $x$.
]

Ecco la tavola degli sviluppi di Maclaurin fondamentali per $x -> 0$, tutti espressi in formato pieno:

#block(breakable: false)[
  #table(
    columns: (auto, 1fr),
    fill: (_, y) => if y == 0 { c-tabella-head } else if calc.even(y) { c-tabella-stripe } else { white },
    align: (left + horizon, left + horizon),
    text(fill: c-tabella-head-text, weight: "bold")[Funzione],
    text(fill: c-tabella-head-text, weight: "bold")[Sviluppo di Maclaurin per $x -> 0$],
    [$e^x$], [$display(1 + x + x^2 / (2!) + x^3 / (3!) + dots.c + x^n / (n!) + o(x^n))$],
    [$sin x$], [$display(x - x^3 / (3!) + x^5 / (5!) - dots.c + (-1)^k x^(2k+1) / ((2k+1)!) + o(x^(2k+2)))$],
    [$cos x$], [$display(1 - x^2 / (2!) + x^4 / (4!) - dots.c + (-1)^k x^(2k) / ((2k)!) + o(x^(2k+1)))$],
    [$sinh x$], [$display(x + x^3 / (3!) + x^5 / (5!) + dots.c + x^(2k+1) / ((2k+1)!) + o(x^(2k+2)))$],
    [$cosh x$], [$display(1 + x^2 / (2!) + x^4 / (4!) + dots.c + x^(2k) / ((2k)!) + o(x^(2k+1)))$],
    [$log(1 + x)$], [$display(x - x^2 / 2 + x^3 / 3 - x^4 / 4 + dots.c + (-1)^(n-1) x^n / n + o(x^n))$],
    [$display(1 / (1 - x))$, $display(1 / (1 + x))$], [$display(1 + x + x^2 + dots.c + x^n + o(x^n))$, $quad display(1 - x + x^2 - dots.c + (-1)^n x^n + o(x^n))$],
    [$(1 + x)^alpha quad (alpha in RR)$], [$display(1 + alpha x + (alpha(alpha - 1)) / (2!) x^2 + dots.c + binom(alpha, n) x^n + o(x^n))$],
    [$arctan x$], [$display(x - x^3 / 3 + x^5 / 5 - dots.c + (-1)^k x^(2k+1) / (2k+1) + o(x^(2k+2)))$],
    [$tan x$], [$display(x + x^3 / 3 + 2/15 x^5 + o(x^6))$],
    [$arcsin x$], [$display(x + x^3 / 6 + 3/40 x^5 + o(x^6))$],
  )
]

dove, per ogni esponente reale $alpha in RR$ e $k in NN$, il *coefficiente binomiale generalizzato* è definito da $binom(alpha, 0) = 1$ e
$
  binom(alpha, k) = (alpha(alpha - 1) dots.c (alpha - k + 1)) / (k!) quad (k >= 1);
$
in particolare, quando $alpha in NN$ si annulla per ogni $k > alpha$, ritrovando il consueto binomio di Newton finito. I due casi non interi più frequenti negli esercizi sono ($alpha = 1/2$ e $alpha = -1/2$):
$
  sqrt(1 + x) = 1 + 1/2 x - 1/8 x^2 + o(x^2), quad quad frac(1, sqrt(1 + x)) = 1 - 1/2 x + 3/8 x^2 + o(x^2).
$

// ============================================================
== Algebra degli sviluppi e calcolo dei limiti
// ============================================================

Grazie al Teorema 3.2.2 di unicità, possiamo costruire nuovi sviluppi combinando sviluppi noti. Siano $F_n (x) = sum_(k=0)^n a_k (x - x_0)^k$ e $G_n (x) = sum_(k=0)^n b_k (x - x_0)^k$ i polinomi di Taylor di grado $n$ centrati in $x_0$ di $f$ e $g$:

1. *Combinazione lineare:* per ogni $alpha, beta in RR$,
   $
     (alpha f + beta g)(x) = alpha F_n (x) + beta G_n (x) + o((x - x_0)^n) quad "per " x -> x_0.
   $
2. *Prodotto:* moltiplicando $F_n (x) dot G_n (x)$ si raccolgono i termini fino al grado $n$ e si assorbono tutti quelli di grado $> n$ nel resto $o((x - x_0)^n)$:
   $
     (f dot g)(x) = sum_(k=0)^n (sum_(h=0)^k a_h b_(k-h)) (x - x_0)^k + o((x - x_0)^n) quad "per " x -> x_0.
   $

#dimostrazione(titolo: "Dimostrazione della formula del prodotto")[
  1. *Espansione del prodotto:* per $x -> x_0$, moltiplichiamo i due sviluppi fino all'ordine $n$:
     $
       f(x) dot g(x) &= [F_n (x) + o((x - x_0)^n)] dot [G_n (x) + o((x - x_0)^n)] \
       &= F_n (x) G_n (x) + F_n (x) o((x - x_0)^n) + G_n (x) o((x - x_0)^n) + o((x - x_0)^n) dot o((x - x_0)^n).
     $

  2. *Assorbimento dei resti:* poiché i polinomi $F_n (x)$ e $G_n (x)$ sono continui in $x_0$ (e quindi localmente limitati), tutti gli addendi dopo $F_n (x) G_n (x)$ appartengono a $o((x - x_0)^n)$. Nel prodotto polinomiale $F_n (x) G_n (x)$, i monomi di grado $> n$ sono anch'essi $o((x - x_0)^n)$, mentre il coefficiente di $(x - x_0)^k$ per $k <= n$ è $sum_(h=0)^k a_h b_(k-h)$.

  Per il Teorema 3.2.2 di unicità, il polinomio troncato al grado $n$ coincide esattamente con il polinomio di Taylor di $f dot g$.
]

3. *Composizione $g(f(x))$:* se $x_0 = 0$ e $f(0) = 0$ (cioè $t = f(x) -> 0$ per $x -> 0$), si sostituisce lo sviluppo di $f(x)$ al posto della variabile $t$ nello sviluppo di Maclaurin di $g(t)$, sviluppando poi le potenze $[f(x)]^k$ e troncando tutto oltre il grado $n$. Se invece $f(0) != 0$, non si può sostituire direttamente negli sviluppi centrati in $0$: occorre prima ricondursi a una quantità infinitesima (es. raccogliendo la costante o riscrivendo $g$ attorno a $f(0)$).

#esempio(titolo: [Esempi di algebra degli sviluppi ($x -> 0$)])[
  1. *Prodotto ($sin x dot cosh x$ all'ordine 5):*
     $
       sin x dot cosh x &= (x - x^3/6 + x^5/120 + o(x^6)) (1 + x^2/2 + x^4/24 + o(x^5)) \
       &= x + (1/2 - 1/6) x^3 + (1/120 - 1/12 + 1/24) x^5 + o(x^5) \
       &= x + 1/3 x^3 - 1/30 x^5 + o(x^5).
     $
  2. *Composizione con $f(0) = 0$ ($cos(sinh x)$ all'ordine 5):* posto $t = sinh x = x + x^3/6 + o(x^4)$, poiché il termine quadratico raddoppia le potenze è sufficiente sviluppare $t$ fino all'ordine $3$ in $t^2$ e fino all'ordine $1$ in $t^4$:
     $
       cos(sinh x) &= 1 - 1/2 (x + x^3/6 + o(x^4))^2 + 1/24 (x + o(x^2))^4 + o(x^5) \
       &= 1 - 1/2 (x^2 + x^4/3 + o(x^5)) + x^4/24 + o(x^5) = 1 - 1/2 x^2 - 1/8 x^4 + o(x^5).
     $
  3. *Composizione con $f(0) != 0$ ($log(1 + cos x)$ all'ordine 4):* poiché $1 + cos x -> 2 != 0$, raccogliamo $2$:
     $
       log(1 + cos x) = log[2 (1 + (cos x - 1)/2)] = log 2 + log(1 + t), quad t = (cos x - 1)/2 = -x^2/4 + x^4/48 + o(x^5),
     $
     da cui $log(1 + cos x) = log 2 - x^2/4 - x^4/96 + o(x^4)$.
]

#nota-attenzione(titolo: "Attenzione — Regime di validità degli sviluppi di Taylor", tag: [Feedback 07/02/2025 · 13/06/2025])[
  1. Gli sviluppi notevoli di Maclaurin valgono *solo quando l'argomento $y$ tende a $0$*:
     - $log(1 + x^4) = x^4 + o(x^4)$ vale *solo per $x -> 0$*;
     - $arctan(1/x^2) = 1/x^2 + o(1/x^2)$ vale *solo per $x -> plus.minus infinity$* (dove $y = 1/x^2 -> 0$);
     - $log x = (x - 1) + o(x - 1)$ vale *solo per $x -> 1$* (non per $x -> 0^+$ né per $x -> +infinity$!).
     Non si possono *mai* combinare nello stesso calcolo sviluppi validi in regimi incompatibili ($x -> 0$ vs $x -> +infinity$).
  2. In un prodotto o rapporto, la trascurabilità di un addendo rispetto a un altro vale *all'interno della somma*, mai isolando i singoli fattori di un prodotto.
]

#domanda-esame(numero: 24, tag: [Esami 2018/19 · 06/02/2026])[Sia $f : RR -> RR$ di classe $C^3 (RR)$ tale che $f(x) = 3x + x^2 + o(x^3)$ per $x -> 0$. Scrivere lo sviluppo di Maclaurin di ordine $3$ di $g(x) = (f(x))^2 - x cos f(x) + x$ e calcolare $g'''(0)$.]

Poiché $f(0) = 0$, l'argomento $t = f(x)$ tende a $0$ per $x -> 0$: possiamo quindi sostituire direttamente lo sviluppo noto di $f(x)$ nelle singole componenti e applicare infine il Teorema 3.2.2 di unicità per leggere $g'''(0)$ dal coefficiente di $x^3$.

#dimostrazione(titolo: "Svolgimento")[
  1. *Sviluppo di $(f(x))^2$:* sviluppando il quadrato e conservando i monomi fino al grado $3$ (poiché $3x dot o(x^3) = o(x^4)$ e $x^4 = o(x^3)$):
     $
       (f(x))^2 = (3x + x^2 + o(x^3))^2 = 9x^2 + 6x^3 + o(x^3).
     $

  2. *Sviluppo di $x cos f(x)$:* poiché $t = f(x) -> 0$ per $x -> 0$, sostituiamo nello sviluppo $cos t = 1 - t^2/2 + o(t^2)$ (fermandoci all'ordine $2$ perché il fattore esterno $x$ innalzerà il grado di $1$):
     $
       cos f(x) = 1 - 1 / 2 (9x^2 + o(x^2)) + o(x^2) = 1 - 9 / 2 x^2 + o(x^2).
     $
     Moltiplicando per $x$ si ottiene quindi:
     $
       x cos f(x) = x - 9 / 2 x^3 + o(x^3).
     $

  3. *Somma e calcolo di $g'''(0)$:* combinando tutti gli addendi per $x -> 0$, i termini lineari si elidono:
     $
       g(x) = (9x^2 + 6x^3) - (x - 9/2 x^3) + x + o(x^3) = 9x^2 + 21 / 2 x^3 + o(x^3).
     $
     Per l'unicità del polinomio di Taylor (Teorema 3.2.2), il coefficiente di $x^3$ vale $(g'''(0)) / (3!) = 21/2$, da cui:
     $
       g'''(0) = 6 dot 21 / 2 = 63.
     $
  La stessa tecnica algebrica permette di trattare composizioni con $f(0) != 0$ (come $x + log f(x)$ quando $f(0) = 1$) riconducendo il logaritmo alla forma $log(1 + u)$.
]

Nell'algebra degli sviluppi conviene ricordare tre regole operative di precisione che evitano di perdere o sovrastimare il grado di accuratezza dei calcoli (per $x -> 0$):
- *Assorbimento e prodotti:* vale $o(x^p) + o(x^q) = o(x^(min(p,q)))$ (prevale il resto di ordine inferiore), $x^m dot o(x^p) = o(x^(m+p))$ e $o(x^p) dot o(x^q) = o(x^(p+q))$.
- *Elevamento a potenza di uno sviluppo:* se $f(x) = a x^r + dots + o(x^n)$ con $a != 0$ e $r >= 1$, elevando al quadrato il prodotto incrociato tra il termine dominante $a x^r$ e l'errore $o(x^n)$ produce un resto $o(x^(r + n))$. Ad esempio, $(x + o(x^3))^2 = x^2 + o(x^4)$ (e *non* $o(x^6)$!); tralasciare il doppio prodotto con $o(x^3)$ porterebbe a mantenere termini di grado superiore non giustificati dall'ordine del resto.
- *Quozienti mediante Maclaurin:* dovendo sviluppare $1 / (1 + u)$ quando $u -> 0$, invece di forzare de l'Hôpital basta usare la serie geometrica $1/(1 + u) = 1 - u + u^2 - u^3 + dots + (-1)^m u^m + o(u^m)$ (caso $(1 + u)^(-1)$ della tavola); combinando poi con la moltiplicazione polinomiale si ricava facilmente, per esempio, lo sviluppo di $tan x = (sin x) / (cos x)$ oppure di $x / (e^x - 1)$.

=== Applicazione al calcolo dei limiti

#nota-metodo(titolo: "Procedura risolutiva — Sviluppi di Taylor nei limiti")[
  Nei limiti in forma indeterminata $0/0$:
  1. individua l'ordine complessivo del denominatore (o del primo termine non nullo) per capire a quale grado $n$ arrestare il numeratore;
  2. sviluppa ogni funzione mantenendo esplicitamente il resto $o(x^k)$ ad ogni passaggio;
  3. se i termini di ordine più basso si cancellano, aumenta il grado di sviluppo fino al primo ordine in cui i termini non si elidono, quindi applica il P.E.T.T.
]

#esempio(titolo: "Esempio: limite con cancellazione al terzo e quinto ordine")[
  1. Calcoliamo $display(lim_(x -> 0) (sin x - x + x^3/6) / (x^5))$. Al primo e al terzo ordine il numeratore si elide lasciando solo $o(x^3)$, che non permette ancora di confrontare con $x^5$; sviluppando $sin x$ fino al quinto ordine:
     $
       lim_(x -> 0) ((x - x^3/6 + x^5/120 + o(x^5)) - x + x^3/6) / (x^5) = lim_(x -> 0) (x^5/120 + o(x^5)) / (x^5) = 1/120.
     $
  2. In modo analogo, per $display(lim_(x -> 0) (tan x - sin x) / x^3)$, sviluppando al terzo ordine abbiamo $tan x = x + x^3/3 + o(x^3)$ e $sin x = x - x^3/6 + o(x^3)$, quindi la parte lineare $x$ si elide e resta $(1/3 + 1/6) x^3 / x^3 = 1/2$.
  3. Quando il denominatore è esso stesso una somma con cancellazioni (ad esempio $x^2 (cos x - 1)$ oppure $sin^2 x$), conviene prima determinare l'ordine principale del denominatore separatamente. Nel limite $display(lim_(x -> 0) (e^(x^2) - 1 - x^2) / (x^2 sin^2 x))$, il denominatore vale $x^2 (x + o(x))^2 = x^4 + o(x^4)$, ossia ha parte principale di grado $4$; sviluppando quindi l'esponenziale con $t = x^2$ fino a $t^2 = x^4$:
     $
       lim_(x -> 0) ((1 + x^2 + x^4/2 + o(x^4)) - 1 - x^2) / (x^4 + o(x^4)) = lim_(x -> 0) (x^4/2 + o(x^4)) / (x^4 + o(x^4)) = 1/2.
     $
]

Si apprezza così perché Taylor risulti di solito molto più rapido e sicuro di ripetute applicazioni della regola di de l'Hôpital: mentre derivare più volte prodotti o funzioni composte genera espressioni sempre più lunghe (con rischio di errori di calcolo), la sostituzione polinomiale di Maclaurin isola direttamente i coefficienti dominanti mediante algebra elementare e rende immediatamente visibile, attraverso il resto $o(x^k)$, se occorre aggiungere un termine ulteriore.

=== Asintoti all'infinito tramite Taylor

Lo sviluppo di Taylor non serve soltanto nei limiti per $x -> 0$: con il cambio di variabile $t = 1/x -> 0$ si trasforma nello strumento più rapido e sicuro per determinare *asintoti obliqui* e *posizione del grafico* all'infinito ($x -> plus.minus infinity$).

Consideriamo ad esempio $f(x) = x e^(1/x)$ definita per $x != 0$. Quando $x -> plus.minus infinity$, l'argomento $t = 1/x$ tende a $0$, quindi possiamo applicare lo sviluppo di Maclaurin di $e^t$ al secondo ordine:
$
  e^(1/x) = 1 + 1/x + 1 / (2 x^2) + o(1 / x^2) quad (x -> plus.minus infinity).
$
Moltiplicando per $x$ otteniamo immediatamente la decomposizione lineare più termine correttivo:
$
  f(x) = x e^(1/x) = x + 1 + 1 / (2 x) + o(1 / x).
$
Senza calcolare separatamente i due limiti di $m$ e $q$, leggiamo subito che la retta $y = x + 1$ è asintoto obliquo *bilaterale* (sia per $x -> +infinity$ sia per $x -> -infinity$), poiché $f(x) - (x + 1) = 1/(2x) + o(1/x) -> 0$. Inoltre il primo termine residuo $1/(2x)$ ci rivela da che lato il grafico si avvicina all'asintoto: per $x -> +infinity$ vale $1/(2x) > 0$, quindi la curva sta *al di sopra* della retta; per $x -> -infinity$ vale $1/(2x) < 0$, quindi la curva sta *al di sotto*.

// ============================================================
== Segno locale e caratterizzazione dei punti critici
// ============================================================

Quando in un punto critico ($f'(x_0) = 0$) risulta anche $f''(x_0) = 0$, la concavità quadratica si annulla e la retta tangente non basta a decidere la natura del punto. La formula di Taylor rivela che in un intorno sufficientemente piccolo di $x_0$ il comportamento di $f(x) - f(x_0)$ è interamente governato dal *primo termine non nullo* dello sviluppo: basta quindi guardare la parità e il segno della prima derivata successiva diversa da zero.

*Lemma 3.6.1 (Segno locale).* _Sia $x_0 in intA(dom g)$ e supponiamo che esista $n in NN$ tale che $g(x) = a(x - x_0)^n + o((x - x_0)^n)$ per $x -> x_0$, con $a != 0$. Allora esiste $B_delta (x_0)$ tale che per ogni $x in B_delta (x_0) without {x_0}$, $g(x)$ ha lo stesso segno di $a(x - x_0)^n$. In particolare:_
- _se $n$ è pari, $g(x)$ ha lo stesso segno di $a$ sia a destra che a sinistra di $x_0$;_
- _se $n$ è dispari, $g(x)$ cambia segno passando da $(x_0 - delta, x_0)$ a $(x_0, x_0 + delta)$._

#dimostrazione(titolo: "Dimostrazione (Lemma 3.6.1)")[
  Dall'ipotesi $g(x) = a(x - x_0)^n + o((x - x_0)^n)$, dividendo per il termine dominante $a(x - x_0)^n != 0$ per $x != x_0$ si ottiene:
  $
    lim_(x -> x_0) (g(x)) / (a(x - x_0)^n) = lim_(x -> x_0) [ 1 + (o((x - x_0)^n)) / (a(x - x_0)^n) ] = 1 > 0.
  $
  Per il teorema della permanenza del segno, esiste un intorno forato $B_delta (x_0) without {x_0}$ su cui $(g(x)) / (a(x - x_0)^n) > 0$, ossia $g(x)$ e $a(x - x_0)^n$ hanno esattamente lo stesso segno.
]

*Teorema 3.6.1 (Caratterizzazione dei punti critici).* _Sia $f$ #ipotesi[derivabile $n$ volte ($n >= 2$) in $x_0 in intA(dom f)$], e supponiamo che esista $k in {2, 3, dots, n}$ tale che:_
$
  f'(x_0) = f''(x_0) = dots.c = f^((k-1))(x_0) = 0 quad "e" quad f^((k))(x_0) != 0.
$
1. _Se $k$ è *pari* e $f^((k))(x_0) > 0$ $==>$ $x_0$ è punto di *minimo locale*._
2. _Se $k$ è *pari* e $f^((k))(x_0) < 0$ $==>$ $x_0$ è punto di *massimo locale*._
3. _Se $k$ è *dispari* $==>$ $x_0$ è punto di *flesso a tangente orizzontale*._

#dimostrazione(titolo: "Dimostrazione (Teorema 3.6.1)")[
  1. *Sviluppo di Taylor al primo termine non nullo:* poiché le derivate da $1$ a $k - 1$ si annullano in $x_0$, la formula di Taylor di ordine $k$ centrata in $x_0$ si riduce a:
     $
       f(x) - f(x_0) = 1 / (k!) f^((k))(x_0)(x - x_0)^k + o((x - x_0)^k) quad "per " x -> x_0.
     $

  2. *Analisi del segno tramite il Lemma 3.6.1:* ponendo $g(x) = f(x) - f(x_0)$ e $a = (f^((k))(x_0)) / (k!) != 0$, esiste $B_delta (x_0) without {x_0}$ su cui $f(x) - f(x_0)$ ha il segno di $a(x - x_0)^k$:
     - se $k$ è *pari*, $(x - x_0)^k > 0$ per $x != x_0$: quindi $f(x) > f(x_0)$ se $f^((k))(x_0) > 0$ (*minimo locale*), e $f(x) < f(x_0)$ se $f^((k))(x_0) < 0$ (*massimo locale*);
     - se $k$ è *dispari*, $(x - x_0)^k$ cambia segno attraversando $x_0$: il grafico passa da una parte all'altra della tangente orizzontale $y = f(x_0)$ (*punto di flesso*).

  Ciò completa la caratterizzazione del punto critico $x_0$.
]

#block(breakable: false, width: 100%, above: 0.8em, below: 0.8em)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.9em,
    align: (center + top, center + top, center + top),
    [
      *Minimo locale* \
      #cetz.canvas(length: 1cm, {
        stile-plot(zero: false)
        plot.plot(
          size: (3.9, 2.9),
          axis-style: "school-book",
          x-min: -1.35, x-max: 1.35,
          y-min: 0, y-max: 2.25,
          x-tick-step: none, y-tick-step: none,
          x-ticks: (),
          x-label: $x$, y-label: none,
          {
            plot.add(domain: (-1.2, 1.2), samples: 150, style: (stroke: 1.45pt + c-norm), x => 0.5 + 1.05 * x * x)
            plot.add(domain: (-0.95, 0.95), samples: 10, style: (stroke: (paint: c-vel, dash: "dashed", thickness: 1.0pt)), _ => 0.5)
            punto-plot(((0, 0.5),), fill: c-vel, stroke: 0.8pt + c-vel)
            plot.annotate(resize: false, {
              draw.content((0.0, -0.04), text(size: 8.5pt)[$x_0$], anchor: "north", padding: 4pt)
            })
          },
        )
      }) \
      #text(size: 8.5pt, fill: c-neutro)[$k$ pari, $f^((k))(x_0) > 0$]
    ],
    [
      *Massimo locale* \
      #cetz.canvas(length: 1cm, {
        stile-plot(zero: false)
        plot.plot(
          size: (3.9, 2.9),
          axis-style: "school-book",
          x-min: -1.35, x-max: 1.35,
          y-min: 0, y-max: 2.25,
          x-tick-step: none, y-tick-step: none,
          x-ticks: (),
          x-label: $x$, y-label: none,
          {
            plot.add(domain: (-1.2, 1.2), samples: 150, style: (stroke: 1.45pt + c-norm), x => 1.9 - 1.05 * x * x)
            plot.add(domain: (-0.95, 0.95), samples: 10, style: (stroke: (paint: c-vel, dash: "dashed", thickness: 1.0pt)), _ => 1.9)
            punto-plot(((0, 1.9),), fill: c-vel, stroke: 0.8pt + c-vel)
            plot.annotate(resize: false, {
              draw.content((0.0, -0.04), text(size: 8.5pt)[$x_0$], anchor: "north", padding: 4pt)
            })
          },
        )
      }) \
      #text(size: 8.5pt, fill: c-neutro)[$k$ pari, $f^((k))(x_0) < 0$]
    ],
    [
      *Flesso orizzontale* \
      #cetz.canvas(length: 1cm, {
        stile-plot(zero: false)
        plot.plot(
          size: (3.9, 2.9),
          axis-style: "school-book",
          x-min: -1.35, x-max: 1.35,
          y-min: 0, y-max: 2.25,
          x-tick-step: none, y-tick-step: none,
          x-ticks: (),
          x-label: $x$, y-label: none,
          {
            plot.add(domain: (-1.12, 1.12), samples: 150, style: (stroke: 1.45pt + c-norm), x => 1.2 + 0.8 * x * x * x)
            plot.add(domain: (-0.95, 0.95), samples: 10, style: (stroke: (paint: c-vel, dash: "dashed", thickness: 1.0pt)), _ => 1.2)
            punto-plot(((0, 1.2),), fill: c-vel, stroke: 0.8pt + c-vel)
            plot.annotate(resize: false, {
              draw.content((0.0, -0.04), text(size: 8.5pt)[$x_0$], anchor: "north", padding: 4pt)
            })
          },
        )
      }) \
      #text(size: 8.5pt, fill: c-neutro)[$k$ dispari, $f^((k))(x_0) != 0$]
    ],
  )
]

Per fissare l'intuizione geometrica del Teorema 3.6.1 prima di esaminare un esempio numerico, si confrontino tre prototipi fondamentali centrati in $x_0 = 0$:
- $f_1(x) = x^3$ ha $f'_1 (0) = f''_1 (0) = 0$ e $f'''_1 (0) = 6 != 0$ ($k = 3$ dispari): il segno di $x^3$ si inverte passando da $x < 0$ a $x > 0$, quindi la curva attraversa la retta tangente orizzontale $y = 0$ formando un flesso ascendente.
- $f_2(x) = x^4$ ha $f'_2 (0) = f''_2 (0) = f'''_2 (0) = 0$ e $f_2^((4))(0) = 24 > 0$ ($k = 4$ pari, positivo): pur avendo concavità nulla in $0$, la quarta derivata positiva mantiene il grafico sopra $y = 0$ su entrambi i lati, rendendo $x_0 = 0$ un minimo locale.
- $f_3(x) = -x^4$ ha anch'essa prime tre derivate nulle ma $f_3^((4))(0) = -24 < 0$ ($k = 4$ pari, negativo): il grafico resta al di sotto della tangente orizzontale su entrambi i lati e $x_0 = 0$ è un massimo locale.

Non occorre dunque fermarsi al test della derivata seconda quando $f''(x_0) = 0$: basta proseguire nello sviluppo di Taylor fino al primo monomio non nullo, che da solo decide la geometria locale.

#esempio(titolo: "Esempio: classificazione da uno sviluppo di Taylor")[
  1. Supponiamo che una funzione $f$ abbia per $x -> 5$ lo sviluppo di Taylor di ordine 4:
     $
       f(x) = -7 + 2(x - 5)^4 + o((x - 5)^4).
     $
     I coefficienti di $(x-5)^1, (x-5)^2, (x-5)^3$ sono nulli, quindi $f'(5) = f''(5) = f'''(5) = 0$. Inoltre $(f^((4))(5))/(4!) = 2 => f^((4))(5) = 48 > 0$. Poiché la prima derivata non nulla è di ordine pari $k = 4$ ed è positiva ($f^((4))(5) > 0$), $x_0 = 5$ è un punto di *minimo locale*.
  2. Consideriamo $g(x) = e^(x^2) - cos x - 3/2 x^2$ attorno a $x_0 = 0$. Sviluppando entrambi i termini fino all'ordine $4$ (e assorbendo nel resto di ordine superiore):
     $
       g(x) = (1 + x^2 + x^4/2) - (1 - x^2/2 + x^4/24) - 3/2 x^2 + o(x^4) = 11/24 x^4 + o(x^4).
     $
     Senza calcolare alcuna derivata terza o quarta per sostituzione, l'unicità del polinomio di Taylor garantisce subito $g'(0) = g''(0) = g'''(0) = 0$ e $(g^((4))(0))/(4!) = 11/24 > 0$, quindi $x_0 = 0$ è un *minimo locale* con $g(0) = 0$.
]

=== Sviluppi di Maclaurin composti e quozienti all'ordine $4$

Per fissare le tecniche algebriche della Sez. 3.5 su un caso tipico da prova scritta, determiniamo lo sviluppo di Maclaurin fino all'ordine $4$ di $h(x) = e^(sin x)$ per $x -> 0$. Ponendo $t = sin x -> 0$:
$
  t = x - x^3 / 6 + o(x^4),
$
osserviamo che nello sviluppo $e^t = 1 + t + t^2/2 + t^3/6 + t^4/24 + o(t^4)$ basta sviluppare ciascuna potenza $t^k$ conservando soltanto i monomi di grado $<= 4$:
- $t = x - x^3 / 6 + o(x^4)$;
- $t^2 = (x - x^3 / 6 + o(x^4))^2 = x^2 - 1/3 x^4 + o(x^4)$ (il doppio prodotto $2 dot x dot (-x^3/6)$ dà $-x^4/3$, mentre tutti i prodotti successivi superano il grado $4$);
- $t^3 = (x + o(x^2))^3 = x^3 + o(x^4)$ e $t^4 = (x + o(x))^4 = x^4 + o(x^4)$.
Sommando i quattro contributi divisi per i rispettivi fattoriali otteniamo lo sviluppo esatto al quarto ordine:
$
  e^(sin x) &= 1 + (x - x^3/6) + 1/2 (x^2 - x^4/3) + 1/6 x^3 + 1/24 x^4 + o(x^4) \
  &= 1 + x + 1/2 x^2 - 1/8 x^4 + o(x^4),
$
notando che i termini in $x^3$ ($-1/6 + 1/6 = 0$) si elidono esattamente. Questo stesso procedimento evita qualunque derivata quarta composta di $e^(sin x)$ e permette di calcolare immediatamente limiti ad alta cancellazione:
$
  lim_(x -> 0) frac(e^(sin x) - 1 - x - x^2 / 2, x^4) = lim_(x -> 0) frac(- 1/8 x^4 + o(x^4), x^4) = -1 / 8.
$
