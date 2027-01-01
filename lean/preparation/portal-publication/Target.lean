import Mathlib.Data.Fintype.Card
import Mathlib.Logic.Equiv.Fin.Rotate

def wishpool_target_prop : Prop :=
  ∃ N : ℕ,
    ∀ (V : Type) [Fintype V] (A : V → V → Prop) [DecidableRel A],
    let n := Fintype.card V
    let d := (n - 1) / 2
    N ≤ n →
    (∀ v, ¬ A v v) →
    (∀ u v, u ≠ v → (A u v ↔ ¬ A v u)) →
    (∀ v, (Finset.univ.filter (A v)).card = d ∧
      (Finset.univ.filter (fun u => A u v)).card = d) →
    ∃ h : Fin d → (Fin n ≃ V),
      (∀ i j, A (h i j) (h i (finRotate n j))) ∧
      ∀ u v, A u v → ∃! p : Fin d × Fin n,
        h p.1 p.2 = u ∧ h p.1 (finRotate n p.2) = v
