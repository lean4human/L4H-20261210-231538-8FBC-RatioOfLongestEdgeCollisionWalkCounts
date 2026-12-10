import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ v : Fin n,
    let count (prefixLength : ℕ) : ℕ :=
      Nat.card
        {e : {f : Fin (prefixLength + 1) → Fin n × Fin n //
          (f 0).1 = v ∧ ∀ i : Fin prefixLength, (f i.castSucc).2 = (f i.succ).1} //
          Function.Injective (fun i : Fin prefixLength => e.1 i.castSucc) ∧
          e.1 (Fin.last prefixLength) ∈ Set.range (fun i : Fin prefixLength => e.1 i.castSucc) ∧
          ∀ a : Fin n, a = v ∨ ∃ i : Fin (prefixLength + 1), (e.1 i).2 = a}
    0 < count (n * n) ∧
      (count (n * n - 1) : ℚ) / (count (n * n) : ℚ) = (2 * (n : ℚ) - 1) / (n : ℚ)
