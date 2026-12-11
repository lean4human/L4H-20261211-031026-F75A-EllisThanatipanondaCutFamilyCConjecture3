import Mathlib

def wishpool_target_prop : Prop :=
  ∀ C : Set ℕ, 0 ∉ C → 1 ∈ C → 2 ∈ C → 3 ∉ C → C ≠ ({1, 2} : Set ℕ) →
    let G : ℕ → ℕ :=
      WellFounded.fix (C := fun _ : ℕ => ℕ) Nat.lt_wfRel.wf fun n earlier =>
        sInf {value : ℕ | ¬ ∃ d ∈ C, ∃ parts : Fin (d + 1) → ℕ,
          (∀ i, 0 < parts i) ∧ (List.ofFn parts).sum = n ∧
          value = (List.ofFn fun i =>
            if h : parts i < n then earlier (parts i) h else 0).foldr Nat.xor 0}
    ∃ P s N : ℕ, 0 < P ∧ 0 < s ∧ 0 < N ∧
      ∀ n : ℕ, N ≤ n → G (n + P) = G n + s
