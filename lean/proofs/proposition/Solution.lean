-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Mathlib
import Target
import D5.S1.Words.SymmetricOrderPalindromicComplexityRefutation

open private L factorial extendable usesAll symOrder noConnection pal3 from
  D5.S1.Words.SymmetricOrderPalindromicComplexityRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hclaim
  have h := hclaim 4 L (Equiv.refl (Fin 4)) (by decide)
    factorial extendable usesAll symOrder noConnection 3
  change D5.S1.Words.SymmetricOrderPalindromicComplexityRefutation.palComplexity L 3 =
    (if Even (3 : ℕ) then 1 else 4) at h
  rw [pal3] at h
  have hodd : ¬ Even (3 : ℕ) := by
    rintro ⟨r, hr⟩
    omega
  simp [hodd] at h
