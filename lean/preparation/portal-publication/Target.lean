import Mathlib.Data.Set.Card
import Mathlib.Tactic.FinCases

/-!
Ferenczi–Zamboni, arXiv:2507.17370v2, §4, Conjecture 1, p. 14.
The departure order is given by the ranks sigma, and the arrival order
reverses it. A positive alphabet size, all singletons, and closure under
factors give membership of the empty word as in §1.
-/

def FZPalComplexity.IsFactorial {k : ℕ} (K : Set (List (Fin k))) : Prop :=
  ∀ w ∈ K, ∀ u, List.IsInfix u w → u ∈ K

def FZPalComplexity.IsExtendable {k : ℕ} (K : Set (List (Fin k))) : Prop :=
  ∀ w ∈ K, (∃ a, a :: w ∈ K) ∧ (∃ b, w ++ [b] ∈ K)

def FZPalComplexity.UsesAllLetters {k : ℕ} (K : Set (List (Fin k))) : Prop := ∀ a, [a] ∈ K

def FZPalComplexity.SymOrderCondition {k : ℕ} (K : Set (List (Fin k))) (sigma : Equiv.Perm (Fin k)) : Prop :=
  ∀ a b c d x, a :: (x ++ [b]) ∈ K → c :: (x ++ [d]) ∈ K → a ≠ c → b ≠ d →
    (sigma c < sigma a ↔ sigma b < sigma d)

def FZPalComplexity.IsBispecial {k : ℕ} (K : Set (List (Fin k))) (w : List (Fin k)) : Prop :=
  (∃ a1 a2, a1 ≠ a2 ∧ a1 :: w ∈ K ∧ a2 :: w ∈ K) ∧
  (∃ b1 b2, b1 ≠ b2 ∧ w ++ [b1] ∈ K ∧ w ++ [b2] ∈ K)

def FZPalComplexity.NoConnection {k : ℕ} (K : Set (List (Fin k))) (sigma : Equiv.Perm (Fin k)) : Prop :=
  ∀ w, FZPalComplexity.IsBispecial K w → ∀ a ap b bp,
    (sigma ap < sigma a ∧ ∀ z, ¬ (sigma ap < sigma z ∧ sigma z < sigma a)) →
    (sigma b < sigma bp ∧ ∀ z, ¬ (sigma b < sigma z ∧ sigma z < sigma bp)) →
    a :: (w ++ [b]) ∈ K → ap :: (w ++ [bp]) ∈ K →
    a :: (w ++ [bp]) ∉ K → ap :: (w ++ [b]) ∉ K → False

noncomputable def FZPalComplexity.palComplexity {k : ℕ} (K : Set (List (Fin k))) (n : ℕ) : ℕ :=
  Set.ncard {w | w ∈ K ∧ w.length = n ∧ w.reverse = w}

def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (K : Set (List (Fin k))) (sigma : Equiv.Perm (Fin k)),
    0 < k →
    FZPalComplexity.IsFactorial K → FZPalComplexity.IsExtendable K →
    FZPalComplexity.UsesAllLetters K → FZPalComplexity.SymOrderCondition K sigma →
    FZPalComplexity.NoConnection K sigma →
    ∀ n : ℕ, FZPalComplexity.palComplexity K n = if Even n then 1 else k
