/-
Copyright 2026 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
public import Mathlib.Combinatorics.SimpleGraph.Copy
public import Mathlib.Combinatorics.SimpleGraph.Hasse

@[expose] public section

open SimpleGraph

namespace GyarfasSumnerConjecture

/-- A class of graphs given by a forbidden induced subgraph `T` is **χ-bounded by `f`** if every
finite graph `G` with no induced copy of `T` satisfies `χ(G) ≤ f(ω(G))`. -/
def IsChiBoundedBy {W : Type} (T : SimpleGraph W) (f : ℕ → ℕ) : Prop :=
  ∀ {V : Type} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    ¬ SimpleGraph.IsIndContained T G → G.chromaticNumber ≤ f G.cliqueNum

/--
**Paths (Gyárfás 1987).**

For every $n$, the class of $P_n$-free graphs is $\chi$-bounded.
-/
theorem gyarfas_sumner_conjecture.variants.path (n : ℕ) :
    ∃ f : ℕ → ℕ, IsChiBoundedBy (pathGraph n) f := by
  sorry

end GyarfasSumnerConjecture
