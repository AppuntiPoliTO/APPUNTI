#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Mancata eccitazione e reazione d'indotto

La caratteristica di eccitazione $K Phi (I_e)$, rilevata a vuoto misurando $E_(a 0)$ al variare di $I_e$, è non lineare per saturazione del ferro. Alimentando l'armatura a $V_a$ nominale con $I_e = 0$, resta solo il flusso residuo $B_r$ (#ipotesi[$Phi approx 0$]) e la velocità a vuoto diverge:
$ omega_0 = V_a / (K Phi) -> infinity $
Questa *velocità di fuga* può danneggiare meccanicamente il rotore; l'eccitazione va quindi sempre alimentata prima dell'armatura.

A carico la corrente $I_a$ genera una f.m.m. ortogonale al flusso principale (*reazione d'indotto*), che addensa il flusso su un lato del polo e lo dirada sull'altro: per saturazione il flusso utile medio diminuisce e l'asse neutro si sposta al crescere di $I_a$. In una macchina ad eccitazione serie senza poli ausiliari la posizione angolare $alpha$ dell'asse neutro dipende quindi dalla corrente di alimentazione. Nelle macchine a magneti permanenti, dove la f.m.m. di armatura si oppone al magnete, una sovracorrente (es. allo spunto) può causare *smagnetizzazione permanente*.

== Commutazione e poli ausiliari

La *commutazione* è l'inversione della corrente in una spira (da $+I_a \/ 2$ a $-I_a \/ 2$) nell'intervallo $[0, T]$ in cui la spazzola cortocircuita due lamelle adiacenti sull'asse neutro. Poiché tali spire non contribuiscono alla f.e.m., la tensione indotta alle spazzole è *quasi continua* (meno ondulata al crescere delle lamelle). Nella *commutazione ideale* la corrente varia linearmente con densità uniforme sul contatto e si annulla in $t = T$ sulla lamella uscente.

Nella *commutazione reale* l'induttanza della spira e la f.e.m. del campo residuo rallentano l'inversione: la corrente varia in modo non lineare, la densità sul contatto è disuniforme e aumentano le perdite nel collettore. Se la commutazione è *incompleta* ($i_1 (T) != 0$), l'elevata $dif i \/ dif t$ all'apertura innesca un *arco elettrico* (scintillio) che usura spazzole e lamelle e genera disturbi elettromagnetici, limitando velocità e corrente massima anche nei sovraccarichi.

#figrid(
  columns: (1.25fr, 0.75fr),
  [
    Per migliorare la commutazione reale si impiegano spazzole più larghe di una lamella, spire a bassa induttanza, *poli ausiliari* o *avvolgimenti di compensazione*. I poli ausiliari sono allineati con l'asse neutro della macchina ed eccitati in serie con l'armatura: percorsi da $I_a$, creano un campo proporzionale al carico che contrasta le f.e.m. ritardanti (polarità del polo successivo da generatore, precedente da motore).
  ],
  [
    #fig-safe(include "../../figs/sorgenti-c5-p4-01.typ") /* figura sorgenti-c5-p4-01, pagina 18: Sezione di un quadrante di macchina in CC a quattro poli: poli principali di statore N e S */
  ],
)

#nota-esame(titolo: "Quiz d'esame")[
  - *70.* La reale posizione angolare $alpha$ dell'asse neutro in una macchina DC ad eccitazione serie senza poli ausiliari risulta: → _Dipendente dalla corrente di alimentazione del motore_;
  - *71.* Per migliorare il processo di commutazione reale di una macchina DC è possibile: → _Impiegare poli ausiliari o avvolgimenti di compensazione_;
]
