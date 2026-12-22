import OMAReductions.R_Singmaster_singmaster_R1_H3_R3
import Mathlib

-- Credit: @famininoo; with GPT-6.2 Astra.
-- Arithmetic bridge adapted from the Apache-2.0 Singmaster v1.0.0 release.
-- https://github.com/famininoo/singmaster-lean/releases/tag/v1.0.0
-- H1 is the Witt-jet polarization theorem, expressed using Mathlib's own
-- truncated Witt vectors. H2 is the height-scale collision exclusion
-- conditional on that polarization; H2 is not itself established here.

namespace OMA.R_Singmaster_singmaster_R1_H3_R3_H1_R1
open Filter MvPolynomial
open scoped BigOperators

private theorem power_le_choose {a k m : ℕ} (hk : 2 ≤ k) (ha : k ^ (m+2) < a) :
    k ^ (m * k) ≤ a.choose k := by
  have hp : 0 < k := by omega
  have hk' : k ≤ k ^ (m+1) := by
    simpa using Nat.pow_le_pow_right hp (show 1 ≤ m+1 by omega)
  have h2 := Nat.mul_le_mul_left (k^(m+1)) hk
  have hsub : k^(m+1) ≤ a+1-k := by
    rw [show m+2 = (m+1)+1 by omega, Nat.pow_succ] at ha
    omega
  apply Nat.le_of_mul_le_mul_left (c := k ^ k) _ (Nat.pow_pos hp)
  calc
    k ^ k * k ^ (m * k) = (k ^ (m + 1)) ^ k := by
      rw [← Nat.pow_add, ← Nat.pow_mul, Nat.add_mul, Nat.one_mul, Nat.add_comm k]
    _ ≤ (a+1-k)^k := Nat.pow_le_pow_left hsub k
    _ ≤ a.descFactorial k := Nat.pow_sub_le_descFactorial a k
    _ = k.factorial * a.choose k := Nat.descFactorial_eq_factorial_mul_choose a k
    _ ≤ k ^ k * a.choose k := Nat.mul_le_mul_right _ (Nat.factorial_le_pow k)

private theorem choose_strict_row {a b k : ℕ} (hk : 0 < k) (ha : k ≤ a) (hab : a < b) :
    a.choose k < b.choose k := by
  have h : a.choose k < (a+1).choose k := by
    rw [Nat.choose_succ_left a k hk]
    have hp : 0 < a.choose (k-1) := Nat.choose_pos (by omega)
    omega
  exact h.trans_le (Nat.choose_le_choose k hab)

def H1 : Prop :=
  ∀ {I J : Type} [Fintype I] [Nonempty I] [Fintype J] [DecidableEq I]
    {A : I → J → ℤ} {s q : ℕ},
    ((∀ v : J → ℝ, ∑ i, (∑ j, (A i j : ℝ) * v j) ^ 2 =
        Fintype.card I * ∑ j, v j ^ 2) ∧
      (∀ v : J → ℝ, ∑ i, (∑ j, (A i j : ℝ) * v j) ^ 4 ≤
        3 * (Fintype.card I : ℝ) * (∑ j, v j ^ 2) ^ 2)) →
    0 < s → 2 ≤ q →
    ∀ᶠ p : ℕ in atTop, ∀ [Fact p.Prime],
      let w := fun {K : Type} (x : K × Fin s) => (p : ℝ) ^ x.2.val
      let deg := fun {K : Type} (a : K × Fin s → ℝ) (d : ℝ)
          (f : MvPolynomial (K × Fin s) (ZMod p)) =>
        ∀ m ∈ f.support, Finsupp.weight a m ≤ d
      let jet := fun {K : Type} (z : K → TruncatedWittVector p s (ZMod p)) (r : ℝ)
          (f g : MvPolynomial (K × Fin s) (ZMod p)) =>
        ∀ m ∈ (aeval (fun x : K × Fin s =>
          ((TruncatedWittVector.mk p (fun j => C ((z x.1).coeff j)) +
            TruncatedWittVector.mk p (fun j => X (x.1, j))).coeff x.2)) (f - g)).support,
          r < Finsupp.weight w m
      ∃ T : MvPolynomial (J × Fin s) (ZMod p) →ₗ[ZMod p] MvPolynomial (I × Fin s) (ZMod p),
        T 1 = 1 ∧
        (∀ f i, deg (fun x => if x.1 = i then w x else 0)
          ((s : ℝ) * q * (p : ℝ) ^ (s - 1)) (T f)) ∧
        (∀ f g z r, deg w ((Fintype.card I : ℝ) * q * (p : ℝ) ^ (s - 1) / 10000) f →
          deg w ((Fintype.card I : ℝ) * q * (p : ℝ) ^ (s - 1) / 10000) g →
          jet z r f g →
          jet (fun i => ∑ j, (A i j : TruncatedWittVector p s (ZMod p)) * z j) r (T f) (T g))

