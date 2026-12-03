#import "../../figs/_helpers.typ": fig-safe, img-flag

== Giustificazione del criterio dell'Hessiano ed estensione a $RR^n$

Il criterio di classificazione in due variabili basato su $det H f(P_0)$ discende direttamente dallo sviluppo di Taylor del secondo ordine e dalla diagonalizzazione della matrice Hessiana. Questa lettura chiarisce inoltre come estendere il metodo a funzioni di $n$ variabili.

=== Ruolo del termine misto e cambio di variabili

Sia $f: D subset.eq RR^2 -> RR$ di classe $C^2$ con un punto critico nell'origine $O = (0, 0)$, ossia $nabla f(O) = (0, 0)$. Senza perdita di generalità assumiamo $f(O) = 0$ (altrimenti basta studiare $f(P) - f(O)$): lo sviluppo di Taylor al secondo ordine vicino a $O$ si riduce ai termini quadratici:

$ f(x, y) = a x^2 + b x y + c y^2 + o(x^2 + y^2) $

Poiché $f(0, 0) = 0$, classificare $O$ equivale a determinare il segno di $f$ in un intorno dell'origine, dove il resto $o(x^2 + y^2)$ è trascurabile rispetto alla parte quadratica non degenere. Se mancasse il termine misto ($b = 0$), il segno sarebbe immediato: entrambi i coefficienti $a, c > 0$ danno un minimo, $a, c < 0$ un massimo, mentre segni discordi producono una sella (la funzione cresce lungo un asse e decresce lungo l'altro).

La presenza del termine $b x y$ impedisce questa lettura diretta. Per eliminarlo, esprimiamo lo sviluppo in forma compatta per $P = (x, y) -> O$:

$ f(P) = 1/2 (H f(O) P) dot P + o(|P|^2) $

Poiché $f in C^2$, per il teorema di Schwarz la matrice $H f(O)$ è *simmetrica*. Essa ammette quindi una base ortonormale di autovettori $arrow(u)_1, arrow(u)_2$ ($arrow(u)_1 dot arrow(u)_2 = 0$, $|arrow(u)_1| = |arrow(u)_2| = 1$) associati a due autovalori reali $lambda_1, lambda_2$.

Scrivendo il punto $P$ nelle nuove coordinate $(X, Y)$ rispetto alla base degli autovettori, ossia $P = X arrow(u)_1 + Y arrow(u)_2$, per linearità di $H f(O)$ e definizione di autovettore ($H f(O) arrow(u)_k = lambda_k arrow(u)_k$) risulta:

$ H f(O) P = X H f(O) arrow(u)_1 + Y H f(O) arrow(u)_2 = lambda_1 X arrow(u)_1 + lambda_2 Y arrow(u)_2 $

Eseguendo il prodotto scalare con $P = X arrow(u)_1 + Y arrow(u)_2$ e sfruttando l'ortonormalità ($arrow(u)_1 dot arrow(u)_1 = arrow(u)_2 dot arrow(u)_2 = 1$, $arrow(u)_1 dot arrow(u)_2 = 0$), i termini incrociati spariscono:

$ (H f(O) P) dot P = lambda_1 X^2 + lambda_2 Y^2, quad |P|^2 = |X arrow(u)_1 + Y arrow(u)_2|^2 = X^2 + Y^2 $

Nelle coordinate $(X, Y)$ lo sviluppo assume quindi la forma canonica priva di termine misto:

$ f(P) = 1/2 (lambda_1 X^2 + lambda_2 Y^2) + o(X^2 + Y^2) $

=== Legame tra autovalori, determinante e traccia

Il comportamento locale di $f$ vicino a $O$ dipende esclusivamente dal segno degli autovalori $lambda_1, lambda_2$. Escluso il caso degenere in cui almeno un autovalore è nullo (equivalente a $det H f(O) = lambda_1 lambda_2 = 0$), si distinguono due situazioni:

- *Autovalori discordi ($lambda_1 lambda_2 < 0$):* equivale a $det H f(O) = lambda_1 lambda_2 < 0$. Ponendo $Y = 0$ si ha $f(P) approx 1/2 lambda_1 X^2$, mentre per $X = 0$ si ha $f(P) approx 1/2 lambda_2 Y^2$: la funzione cambia segno vicino a $O$, che è un *punto di sella*.
- *Autovalori concordi ($lambda_1 lambda_2 > 0$):* equivale a $det H f(O) > 0$. Se entrambi sono positivi $f(P) > 0$ vicino a $O$ (*minimo locale*); se entrambi sono negativi $f(P) < 0$ (*massimo locale*).

Per distinguere massimo e minimo senza calcolare gli autovalori, si osserva che:

$ det H f(O) = (partial^2 f) / (partial x^2)(O) dot (partial^2 f) / (partial y^2)(O) - ((partial^2 f) / (partial x partial y)(O))^2 > 0 => (partial^2 f) / (partial x^2)(O) dot (partial^2 f) / (partial y^2)(O) > 0 $

Le due derivate pure hanno dunque *lo stesso segno*. Inoltre la *traccia* della matrice Hessiana eguaglia sia la somma degli autovalori sia la somma degli elementi sulla diagonale principale:

$ "tr" H f(O) = lambda_1 + lambda_2 = (partial^2 f) / (partial x^2)(O) + (partial^2 f) / (partial y^2)(O) $

Se $lambda_1, lambda_2 > 0$, la traccia è positiva; avendo le due derivate pure lo stesso segno, segue necessariamente $(partial^2 f)/(partial x^2)(O) > 0$ (minimo). Analogamente, se $lambda_1, lambda_2 < 0$, risulta $(partial^2 f)/(partial x^2)(O) < 0$ (massimo). Il criterio $2 times 2$ è dunque una scorciatoia algebrica per leggere il segno degli autovalori.

=== Estensione a $RR^n$

*Teorema (classificazione tramite autovalori in $RR^n$).* Siano $D subset.eq RR^n$, $f: D -> RR$ di classe $C^2$ e $P_0$ un punto critico interno a $D$ ($nabla f(P_0) = arrow(0)$). Detti $lambda_1, dots, lambda_n$ gli autovalori reali della matrice Hessiana simmetrica $H f(P_0)$:
1. se tutti gli autovalori di $H f(P_0)$ sono positivi ($lambda_i > 0$ per ogni $i$), allora $P_0$ è un *minimo locale*;
2. se tutti gli autovalori di $H f(P_0)$ sono negativi ($lambda_i < 0$ per ogni $i$), allora $P_0$ è un *massimo locale*;
3. se almeno un autovalore di $H f(P_0)$ è positivo e almeno uno è negativo, allora $P_0$ è un *punto di sella*;
4. se almeno un autovalore è nullo ($lambda_i = 0$ per qualche $i$), il criterio è *inconcludente*: possono presentarsi minimi, massimi o selle e occorrono sviluppi di ordine superiore.

