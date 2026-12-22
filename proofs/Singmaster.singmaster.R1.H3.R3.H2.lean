import OMAReductions.R_Singmaster_singmaster_R1_H3_R3
import Mathlib

-- Credit: @famininoo
-- From the public v1.0.0 power-cut argument and the standard monotonicity
-- of a fixed Pascal column. The limit comparison is made quantitative
-- as a function of the (already fixed) power d.

private theorem ltsPower_edge {d n j : ℕ}
    (hn : Real.exp ((d : ℝ) ^ (4 : ℕ)) < (n : ℝ)) (hj : 1 ≤ j)
    (hedge : (j : ℝ) < Real.exp (Real.log (n : ℝ) ^ (3 / 4 : ℝ))) :
    j ^ d < n := by
  have hnp : (0 : ℝ) < n := (Real.exp_pos _).trans hn
  set x := Real.log (n : ℝ)
  have hx : (d : ℝ) ^ (4 : ℕ) < x := by
    simpa only [Real.log_exp] using Real.log_lt_log (Real.exp_pos _) hn
  have hx0 : 0 < x := (pow_nonneg (Nat.cast_nonneg d) _).trans_lt hx
  have hdx : (d : ℝ) < x ^ (1 / 4 : ℝ) := by
    have hd : ((d : ℝ) ^ (4 : ℕ)) ^ (1 / 4 : ℝ) = d := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (Nat.cast_nonneg d)]
      norm_num
    rw [← hd]
    exact Real.rpow_lt_rpow (by positivity) hx (by norm_num)
  have hcut : (d : ℝ) * x ^ (3 / 4 : ℝ) < x := by
    calc
      _ < x ^ (1 / 4 : ℝ) * x ^ (3 / 4 : ℝ) :=
        mul_lt_mul_of_pos_right hdx (Real.rpow_pos_of_pos hx0 _)
      _ = x := by rw [← Real.rpow_add hx0]; norm_num
  have hjpos : (0 : ℝ) < (j : ℝ) := by exact_mod_cast (show 0 < j by omega)
  have hjlog : Real.log (j : ℝ) < x ^ (3 / 4 : ℝ) := by
    simpa only [Real.log_exp] using Real.log_lt_log hjpos hedge
  have hres : (j : ℝ) ^ d < (n : ℝ) := by
    apply (Real.log_lt_log_iff (pow_pos hjpos _) hnp).mp
    rw [Real.log_pow]
    exact (mul_le_mul_of_nonneg_left hjlog.le (Nat.cast_nonneg d)).trans_lt hcut
  exact_mod_cast hres

private theorem ltsColumn_strict {a b k : ℕ} (hk : 0 < k) (ha : k ≤ a) (hab : a < b) :
    a.choose k < b.choose k := by
  have h : a.choose k < (a + 1).choose k := by
    rw [Nat.choose_succ_left a k hk]
    have hp : 0 < a.choose (k - 1) := Nat.choose_pos (by omega)
    omega
  exact h.trans_le (Nat.choose_le_choose k hab)

theorem OMA.solution : OMA.R_Singmaster_singmaster_R1_H3_R3.H2 := by
  intro d
  obtain ⟨N, hN⟩ := exists_nat_gt (Real.exp ((d : ℝ) ^ (4 : ℕ)))
  refine ⟨N, ?_⟩
  intro t
  let S : Set (ℕ × ℕ) :=
    {p | p ∈ Singmaster.solutions t ∧ 2 * p.2 ≤ p.1 ∧
      (p.2 : ℝ) < Real.exp (Real.log (p.1 : ℝ) ^ (3 / 4 : ℝ)) ∧
      p.1 ≤ p.2 ^ d}
  have hi : Set.InjOn Prod.snd S := by
    rintro ⟨a,k⟩ ha ⟨b,l⟩ hb heq
    change k = l at heq
    subst l
    obtain ⟨hk, hak, hta⟩ := ha.1
    obtain ⟨_, hbk, htb⟩ := hb.1
    have h : a = b := by
      rcases lt_trichotomy a b with hab | eq | hba
      · exact False.elim ((ltsColumn_strict hk hak.le hab).ne (hta.trans htb.symm))
      · exact eq
      · exact False.elim ((ltsColumn_strict hk hbk.le hba).ne (htb.trans hta.symm))
    exact Prod.ext h rfl
  have hmap : Set.MapsTo Prod.snd S (Finset.range N : Set ℕ) := by
    rintro ⟨n,j⟩ hj
    apply Finset.mem_range.mpr
    have hsmall : n < N := by
      by_contra! hbig
      have hnb : Real.exp ((d : ℝ) ^ (4 : ℕ)) < (n : ℝ) := hN.trans_le (by exact_mod_cast hbig)
      exact (ltsPower_edge hnb hj.1.1 hj.2.2.1).not_ge hj.2.2.2
    exact hj.1.2.1.trans hsmall
  simpa only [Set.ncard_coe_finset, Finset.card_range] using
    Set.ncard_le_ncard_of_injOn Prod.snd hmap hi (Finset.finite_toSet (Finset.range N))
