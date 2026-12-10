import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Data.Int.Interval

/-- The comb with a path of length m - 1 and one leaf at each path vertex for m ≥ 1. -/
private def a192023Comb (m : ℕ) : SimpleGraph (Fin m ⊕ Fin m) :=
  SimpleGraph.fromRel fun u =>
    Sum.elim
      (fun i => Sum.elim (fun j => i.val + 1 = j.val) (fun j => i = j))
      (fun _ => fun _ => False) u

/-- The sum of distances over unordered pairs of distinct vertices. -/
private noncomputable def a192023WienerIndex {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : ℕ :=
  ∑ p ∈ (Finset.univ : Finset (Sym2 V)).filter (fun p => ¬ p.IsDiag),
    Sym2.lift ⟨G.dist, fun u v => G.dist_comm (u := u) (v := v)⟩ p

/-- The number of two-by-two integer matrices with entries from 1 through n and determinant 2n. -/
private def a192023MatrixCount (n : ℕ) : ℕ :=
  let entries := Finset.Icc (1 : ℤ) (n : ℤ)
  ((entries ×ˢ (entries ×ˢ (entries ×ˢ entries))).filter
    (fun q => q.1 * q.2.2.2 - q.2.1 * q.2.2.1 = 2 * (n : ℤ))).card

/-- Kimberling’s determinant-count conjecture in the Comments of OEIS A192023. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 < n → a192023WienerIndex (a192023Comb (n - 2)) = a192023MatrixCount n
