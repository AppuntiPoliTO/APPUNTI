#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Analiticità e sviluppi delle funzioni elementari

=== Criterio di analiticità

Siano $I subset.eq RR$ un intervallo, $x_0 in I$ e $f in C^oo (I)$. La *serie di Taylor* di $f$ centrata in $x_0$, $sum_(n=0)^oo (f^((n))(x_0)) / n! (x - x_0)^n$, ha come somme parziali di grado $N$ i polinomi di Taylor di $f$, ma stabilire dalla sola definizione se essa converga verso $f$ in un intorno di $x_0$ risulta in genere impraticabile. Per riconoscere l'*analiticità* di una funzione senza calcolarne la serie si utilizza una stima sulle derivate.

*Teorema (Criterio di analiticità).* Siano $I subset.eq RR$ un intervallo e $f in C^oo (I)$. Se esistono #ipotesi[$A, B > 0$ tali che $abs(f^((n))(x)) <= A dot B^n$ per ogni $x in I, n >= 0$], allora $f$ è *analitica* in $I$: per ogni centro $x_0 in I$ la serie di Taylor converge a $f$ su $I$.

*Condizione di crescita sulle derivate.* La disuguaglianza consente alle derivate di crescere al crescere dell'ordine $n$, purché la loro ampiezza non superi una legge esponenziale $A dot B^n$ uniformemente rispetto a $x in I$.

*Caso particolare (derivate equilimitate).* Scegliendo $B = 1$, se esiste una costante $A > 0$ che limita tutte le derivate di $f$ su $I$, ossia

$ abs(f^((n))(x)) <= A quad forall x in I, quad forall n >= 0 $

allora $f$ è *analitica* in $I$. Questa forma ridotta è sufficiente per la quasi totalità delle funzioni elementari.

=== Sviluppi in serie di Taylor delle funzioni elementari

==== Funzione esponenziale

Si consideri $f(x) = e^x$. Poiché $f^((n))(x) = e^x$ per ogni $n >= 0$ ed $e^x$ è crescente, sull'intervallo $I = (-1, 1)$ vale la stima uniforme $abs(f^((n))(x)) = e^x <= e^1 = e$ (quindi il caso particolare del criterio si applica con $A = e$).

Estendendo l'argomento a un generico intervallo simmetrico $I = (-R, R)$ con $R > 0$, si ha:

$ abs(f^((n))(x)) = e^x <= e^R = A quad forall x in (-R, R), quad forall n >= 0 $

Poiché $e^x$ è analitica in $(-R, R)$ per ogni $R > 0$, la funzione esponenziale è *analitica su tutto $RR$* e coincide ovunque con la propria serie di Taylor centrata nell'origine:

$ e^x = sum_(n=0)^oo x^n / n! quad forall x in RR $

*Significato del resto $o(x^N)$.* Confrontando la serie completa con la formula di Taylor troncata al grado $N$, $e^x = sum_(n=0)^N x^n / n! + o(x^N)$, il resto di Peano rappresenta esattamente la coda di tutti i termini omessi:

$ o(x^N) = sum_(n=N+1)^oo x^n / n! $

*Calcolo numerico di $e$.* Valutando lo sviluppo in $x = 1$ si ottiene la serie numerica $e = sum_(n=0)^oo 1 / n!$. Rispetto alla definizione tramite limite $e = lim_(n -> oo) (1 + 1 / n)^n$, la serie converge molto più rapidamente perché $1 / n!$ decresce velocemente al crescere di $n$, rendendola nettamente più efficace per approssimare $e$ con molte cifre decimali.

==== Funzioni trigonometriche, iperboliche e logaritmo

*Seno e coseno.* Ogni derivata di $sin x$ e $cos x$ è $plus.minus sin x$ oppure $plus.minus cos x$, quindi soddisfa $abs(f^((n))(x)) <= 1$ per ogni $x in RR$ e per ogni $n >= 0$. Per il criterio di analiticità (con $A = 1$ e $B = 1$), entrambe le funzioni sono *analitiche su tutto $RR$*:

$ sin x = sum_(n=0)^oo (-1)^n x^(2n+1) / (2n + 1)!, quad cos x = sum_(n=0)^oo (-1)^n x^(2n) / (2n)! quad forall x in RR $

*Funzioni iperboliche.* Poiché $sinh x$ e $cosh x$ sono combinazioni lineari di $e^x$ ed $e^(-x)$, risultano anch'esse analitiche su tutto $RR$, con sviluppi privi di segni alterni:

