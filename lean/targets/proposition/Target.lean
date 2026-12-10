import Mathlib.Analysis.InnerProductSpace.PiL2

open scoped ComplexConjugate InnerProductSpace

/-- A cell of a 2 × 2 block, with zero-based block and within-block coordinates. -/
def PaczosSudoQ.blockCell (b k : Fin 2 × Fin 2) : Fin 4 × Fin 4 :=
  (finProdFinEquiv (b.1, k.1), finProdFinEquiv (b.2, k.2))

/-- Each row, column and block is an orthonormal basis of the four-dimensional space. -/
def PaczosSudoQ.IsSudoQ (G : Fin 4 → Fin 4 → EuclideanSpace ℂ (Fin 4)) : Prop :=
  (∀ i, Orthonormal ℂ (fun j => G i j)) ∧
  (∀ j, Orthonormal ℂ (fun i => G i j)) ∧
  (∀ b, Orthonormal ℂ (fun k => G (PaczosSudoQ.blockCell b k).1
    (PaczosSudoQ.blockCell b k).2))

/-- A completion agrees with the prescribed vectors on the clue cells. -/
def PaczosSudoQ.IsSolution (C : Finset (Fin 4 × Fin 4))
    (v : Fin 4 × Fin 4 → EuclideanSpace ℂ (Fin 4))
    (G : Fin 4 → Fin 4 → EuclideanSpace ℂ (Fin 4)) : Prop :=
  PaczosSudoQ.IsSudoQ G ∧ ∀ c ∈ C, G c.1 c.2 = v c

/-- Completions are compared entry by entry up to unit complex scalars. -/
def PaczosSudoQ.SameRays (G H : Fin 4 → Fin 4 → EuclideanSpace ℂ (Fin 4)) : Prop :=
  ∀ i j, ∃ z : ℂ, ‖z‖ = 1 ∧ H i j = z • G i j

def PaczosSudoQ.UniquelySolvable (C : Finset (Fin 4 × Fin 4))
    (v : Fin 4 × Fin 4 → EuclideanSpace ℂ (Fin 4)) : Prop :=
  ∃ G, PaczosSudoQ.IsSolution C v G ∧
    ∀ H, PaczosSudoQ.IsSolution C v H → PaczosSudoQ.SameRays G H

/-- Paczos et al., Conjecture 14, in its equivalent at-most-three formulation. -/
def wishpool_target_prop : Prop :=
  ∀ (C : Finset (Fin 4 × Fin 4))
    (v : Fin 4 × Fin 4 → EuclideanSpace ℂ (Fin 4)),
    C.card ≤ 3 → ¬ PaczosSudoQ.UniquelySolvable C v
