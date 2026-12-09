import Mathlib

open scoped BigOperators

/-- The sum in Zhang's equation (2) uses the representatives from 1 to p - 1. -/
def ZhangQuestionD.characterSum (p : ℕ) [Fact p.Prime] (f : Polynomial ℤ) : ℤ :=
  ∑ x ∈ Finset.Ico 1 p, legendreSym p (f.eval (x : ℤ))

/-- The Legendre-symbol functions differ at some input in the summation interval. -/
def ZhangQuestionD.fundamentallyDifferent (p : ℕ) [Fact p.Prime]
    (f g : Polynomial ℤ) : Prop :=
  ∃ x ∈ Finset.Ico 1 p, legendreSym p (f.eval (x : ℤ)) ≠ legendreSym p (g.eval (x : ℤ))

/-- Zhang's Problem (D), arXiv:2506.17235v1, §1, p. 3, following equation (2). -/
def wishpool_target_prop : Prop :=
  ∀ (f g : Polynomial ℤ) (c : ℤ),
    (∀ (p : ℕ) (hp : p.Prime), p ≠ 2 →
      haveI : Fact p.Prime := ⟨hp⟩
      ZhangQuestionD.fundamentallyDifferent p f g ∧
        ZhangQuestionD.characterSum p f - ZhangQuestionD.characterSum p g = c) →
    c = 0 ∨ c = 2
