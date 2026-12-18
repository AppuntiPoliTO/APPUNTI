#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../template.typ": *

== Metodi di regolazione della velocità

A tensione e frequenza fisse la velocità è quasi costante. Da $Omega = (1 - s) omega \/ p$ ($n = (1 - s) 60 f \/ p$) derivano tre metodi:
- *Coppie polari $p$*: varia $Omega_s$ a gradini con doppio avvolgimento o *Dahlander* ($p$ e $2 p$, rapporto $1 : 1 \/ 2$).
- *Scorrimento $s$*: aumento della resistenza rotorica (rotore avvolto) o riduzione di tensione ($C_m prop V_s^2$); basso rendimento per $P_(j r) = s P_t$.
- *Inverter (frequenza e tensione)*: convertitore AC/DC--DC/AC PWM che varia $f$ e $V_s$ con continuità, alto rendimento e quattro quadranti.

== Regolazione con inverter e controllo vettoriale

Al variare di $f$, #ipotesi[per evitare saturazione e mantenere la coppia nominale occorre $hat(Phi)_u$ costante]. Da $E_s = (omega \/ sqrt(2)) N_s^* hat(Phi)_u$ segue $V \/ f = "cost."$ (con boost a bassa $f$ per compensare $R_s$ e $L_(d s)$). Da $C_m = (3 p \/ sqrt(2)) N_s^* hat(Phi)_u I'_r cos psi$ con $tan psi = p Omega_"sc" L'_(d r) \/ R'_r$, $C_"base"$ resta alla stessa $Omega_"sc" = s Omega_s$, traslando le curve $C_m (Omega)$ con:
$ C_"max" approx (3 p) / (2 L_(d t)) dot V_"eq"^2 / omega^2 approx "cost." $

#fig-safe(include "../../figs/sorgenti-c8-p4-01.typ", caption: [Campi di regolazione della velocità con inverter: coppia costante ($V \/ f = "cost."$), deflussaggio a potenza costante e potenza decrescente.]) /* figura sorgenti-c8-p4-01, pagina 33: Caratteristiche meccaniche C_m (Omega) della macchina asincrona alimentata da inverter nei */

Il limite di tensione ($V_"base"$ a $omega_"base"$) divide il funzionamento in tre regioni:
- *Coppia costante ($omega <= omega_"base"$)*: $V \/ f = "cost."$, quindi $hat(Phi)_u$, $C_"base"$ e $C_"max"$ costanti.
- *Deflussaggio ($omega_"base" < omega <= omega_1$)*: a $V_(s, "fase") = V_"base"$ si ha $hat(Phi)_u prop 1 \/ omega$, $C_m = C_"base" (omega_"base" \/ omega)$ a potenza costante $P_"base" = C_m (omega \/ p)$ e $C_"max" prop 1 \/ omega^2$.
- *Potenza decrescente ($omega > omega_1$)*: per stabilità $C_m <= C_"max" prop 1 \/ omega^2$ e $P_m = P_"base" (omega_1 \/ omega)$.

L'intero inviluppo coppia-velocità è simmetrico nei *quattro quadranti* del piano $(Omega, C_m)$ (motore avanti/indietro nei quadranti I e III, frenatura rigenerativa nei quadranti II e IV attorno a $plus.minus omega_"base" \/ p$ e $plus.minus omega_1 \/ p$). Il controllo scalare $V \/ f$ è in anello aperto; il *controllo vettoriale* (*field-oriented control*) regola modulo e fase della corrente con due anelli chiusi in cascata (velocità PI esterno, coppia interno).
