#import "../../figs/_helpers.typ": fig-safe, img-flag
#import "../../style.typ": nota, nota-esame, nota-attenzione, nota-metodo, ipotesi, tag-esame, ponte, mappa-decisionale

== Esercizi svolti su Gauss e Stokes

=== Flusso uscente da un cubo (Gauss)

Si calcoli il flusso di $F(x, y, z) = (4 x z, -y^2, y z)$ uscente dal cubo unitario $Omega = [0, 1] times [0, 1] times [0, 1]$.

*1. Scelta del metodo.* Il bordo $partial Omega$ è formato dalle sei facce quadrate del cubo, ciascuna con un diverso versore normale uscente: il calcolo diretto richiederebbe sei integrali di superficie distinti. Poiché $F in C^1(RR^3)$ e il testo chiede il *flusso uscente*, il teorema di Gauss riduce il problema a un unico integrale triplo su $Omega$.

*2. Divergenza e calcolo dell'integrale triplo.* Derivando le componenti di $F = (4 x z, -y^2, y z)$ si ricava $op("div") F = 4 z - 2 y + y = 4 z - y$. Integrando su $[0, 1]^3$ per riduzione successiva:

$ integral_(partial Omega) F dot arrow(n) dif sigma &= integral_Omega (4 z - y) dif x dif y dif z = integral_0^1 integral_0^1 (integral_0^1 (4 z - y) dif z) dif y dif x \
&= integral_0^1 integral_0^1 [2 z^2 - y z]_0^1 dif y dif x = integral_0^1 integral_0^1 (2 - y) dif y dif x \
&= integral_0^1 [2 y - 1 / 2 y^2]_0^1 dif x = integral_0^1 (2 - 1 / 2) dif x = 3 / 2 $

#tag-esame("Esami 2016–2025")

=== Flusso uscente da un cono (Gauss)

Si calcoli il flusso di $F(x, y, z) = (2 x + z^3, 3, e^y)$ uscente dal solido $Omega = {(x, y, z) in RR^3 | sqrt(x^2 + y^2) <= z <= 1}$.

#v(0.8em)

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1em,
  align: (left + horizon, center + horizon),
  [
    *1. Geometria di $Omega$ e del bordo $partial Omega$.* La condizione $sqrt(x^2 + y^2) <= z <= 1$ descrive un cono solido di vertice nell'origine, altezza $1$ e proiezione sul piano $x y$ pari al disco unitario $D = {x^2 + y^2 <= 1}$. A differenza della sola superficie conica aperta $z = sqrt(x^2 + y^2)$, il bordo $partial Omega$ del solido comprende *due* superfici: il mantello conico laterale e il disco piatto superiore a quota $z = 1$.
  ],
  [
    #img-flag("appunti_an2-c7-p2-03", pagina: 6, src: "page_5_image_3.jpg", kind: "diagram", desc: "Cono solido Omega = {(x, y, z) in R^3 : sqrt(x^2 + y^2) <= z <= 1} su assi x, y, z con vertice nell'origine (0, 0, 0), altezza 1, disco piatto superiore di raggio 1 a quota z = 1, mantello conico laterale z = sqrt(x^2 + y^2), proiezione sul piano xy data dal disco unitario D = {x^2 + y^2 <= 1} e versori normali esterni n uscenti sia dal disco a z = 1 sia dal mantello laterale")
  ],
)

#v(0.8em)

*2. Applicazione del teorema di Gauss.* Il campo $F$ è $C^1$ su tutto $RR^3$ e ha divergenza costante:

$ op("div") F(x, y, z) = (partial)/(partial x)(2 x + z^3) + (partial)/(partial y)(3) + (partial)/(partial z)(e^y) = 2 + 0 + 0 = 2 $

Pertanto il flusso uscente equivale a due volte il volume del cono ($op("vol")(Omega) = pi / 3$ per raggio $1$ e altezza $1$). Lo stesso valore si verifica direttamente in coordinate cilindriche ($theta in [0, 2 pi]$, $rho in [0, 1]$, $z in [rho, 1]$, Jacobiano $rho$):

$ integral_(partial Omega) F dot arrow(n) dif sigma &= integral_Omega 2 dif x dif y dif z = 2 integral_0^(2 pi) integral_0^1 integral_rho^1 rho dif z dif rho dif theta \
&= 4 pi integral_0^1 rho (1 - rho) dif rho = 4 pi [1 / 2 rho^2 - 1 / 3 rho^3]_0^1 = 4 pi (1 / 2 - 1 / 3) = (2 pi) / 3 $

#tag-esame("Esami 2018–2024")

=== Flusso del rotore su una semisfera (Stokes)

Si calcoli il flusso del rotore di $F(x, y, z) = (2 x - y, -y z^2, -y^2 z)$ attraverso l'emisfero superiore $Sigma$ della sfera unitaria $x^2 + y^2 + z^2 = 1$ ($z >= 0$), con versore normale $arrow(n)$ diretto *verso l'alto*.

*1. Riduzione al bordo tramite Stokes.* Il bordo $partial Sigma$ dell'emisfero è la circonferenza unitaria nel piano $x y$ ($z = 0$). Con $arrow(n)$ verso l'alto, il teorema di Stokes consente di sostituire il flusso di $op("rot") F$ su $Sigma$ con la circuitazione di $F$ lungo $partial Sigma$ percorso in *verso antiorario*:

$ gamma: [0, 2 pi] -> RR^3, quad gamma(t) = (cos t, sin t, 0) $

*2. Calcolo della circuitazione.* Derivando $gamma(t)$ e valutando il campo $F$ lungo il bordo (dove $z = 0$ annulla la seconda e la terza componente di $F$) si trova:

$ gamma'(t) = (-sin t, cos t, 0), quad F(gamma(t)) = (2 cos t - sin t, 0, 0) $

Svolgendo il prodotto scalare e integrando su $[0, 2 pi]$:

$ integral_Sigma op("rot") F dot arrow(n) dif sigma &= integral.cont_(partial Sigma) F dot dif ell = integral_0^(2 pi) F(gamma(t)) dot gamma'(t) dif t \
&= integral_0^(2 pi) (-2 sin t cos t + sin^2 t) dif t = [-sin^2 t]_0^(2 pi) + integral_0^(2 pi) (1 - cos(2 t)) / 2 dif t = pi $

#tag-esame("Esame classico")