def H2 : Prop :=
  (
  ∀ {I J : Type} [Fintype I] [Nonempty I] [Fintype J] [DecidableEq I]
    {A : I → J → ℤ} {s q : ℕ},
    ((∀ v : J → ℝ, ∑ i, (∑ j, (A i j : ℝ) * v j) ^ 2 =
        Fintype.card I * ∑ j, v j ^ 2) ∧
      (∀ v : J → ℝ, ∑ i, (∑ j, (A i j : ℝ) * v j) ^ 4 ≤
        3 * (Fintype.card I : ℝ) * (∑ j, v j ^ 2) ^ 2)) →
    0 < s → 2 ≤ q →
    ∀ᶠ p : ℕ in atTop, ∀ [Fact p.Prime],
      let w := fun {K : Type} (x : K × Fin s) => (p : ℝ) ^ x.2.val
      let deg := fun {K : Type} (a : K × Fin s → ℝ) (d : ℝ)
          (f : MvPolynomial (K × Fin s) (ZMod p)) =>
        ∀ m ∈ f.support, Finsupp.weight a m ≤ d
      let jet := fun {K : Type} (z : K → TruncatedWittVector p s (ZMod p)) (r : ℝ)
          (f g : MvPolynomial (K × Fin s) (ZMod p)) =>
        ∀ m ∈ (aeval (fun x : K × Fin s =>
          ((TruncatedWittVector.mk p (fun j => C ((z x.1).coeff j)) +
            TruncatedWittVector.mk p (fun j => X (x.1, j))).coeff x.2)) (f - g)).support,
          r < Finsupp.weight w m
      ∃ T : MvPolynomial (J × Fin s) (ZMod p) →ₗ[ZMod p] MvPolynomial (I × Fin s) (ZMod p),
        T 1 = 1 ∧
        (∀ f i, deg (fun x => if x.1 = i then w x else 0)
          ((s : ℝ) * q * (p : ℝ) ^ (s - 1)) (T f)) ∧
        (∀ f g z r, deg w ((Fintype.card I : ℝ) * q * (p : ℝ) ^ (s - 1) / 10000) f →
          deg w ((Fintype.card I : ℝ) * q * (p : ℝ) ^ (s - 1) / 10000) g →
          jet z r f g →
          jet (fun i => ∑ j, (A i j : TruncatedWittVector p s (ZMod p)) * z j) r (T f) (T g))
  ) →
  ∃ m : ℕ, ∀ (t : ℕ) (a b : ℕ × ℕ),
    a ∈ Singmaster.solutions t → b ∈ Singmaster.solutions t →
    2*a.2 ≤ a.1 → 2*b.2 ≤ b.1 → m+2 ≤ a.2 → a.2 < b.2 →
    t < b.2^(m*b.2)

theorem main : H1 → H2 → OMA.R_Singmaster_singmaster_R1_H3_R3.H1 := by
  intro hpolar hout
  obtain ⟨m, hm⟩ := hout hpolar
  refine ⟨m, fun t => ?_⟩
  let S : Set (ℕ × ℕ) := {x | x ∈ Singmaster.solutions t ∧ 2*x.2 ≤ x.1 ∧
    m+2 ≤ x.2 ∧ x.2^(m+2) < x.1}
  change S.ncard ≤ 1
  have impossible {u v : ℕ × ℕ} (hu : u ∈ S) (hv : v ∈ S) (h : u.2 < v.2) : False := by
    rcases hu with ⟨hus, huh, hum, _⟩
    rcases hv with ⟨hvs, hvh, hvm, hvp⟩
    have hup := power_le_choose (show 2 ≤ v.2 by omega) hvp
    exact (not_lt_of_ge (hvs.2.2 ▸ hup)) (hm t u v hus hvs huh hvh hum h)
  have hS : S.Subsingleton := by
    rintro ⟨a,k⟩ ha ⟨b,j⟩ hb
    rcases lt_trichotomy k j with h | h | h
    · exact (impossible ha hb h).elim
    · subst j
      have hak : 1 ≤ k := ha.1.1
      have haa : 2 * k ≤ a := ha.2.1
      have hbb : 2 * k ≤ b := hb.2.1
      have he : a.choose k = b.choose k := ha.1.2.2.trans hb.1.2.2.symm
      have hab : a = b := by
        rcases lt_trichotomy a b with hlt | heq | hgt
        · exact ((choose_strict_row (by omega : 0 < k) (by omega : k ≤ a) hlt).ne he).elim
        · exact heq
        · exact ((choose_strict_row (by omega : 0 < k) (by omega : k ≤ b) hgt).ne he.symm).elim
      exact Prod.ext hab rfl
    · exact (impossible hb ha h).elim
  exact (Set.ncard_le_one hS.finite).2 hS

end OMA.R_Singmaster_singmaster_R1_H3_R3_H1_R1
