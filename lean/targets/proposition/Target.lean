import Mathlib

open scoped BigOperators

def GodsilMcKay.LatinRectangle (k n : ℕ) :=
  { R : Fin k → Fin n → Fin n //
    (∀ i, Function.Injective (R i)) ∧ (∀ j, Function.Injective (fun i => R i j)) }

noncomputable def GodsilMcKay.extensionCount {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) : ℕ :=
  Nat.card { row : Fin n → Fin n //
    Function.Injective row ∧ ∀ (i : Fin k) (c : Fin n), row c ≠ R.val i c }

noncomputable def GodsilMcKay.matchingCount {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (j : ℕ) : ℕ :=
  Nat.card { M : Finset (Fin n × Fin n) //
    M.card = j ∧
    (∀ e ∈ M, ∃ i : Fin k, R.val i e.1 = e.2) ∧
    Set.InjOn Prod.fst (M : Set (Fin n × Fin n)) ∧
    Set.InjOn Prod.snd (M : Set (Fin n × Fin n)) }

noncomputable def GodsilMcKay.rookCoefficient {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (j : ℕ) : ℝ :=
  if n < j then 0 else (-1 : ℝ) ^ j * (GodsilMcKay.matchingCount R j : ℝ)

-- Newton's identities. Each list stores w_r, ..., w_1 in that order.
noncomputable def GodsilMcKay.rookPowerSums {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) : ℕ → List ℝ
  | 0 => []
  | r + 1 =>
    let earlier := GodsilMcKay.rookPowerSums R r
    let next := -((r + 1 : ℕ) : ℝ) * GodsilMcKay.rookCoefficient R (r + 1) -
      (∑ j ∈ Finset.range r, GodsilMcKay.rookCoefficient R (j + 1) * (earlier[j]?).getD 0)
    next :: earlier

noncomputable def GodsilMcKay.ballotWalkCount (k r : ℕ) : ℝ :=
  let x : ℝ := k
  let m : ℝ := r
  ∑ j ∈ Finset.range (r + 1),
    (Nat.choose (2 * r) j : ℝ) *
      ((2 * m - 2 * (j : ℝ) + 1) / (2 * m - (j : ℝ) + 1)) * (x - 1) ^ j

noncomputable def GodsilMcKay.rookEpsilon {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) (r : ℕ) : ℝ :=
  (n : ℝ) * GodsilMcKay.ballotWalkCount k r - (GodsilMcKay.rookPowerSums R r).headD (n : ℝ)

noncomputable def GodsilMcKay.extensionCorrection (k n : ℕ) : ℝ :=
  let x : ℝ := k
  let y : ℝ := n
  x / (2 * y) +
    x * (3 * x - 1) / (6 * y ^ 2) +
    x * (2 * x ^ 2 - 1) / (4 * y ^ 3) +
    x * (15 * x ^ 3 + 70 * x ^ 2 - 105 * x + 32) / (60 * y ^ 4) +
    x * (-6 * x ^ 4 + 52 * x ^ 3 - 68 * x ^ 2 + 15 * x + 9) / (12 * y ^ 5) +
    x * (-91 * x ^ 5 + 441 * x ^ 4 - 378 * x ^ 3 - 406 * x ^ 2 + 588 * x - 148) /
      (42 * y ^ 6)

-- Theorem 6.2, author scan p. 39, with the struck-through final term omitted.
noncomputable def GodsilMcKay.extensionDelta {k n : ℕ}
    (R : GodsilMcKay.LatinRectangle k n) : ℝ :=
  let x : ℝ := k
  let y : ℝ := n
  let e4 := GodsilMcKay.rookEpsilon R 4
  let e5 := GodsilMcKay.rookEpsilon R 5
  let e6 := GodsilMcKay.rookEpsilon R 6
  let e7 := GodsilMcKay.rookEpsilon R 7
  e4 / (4 * y ^ 4) -
    (2 * x - 3) * e4 / (2 * y ^ 5) +
    e5 / (5 * y ^ 5) +
    (6 * x ^ 2 - 36 * x + 25) * e4 / (4 * y ^ 6) -
    (x - 2) * e5 / y ^ 6 +
    e6 / (6 * y ^ 6) -
    (2 * x ^ 3 - 44 * x ^ 2 + 107 * x - 45) * e4 / (2 * y ^ 7) +
    (2 * x ^ 2 - 14 * x + 13) * e5 / y ^ 7 -
    (2 * x - 5) * e6 / (2 * y ^ 7) +
    e7 / (7 * y ^ 7)

def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ,
    ∀ n k : ℕ, 0 < n → N ≤ n → 5 * k ≤ n →
      ∀ R : GodsilMcKay.LatinRectangle k n,
        ∃ error : ℝ, |error| ≤ C * ((k : ℝ) / (n : ℝ)) ^ 7 ∧
          (GodsilMcKay.extensionCount R : ℝ) =
            (n.factorial : ℝ) * (1 - (k : ℝ) / (n : ℝ)) ^ n *
              Real.exp (GodsilMcKay.extensionCorrection k n + GodsilMcKay.extensionDelta R + error)
