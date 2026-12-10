import Mathlib

open scoped BigOperators

def KageyA343825.Valid (n k m : ℕ) (b : List ℕ) : Prop :=
  b.head? = some k ∧ b.getLast? = some m ∧ b.Pairwise (· ≤ ·) ∧
    (∀ x ∈ b, b.count x < n) ∧ ∃ c : ℤ, ((b.prod : ℕ) : ℤ) = c ^ n

open Classical in
noncomputable def KageyA343825.T (n k : ℕ) : ℕ :=
  if h : ∃ m b, KageyA343825.Valid n k m b then Nat.find h else 0

def KageyA343825.Relation (k m : ℕ) : Prop :=
  ∃ e : ℕ → ℤ, e k ≠ 0 ∧ ∏ j ∈ Finset.Icc k m, ((j : ℚ) ^ e j) = 1

open Classical in
noncomputable def KageyA343825.A071537 (k : ℕ) : ℕ :=
  if h : ∃ m, k ≤ m ∧ KageyA343825.Relation k m then Nat.find h else 0

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∃ N : ℕ, ∀ p : ℕ, p.Prime → N ≤ p →
    KageyA343825.T p k = KageyA343825.A071537 k
