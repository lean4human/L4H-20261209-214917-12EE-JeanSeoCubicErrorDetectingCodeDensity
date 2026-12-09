import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Algebra.Order.Ring.Rat

/-- The detectors in the closed neighborhood of a vertex. -/
def jeanSeoClosedDominators {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V) (v : V) : Finset V :=
  (G.neighborFinset v ∪ {v}) ∩ S

/-- Jean and Seo, Theorem 2.1 (arXiv:2208.06052v1). -/
def jeanSeoIsDETIC {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] (S : Finset V) : Prop :=
  (∀ v, 2 ≤ (jeanSeoClosedDominators G S v).card) ∧
    ∀ u v, u ≠ v →
      2 ≤ (jeanSeoClosedDominators G S u \ jeanSeoClosedDominators G S v).card ∨
        2 ≤ (jeanSeoClosedDominators G S v \ jeanSeoClosedDominators G S u).card

/-- Jean and Seo, Conjecture 1 (arXiv:2208.06052v1), for finite cubic graphs. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    Nonempty V → G.IsRegularOfDegree 3 →
      ∀ S : Finset V, jeanSeoIsDETIC G S → (3 : ℚ) / 4 ≤ (S.card : ℚ) / Fintype.card V
