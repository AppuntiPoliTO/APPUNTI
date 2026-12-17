#import "../style.typ": c-tabella-head, c-tabella-head-text, c-tabella-stripe, c-tabella-stroke

#pagebreak(weak: true)
#v(0.15cm)
#block(width: 100%, below: 0.5em, sticky: true, {
  text(size: 8.5pt, fill: black, weight: "semibold", tracking: 0.1em)[APPENDICE D'ESAME]
  v(0.06em)
  show heading.where(level: 1): set text(size: 15.5pt, weight: "bold", fill: black)
  heading(level: 1, numbering: none, outlined: true)[Mappa sinottica delle verifiche e dei criteri (Cap. 1–13)]
  v(-0.2em)
  line(length: 100%, stroke: 0.8pt + black)
})

#set par(justify: false, leading: 0.58em)
#set text(size: 8.3pt)

#table(
  columns: (0.95fr, 1.1fr, 1.5fr, 1.25fr),
  stroke: 0.45pt + c-tabella-stroke,
  inset: (x: 4.5pt, y: 3.6pt),
  fill: (x, y) => if y == 0 { c-tabella-head } else if calc.rem(y, 2) == 1 { c-tabella-stripe } else { white },
  table.header(
    text(fill: c-tabella-head-text, weight: "bold")[Capitolo / Organo],
    text(fill: c-tabella-head-text, weight: "bold")[Ipotesi / Modello],
    text(fill: c-tabella-head-text, weight: "bold")[Formula / Criterio operativo],
    text(fill: c-tabella-head-text, weight: "bold")[Trappola d'esame],
  ),
  [*1. Fatica*], [Wöhler, Marin, Haigh/Goodman, Miner], [$sigma_(D-1)^C = C_S C_F C_L sigma_(D-1)$; $K_f = 1 + q(K_t - 1)$ \ $sigma_a / sigma_(D-1)^C + sigma_m / R_m <= 1 / "CS"$; $sum n_i / N_i <= D$], [Escludere $C_L$ da $sigma_(D-1)^C$ se $0.85$ è già su $sigma_a^t$; apice $sigma_"max"$ vs pedice $sigma_"nom"$],
  [*2. Alberi*], [Flessione + torsione, $sigma_"id"$ + freccia], [VM: $sigma_"id" = sqrt(sigma_f^2 + 3 tau_t^2)$; Tresca: $sqrt(sigma_f^2 + 4 tau_t^2)$ \ $D_"min" prop root(3, M_("id") / sigma_"amm")$ (rigidezza $prop D^4$)], [Cambiare acciaio non aumenta $E$ (freccia invariata); separare asse da albero],
  [*3. Ruote dentate*], [Profilo ad evolvente, Lewis + Hertz], [Passo $p = pi m$, $d = m z$; $F_t = 2 M_t / d$ \ Flessione (Lewis) + pitting (Hertz sul primitivo)], [Usare modulo $m$ unificato; verifica $z_1 >= z_(1,"min")$; segno spinta assiale elicoidali],
  [*4. Hertz*], [Corpi elastici, lisci, solo carico normale], [$p_0 = 3 F / (2 pi a^2)$ (sfera), $2 F / (pi b L)$ (cilindro) \ $tau_"max" approx 0.30 p_0$ sotto-superficiale ($0.48 a$)], [Pressione $p_"max"$ può superare $R_("eH")$ ($1.6$–$1.67 R_("eH")$); segni curvature concave $< 0$],
  [*5. Solidi & Lamé*], [Assialsimmetrico, spessore sottile/spesso], [Mariotte: $sigma_c = p R / t$; Lamé: $sigma_(r,c) = A minus.plus B / r^2$ \ Anello rotante: $sigma_theta approx rho omega^2 r_m^2$], [Tubo spesso con $p_i$ e $Delta T$: verificare Tresca ($sigma_c - sigma_r$); attenzione al segno di $B$],
  [*6. Calettamenti*], [Interferenza elastica albero–mozzo], [$delta = i / d$, $p = f(i, beta_1, beta_2)$, $M_t = f p (pi d L) (d / 2)$ \ Correzione centrifuga: $Delta i^omega$], [Unità di misura di $i$ ($mu"m"$ vs $"mm"$) e riduzione d'interferenza ad alta velocità],
  [*7. Accoppiamenti*], [Conico, linguette, chiavette, scanalati], [Conico: $M_t = f p A_L r_m$; linguette: taglio $tau$ e rifollamento $p$ \ Scanalati: fattore di ripartizione $K_r < 1$], [Linguetta lavora sui fianchi ($h/2$), chiavetta sul dorso con forza radiale di forzamento],
  [*8. Cuscinetti*], [Carico eq. $P$ e durata a fatica volvente], [$P = X F_r + Y F_a$ (soglia $F_a / F_r > e$) \ $L_10 = (C / P)^p dot 10^6$ giri ($p = 3$ sfere, $10/3$ rulli)], [Anello con carico rotante sempre con interferenza; distinguere montaggio "X" vs "O"],
  [*9. Molle*], [Elicoidali, barra torsione, balestra/tazza], [$tau = K_w (8 F D) / (pi d^3)$, $K_w$ (Wahl); $k = (G d^4) / (8 D^3 n)$ \ A lamina: $sigma_f = (6 F L) / (n b h^2)$], [Wahl $K_w$ è geometrico-curvatura, non un $K_t$ ad intaglio; statico a caldo vs freddo],
  [*10. Filettati*], [Coppia serraggio + precarico $F_0$], [$M_s = F_0 (r_m tan(alpha + phi.alt') + f_s r_s)$ \ $F_v = F_0 + (k_v Q) / (k_v + k_p)$; $F_p = F_0 - (k_p Q) / (k_v + k_p)$], [Distinguere passo $p$ da avanzamento $P_h = z p$; verifica distacco $F_p > 0$; $m$ vs $"N° sup"$],
  [*11. Saldati*], [Cordoni d'angolo, sezione di gola $a$], [Proiezione sulla gola: $sigma_perp, tau_perp, tau_parallel$ \ $sqrt(sigma_perp^2 + 3(tau_perp^2 + tau_parallel^2)) <= f_u / (beta_w gamma_(M 2))$], [Usare sezione di gola $a$ ($approx 0.7 s$), non il lato $s$; attenzione alla classe EC3 a fatica],
  [*12. Giunti*], [Rigidi, elastici, Cardano, sicurezza], [Rigidi a dischi: bulloni a taglio o attrito ($f$) \ Cardano: $omega_2 / omega_1 = (cos alpha) / (1 - sin^2 alpha cos^2 theta_1)$], [Negli elastici il coperchio contiene i tasselli, non trasmette coppia; coppia $M_2$ al variare di $theta_1$],
  [*13. Innesti*], [Dischi piani/conici, usura vs $p$ uniforme], [Usura unif.: $p r = "cost"$, $r_m = (R_e + R_i) / 2$ \ Conico: $M_s = f F r_m / (sin alpha + f cos alpha)$], [Scambiare $r_m$ lineare con $2/3 (R_e^3 - R_i^3) / (R_e^2 - R_i^2)$; autobloccaggio se $tan alpha <= f$],
)
