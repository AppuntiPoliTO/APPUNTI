#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

= Trasformatore monofase

== Funzione e struttura costruttiva

Il *trasformatore* è una macchina elettrica statica che sfrutta l'induzione elettromagnetica per trasferire potenza elettrica tra due circuiti _galvanicamente isolati_. La sua funzione è *variare i parametri di potenza elettrica* (tensione e corrente) a potenza invariata, a meno delle perdite interne. Richiedendo una variazione nel tempo del flusso concatenato, esso opera esclusivamente in *corrente alternata*.

Nel trasporto dell'energia elettrica, elevare la tensione ($> 36 "kV"$) riduce corrente, perdite Joule e sezione dei conduttori. Il trasformatore è inoltre impiegato per l'isolamento galvanico di sicurezza e nelle misure di tensione (TV) e corrente (TA).

Costruttivamente il trasformatore monofase comprende due parti fondamentali:
- il *nucleo magnetico*, che ha lo scopo di *massimizzare l'accoppiamento magnetico tra i due avvolgimenti* guidando il flusso in un percorso ad alta permeabilità;
- almeno due *avvolgimenti* concatenati con il nucleo: il *primario* (fisicamente il lato collegato all'alimentazione) e il *secondario* (collegato al carico). La macchina è reversibile; nei trasformatori riduttori di distribuzione si adotta spesso come convenzione didattica di indicare come primario il lato a tensione più elevata.

Alle frequenze di rete ($50$--$60 "Hz"$), il nucleo è formato da *lamierini di ferro-silicio a grani orientati* lungo le *colonne* (su cui sono avvolte le bobine cilindriche) e i *gioghi*, richiusi tramite *giunti* che minimizzano il traferro residuo.

== Il trasformatore ideale e la legge di Faraday

Il modello del *trasformatore ideale* si basa su quattro ipotesi semplificative, rimosse poi nel modello reale:
+ *ferro ideale*, ossia nucleo con #ipotesi[permeabilità magnetica $mu_"fe" -> infinity$] (riluttanza nulla);
+ assenza di flussi dispersi (tutto il flusso si concatena con entrambi gli avvolgimenti);
+ assenza di perdite Joule negli avvolgimenti ($R_1 = R_2 = 0$);
+ assenza di perdite nel ferro (isteresi e correnti parassite nulle).

Con il secondario aperto (_funzionamento a vuoto_), il primario di $N_1$ spire costituisce un'*induttanza di magnetizzazione* $L_m = N_1^2 \/ cal(R)_p$, con riluttanza $cal(R)_p = l_p \/ (mu_"fe" S_p)$. Poiché $mu_"fe" -> infinity$, si ha $cal(R)_p -> 0$ e $L_m -> infinity$: la corrente magnetizzante $i_m$ tende a zero e a vuoto ($i_2 = 0$) il trasformatore ideale non assorbe corrente ($i_1 = 0$).

Alimentando il primario con tensione alternata $v_1 (t)$, la f.e.m. autoindotta $e_1$ bilancia $v_1$. Per la legge di Faraday il flusso principale $Phi_p$ è quindi #ipotesi[imposto dalla tensione di alimentazione]:
$ v_1 = e_1 = (dif lambda_1) / (dif t) = N_1 (dif Phi_p) / (dif t) quad arrow.r.double quad Phi_p (t) = 1 / N_1 integral v_1 (t) dif t $
In regime sinusoidale di frequenza $f$ e pulsazione $omega = 2 pi f$, posto $Phi_p (t) = Phi_M sin (omega t)$, si ha $e_1 (t) = omega N_1 Phi_M cos (omega t)$, il cui valore efficace è:
$ E_1 = (2 pi f N_1 Phi_M) / sqrt(2) approx 4.44 f N_1 Phi_M $
In corrente continua ($dif Phi_p \/ dif t = 0$) non si induce alcuna f.e.m. e non vi è trasferimento di potenza; una componente continua al primario non passa al secondario ma polarizza il nucleo verso la saturazione.

#figrid(
  [
    Il flusso $Phi_p$ induce nelle $N_2$ spire del secondario la f.e.m. $v_2 = e_2 = N_2 (dif Phi_p \/ dif t)$. Il senso di avvolgimento stabilisce la polarità relativa di $e_2$ rispetto a $e_1$: i morsetti con la stessa polarità istantanea sono detti *morsetti omologhi* e si indicano con il segno $+$ o con un pallino.
  ],
  [
    #figure(include "../../figs/sorgenti-c3-p1-01.typ") /* figura sorgenti-c3-p1-01, pagina 24: Schema del trasformatore monofase con nucleo magnetico rettangolare a due colonne, avvolgi */
  ],
)

Dal rapporto tra le f.e.m. si definisce il *rapporto di trasformazione* (o *rapporto spire*) $t$, pari al rapporto tra numero di spire al primario e al secondario:
$ t = N_1 / N_2 = v_1 / v_2 = e_1 / e_2 = V_1 / V_2 = E_1 / E_2 $
In un trasformatore ideale monofase, l'avvolgimento con più spire ha dunque *tensione più alta* rispetto all'altro.

== Funzionamento a carico, simbolo e riporto delle impedenze

Collegando un'impedenza al secondario, $e_2$ impone una corrente $i_2$ uscente dal morsetto positivo: il primario opera come utilizzatore, mentre *il secondario viene considerato un generatore*. Per la legge di Lenz, $i_2$ genera una f.m.m. smagnetizzante che si oppone a $Phi_p$; essendo $Phi_p$ imposto da $v_1$, il primario richiama una corrente $i_1$ compensatrice. Dalla legge di Hopkinson con $cal(R)_p -> 0$ segue il bilancio delle f.m.m. e il rapporto delle correnti:
$ N_1 i_1 - N_2 i_2 = cal(R)_p Phi_p = 0 quad arrow.r.double quad i_1 / i_2 = I_1 / I_2 = N_2 / N_1 = 1 / t $

#figrid(
  [
    Nel simbolo circuitale del trasformatore ideale i morsetti omologhi indicano tensioni in fase. Dal prodotto delle relazioni di tensione e corrente segue la conservazione della potenza istantanea $p_1 = v_1 i_1 = v_2 i_2 = p_2$ (rendimento unitario): al lato a tensione maggiore corrisponde sempre la corrente minore in proporzione inversa.
  ],
  [
    #figure(include "../../figs/sorgenti-c3-p1-02.typ") /* figura sorgenti-c3-p1-02, pagina 29: Simbolo circuitale del trasformatore monofase ideale con due cerchi intersecati al centro  */
  ],
)

In regime sinusoidale, con $overline(V)_1 = t overline(V)_2$ e $overline(I)_1 = overline(I)_2 \/ t$, si ricava il *riporto delle impedenze*. Un'impedenza secondaria $overline(Z)_2 = overline(V)_2 \/ overline(I)_2$ vista dal primario equivale a:
$ overline(Z)'_2 = overline(V)_1 / overline(I)_1 = (t overline(V)_2) / (overline(I)_2 \/ t) = t^2 overline(Z)_2 $
Analogamente, un'impedenza primaria $overline(Z)_1$ riportata al secondario vale $overline(Z)''_1 = overline(Z)_1 \/ t^2$.

#nota-esame(titolo: "Quiz d'esame")[
  - *27.* In generale, in un trasformatore ideale monofase l'avvolgimento con più spire è caratterizzato da: → _Tensione più alta rispetto all'altro avvolgimento_;
]
