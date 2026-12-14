import Mathlib

open SimpleGraph

def graphMatching {n : ℕ} (G : SimpleGraph (Fin n))
    (M : Finset (Sym2 (Fin n))) : Prop :=
  (M : Set (Sym2 (Fin n))) ⊆ G.edgeSet ∧
    ∀ e ∈ M, ∀ f ∈ M, ∀ v : Fin n, v ∈ e → v ∈ f → e = f

def graphKConnected {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ) : Prop :=
  k < n ∧ ∀ S : Finset (Fin n), S.card < k →
    (G.induce ((S : Set (Fin n))ᶜ)).Connected

def graphRemovable {n : ℕ} (G : SimpleGraph (Fin n)) (k : ℕ)
    (M : Finset (Sym2 (Fin n))) : Prop :=
  graphMatching G M ∧ graphKConnected (G.deleteEdges (M : Set (Sym2 (Fin n)))) k

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), G.Connected →
    (∀ v, (G.neighborSet v).ncard ≤ 3) →
    (∀ u v, G.Adj u v → ¬ G.IsBridge s(u, v)) →
    ∀ f ∈ G.edgeSet, ∃ M : Finset (Sym2 (Fin n)), graphRemovable G 1 M ∧ f ∉ M ∧
      ((Finset.univ.filter (fun v => (G.neighborSet v).ncard = 3)).card + 4) / 3 ≤ M.card
