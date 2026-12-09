import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.Powerset

universe u v

/-- A nonempty vertex set that no outside vertex meets in exactly one neighbor. -/
noncomputable def FortCollections.IsFort {V : Type v} [Fintype V]
    (G : SimpleGraph V) (F : Finset V) : Prop := by
  classical
  exact F.Nonempty ∧ ∀ x ∉ F, ((Finset.univ.filter (G.Adj x)) ∩ F).card ≠ 1

/-- The set of all forts of the graph. -/
noncomputable def FortCollections.forts {V : Type v} [Fintype V]
    (G : SimpleGraph V) : Finset (Finset V) := by
  classical
  exact Finset.univ.filter (FortCollections.IsFort G)

/-- Compatibility of a nonempty collection under elimination of a common vertex. -/
noncomputable def FortCollections.IsCompatible {V : Type v} (C : Finset (Finset V)) : Prop := by
  classical
  exact C.Nonempty ∧
    ∀ A ∈ C, ∀ B ∈ C, A ≠ B → ∀ x ∈ A ∩ B, ∃ F ∈ C, F ⊆ (A ∪ B).erase x

/-- The number of nonempty compatible collections of forts. -/
noncomputable def FortCollections.compatibleCount {V : Type v} [Fintype V]
    (G : SimpleGraph V) : ℕ := by
  classical
  exact ((FortCollections.forts G).powerset.filter FortCollections.IsCompatible).card

def wishpool_target_prop : Prop :=
  ∀ (ι : Type u) (V : ι → Type v) [∀ i, Fintype (V i)] (G : ∀ i, SimpleGraph (V i)),
    (∃ C d : ℕ, ∀ i, FortCollections.compatibleCount (G i) ≤ C * (Fintype.card (V i) + 1) ^ d) ↔
      ∃ N : ℕ, ∀ i, Fintype.card (V i) ≤ N
