# Gyárfás's Path $\chi$-Boundedness Theorem ($P_n$-Free Graphs) in Lean 4

Standalone Lean 4 (`v4.35.0-rc2`) formalization of Gyárfás's theorem (1987) for paths, matching `GyarfasSumnerConjecture.gyarfas_sumner_conjecture.variants.path` from `google-deepmind/formal-conjectures`: for every $n \in \mathbb{N}$, the class of $P_n$-free finite simple graphs is $\chi$-bounded.

## Proof Overview

- **Edge cases ($n \le 1$):** $P_0$ embeds into every graph (vacuous) and $P_1$-freeness forces the vertex set to be empty, so $f \equiv 0$ suffices.
- **General case ($n \ge 2$):** Define $f_n(0) = 0$ and $f_n(\omega + 1) = 1 + (n - 2) f_n(\omega)$. By induction on $\omega$, every $P_n$-free, $K_{\omega+1}$-free graph is $f_n(\omega)$-colorable:
  - Every neighborhood $N_G(v)$ induces a $P_n$-free, $K_\omega$-free subgraph, hence is $f_n(\omega)$-colorable by the induction hypothesis.
  - **Induced-path peeling (`gyarfas_peeling`):** Maintaining an induced $r$-path $p$ and a connected component $C$ having neighbors only at the tip $p(r - 1)$, color $N_C = N(p(r-1)) \cap C$ with $f_n(\omega)$ colors and peel each connected component of $C \setminus N_C$ by extending $p$ through an edge from $N_C$, terminating before $r = n - 1$ by $P_n$-freeness.

## References

- András Gyárfás (1987), *Problems from the world surrounding perfect graphs*, Zastos. Mat. 19(3–4), 413–441, DOI: `10.4064/am-19-3-4-413-441`.
- Statement source: `google-deepmind/formal-conjectures`, `FormalConjectures/Wikipedia/GyarfasSumnerConjecture.lean`.