$ sinh x = sum_(n=0)^oo x^(2n+1) / (2n + 1)!, quad cosh x = sum_(n=0)^oo x^(2n) / (2n)! quad forall x in RR $

*Logaritmo.* Ricavata integrando la serie geometrica di raggio $R = 1$, la funzione $log(1 + x)$ è *analitica in $(-1, 1)$*:

$ log(1 + x) = sum_(n=0)^oo (-1)^n x^(n+1) / (n + 1) = sum_(n=1)^oo (-1)^(n+1) x^n / n quad forall x in (-1, 1) $

=== Applicazioni degli sviluppi in serie

==== Integrazione di funzioni prive di primitiva elementare

Una funzione continua su un intervallo possiede sempre una primitiva per il teorema fondamentale del calcolo integrale, ma in alcuni casi tale primitiva non può essere scritta mediante un numero finito di funzioni elementari. Sviluppando l'integranda in serie di potenze e applicando l'*integrazione termine a termine* (lecita dentro l'intervallo di convergenza), si esprime la primitiva tramite infinite potenze.

*Esempio 1 (Primitiva di $e^(x^2)$).* La funzione $f(x) = e^(x^2)$ è continua su $RR$ e ammette la funzione integrale $F(x) = integral_0^x e^(t^2) dif t$, tale che $F'(x) = e^(x^2)$ per ogni $x in RR$. Partendo da $e^t = sum_(n=0)^oo t^n / n!$ ($forall t in RR$) e sostituendo $t |-> t^2$, si ottiene lo sviluppo in serie di $e^(t^2)$:

$ e^(t^2) = sum_(n=0)^oo t^(2n) / n! quad forall t in RR $

Sostituendo nell'integrale e scambiando somma e integrazione grazie alle proprietà delle serie di potenze, segue:

$ F(x) = integral_0^x sum_(n=0)^oo t^(2n) / n! dif t = sum_(n=0)^oo 1 / n! integral_0^x t^(2n) dif t = sum_(n=0)^oo 1 / n! [t^(2n+1) / (2n + 1)]_0^x = sum_(n=0)^oo x^(2n+1) / ((2n + 1) n!) quad forall x in RR $

La serie ottenuta converge su tutto $RR$ e definisce la primitiva di $e^(x^2)$ che si annulla nell'origine.

*Esempio 2 (Primitiva di $(sin t) / t$).* Anche la primitiva di $(sin t) / t$ non è elementare. Partendo da $sin t = sum_(n=0)^oo (-1)^n t^(2n+1) / (2n + 1)!$ ($forall t in RR$) e dividendo termine a termine per $t$ (con valore $1$ in $t = 0$ per continuità), risulta:

$ (sin t) / t = sum_(n=0)^oo (-1)^n t^(2n) / (2n + 1)! quad forall t in RR $

Integrando termine a termine su $[0, x]$ si ricava lo sviluppo della funzione integrale $F(x) = integral_0^x (sin t) / t dif t$:

$ F(x) = integral_0^x sum_(n=0)^oo (-1)^n t^(2n) / (2n + 1)! dif t = sum_(n=0)^oo (-1)^n / (2n + 1)! integral_0^x t^(2n) dif t = sum_(n=0)^oo (-1)^n x^(2n+1) / ((2n + 1)(2n + 1)!) quad forall x in RR $

#nota-esame(titolo: [Nota d'esame — Coefficiente di $x^k$ in funzioni integrali])[
  Domanda ricorrente agli esami (2018–2024): data $g(x) = integral_0^x t^3 cos(t^2) dif t$, trovare il coefficiente $a_8$ di Maclaurin. Sviluppa l'integranda con le serie note, moltiplica per $t^3$, *integra termine a termine* su $[0, x]$ e leggi direttamente il coefficiente di $x^8$ (senza calcolare derivate!).
]

==== Risoluzione per serie delle equazioni differenziali

Le formule risolutive chiuse esistono solo per classi particolari di equazioni differenziali: ad esempio, un'equazione lineare del secondo ordine a coefficienti variabili come $y'' + x y = 0$ non possiede alcuna formula risolutiva elementare. Il *metodo per serie* consiste nel cercare la soluzione come serie di potenze (ossia la sua serie di Taylor) ricavandone i coefficienti direttamente dall'equazione; troncando la serie si ottengono inoltre approssimazioni numeriche della soluzione.

