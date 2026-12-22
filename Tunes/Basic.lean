import Std.Tactic.BVDecide

/-! The rule, and one proof that a SAT certificate settles a scale. -/

open Std.Sat Std.Tactic.BVDecide

namespace Tunes

/-- The first `n` notes of `f` use only the scale `A`, and no three notes evenly
spaced in time are evenly spaced in pitch (mod 12, so octaves are ignored). -/
def Good (A : List Nat) (f : Nat → Nat) (n : Nat) : Prop :=
  (∀ t, t < n → f t ∈ A) ∧
  ∀ t L, 0 < L → t + 2 * L < n → (f t + f (t + 2 * L)) % 12 ≠ (2 * f (t + L)) % 12

/-- The longest good tune in the scale `A` has exactly `n` notes. -/
def IsLongest (A : List Nat) (n : Nat) : Prop :=
  (∃ f, Good A f n) ∧ ∀ m, n < m → ¬ ∃ f, Good A f m

theorem Good.mono {A f m n} (h : Good A f m) (hn : n ≤ m) : Good A f n :=
  ⟨fun t ht => h.1 t (by omega), fun t L hL ht => h.2 t L hL (by omega)⟩

def clauses (A : List Nat) (n : Nat) : List (List (Literal Nat)) :=
  let k := A.length
  ((List.range n).map fun t => (List.range k).map fun i => (t * k + i, true)) ++
  (List.range n).flatMap fun t => (List.range n).flatMap fun L =>
    if 0 < L ∧ t + 2 * L < n then
      (List.range k).flatMap fun i => (List.range k).flatMap fun j =>
        (List.range k).filterMap fun h =>
          if (A.getD i 0 + A.getD h 0) % 12 = (2 * A.getD j 0) % 12 then
            some [(t * k + i, false), ((t + L) * k + j, false), ((t + 2 * L) * k + h, false)]
          else none
    else []

def cnf (A : List Nat) (n : Nat) : CNF Nat :=
  ⟨((clauses A n).map CNF.Clause.ofLiterals).toArray⟩

/-- Variable `t * k + i` means "note `t` is the `i`-th note of the scale". -/
def assign (A : List Nat) (f : Nat → Nat) (v : Nat) : Bool :=
  f (v / A.length) == A.getD (v % A.length) 0

theorem assign_var {A f t i} (hi : i < A.length) :
    assign A f (t * A.length + i) = (f t == A.getD i 0) := by
  have hk : 0 < A.length := by omega
  unfold assign
  rw [Nat.mul_comm, Nat.mul_add_div hk, Nat.mul_add_mod, Nat.div_eq_of_lt hi, Nat.mod_eq_of_lt hi]
  rfl

theorem sat_of_good {A f n} (h : Good A f n) : (cnf A n).eval (assign A f) = true := by
  simp only [cnf, CNF.eval, List.all_toArray', List.all_map, List.all_eq_true,
    Function.comp, CNF.Clause.eval, CNF.Clause.literals_ofLiterals, List.any_eq_true]
  intro c hc
  simp only [clauses, List.mem_append, List.mem_map, List.mem_flatMap, List.mem_range] at hc
  rcases hc with ⟨t, ht, rfl⟩ | ⟨t, ht, L, hL, hc⟩
  · obtain ⟨i, hi, he⟩ := List.mem_iff_getElem.mp (h.1 t ht)
    refine ⟨(t * A.length + i, true), List.mem_map.mpr ⟨i, List.mem_range.mpr hi, rfl⟩, ?_⟩
    simp [assign_var hi, List.getD_eq_getElem?_getD, hi, he]
  · split at hc
    · rename_i hb
      simp only [List.mem_flatMap, List.mem_range, List.mem_filterMap] at hc
      obtain ⟨i, hi, j, hj, q, hq, hc⟩ := hc
      split at hc
      · rename_i hm
        cases hc
        have hne := h.2 t L hb.1 hb.2
        by_cases h1 : f t = A.getD i 0
        · by_cases h2 : f (t + L) = A.getD j 0
          · by_cases h3 : f (t + 2 * L) = A.getD q 0
            · rw [h1, h2, h3] at hne; exact absurd hm hne
            · exact ⟨_, .tail _ (.tail _ (.head _)), by simpa [assign_var hq] using h3⟩
          · exact ⟨_, .tail _ (.head _), by simpa [assign_var hj] using h2⟩
        · exact ⟨_, .head _, by simpa [assign_var hi] using h1⟩
      · cases hc
    · cases hc

def goodList (A s : List Nat) : Bool :=
  s.all (A.contains ·) &&
  (List.range s.length).all fun t => (List.range s.length).all fun L =>
    !(decide (0 < L) && decide (t + 2 * L < s.length)) ||
      (s.getD t 0 + s.getD (t + 2 * L) 0) % 12 != (2 * s.getD (t + L) 0) % 12

theorem good_of_goodList {A s} (h : goodList A s = true) : Good A (s.getD · 0) s.length := by
  simp only [goodList, Bool.and_eq_true, List.all_eq_true, List.mem_range] at h
  refine ⟨fun t ht => ?_, fun t L hL ht => ?_⟩
  · have := h.1 s[t] (List.getElem_mem ht)
    simpa [List.getD_eq_getElem?_getD, ht] using this
  · have := h.2 t (by omega) L (by omega)
    simpa [hL, ht] using this

/-- A playable tune, plus a certificate that one more note is impossible. -/
theorem isLongest {A : List Nat} (s : List Nat) (cert : String)
    (h1 : goodList A s = true)
    (h2 : Reflect.verifyCert (cnf A (s.length + 1)) cert = true) :
    IsLongest A s.length := by
  refine ⟨⟨_, good_of_goodList h1⟩, fun m hm ⟨f, hf⟩ => ?_⟩
  have hu := Reflect.verifyCert_correct _ _ h2 (assign A f)
  rw [sat_of_good (hf.mono (by omega))] at hu
  cases hu

end Tunes
