import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.RingTheory.GradedAlgebra.Basic
import Mathlib.RingTheory.SimpleModule.Basic
import Mathlib.RingTheory.Ideal.Quotient.Operations

open DirectSum

/-- Dramburg's Question 6.1, with the field and algebra in Type 0. -/
def wishpool_target_prop : Prop :=
  ∀ (k A : Type 0) [Field k] [Ring A] [Algebra k A]
    (g : ℤ → Submodule k A) [GradedAlgebra g],
    (∀ i < 0, g i = ⊥) →
    IsSemisimpleRing (g 0) →
    Algebra.adjoin k ((g 0 : Set A) ∪ (g 1 : Set A)) = ⊤ →
    (∀ i, Module.Finite k (g i)) →
    ∀ (J : Ideal A) [J.IsTwoSided],
      Module.rank k (A ⧸ J) = Module.rank k (g 0) →
      Function.Bijective ((Ideal.Quotient.mkₐ k J).comp (SetLike.GradeZero.subalgebra g).val)