*Esempio dimostrativo.* Per illustrare il procedimento si consideri un problema elementare di cui è già nota la soluzione $y(x) = e^x$:

$ cases(y' = y, y(0) = 1) $

*1. Impostazione della serie e derivazione.* Si cerca la soluzione nella forma $y(x) = sum_(n=0)^oo a_n x^n$ (assumendo raggio di convergenza positivo, da verificare al termine del calcolo). Derivando termine a termine e riallineando l'indice di sommatoria tramite $n |-> n + 1$ così da esporre la potenza $x^n$, si ha:

$ y'(x) = sum_(n=1)^oo n a_n x^(n-1) = sum_(n=0)^oo (n + 1) a_(n+1) x^n $

*2. Relazione di ricorrenza.* Imponendo l'equazione differenziale $y'(x) = y(x)$ per ogni $x$:

$ sum_(n=0)^oo (n + 1) a_(n+1) x^n = sum_(n=0)^oo a_n x^n $

Uguagliando i coefficienti delle potenze $x^n$ nei due membri si ricava la *relazione di ricorrenza*:

$ (n + 1) a_(n+1) = a_n => a_(n+1) = a_n / (n + 1) quad forall n >= 0 $

*3. Condizione iniziale e calcolo dei coefficienti.* Poiché $y(x) = a_0 + a_1 x + a_2 x^2 + dots$, la condizione iniziale fissa $a_0 = y(0) = 1$. Iterando la ricorrenza si determinano in sequenza tutti i coefficienti:

$ a_1 = a_0 / 1 = 1, quad a_2 = a_1 / 2 = 1 / 2, quad a_3 = a_2 / 3 = 1 / (2 dot 3), quad a_4 = a_3 / 4 = 1 / (2 dot 3 dot 4) $

Da questo andamento segue per ogni $n >= 0$ l'espressione chiusa $a_n = 1 / n!$. La soluzione del problema di Cauchy è dunque $y(x) = sum_(n=0)^oo x^n / n! = e^x$, con raggio di convergenza $R = +oo$ a conferma dell'ipotesi iniziale.

=== Calcolo di sviluppi in serie mediante sviluppi noti

Per determinare la serie di Taylor di una funzione composta in un punto assegnato non si calcolano le derivate di ordine $n$: analogamente ai polinomi di Taylor, si trasforma algebricamente la funzione per ricondurla agli sviluppi noti delle funzioni elementari, mantenendo tutti gli infiniti termini senza resto $o(x^N)$.

*Esempio.* Sviluppare in serie di Taylor centrata in $0$ la funzione:

$ f(x) = log((1 + x) / (1 - x)) $

Per $abs(x) < 1$ le proprietà dei logaritmi consentono di scomporre $f(x) = log(1 + x) - log(1 - x)$. Utilizzando lo sviluppo noto $log(1 + t) = sum_(n=0)^oo (-1)^n t^(n+1) / (n + 1)$ valido per $abs(t) < 1$, si sostituiscono $t = x$ e $t = -x$:

$ log(1 + x) = sum_(n=0)^oo (-1)^n x^(n+1) / (n + 1) $

$ log(1 - x) = sum_(n=0)^oo (-1)^n (-x)^(n+1) / (n + 1) = sum_(n=0)^oo (-1)^(2n+1) x^(n+1) / (n + 1) = - sum_(n=0)^oo x^(n+1) / (n + 1) $

poiché $2n + 1$ è dispari per ogni $n >= 0$ e dunque $(-1)^(2n+1) = -1$. Sottraendo le due serie convergenti su $(-1, 1)$ (il segno meno davanti a $log(1 - x)$ rende positivi i termini della seconda serie) si ottiene:

$ log((1 + x) / (1 - x)) = sum_(n=0)^oo ((-1)^n + 1) / (n + 1) x^(n+1) $

I termini con indice dispari ($n = 2k + 1$) si annullano perché $(-1)^(2k+1) + 1 = 0$, mentre per gli indici pari ($n = 2k$) il coefficiente vale $2 / (2k + 1)$. La serie di Taylor cercata si riduce pertanto alle sole potenze dispari:

$ log((1 + x) / (1 - x)) = 2 sum_(k=0)^oo x^(2k+1) / (2k + 1) quad forall x in (-1, 1) $
