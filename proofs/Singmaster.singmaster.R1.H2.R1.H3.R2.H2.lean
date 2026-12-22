import OMAReductions.R_Singmaster_singmaster_R1_H2_R1_H3_R2
import Mathlib

-- Credit: @famininoo
-- Source: Mohammad Razeghi, https://github.com/razeghi71/SingmasterBounds/tree/6bbbb9385706b1188192799e5a863deb31f4d0e1 (Apache-2.0).
-- Source: https://github.com/famininoo/singmaster-lean/releases/tag/v1.0.0 (Apache-2.0).
-- Mathematical sources: Matomaki et al., https://arxiv.org/abs/2106.03335.
-- Adapter by GPT-6.2 Astra.

/-
Apache License
                           Version 2.0, January 2004
                        http://www.apache.org/licenses/

   TERMS AND CONDITIONS FOR USE, REPRODUCTION, AND DISTRIBUTION

   1. Definitions.

      "License" shall mean the terms and conditions for use, reproduction,
      and distribution as defined by Sections 1 through 9 of this document.

      "Licensor" shall mean the copyright owner or entity authorized by
      the copyright owner that is granting the License.

      "Legal Entity" shall mean the union of the acting entity and all
      other entities that control, are controlled by, or are under common
      control with that entity. For the purposes of this definition,
      "control" means (i) the power, direct or indirect, to cause the
      direction or management of such entity, whether by contract or
      otherwise, or (ii) ownership of fifty percent (50%) or more of the
      outstanding shares, or (iii) beneficial ownership of such entity.

      "You" (or "Your") shall mean an individual or Legal Entity
      exercising permissions granted by this License.

      "Source" form shall mean the preferred form for making modifications,
      including but not limited to software source code, documentation
      source, and configuration files.

      "Object" form shall mean any form resulting from mechanical
      transformation or translation of a Source form, including but
      not limited to compiled object code, generated documentation,
      and conversions to other media types.

      "Work" shall mean the work of authorship, whether in Source or
      Object form, made available under the License, as indicated by a
      copyright notice that is included in or attached to the work
      (an example is provided in the Appendix below).

      "Derivative Works" shall mean any work, whether in Source or Object
      form, that is based on (or derived from) the Work and for which the
      editorial revisions, annotations, elaborations, or other modifications
      represent, as a whole, an original work of authorship. For the purposes
      of this License, Derivative Works shall not include works that remain
      separable from, or merely link (or bind by name) to the interfaces of,
      the Work and Derivative Works thereof.

      "Contribution" shall mean any work of authorship, including
      the original version of the Work and any modifications or additions
      to that Work or Derivative Works thereof, that is intentionally
      submitted to Licensor for inclusion in the Work by the copyright owner
      or by an individual or Legal Entity authorized to submit on behalf of
      the copyright owner. For the purposes of this definition, "submitted"
      means any form of electronic, verbal, or written communication sent
      to the Licensor or its representatives, including but not limited to
      communication on electronic mailing lists, source code control systems,
      and issue tracking systems that are managed by, or on behalf of, the
      Licensor for the purpose of discussing and improving the Work, but
      excluding communication that is conspicuously marked or otherwise
      designated in writing by the copyright owner as "Not a Contribution."

      "Contributor" shall mean Licensor and any individual or Legal Entity
      on behalf of whom a Contribution has been received by Licensor and
      subsequently incorporated within the Work.

   2. Grant of Copyright License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      copyright license to reproduce, prepare Derivative Works of,
      publicly display, publicly perform, sublicense, and distribute the
      Work and such Derivative Works in Source or Object form.

   3. Grant of Patent License. Subject to the terms and conditions of
      this License, each Contributor hereby grants to You a perpetual,
      worldwide, non-exclusive, no-charge, royalty-free, irrevocable
      (except as stated in this section) patent license to make, have made,
      use, offer to sell, sell, import, and otherwise transfer the Work,
      where such license applies only to those patent claims licensable
      by such Contributor that are necessarily infringed by their
      Contribution(s) alone or by combination of their Contribution(s)
      with the Work to which such Contribution(s) was submitted. If You
      institute patent litigation against any entity (including a
      cross-claim or counterclaim in a lawsuit) alleging that the Work
      or a Contribution incorporated within the Work constitutes direct
      or contributory patent infringement, then any patent licenses
      granted to You under this License for that Work shall terminate
      as of the date such litigation is filed.

   4. Redistribution. You may reproduce and distribute copies of the
      Work or Derivative Works thereof in any medium, with or without
      modifications, and in Source or Object form, provided that You
      meet the following conditions:

      (a) You must give any other recipients of the Work or
          Derivative Works a copy of this License; and

      (b) You must cause any modified files to carry prominent notices
          stating that You changed the files; and

      (c) You must retain, in the Source form of any Derivative Works
          that You distribute, all copyright, patent, trademark, and
          attribution notices from the Source form of the Work,
          excluding those notices that do not pertain to any part of
          the Derivative Works; and

      (d) If the Work includes a "NOTICE" text file as part of its
          distribution, then any Derivative Works that You distribute must
          include a readable copy of the attribution notices contained
          within such NOTICE file, excluding those notices that do not
          pertain to any part of the Derivative Works, in at least one
          of the following places: within a NOTICE text file distributed
          as part of the Derivative Works; within the Source form or
          documentation, if provided along with the Derivative Works; or,
          within a display generated by the Derivative Works, if and
          wherever such third-party notices normally appear. The contents
          of the NOTICE file are for informational purposes only and
          do not modify the License. You may add Your own attribution
          notices within Derivative Works that You distribute, alongside
          or as an addendum to the NOTICE text from the Work, provided
          that such additional attribution notices cannot be construed
          as modifying the License.

      You may add Your own copyright statement to Your modifications and
      may provide additional or different license terms and conditions
      for use, reproduction, or distribution of Your modifications, or
      for any such Derivative Works as a whole, provided Your use,
      reproduction, and distribution of the Work otherwise complies with
      the conditions stated in this License.

   5. Submission of Contributions. Unless You explicitly state otherwise,
      any Contribution intentionally submitted for inclusion in the Work
      by You to the Licensor shall be under the terms and conditions of
      this License, without any additional terms or conditions.
      Notwithstanding the above, nothing herein shall supersede or modify
      the terms of any separate license agreement you may have executed
      with Licensor regarding such Contributions.

   6. Trademarks. This License does not grant permission to use the trade
      names, trademarks, service marks, or product names of the Licensor,
      except as required for reasonable and customary use in describing the
      origin of the Work and reproducing the content of the NOTICE file.

   7. Disclaimer of Warranty. Unless required by applicable law or
      agreed to in writing, Licensor provides the Work (and each
      Contributor provides its Contributions) on an "AS IS" BASIS,
      WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or
      implied, including, without limitation, any warranties or conditions
      of TITLE, NON-INFRINGEMENT, MERCHANTABILITY, or FITNESS FOR A
      PARTICULAR PURPOSE. You are solely responsible for determining the
      appropriateness of using or redistributing the Work and assume any
      risks associated with Your exercise of permissions under this License.

   8. Limitation of Liability. In no event and under no legal theory,
      whether in tort (including negligence), contract, or otherwise,
      unless required by applicable law (such as deliberate and grossly
      negligent acts) or agreed to in writing, shall any Contributor be
      liable to You for damages, including any direct, indirect, special,
      incidental, or consequential damages of any character arising as a
      result of this License or out of the use or inability to use the
      Work (including but not limited to damages for loss of goodwill,
      work stoppage, computer failure or malfunction, or any and all
      other commercial damages or losses), even if such Contributor
      has been advised of the possibility of such damages.

   9. Accepting Warranty or Additional Liability. While redistributing
      the Work or Derivative Works thereof, You may choose to offer,
      and charge a fee for, acceptance of support, warranty, indemnity,
      or other liability obligations and/or rights consistent with this
      License. However, in accepting such obligations, You may act only
      on Your own behalf and on Your sole responsibility, not on behalf
      of any other Contributor, and only if You agree to indemnify,
      defend, and hold each Contributor harmless for any liability
      incurred by, or claims asserted against, such Contributor by reason
      of your accepting any such warranty or additional liability.

   END OF TERMS AND CONDITIONS

   APPENDIX: How to apply the Apache License to your work.

      To apply the Apache License to your work, attach the following
      boilerplate notice, with the fields enclosed by brackets "{}"
      replaced with your own identifying information. (Don't include
      the brackets!)  The text should be enclosed in the appropriate
      comment syntax for the file format. We also recommend that a
      file or class name and description of purpose be included on the
      same "printed page" as the copyright notice for easier
      identification within third-party archives.

   Copyright 2026 Mohammad Razeghi

   Licensed under the Apache License, Version 2.0 (the "License");
   you may not use this file except in compliance with the License.
   You may obtain a copy of the License at

       http://www.apache.org/licenses/LICENSE-2.0

   Unless required by applicable law or agreed to in writing, software
   distributed under the License is distributed on an "AS IS" BASIS,
   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
   See the License for the specific language governing permissions and
   limitations under the License.
-/

section
/- Singmaster.MRSTT.VanDerCorput -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Van der Corput exponential-sum bound

The exponential-sum estimate that Matomäki–Radziwiłł–Shao–Tao–Teräväinen use in Proposition 4.2
when `F < X ^ 4` (they cite the Weyl–van der Corput inequality, Iwaniec–Kowalski, Thm 8.4):
if `t ^ r |f⁽ʳ⁾(t)| / r! ≍ F` for `1 ≤ r ≤ 5` and `t ∈ [a, b] ⊆ [X, 2X]`, and `F ≤ X ^ 4`, then
`∑_{a ≤ n ≤ b} e(f n) ≪ X F ^ (-c)` (`norm_sum_eC_le`).

The proof is the classical one.
* `kusmin_landau`: the first derivative test (Kusmin–Landau) for phases with increasing increments.
* `vdc_two`: the second derivative test, from Kusmin–Landau on the level sets of `⌊g'⌋`.
* `weyl_sq`: Weyl differencing, `|∑ a_n|² ≤ (1 + N/H)(N + 2 ∑_{h < H} |∑ a_{n+h} conj a_n|)`.
* `vdc_step`: the `(k+1)`-th derivative test from the `k`-th by one differencing step,
  with exponents `(a, b, d) ↦ (a / (2 (1 + a)), b / 2, d / 2)`; `VdC k a b d` is the statement
  `|∑ e(g n)| ≤ C β (N λ ^ a + N ^ (1 - b) λ ^ (-d))` when `λ ≤ g⁽ᵏ⁾ ≤ β λ` (`Chain`).
* `norm_sum_eC_le_of_vdc`: the derivative tests `k = 2, 3, 4, 5` cover `1 ≤ F ≤ X ^ 4`.
-/

namespace Singmaster

open scoped Real

/-- `e(x) = exp(2πix)`. -/
noncomputable def eC (x : ℝ) : ℂ := Complex.exp (2 * π * Complex.I * x)

theorem norm_eC (x : ℝ) : ‖eC x‖ = 1 := by
  have : (2 * π * Complex.I * x : ℂ) = ((2 * π * x : ℝ) : ℂ) * Complex.I := by
    push_cast; ring
  rw [eC, this, Complex.norm_exp_ofReal_mul_I]

theorem eC_add (x y : ℝ) : eC (x + y) = eC x * eC y := by
  rw [eC, eC, eC, ← Complex.exp_add]; push_cast; ring_nf

theorem eC_neg (x : ℝ) : eC (-x) = (starRingEnd ℂ) (eC x) := by
  rw [eC, eC, ← Complex.exp_conj]
  congr 1
  simp [Complex.conj_ofReal, map_ofNat]

theorem eC_sub (x y : ℝ) : eC (x - y) = eC x * (starRingEnd ℂ) (eC y) := by
  rw [sub_eq_add_neg, eC_add, eC_neg]

theorem eC_intCast (m : ℤ) : eC m = 1 := by
  rw [eC]
  have : (2 * π * Complex.I * ((m : ℝ) : ℂ) : ℂ) = (m : ℂ) * (2 * π * Complex.I) := by
    push_cast; ring
  rw [this, Complex.exp_int_mul_two_pi_mul_I]

theorem eC_sub_intCast (x : ℝ) (m : ℤ) : eC (x - m) = eC x := by
  rw [sub_eq_add_neg, eC_add, ← Int.cast_neg, eC_intCast, mul_one]

/-- `Chain k g s l β`: `g` has `k` successive derivatives on `s`, the last one lies in
`[l, β l]` on `s`. -/
def Chain : ℕ → (ℝ → ℝ) → Set ℝ → ℝ → ℝ → Prop
  | 0, g, s, l, β => ∀ t ∈ s, l ≤ g t ∧ g t ≤ β * l
  | k + 1, g, s, l, β => ∃ g' : ℝ → ℝ, (∀ t ∈ s, HasDerivAt g (g' t) t) ∧ Chain k g' s l β

theorem Chain.mono : ∀ {k : ℕ} {g : ℝ → ℝ} {s s' : Set ℝ} {l β : ℝ}, s' ⊆ s →
    Chain k g s l β → Chain k g s' l β
  | 0, _, _, _, _, _, hs, h => fun t ht => h t (hs ht)
  | _ + 1, _, _, _, _, _, hs, ⟨g', hd, h⟩ => ⟨g', fun t ht => hd t (hs ht), Chain.mono hs h⟩

theorem chain_of_family (k : ℕ) (u : ℕ → ℝ → ℝ) (s : Set ℝ) (l β : ℝ)
    (hd : ∀ r < k, ∀ t ∈ s, HasDerivAt (u r) (u (r + 1) t) t)
    (ht : ∀ t ∈ s, l ≤ u k t ∧ u k t ≤ β * l) : Chain k (u 0) s l β := by
  induction k generalizing u with
  | zero => exact ht
  | succ k ih =>
    exact ⟨u 1, fun t htt => hd 0 (Nat.succ_pos k) t htt,
      ih (fun r => u (r + 1)) (fun r hr t htt => hd (r + 1) (by omega) t htt) ht⟩

/-- The statement of the `k`-th derivative test with exponents `(a, b, d)`:
`|∑ e(g n)| ≤ C β (N l^a + N^(1-b) l^(-d))`. -/
def VdC (k : ℕ) (a b d : ℝ) : Prop :=
  ∃ C : ℝ, 1 ≤ C ∧ ∀ (N l β : ℝ) (p q : ℤ) (g : ℝ → ℝ), 1 ≤ N → 0 < l → 1 ≤ β →
    ((Finset.Icc p q).card : ℝ) ≤ N → Chain k g (Set.Icc (p : ℝ) q) l β →
    ‖∑ n ∈ Finset.Icc p q, eC (g (n : ℝ))‖ ≤ C * β * (N * l ^ a + N ^ (1 - b) * l ^ (-d))

/-- Auxiliary coefficient `1 / (1 - e(θ)) = 1/2 + (i/2) cot (π θ)`. -/
noncomputable def kl_c (θ : ℝ) : ℂ := ⟨1 / 2, Real.cos (π * θ) / Real.sin (π * θ) / 2⟩

theorem kl_eC_re (θ : ℝ) : (eC θ).re = Real.cos (2 * π * θ) := by
  have : (2 * π * Complex.I * θ : ℂ) = ((2 * π * θ : ℝ) : ℂ) * Complex.I := by
    push_cast; ring
  rw [eC, this, Complex.exp_ofReal_mul_I_re]

theorem kl_eC_im (θ : ℝ) : (eC θ).im = Real.sin (2 * π * θ) := by
  have : (2 * π * Complex.I * θ : ℂ) = ((2 * π * θ : ℝ) : ℂ) * Complex.I := by
    push_cast; ring
  rw [eC, this, Complex.exp_ofReal_mul_I_im]

theorem kl_sin_pos {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 1) : 0 < Real.sin (π * θ) :=
  Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith [Real.pi_pos])

theorem kl_c_mul {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 1) : kl_c θ * (1 - eC θ) = 1 := by
  have hs := kl_sin_pos h0 h1
  have hsc := Real.sin_sq_add_cos_sq (π * θ)
  have e2 : 2 * π * θ = 2 * (π * θ) := by ring
  apply Complex.ext
  · simp only [kl_c, Complex.mul_re, Complex.sub_re, Complex.one_re, Complex.sub_im,
      Complex.one_im, kl_eC_re, kl_eC_im, Complex.one_re, e2, Real.cos_two_mul, Real.sin_two_mul]
    field_simp
    ring
  · simp only [kl_c, Complex.mul_im, Complex.sub_re, Complex.one_re, Complex.sub_im,
      Complex.one_im, kl_eC_re, kl_eC_im, e2, Real.cos_two_mul, Real.sin_two_mul]
    field_simp
    linear_combination (-2 * Real.cos (π * θ)) * hsc

theorem kl_sin_ge {δ θ : ℝ} (hδ : 0 < δ) (h1 : δ ≤ θ) (h2 : θ ≤ 1 - δ) :
    2 * δ ≤ Real.sin (π * θ) := by
  have key : ∀ t : ℝ, δ ≤ t → t ≤ 1 / 2 → 2 * δ ≤ Real.sin (π * t) := by
    intro t ht1 ht2
    have hp := Real.pi_pos
    have h := Real.mul_le_sin (x := π * t) (by nlinarith) (by nlinarith)
    have : 2 / π * (π * t) = 2 * t := by field_simp
    linarith
  rcases le_total θ (1 / 2) with h | h
  · exact key θ h1 h
  · have := key (1 - θ) (by linarith) (by linarith)
    have e : π * (1 - θ) = π - π * θ := by ring
    rwa [e, Real.sin_pi_sub] at this

theorem kl_im_abs_le {δ θ : ℝ} (hδ : 0 < δ) (h1 : δ ≤ θ) (h2 : θ ≤ 1 - δ) :
    |(kl_c θ).im| ≤ 1 / (4 * δ) := by
  have hs := kl_sin_ge hδ h1 h2
  have hs0 : 0 < Real.sin (π * θ) := by linarith
  simp only [kl_c]
  rw [abs_div, abs_div, abs_of_pos hs0, abs_two]
  have hc := Real.abs_cos_le_one (π * θ)
  have : |Real.cos (π * θ)| / Real.sin (π * θ) ≤ 1 / (2 * δ) := by
    calc |Real.cos (π * θ)| / Real.sin (π * θ) ≤ 1 / Real.sin (π * θ) :=
          div_le_div_of_nonneg_right hc hs0.le
      _ ≤ 1 / (2 * δ) := one_div_le_one_div_of_le (by linarith) hs
  calc |Real.cos (π * θ)| / Real.sin (π * θ) / 2 ≤ 1 / (2 * δ) / 2 := by gcongr
    _ = 1 / (4 * δ) := by field_simp; ring

theorem kl_norm_le {δ θ : ℝ} (hδ : 0 < δ) (h1 : δ ≤ θ) (h2 : θ ≤ 1 - δ) :
    ‖kl_c θ‖ ≤ 1 / 2 + 1 / (4 * δ) := by
  refine (Complex.norm_le_abs_re_add_abs_im _).trans ?_
  have := kl_im_abs_le hδ h1 h2
  have hre : |(kl_c θ).re| = 1 / 2 := by
    simp only [kl_c]; rw [abs_of_pos (by norm_num)]
  linarith

theorem kl_im_anti {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) (hb : b < 1) :
    (kl_c b).im ≤ (kl_c a).im := by
  have hsa := kl_sin_pos ha (by linarith)
  have hsb := kl_sin_pos (by linarith) hb
  have h : Real.sin (π * b - π * a) ≥ 0 := by
    apply Real.sin_nonneg_of_nonneg_of_le_pi
    · nlinarith [Real.pi_pos]
    · nlinarith [Real.pi_pos]
  rw [Real.sin_sub] at h
  simp only [kl_c]
  have : Real.cos (π * b) / Real.sin (π * b) ≤ Real.cos (π * a) / Real.sin (π * a) := by
    rw [div_le_div_iff₀ hsb hsa]
    nlinarith
  linarith

theorem kl_tele (x : ℤ → ℝ) (u v : ℤ) {δ : ℝ} (hδ : 0 < δ)
    (hΔ : ∀ n : ℤ, u ≤ n → n < v → δ ≤ x (n + 1) - x n ∧ x (n + 1) - x n ≤ 1 - δ)
    (hmono : ∀ n : ℤ, u ≤ n → n + 1 < v → x (n + 1) - x n ≤ x (n + 2) - x (n + 1)) :
    ∀ m : ℤ, u ≤ m → m < v →
      ‖(∑ n ∈ Finset.Icc u m, eC (x n) + kl_c (x (m + 1) - x m) * eC (x (m + 1))) -
        (eC (x u) + kl_c (x (u + 1) - x u) * eC (x (u + 1)))‖ ≤
      (kl_c (x (u + 1) - x u)).im - (kl_c (x (m + 1) - x m)).im := by
  intro m hum0
  obtain ⟨k, hk⟩ : ∃ k : ℕ, m = u + k := ⟨(m - u).toNat, by omega⟩
  subst hk
  clear hum0
  induction k with
  | zero =>
    intro _
    simp
  | succ k ih =>
    intro hmv
    have e : u + ((k + 1 : ℕ) : ℤ) = (u + k) + 1 := by push_cast; ring
    rw [e] at hmv ⊢
    generalize hmdef : u + (k : ℤ) = m at ih hmv ⊢
    have hum : u ≤ m := by omega
    have ih := ih (by omega)
    have hm := hΔ m hum (by omega)
    have hm1 := hΔ (m + 1) (by omega) hmv
    have hmo := hmono m hum hmv
    have h2 : m + 1 + 1 = m + 2 := by ring
    rw [h2] at hm1 ⊢
    set d0 := x (m + 1) - x m with hd0
    set d1 := x (m + 2) - x (m + 1) with hd1
    have hmul := kl_c_mul (θ := d1) (by linarith) (by linarith)
    have hE : eC (x (m + 2)) = eC (x (m + 1)) * eC d1 := by
      rw [← eC_add]; congr 1; rw [hd1]; ring
    have hsum : ∑ n ∈ Finset.Icc u (m + 1), eC (x n) =
        ∑ n ∈ Finset.Icc u m, eC (x n) + eC (x (m + 1)) := by
      have : Finset.Icc u (m + 1) = insert (m + 1) (Finset.Icc u m) := by
        ext n; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
      rw [this, Finset.sum_insert (by simp), add_comm]
    have hdiff : (∑ n ∈ Finset.Icc u (m + 1), eC (x n) + kl_c d1 * eC (x (m + 2))) -
        (eC (x u) + kl_c (x (u + 1) - x u) * eC (x (u + 1))) =
        ((∑ n ∈ Finset.Icc u m, eC (x n) + kl_c d0 * eC (x (m + 1))) -
          (eC (x u) + kl_c (x (u + 1) - x u) * eC (x (u + 1)))) +
        eC (x (m + 1)) * (kl_c d1 - kl_c d0) := by
      rw [hsum, hE]
      have : kl_c d1 * (eC (x (m + 1)) * eC d1) = kl_c d1 * eC (x (m + 1)) -
          eC (x (m + 1)) := by
        linear_combination (-eC (x (m + 1))) * hmul
      rw [this]; ring
    rw [hdiff]
    have hn : ‖eC (x (m + 1)) * (kl_c d1 - kl_c d0)‖ = (kl_c d0).im - (kl_c d1).im := by
      rw [norm_mul, norm_eC, one_mul]
      have hre : (kl_c d1 - kl_c d0).re = 0 := by simp [kl_c]
      have him : (kl_c d1 - kl_c d0).im = (kl_c d1).im - (kl_c d0).im := rfl
      have hle := kl_im_anti (a := d0) (b := d1) (by linarith) hmo (by linarith)
      have : kl_c d1 - kl_c d0 = ((kl_c d1).im - (kl_c d0).im : ℝ) * Complex.I := by
        apply Complex.ext <;> simp [hre, him]
      rw [this, norm_mul, Complex.norm_I, mul_one, Complex.norm_real,
        Real.norm_eq_abs, abs_of_nonpos (by linarith)]
      ring
    calc _ ≤ ‖(∑ n ∈ Finset.Icc u m, eC (x n) + kl_c d0 * eC (x (m + 1))) -
          (eC (x u) + kl_c (x (u + 1) - x u) * eC (x (u + 1)))‖ +
          ‖eC (x (m + 1)) * (kl_c d1 - kl_c d0)‖ := norm_add_le _ _
      _ ≤ _ := by rw [hn]; linarith

/-- Kusmin–Landau: phases with increments in `[δ, 1-δ]` increasing in `n`. -/
theorem kusmin_landau (x : ℤ → ℝ) (u v : ℤ) {δ : ℝ} (hδ : 0 < δ) (hδ2 : δ ≤ 1 / 2)
    (hΔ : ∀ n : ℤ, u ≤ n → n < v → δ ≤ x (n + 1) - x n ∧ x (n + 1) - x n ≤ 1 - δ)
    (hmono : ∀ n : ℤ, u ≤ n → n + 1 < v → x (n + 1) - x n ≤ x (n + 2) - x (n + 1)) :
    ‖∑ n ∈ Finset.Icc u v, eC (x n)‖ ≤ 4 / δ := by
  have hinv : 2 ≤ 1 / δ := by
    rw [le_div_iff₀ hδ]; linarith
  have h4 : 1 / (4 * δ) = (1 / δ) / 4 := by field_simp
  have h4' : 4 / δ = 4 * (1 / δ) := by ring
  rcases lt_or_ge u v with huv | huv
  · have key := kl_tele x u v hδ hΔ hmono (v - 1) (by omega) (by omega)
    have e1 : v - 1 + 1 = v := by ring
    rw [e1] at key
    have hu := hΔ u le_rfl huv
    have hv := hΔ (v - 1) (by omega) (by omega)
    rw [e1] at hv
    set cu := kl_c (x (u + 1) - x u) with hcu
    set cv := kl_c (x v - x (v - 1)) with hcv
    have hnu := kl_norm_le hδ hu.1 hu.2
    have hnv := kl_norm_le hδ hv.1 hv.2
    have hiu := kl_im_abs_le hδ hu.1 hu.2
    have hiv := kl_im_abs_le hδ hv.1 hv.2
    have hsplit : ∑ n ∈ Finset.Icc u v, eC (x n) =
        ((∑ n ∈ Finset.Icc u (v - 1), eC (x n) + cv * eC (x v)) -
          (eC (x u) + cu * eC (x (u + 1)))) + (eC (x u) + cu * eC (x (u + 1))) +
        (eC (x v) - cv * eC (x v)) := by
      have : Finset.Icc u v = insert v (Finset.Icc u (v - 1)) := by
        ext n; simp only [Finset.mem_Icc, Finset.mem_insert]; omega
      rw [this, Finset.sum_insert (by simp)]; ring
    have hAu : ‖eC (x u) + cu * eC (x (u + 1))‖ ≤ 1 + (1 / 2 + 1 / (4 * δ)) := by
      refine (norm_add_le _ _).trans ?_
      rw [norm_eC, norm_mul, norm_eC, mul_one]; linarith
    have hEv : ‖eC (x v) - cv * eC (x v)‖ ≤ 1 + (1 / 2 + 1 / (4 * δ)) := by
      refine (norm_sub_le _ _).trans ?_
      rw [norm_eC, norm_mul, norm_eC, mul_one]; linarith
    have himd : cu.im - cv.im ≤ 2 * (1 / (4 * δ)) := by
      have a1 := (abs_le.mp hiu).2
      have a2 := (abs_le.mp hiv).1
      linarith
    rw [hsplit]
    refine (norm_add_le _ _).trans ((add_le_add (norm_add_le _ _) hEv).trans ?_)
    have := key.trans himd
    rw [h4, h4'] at *
    linarith
  · rcases eq_or_lt_of_le huv with h | h
    · subst h
      simp only [Finset.Icc_self, Finset.sum_singleton, norm_eC]
      linarith
    · have : Finset.Icc u v = ∅ := by
        ext n; simp only [Finset.mem_Icc, Finset.notMem_empty, iff_false]; omega
      rw [this]; simp only [Finset.sum_empty, norm_zero]
      linarith

/-- Indicator-truncated exponential `n ↦ e(x n) 1_{[p,q]}(n)`. -/
noncomputable def weyl_b (x : ℤ → ℝ) (p q n : ℤ) : ℂ :=
  if n ∈ Finset.Icc p q then eC (x n) else 0

/-- Window sums `∑_{r<H} b(m + r)`. -/
noncomputable def weyl_B (x : ℤ → ℝ) (p q : ℤ) (H : ℕ) (m : ℤ) : ℂ :=
  ∑ r ∈ Finset.range H, weyl_b x p q (m + r)

/-- The differenced sum with shift `h`. -/
noncomputable def weyl_C (x : ℤ → ℝ) (p q : ℤ) (h : ℕ) : ℂ :=
  ∑ n ∈ Finset.Icc p (q - (h : ℤ)), eC (x (n + (h : ℤ)) - x n)

theorem weyl_shift_sum (F : ℤ → ℂ) (s : Finset ℤ) (a b c : ℤ)
    (hs : s ⊆ Finset.Icc (a + c) (b + c)) (hF : ∀ j, j ∉ s → F j = 0) :
    ∑ m ∈ Finset.Icc a b, F (m + c) = ∑ j ∈ s, F j := by
  have h1 : ∑ m ∈ Finset.Icc a b, F (m + c) = ∑ j ∈ Finset.Icc (a + c) (b + c), F j := by
    rw [← Finset.map_add_right_Icc, Finset.sum_map]
    rfl
  rw [h1]
  exact (Finset.sum_subset hs (fun j _ hj => hF j hj)).symm

theorem weyl_S (x : ℤ → ℝ) (p q : ℤ) (H r : ℕ) (hr : r < H) :
    ∑ m ∈ Finset.Icc (p - H + 1) q, weyl_b x p q (m + r) =
      ∑ n ∈ Finset.Icc p q, eC (x n) := by
  have key := weyl_shift_sum (weyl_b x p q) (Finset.Icc p q) (p - H + 1) q r
    (by intro j hj; simp only [Finset.mem_Icc] at hj ⊢; omega)
    (by intro j hj; simp only [weyl_b, hj, ↓reduceIte])
  rw [key]
  exact Finset.sum_congr rfl fun j hj => by simp only [weyl_b, hj, ↓reduceIte]

theorem weyl_D (x : ℤ → ℝ) (p q : ℤ) (H r h : ℕ) (hr : r + h < H) :
    ∑ m ∈ Finset.Icc (p - H + 1) q, weyl_b x p q (m + ((r + h : ℕ) : ℤ)) *
        (starRingEnd ℂ) (weyl_b x p q (m + (r : ℤ))) = weyl_C x p q h := by
  have key := weyl_shift_sum
    (fun j => weyl_b x p q (j + h) * (starRingEnd ℂ) (weyl_b x p q j))
    (Finset.Icc p (q - h)) (p - H + 1) q r
    (by intro j hj; simp only [Finset.mem_Icc] at hj ⊢; omega)
    (by
      intro j hj
      unfold weyl_b
      by_cases hjI : j ∈ Finset.Icc p q
      · have : j + h ∉ Finset.Icc p q := by
          simp only [Finset.mem_Icc] at hjI hj ⊢; omega
        simp only [this, ↓reduceIte, zero_mul]
      · simp only [hjI, ↓reduceIte, map_zero, mul_zero])
  beta_reduce at key
  have e1 : ∀ m : ℤ, m + ((r + h : ℕ) : ℤ) = (m + r) + h := by intro m; push_cast; ring
  simp only [e1]
  rw [key, weyl_C]
  refine Finset.sum_congr rfl fun j hj => ?_
  simp only [Finset.mem_Icc] at hj
  have h1 : j ∈ Finset.Icc p q := by simp only [Finset.mem_Icc]; omega
  have h2 : j + h ∈ Finset.Icc p q := by simp only [Finset.mem_Icc]; omega
  simp only [weyl_b, h1, h2, ↓reduceIte, eC_sub]

theorem weyl_Dnorm (x : ℤ → ℝ) (p q : ℤ) (H r r' : ℕ) (hr : r < H) (hr' : r' < H) :
    ‖∑ m ∈ Finset.Icc (p - H + 1) q, weyl_b x p q (m + r) *
        (starRingEnd ℂ) (weyl_b x p q (m + r'))‖ =
      ‖weyl_C x p q (if r' ≤ r then r - r' else r' - r)‖ := by
  by_cases h : r' ≤ r
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [h, ↓reduceIte, Nat.add_sub_cancel_left]
    rw [weyl_D x p q H r' d hr]
  · simp only [h, ↓reduceIte]
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (le_of_not_ge h)
    rw [Nat.add_sub_cancel_left]
    have hc : ∑ m ∈ Finset.Icc (p - H + 1) q, weyl_b x p q (m + r) *
        (starRingEnd ℂ) (weyl_b x p q (m + ((r + d : ℕ) : ℤ))) =
        (starRingEnd ℂ) (∑ m ∈ Finset.Icc (p - H + 1) q,
          weyl_b x p q (m + ((r + d : ℕ) : ℤ)) *
            (starRingEnd ℂ) (weyl_b x p q (m + (r : ℤ)))) := by
      rw [map_sum]
      refine Finset.sum_congr rfl fun m _ => ?_
      rw [map_mul, Complex.conj_conj, mul_comm]
    rw [hc, weyl_D x p q H r d hr', Complex.norm_conj]

theorem weyl_row (g : ℕ → ℝ) (hg : ∀ h, 0 ≤ g h) (H r : ℕ) (hr : r < H) :
    ∑ r' ∈ Finset.range H, (if r' ≤ r then g (r - r') else g (r' - r)) ≤
      g 0 + 2 * ∑ h ∈ Finset.Ico 1 H, g h := by
  rw [Finset.sum_ite]
  have hrange : ∑ h ∈ Finset.range H, g h = g 0 + ∑ h ∈ Finset.Ico 1 H, g h := by
    rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot (by omega)]
  have h1 : ∑ r' ∈ (Finset.range H).filter (· ≤ r), g (r - r') ≤
      g 0 + ∑ h ∈ Finset.Ico 1 H, g h := by
    have hinj : Set.InjOn (fun r' => r - r') ((Finset.range H).filter (· ≤ r) : Finset ℕ) := by
      intro a ha b hb hab
      simp only [Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq] at ha hb hab
      omega
    rw [← hrange, ← Finset.sum_image hinj]
    refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun i _ _ => hg i)
    intro i hi
    simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_range] at hi ⊢
    omega
  have h2 : ∑ r' ∈ (Finset.range H).filter (fun r' => ¬ r' ≤ r), g (r' - r) ≤
      ∑ h ∈ Finset.Ico 1 H, g h := by
    have hinj : Set.InjOn (fun r' => r' - r)
        ((Finset.range H).filter (fun r' => ¬ r' ≤ r) : Finset ℕ) := by
      intro a ha b hb hab
      simp only [Finset.coe_filter, Finset.mem_range, Set.mem_ofPred_eq] at ha hb hab
      omega
    rw [← Finset.sum_image hinj]
    refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun i _ _ => hg i)
    intro i hi
    simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_range, Finset.mem_Ico] at hi ⊢
    omega
  linarith

set_option maxHeartbeats 800000 in
/-- Weyl–van der Corput differencing inequality. -/
theorem weyl_sq (x : ℤ → ℝ) (p q : ℤ) (N : ℝ) (H : ℕ) (hH : 1 ≤ H)
    (hN : ((Finset.Icc p q).card : ℝ) ≤ N) :
    ‖∑ n ∈ Finset.Icc p q, eC (x n)‖ ^ 2 ≤
      (1 + N / H) * (N + 2 * ∑ h ∈ Finset.Ico 1 H,
        ‖∑ n ∈ Finset.Icc p (q - (h : ℤ)), eC (x (n + (h : ℤ)) - x n)‖) := by
  have hHpos : (0 : ℝ) < H := by exact_mod_cast hH
  have hSB : (H : ℂ) * ∑ n ∈ Finset.Icc p q, eC (x n) =
      ∑ m ∈ Finset.Icc (p - H + 1) q, weyl_B x p q H m := by
    unfold weyl_B
    rw [Finset.sum_comm,
      Finset.sum_congr rfl (fun r hr => weyl_S x p q H r (Finset.mem_range.1 hr))]
    simp
  -- Cauchy–Schwarz
  have hCS : (H : ℝ) ^ 2 * ‖∑ n ∈ Finset.Icc p q, eC (x n)‖ ^ 2 ≤
      ((Finset.Icc (p - H + 1) q).card : ℝ) *
        ∑ m ∈ Finset.Icc (p - H + 1) q, ‖weyl_B x p q H m‖ ^ 2 := by
    have h1 : (H : ℝ) * ‖∑ n ∈ Finset.Icc p q, eC (x n)‖ ≤
        ∑ m ∈ Finset.Icc (p - H + 1) q, ‖weyl_B x p q H m‖ := by
      have := congrArg norm hSB
      rw [norm_mul, Complex.norm_natCast] at this
      rw [this]
      exact norm_sum_le _ _
    calc (H : ℝ) ^ 2 * ‖∑ n ∈ Finset.Icc p q, eC (x n)‖ ^ 2
        = ((H : ℝ) * ‖∑ n ∈ Finset.Icc p q, eC (x n)‖) ^ 2 := by ring
      _ ≤ (∑ m ∈ Finset.Icc (p - H + 1) q, ‖weyl_B x p q H m‖) ^ 2 := by
        gcongr
      _ ≤ _ := sq_sum_le_card_mul_sum_sq
  -- Expansion of the sum of squares
  have hT : (((∑ m ∈ Finset.Icc (p - H + 1) q, ‖weyl_B x p q H m‖ ^ 2 : ℝ)) : ℂ) =
      ∑ r ∈ Finset.range H, ∑ r' ∈ Finset.range H, ∑ m ∈ Finset.Icc (p - H + 1) q,
        weyl_b x p q (m + r) * (starRingEnd ℂ) (weyl_b x p q (m + r')) := by
    push_cast
    have hm : ∀ m : ℤ, ((‖weyl_B x p q H m‖ : ℝ) : ℂ) ^ 2 =
        ∑ r ∈ Finset.range H, ∑ r' ∈ Finset.range H,
          weyl_b x p q (m + r) * (starRingEnd ℂ) (weyl_b x p q (m + r')) := by
      intro m
      rw [← Complex.mul_conj']
      simp only [weyl_B, map_sum, Finset.sum_mul_sum]
    rw [Finset.sum_congr rfl (fun m _ => hm m), Finset.sum_comm]
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [Finset.sum_comm]
  have hTle : ∑ m ∈ Finset.Icc (p - H + 1) q, ‖weyl_B x p q H m‖ ^ 2 ≤
      H * (‖weyl_C x p q 0‖ + 2 * ∑ h ∈ Finset.Ico 1 H, ‖weyl_C x p q h‖) := by
    have hnn : 0 ≤ ∑ m ∈ Finset.Icc (p - H + 1) q, ‖weyl_B x p q H m‖ ^ 2 :=
      Finset.sum_nonneg fun m _ => by positivity
    have h1 : ∑ m ∈ Finset.Icc (p - H + 1) q, ‖weyl_B x p q H m‖ ^ 2 =
        ‖∑ r ∈ Finset.range H, ∑ r' ∈ Finset.range H, ∑ m ∈ Finset.Icc (p - H + 1) q,
          weyl_b x p q (m + r) * (starRingEnd ℂ) (weyl_b x p q (m + r'))‖ := by
      rw [← hT, Complex.norm_real, Real.norm_of_nonneg hnn]
    rw [h1]
    calc _ ≤ ∑ r ∈ Finset.range H, ‖∑ r' ∈ Finset.range H, ∑ m ∈ Finset.Icc (p - H + 1) q,
          weyl_b x p q (m + r) * (starRingEnd ℂ) (weyl_b x p q (m + r'))‖ := norm_sum_le _ _
      _ ≤ ∑ r ∈ Finset.range H, ∑ r' ∈ Finset.range H, ‖∑ m ∈ Finset.Icc (p - H + 1) q,
          weyl_b x p q (m + r) * (starRingEnd ℂ) (weyl_b x p q (m + r'))‖ :=
        Finset.sum_le_sum fun r _ => norm_sum_le _ _
      _ = ∑ r ∈ Finset.range H, ∑ r' ∈ Finset.range H,
          (if r' ≤ r then ‖weyl_C x p q (r - r')‖ else ‖weyl_C x p q (r' - r)‖) := by
        refine Finset.sum_congr rfl fun r hr => Finset.sum_congr rfl fun r' hr' => ?_
        rw [weyl_Dnorm x p q H r r' (Finset.mem_range.1 hr) (Finset.mem_range.1 hr')]
        split_ifs <;> rfl
      _ ≤ ∑ _r ∈ Finset.range H,
          (‖weyl_C x p q 0‖ + 2 * ∑ h ∈ Finset.Ico 1 H, ‖weyl_C x p q h‖) :=
        Finset.sum_le_sum fun r hr =>
          weyl_row (fun h => ‖weyl_C x p q h‖) (fun h => norm_nonneg _) H r
            (Finset.mem_range.1 hr)
      _ = _ := by rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hC0 : ‖weyl_C x p q 0‖ ≤ N := by
    have : ‖weyl_C x p q 0‖ = ((Finset.Icc p q).card : ℝ) := by
      have h0 : weyl_C x p q 0 = ((Finset.Icc p q).card : ℂ) := by
        have : eC 0 = 1 := by simpa using eC_intCast 0
        simp [weyl_C, this]
      rw [h0, Complex.norm_natCast]
    rw [this]; exact hN
  have hK : ((Finset.Icc (p - H + 1) q).card : ℝ) ≤ N + H := by
    have hk : (Finset.Icc (p - H + 1) q).card ≤ (Finset.Icc p q).card + H := by
      simp only [Int.card_Icc]; omega
    have : ((Finset.Icc (p - H + 1) q).card : ℝ) ≤ (Finset.Icc p q).card + H := by
      exact_mod_cast hk
    linarith
  have hSig : 0 ≤ ∑ h ∈ Finset.Ico 1 H, ‖weyl_C x p q h‖ :=
    Finset.sum_nonneg fun h _ => norm_nonneg _
  have hN0 : 0 ≤ N := le_trans (Nat.cast_nonneg _) hN
  have hA : 0 ≤ ‖weyl_C x p q 0‖ + 2 * ∑ h ∈ Finset.Ico 1 H, ‖weyl_C x p q h‖ :=
    add_nonneg (norm_nonneg _) (mul_nonneg (by norm_num) hSig)
  have hmain : (H : ℝ) * ‖∑ n ∈ Finset.Icc p q, eC (x n)‖ ^ 2 ≤
      (N + H) * (N + 2 * ∑ h ∈ Finset.Ico 1 H, ‖weyl_C x p q h‖) := by
    have h2 : (H : ℝ) * ((H : ℝ) * ‖∑ n ∈ Finset.Icc p q, eC (x n)‖ ^ 2) ≤
        (H : ℝ) * (((Finset.Icc (p - H + 1) q).card : ℝ) *
          (‖weyl_C x p q 0‖ + 2 * ∑ h ∈ Finset.Ico 1 H, ‖weyl_C x p q h‖)) := by
      calc _ = (H : ℝ) ^ 2 * ‖∑ n ∈ Finset.Icc p q, eC (x n)‖ ^ 2 := by ring
        _ ≤ _ := hCS
        _ ≤ ((Finset.Icc (p - H + 1) q).card : ℝ) *
            (H * (‖weyl_C x p q 0‖ + 2 * ∑ h ∈ Finset.Ico 1 H, ‖weyl_C x p q h‖)) := by
          exact mul_le_mul_of_nonneg_left hTle (Nat.cast_nonneg _)
        _ = _ := by ring
    have h3 := le_of_mul_le_mul_left h2 hHpos
    refine h3.trans ?_
    exact mul_le_mul hK (add_le_add hC0 le_rfl) hA (add_nonneg hN0 hHpos.le)
  have hfin : 1 + N / H = (N + H) / H := by field_simp; ring
  rw [hfin, div_mul_eq_mul_div, le_div_iff₀ hHpos]
  unfold weyl_C at hmain
  rw [mul_comm _ (H : ℝ)]
  exact hmain

theorem base_mvt (f f' : ℝ → ℝ) (a b m M : ℝ) (hab : a ≤ b)
    (hd : ∀ t ∈ Set.Icc a b, HasDerivAt f (f' t) t)
    (h : ∀ t ∈ Set.Icc a b, m ≤ f' t ∧ f' t ≤ M) :
    m * (b - a) ≤ f b - f a ∧ f b - f a ≤ M * (b - a) := by
  rcases hab.eq_or_lt with rfl | hlt
  · simp
  · obtain ⟨c, hc, hc'⟩ := exists_hasDerivAt_eq_slope f f' hlt
      (fun t ht => (hd t ht).continuousAt.continuousWithinAt)
      (fun t ht => hd t (Set.Ioo_subset_Icc_self ht))
    have hpos : 0 < b - a := sub_pos.2 hlt
    have hcm := h c (Set.Ioo_subset_Icc_self hc)
    rw [eq_div_iff hpos.ne'] at hc'
    constructor <;> nlinarith [hcm.1, hcm.2]

theorem base_fiber_bound (S : Finset ℤ) (F : ℤ → ℂ) (key : ℤ → ℤ) (a b : ℤ) (c : ℝ)
    (hmaps : ∀ n ∈ S, key n ∈ Finset.Icc a b)
    (hc : ∀ m : ℤ, ‖∑ n ∈ S with key n = m, F n‖ ≤ c) :
    ‖∑ n ∈ S, F n‖ ≤ ((Finset.Icc a b).card : ℝ) * c := by
  rw [← Finset.sum_fiberwise_of_maps_to hmaps F]
  refine (norm_sum_le _ _).trans ?_
  calc _ ≤ ∑ _m ∈ Finset.Icc a b, c := Finset.sum_le_sum fun m _ => hc m
    _ = _ := by simp

theorem base_card_Icc (a b : ℤ) (h : a ≤ b) :
    ((Finset.Icc a b).card : ℝ) = (b : ℝ) + 1 - a := by
  rw [Int.card_Icc]
  have h1 : (((b + 1 - a).toNat : ℕ) : ℤ) = b + 1 - a := Int.toNat_of_nonneg (by omega)
  have h2 := congrArg (Int.cast : ℤ → ℝ) h1
  push_cast at h2
  linarith

theorem base_good_fiber (G Y : ℤ → ℝ) (p q : ℤ) (δ : ℝ) (hδ : 0 < δ) (hδ2 : δ ≤ 1 / 2)
    (hY : ∀ s t : ℤ, p ≤ s → s ≤ t → t ≤ q → Y s ≤ Y t)
    (hG : ∀ n : ℤ, p ≤ n → n + 1 ≤ q → Y n ≤ G (n + 1) - G n ∧ G (n + 1) - G n ≤ Y (n + 1))
    (m : ℤ) :
    ‖∑ n ∈ ((Finset.Icc p q).filter (fun n => ¬ |Y n - round (Y n)| < δ)).filter
      (fun n => ⌊Y n⌋ = m), eC (G n)‖ ≤ 4 / δ := by
  obtain ⟨F, hF⟩ : ∃ F, F = ((Finset.Icc p q).filter
      (fun n => ¬ |Y n - round (Y n)| < δ)).filter (fun n => ⌊Y n⌋ = m) := ⟨_, rfl⟩
  rw [← hF]
  have hmem : ∀ n, n ∈ F →
      (p ≤ n ∧ n ≤ q) ∧ ⌊Y n⌋ = m ∧ δ ≤ Y n - m ∧ Y n - m ≤ 1 - δ := by
    intro n hn
    rw [hF] at hn
    simp only [Finset.mem_filter, Finset.mem_Icc, not_lt] at hn
    obtain ⟨⟨hpq, hδn⟩, hfl⟩ := hn
    have h1 := hδn.trans (round_le (Y n) m)
    have h2 := hδn.trans (round_le (Y n) (m + 1))
    have f1 : (m : ℝ) ≤ Y n := by rw [← hfl]; exact Int.floor_le _
    have f2 : Y n < m + 1 := by rw [← hfl]; exact Int.lt_floor_add_one _
    rw [abs_of_nonneg (by linarith)] at h1
    rw [abs_of_neg (by push_cast; linarith)] at h2
    push_cast at h2
    exact ⟨hpq, hfl, by linarith, by linarith⟩
  by_cases hne : F.Nonempty
  · obtain ⟨u, hu, hule⟩ : ∃ u ∈ F, ∀ n ∈ F, u ≤ n :=
      ⟨F.min' hne, Finset.min'_mem F hne, fun n hn => Finset.min'_le F n hn⟩
    obtain ⟨v, hv, hvle⟩ : ∃ v ∈ F, ∀ n ∈ F, n ≤ v :=
      ⟨F.max' hne, Finset.max'_mem F hne, fun n hn => Finset.le_max' F n hn⟩
    obtain ⟨hup, hfu, hu1, hu2⟩ := hmem _ hu
    obtain ⟨hvp, hfv, hv1, hv2⟩ := hmem _ hv
    have hconv : ∀ n, u ≤ n → n ≤ v → n ∈ F := by
      intro n h1 h2
      have hYu := hY _ _ hup.1 h1 (h2.trans hvp.2)
      have hYv := hY _ _ (hup.1.trans h1) h2 hvp.2
      have hfn : ⌊Y n⌋ = m := by
        have a1 := Int.floor_mono hYu
        have a2 := Int.floor_mono hYv
        omega
      have hall : ∀ k : ℤ, δ ≤ |Y n - k| := by
        intro k
        rcases le_or_gt k m with hk | hk
        · have : (k : ℝ) ≤ m := by exact_mod_cast hk
          rw [abs_of_nonneg (by linarith)]; linarith
        · have h3 : m + 1 ≤ k := hk
          have : (m : ℝ) + 1 ≤ k := by exact_mod_cast h3
          rw [abs_of_nonpos (by linarith)]; linarith
      rw [hF]
      simp only [Finset.mem_filter, Finset.mem_Icc, not_lt]
      exact ⟨⟨⟨hup.1.trans h1, h2.trans hvp.2⟩, hall _⟩, hfn⟩
    have hFeq : F = Finset.Icc u v := by
      ext n
      constructor
      · intro hn; exact Finset.mem_Icc.2 ⟨hule n hn, hvle n hn⟩
      · intro hn; exact hconv n (Finset.mem_Icc.1 hn).1 (Finset.mem_Icc.1 hn).2
    rw [hFeq]
    have hKL := kusmin_landau (fun n : ℤ => G n - ((m * n : ℤ) : ℝ)) u v hδ hδ2 ?_ ?_
    · have hs : ∑ n ∈ Finset.Icc u v, eC (G n - ((m * n : ℤ) : ℝ)) =
          ∑ n ∈ Finset.Icc u v, eC (G n) :=
        Finset.sum_congr rfl fun n _ => eC_sub_intCast _ _
      rwa [hs] at hKL
    · intro n h1 h2
      have hn := hconv n h1 h2.le
      have hn1 := hconv (n + 1) (by omega) (by omega)
      obtain ⟨⟨hpn, hnq⟩, _, hn_a, _⟩ := hmem n hn
      obtain ⟨⟨_, hn1q⟩, _, _, hn1_b⟩ := hmem (n + 1) hn1
      have := hG n hpn hn1q
      push_cast
      constructor <;> linarith [this.1, this.2]
    · intro n h1 h2
      have hn := hconv n h1 (by omega)
      have hn1 := hconv (n + 1) (by omega) (by omega)
      have hn2 := hconv (n + 2) (by omega) (by omega)
      obtain ⟨⟨hpn, hnq⟩, _⟩ := hmem n hn
      obtain ⟨⟨hpn1, hn1q⟩, _⟩ := hmem (n + 1) hn1
      obtain ⟨⟨_, hn2q⟩, _⟩ := hmem (n + 2) hn2
      have e1 := hG n hpn hn1q
      have e2 := hG (n + 1) hpn1 (by omega)
      have e : n + 1 + 1 = n + 2 := by ring
      rw [e] at e2
      push_cast
      linarith [e1.1, e1.2, e2.1, e2.2]
  · rw [Finset.not_nonempty_iff_eq_empty.1 hne]
    simp only [Finset.sum_empty, norm_zero]
    positivity

theorem base_bad_fiber (Y : ℤ → ℝ) (p q : ℤ) (l δ : ℝ) (hl : 0 < l) (hδ : 0 < δ)
    (hY : ∀ s t : ℤ, p ≤ s → s ≤ t → t ≤ q → l * (t - s) ≤ Y t - Y s) (m : ℤ) :
    ((((Finset.Icc p q).filter (fun n => |Y n - round (Y n)| < δ)).filter
      (fun n => round (Y n) = m)).card : ℝ) ≤ 2 * δ / l + 1 := by
  obtain ⟨B, hB⟩ : ∃ B, B = ((Finset.Icc p q).filter
      (fun n => |Y n - round (Y n)| < δ)).filter (fun n => round (Y n) = m) := ⟨_, rfl⟩
  rw [← hB]
  have hmem : ∀ n, n ∈ B → (p ≤ n ∧ n ≤ q) ∧ |Y n - m| < δ := by
    intro n hn
    rw [hB] at hn
    simp only [Finset.mem_filter, Finset.mem_Icc] at hn
    obtain ⟨⟨hpq, hlt⟩, hm⟩ := hn
    rw [hm] at hlt
    exact ⟨hpq, hlt⟩
  by_cases hne : B.Nonempty
  · obtain ⟨u, hu, hule⟩ : ∃ u ∈ B, ∀ n ∈ B, u ≤ n :=
      ⟨B.min' hne, Finset.min'_mem B hne, fun n hn => Finset.min'_le B n hn⟩
    obtain ⟨v, hv, hvle⟩ : ∃ v ∈ B, ∀ n ∈ B, n ≤ v :=
      ⟨B.max' hne, Finset.max'_mem B hne, fun n hn => Finset.le_max' B n hn⟩
    have huv : u ≤ v := hule v hv
    have hsub : B ⊆ Finset.Icc u v := fun n hn =>
      Finset.mem_Icc.2 ⟨hule n hn, hvle n hn⟩
    have hcard : (B.card : ℝ) ≤ (v : ℝ) + 1 - u := by
      rw [← base_card_Icc u v huv]
      exact_mod_cast Finset.card_le_card hsub
    obtain ⟨⟨hpu, huq⟩, hYu⟩ := hmem u hu
    obtain ⟨⟨hpv, hvq⟩, hYv⟩ := hmem v hv
    have h1 := hY u v hpu huv hvq
    rw [abs_lt] at hYu hYv
    have h2 : ((v : ℝ) - u) < 2 * δ / l := by
      rw [lt_div_iff₀ hl]
      linarith [hYu.1, hYu.2, hYv.1, hYv.2]
    linarith
  · rw [Finset.not_nonempty_iff_eq_empty.1 hne]
    simp only [Finset.card_empty, Nat.cast_zero]
    positivity

theorem base_core (G Y : ℤ → ℝ) (p q : ℤ) (l β N δ : ℝ) (hl : 0 < l) (hδ : 0 < δ)
    (hδ2 : δ ≤ 1 / 2) (hβ : 1 ≤ β) (hN0 : 0 ≤ N) (hN : (q : ℝ) - p ≤ N)
    (hY : ∀ s t : ℤ, p ≤ s → s ≤ t → t ≤ q →
      l * (t - s) ≤ Y t - Y s ∧ Y t - Y s ≤ β * l * (t - s))
    (hG : ∀ n : ℤ, p ≤ n → n + 1 ≤ q →
      Y n ≤ G (n + 1) - G n ∧ G (n + 1) - G n ≤ Y (n + 1)) :
    ‖∑ n ∈ Finset.Icc p q, eC (G n)‖ ≤ (β * l * N + 2) * (4 / δ + 2 * δ / l + 1) := by
  have hβl : 0 ≤ β * l := mul_nonneg (by linarith) hl.le
  have hT : 0 ≤ β * l * N + 2 := by
    have : 0 ≤ β * l * N := mul_nonneg hβl hN0
    linarith
  have hF : 0 ≤ 4 / δ + 2 * δ / l + 1 := by positivity
  rcases lt_or_ge q p with hpq | hpq
  · rw [Finset.Icc_eq_empty (not_le.2 hpq)]
    simp only [Finset.sum_empty, norm_zero]
    exact mul_nonneg hT hF
  have hmono : ∀ s t : ℤ, p ≤ s → s ≤ t → t ≤ q → Y s ≤ Y t := by
    intro s t h1 h2 h3
    have h4 := (hY s t h1 h2 h3).1
    have h5 : (s : ℝ) ≤ t := by exact_mod_cast h2
    nlinarith [mul_nonneg hl.le (sub_nonneg.2 h5)]
  have hYb : Y q - Y p ≤ β * l * N := by
    have h1 := (hY p q le_rfl hpq le_rfl).2
    nlinarith [mul_le_mul_of_nonneg_left hN hβl]
  rw [← Finset.sum_filter_add_sum_filter_not (Finset.Icc p q)
    (fun n => |Y n - round (Y n)| < δ) (fun n => eC (G n))]
  have hgood : ‖∑ n ∈ (Finset.Icc p q).filter (fun n => ¬ |Y n - round (Y n)| < δ),
      eC (G n)‖ ≤ (β * l * N + 2) * (4 / δ) := by
    refine (base_fiber_bound _ _ (fun n => ⌊Y n⌋) ⌊Y p⌋ ⌊Y q⌋ (4 / δ) ?_
      (base_good_fiber G Y p q δ hδ hδ2 hmono hG)).trans ?_
    · intro n hn
      simp only [Finset.mem_filter, Finset.mem_Icc] at hn ⊢
      exact ⟨Int.floor_mono (hmono _ _ le_rfl hn.1.1 hn.1.2),
        Int.floor_mono (hmono _ _ hn.1.1 hn.1.2 le_rfl)⟩
    · refine mul_le_mul_of_nonneg_right ?_ (by positivity)
      have hle : ⌊Y p⌋ ≤ ⌊Y q⌋ := Int.floor_mono (hmono _ _ le_rfl hpq le_rfl)
      rw [base_card_Icc _ _ hle]
      have := Int.floor_le (Y q)
      have := Int.sub_one_lt_floor (Y p)
      linarith
  have hbad : ‖∑ n ∈ (Finset.Icc p q).filter (fun n => |Y n - round (Y n)| < δ),
      eC (G n)‖ ≤ (β * l * N + 2) * (2 * δ / l + 1) := by
    have hrmono : ∀ s t : ℤ, p ≤ s → s ≤ t → t ≤ q → round (Y s) ≤ round (Y t) := by
      intro s t h1 h2 h3
      rw [round_eq, round_eq]
      exact Int.floor_mono (by linarith [hmono s t h1 h2 h3])
    refine (base_fiber_bound _ _ (fun n => round (Y n)) (round (Y p)) (round (Y q))
      (2 * δ / l + 1) ?_ (fun m => ?_)).trans ?_
    · intro n hn
      simp only [Finset.mem_filter, Finset.mem_Icc] at hn ⊢
      exact ⟨hrmono _ _ le_rfl hn.1.1 hn.1.2, hrmono _ _ hn.1.1 hn.1.2 le_rfl⟩
    · refine (norm_sum_le _ _).trans ?_
      simp only [norm_eC, Finset.sum_const, nsmul_eq_mul, mul_one]
      exact base_bad_fiber Y p q l δ hl hδ (fun s t h1 h2 h3 => (hY s t h1 h2 h3).1) m
    · refine mul_le_mul_of_nonneg_right ?_ (by positivity)
      have hle : round (Y p) ≤ round (Y q) := hrmono _ _ le_rfl hpq le_rfl
      rw [base_card_Icc _ _ hle]
      have := round_le_add_half (Y q)
      have := sub_half_lt_round (Y p)
      linarith
  calc _ ≤ _ := norm_add_le _ _
    _ ≤ _ := add_le_add hbad hgood
    _ = _ := by ring

/-- Second-derivative test. -/
theorem vdc_two : VdC 2 (1 / 2) 1 (1 / 2) := by
  refine ⟨14, by norm_num, ?_⟩
  intro N l β p q g hN hl hβ hcard hch
  obtain ⟨g1, hd1, g2, hd2, hg2⟩ := hch
  have hsq : (1 : ℝ) - 1 = 0 := sub_self _
  rw [hsq, Real.rpow_zero, one_mul, Real.rpow_neg hl.le, ← Real.sqrt_eq_rpow]
  obtain ⟨δ, hδdef⟩ : ∃ δ, δ = √l := ⟨_, rfl⟩
  have hδ : 0 < δ := hδdef ▸ Real.sqrt_pos.2 hl
  have hδl : δ ^ 2 = l := by rw [hδdef]; exact Real.sq_sqrt hl.le
  rw [← hδdef]
  have hcardS : ‖∑ n ∈ Finset.Icc p q, eC (g (n : ℝ))‖ ≤ N := by
    refine (norm_sum_le _ _).trans ?_
    simp only [norm_eC, Finset.sum_const, nsmul_eq_mul, mul_one]
    exact hcard
  have hNδ : 0 ≤ N * δ := mul_nonneg (by linarith) hδ.le
  have hδinv : 0 < 1 / δ := by positivity
  have hδinv' : 0 < δ⁻¹ := by positivity
  rcases le_or_gt (1 / 16) l with hl16 | hl16
  · have hδ4 : 1 / 4 ≤ δ := by nlinarith
    have h1 : N ≤ 4 * (N * δ) := by nlinarith
    have h2 : N * δ + δ⁻¹ ≤ β * (N * δ + δ⁻¹) :=
      le_mul_of_one_le_left (by positivity) hβ
    linarith
  · have hδ4 : δ ≤ 1 / 4 := by nlinarith
    have hq : (q : ℝ) - p + 1 ≤ N := by
      refine le_trans ?_ hcard
      rcases le_or_gt p q with h | h
      · rw [base_card_Icc _ _ h]; linarith
      · have : (q : ℝ) + 1 ≤ p := by exact_mod_cast h
        rw [Finset.Icc_eq_empty (not_le.2 h)]
        simp only [Finset.card_empty, Nat.cast_zero]
        linarith
    have hYr : ∀ s t : ℝ, s ∈ Set.Icc (p : ℝ) q → t ∈ Set.Icc (p : ℝ) q → s ≤ t →
        l * (t - s) ≤ g1 t - g1 s ∧ g1 t - g1 s ≤ β * l * (t - s) := by
      intro s t hs ht hst
      have hsub : Set.Icc s t ⊆ Set.Icc (p : ℝ) q := fun x hx =>
        ⟨hs.1.trans hx.1, hx.2.trans ht.2⟩
      exact base_mvt g1 g2 s t l (β * l) hst (fun x hx => hd2 x (hsub hx))
        (fun x hx => hg2 x (hsub hx))
    have hmonoR : ∀ s t : ℝ, s ∈ Set.Icc (p : ℝ) q → t ∈ Set.Icc (p : ℝ) q → s ≤ t →
        g1 s ≤ g1 t := by
      intro s t hs ht hst
      have := (hYr s t hs ht hst).1
      nlinarith [mul_nonneg hl.le (sub_nonneg.2 hst)]
    have hY : ∀ s t : ℤ, p ≤ s → s ≤ t → t ≤ q →
        l * ((t : ℝ) - s) ≤ g1 t - g1 s ∧ g1 t - g1 s ≤ β * l * ((t : ℝ) - s) := by
      intro s t h1 h2 h3
      exact hYr s t ⟨by exact_mod_cast h1, by exact_mod_cast h2.trans h3⟩
        ⟨by exact_mod_cast h1.trans h2, by exact_mod_cast h3⟩ (by exact_mod_cast h2)
    have hG : ∀ n : ℤ, p ≤ n → n + 1 ≤ q →
        g1 (n : ℝ) ≤ g (((n + 1 : ℤ)) : ℝ) - g n ∧
          g (((n + 1 : ℤ)) : ℝ) - g n ≤ g1 (((n + 1 : ℤ)) : ℝ) := by
      intro n h1 h2
      have hn : (n : ℝ) ∈ Set.Icc (p : ℝ) q :=
        ⟨by exact_mod_cast h1, by exact_mod_cast (by omega : n ≤ q)⟩
      have hn1 : ((n + 1 : ℤ) : ℝ) ∈ Set.Icc (p : ℝ) q :=
        ⟨by exact_mod_cast (by omega : p ≤ n + 1), by exact_mod_cast h2⟩
      have hle : (n : ℝ) ≤ ((n + 1 : ℤ) : ℝ) := by exact_mod_cast (by omega : n ≤ n + 1)
      have hsub : Set.Icc (n : ℝ) ((n + 1 : ℤ) : ℝ) ⊆ Set.Icc (p : ℝ) q := fun x hx =>
        ⟨hn.1.trans hx.1, hx.2.trans hn1.2⟩
      have res := base_mvt g g1 n ((n + 1 : ℤ) : ℝ) (g1 n) (g1 ((n + 1 : ℤ) : ℝ)) hle
        (fun x hx => hd1 x (hsub hx))
        (fun x hx => ⟨hmonoR _ _ hn (hsub hx) hx.1, hmonoR _ _ (hsub hx) hn1 hx.2⟩)
      have hc : (((n + 1 : ℤ) : ℝ)) - n = 1 := by push_cast; ring
      rw [hc, mul_one, mul_one] at res
      exact res
    have core := base_core (fun n : ℤ => g (n : ℝ)) (fun n : ℤ => g1 (n : ℝ)) p q l β N δ
      hl hδ (by linarith) hβ (by linarith) (by linarith) hY hG
    refine core.trans ?_
    have hel : 2 * δ / l = 2 / δ := by rw [← hδl]; field_simp
    have hone : 1 ≤ 1 / δ := by rw [le_div_iff₀ hδ]; linarith
    have hF : 4 / δ + 2 * δ / l + 1 ≤ 7 / δ := by
      rw [hel]
      have : 4 / δ + 2 / δ = 6 / δ := by ring
      have h7 : 7 / δ = 6 / δ + 1 / δ := by ring
      linarith
    have hT : 0 ≤ β * l * N + 2 := by
      have : 0 ≤ β * l * N := mul_nonneg (mul_nonneg (by linarith) hl.le) (by linarith)
      linarith
    have h3 : (β * l * N + 2) * (7 / δ) = 7 * (β * N * δ) + 14 * (1 / δ) := by
      rw [← hδl]; field_simp; ring
    have h4 : 0 ≤ β * N * δ := mul_nonneg (mul_nonneg (by linarith) (by linarith)) hδ.le
    have h5 : 1 / δ ≤ β * (1 / δ) := le_mul_of_one_le_left hδinv.le hβ
    calc _ ≤ (β * l * N + 2) * (7 / δ) := mul_le_mul_of_nonneg_left hF hT
      _ = 7 * (β * N * δ) + 14 * (1 / δ) := h3
      _ ≤ _ := by
        rw [one_div]
        rw [one_div] at h5
        nlinarith

/-- Differencing lowers the order of the derivative chain by one. -/
theorem chain_diff : ∀ (k : ℕ) (g : ℝ → ℝ) (p q l β h : ℝ), 0 < h →
    Chain (k + 1) g (Set.Icc p q) l β →
    Chain k (fun t => g (t + h) - g t) (Set.Icc p (q - h)) (h * l) β
  | 0, g, p, q, l, β, h, hh, ⟨g1, hd, hb⟩ => by
    intro t ht
    have hsub : Set.Icc t (t + h) ⊆ Set.Icc p q := fun s hs =>
      ⟨ht.1.trans hs.1, hs.2.trans (by linarith [ht.2])⟩
    obtain ⟨c, hc, hc'⟩ := exists_hasDerivAt_eq_slope g g1 (by linarith : t < t + h)
      (fun s hs => (hd s (hsub hs)).continuousAt.continuousWithinAt)
      (fun s hs => hd s (hsub ⟨hs.1.le, hs.2.le⟩))
    have hcm : c ∈ Set.Icc p q := hsub ⟨hc.1.le, hc.2.le⟩
    have heq : g (t + h) - g t = g1 c * h := by
      rw [hc', show t + h - t = h by ring]
      exact (div_mul_cancel₀ _ hh.ne').symm
    obtain ⟨hb1, hb2⟩ := hb c hcm
    simp only [heq]
    constructor <;> nlinarith
  | k + 1, g, p, q, l, β, h, hh, ⟨g1, hd, hc⟩ =>
    ⟨fun t => g1 (t + h) - g1 t, fun t ht =>
      ((hd (t + h) ⟨by linarith [ht.1], by linarith [ht.2]⟩).comp_add_const t h).sub
        (hd t ⟨ht.1, by linarith [ht.2]⟩),
      chain_diff k g1 p q l β h hh hc⟩

theorem step_sq_rpow {y : ℝ} (hy : 0 ≤ y) (r : ℝ) : (y ^ r) ^ 2 = y ^ (2 * r) := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hy, mul_comm]; norm_num

theorem step_norm_sum_le (p q : ℤ) (N : ℝ) (g : ℝ → ℝ)
    (hcard : ((Finset.Icc p q).card : ℝ) ≤ N) :
    ‖∑ n ∈ Finset.Icc p q, eC (g (n : ℝ))‖ ≤ N :=
  calc _ ≤ ∑ n ∈ Finset.Icc p q, ‖eC (g (n : ℝ))‖ := norm_sum_le _ _
    _ = ((Finset.Icc p q).card : ℝ) := by simp [norm_eC]
    _ ≤ N := hcard

/-- The choice of the shift length in the Weyl step. -/
theorem step_choose {N l a : ℝ} (hN : 1 ≤ N) (hl : 0 < l) (hl1 : l < 1) (ha : 0 < a)
    (ha1 : a ≤ 1) :
    ∃ H : ℕ, 1 ≤ H ∧ (H : ℝ) ≤ 2 * N ∧ N ^ 2 / H ≤ N ^ 2 * l ^ (a / (1 + a)) + N ∧
      ((H : ℝ) * l) ^ a ≤ 2 * l ^ (a / (1 + a)) := by
  have hN0 : 0 < N := by linarith
  have hl0 : 0 ≤ l := hl.le
  set x : ℝ := l ^ (-(a / (1 + a))) with hx
  have hxpos : 0 < x := by positivity
  have hx1 : 1 ≤ x := Real.one_le_rpow_of_pos_of_le_one_of_nonpos hl hl1.le
    (by have : 0 < a / (1 + a) := by positivity
        linarith)
  set m : ℝ := min x N with hm
  have hm1 : 1 ≤ m := le_min hx1 hN
  have hmpos : 0 < m := by linarith
  set H : ℕ := ⌈m⌉₊ with hHdef
  have hmH : m ≤ H := Nat.le_ceil m
  have hHm : (H : ℝ) < m + 1 := Nat.ceil_lt_add_one hmpos.le
  have hH1 : 1 ≤ H := by
    have : (1 : ℝ) ≤ H := hm1.trans hmH
    exact_mod_cast this
  have hHx : (H : ℝ) ≤ 2 * x := by linarith [min_le_left x N]
  have hHN : (H : ℝ) ≤ 2 * N := by linarith [min_le_right x N]
  set u : ℝ := l ^ (a / (1 + a)) with hu
  have hu0 : 0 ≤ u := by positivity
  have hxu : x = u⁻¹ := by rw [hx, hu, Real.rpow_neg hl0]
  refine ⟨H, hH1, hHN, ?_, ?_⟩
  · have h1 : N ^ 2 / H ≤ N ^ 2 / m :=
      div_le_div_of_nonneg_left (by positivity) hmpos hmH
    refine h1.trans ?_
    rcases min_choice x N with h | h
    · rw [hm, h, hxu, div_inv_eq_mul]; linarith
    · rw [hm, h, pow_two, mul_div_assoc, div_self hN0.ne', mul_one]
      have : 0 ≤ N * N * u := by positivity
      linarith
  · have hxl : (x * l) ^ a = u := by
      have h1 : x * l = l ^ (1 / (1 + a)) := by
        have : x * l = l ^ (-(a / (1 + a)) + 1) := by
          rw [Real.rpow_add hl, Real.rpow_one]
        rw [this]
        congr 1
        field_simp
        ring
      rw [h1, ← Real.rpow_mul hl0, hu]
      congr 1
      field_simp
    have h1 : (H : ℝ) * l ≤ 2 * (x * l) :=
      calc (H : ℝ) * l ≤ (2 * x) * l := mul_le_mul_of_nonneg_right hHx hl0
        _ = 2 * (x * l) := by ring
    calc ((H : ℝ) * l) ^ a ≤ (2 * (x * l)) ^ a :=
          Real.rpow_le_rpow (by positivity) h1 ha.le
      _ = 2 ^ a * u := by rw [Real.mul_rpow (by norm_num) (by positivity), hxl]
      _ ≤ 2 * u := by
          refine mul_le_mul_of_nonneg_right ?_ hu0
          calc (2 : ℝ) ^ a ≤ 2 ^ (1 : ℝ) :=
                Real.rpow_le_rpow_of_exponent_le (by norm_num) ha1
            _ = 2 := Real.rpow_one 2

/-- The arithmetic of the Weyl step. -/
theorem step_ineq {s N l β C₀ a b d a' b' d' : ℝ} {H : ℕ} (hC₀ : 1 ≤ C₀)
    (hβ : 1 ≤ β) (hN : 1 ≤ N) (hl : 0 < l) (hl1 : l < 1) (ha : 0 < a)
    (hb1 : b ≤ 1) (hd : 0 < d) (ha' : a' = a / (2 * (1 + a))) (hb' : b' = b / 2)
    (hd' : d' = d / 2) (hH1 : 1 ≤ H) (hHN : (H : ℝ) ≤ 2 * N)
    (hNH : N ^ 2 / H ≤ N ^ 2 * l ^ (a / (1 + a)) + N)
    (hHl : ((H : ℝ) * l) ^ a ≤ 2 * l ^ (a / (1 + a)))
    (hS : s ^ 2 ≤ (1 + N / H) * (N + 2 * (H * (C₀ * β *
      (N * ((H : ℝ) * l) ^ a + N ^ (1 - b) * l ^ (-d)))))) :
    s ≤ 13 * C₀ * β * (N * l ^ a' + N ^ (1 - b') * l ^ (-d')) := by
  have hN0 : 0 < N := by linarith
  have hl0 : 0 ≤ l := hl.le
  have hHpos : (0 : ℝ) < H := by exact_mod_cast hH1
  have hCB1 : 1 ≤ C₀ * β := by nlinarith
  set u : ℝ := l ^ (a / (1 + a)) with hu
  have hu0 : 0 ≤ u := by positivity
  set Y : ℝ := N * ((H : ℝ) * l) ^ a + N ^ (1 - b) * l ^ (-d) with hY
  have hNN : N * N ^ (1 - b) = N ^ (2 - b) := by
    rw [← Real.rpow_one_add' hN0.le (by linarith)]
    congr 1; ring
  set V : ℝ := N ^ (2 - b) * l ^ (-d) with hVdef
  have hl_d : 1 ≤ l ^ (-d) :=
    Real.one_le_rpow_of_pos_of_le_one_of_nonpos hl hl1.le (by linarith)
  have hNV : N ≤ V := by
    have h1 : N ≤ N ^ (2 - b) := by
      calc N = N ^ (1 : ℝ) := (Real.rpow_one N).symm
        _ ≤ N ^ (2 - b) := Real.rpow_le_rpow_of_exponent_le hN (by linarith)
    calc N ≤ N ^ (2 - b) * 1 := by rw [mul_one]; exact h1
      _ ≤ V := mul_le_mul_of_nonneg_left hl_d (by positivity)
  have hV0 : 0 ≤ V := by positivity
  have hYnn : 0 ≤ Y := by positivity
  have hNY : N * Y ≤ 2 * (N ^ 2 * u) + V := by
    have h1 : N * Y = N * (N * ((H : ℝ) * l) ^ a) + N * N ^ (1 - b) * l ^ (-d) := by
      rw [hY]; ring
    rw [h1, hNN, ← hVdef]
    have h2 : N * (N * ((H : ℝ) * l) ^ a) ≤ N * (N * (2 * u)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hHl hN0.le) hN0.le
    have h3 : N * (N * (2 * u)) = 2 * (N ^ 2 * u) := by ring
    linarith
  have hT0 : 0 ≤ C₀ * β * Y := by positivity
  have hmain : s ^ 2 ≤ 13 * (C₀ * β) * (N ^ 2 * u + V) := by
    have e1 : (1 + N / H) * (N + 2 * (H * (C₀ * β * Y))) =
        N + N ^ 2 / H + 2 * H * (C₀ * β * Y) + 2 * N * (C₀ * β * Y) := by
      field_simp
      ring
    have h2 : 2 * (H : ℝ) * (C₀ * β * Y) + 2 * N * (C₀ * β * Y) ≤ 6 * N * (C₀ * β * Y) := by
      have := mul_nonneg (by linarith : 0 ≤ 4 * N - 2 * (H : ℝ)) hT0
      linarith
    have h3 : N * (C₀ * β * Y) ≤ (C₀ * β) * (2 * (N ^ 2 * u) + V) := by
      have : N * (C₀ * β * Y) = (C₀ * β) * (N * Y) := by ring
      rw [this]
      exact mul_le_mul_of_nonneg_left hNY (by positivity)
    have hW1 : 0 ≤ N ^ 2 * u := by positivity
    have h4 := mul_nonneg (sub_nonneg.2 hCB1) hW1
    have h5 := mul_nonneg (sub_nonneg.2 hCB1) hV0
    linarith
  have ha'0 : 0 < a' := by rw [ha']; positivity
  have hA2 : (N * l ^ a') ^ 2 = N ^ 2 * u := by
    rw [mul_pow, step_sq_rpow hl0, hu]
    congr 2
    rw [ha']; field_simp
  have hB2 : (N ^ (1 - b') * l ^ (-d')) ^ 2 = V := by
    rw [mul_pow, step_sq_rpow hN0.le, step_sq_rpow hl0, hVdef]
    congr 2
    · rw [hb']; ring
    · rw [hd']; ring
  rw [← hA2, ← hB2] at hmain
  have hA : 0 ≤ N * l ^ a' := by positivity
  have hB : 0 ≤ N ^ (1 - b') * l ^ (-d') := by positivity
  set A := N * l ^ a'
  set B := N ^ (1 - b') * l ^ (-d')
  have hK : 1 ≤ 13 * (C₀ * β) := by linarith
  have hfin : s ^ 2 ≤ (13 * (C₀ * β) * (A + B)) ^ 2 := by
    refine hmain.trans ?_
    have h1 : A ^ 2 + B ^ 2 ≤ (A + B) ^ 2 := by nlinarith
    have h2 : 13 * (C₀ * β) * (A + B) ^ 2 ≤ (13 * (C₀ * β)) ^ 2 * (A + B) ^ 2 := by
      have h0 : 0 ≤ (A + B) ^ 2 := by positivity
      have := mul_nonneg (mul_nonneg (by linarith : 0 ≤ 13 * (C₀ * β)) (sub_nonneg.2 hK)) h0
      linarith
    calc 13 * (C₀ * β) * (A ^ 2 + B ^ 2) ≤ 13 * (C₀ * β) * (A + B) ^ 2 :=
          mul_le_mul_of_nonneg_left h1 (by linarith)
      _ ≤ (13 * (C₀ * β)) ^ 2 * (A + B) ^ 2 := h2
      _ = _ := by ring
  have hR : 0 ≤ 13 * (C₀ * β) * (A + B) := by positivity
  have := abs_le_of_sq_le_sq' hfin hR
  calc _ ≤ 13 * (C₀ * β) * (A + B) := this.2
    _ = _ := by ring

/-- One Weyl differencing step: the `(k+1)`-th derivative test from the `k`-th. -/
theorem vdc_step {k : ℕ} {a b d a' b' d' : ℝ} (h : VdC k a b d) (ha : 0 < a) (ha1 : a ≤ 1)
    (hb1 : b ≤ 1) (hd : 0 < d)
    (ha' : a' = a / (2 * (1 + a))) (hb' : b' = b / 2) (hd' : d' = d / 2) :
    VdC (k + 1) a' b' d' := by
  obtain ⟨C₀, hC₀, hV⟩ := h
  refine ⟨13 * C₀, by linarith, ?_⟩
  intro N l β p q g hN hl hβ hcard hchain
  have hN0 : 0 < N := by linarith
  have hS0 := step_norm_sum_le p q N g hcard
  have hl0 : 0 ≤ l := hl.le
  have ha'0 : 0 < a' := by rw [ha']; positivity
  by_cases hl1 : 1 ≤ l
  · have hA : 0 ≤ N * l ^ a' := by positivity
    have hB : 0 ≤ N ^ (1 - b') * l ^ (-d') := by positivity
    have : N ≤ N * l ^ a' := by
      have := Real.one_le_rpow hl1 ha'0.le
      nlinarith
    have h1 : N * l ^ a' ≤ 13 * C₀ * β * (N * l ^ a' + N ^ (1 - b') * l ^ (-d')) := by
      have : 1 ≤ 13 * C₀ * β := by nlinarith
      nlinarith
    linarith
  replace hl1 := not_le.1 hl1
  obtain ⟨H, hH1, hHN, hNH, hHl⟩ := step_choose hN hl hl1 ha ha1
  have hHpos : (0 : ℝ) < H := by exact_mod_cast hH1
  -- Weyl differencing
  have hW := weyl_sq (fun n : ℤ => g (n : ℝ)) p q N H hH1 hcard
  set Y : ℝ := N * ((H : ℝ) * l) ^ a + N ^ (1 - b) * l ^ (-d) with hY
  have hterm : ∀ h ∈ Finset.Ico 1 H,
      ‖∑ n ∈ Finset.Icc p (q - (h : ℤ)),
        eC ((fun n : ℤ => g (n : ℝ)) (n + (h : ℤ)) - (fun n : ℤ => g (n : ℝ)) n)‖ ≤
        C₀ * β * Y := by
    intro h hh
    obtain ⟨hh1, hhH⟩ := Finset.mem_Ico.1 hh
    have hhr : (1 : ℝ) ≤ h := by exact_mod_cast hh1
    have hhH' : (h : ℝ) ≤ H := by exact_mod_cast hhH.le
    have hhpos : (0 : ℝ) < h := by linarith
    have hcast : ((q - (h : ℤ) : ℤ) : ℝ) = (q : ℝ) - (h : ℝ) := by push_cast; ring
    have hch := chain_diff k g p q l β h hhpos hchain
    rw [← hcast] at hch
    have hcard' : ((Finset.Icc p (q - (h : ℤ))).card : ℝ) ≤ N := by
      refine le_trans ?_ hcard
      exact_mod_cast Finset.card_le_card (Finset.Icc_subset_Icc_right (by omega))
    have hVh := hV N (h * l) β p (q - (h : ℤ)) (fun t => g (t + h) - g t) hN
      (by positivity) hβ hcard' hch
    have hsum : ∑ n ∈ Finset.Icc p (q - (h : ℤ)),
        eC ((fun n : ℤ => g (n : ℝ)) (n + (h : ℤ)) - (fun n : ℤ => g (n : ℝ)) n) =
        ∑ n ∈ Finset.Icc p (q - (h : ℤ)), eC ((fun t => g (t + h) - g t) (n : ℝ)) := by
      refine Finset.sum_congr rfl fun n _ => ?_
      simp
    rw [hsum]
    refine hVh.trans ?_
    have h1 : (h * l) ^ a ≤ ((H : ℝ) * l) ^ a := by
      rw [Real.mul_rpow hhpos.le hl0, Real.mul_rpow hHpos.le hl0]
      exact mul_le_mul_of_nonneg_right (Real.rpow_le_rpow hhpos.le hhH' ha.le)
        (by positivity)
    have h2 : (h * l) ^ (-d) ≤ l ^ (-d) := by
      rw [Real.mul_rpow hhpos.le hl0]
      have : (h : ℝ) ^ (-d) ≤ 1 :=
        Real.rpow_le_one_of_one_le_of_nonpos hhr (by linarith)
      have h3 : 0 ≤ l ^ (-d) := by positivity
      nlinarith
    have hCb : 0 ≤ C₀ * β := by positivity
    refine mul_le_mul_of_nonneg_left ?_ hCb
    have hNb : 0 ≤ N ^ (1 - b) := by positivity
    rw [hY]
    exact add_le_add (mul_le_mul_of_nonneg_left h1 hN0.le)
      (mul_le_mul_of_nonneg_left h2 hNb)
  have hsumle : 2 * ∑ h ∈ Finset.Ico 1 H,
        ‖∑ n ∈ Finset.Icc p (q - (h : ℤ)),
          eC ((fun n : ℤ => g (n : ℝ)) (n + (h : ℤ)) - (fun n : ℤ => g (n : ℝ)) n)‖ ≤
      2 * (H * (C₀ * β * Y)) := by
    refine mul_le_mul_of_nonneg_left ?_ (by norm_num)
    refine (Finset.sum_le_card_nsmul _ _ _ hterm).trans ?_
    rw [Nat.card_Ico, nsmul_eq_mul]
    have : ((H - 1 : ℕ) : ℝ) ≤ H := by exact_mod_cast Nat.sub_le H 1
    exact mul_le_mul_of_nonneg_right this (by positivity)
  have hS2 : ‖∑ n ∈ Finset.Icc p q, eC (g (n : ℝ))‖ ^ 2 ≤
      (1 + N / H) * (N + 2 * (H * (C₀ * β * Y))) :=
    hW.trans (mul_le_mul_of_nonneg_left (add_le_add_right hsumle N) (by positivity))
  exact step_ineq hC₀ hβ hN hl hl1 ha hb1 hd ha' hb' hd' hH1 hHN hNH
    hHl hS2

theorem vdc_three : VdC 3 (1 / 6) (1 / 2) (1 / 4) :=
  vdc_step vdc_two (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)

theorem vdc_four : VdC 4 (1 / 14) (1 / 4) (1 / 8) :=
  vdc_step vdc_three (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)

theorem vdc_five : VdC 5 (1 / 30) (1 / 8) (1 / 16) :=
  vdc_step vdc_four (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    (by norm_num) (by norm_num)

theorem asm_sign_chain (k : ℕ) (hk : k ≤ 5) (f : ℝ → ℝ) (a b l β : ℝ) (hl : 0 < l)
    (hf : ContDiffOn ℝ 5 f (Set.Ioo (a - 1) (b + 1)))
    (hlo : ∀ t ∈ Set.Icc a b, l ≤ |iteratedDeriv k f t|)
    (hup : ∀ t ∈ Set.Icc a b, |iteratedDeriv k f t| ≤ β * l) :
    ∃ s : ℝ, (s = 1 ∨ s = -1) ∧ Chain k (fun t => s * f t) (Set.Icc a b) l β := by
  have hopen : IsOpen (Set.Ioo (a - 1) (b + 1)) := isOpen_Ioo
  have hsub : Set.Icc a b ⊆ Set.Ioo (a - 1) (b + 1) := fun t ht =>
    ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hdiff : ∀ r < 5, ∀ t ∈ Set.Icc a b, DifferentiableAt ℝ (iteratedDeriv r f) t := by
    intro r hr t ht
    have h1 := hf.differentiableOn_iteratedDerivWithin (m := r) (by exact_mod_cast hr)
      hopen.uniqueDiffOn
    have h2 : DifferentiableOn ℝ (iteratedDeriv r f) (Set.Ioo (a - 1) (b + 1)) :=
      h1.congr (fun x hx => (iteratedDerivWithin_of_isOpen hopen hx).symm)
    exact h2.differentiableAt (hopen.mem_nhds (hsub ht))
  have hcont : ContinuousOn (iteratedDeriv k f) (Set.Icc a b) := by
    have h1 := hf.continuousOn_iteratedDerivWithin (m := k) (by exact_mod_cast hk)
      hopen.uniqueDiffOn
    have h2 : ContinuousOn (iteratedDeriv k f) (Set.Ioo (a - 1) (b + 1)) :=
      h1.congr (fun x hx => (iteratedDerivWithin_of_isOpen hopen hx).symm)
    exact h2.mono hsub
  have hne : ∀ t ∈ Set.Icc a b, iteratedDeriv k f t ≠ 0 := by
    intro t ht h0
    have := hlo t ht
    rw [h0, abs_zero] at this
    linarith
  have hsign : (∀ t ∈ Set.Icc a b, 0 < iteratedDeriv k f t) ∨
      (∀ t ∈ Set.Icc a b, iteratedDeriv k f t < 0) := by
    by_cases hpos : ∀ t ∈ Set.Icc a b, 0 < iteratedDeriv k f t
    · exact Or.inl hpos
    · right
      push Not at hpos
      obtain ⟨t0, ht0, h0⟩ := hpos
      have h0' : iteratedDeriv k f t0 < 0 := lt_of_le_of_ne h0 (hne t0 ht0)
      intro t1 ht1
      by_contra hcon
      push Not at hcon
      have h1' : 0 < iteratedDeriv k f t1 := lt_of_le_of_ne hcon (Ne.symm (hne t1 ht1))
      obtain ⟨x, hx, hx0⟩ := isPreconnected_Icc.intermediate_value ht0 ht1 hcont
        ⟨h0'.le, h1'.le⟩
      exact hne x hx hx0
  have key : ∀ s : ℝ, (∀ t ∈ Set.Icc a b, l ≤ s * iteratedDeriv k f t ∧
      s * iteratedDeriv k f t ≤ β * l) → Chain k (fun t => s * f t) (Set.Icc a b) l β := by
    intro s hs
    have hch := chain_of_family k (fun r t => s * iteratedDeriv r f t) (Set.Icc a b) l β
      (by
        intro r hr t ht
        have h := (hdiff r (by omega) t ht).hasDerivAt.const_mul s
        rw [← iteratedDeriv_succ] at h
        exact h) hs
    have e : (fun t => s * f t) = (fun t => s * iteratedDeriv 0 f t) := by
      funext t; simp [iteratedDeriv_zero]
    rw [e]
    exact hch
  rcases hsign with hp | hn
  · refine ⟨1, Or.inl rfl, key 1 fun t ht => ?_⟩
    have := hlo t ht
    have := hup t ht
    rw [abs_of_pos (hp t ht)] at *
    constructor <;> linarith
  · refine ⟨-1, Or.inr rfl, key (-1) fun t ht => ?_⟩
    have := hlo t ht
    have := hup t ht
    rw [abs_of_neg (hn t ht)] at *
    constructor <;> linarith

theorem asm_real_bound (k : ℕ) (hk5 : k ≤ 5) (a' b' d' c : ℝ)
    (ha0 : 0 < a') (ha1 : a' ≤ 1) (hb0 : 0 ≤ b') (hd0 : 0 < d') (hd1 : d' ≤ 1)
    (X α F C₀ : ℝ) (hX : 2 ≤ X) (hα : 1 ≤ α) (hF : 1 ≤ F) (hC : 1 ≤ C₀)
    (h1 : F ^ (a' + c) ≤ (X ^ k) ^ a')
    (h2 : X ^ ((k : ℝ) * d' - b') ≤ F ^ (d' - c)) :
    C₀ * (2 ^ k * α ^ 2) * (2 * X * ((k.factorial : ℝ) * F / (2 ^ k * α * X ^ k)) ^ a' +
      (2 * X) ^ (1 - b') * ((k.factorial : ℝ) * F / (2 ^ k * α * X ^ k)) ^ (-d')) ≤
      C₀ * 32 * 304 * α ^ 3 * X * F ^ (-c) := by
  have hX0 : 0 < X := by linarith
  have hα0 : 0 < α := by linarith
  have hF0 : 0 < F := by linarith
  have hY : 0 < X ^ k := pow_pos hX0 k
  have hfac1 : (1 : ℝ) ≤ k.factorial := by exact_mod_cast Nat.factorial_pos k
  have hfac2 : (k.factorial : ℝ) ≤ 120 := by
    have : k.factorial ≤ 120 := calc k.factorial ≤ Nat.factorial 5 := Nat.factorial_le hk5
      _ = 120 := rfl
    exact_mod_cast this
  have hp1 : (1 : ℝ) ≤ 2 ^ k := one_le_pow₀ (by norm_num)
  have hp2 : (2 : ℝ) ^ k ≤ 32 := calc (2 : ℝ) ^ k ≤ 2 ^ 5 := pow_le_pow_right₀ (by norm_num) hk5
    _ = 32 := by norm_num
  set Y : ℝ := X ^ k with hYdef
  set lam : ℝ := (k.factorial : ℝ) * F / (2 ^ k * α * Y) with hlam
  have hlam0 : 0 < lam := by positivity
  have hlam_le : lam ≤ 120 * (F / Y) := by
    rw [hlam, div_le_iff₀ (by positivity)]
    have : 120 * (F / Y) * (2 ^ k * α * Y) = 120 * F * (2 ^ k * α) := by field_simp
    rw [this]
    have h3 : (1 : ℝ) ≤ 2 ^ k * α := by nlinarith
    nlinarith [mul_pos hF0 hF0, mul_le_mul hfac2 h3 zero_le_one (by norm_num : (0:ℝ) ≤ 120)]
  have hlam_inv : lam⁻¹ ≤ 32 * α * Y / F := by
    rw [hlam, inv_div, div_le_div_iff₀ (by positivity) hF0]
    have h4 : 2 ^ k * α * Y * F ≤ 32 * α * Y * F := by
      have : (0 : ℝ) ≤ α * Y * F := by positivity
      nlinarith
    nlinarith [mul_le_mul_of_nonneg_right hfac1 (by positivity : (0 : ℝ) ≤ 32 * α * Y * F)]
  -- term 1
  have hG : F ^ (-c) = (F ^ c)⁻¹ := Real.rpow_neg hF0.le c
  have hFc : 0 < F ^ c := Real.rpow_pos_of_pos hF0 c
  have hYa : 0 < Y ^ a' := Real.rpow_pos_of_pos hY a'
  have hT1a : (F / Y) ^ a' ≤ F ^ (-c) := by
    rw [Real.div_rpow hF0.le hY.le, hG, div_le_iff₀ hYa, ← div_eq_inv_mul, le_div_iff₀ hFc,
      ← Real.rpow_add hF0]
    exact h1
  have hT1 : lam ^ a' ≤ 120 * F ^ (-c) := by
    calc lam ^ a' ≤ (120 * (F / Y)) ^ a' := Real.rpow_le_rpow hlam0.le hlam_le ha0.le
      _ = 120 ^ a' * (F / Y) ^ a' := Real.mul_rpow (by norm_num) (by positivity)
      _ ≤ 120 * F ^ (-c) := by
        have : (120 : ℝ) ^ a' ≤ 120 := by
          calc (120 : ℝ) ^ a' ≤ 120 ^ (1 : ℝ) :=
                Real.rpow_le_rpow_of_exponent_le (by norm_num) ha1
            _ = 120 := Real.rpow_one _
        exact mul_le_mul this hT1a (by positivity) (by norm_num)
  -- term 2
  have hT2a : lam ^ (-d') ≤ 32 * α * X ^ ((k : ℝ) * d') / F ^ d' := by
    have e1 : lam ^ (-d') = (lam⁻¹) ^ d' := by
      rw [Real.rpow_neg hlam0.le, Real.inv_rpow hlam0.le]
    have e2 : Y ^ d' = X ^ ((k : ℝ) * d') := by
      rw [hYdef, ← Real.rpow_natCast, ← Real.rpow_mul hX0.le]
    calc lam ^ (-d') = (lam⁻¹) ^ d' := e1
      _ ≤ (32 * α * Y / F) ^ d' := Real.rpow_le_rpow (by positivity) hlam_inv hd0.le
      _ = (32 * α) ^ d' * Y ^ d' / F ^ d' := by
        rw [Real.div_rpow (by positivity) hF0.le, Real.mul_rpow (by positivity) hY.le]
      _ = 32 ^ d' * α ^ d' * X ^ ((k : ℝ) * d') / F ^ d' := by
        rw [Real.mul_rpow (by norm_num) hα0.le, e2]
      _ ≤ 32 * α * X ^ ((k : ℝ) * d') / F ^ d' := by
        have a1 : (32 : ℝ) ^ d' ≤ 32 := by
          calc (32 : ℝ) ^ d' ≤ 32 ^ (1 : ℝ) :=
                Real.rpow_le_rpow_of_exponent_le (by norm_num) hd1
            _ = 32 := Real.rpow_one _
        have a2 : α ^ d' ≤ α := by
          calc α ^ d' ≤ α ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hα hd1
            _ = α := Real.rpow_one _
        have hFd : 0 < F ^ d' := Real.rpow_pos_of_pos hF0 d'
        have hXk : 0 < X ^ ((k : ℝ) * d') := Real.rpow_pos_of_pos hX0 _
        apply div_le_div_of_nonneg_right _ hFd.le
        apply mul_le_mul_of_nonneg_right _ hXk.le
        exact mul_le_mul a1 a2 (by positivity) (by norm_num)
  have hT2 : (2 * X) ^ (1 - b') * lam ^ (-d') ≤ 64 * α * X * F ^ (-c) := by
    have hFd : 0 < F ^ d' := Real.rpow_pos_of_pos hF0 d'
    have b1 : (2 * X) ^ (1 - b') ≤ 2 * X ^ (1 - b') := by
      rw [Real.mul_rpow (by norm_num) hX0.le]
      have : (2 : ℝ) ^ (1 - b') ≤ 2 := by
        calc (2 : ℝ) ^ (1 - b') ≤ 2 ^ (1 : ℝ) :=
              Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith)
          _ = 2 := Real.rpow_one _
      exact mul_le_mul_of_nonneg_right this (Real.rpow_pos_of_pos hX0 _).le
    have b2 : X ^ (1 - b') * X ^ ((k : ℝ) * d') ≤ X * F ^ d' * F ^ (-c) := by
      have e : X ^ (1 - b') * X ^ ((k : ℝ) * d') = X * X ^ ((k : ℝ) * d' - b') := by
        calc X ^ (1 - b') * X ^ ((k : ℝ) * d') = X ^ (1 : ℝ) * X ^ ((k : ℝ) * d' - b') := by
              rw [← Real.rpow_add hX0, ← Real.rpow_add hX0]; congr 1; ring
          _ = X * X ^ ((k : ℝ) * d' - b') := by rw [Real.rpow_one]
      have e2 : F ^ (d' - c) = F ^ d' * F ^ (-c) := by
        rw [sub_eq_add_neg, Real.rpow_add hF0]
      rw [e, mul_assoc, ← e2]
      exact mul_le_mul_of_nonneg_left h2 hX0.le
    calc (2 * X) ^ (1 - b') * lam ^ (-d')
        ≤ (2 * X ^ (1 - b')) * (32 * α * X ^ ((k : ℝ) * d') / F ^ d') :=
          mul_le_mul b1 hT2a (Real.rpow_nonneg hlam0.le _) (by positivity)
      _ = 64 * α * (X ^ (1 - b') * X ^ ((k : ℝ) * d')) / F ^ d' := by ring
      _ ≤ 64 * α * (X * F ^ d' * F ^ (-c)) / F ^ d' := by gcongr
      _ = 64 * α * X * F ^ (-c) := by field_simp
  have hG0 : 0 < F ^ (-c) := Real.rpow_pos_of_pos hF0 _
  have hsum : 2 * X * lam ^ a' + (2 * X) ^ (1 - b') * lam ^ (-d') ≤ 304 * α * X * F ^ (-c) := by
    have := mul_le_mul_of_nonneg_left hT1 (by positivity : (0 : ℝ) ≤ 2 * X)
    nlinarith [mul_nonneg (sub_nonneg.2 hα) (mul_pos hX0 hG0).le]
  calc C₀ * (2 ^ k * α ^ 2) * (2 * X * lam ^ a' + (2 * X) ^ (1 - b') * lam ^ (-d'))
      ≤ C₀ * (32 * α ^ 2) * (304 * α * X * F ^ (-c)) := by
        apply mul_le_mul _ hsum (by positivity) (by positivity)
        apply mul_le_mul_of_nonneg_left _ (by linarith)
        exact mul_le_mul_of_nonneg_right hp2 (by positivity)
    _ = C₀ * 32 * 304 * α ^ 3 * X * F ^ (-c) := by ring

theorem asm_generic (k : ℕ) (hk5 : k ≤ 5) (a' b' d' c : ℝ)
    (ha0 : 0 < a') (ha1 : a' ≤ 1) (hb0 : 0 ≤ b') (hd0 : 0 < d') (hd1 : d' ≤ 1)
    (hV : VdC k a' b' d') :
    ∃ K > (0 : ℝ), ∀ (X α F a b : ℝ) (f : ℝ → ℝ),
    2 ≤ X → 1 ≤ α → 1 ≤ F → X ≤ a → a ≤ b → b ≤ 2 * X →
    ContDiffOn ℝ 5 f (Set.Ioo (a - 1) (b + 1)) →
    (∀ t ∈ Set.Icc a b, α⁻¹ * F ≤ t ^ k * |iteratedDeriv k f t| / k.factorial ∧
        t ^ k * |iteratedDeriv k f t| / k.factorial ≤ α * F) →
    F ^ (a' + c) ≤ (X ^ k) ^ a' → X ^ ((k : ℝ) * d' - b') ≤ F ^ (d' - c) →
    ‖∑ n ∈ Finset.Icc ⌈a⌉ ⌊b⌋, eC (f n)‖ ≤ K * α ^ 3 * X * F ^ (-c) := by
  obtain ⟨C₀, hC, hbound⟩ := hV
  refine ⟨C₀ * 32 * 304, by positivity, ?_⟩
  intro X α F a b f hX hα hF haX hab hbX hf hd h1 h2
  have hX0 : 0 < X := by linarith
  have hα0 : 0 < α := by linarith
  have hF0 : 0 < F := by linarith
  have hfac0 : (0 : ℝ) < k.factorial := by exact_mod_cast Nat.factorial_pos k
  have hp1 : (1 : ℝ) ≤ 2 ^ k := one_le_pow₀ (by norm_num)
  have hXk : 0 < X ^ k := pow_pos hX0 k
  have hfac1 : (1 : ℝ) ≤ k.factorial := by exact_mod_cast Nat.factorial_pos k
  set lam : ℝ := (k.factorial : ℝ) * F / (2 ^ k * α * X ^ k) with hlam
  set β : ℝ := 2 ^ k * α ^ 2 with hβ
  have hlam0 : 0 < lam := by positivity
  have hβ1 : 1 ≤ β := by
    rw [hβ]; nlinarith
  have hlo : ∀ t ∈ Set.Icc a b, lam ≤ |iteratedDeriv k f t| := by
    intro t ht
    have ht0 : 0 < t := by linarith [ht.1]
    have htk : 0 < t ^ k := pow_pos ht0 k
    have htk2 : t ^ k ≤ 2 ^ k * X ^ k := by
      rw [← mul_pow]; exact pow_le_pow_left₀ ht0.le (by linarith [ht.2]) k
    have h := (le_div_iff₀ hfac0).1 (hd t ht).1
    have e : lam * (2 ^ k * X ^ k) = α⁻¹ * F * k.factorial := by
      rw [hlam]; field_simp
    have : lam * t ^ k ≤ |iteratedDeriv k f t| * t ^ k := by
      calc lam * t ^ k ≤ lam * (2 ^ k * X ^ k) := mul_le_mul_of_nonneg_left htk2 hlam0.le
        _ = α⁻¹ * F * k.factorial := e
        _ ≤ t ^ k * |iteratedDeriv k f t| := h
        _ = _ := mul_comm _ _
    exact le_of_mul_le_mul_right this htk
  have hup : ∀ t ∈ Set.Icc a b, |iteratedDeriv k f t| ≤ β * lam := by
    intro t ht
    have ht0 : 0 < t := by linarith [ht.1]
    have htk2 : X ^ k ≤ t ^ k := pow_le_pow_left₀ hX0.le (by linarith [ht.1]) k
    have h := (div_le_iff₀ hfac0).1 (hd t ht).2
    have e : X ^ k * (β * lam) = α * F * k.factorial := by
      rw [hlam, hβ]; field_simp
    have : X ^ k * |iteratedDeriv k f t| ≤ X ^ k * (β * lam) := by
      calc X ^ k * |iteratedDeriv k f t| ≤ t ^ k * |iteratedDeriv k f t| :=
            mul_le_mul_of_nonneg_right htk2 (abs_nonneg _)
        _ ≤ α * F * k.factorial := h
        _ = _ := e.symm
    exact le_of_mul_le_mul_left this hXk
  obtain ⟨s, hs, hch⟩ := asm_sign_chain k hk5 f a b lam β hlam0 hf hlo hup
  have hcard : (((Finset.Icc ⌈a⌉ ⌊b⌋).card : ℕ) : ℝ) ≤ 2 * X := by
    rw [Int.card_Icc]
    have hz : ((⌊b⌋ : ℝ) + 1 - (⌈a⌉ : ℝ)) ≤ 2 * X := by
      have := Int.floor_le b
      have := Int.le_ceil a
      linarith
    rcases le_total 0 (⌊b⌋ + 1 - ⌈a⌉) with h | h
    · have : (((⌊b⌋ + 1 - ⌈a⌉).toNat : ℤ) : ℝ) = ((⌊b⌋ + 1 - ⌈a⌉ : ℤ) : ℝ) := by
        rw [Int.toNat_of_nonneg h]
      have h' : (((⌊b⌋ + 1 - ⌈a⌉).toNat : ℕ) : ℝ) = ((⌊b⌋ : ℝ) + 1 - (⌈a⌉ : ℝ)) := by
        rw [← Int.cast_natCast]; push_cast at this ⊢; linarith
      rw [h']; exact hz
    · rw [Int.toNat_of_nonpos h]; simp; linarith
  have hmain := hbound (2 * X) lam β ⌈a⌉ ⌊b⌋ (fun t => s * f t) (by linarith) hlam0 hβ1 hcard
    (hch.mono (by
      intro t ht
      exact ⟨le_trans (Int.le_ceil a) ht.1, le_trans ht.2 (Int.floor_le b)⟩))
  have hreal := asm_real_bound k hk5 a' b' d' c ha0 ha1 hb0 hd0 hd1 X α F C₀ hX hα hF hC h1 h2
  have hnorm : ‖∑ n ∈ Finset.Icc ⌈a⌉ ⌊b⌋, eC (f n)‖ =
      ‖∑ n ∈ Finset.Icc ⌈a⌉ ⌊b⌋, eC (s * f n)‖ := by
    rcases hs with rfl | rfl
    · simp
    · simp only [neg_mul, one_mul, eC_neg, ← map_sum]
      rw [Complex.norm_conj]
  rw [hnorm]
  exact hmain.trans hreal

theorem asm_conds (X F lo hi a' d' b' c : ℝ) (k : ℕ) (hX : 1 ≤ X) (hF0 : 0 ≤ F)
    (hlo : X ^ lo ≤ F) (hhi : F ≤ X ^ hi) (hp : 0 ≤ a' + c) (hq : 0 ≤ d' - c)
    (e1 : hi * (a' + c) ≤ k * a') (e2 : (k : ℝ) * d' - b' ≤ lo * (d' - c)) :
    F ^ (a' + c) ≤ (X ^ k) ^ a' ∧ X ^ ((k : ℝ) * d' - b') ≤ F ^ (d' - c) := by
  have hX0 : 0 ≤ X := by linarith
  constructor
  · rw [← Real.rpow_natCast, ← Real.rpow_mul hX0]
    calc F ^ (a' + c) ≤ (X ^ hi) ^ (a' + c) := Real.rpow_le_rpow hF0 hhi hp
      _ = X ^ (hi * (a' + c)) := (Real.rpow_mul hX0 _ _).symm
      _ ≤ X ^ ((k : ℝ) * a') := Real.rpow_le_rpow_of_exponent_le hX e1
  · calc X ^ ((k : ℝ) * d' - b') ≤ X ^ (lo * (d' - c)) :=
          Real.rpow_le_rpow_of_exponent_le hX e2
      _ = (X ^ lo) ^ (d' - c) := Real.rpow_mul hX0 _ _
      _ ≤ F ^ (d' - c) := Real.rpow_le_rpow (Real.rpow_nonneg hX0 _) hlo hq

theorem asm_finish (K C α X F c : ℝ) (hK : K ≤ C) (hC : 3 ≤ C) (hα : 1 ≤ α) (hX : 0 ≤ X)
    (hF : 0 ≤ F) : K * α ^ 3 * X * F ^ (-c) ≤ C * α ^ C * X * F ^ (-c) := by
  have h1 : α ^ 3 ≤ α ^ C := by
    have : α ^ (3 : ℝ) ≤ α ^ C := Real.rpow_le_rpow_of_exponent_le hα hC
    rwa [show (3 : ℝ) = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast] at this
  have h0 : 0 ≤ α ^ 3 := by positivity
  have hG : 0 ≤ X * F ^ (-c) := mul_nonneg hX (Real.rpow_nonneg hF _)
  have h2 : K * α ^ 3 ≤ C * α ^ C := mul_le_mul hK h1 h0 (by linarith)
  calc K * α ^ 3 * X * F ^ (-c) = (K * α ^ 3) * (X * F ^ (-c)) := by ring
    _ ≤ (C * α ^ C) * (X * F ^ (-c)) := mul_le_mul_of_nonneg_right h2 hG
    _ = C * α ^ C * X * F ^ (-c) := by ring

theorem norm_sum_eC_le_of_vdc (h2 : VdC 2 (1 / 2) 1 (1 / 2)) (h3 : VdC 3 (1 / 6) (1 / 2) (1 / 4))
    (h4 : VdC 4 (1 / 14) (1 / 4) (1 / 8)) (h5 : VdC 5 (1 / 30) (1 / 8) (1 / 16)) :
    ∃ c > (0 : ℝ), ∃ C > (0 : ℝ), ∀ (X α F a b : ℝ) (f : ℝ → ℝ),
    2 ≤ X → 1 ≤ α → 1 ≤ F → F ≤ X ^ 4 → X ≤ a → a ≤ b → b ≤ 2 * X →
    ContDiffOn ℝ 5 f (Set.Ioo (a - 1) (b + 1)) →
    (∀ r ∈ Finset.Icc 1 5, ∀ t ∈ Set.Icc a b,
        α⁻¹ * F ≤ t ^ r * |iteratedDeriv r f t| / r.factorial ∧
          t ^ r * |iteratedDeriv r f t| / r.factorial ≤ α * F) →
    ‖∑ n ∈ Finset.Icc ⌈a⌉ ⌊b⌋, eC (f n)‖ ≤ C * α ^ C * X * F ^ (-c) := by
  obtain ⟨K2, hK2, H2⟩ := asm_generic 2 (by norm_num) (1 / 2) 1 (1 / 2) (1 / 120)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h2
  obtain ⟨K3, hK3, H3⟩ := asm_generic 3 (by norm_num) (1 / 6) (1 / 2) (1 / 4) (1 / 120)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h3
  obtain ⟨K4, hK4, H4⟩ := asm_generic 4 (by norm_num) (1 / 14) (1 / 4) (1 / 8) (1 / 120)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h4
  obtain ⟨K5, hK5, H5⟩ := asm_generic 5 (by norm_num) (1 / 30) (1 / 8) (1 / 16) (1 / 120)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) h5
  refine ⟨1 / 120, by norm_num, K2 + K3 + K4 + K5 + 3, by positivity, ?_⟩
  intro X α F a b f hX hα hF hFX haX hab hbX hf hd
  have hX1 : 1 ≤ X := by linarith
  have hF0 : 0 ≤ F := by linarith
  have hX0 : 0 ≤ X := by linarith
  have hF4 : F ≤ X ^ (4 : ℝ) := by
    rwa [show (4 : ℝ) = ((4 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
  have hd' : ∀ k : ℕ, 1 ≤ k → k ≤ 5 → ∀ t ∈ Set.Icc a b,
      α⁻¹ * F ≤ t ^ k * |iteratedDeriv k f t| / k.factorial ∧
        t ^ k * |iteratedDeriv k f t| / k.factorial ≤ α * F := fun k h1 h5 t ht =>
    hd k (Finset.mem_Icc.2 ⟨h1, h5⟩) t ht
  by_cases c1 : F ≤ X ^ (3 / 2 : ℝ)
  · obtain ⟨g1, g2⟩ := asm_conds X F 0 (3 / 2) (1 / 2) (1 / 2) 1 (1 / 120) 2 hX1 hF0
      (by simpa using hF) c1 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    refine le_trans (H2 X α F a b f hX hα hF haX hab hbX hf (hd' 2 (by norm_num) (by norm_num))
      g1 g2) ?_
    exact asm_finish _ _ _ _ _ _ (by linarith) (by linarith) hα hX0 hF0
  by_cases c2 : F ≤ X ^ (5 / 2 : ℝ)
  · obtain ⟨g1, g2⟩ := asm_conds X F (3 / 2) (5 / 2) (1 / 6) (1 / 4) (1 / 2) (1 / 120) 3 hX1 hF0
      (le_of_not_ge c1) c2 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    refine le_trans (H3 X α F a b f hX hα hF haX hab hbX hf (hd' 3 (by norm_num) (by norm_num))
      g1 g2) ?_
    exact asm_finish _ _ _ _ _ _ (by linarith) (by linarith) hα hX0 hF0
  by_cases c3 : F ≤ X ^ (7 / 2 : ℝ)
  · obtain ⟨g1, g2⟩ := asm_conds X F (5 / 2) (7 / 2) (1 / 14) (1 / 8) (1 / 4) (1 / 120) 4 hX1 hF0
      (le_of_not_ge c2) c3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    refine le_trans (H4 X α F a b f hX hα hF haX hab hbX hf (hd' 4 (by norm_num) (by norm_num))
      g1 g2) ?_
    exact asm_finish _ _ _ _ _ _ (by linarith) (by linarith) hα hX0 hF0
  · obtain ⟨g1, g2⟩ := asm_conds X F (7 / 2) 4 (1 / 30) (1 / 16) (1 / 8) (1 / 120) 5 hX1 hF0
      (le_of_not_ge c3) hF4 (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    refine le_trans (H5 X α F a b f hX hα hF haX hab hbX hf (hd' 5 (by norm_num) (by norm_num))
      g1 g2) ?_
    exact asm_finish _ _ _ _ _ _ (by linarith) (by linarith) hα hX0 hF0

/-- Exponential sums with phase `f` whose derivatives satisfy `t^r |f^{(r)}(t)| / r! ≍ F` for
`1 ≤ r ≤ 5`, `t ∈ [a, b] ⊆ [X, 2X]`, and `F ≤ X^4`, save a power of `F`. -/
theorem norm_sum_eC_le : ∃ c > (0 : ℝ), ∃ C > (0 : ℝ), ∀ (X α F a b : ℝ) (f : ℝ → ℝ),
    2 ≤ X → 1 ≤ α → 1 ≤ F → F ≤ X ^ 4 → X ≤ a → a ≤ b → b ≤ 2 * X →
    ContDiffOn ℝ 5 f (Set.Ioo (a - 1) (b + 1)) →
    (∀ r ∈ Finset.Icc 1 5, ∀ t ∈ Set.Icc a b,
        α⁻¹ * F ≤ t ^ r * |iteratedDeriv r f t| / r.factorial ∧
          t ^ r * |iteratedDeriv r f t| / r.factorial ≤ α * F) →
    ‖∑ n ∈ Finset.Icc ⌈a⌉ ⌊b⌋, eC (f n)‖ ≤ C * α ^ C * X * F ^ (-c) :=
  norm_sum_eC_le_of_vdc vdc_two vdc_three vdc_four vdc_five

end Singmaster
end

section
/- Singmaster.MRSTT.Statements -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Interface statements for the MRSTT formalization

Statements that are proved in one module and used in another, fixed here so that both sides can
be developed independently. Each is a `Prop`; the theorem proving it lives in the module named
in its docstring.

* `PrimeEquidistribution`: MRSTT (3.7), the averaged form of Proposition 1.12(i) used in
  Section 3. Its proof (from Vaughan's identity, the PNT and the exponential sums of Section 4)
  belongs to `Singmaster.MRSTT.PrimeSums`; its use, to `Singmaster.MRSTT.Distance`.
* `DistanceBound`: MRSTT Proposition 1.9 in the form proved in Section 3. Proved in
  `Singmaster.MRSTT.Distance` from `PrimeEquidistribution`; used in the deduction of
  Theorem 1.3 (`Singmaster.MRSTT.Interior`).
* `VinogradovEstimate`: Vinogradov's exponential sum estimate, MRSTT Lemma 4.1. Proved in
  `Singmaster.MRSTT.Vinogradov`; used to prove Proposition 4.2 in
  `Singmaster.MRSTT.ExpSumIntegers`.
* `ExpSumIntegersEstimate`: the conclusion of MRSTT Proposition 4.2. Proved in
  `Singmaster.MRSTT.ExpSumIntegers` (from `VinogradovEstimate`); used to prove
  `PrimeEquidistribution` in `Singmaster.MRSTT.PrimeSums`.
-/

namespace Singmaster

open scoped Real

/-- **MRSTT Lemma 4.1** (Vinogradov's exponential sum estimate, Iwaniec–Kowalski Theorem 8.25),
with existential constants, for analytic phases (`⊤ : WithTop ℕ∞` is `ω`), which is all that the
application in Proposition 4.2 needs. -/
def VinogradovEstimate : Prop :=
  ∃ c > (0 : ℝ), ∃ δ > (0 : ℝ), ∃ C > (0 : ℝ),
    ∀ (X F α a b : ℝ) (f : ℝ → ℝ), 2 ≤ X → X ^ 4 ≤ F → 1 ≤ α →
    X ≤ a → a ≤ b → b ≤ 2 * X →
    ContDiffOn ℝ ⊤ f (Set.Ioo (a - 1) (b + 1)) →
    (∀ r : ℕ, 1 ≤ r → (r : ℝ) ≤ 10 * ⌈Real.log F / Real.log X⌉ + 1 → ∀ t ∈ Set.Icc a b,
        α ^ (-((r : ℝ) ^ 3)) * F ≤ t ^ r * |iteratedDeriv r f t| / r.factorial ∧
          t ^ r * |iteratedDeriv r f t| / r.factorial ≤ α ^ ((r : ℝ) ^ 3) * F) →
    Real.log α * Real.log F ^ 2 / Real.log X ^ 3 < δ →
    ‖∑ n ∈ Finset.Icc ⌈a⌉ ⌊b⌋, Complex.exp (2 * π * Complex.I * f n)‖ ≤
      C * α * X * Real.exp (-c * Real.log X ^ 3 / Real.log F ^ 2)

/-- The primes in `[P, P + P / log^{100} P]`, the sampling set of MRSTT Section 3. -/
noncomputable def primeWindow (P : ℝ) : Finset ℕ :=
  (Finset.Icc ⌈P⌉₊ ⌊P + P / Real.log P ^ (100 : ℝ)⌋₊).filter Nat.Prime

/-- **MRSTT (3.7)**: for `ε > 0` and `P` large, `j ≥ 1` and `|N|, |M| ≤ exp(log^{3/2-ε} P)`, the
average of `e(N/p + M/p^j)` over the primes `p ∈ I = [P, P + P/log^{100} P]` equals the average
of `e(N/t + M/t^j)` over `t ∈ I` up to `log^{-99} P`. -/
def PrimeEquidistribution : Prop :=
  ∀ ε : ℝ, 0 < ε → ε < 1 → ∃ P₀ : ℝ, ∀ (P N M : ℝ) (j : ℕ), P₀ ≤ P → 1 ≤ j →
    |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) → |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) →
    ‖((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (N / p + M / (p : ℝ) ^ j) -
        ((P / Real.log P ^ (100 : ℝ) : ℝ) : ℂ)⁻¹ *
          ∫ t in P..(P + P / Real.log P ^ (100 : ℝ)), eC (N / t + M / t ^ j)‖ ≤
      1 / Real.log P ^ (99 : ℝ)

/-- **MRSTT Proposition 1.9** (distance estimate), as proved in Section 3: two left-half solutions
`(n, m)`, `(n', m')` of `C(n, m) = C(n', m')` with `m' < m` satisfy
`m - m' < exp(log^{2/3+ε} n')`, and also `n' - n < exp(log^{2/3+ε} n')` once
`m' ≥ exp(log^{2/3+ε} n')`, provided `n'` is large. -/
def DistanceBound : Prop :=
  ∀ ε : ℝ, 0 < ε → ε < 1 → ∃ N₀ : ℝ, ∀ n m n' m' : ℕ,
    1 ≤ m' → m' < m → 2 * m ≤ n → 2 * m' ≤ n' → n.choose m = n'.choose m' →
    N₀ ≤ n' →
    (m : ℝ) - m' < Real.exp (Real.log n' ^ (2 / 3 + ε)) ∧
      (Real.exp (Real.log n' ^ (2 / 3 + ε)) ≤ m' →
        (n' : ℝ) - n < Real.exp (Real.log n' ^ (2 / 3 + ε)))

/-- **MRSTT Proposition 4.2** (exponential sums over integers), the conclusion of
`norm_sum_eC_inv_pow_le`. -/
def ExpSumIntegersEstimate : Prop :=
  ∃ c > (0 : ℝ), ∃ B > (0 : ℝ), ∀ ε : ℝ, 0 < ε → ε < 1 → ∀ A : ℝ, 1 ≤ A →
    ∀ K : ℝ, 1 ≤ K → ∃ C : ℝ, ∀ (X N M a b : ℝ) (j : ℕ), 2 ≤ X → 2 ≤ j →
      (j : ℝ) ≤ K * Real.log X ^ (1 / 2 : ℝ) →
      |N| ≤ Real.exp (K * Real.log X ^ (3 / 2 - ε)) →
      |M| ≤ Real.exp (K * Real.log X ^ (3 / 2 - ε)) →
      X ≤ a → a ≤ b → b ≤ X + X / Real.log X ^ (100 : ℝ) →
      ‖∑ n ∈ Finset.Icc ⌈a⌉ ⌊b⌋, eC (N / n + M / (n : ℝ) ^ j)‖ ≤
        C * (X * (1 + (|N| / X + |M| / X ^ j)) ^ (-c) * Real.log X ^ (B * A) +
          X / Real.log X ^ A)

end Singmaster
end

section
/- Singmaster.MRSTT.Vaughan -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Vaughan's identity

Iwaniec–Kowalski, Proposition 13.4, the decomposition of the von Mangoldt function used in the
proof of Proposition 1.12 of Matomäki–Radziwiłł–Shao–Tao–Teräväinen. With `μ_{≤y}` and
`Λ_{≤z}` the truncations of `μ` and `Λ` to arguments `≤ y` and `≤ z`, and `*` the Dirichlet
convolution,

  `Λ = Λ_{≤z} + μ_{≤y} * log - μ_{≤y} * 1 * Λ_{≤z} + μ_{>y} * 1 * Λ_{>z}`.

For `n > z` the first term vanishes (`vonMangoldt_eq_vaughan`).
-/

namespace Singmaster

open ArithmeticFunction
open scoped ArithmeticFunction ArithmeticFunction.Moebius ArithmeticFunction.zeta

/-- The truncation of an arithmetic function to arguments `n ≤ y`. -/
noncomputable def truncLE (f : ArithmeticFunction ℝ) (y : ℝ) : ArithmeticFunction ℝ :=
  ⟨fun n => if (n : ℝ) ≤ y then f n else 0, by simp⟩

@[simp]
theorem truncLE_apply (f : ArithmeticFunction ℝ) (y : ℝ) (n : ℕ) :
    truncLE f y n = if (n : ℝ) ≤ y then f n else 0 :=
  rfl

/-- **Vaughan's identity**, as an identity of arithmetic functions. -/
theorem vaughan_identity (y z : ℝ) :
    (Λ : ArithmeticFunction ℝ) = truncLE Λ z + truncLE (μ : ArithmeticFunction ℝ) y * log -
      truncLE (μ : ArithmeticFunction ℝ) y * (ζ : ArithmeticFunction ℝ) * truncLE Λ z +
      ((μ : ArithmeticFunction ℝ) - truncLE (μ : ArithmeticFunction ℝ) y) *
        (ζ : ArithmeticFunction ℝ) * (Λ - truncLE Λ z) := by
  have h1 : (μ : ArithmeticFunction ℝ) * (ζ : ArithmeticFunction ℝ) = 1 :=
    coe_moebius_mul_coe_zeta
  rw [← vonMangoldt_mul_zeta]
  linear_combination (truncLE Λ z - Λ) * h1

/-- **Vaughan's identity at `n > z`**: `Λ(n) = (μ_{≤y} * log)(n) - (μ_{≤y} * 1 * Λ_{≤z})(n)
+ (μ_{>y} * 1 * Λ_{>z})(n)`. -/
theorem vonMangoldt_eq_vaughan (y z : ℝ) {n : ℕ} (hn : z < n) :
    Λ n = (truncLE (μ : ArithmeticFunction ℝ) y * log) n -
      (truncLE (μ : ArithmeticFunction ℝ) y * (ζ : ArithmeticFunction ℝ) * truncLE Λ z) n +
      (((μ : ArithmeticFunction ℝ) - truncLE (μ : ArithmeticFunction ℝ) y) *
        (ζ : ArithmeticFunction ℝ) * (Λ - truncLE Λ z)) n := by
  conv_lhs => rw [vaughan_identity y z]
  simp only [ArithmeticFunction.add_apply, sub_eq_add_neg, ArithmeticFunction.neg_apply,
    truncLE_apply, if_neg (not_le.2 hn), zero_add]

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.Defs -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Vocabulary for the proof of `PrimeEquidistribution`

Definitions shared by the files `PrimeSums*.lean`, which prove MRSTT Proposition 1.12 (i) in the
form `PrimeEquidistribution` from `ExpSumIntegersEstimate`:

* the window `[P, P + P / log^{100} P]`, the phase `N / t + M / t ^ j`, the size
  `F = |N| / P + |M| / P ^ j`;
* the weighted sums `winSum P N M j f = ∑_{n ∈ window} f(n) e(N / n + M / n ^ j)`;
* the three arithmetic functions of Vaughan's identity with `y = z = P ^ (1/3)`;
* `IntSumBound`, `PairBound`, `BlockBound`: the interface between the exponential sums over
  integers (MRSTT Proposition 4.2) and the Type I / Type II estimates.
-/

namespace Singmaster

open ArithmeticFunction
open scoped ArithmeticFunction ArithmeticFunction.Moebius ArithmeticFunction.zeta

/-- The length `P / log^{100} P` of the window. -/
noncomputable def winLen (P : ℝ) : ℝ := P / Real.log P ^ (100 : ℝ)

/-- The integers in `[P, P + P / log^{100} P]`. -/
noncomputable def intWindow (P : ℝ) : Finset ℕ := Finset.Icc ⌈P⌉₊ ⌊P + winLen P⌋₊

/-- The phase `N / t + M / t ^ j`. -/
noncomputable def phaseF (N M : ℝ) (j : ℕ) (t : ℝ) : ℝ := N / t + M / t ^ j

/-- The size `F = |N| / P + |M| / P ^ j` of the phase. -/
noncomputable def sizeF (P N M : ℝ) (j : ℕ) : ℝ := |N| / P + |M| / P ^ j

/-- `∑_{n ∈ window} f(n) e(N / n + M / n ^ j)`. -/
noncomputable def winSum (P N M : ℝ) (j : ℕ) (f : ArithmeticFunction ℝ) : ℂ :=
  ∑ n ∈ intWindow P, ((f n : ℝ) : ℂ) * eC (phaseF N M j n)

/-- `∫_P^{P + L} e(N / t + M / t ^ j) dt`. -/
noncomputable def phaseInt (P N M : ℝ) (j : ℕ) : ℂ :=
  ∫ t in P..(P + winLen P), eC (phaseF N M j t)

theorem primeWindow_eq (P : ℝ) : primeWindow P = (intWindow P).filter Nat.Prime := rfl

/-- The Vaughan parameter `y = z = P ^ (1/3)`. -/
noncomputable def vY (P : ℝ) : ℝ := P ^ (1 / 3 : ℝ)

/-- `μ_{≤y} * log`. -/
noncomputable def vT1 (P : ℝ) : ArithmeticFunction ℝ :=
  truncLE (μ : ArithmeticFunction ℝ) (vY P) * ArithmeticFunction.log

/-- `μ_{≤y} * Λ_{≤z}`, supported on `[1, P ^ (2/3)]`, bounded by `log`. -/
noncomputable def vA (P : ℝ) : ArithmeticFunction ℝ :=
  truncLE (μ : ArithmeticFunction ℝ) (vY P) * truncLE Λ (vY P)

/-- `μ_{>y} = μ - μ_{≤y}`. -/
noncomputable def vB (P : ℝ) : ArithmeticFunction ℝ :=
  (μ : ArithmeticFunction ℝ) - truncLE (μ : ArithmeticFunction ℝ) (vY P)

/-- `1 * Λ_{>z}`, supported on `k > z`, bounded by `log`. -/
noncomputable def vC (P : ℝ) : ArithmeticFunction ℝ :=
  (ζ : ArithmeticFunction ℝ) * (Λ - truncLE Λ (vY P))

/-- **The exponential sum estimate over integers, in the form used for Vaughan's identity.**
With `X ∈ [P ^ (1/3), P]` the hypotheses of `ExpSumIntegersEstimate` hold for the scale `X`
(all logarithms are those of `P`, which are within a factor `3` of those of `X`). The
summation variable is a natural number. -/
def IntSumBound (ε A c B C P₁ : ℝ) : Prop :=
  ∀ (P X N M a b : ℝ) (j : ℕ), P₁ ≤ P → 2 ≤ j → (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) →
    |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) → |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) →
    P ^ (1 / 3 : ℝ) ≤ X → X ≤ P → X ≤ a → a ≤ b → b ≤ X + X / Real.log P ^ (100 : ℝ) →
    ‖∑ n ∈ Finset.Icc ⌈a⌉₊ ⌊b⌋₊, eC (N / n + M / (n : ℝ) ^ j)‖ ≤
      C * (X * (1 + (|N| / X + |M| / X ^ j)) ^ (-c) * Real.log P ^ (B * A) +
        X / Real.log P ^ A)

/-- **The pair estimate of the Type II sums**: for `k, k'` in the (short) range of cofactors of
the block `[K, K (1 + δ)]`, `δ = log^{-100} P`, the sum over `m` in a subinterval of the block of
`e(f(m k) - f(m k'))` has the saving `(1 + F |k - k'| / (4 P / K)) ^ (-c)`. -/
def PairBound (ε A c B C P₁ : ℝ) : Prop :=
  ∀ (P N M K a₁ b₁ : ℝ) (j k k' : ℕ), P₁ ≤ P → 2 ≤ j → (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) →
    |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) → |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) →
    P ^ (1 / 3 : ℝ) ≤ K → K ≤ P → K ≤ a₁ → a₁ ≤ b₁ →
    b₁ ≤ K * (1 + 1 / Real.log P ^ (100 : ℝ)) →
    P / (K * (1 + 1 / Real.log P ^ (100 : ℝ))) ≤ k → (k : ℝ) ≤ (P + winLen P) / K →
    P / (K * (1 + 1 / Real.log P ^ (100 : ℝ))) ≤ k' → (k' : ℝ) ≤ (P + winLen P) / K →
    ‖∑ m ∈ (Finset.Icc ⌈a₁⌉₊ ⌊b₁⌋₊).filter (fun m : ℕ =>
          P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P ∧
          P ≤ (m : ℝ) * k' ∧ (m : ℝ) * k' ≤ P + winLen P),
        eC (phaseF N M j ((m : ℝ) * k) - phaseF N M j ((m : ℝ) * k'))‖ ≤
      C * (K * (1 + sizeF P N M j / 4 * (|(k : ℝ) - k'| / (P / K))) ^ (-c) *
          Real.log P ^ (B * A) + K / Real.log P ^ A)

/-- **The block estimate of the Type II sums**: a block of multipliers `m ∈ [m₀, m₁)` inside
`[K, K (1 + δ)]`, with cofactors `k` in the short range determined by the block, and arbitrary
bounded coefficients, has the saving `(1 + F) ^ (-c/2)`. -/
def BlockBound (ε A c B C₃ P₂ : ℝ) : Prop :=
  ∀ (P N M K : ℝ) (j m₀ m₁ : ℕ) (β γ : ℕ → ℂ), P₂ ≤ P → 2 ≤ j →
    (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) →
    |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) → |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) →
    1 ≤ sizeF P N M j → P ^ (1 / 3 : ℝ) ≤ K → K ≤ 2 * P ^ (2 / 3 : ℝ) → K ≤ m₀ →
    (m₁ : ℝ) - 1 ≤ K * (1 + 1 / Real.log P ^ (100 : ℝ)) →
    (∀ m, ‖β m‖ ≤ 1) → (∀ k, ‖γ k‖ ≤ 2 * Real.log P) →
    ‖∑ m ∈ Finset.Ico m₀ m₁, ∑ k ∈ Finset.Icc ⌈P / (K * (1 + 1 / Real.log P ^ (100 : ℝ)))⌉₊
        ⌊(P + winLen P) / K⌋₊,
      β m * γ k * (if P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P then
        eC (phaseF N M j ((m : ℝ) * k)) else 0)‖ ≤
      C₃ * (P / Real.log P ^ (100 : ℝ)) * Real.log P *
        ((1 + sizeF P N M j) ^ (-(c / 2)) * Real.log P ^ (B * A) + 1 / Real.log P ^ (A / 2))

theorem winLen_nonneg {P : ℝ} (hP : 1 ≤ P) : 0 ≤ winLen P :=
  div_nonneg (by linarith) (Real.rpow_nonneg (Real.log_nonneg hP) _)

theorem mem_intWindow {P : ℝ} (hP : 1 ≤ P) {n : ℕ} :
    n ∈ intWindow P ↔ P ≤ n ∧ (n : ℝ) ≤ P + winLen P := by
  have h0 : 0 ≤ P + winLen P := by linarith [winLen_nonneg hP]
  rw [intWindow, Finset.mem_Icc, Nat.ceil_le, Nat.le_floor_iff h0]

/-- **Bilinear form of a Dirichlet convolution over the window**: both factors range over the
box `[1, ⌊P + L⌋]`, and the pair `(m, k)` contributes when `m k` lies in the window. -/
theorem winSum_mul {P : ℝ} (hP : 1 ≤ P) (N M : ℝ) (j : ℕ) (f g : ArithmeticFunction ℝ) :
    winSum P N M j (f * g) =
      ∑ m ∈ Finset.Icc 1 ⌊P + winLen P⌋₊, ∑ k ∈ Finset.Icc 1 ⌊P + winLen P⌋₊,
        ((f m * g k : ℝ) : ℂ) * (if P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P then
          eC (phaseF N M j ((m : ℝ) * k)) else 0) := by
  set b := ⌊P + winLen P⌋₊ with hb
  have h0 : 0 ≤ P + winLen P := by linarith [winLen_nonneg hP]
  rw [← Finset.sum_product']
  have hrhs : ∑ x ∈ Finset.Icc 1 b ×ˢ Finset.Icc 1 b,
      ((f x.1 * g x.2 : ℝ) : ℂ) * (if P ≤ (x.1 : ℝ) * x.2 ∧ (x.1 : ℝ) * x.2 ≤ P + winLen P then
        eC (phaseF N M j ((x.1 : ℝ) * x.2)) else 0) =
      ∑ x ∈ (Finset.Icc 1 b ×ˢ Finset.Icc 1 b).filter (fun x : ℕ × ℕ => x.1 * x.2 ∈ intWindow P),
        ((f x.1 * g x.2 : ℝ) : ℂ) * eC (phaseF N M j ((x.1 : ℝ) * x.2)) := by
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl fun x _ => ?_
    by_cases hx : x.1 * x.2 ∈ intWindow P
    · have := (mem_intWindow hP).1 hx
      push_cast at this
      simp only [hx, this, and_self, ↓reduceIte]
    · have hx' : ¬ (P ≤ (x.1 : ℝ) * x.2 ∧ (x.1 : ℝ) * x.2 ≤ P + winLen P) := by
        intro h
        exact hx ((mem_intWindow hP).2 (by push_cast; exact h))
      simp only [hx, hx', ↓reduceIte, mul_zero]
  rw [hrhs, ← Finset.sum_fiberwise_of_maps_to (g := fun x : ℕ × ℕ => x.1 * x.2)
    (t := intWindow P) (fun x hx => (Finset.mem_filter.1 hx).2)]
  unfold winSum
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn1 : 1 ≤ n := by
    have := ((mem_intWindow hP).1 hn).1
    have h1 : (0 : ℝ) < n := by linarith
    exact_mod_cast h1
  have hnb : n ≤ b := by
    have := ((mem_intWindow hP).1 hn).2
    rw [hb]
    exact Nat.le_floor this
  have hfib : ((Finset.Icc 1 b ×ˢ Finset.Icc 1 b).filter
      (fun x : ℕ × ℕ => x.1 * x.2 ∈ intWindow P)).filter (fun x : ℕ × ℕ => x.1 * x.2 = n) =
      Nat.divisorsAntidiagonal n := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_product, Finset.mem_Icc, Nat.mem_divisorsAntidiagonal]
    constructor
    · rintro ⟨⟨_, _⟩, h⟩
      exact ⟨h, by omega⟩
    · rintro ⟨h, hne⟩
      have hx1 : x.1 ≠ 0 := fun h0 => by simp [h0] at h; omega
      have hx2 : x.2 ≠ 0 := fun h0 => by simp [h0] at h; omega
      have h1 : x.1 ≤ n := h ▸ Nat.le_mul_of_pos_right _ (Nat.pos_of_ne_zero hx2)
      have h2 : x.2 ≤ n := h ▸ Nat.le_mul_of_pos_left _ (Nat.pos_of_ne_zero hx1)
      exact ⟨⟨⟨⟨Nat.pos_of_ne_zero hx1, by omega⟩, Nat.pos_of_ne_zero hx2, by omega⟩, h ▸ hn⟩, h⟩
  rw [hfib, ArithmeticFunction.mul_apply]
  push_cast
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun x hx => ?_
  rw [Nat.mem_divisorsAntidiagonal] at hx
  have : (x.1 : ℝ) * x.2 = n := by exact_mod_cast hx.1
  rw [this]

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.IntegerSums -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The exponential sum estimate over integers at the scales of Vaughan's identity

`ExpSumIntegersEstimate` (MRSTT Proposition 4.2) is stated for an integer variable `n : ℤ`,
at the scale `X` with logarithms of `X`. For the Type I and Type II sums it is applied at scales
`X ∈ [P ^ (1/3), P]`; the logarithms of `X` and `P` differ by at most a factor `3`, so with
`K = 6` the hypotheses of `ExpSumIntegersEstimate` hold, and its conclusion implies
`IntSumBound` (natural variable, logarithms of `P`).
-/

namespace Singmaster

theorem intSumBound_of_expSum (hX : ExpSumIntegersEstimate) :
    ∃ c : ℝ, 0 < c ∧ c ≤ 1 / 2 ∧ ∃ B : ℝ, 0 < B ∧ ∀ ε : ℝ, 0 < ε → ε < 1 → ∀ A : ℝ, 1 ≤ A →
      ∃ C P₁ : ℝ, 1 ≤ C ∧ 8 ≤ P₁ ∧ IntSumBound ε A c B C P₁ := by
  obtain ⟨c₀, hc₀, B, hB, H⟩ := hX
  refine ⟨min c₀ (1 / 2), lt_min hc₀ (by norm_num), min_le_right _ _, B, hB,
    fun ε hε0 hε1 A hA => ?_⟩
  obtain ⟨C₀, hC₀⟩ := H ε hε0 hε1 A hA 6 (by norm_num)
  refine ⟨max 1 (|C₀| * 3 ^ A), 8, le_max_left _ _, le_rfl, ?_⟩
  intro P X N M a b j hP hj2 hj hN hM hX1 hXP hXa hab hb
  have hP0 : 0 < P := by linarith
  have hℓ : 0 < Real.log P := Real.log_pos (by linarith)
  have hX2 : 2 ≤ X := by
    refine le_trans ?_ hX1
    calc (2 : ℝ) = (8 : ℝ) ^ (1 / 3 : ℝ) := by
          rw [show (8 : ℝ) = 2 ^ (3 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
          norm_num
      _ ≤ P ^ (1 / 3 : ℝ) := Real.rpow_le_rpow (by norm_num) hP (by norm_num)
  have hX0 : 0 < X := by linarith
  have hlX : 0 < Real.log X := Real.log_pos (by linarith)
  have hlogX1 : Real.log P / 3 ≤ Real.log X := by
    have h := Real.log_le_log (Real.rpow_pos_of_pos hP0 _) hX1
    rw [Real.log_rpow hP0] at h
    linarith
  have hlogX2 : Real.log X ≤ Real.log P := Real.log_le_log hX0 hXP
  -- the hypotheses of `ExpSumIntegersEstimate` at the scale `X`
  have hs : (0 : ℝ) ≤ 3 / 2 - ε := by linarith
  have hj' : (j : ℝ) ≤ 6 * Real.log X ^ (1 / 2 : ℝ) := by
    have h1 : (Real.log P / 3) ^ (1 / 2 : ℝ) ≤ Real.log X ^ (1 / 2 : ℝ) :=
      Real.rpow_le_rpow (by linarith) hlogX1 (by norm_num)
    have h2 : Real.log P ^ (1 / 2 : ℝ) ≤ 3 * (Real.log P / 3) ^ (1 / 2 : ℝ) := by
      rw [Real.div_rpow hℓ.le (by norm_num)]
      have h3 : (1 : ℝ) ≤ 3 ^ (1 / 2 : ℝ) := Real.one_le_rpow (by norm_num) (by norm_num)
      have h4 : (3 : ℝ) ^ (1 / 2 : ℝ) ≤ 3 := by
        calc (3 : ℝ) ^ (1 / 2 : ℝ) ≤ 3 ^ (1 : ℝ) :=
              Real.rpow_le_rpow_of_exponent_le (by norm_num) (by norm_num)
          _ = 3 := Real.rpow_one 3
      have h5 : 0 < Real.log P ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hℓ _
      have h6 : 0 < (3 : ℝ) ^ (1 / 2 : ℝ) := by positivity
      rw [mul_div_assoc', le_div_iff₀ h6]
      nlinarith
    linarith
  have h3s : (3 : ℝ) ^ (3 / 2 : ℝ) ≤ 6 := by
    rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add (by norm_num), Real.rpow_one,
      ← Real.sqrt_eq_rpow]
    have : Real.sqrt 3 ≤ 2 := Real.sqrt_le_iff.2 ⟨by norm_num, by norm_num⟩
    linarith
  have hpow : Real.log P ^ (3 / 2 - ε) ≤ 6 * Real.log X ^ (3 / 2 - ε) := by
    have h1 : (Real.log P / 3) ^ (3 / 2 - ε) ≤ Real.log X ^ (3 / 2 - ε) :=
      Real.rpow_le_rpow (by linarith) hlogX1 hs
    have h2 : Real.log P ^ (3 / 2 - ε) = 3 ^ (3 / 2 - ε) * (Real.log P / 3) ^ (3 / 2 - ε) := by
      rw [← Real.mul_rpow (by norm_num) (by linarith)]
      congr 1
      ring
    have h4 : (3 : ℝ) ^ (3 / 2 - ε) ≤ 6 :=
      (Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith)).trans h3s
    have h5 : 0 ≤ (Real.log P / 3) ^ (3 / 2 - ε) := Real.rpow_nonneg (by linarith) _
    rw [h2]
    nlinarith
  have hN' : |N| ≤ Real.exp (6 * Real.log X ^ (3 / 2 - ε)) := hN.trans (Real.exp_le_exp.2 hpow)
  have hM' : |M| ≤ Real.exp (6 * Real.log X ^ (3 / 2 - ε)) := hM.trans (Real.exp_le_exp.2 hpow)
  have hb' : b ≤ X + X / Real.log X ^ (100 : ℝ) := by
    refine hb.trans (add_le_add le_rfl (div_le_div_of_nonneg_left hX0.le
      (Real.rpow_pos_of_pos hlX (100 : ℝ)) (Real.rpow_le_rpow hlX.le hlogX2 (by norm_num))))
  have hmain := hC₀ X N M a b j hX2 hj2 hj' hN' hM' hXa hab hb'
  have ha0 : 0 ≤ a := by linarith
  have hb0 : 0 ≤ b := by linarith
  have hsum : ∑ n ∈ Finset.Icc ⌈a⌉₊ ⌊b⌋₊, eC (N / n + M / (n : ℝ) ^ j) =
      ∑ n ∈ Finset.Icc ⌈a⌉ ⌊b⌋, eC (N / n + M / (n : ℝ) ^ j) := by
    refine Finset.sum_nbij (fun n : ℕ => (n : ℤ)) ?_ ?_ ?_ ?_
    · intro n hn
      simp only [Finset.mem_Icc] at hn ⊢
      rw [← Int.natCast_ceil_eq_ceil ha0, ← Int.natCast_floor_eq_floor hb0]
      exact ⟨by exact_mod_cast hn.1, by exact_mod_cast hn.2⟩
    · intro n _ m _ h
      exact Nat.cast_injective h
    · intro m hm
      simp only [Finset.mem_coe, Finset.mem_Icc] at hm
      have hm0 : 0 ≤ m := by
        have : (0 : ℤ) < ⌈a⌉ := Int.ceil_pos.2 (by linarith)
        omega
      refine ⟨m.toNat, ?_, Int.toNat_of_nonneg hm0⟩
      simp only [Finset.mem_coe, Finset.mem_Icc]
      rw [← Int.natCast_ceil_eq_ceil ha0, ← Int.natCast_floor_eq_floor hb0] at hm
      omega
    · intro n _
      simp
  rw [hsum]
  refine hmain.trans ?_
  have hF : 0 ≤ |N| / X + |M| / X ^ j := by positivity
  have h1 : (1 + (|N| / X + |M| / X ^ j)) ^ (-(min c₀ (1 / 2))) ≥
      (1 + (|N| / X + |M| / X ^ j)) ^ (-c₀) :=
    Real.rpow_le_rpow_of_exponent_le (by linarith) (by linarith [min_le_left c₀ (1 / 2)])
  have h2 : Real.log X ^ (B * A) ≤ Real.log P ^ (B * A) :=
    Real.rpow_le_rpow hlX.le hlogX2 (by positivity)
  have h3 : Real.log P ^ A ≤ 3 ^ A * Real.log X ^ A := by
    have : (Real.log P / 3) ^ A ≤ Real.log X ^ A :=
      Real.rpow_le_rpow (by linarith) hlogX1 (by linarith)
    rw [Real.div_rpow hℓ.le (by norm_num)] at this
    have h6 : 0 < (3 : ℝ) ^ A := by positivity
    rw [div_le_iff₀ h6] at this
    linarith
  have h4 : X / Real.log X ^ A ≤ 3 ^ A * X / Real.log P ^ A := by
    rw [div_le_div_iff₀ (Real.rpow_pos_of_pos hlX _) (Real.rpow_pos_of_pos hℓ _)]
    nlinarith [hX0]
  have hu : 0 ≤ X * (1 + (|N| / X + |M| / X ^ j)) ^ (-c₀) * Real.log X ^ (B * A) := by positivity
  have hCC : |C₀| ≤ max 1 (|C₀| * 3 ^ A) := by
    refine le_trans ?_ (le_max_right _ _)
    have : (1 : ℝ) ≤ 3 ^ A := Real.one_le_rpow (by norm_num) (by linarith)
    nlinarith [abs_nonneg C₀]
  have hCC3 : |C₀| * 3 ^ A ≤ max 1 (|C₀| * 3 ^ A) := le_max_right _ _
  calc C₀ * (X * (1 + (|N| / X + |M| / X ^ j)) ^ (-c₀) * Real.log X ^ (B * A) +
        X / Real.log X ^ A)
      ≤ |C₀| * (X * (1 + (|N| / X + |M| / X ^ j)) ^ (-(min c₀ (1 / 2))) * Real.log P ^ (B * A) +
        3 ^ A * X / Real.log P ^ A) := by
        refine mul_le_mul (le_abs_self C₀) ?_ (by positivity) (abs_nonneg _)
        refine add_le_add ?_ h4
        gcongr
    _ = |C₀| * (X * (1 + (|N| / X + |M| / X ^ j)) ^ (-(min c₀ (1 / 2))) * Real.log P ^ (B * A)) +
        |C₀| * 3 ^ A * (X / Real.log P ^ A) := by ring
    _ ≤ max 1 (|C₀| * 3 ^ A) * (X * (1 + (|N| / X + |M| / X ^ j)) ^ (-(min c₀ (1 / 2))) *
          Real.log P ^ (B * A)) +
        max 1 (|C₀| * 3 ^ A) * (X / Real.log P ^ A) := by
        gcongr
    _ = _ := by ring

end Singmaster
end

section
/- Singmaster.MRSTT.OscillatoryIntegral -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Oscillatory integrals with phase `A / t + B / t ^ (k+1)`

Tools shared by the integral bounds of Section 3 (`Singmaster.MRSTT.Distance.Oscillatory`) and of
the proof of Proposition 1.12 (`Singmaster.MRSTT.PrimeSums.Oscillatory`), over intervals
`[a, b] ⊆ [P, 2P]`:

* the derivative `-h / t ^ 2` of the phase, `h(t) = A + (k+1) B / t ^ k` (`hasDerivAt_oscF`);
* the first derivative test with a weight, by integration by parts (`osc_U`; compare
  Iwaniec–Kowalski, Lemma 8.9);
* a lower bound for the increments of a function whose derivative has constant sign
  (`mul_sub_le_abs_sub`);
* cutting out the stationary region where `h` is small (`osc_cut`).
-/

namespace Singmaster

open Set intervalIntegral MeasureTheory
open scoped Real

/-! ### The phase `A / t + B / t ^ (k+1)` and its derivative `-h / t ^ 2` -/

/-- `h(t) = A + (k+1) B / t ^ k`, so that the derivative of the phase is `-h / t ^ 2`. -/
noncomputable def oscH (k : ℕ) (A B t : ℝ) : ℝ := A + (k + 1) * B / t ^ k

/-- the derivative of `oscH`. -/
noncomputable def oscH' (k : ℕ) (B t : ℝ) : ℝ := -((k + 1) * k * B) / t ^ (k + 1)

lemma continuous_eC : Continuous eC := by
  unfold eC
  fun_prop

lemma hasDerivAt_inv_pow (m : ℕ) {t : ℝ} (ht : t ≠ 0) :
    HasDerivAt (fun s : ℝ => 1 / s ^ m) (-(m : ℝ) / t ^ (m + 1)) t := by
  have h := hasDerivAt_zpow (-(m : ℤ)) t (Or.inl ht)
  have heq : -(m : ℤ) - 1 = -((m + 1 : ℕ) : ℤ) := by push_cast; ring
  simpa only [heq, Int.cast_neg, Int.cast_natCast, zpow_neg, zpow_natCast,
    one_div, div_eq_mul_inv, one_mul] using h

lemma hasDerivAt_oscF (k : ℕ) (A B : ℝ) {t : ℝ} (ht : t ≠ 0) :
    HasDerivAt (fun s => A / s + B / s ^ (k + 1)) (-(oscH k A B t) / t ^ 2) t := by
  have h1 := (hasDerivAt_inv_pow 1 ht).const_mul A
  have h2 := (hasDerivAt_inv_pow (k + 1) ht).const_mul B
  have h := h1.add h2
  have hfun : (fun y : ℝ => A * (1 / y ^ 1)) + (fun y : ℝ => B * (1 / y ^ (k + 1))) =
      (fun y => A / y + B / y ^ (k + 1)) := by
    ext y
    simp [div_eq_mul_inv]
  have hder : A * (-(1 : ℝ) / t ^ ((1 : ℕ) + 1)) +
      B * (-((k + 1 : ℕ) : ℝ) / t ^ (k + 1 + 1)) = -(oscH k A B t) / t ^ 2 := by
    unfold oscH
    rcases k with _ | k
    · simp <;> field_simp <;> ring
    · field_simp <;> push_cast <;> ring
  rw [hfun] at h
  simp only [Nat.cast_one] at h
  rwa [hder] at h

lemma hasDerivAt_oscH (k : ℕ) (A B : ℝ) {t : ℝ} (ht : t ≠ 0) :
    HasDerivAt (oscH k A B) (oscH' k B t) t := by
  have h := ((hasDerivAt_inv_pow k ht).const_mul ((k + 1) * B)).const_add A
  have hfun : (fun x : ℝ => A + ((k : ℝ) + 1) * B * (1 / x ^ k)) = oscH k A B := by
    ext x
    simp [oscH, div_eq_mul_inv]
  have hder : ((k : ℝ) + 1) * B * (-(k : ℝ) / t ^ (k + 1)) = oscH' k B t := by
    unfold oscH'
    field_simp <;> ring
  rw [hfun, hder] at h
  exact h

lemma eC_hasDerivAt {f : ℝ → ℝ} {f' t : ℝ} (h : HasDerivAt f f' t) :
    HasDerivAt (fun s => eC (f s)) (2 * π * Complex.I * f' * eC (f t)) t := by
  have h1 := (h.ofReal_comp.const_mul (2 * π * Complex.I)).cexp
  exact h1.congr_deriv (by simp only [eC]; ring)

/-- First derivative test with a weight: if `|h| ≥ T` on `[a, b] ⊆ [P, 2P]`, then
`‖∫_a^b e(A / t + B / t ^ (k+1))‖ ≤ 8 P ^ 2 / T`. -/
lemma osc_U {P a b : ℝ} (hP : 1 ≤ P) (haP : P ≤ a) (hab : a ≤ b) (hb : b ≤ 2 * P)
    (k : ℕ) (A B T : ℝ) (hT : 0 < T) (hh : ∀ t ∈ Icc a b, T ≤ |oscH k A B t|) :
    ‖∫ t in a..b, eC (A / t + B / t ^ (k + 1))‖ ≤ 8 * P ^ 2 / T := by
  have hpos : ∀ t ∈ Icc a b, 0 < t := fun t ht => by linarith [ht.1]
  have hne : ∀ t ∈ Icc a b, t ≠ 0 := fun t ht => (hpos t ht).ne'
  have hh0 : ∀ t ∈ Icc a b, oscH k A B t ≠ 0 := fun t ht h0 => by
    have := hh t ht
    rw [h0, abs_zero] at this
    linarith
  have hu : uIcc a b = Icc a b := uIcc_of_le hab
  let F : ℝ → ℝ := fun s => A / s + B / s ^ (k + 1)
  let v : ℝ → ℝ := fun s => (oscH k A B s)⁻¹
  let v' : ℝ → ℝ := fun s => -(oscH' k B s) / (oscH k A B s) ^ 2
  let w : ℝ → ℝ := fun s => s ^ 2 * v s
  let w' : ℝ → ℝ := fun s => 2 * s * v s + s ^ 2 * v' s
  have hv : ∀ t ∈ Icc a b, HasDerivAt v (v' t) t := fun t ht =>
    (hasDerivAt_oscH k A B (hne t ht)).inv (hh0 t ht)
  have hw : ∀ t ∈ Icc a b, HasDerivAt w (w' t) t := by
    intro t ht
    have h := (hasDerivAt_pow 2 t).mul (hv t ht)
    refine h.congr_deriv ?_
    simp only [w']
    push_cast
    ring
  have hFd : ∀ t ∈ Icc a b, HasDerivAt F (-(oscH k A B t) / t ^ 2) t := fun t ht =>
    hasDerivAt_oscF k A B (hne t ht)
  -- continuity
  have hcF : ContinuousOn F (Icc a b) := fun t ht => (hFd t ht).continuousAt.continuousWithinAt
  have hch : ContinuousOn (oscH k A B) (Icc a b) := fun t ht =>
    (hasDerivAt_oscH k A B (hne t ht)).continuousAt.continuousWithinAt
  have hch' : ContinuousOn (oscH' k B) (Icc a b) := by
    unfold oscH'
    fun_prop (disch := exact fun t ht => pow_ne_zero _ (hne t ht))
  have hcv : ContinuousOn v (Icc a b) := hch.inv₀ hh0
  have hcv' : ContinuousOn v' (Icc a b) :=
    hch'.neg.div (hch.pow 2) (fun t ht => pow_ne_zero _ (hh0 t ht))
  have hcw : ContinuousOn w (Icc a b) := by
    change ContinuousOn (fun s => s ^ 2 * v s) _
    exact ContinuousOn.mul (f := fun s : ℝ => s ^ 2) (g := v) (continuousOn_id.pow 2) hcv
  have hcw' : ContinuousOn w' (Icc a b) := by
    have h1 : ContinuousOn (fun s : ℝ => 2 * s * v s) (Icc a b) :=
      ContinuousOn.mul (f := fun s : ℝ => 2 * s) (g := v) (continuousOn_id.const_mul 2) hcv
    have h2 : ContinuousOn (fun s : ℝ => s ^ 2 * v' s) (Icc a b) :=
      ContinuousOn.mul (f := fun s : ℝ => s ^ 2) (g := v') (continuousOn_id.pow 2) hcv'
    exact h1.add h2
  have hcE : ContinuousOn (fun t => eC (F t)) (Icc a b) := continuous_eC.comp_continuousOn hcF
  have hint1 : IntervalIntegrable (fun t => eC (F t)) volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    exact hcE.integrableOn_Icc
  have hint2 : IntervalIntegrable (fun t => ((w' t : ℝ) : ℂ) * eC (F t)) volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    exact (Complex.continuous_ofReal.comp_continuousOn hcw').mul hcE |>.integrableOn_Icc
  -- the antiderivative
  have hG : ∀ t ∈ uIcc a b, HasDerivAt (fun s => ((w s : ℝ) : ℂ) * eC (F s))
      ((((w' t : ℝ) : ℂ) - 2 * π * Complex.I) * eC (F t)) t := by
    intro t ht
    rw [hu] at ht
    have h1 := (hw t ht).ofReal_comp.mul (eC_hasDerivAt (hFd t ht))
    refine h1.congr_deriv ?_
    have hwF : (w t : ℝ) * (-(oscH k A B t) / t ^ 2) = -1 := by
      have := hh0 t ht
      have := hne t ht
      simp only [w, v]
      field_simp
    have hwF' : ((w t : ℝ) : ℂ) * (((-(oscH k A B t) / t ^ 2 : ℝ)) : ℂ) = -1 := by
      exact_mod_cast hwF
    linear_combination ((2 * π * Complex.I * eC (F t)) : ℂ) * hwF'
  have hint3 : IntervalIntegrable
      (fun t => (((w' t : ℝ) : ℂ) - 2 * π * Complex.I) * eC (F t)) volume a b := by
    have : (fun t => (((w' t : ℝ) : ℂ) - 2 * π * Complex.I) * eC (F t)) =
        fun t => ((w' t : ℝ) : ℂ) * eC (F t) - (2 * π * Complex.I) * eC (F t) := by
      ext t; ring
    rw [this]
    exact hint2.sub (hint1.const_mul _)
  have hftc := integral_eq_sub_of_hasDerivAt hG hint3
  have hsplit : ∫ t in a..b, (((w' t : ℝ) : ℂ) - 2 * π * Complex.I) * eC (F t) =
      (∫ t in a..b, ((w' t : ℝ) : ℂ) * eC (F t)) -
        (2 * π * Complex.I) * ∫ t in a..b, eC (F t) := by
    have : (fun t => (((w' t : ℝ) : ℂ) - 2 * π * Complex.I) * eC (F t)) =
        fun t => ((w' t : ℝ) : ℂ) * eC (F t) - (2 * π * Complex.I) * eC (F t) := by
      ext t; ring
    rw [this, integral_sub hint2 (hint1.const_mul _), intervalIntegral.integral_const_mul]
  -- bounds
  have hvb : ∀ t ∈ Icc a b, |v t| ≤ T⁻¹ := fun t ht => by
    simp only [v]
    rw [abs_inv]
    exact inv_anti₀ hT (hh t ht)
  have htb : ∀ t ∈ Icc a b, t ≤ 2 * P := fun t ht => ht.2.trans hb
  have hwb : ∀ t ∈ Icc a b, |w t| ≤ 4 * P ^ 2 * T⁻¹ := by
    intro t ht
    simp only [w]
    rw [abs_mul, abs_of_nonneg (sq_nonneg t)]
    have h0 : t ^ 2 ≤ 4 * P ^ 2 := by nlinarith [htb t ht, (hpos t ht).le]
    calc t ^ 2 * |v t| ≤ (4 * P ^ 2) * T⁻¹ :=
          mul_le_mul h0 (hvb t ht) (abs_nonneg _) (by positivity)
      _ = _ := rfl
  -- the sign of `v'`
  obtain ⟨σ, hσ, hσv⟩ : ∃ σ : ℝ, |σ| = 1 ∧ ∀ t ∈ Icc a b, |v' t| = σ * v' t := by
    have hv'eq : ∀ t ∈ Icc a b, v' t = ((k + 1) * k * B) *
        (1 / (t ^ (k + 1) * (oscH k A B t) ^ 2)) := by
      intro t ht
      have := hne t ht
      have := hh0 t ht
      simp only [v', oscH']
      field_simp
    have hpp : ∀ t ∈ Icc a b, 0 ≤ 1 / (t ^ (k + 1) * (oscH k A B t) ^ 2) := fun t ht => by
      have := (hpos t ht).le
      positivity
    by_cases hB : 0 ≤ B
    · refine ⟨1, by simp, fun t ht => ?_⟩
      rw [one_mul, abs_of_nonneg]
      rw [hv'eq t ht]
      exact mul_nonneg (by positivity) (hpp t ht)
    · refine ⟨-1, by simp, fun t ht => ?_⟩
      rw [neg_one_mul, abs_of_nonpos]
      rw [hv'eq t ht]
      exact mul_nonpos_of_nonpos_of_nonneg
        (mul_nonpos_of_nonneg_of_nonpos (by positivity) (not_le.1 hB).le) (hpp t ht)
  have hint_abs : IntervalIntegrable (fun t => |v' t|) volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    exact hcv'.abs.integrableOn_Icc
  have hint_v' : IntervalIntegrable v' volume a b := by
    rw [intervalIntegrable_iff_integrableOn_Icc_of_le hab]
    exact hcv'.integrableOn_Icc
  have hvv : ∫ t in a..b, v' t = v b - v a :=
    integral_eq_sub_of_hasDerivAt (fun t ht => hv t (hu ▸ ht)) hint_v'
  have hvab : |v b - v a| ≤ 2 * T⁻¹ := by
    have h1 := hvb b ⟨hab, le_rfl⟩
    have h2 := hvb a ⟨le_rfl, hab⟩
    calc |v b - v a| ≤ |v b| + |v a| := abs_sub _ _
      _ ≤ 2 * T⁻¹ := by linarith
  have hiabs : ∫ t in a..b, |v' t| ≤ 2 * T⁻¹ := by
    have : ∫ t in a..b, |v' t| = σ * ∫ t in a..b, v' t := by
      rw [← intervalIntegral.integral_const_mul]
      exact integral_congr (fun t ht => hσv t (hu ▸ ht))
    rw [this, hvv]
    calc σ * (v b - v a) ≤ |σ * (v b - v a)| := le_abs_self _
      _ = |v b - v a| := by rw [abs_mul, hσ, one_mul]
      _ ≤ _ := hvab
  -- bound on ∫ w' e(F)
  have hJ : ‖∫ t in a..b, ((w' t : ℝ) : ℂ) * eC (F t)‖ ≤ 12 * P ^ 2 * T⁻¹ := by
    have hg : IntervalIntegrable (fun t => 4 * P * T⁻¹ + 4 * P ^ 2 * |v' t|) volume a b :=
      (intervalIntegrable_const).add (hint_abs.const_mul _)
    refine (norm_integral_le_of_norm_le hab (Filter.Eventually.of_forall ?_) hg).trans ?_
    · intro t ht
      have ht' : t ∈ Icc a b := ⟨ht.1.le, ht.2⟩
      rw [norm_mul, Complex.norm_real, norm_eC, mul_one, Real.norm_eq_abs]
      have hv1 := hvb t ht'
      have hv2 := hσv t ht'
      have ht0 := (hpos t ht').le
      have ht2 := htb t ht'
      have h3 : t ^ 2 ≤ 4 * P ^ 2 := by nlinarith
      calc |w' t| ≤ |2 * t * v t| + |t ^ 2 * v' t| := abs_add_le _ _
        _ = 2 * t * |v t| + t ^ 2 * |v' t| := by
          rw [abs_mul (2 * t), abs_mul (t ^ 2), abs_of_nonneg (by positivity : (0 : ℝ) ≤ 2 * t),
            abs_of_nonneg (sq_nonneg t)]
        _ ≤ 4 * P * T⁻¹ + 4 * P ^ 2 * |v' t| := by
          have e1 : 2 * t * |v t| ≤ 4 * P * T⁻¹ :=
            mul_le_mul (by linarith) hv1 (abs_nonneg _) (by positivity)
          have e2 : t ^ 2 * |v' t| ≤ 4 * P ^ 2 * |v' t| :=
            mul_le_mul_of_nonneg_right h3 (abs_nonneg _)
          linarith
    · rw [integral_add (intervalIntegrable_const) (hint_abs.const_mul _),
        intervalIntegral.integral_const, smul_eq_mul, intervalIntegral.integral_const_mul]
      have hba : b - a ≤ P := by linarith
      have hTi : 0 < T⁻¹ := inv_pos.2 hT
      have e1 : (b - a) * (4 * P * T⁻¹) ≤ P * (4 * P * T⁻¹) :=
        mul_le_mul_of_nonneg_right hba (by positivity)
      have e2 : 4 * P ^ 2 * ∫ t in a..b, |v' t| ≤ 4 * P ^ 2 * (2 * T⁻¹) :=
        mul_le_mul_of_nonneg_left hiabs (by positivity)
      nlinarith
  -- conclude
  have hE : (2 * π * Complex.I) * ∫ t in a..b, eC (F t) =
      (∫ t in a..b, ((w' t : ℝ) : ℂ) * eC (F t)) -
        ((((w b : ℝ) : ℂ) * eC (F b)) - (((w a : ℝ) : ℂ) * eC (F a))) := by
    rw [← hftc, hsplit]; ring
  have hnorm : 2 * π * ‖∫ t in a..b, eC (F t)‖ ≤ 20 * (P ^ 2 * T⁻¹) := by
    have h1 : ‖(2 * π * Complex.I) * ∫ t in a..b, eC (F t)‖ =
        2 * π * ‖∫ t in a..b, eC (F t)‖ := by
      rw [norm_mul]
      congr 1
      rw [norm_mul, norm_mul]
      simp [abs_of_pos Real.pi_pos]
    rw [← h1, hE]
    have hGb : ‖((w b : ℝ) : ℂ) * eC (F b)‖ ≤ 4 * P ^ 2 * T⁻¹ := by
      rw [norm_mul, norm_eC, mul_one, Complex.norm_real, Real.norm_eq_abs]
      exact hwb b ⟨hab, le_rfl⟩
    have hGa : ‖((w a : ℝ) : ℂ) * eC (F a)‖ ≤ 4 * P ^ 2 * T⁻¹ := by
      rw [norm_mul, norm_eC, mul_one, Complex.norm_real, Real.norm_eq_abs]
      exact hwb a ⟨le_rfl, hab⟩
    calc _ ≤ ‖∫ t in a..b, ((w' t : ℝ) : ℂ) * eC (F t)‖ +
          ‖((w b : ℝ) : ℂ) * eC (F b) - ((w a : ℝ) : ℂ) * eC (F a)‖ := norm_sub_le _ _
      _ ≤ _ := by
        have := norm_sub_le (((w b : ℝ) : ℂ) * eC (F b)) (((w a : ℝ) : ℂ) * eC (F a))
        nlinarith
  have hX : 0 ≤ P ^ 2 * T⁻¹ := by positivity
  have hpi : 3 < π := Real.pi_gt_three
  have hnn := norm_nonneg (∫ t in a..b, eC (F t))
  rw [div_eq_mul_inv]
  nlinarith

/-! ### Lower bound for increments of a function with derivative of one sign -/

lemma mul_sub_le_abs_sub {g g' : ℝ → ℝ} {a b μ : ℝ}
    (hg : ∀ t ∈ Icc a b, HasDerivAt g (g' t) t)
    (hs : (∀ t ∈ Icc a b, μ ≤ g' t) ∨ (∀ t ∈ Icc a b, g' t ≤ -μ)) {s t : ℝ}
    (hs' : s ∈ Icc a b) (ht : t ∈ Icc a b) (hst : t ≤ s) :
    μ * (s - t) ≤ |g s - g t| := by
  have hint : interior (Icc a b) = Ioo a b := interior_Icc
  rcases hs with hs | hs
  · have hmono : MonotoneOn (fun x => g x - μ * x) (Icc a b) := by
      refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc a b) (f' := fun x => g' x - μ * 1)
        ?_ ?_ ?_
      · intro x hx
        exact ((hg x hx).sub (hasDerivAt_id x |>.const_mul μ)).continuousAt.continuousWithinAt
      · intro x hx
        rw [hint] at hx
        exact ((hg x (Ioo_subset_Icc_self hx)).sub
          ((hasDerivAt_id x).const_mul μ)).hasDerivWithinAt
      · intro x hx
        rw [hint] at hx
        have := hs x (Ioo_subset_Icc_self hx)
        simp only [mul_one]; linarith
    have := hmono ht hs' hst
    simp only at this
    have h2 := le_abs_self (g s - g t)
    nlinarith
  · have hmono : MonotoneOn (fun x => -g x - μ * x) (Icc a b) := by
      refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc a b)
        (f' := fun x => -g' x - μ * 1) ?_ ?_ ?_
      · intro x hx
        exact ((hg x hx).neg.sub (hasDerivAt_id x |>.const_mul μ)).continuousAt.continuousWithinAt
      · intro x hx
        rw [hint] at hx
        exact ((hg x (Ioo_subset_Icc_self hx)).neg.sub
          ((hasDerivAt_id x).const_mul μ)).hasDerivWithinAt
      · intro x hx
        rw [hint] at hx
        have := hs x (Ioo_subset_Icc_self hx)
        simp only [mul_one]; linarith
    have := hmono ht hs' hst
    simp only at this
    have h2 := neg_le_abs (g s - g t)
    nlinarith

/-! ### Numerical facts about the interval -/

lemma osc_one_lt {P : ℝ} (hP0 : 0 < P) (hP : 4 ≤ Real.log P) : 1 < P :=
  (Real.log_pos_iff hP0.le).1 (by linarith)

lemma osc_pow_le {P : ℝ} (hP0 : 0 < P) (hP : 4 ≤ Real.log P) {k : ℕ}
    (hk : (k : ℝ) ≤ Real.log P ^ (99 : ℝ)) {t : ℝ} (ht0 : P ≤ t)
    (ht : t ≤ P + P / Real.log P ^ (100 : ℝ)) : t ^ k ≤ 2 * P ^ k := by
  have hL0 : 0 < Real.log P := by linarith
  have h99 : 0 < Real.log P ^ (99 : ℝ) := Real.rpow_pos_of_pos hL0 _
  have hD : Real.log P ^ (100 : ℝ) = Real.log P ^ (99 : ℝ) * Real.log P := by
    rw [← Real.rpow_add_one hL0.ne']; norm_num
  have hx : (k : ℝ) * (1 / Real.log P ^ (100 : ℝ)) ≤ 1 / 4 := by
    rw [hD, mul_one_div, div_le_iff₀ (by positivity)]
    nlinarith
  have hx0 : 0 ≤ 1 / Real.log P ^ (100 : ℝ) := by positivity
  have h1 : t ≤ P * (1 + 1 / Real.log P ^ (100 : ℝ)) := by
    have : P * (1 + 1 / Real.log P ^ (100 : ℝ)) = P + P / Real.log P ^ (100 : ℝ) := by ring
    linarith
  have h2 : t ^ k ≤ (P * (1 + 1 / Real.log P ^ (100 : ℝ))) ^ k :=
    pow_le_pow_left₀ (by linarith) h1 k
  have h3 : (1 + 1 / Real.log P ^ (100 : ℝ)) ^ k ≤ 2 := by
    calc (1 + 1 / Real.log P ^ (100 : ℝ)) ^ k
        ≤ (Real.exp (1 / Real.log P ^ (100 : ℝ))) ^ k :=
          pow_le_pow_left₀ (by positivity)
            (by linarith [Real.add_one_le_exp (1 / Real.log P ^ (100 : ℝ))]) k
      _ = Real.exp ((k : ℝ) * (1 / Real.log P ^ (100 : ℝ))) := (Real.exp_nat_mul _ _).symm
      _ ≤ Real.exp (1 / 4) := Real.exp_le_exp.2 hx
      _ ≤ 2 := by
        have := Real.exp_bound_div_one_sub_of_interval' (x := 1 / 4) (by norm_num) (by norm_num)
        linarith [show (1 : ℝ) / (1 - 1 / 4) ≤ 2 by norm_num]
  calc t ^ k ≤ (P * (1 + 1 / Real.log P ^ (100 : ℝ))) ^ k := h2
    _ = P ^ k * (1 + 1 / Real.log P ^ (100 : ℝ)) ^ k := mul_pow _ _ _
    _ ≤ P ^ k * 2 := mul_le_mul_of_nonneg_left h3 (by positivity)
    _ = 2 * P ^ k := mul_comm _ _

/-! ### The integrand is continuous -/

lemma osc_integrable (k : ℕ) (A B : ℝ) {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    IntervalIntegrable (fun t => eC (A / t + B / t ^ (k + 1))) volume x y := by
  refine ContinuousOn.intervalIntegrable ?_
  have hF : ContinuousOn (fun t : ℝ => A / t + B / t ^ (k + 1)) (uIcc x y) := by
    intro t ht
    have : 0 < t := lt_of_lt_of_le (lt_min hx hy) ht.1
    exact (hasDerivAt_oscF k A B this.ne').continuousAt.continuousWithinAt
  exact continuous_eC.comp_continuousOn hF

/-! ### Cutting out the stationary region -/

/-- If `|h'| ≥ μ` with a fixed sign, the set where `|h| < T` has length `≤ 4 T / μ`; the rest is
handled by `osc_U`. -/
lemma osc_cut {P a b : ℝ} (hP : 1 ≤ P) (haP : P ≤ a) (hab : a ≤ b) (hb : b ≤ 2 * P)
    (k : ℕ) (A B T μ : ℝ) (hT : 0 < T) (hμ : 0 < μ)
    (hsign : (∀ t ∈ Icc a b, μ ≤ oscH' k B t) ∨ (∀ t ∈ Icc a b, oscH' k B t ≤ -μ)) :
    ‖∫ t in a..b, eC (A / t + B / t ^ (k + 1))‖ ≤ 16 * P ^ 2 / T + 4 * T / μ := by
  have hpos : ∀ t ∈ Icc a b, 0 < t := fun t ht => by linarith [ht.1]
  have hX : 0 ≤ 8 * P ^ 2 / T := by positivity
  have hY : 0 ≤ 4 * T / μ := by positivity
  by_cases hex : ∃ c ∈ Icc a b, |oscH k A B c| < T
  · obtain ⟨c, hc, hcT⟩ := hex
    have hd : ∀ t ∈ Icc a b, HasDerivAt (oscH k A B) (oscH' k B t) t := fun t ht =>
      hasDerivAt_oscH k A B (hpos t ht).ne'
    set r := 2 * T / μ with hr
    have hr0 : 0 < r := by positivity
    have hμr : μ * r = 2 * T := by rw [hr]; field_simp
    have hlow : ∀ t ∈ Icc a b, t ≤ c - r → T ≤ |oscH k A B t| := by
      intro t ht htc
      have h1 := mul_sub_le_abs_sub hd hsign hc ht (by linarith : t ≤ c)
      have h2 : μ * r ≤ μ * (c - t) := mul_le_mul_of_nonneg_left (by linarith) hμ.le
      have h3 := abs_sub (oscH k A B c) (oscH k A B t)
      linarith
    have hhigh : ∀ t ∈ Icc a b, c + r ≤ t → T ≤ |oscH k A B t| := by
      intro t ht htc
      have h1 := mul_sub_le_abs_sub hd hsign ht hc (by linarith : c ≤ t)
      have h2 : μ * r ≤ μ * (t - c) := mul_le_mul_of_nonneg_left (by linarith) hμ.le
      have h3 := abs_sub (oscH k A B t) (oscH k A B c)
      linarith
    obtain ⟨α, haα, hαc, hcα, hL⟩ : ∃ α, a ≤ α ∧ α ≤ c ∧ c - r ≤ α ∧
        ‖∫ t in a..α, eC (A / t + B / t ^ (k + 1))‖ ≤ 8 * P ^ 2 / T := by
      by_cases hca : c - r ≤ a
      · exact ⟨a, le_rfl, hc.1, hca, by simp [hX]⟩
      · rw [not_le] at hca
        refine ⟨c - r, hca.le, by linarith, le_rfl, ?_⟩
        refine osc_U hP haP hca.le (by linarith [hc.2]) k A B T hT (fun t ht => hlow t ?_ ht.2)
        exact ⟨ht.1, by linarith [ht.2, hc.2]⟩
    obtain ⟨β, hcβ, hβb, hβc, hR⟩ : ∃ β, c ≤ β ∧ β ≤ b ∧ β ≤ c + r ∧
        ‖∫ t in β..b, eC (A / t + B / t ^ (k + 1))‖ ≤ 8 * P ^ 2 / T := by
      by_cases hcb : b ≤ c + r
      · exact ⟨b, hc.2, le_rfl, hcb, by simp [hX]⟩
      · rw [not_le] at hcb
        refine ⟨c + r, by linarith, hcb.le, le_rfl, ?_⟩
        refine osc_U hP (by linarith [hc.1]) hcb.le hb k A B T hT (fun t ht => hhigh t ?_ ht.1)
        exact ⟨by linarith [ht.1, hc.1], ht.2⟩
    have hmid : ‖∫ t in α..β, eC (A / t + B / t ^ (k + 1))‖ ≤ 4 * T / μ := by
      have := intervalIntegral.norm_integral_le_of_norm_le_const
        (f := fun t => eC (A / t + B / t ^ (k + 1))) (a := α) (b := β) (C := 1)
        (fun x _ => (norm_eC _).le)
      rw [abs_of_nonneg (by linarith)] at this
      have e : 4 * T / μ = 2 * r := by rw [hr]; ring
      rw [e]
      linarith
    have hαI : α ∈ Icc a b := ⟨haα, hαc.trans hc.2⟩
    have hβI : β ∈ Icc a b := ⟨hc.1.trans hcβ, hβb⟩
    have hii : ∀ x ∈ Icc a b, ∀ y ∈ Icc a b,
        IntervalIntegrable (fun t => eC (A / t + B / t ^ (k + 1))) volume x y :=
      fun x hx y hy => osc_integrable k A B (hpos x hx) (hpos y hy)
    have hsplit : ∫ t in a..b, eC (A / t + B / t ^ (k + 1)) =
        ((∫ t in a..α, eC (A / t + B / t ^ (k + 1))) +
          ∫ t in α..β, eC (A / t + B / t ^ (k + 1))) +
          ∫ t in β..b, eC (A / t + B / t ^ (k + 1)) := by
      rw [integral_add_adjacent_intervals (hii a ⟨le_rfl, hab⟩ α hαI) (hii α hαI β hβI),
        integral_add_adjacent_intervals
          ((hii a ⟨le_rfl, hab⟩ α hαI).trans (hii α hαI β hβI)) (hii β hβI b ⟨hab, le_rfl⟩)]
    rw [hsplit]
    calc _ ≤ ‖(∫ t in a..α, eC (A / t + B / t ^ (k + 1))) +
          ∫ t in α..β, eC (A / t + B / t ^ (k + 1))‖ +
          ‖∫ t in β..b, eC (A / t + B / t ^ (k + 1))‖ := norm_add_le _ _
      _ ≤ (‖∫ t in a..α, eC (A / t + B / t ^ (k + 1))‖ +
          ‖∫ t in α..β, eC (A / t + B / t ^ (k + 1))‖) +
          ‖∫ t in β..b, eC (A / t + B / t ^ (k + 1))‖ := by
        gcongr; exact norm_add_le _ _
      _ ≤ 16 * P ^ 2 / T + 4 * T / μ := by
        have : 16 * P ^ 2 / T = 8 * P ^ 2 / T + 8 * P ^ 2 / T := by ring
        linarith
  · push Not at hex
    have := osc_U hP haP hab hb k A B T hT (fun t ht => hex t ht)
    have e : 16 * P ^ 2 / T = 8 * P ^ 2 / T + 8 * P ^ 2 / T := by ring
    linarith

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.Oscillatory -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The oscillatory integral for large phase

MRSTT, proof of Proposition 1.12 (i): if `F = |N| / P + |M| / P ^ j` is large, the integral
`∫_P^{P + L} e(N / t + M / t ^ j) dt` is `≪ P log^{-A} P`.

The first derivative test with a weight and the cutting out of the stationary region
(`Singmaster.MRSTT.OscillatoryIntegral`) are applied to the phase `N / t + M / t ^ (k+1)`, whose
derivative is `-h / t ^ 2`, `h = N + (k+1) M / t ^ k`.
-/

namespace Singmaster

open Set intervalIntegral MeasureTheory
open scoped Real

/-! ### The estimate -/

private lemma osc_core {P : ℝ} (hP0 : 0 < P) (hP : 4 ≤ Real.log P) {k : ℕ} (hk1 : 1 ≤ k)
    (hjL : ((k + 1 : ℕ) : ℝ) ≤ Real.log P ^ (99 : ℝ)) (N M s : ℝ) (hs1 : 1 ≤ s)
    (hF : s ^ 2 ≤ |N| / P + |M| / P ^ (k + 1)) :
    ‖∫ t in P..(P + P / Real.log P ^ (100 : ℝ)), eC (N / t + M / t ^ (k + 1))‖ ≤ 36 * P / s := by
  have hP1 := osc_one_lt hP0 hP
  have hL0 : 0 < Real.log P := by linarith
  have hD1 : 1 ≤ Real.log P ^ (100 : ℝ) := Real.one_le_rpow (by linarith) (by norm_num)
  have hX0 : 0 ≤ P / Real.log P ^ (100 : ℝ) := by positivity
  have hXP : P / Real.log P ^ (100 : ℝ) ≤ P := div_le_self hP0.le hD1
  have hs0 : 0 < s := by linarith
  have hkR : (1 : ℝ) ≤ k := by exact_mod_cast hk1
  have hPk : 0 < P ^ k := pow_pos hP0 k
  set v : ℝ := |M| / P ^ k with hv
  have hv0 : 0 ≤ v := by positivity
  have hMv : |M| = v * P ^ k := by rw [hv]; field_simp
  have hFP : (|N| / P + |M| / P ^ (k + 1)) * P = |N| + v := by
    rw [hv]; field_simp; ring
  have hFP' : s ^ 2 * P ≤ |N| + v := by
    rw [← hFP]; exact mul_le_mul_of_nonneg_right hF hP0.le
  have hss : s ≤ s ^ 2 := by nlinarith
  by_cases hcase : 2 * ((k : ℝ) + 1) * v ≤ |N|
  · -- the phase is large through `N`
    have h4v : 4 * v ≤ |N| := by nlinarith
    have hN : 4 * P * s ≤ 5 * |N| := by nlinarith
    have hNpos : 0 < |N| := by nlinarith
    have hT : 0 < |N| / 2 := by positivity
    have hU := osc_U (a := P) (b := P + P / Real.log P ^ (100 : ℝ)) hP1.le le_rfl
      (by linarith) (by linarith) k N M (|N| / 2) hT (by
      intro t ht
      have ht0 : 0 < t := by linarith [ht.1]
      have htk : P ^ k ≤ t ^ k := pow_le_pow_left₀ hP0.le ht.1 k
      have htk0 : 0 < t ^ k := pow_pos ht0 k
      have h1 : |((k : ℝ) + 1) * M / t ^ k| ≤ ((k : ℝ) + 1) * v := by
        rw [abs_div, abs_mul, abs_of_pos htk0, abs_of_nonneg (by positivity : (0 : ℝ) ≤ k + 1),
          hv, mul_div_assoc']
        refine div_le_div_of_nonneg_left (by positivity) hPk htk
      have h2 : |N| - |((k : ℝ) + 1) * M / t ^ k| ≤ |oscH k N M t| := by
        unfold oscH
        have := abs_sub_abs_le_abs_sub N (-(((k : ℝ) + 1) * M / t ^ k))
        rw [sub_neg_eq_add, abs_neg] at this
        exact this
      linarith)
    refine hU.trans ?_
    rw [div_le_div_iff₀ hT hs0]
    nlinarith [mul_pos hP0 hs0, mul_pos hP0 hNpos]
  · -- the phase is large through `M`
    push Not at hcase
    have hFP2 : (2 / 5 : ℝ) * (s ^ 2 * P) ≤ ((k : ℝ) + 1) * k * v := by
      have h1 : (2 : ℝ) * (2 * k + 3) ≤ 5 * (((k : ℝ) + 1) * k) := by nlinarith
      nlinarith
    have key : ∀ t ∈ Icc P (P + P / Real.log P ^ (100 : ℝ)),
        s ^ 2 / 5 * t ^ (k + 1) ≤ ((k : ℝ) + 1) * k * |M| := by
      intro t ht
      have hp := osc_pow_le hP0 hP hjL ht.1 ht.2
      have h3 : s ^ 2 / 5 * t ^ (k + 1) ≤ s ^ 2 / 5 * (2 * P ^ (k + 1)) :=
        mul_le_mul_of_nonneg_left hp (by positivity)
      have h4 : s ^ 2 / 5 * (2 * P ^ (k + 1)) = (2 / 5 : ℝ) * (s ^ 2 * P) * P ^ k := by ring
      have h5 : (2 / 5 : ℝ) * (s ^ 2 * P) * P ^ k ≤ ((k : ℝ) + 1) * k * v * P ^ k :=
        mul_le_mul_of_nonneg_right hFP2 hPk.le
      rw [hMv]
      linarith
    have hT : 0 < P * s := by positivity
    have hμ : 0 < s ^ 2 / 5 := by positivity
    refine (osc_cut hP1.le le_rfl (by linarith) (by linarith) k N M (P * s) (s ^ 2 / 5) hT hμ
      ?_).trans ?_
    · rcases le_or_gt 0 M with hM0 | hM0
      · right
        intro t ht
        have ht0 : 0 < t := by linarith [ht.1]
        have := key t ht
        rw [abs_of_nonneg hM0] at this
        unfold oscH'
        rw [neg_div, neg_le_neg_iff, le_div_iff₀ (pow_pos ht0 _)]
        linarith
      · left
        intro t ht
        have ht0 : 0 < t := by linarith [ht.1]
        have := key t ht
        rw [abs_of_neg hM0] at this
        unfold oscH'
        have e : -(((k : ℝ) + 1) * k * M) / t ^ (k + 1) =
            (((k : ℝ) + 1) * k * -M) / t ^ (k + 1) := by ring
        rw [e, le_div_iff₀ (pow_pos ht0 _)]
        linarith
    · have : 16 * P ^ 2 / (P * s) + 4 * (P * s) / (s ^ 2 / 5) = 36 * P / s := by
        field_simp; ring
      rw [this]

theorem bigF_integral (A : ℝ) :
    ∃ T C P₁ : ℝ, 0 ≤ T ∧ 0 ≤ C ∧ ∀ (P N M : ℝ) (j : ℕ), P₁ ≤ P → 2 ≤ j →
      (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) → Real.log P ^ T ≤ sizeF P N M j →
      ‖phaseInt P N M j‖ ≤ C * P / Real.log P ^ A := by
  refine ⟨2 * max A 0, 36, Real.exp 4, by positivity, by norm_num, ?_⟩
  intro P N M j hP hj hjL hF
  have hP0 : 0 < P := lt_of_lt_of_le (Real.exp_pos 4) hP
  have hlog : 4 ≤ Real.log P := by
    calc (4 : ℝ) = Real.log (Real.exp 4) := (Real.log_exp 4).symm
      _ ≤ Real.log P := Real.log_le_log (Real.exp_pos 4) hP
  have hL1 : 1 ≤ Real.log P := by linarith
  obtain ⟨k, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
  have hk1 : 1 ≤ k := by omega
  have hjL' : ((k + 1 : ℕ) : ℝ) ≤ Real.log P ^ (99 : ℝ) :=
    hjL.trans (Real.rpow_le_rpow_of_exponent_le hL1 (by norm_num))
  have hs1 : 1 ≤ Real.log P ^ max A 0 := Real.one_le_rpow hL1 (le_max_right _ _)
  have hs2 : (Real.log P ^ max A 0) ^ 2 = Real.log P ^ (2 * max A 0) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by linarith)]
    norm_num
    ring_nf
  have hcore := osc_core hP0 hlog hk1 hjL' N M (Real.log P ^ max A 0) hs1
    (by rw [hs2]; exact hF)
  unfold phaseInt phaseF winLen
  refine hcore.trans ?_
  exact div_le_div_of_nonneg_left (by positivity) (by positivity)
    (Real.rpow_le_rpow_of_exponent_le hL1 (le_max_left _ _))

end Singmaster
end

section
/- Singmaster.MRSTT.PNT -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); see LICENSE-SingmasterBounds.
-- The original used StrongPNT. Use MediumPNT and a general positive-power estimate instead.
-- Both original theorem statements, including the power-of-log PNT, are preserved.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The prime number theorem with a power-of-log error term

MRSTT use "the prime number theorem with classical error term" in the proof of Proposition 1.12
(the case `F ≤ log^{CA} P`, and to count the primes in `[P, P + P log^{-100} P]`). This file
derives the needed form from `MediumPNT` of PrimeNumberTheoremAnd,
`ψ(x) - x = O(x exp(-c (log x)^{1/10}))`:

`abs_psi_sub_self_le`: for `A ≥ 0` there is `C` with `|ψ(x) - x| ≤ C x / (log x)^A` for all
`x ≥ 2`.
-/

namespace Singmaster

open Filter Real
open scoped Asymptotics
def LtsQuantPNT : Prop := ∃ c : ℝ, 0 < c ∧ (Chebyshev.psi - id) =O[atTop]
    fun x : ℝ => x * exp (-c * (log x) ^ ((1 : ℝ) / 10))

open Real Filter Asymptotics

/-- `exp(-c (log x)^{1/d}) = o((log x)^{-A})` for every `A`. -/
theorem exp_neg_log_recip_isLittleO {d : ℝ} (hd : 0 < d) {c : ℝ} (hc : 0 < c) (A : ℝ) :
    (fun x : ℝ => Real.exp (-c * Real.log x ^ (1 / d : ℝ))) =o[atTop]
      fun x => (Real.log x ^ A)⁻¹ := by
  have hv : Tendsto (fun x : ℝ => Real.log x ^ (1 / d : ℝ)) atTop atTop :=
    (tendsto_rpow_atTop (by positivity)).comp tendsto_log_atTop
  have h0 : Tendsto (fun v : ℝ => v ^ (d * A) / Real.exp (c * v)) atTop (nhds 0) :=
    (isLittleO_rpow_exp_pos_mul_atTop (d * A) hc).tendsto_div_nhds_zero
  have h1 := h0.comp hv
  rw [isLittleO_iff_tendsto']
  · refine h1.congr' ?_
    filter_upwards [eventually_gt_atTop (1 : ℝ)] with x hx
    have hlog : 0 < Real.log x := Real.log_pos hx
    simp only [Function.comp_apply, div_inv_eq_mul]
    rw [← Real.rpow_mul hlog.le, show (1 / d : ℝ) * (d * A) = A by field_simp, div_eq_mul_inv,
      ← Real.exp_neg, neg_mul, mul_comm]
  · filter_upwards [eventually_gt_atTop (1 : ℝ)] with x hx h
    have hlog : 0 < Real.log x := Real.log_pos hx
    exact absurd h (inv_ne_zero (Real.rpow_pos_of_pos hlog A).ne')

/-- `exp(-c (log x)^{1/2}) = o((log x)^{-A})` for every `A`. -/
theorem exp_neg_sqrt_log_isLittleO {c : ℝ} (hc : 0 < c) (A : ℝ) :
    (fun x : ℝ => Real.exp (-c * Real.log x ^ (1 / 2 : ℝ))) =o[atTop]
      fun x => (Real.log x ^ A)⁻¹ :=
  exp_neg_log_recip_isLittleO (d := 2) (by norm_num) hc A

/-- **PNT with error `x / (log x)^A`**, valid for all `x ≥ 2`. -/
theorem abs_psi_sub_self_le (hPNT : LtsQuantPNT) {A : ℝ} (hA : 0 ≤ A) :
    ∃ C : ℝ, ∀ x : ℝ, 2 ≤ x → |Chebyshev.psi x - x| ≤ C * x / Real.log x ^ A := by
  obtain ⟨c, hc, hO⟩ := hPNT
  have hO' : (fun x : ℝ => Chebyshev.psi x - x) =O[atTop]
      fun x => x * (Real.log x ^ A)⁻¹ :=
    hO.trans ((isBigO_refl (fun x : ℝ => x) atTop).mul
      (exp_neg_log_recip_isLittleO (d := 10) (by norm_num) hc A).isBigO)
  obtain ⟨C₀, hC₀⟩ := hO'.bound
  obtain ⟨x₀, hx₀⟩ := eventually_atTop.1 (hC₀.and (eventually_ge_atTop (2 : ℝ)))
  set K : ℝ := Real.log 4 + 4 with hK_def
  have hK : ∀ y : ℝ, 0 ≤ y → Chebyshev.psi y ≤ K * y := fun y hy =>
    Chebyshev.psi_le_const_mul_self hy
  -- Above `x₀` use the asymptotic bound; on `[2, x₀]` use `|ψ x - x| ≤ (K + 1) x`.
  refine ⟨max C₀ ((|K| + 1) * Real.log x₀ ^ A), fun x hx => ?_⟩
  have hlog : 0 < Real.log x := Real.log_pos (by linarith)
  have hlogA : 0 < Real.log x ^ A := Real.rpow_pos_of_pos hlog A
  have hx0 : 0 < x := by linarith
  rcases le_or_gt x₀ x with hxx | hxx
  · have h := (hx₀ x hxx).1
    rw [Real.norm_eq_abs, Real.norm_eq_abs, abs_mul, abs_inv, abs_of_pos hx0,
      abs_of_pos hlogA] at h
    calc |Chebyshev.psi x - x| ≤ C₀ * (x * (Real.log x ^ A)⁻¹) := h
      _ = C₀ * x / Real.log x ^ A := by ring
      _ ≤ max C₀ ((|K| + 1) * Real.log x₀ ^ A) * x / Real.log x ^ A := by
          gcongr; exact le_max_left _ _
  · have hpsi0 : 0 ≤ Chebyshev.psi x := Chebyshev.psi_nonneg x
    have hpsi : Chebyshev.psi x ≤ |K| * x := (hK x hx0.le).trans (by gcongr; exact le_abs_self K)
    have hlogle : Real.log x ^ A ≤ Real.log x₀ ^ A :=
      Real.rpow_le_rpow hlog.le (Real.log_le_log hx0 hxx.le) hA
    calc |Chebyshev.psi x - x| ≤ (|K| + 1) * x := by
          rw [abs_le]; constructor <;> nlinarith [abs_nonneg K]
      _ = (|K| + 1) * x * Real.log x ^ A / Real.log x ^ A := by field_simp
      _ ≤ (|K| + 1) * x * Real.log x₀ ^ A / Real.log x ^ A := by gcongr
      _ = (|K| + 1) * Real.log x₀ ^ A * x / Real.log x ^ A := by ring
      _ ≤ max C₀ ((|K| + 1) * Real.log x₀ ^ A) * x / Real.log x ^ A := by
          gcongr; exact le_max_right _ _

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.SmallPhase -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The Λ-weighted sum for small phase

MRSTT, proof of Proposition 1.12 (i), case `F ≤ log^{CA} P`: summation by parts against `ψ` and
the prime number theorem with classical error term.
-/

namespace Singmaster

open ArithmeticFunction
open scoped ArithmeticFunction ArithmeticFunction.Moebius ArithmeticFunction.zeta Real

/-- The derivative of the phase `N / t + M / t ^ j`. -/
noncomputable def small_dphase (N M : ℝ) (j : ℕ) (t : ℝ) : ℝ :=
  -(N / t ^ 2) - M * (j * t ^ (j - 1)) / (t ^ j) ^ 2

theorem small_hasDerivAt_phase (N M : ℝ) (j : ℕ) {t : ℝ} (ht : 0 < t) :
    HasDerivAt (phaseF N M j) (small_dphase N M j t) t := by
  have h1 : HasDerivAt (fun t : ℝ => N * t⁻¹) (N * (-(t ^ 2)⁻¹)) t := by
    simpa using (hasDerivAt_inv ht.ne').const_mul N
  have h2 : HasDerivAt (fun t : ℝ => M * (t ^ j)⁻¹)
      (M * (-(↑j * t ^ (j - 1)) / (t ^ j) ^ 2)) t :=
    ((hasDerivAt_pow j t).inv (pow_ne_zero _ ht.ne')).const_mul M
  have hh := h1.fun_add h2
  have hf : (fun s : ℝ => N * s⁻¹ + M * (s ^ j)⁻¹) = phaseF N M j := by
    funext s
    simp [phaseF, div_eq_mul_inv]
  rw [hf] at hh
  exact hh.congr_deriv (by simp only [small_dphase, div_eq_mul_inv] <;> ring)

theorem small_hasDerivAt_eC (N M : ℝ) (j : ℕ) {t : ℝ} (ht : 0 < t) :
    HasDerivAt (fun s : ℝ => eC (phaseF N M j s))
      (2 * π * Complex.I * (small_dphase N M j t : ℂ) * eC (phaseF N M j t)) t := by
  have h := ((small_hasDerivAt_phase N M j ht).ofReal_comp.const_mul
    (2 * π * Complex.I)).cexp
  have h' : HasDerivAt (fun s : ℝ => eC (phaseF N M j s)) _ t := h
  refine h'.congr_deriv ?_
  have : eC (phaseF N M j t) = Complex.exp (2 * π * Complex.I * (phaseF N M j t : ℂ)) := rfl
  rw [this]; ring

theorem small_abs_dphase_le (N M : ℝ) {j : ℕ} (hj : 1 ≤ j) {P t : ℝ} (hP : 0 < P) (ht : P ≤ t) :
    |small_dphase N M j t| ≤ j * sizeF P N M j / P := by
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
  have ht0 : 0 < t := hP.trans_le ht
  have e : small_dphase N M (i + 1) t = -(N / t ^ 2) - M * (i + 1) / t ^ (i + 2) := by
    have h3 : (t ^ (i + 1)) ^ 2 = t ^ i * t ^ (i + 2) := by ring
    simp only [small_dphase, Nat.add_sub_cancel]
    rw [h3, show M * (((i + 1 : ℕ) : ℝ) * t ^ i) = t ^ i * (M * (i + 1)) by push_cast; ring,
      mul_div_mul_left _ _ (pow_ne_zero _ ht0.ne')]
  rw [e]
  have h1 : |N| / t ^ 2 ≤ (i + 1 : ℝ) * (|N| / P) / P := by
    have : |N| / t ^ 2 ≤ |N| / P ^ 2 := by gcongr
    refine this.trans ?_
    have h5 : |N| / P ^ 2 = (|N| / P) / P := by field_simp
    rw [h5]
    refine div_le_div_of_nonneg_right ?_ hP.le
    exact le_mul_of_one_le_left (by positivity) (by linarith [(Nat.cast_nonneg i : (0 : ℝ) ≤ i)])
  have h2 : |M| * (i + 1) / t ^ (i + 2) ≤ (i + 1 : ℝ) * (|M| / P ^ (i + 1)) / P := by
    have : |M| * (i + 1) / t ^ (i + 2) ≤ |M| * (i + 1) / P ^ (i + 2) := by gcongr
    refine this.trans (le_of_eq ?_)
    field_simp
    ring
  have h3 : (((i + 1 : ℕ) : ℝ)) = (i + 1 : ℝ) := by push_cast; ring
  calc |-(N / t ^ 2) - M * (i + 1) / t ^ (i + 2)|
      ≤ |-(N / t ^ 2)| + |M * (i + 1) / t ^ (i + 2)| := abs_sub _ _
    _ = |N| / t ^ 2 + |M| * (i + 1) / t ^ (i + 2) := by
        rw [abs_neg, abs_div, abs_div, abs_mul, abs_of_pos (pow_pos ht0 2),
          abs_of_pos (pow_pos ht0 (i + 2)), abs_of_pos (by positivity : (0 : ℝ) < i + 1)]
    _ ≤ (i + 1 : ℝ) * (|N| / P) / P + (i + 1 : ℝ) * (|M| / P ^ (i + 1)) / P := add_le_add h1 h2
    _ = ((i + 1 : ℕ) : ℝ) * sizeF P N M (i + 1) / P := by
        rw [sizeF, h3]; ring

/-- The derivative of `t ↦ e(phase t)`. -/
noncomputable def small_dG (N M : ℝ) (j : ℕ) (t : ℝ) : ℂ :=
  2 * π * Complex.I * (small_dphase N M j t : ℂ) * eC (phaseF N M j t)

theorem small_continuousOn_dG (N M : ℝ) (j : ℕ) {a b : ℝ} (ha : 0 < a) :
    ContinuousOn (small_dG N M j) (Set.Icc a b) := by
  have h1 : ContinuousOn (small_dphase N M j) (Set.Icc a b) := by
    unfold small_dphase
    refine ContinuousOn.sub ?_ ?_
    · refine (continuousOn_const.div (continuousOn_id.pow 2) fun t ht => ?_).neg
      exact pow_ne_zero _ (ha.trans_le ht.1).ne'
    · have hf : ContinuousOn (fun t : ℝ => M * (j * t ^ (j - 1))) (Set.Icc a b) := by fun_prop
      have hg : ContinuousOn (fun t : ℝ => (t ^ j) ^ 2) (Set.Icc a b) := by fun_prop
      refine hf.div hg fun t ht => ?_
      change (t ^ j) ^ 2 ≠ 0
      exact pow_ne_zero _ (pow_ne_zero _ (ha.trans_le ht.1).ne')
  have h2 : ContinuousOn (fun t => eC (phaseF N M j t)) (Set.Icc a b) := by
    have : ContinuousOn (phaseF N M j) (Set.Icc a b) := by
      unfold phaseF
      refine ContinuousOn.add ?_ ?_
      · exact continuousOn_const.div continuousOn_id fun t ht => (ha.trans_le ht.1).ne'
      · exact continuousOn_const.div (continuousOn_id.pow j) fun t ht =>
          pow_ne_zero _ (ha.trans_le ht.1).ne'
    unfold eC
    fun_prop
  unfold small_dG
  exact (continuousOn_const.mul (Complex.continuous_ofReal.comp_continuousOn h1)).mul h2

theorem small_diff (N M : ℝ) (j : ℕ) {P b : ℝ} (hP : 0 < P) (hb : P ≤ b) :
    ∑ k ∈ Finset.Ioc ⌊P⌋₊ ⌊b⌋₊, eC (phaseF N M j k) * ((Λ k : ℝ) : ℂ) -
      ∫ t in P..b, eC (phaseF N M j t) =
    eC (phaseF N M j b) * ((Chebyshev.psi b - b : ℝ) : ℂ) -
      eC (phaseF N M j P) * ((Chebyshev.psi P - P : ℝ) : ℂ) -
      ∫ t in P..b, small_dG N M j t * ((Chebyshev.psi t - t : ℝ) : ℂ) := by
  set G : ℝ → ℂ := fun t => eC (phaseF N M j t) with hG
  have hd : ∀ t ∈ Set.Icc P b, HasDerivAt G (small_dG N M j t) t := fun t ht =>
    small_hasDerivAt_eC N M j (hP.trans_le ht.1)
  have hcont := small_continuousOn_dG N M j (b := b) hP
  have hint : MeasureTheory.IntegrableOn (deriv G) (Set.Icc P b) :=
    hcont.integrableOn_Icc.congr_fun (fun t ht => (hd t ht).deriv.symm) measurableSet_Icc
  have hA := sum_mul_eq_sub_sub_integral_mul (fun k : ℕ => ((Λ k : ℝ) : ℂ)) hP.le hb
    (fun t ht => (hd t ht).differentiableAt) hint
  have hψ : ∀ t : ℝ, ∑ k ∈ Finset.Icc 0 ⌊t⌋₊, ((Λ k : ℝ) : ℂ) = ((Chebyshev.psi t : ℝ) : ℂ) := by
    intro t
    rw [Chebyshev.psi_eq_sum_Icc]
    push_cast
    rfl
  simp only [hψ] at hA
  have hI : ∫ t in Set.Ioc P b, deriv G t * ((Chebyshev.psi t : ℝ) : ℂ) =
      ∫ t in P..b, small_dG N M j t * ((Chebyshev.psi t : ℝ) : ℂ) := by
    rw [intervalIntegral.integral_of_le hb]
    refine MeasureTheory.setIntegral_congr_fun measurableSet_Ioc fun t ht => ?_
    rw [(hd t (Set.Ioc_subset_Icc_self ht)).deriv]
  rw [hI] at hA
  have hcu : ContinuousOn (small_dG N M j) (Set.uIcc P b) := by
    rwa [Set.uIcc_of_le hb]
  have hψint : IntervalIntegrable (fun t : ℝ => ((Chebyshev.psi t : ℝ) : ℂ))
      MeasureTheory.volume P b := by
    have : IntervalIntegrable Chebyshev.psi MeasureTheory.volume P b :=
      Chebyshev.psi_mono.intervalIntegrable
    rw [intervalIntegrable_iff] at this ⊢
    exact this.ofReal
  have hi1 : IntervalIntegrable (fun t : ℝ => small_dG N M j t * ((Chebyshev.psi t : ℝ) : ℂ))
      MeasureTheory.volume P b := hψint.continuousOn_mul hcu
  have hid : ContinuousOn (fun t : ℝ => (t : ℂ)) (Set.uIcc P b) := by fun_prop
  have hi2 : IntervalIntegrable (fun t : ℝ => small_dG N M j t * (t : ℂ))
      MeasureTheory.volume P b := by
    refine ContinuousOn.intervalIntegrable ?_
    exact hcu.mul hid
  -- integration by parts for the main term
  have hH : ∀ t ∈ Set.uIcc P b, HasDerivAt (fun s : ℝ => (s : ℂ) * G s)
      (1 * G t + (t : ℂ) * small_dG N M j t) t := by
    intro t ht
    rw [Set.uIcc_of_le hb] at ht
    exact (hasDerivAt_id' t).ofReal_comp.mul (hd t ht)
  have hGc : ContinuousOn G (Set.uIcc P b) := by
    rw [Set.uIcc_of_le hb]
    intro t ht
    exact (hd t ht).continuousAt.continuousWithinAt
  have hi3 : IntervalIntegrable (fun t : ℝ => 1 * G t + (t : ℂ) * small_dG N M j t)
      MeasureTheory.volume P b := by
    refine ContinuousOn.intervalIntegrable ?_
    exact (continuousOn_const.mul hGc).add (hid.mul hcu)
  have hP1 := intervalIntegral.integral_eq_sub_of_hasDerivAt hH hi3
  rw [intervalIntegral.integral_add (hGc.intervalIntegrable.const_mul 1)
    (hid.intervalIntegrable.mul_continuousOn hcu)] at hP1
  have hsub : ∫ t in P..b, small_dG N M j t * ((Chebyshev.psi t - t : ℝ) : ℂ) =
      (∫ t in P..b, small_dG N M j t * ((Chebyshev.psi t : ℝ) : ℂ)) -
        ∫ t in P..b, (t : ℂ) * small_dG N M j t := by
    rw [← intervalIntegral.integral_sub hi1 (by simpa only [mul_comm] using hi2)]
    refine intervalIntegral.integral_congr fun t _ => ?_
    push_cast
    ring
  rw [hsub]
  simp only [one_mul] at hP1
  have hGint : intervalIntegral G P b MeasureTheory.volume = ∫ t in P..b, G t := rfl
  rw [hGint]
  push_cast
  linear_combination hA - hP1

theorem small_norm_dG (N M : ℝ) (j : ℕ) (t : ℝ) :
    ‖small_dG N M j t‖ = 2 * π * |small_dphase N M j t| := by
  unfold small_dG
  rw [norm_mul, norm_eC, mul_one, norm_mul, norm_mul, norm_mul, Complex.norm_I, mul_one,
    Complex.norm_real, Real.norm_eq_abs]
  simp [abs_of_pos Real.pi_pos]

theorem small_norm_Icc_sub_Ioc (f : ℕ → ℂ) (P : ℝ) (B : ℕ) :
    ‖∑ n ∈ Finset.Icc ⌈P⌉₊ B, f n - ∑ n ∈ Finset.Ioc ⌊P⌋₊ B, f n‖ ≤ ‖f ⌊P⌋₊‖ := by
  have hsub : Finset.Ioc ⌊P⌋₊ B ⊆ Finset.Icc ⌈P⌉₊ B := by
    intro k hk
    rw [Finset.mem_Ioc] at hk
    rw [Finset.mem_Icc]
    refine ⟨?_, hk.2⟩
    have := Nat.ceil_le_floor_add_one P
    omega
  have hs := Finset.sum_sdiff hsub (f := f)
  have : ∑ n ∈ Finset.Icc ⌈P⌉₊ B, f n - ∑ n ∈ Finset.Ioc ⌊P⌋₊ B, f n =
      ∑ n ∈ Finset.Icc ⌈P⌉₊ B \ Finset.Ioc ⌊P⌋₊ B, f n := by
    rw [← hs]; ring
  rw [this]
  refine (norm_sum_le _ _).trans ?_
  calc ∑ n ∈ Finset.Icc ⌈P⌉₊ B \ Finset.Ioc ⌊P⌋₊ B, ‖f n‖ ≤ ∑ n ∈ {⌊P⌋₊}, ‖f n‖ := by
        refine Finset.sum_le_sum_of_subset_of_nonneg ?_ fun _ _ _ => norm_nonneg _
        intro k hk
        rw [Finset.mem_sdiff, Finset.mem_Icc, Finset.mem_Ioc] at hk
        rw [Finset.mem_singleton]
        have := Nat.floor_le_ceil P
        omega
    _ = ‖f ⌊P⌋₊‖ := Finset.sum_singleton _ _

theorem smallF (hPNT : LtsQuantPNT) (T A : ℝ) (hT : 0 ≤ T) (hA : 0 ≤ A) :
    ∃ C P₁ : ℝ, 0 ≤ C ∧ ∀ (P N M : ℝ) (j : ℕ), P₁ ≤ P → 1 ≤ j →
      (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) → sizeF P N M j ≤ Real.log P ^ T →
      ‖winSum P N M j Λ - phaseInt P N M j‖ ≤ C * P / Real.log P ^ A := by
  obtain ⟨Cψ, hCψ⟩ := abs_psi_sub_self_le hPNT (A := A + T) (by linarith)
  obtain ⟨P₀, hP₀⟩ := Filter.eventually_atTop.1
    ((isLittleO_log_rpow_rpow_atTop (A + 1) one_pos).bound one_pos)
  refine ⟨1 + 4 * |Cψ| + 4 * π * |Cψ|, max 3 P₀, by positivity, fun P N M j hP hj hjl hF => ?_⟩
  have hP3 : 3 ≤ P := (le_max_left _ _).trans hP
  have hP0 : 0 < P := by linarith
  set ℓ := Real.log P with hℓdef
  have hℓ1 : 1 ≤ ℓ := by
    rw [hℓdef, Real.le_log_iff_exp_le hP0]
    exact Real.exp_one_lt_d9.le.trans (by norm_num; linarith)
  have hℓ0 : 0 < ℓ := by linarith
  have hlogP : ℓ ^ (A + 1) ≤ P := by
    have := hP₀ P ((le_max_right _ _).trans hP)
    rwa [Real.norm_of_nonneg (Real.rpow_nonneg hℓ0.le _), one_mul, Real.rpow_one,
      Real.norm_of_nonneg hP0.le] at this
  have hLdef : winLen P = P / ℓ ^ (100 : ℝ) := rfl
  have hℓ100 : 1 ≤ ℓ ^ (100 : ℝ) := Real.one_le_rpow hℓ1 (by norm_num)
  have hL0 : 0 ≤ winLen P := winLen_nonneg (by linarith)
  have hLP : winLen P ≤ P := by
    rw [hLdef]; exact div_le_self hP0.le hℓ100
  set b := P + winLen P with hbdef
  have hPb : P ≤ b := by linarith
  have hb2 : b ≤ 2 * P := by linarith
  -- PNT bound on the window
  have hψ : ∀ x ∈ Set.Icc P b, |Chebyshev.psi x - x| ≤ 2 * |Cψ| * P / ℓ ^ (A + T) := by
    intro x hx
    have hx2 : 2 ≤ x := by linarith [hx.1]
    have h1 := hCψ x hx2
    have hlx : ℓ ≤ Real.log x := Real.log_le_log hP0 hx.1
    have hlA : ℓ ^ (A + T) ≤ Real.log x ^ (A + T) := Real.rpow_le_rpow hℓ0.le hlx (by linarith)
    have hlA0 : 0 < ℓ ^ (A + T) := Real.rpow_pos_of_pos hℓ0 _
    calc |Chebyshev.psi x - x| ≤ Cψ * x / Real.log x ^ (A + T) := h1
      _ ≤ |Cψ| * x / Real.log x ^ (A + T) := by
          exact div_le_div_of_nonneg_right
            (mul_le_mul_of_nonneg_right (le_abs_self _) (by linarith))
            (Real.rpow_nonneg (by linarith [hx.1, Real.log_nonneg (by linarith : (1 : ℝ) ≤ x)]) _)
      _ ≤ |Cψ| * x / ℓ ^ (A + T) := by
          apply div_le_div_of_nonneg_left (by positivity) hlA0 hlA
      _ ≤ 2 * |Cψ| * P / ℓ ^ (A + T) := by
          exact div_le_div_of_nonneg_right (by nlinarith [abs_nonneg Cψ, hx.2, hb2]) hlA0.le
  have hℓA0 : 0 < ℓ ^ A := Real.rpow_pos_of_pos hℓ0 _
  have hℓT0 : 0 < ℓ ^ T := Real.rpow_pos_of_pos hℓ0 _
  have hℓ100' : 0 < ℓ ^ (100 : ℝ) := Real.rpow_pos_of_pos hℓ0 _
  have hsplit : ℓ ^ (A + T) = ℓ ^ A * ℓ ^ T := Real.rpow_add hℓ0 _ _
  have hℓA : ℓ ^ A ≤ ℓ ^ (A + T) := Real.rpow_le_rpow_of_exponent_le hℓ1 (by linarith)
  have hF0 : 0 ≤ sizeF P N M j := by unfold sizeF; positivity
  set B := 2 * |Cψ| * P / ℓ ^ (A + T) with hBdef
  have hB : B ≤ 2 * |Cψ| * P / ℓ ^ A :=
    div_le_div_of_nonneg_left (by positivity) hℓA0 hℓA
  have hB0 : 0 ≤ B := by positivity
  have hbd1 : ‖eC (phaseF N M j b) * ((Chebyshev.psi b - b : ℝ) : ℂ)‖ ≤ B := by
    rw [norm_mul, norm_eC, one_mul, Complex.norm_real, Real.norm_eq_abs]
    exact hψ b ⟨hPb, le_rfl⟩
  have hbd2 : ‖eC (phaseF N M j P) * ((Chebyshev.psi P - P : ℝ) : ℂ)‖ ≤ B := by
    rw [norm_mul, norm_eC, one_mul, Complex.norm_real, Real.norm_eq_abs]
    exact hψ P ⟨le_rfl, hPb⟩
  have hint : ‖∫ t in P..b, small_dG N M j t * ((Chebyshev.psi t - t : ℝ) : ℂ)‖ ≤
      (2 * π * (j * sizeF P N M j / P) * B) * |b - P| := by
    refine intervalIntegral.norm_integral_le_of_norm_le_const (fun t ht => ?_)
    rw [Set.uIoc_of_le hPb] at ht
    rw [norm_mul, small_norm_dG, Complex.norm_real, Real.norm_eq_abs]
    exact mul_le_mul (mul_le_mul_of_nonneg_left
      (small_abs_dphase_le N M hj hP0 ht.1.le) (by positivity)) (hψ t ⟨ht.1.le, ht.2⟩)
      (abs_nonneg _) (by positivity)
  have hjF : (j : ℝ) * sizeF P N M j ≤ ℓ ^ (100 : ℝ) * ℓ ^ T := by
    have h1 : (j : ℝ) ≤ ℓ ^ (100 : ℝ) :=
      hjl.trans (Real.rpow_le_rpow_of_exponent_le hℓ1 (by norm_num))
    exact mul_le_mul h1 hF hF0 hℓ100'.le
  have hint2 : (2 * π * (j * sizeF P N M j / P) * B) * |b - P| ≤
      4 * π * |Cψ| * P / ℓ ^ A := by
    have hbP : |b - P| = P / ℓ ^ (100 : ℝ) := by
      rw [abs_of_nonneg (by linarith), hbdef, add_sub_cancel_left, hLdef]
    rw [hbP, hBdef]
    have e : 2 * π * (↑j * sizeF P N M j / P) * (2 * |Cψ| * P / ℓ ^ (A + T)) *
        (P / ℓ ^ (100 : ℝ)) =
        4 * π * |Cψ| * ((j : ℝ) * sizeF P N M j) * P / (ℓ ^ (100 : ℝ) * ℓ ^ (A + T)) := by
      field_simp
      ring
    rw [e, hsplit]
    calc 4 * π * |Cψ| * ((j : ℝ) * sizeF P N M j) * P / (ℓ ^ (100 : ℝ) * (ℓ ^ A * ℓ ^ T))
        ≤ 4 * π * |Cψ| * (ℓ ^ (100 : ℝ) * ℓ ^ T) * P / (ℓ ^ (100 : ℝ) * (ℓ ^ A * ℓ ^ T)) := by
          gcongr
      _ = 4 * π * |Cψ| * P / ℓ ^ A := by field_simp
  have hD := small_diff N M j hP0 hPb
  have hDn : ‖∑ k ∈ Finset.Ioc ⌊P⌋₊ ⌊b⌋₊, eC (phaseF N M j k) * ((Λ k : ℝ) : ℂ) -
      ∫ t in P..b, eC (phaseF N M j t)‖ ≤ 4 * |Cψ| * P / ℓ ^ A + 4 * π * |Cψ| * P / ℓ ^ A := by
    rw [hD]
    have := norm_sub_le (eC (phaseF N M j b) * ((Chebyshev.psi b - b : ℝ) : ℂ) -
      eC (phaseF N M j P) * ((Chebyshev.psi P - P : ℝ) : ℂ))
      (∫ t in P..b, small_dG N M j t * ((Chebyshev.psi t - t : ℝ) : ℂ))
    have h2 := norm_sub_le (eC (phaseF N M j b) * ((Chebyshev.psi b - b : ℝ) : ℂ))
      (eC (phaseF N M j P) * ((Chebyshev.psi P - P : ℝ) : ℂ))
    have e : 4 * |Cψ| * P / ℓ ^ A = 2 * |Cψ| * P / ℓ ^ A + 2 * |Cψ| * P / ℓ ^ A := by ring
    rw [e]
    linarith
  have hws : winSum P N M j Λ =
      ∑ n ∈ Finset.Icc ⌈P⌉₊ ⌊b⌋₊, eC (phaseF N M j n) * ((Λ n : ℝ) : ℂ) := by
    unfold winSum intWindow
    exact Finset.sum_congr rfl fun n _ => mul_comm _ _
  have hend := small_norm_Icc_sub_Ioc (fun n : ℕ => eC (phaseF N M j n) * ((Λ n : ℝ) : ℂ)) P ⌊b⌋₊
  have hend2 : ‖eC (phaseF N M j (⌊P⌋₊ : ℕ)) * ((Λ ⌊P⌋₊ : ℝ) : ℂ)‖ ≤ P / ℓ ^ A := by
    rw [norm_mul, norm_eC, one_mul, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (ArithmeticFunction.vonMangoldt_nonneg)]
    have h1 : Λ ⌊P⌋₊ ≤ ℓ := by
      refine vonMangoldt_le_log.trans ?_
      refine Real.log_le_log ?_ (Nat.floor_le hP0.le)
      exact_mod_cast Nat.floor_pos.2 (by linarith)
    refine h1.trans ?_
    rw [le_div_iff₀ hℓA0]
    calc ℓ * ℓ ^ A = ℓ ^ (A + 1) := by
          rw [Real.rpow_add hℓ0, Real.rpow_one]; ring
      _ ≤ P := hlogP
  have htot := norm_sub_le_norm_sub_add_norm_sub (winSum P N M j Λ)
    (∑ k ∈ Finset.Ioc ⌊P⌋₊ ⌊b⌋₊, eC (phaseF N M j k) * ((Λ k : ℝ) : ℂ))
    (phaseInt P N M j)
  have hpi : phaseInt P N M j = ∫ t in P..b, eC (phaseF N M j t) := rfl
  rw [← hws] at hend
  rw [hpi] at htot
  have hfin : (1 + 4 * |Cψ| + 4 * π * |Cψ|) * P / ℓ ^ A =
      P / ℓ ^ A + 4 * |Cψ| * P / ℓ ^ A + 4 * π * |Cψ| * P / ℓ ^ A := by ring
  rw [hfin, hpi]
  linarith

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.Average -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# From the Λ-weighted sum to the average over primes

MRSTT (3.7) from Proposition 1.12 (i): remove the prime powers, replace `log p` by `log P`
(the window is short), and normalize by the number of primes in the window, which is obtained
from the case of the trivial phase.
-/

namespace Singmaster

open ArithmeticFunction
open scoped ArithmeticFunction ArithmeticFunction.Moebius ArithmeticFunction.zeta

/-- The final algebra: the average `z / w` is close to `I / L`. -/
theorem avg_alg (w : ℕ) (ℓ δ L Q E₀ T τ : ℝ) (z I : ℂ) (hℓ : 0 < ℓ) (hδ0 : 0 ≤ δ)
    (hδ : δ ≤ ℓ / 3) (hQ : 0 ≤ Q) (hE : 0 ≤ E₀) (hτ : τ ≤ 1) (hL : 0 < L)
    (hI : ‖I‖ ≤ L) (h1 : ‖(ℓ : ℂ) * z - I‖ ≤ Q + w * δ + E₀)
    (hT1 : |T - L| ≤ E₀ + Q) (hT2 : w * ℓ ≤ T) (hT3 : T ≤ w * (ℓ + δ))
    (hs : 4 * (Q + E₀ + 2 * L * δ / ℓ) ≤ τ * L) :
    ‖(w : ℂ)⁻¹ * z - (L : ℂ)⁻¹ * I‖ ≤ τ := by
  have hτ0 : 0 ≤ τ := by
    by_contra h
    replace h := lt_of_not_ge h
    have : τ * L < 0 := mul_neg_of_neg_of_pos h hL
    have : 0 ≤ 4 * (Q + E₀ + 2 * L * δ / ℓ) := by positivity
    linarith
  have hQE : Q + E₀ ≤ L / 4 := by
    have h2 : 0 ≤ 2 * L * δ / ℓ := by positivity
    have : τ * L ≤ L := by nlinarith
    linarith
  have hTl := (abs_le.1 hT1)
  have hw0 : (0 : ℝ) ≤ w := Nat.cast_nonneg w
  -- `w δ ≤ T / 3`
  have hwδ : (w : ℝ) * δ ≤ T / 3 := by
    have : (w : ℝ) * δ * ℓ ≤ (T / 3) * ℓ := by
      nlinarith [mul_nonneg hw0 hδ0]
    exact le_of_mul_le_mul_right this hℓ
  set D : ℝ := w * ℓ with hD
  have hDL : L / 2 ≤ D := by nlinarith
  have hDpos : 0 < D := by linarith
  have hwpos : (0 : ℝ) < w := by
    rcases hw0.lt_or_eq with h | h
    · exact h
    · rw [← h] at hD; simp [hD] at hDpos
  have hwle : (w : ℝ) ≤ 2 * L / ℓ := by
    rw [le_div_iff₀ hℓ]; nlinarith
  have hwδ2 : (w : ℝ) * δ ≤ 2 * L * δ / ℓ := by
    calc (w : ℝ) * δ ≤ (2 * L / ℓ) * δ := by gcongr
      _ = 2 * L * δ / ℓ := by ring
  have hLD : |L - D| ≤ E₀ + Q + w * δ := by
    rw [abs_le]
    constructor <;> nlinarith [hTl.1, hTl.2]
  have hw' : (w : ℂ) ≠ 0 := by exact_mod_cast hwpos.ne'
  have hℓ' : (ℓ : ℂ) ≠ 0 := by exact_mod_cast hℓ.ne'
  have hL' : (L : ℂ) ≠ 0 := by exact_mod_cast hL.ne'
  have heq : (w : ℂ)⁻¹ * z - (L : ℂ)⁻¹ * I =
      ((D : ℝ) : ℂ)⁻¹ * ((ℓ : ℂ) * z - I) +
        ((D : ℝ) : ℂ)⁻¹ * (((L - D : ℝ) : ℂ) * (L : ℂ)⁻¹ * I) := by
    rw [hD]
    push_cast
    field_simp
    ring
  have hnD : ‖((D : ℝ) : ℂ)⁻¹‖ = D⁻¹ := by
    rw [norm_inv, Complex.norm_real, Real.norm_of_nonneg hDpos.le]
  have hnLD : ‖((L - D : ℝ) : ℂ) * (L : ℂ)⁻¹ * I‖ ≤ |L - D| := by
    rw [norm_mul, norm_mul, norm_inv, Complex.norm_real, Complex.norm_real,
      Real.norm_of_nonneg hL.le, Real.norm_eq_abs]
    calc |L - D| * L⁻¹ * ‖I‖ ≤ |L - D| * L⁻¹ * L := by gcongr
      _ = |L - D| := by field_simp
  have hmain : ‖(w : ℂ)⁻¹ * z - (L : ℂ)⁻¹ * I‖ ≤
      D⁻¹ * (Q + w * δ + E₀) + D⁻¹ * |L - D| := by
    rw [heq]
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_mul, hnD]
    gcongr
  refine hmain.trans ?_
  have hsum : D⁻¹ * (Q + w * δ + E₀) + D⁻¹ * |L - D| =
      (Q + w * δ + E₀ + |L - D|) / D := by ring
  rw [hsum, div_le_iff₀ hDpos]
  have : (Q + w * δ + E₀ + |L - D|) ≤ 2 * (Q + E₀ + 2 * L * δ / ℓ) := by
    nlinarith
  nlinarith

/-- Removing the prime powers from a `Λ`-weighted sum over the window. -/
theorem avg_primepower {P : ℝ} (hP : 1 ≤ P) (f : ℕ → ℂ) (hf : ∀ n, ‖f n‖ ≤ 1) :
    ‖∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) * f n -
      ∑ p ∈ (intWindow P).filter Nat.Prime, ((Real.log p : ℝ) : ℂ) * f p‖ ≤
    2 * Real.sqrt (P + winLen P) * Real.log (P + winLen P) := by
  classical
  have hL := winLen_nonneg hP
  rw [← Finset.sum_filter_add_sum_filter_not (intWindow P) Nat.Prime]
  have h1 : ∑ n ∈ (intWindow P).filter Nat.Prime, ((Λ n : ℝ) : ℂ) * f n =
      ∑ p ∈ (intWindow P).filter Nat.Prime, ((Real.log p : ℝ) : ℂ) * f p :=
    Finset.sum_congr rfl fun p hp => by
      rw [vonMangoldt_apply_prime (Finset.mem_filter.1 hp).2]
  rw [h1, add_sub_cancel_left]
  refine (norm_sum_le _ _).trans ?_
  have hsub : (intWindow P).filter (fun n => ¬ Nat.Prime n) ⊆
      (Finset.Ioc 0 ⌊P + winLen P⌋₊).filter (fun n => ¬ Nat.Prime n) := by
    refine Finset.filter_subset_filter _ fun n hn => ?_
    have := (mem_intWindow hP).1 hn
    rw [Finset.mem_Ioc]
    refine ⟨?_, Nat.le_floor this.2⟩
    have : (0 : ℝ) < n := by linarith [this.1]
    exact_mod_cast this
  calc ∑ n ∈ (intWindow P).filter (fun n => ¬ Nat.Prime n), ‖((Λ n : ℝ) : ℂ) * f n‖
      ≤ ∑ n ∈ (intWindow P).filter (fun n => ¬ Nat.Prime n), Λ n :=
        Finset.sum_le_sum fun n _ => by
          rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg vonMangoldt_nonneg]
          exact mul_le_of_le_one_right vonMangoldt_nonneg (hf n)
    _ ≤ ∑ n ∈ (Finset.Ioc 0 ⌊P + winLen P⌋₊).filter (fun n => ¬ Nat.Prime n), Λ n :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub fun _ _ _ => vonMangoldt_nonneg
    _ = Chebyshev.psi (P + winLen P) - Chebyshev.theta (P + winLen P) :=
        (Chebyshev.psi_sub_theta_eq_sum_not_prime _).symm
    _ ≤ _ := Chebyshev.psi_sub_theta_le (by linarith)

/-- `log p` is within `L / P` of `log P` for `p` in the window. -/
theorem avg_weight {P : ℝ} (hP : 1 ≤ P) {p : ℕ} (hp : p ∈ intWindow P) :
    Real.log P ≤ Real.log p ∧ Real.log p ≤ Real.log P + winLen P / P := by
  have h := (mem_intWindow hP).1 hp
  have hP0 : 0 < P := by linarith
  have hp0 : (0 : ℝ) < p := by linarith [h.1]
  refine ⟨Real.log_le_log hP0 h.1, ?_⟩
  have h2 : Real.log p - Real.log P = Real.log (p / P) := (Real.log_div hp0.ne' hP0.ne').symm
  have h3 := Real.log_le_sub_one_of_pos (div_pos hp0 hP0)
  have h4 : (p : ℝ) / P ≤ (P + winLen P) / P := by gcongr; exact h.2
  have h5 : (P + winLen P) / P = 1 + winLen P / P := by field_simp
  linarith

/-- For `P` large, `log P ≥ K` and `32 log^n P ≤ √P`. -/
theorem avg_eventually (K : ℝ) (n : ℕ) : ∃ P₀ : ℝ, ∀ P, P₀ ≤ P →
    K ≤ Real.log P ∧ 32 * Real.log P ^ n ≤ Real.sqrt P := by
  obtain ⟨c, hc0, hc⟩ : ∃ c : ℝ, 0 < c ∧ 32 * 2 ^ n * c = 1 :=
    ⟨1 / (32 * 2 ^ n), by positivity, by field_simp⟩
  have h0 := (Real.isLittleO_pow_log_id_atTop (n := n)).bound hc0
  have h1 : ∀ᶠ s : ℝ in Filter.atTop, Real.log s ^ n ≤ c * s := by
    filter_upwards [h0, Filter.eventually_ge_atTop 0] with s hs h0
    have := (le_abs_self (Real.log s ^ n)).trans (by simpa [abs_of_nonneg h0] using hs)
    exact this
  have h2 := Real.tendsto_sqrt_atTop.eventually h1
  obtain ⟨P₀, hP₀⟩ := Filter.eventually_atTop.1
    (h2.and ((Filter.eventually_ge_atTop (Real.exp K)).and (Filter.eventually_gt_atTop 0)))
  refine ⟨P₀, fun P hP => ?_⟩
  obtain ⟨hA, hB, hC⟩ := hP₀ P hP
  refine ⟨(Real.le_log_iff_exp_le hC).2 hB, ?_⟩
  have hlog : Real.log P = 2 * Real.log (Real.sqrt P) := by
    rw [Real.log_sqrt hC.le]; ring
  rw [hlog, mul_pow]
  calc 32 * (2 ^ n * Real.log (Real.sqrt P) ^ n)
      ≤ 32 * (2 ^ n * (c * Real.sqrt P)) := by gcongr
    _ = (32 * 2 ^ n * c) * Real.sqrt P := by ring
    _ = Real.sqrt P := by rw [hc, one_mul]

-- The proof is long enough to need a deeper recursion limit for the linters.
set_option maxRecDepth 4000 in
/-- **(3.7) from the `Λ`-weighted estimate**: if `∑ Λ(n) e(u n)` and `∑ Λ(n)` over the window are
within `C P / log^{202} P` of their integral and of `L`, then the average of `e(u p)` over the
primes of the window is within `1 / (2 log^{99} P)` of the average of `e(u t)` over the window. -/
theorem avg_of_lambda (C : ℝ) :
    ∃ P₂ : ℝ, ∀ (P : ℝ) (u : ℝ → ℝ), P₂ ≤ P →
      ‖∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) * eC (u n) - ∫ t in P..(P + winLen P), eC (u t)‖ ≤
        C * P / Real.log P ^ (202 : ℝ) →
      ‖∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) - ((winLen P : ℝ) : ℂ)‖ ≤
        C * P / Real.log P ^ (202 : ℝ) →
      ‖((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (u p) -
        ((winLen P : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + winLen P), eC (u t)‖ ≤
        1 / (2 * Real.log P ^ (99 : ℝ)) := by
  obtain ⟨P₀, hP₀⟩ := avg_eventually (32 + |C|) 203
  refine ⟨P₀, fun P u hP hU hΛ => ?_⟩
  obtain ⟨hlog, hsq⟩ := hP₀ P hP
  have e100 : Real.log P ^ (100 : ℝ) = Real.log P ^ 100 := by
    exact_mod_cast Real.rpow_natCast (Real.log P) 100
  have e202 : Real.log P ^ (202 : ℝ) = Real.log P ^ 202 := by
    exact_mod_cast Real.rpow_natCast (Real.log P) 202
  have e99 : Real.log P ^ (99 : ℝ) = Real.log P ^ 99 := by
    exact_mod_cast Real.rpow_natCast (Real.log P) 99
  rw [e202] at hU hΛ
  rw [e99]
  have hLeq : winLen P = P / Real.log P ^ 100 := by rw [winLen, e100]
  set ℓ := Real.log P with hℓ
  have hℓ32 : 32 + |C| ≤ ℓ := hlog
  have hℓ1 : 1 ≤ ℓ := by linarith [abs_nonneg C]
  have hℓ0 : 0 < ℓ := by linarith
  have hP0 : 0 < P := by
    refine Real.sqrt_pos.1 (lt_of_lt_of_le ?_ hsq)
    positivity
  have hP1 : 1 < P := (Real.log_pos_iff hP0.le).1 (by linarith)
  have hd1 : 1 ≤ ℓ ^ 100 := one_le_pow₀ hℓ1
  have hLP : winLen P ≤ P := by rw [hLeq]; exact div_le_self hP0.le hd1
  have hL0 : 0 < winLen P := by rw [hLeq]; positivity
  have hδ0 : 0 ≤ winLen P / P := div_nonneg hL0.le hP0.le
  have hδeq : winLen P / P = 1 / ℓ ^ 100 := by rw [hLeq]; field_simp
  set Q : ℝ := 2 * Real.sqrt (P + winLen P) * Real.log (P + winLen P) with hQdef
  have hlog2 : Real.log (P + winLen P) ≤ 2 * ℓ := by
    have h1 : Real.log (P + winLen P) ≤ Real.log (2 * P) :=
      Real.log_le_log (by linarith) (by linarith)
    rw [Real.log_mul (by norm_num) hP0.ne', ← hℓ] at h1
    have := Real.log_two_lt_d9
    linarith
  have hsqrt : Real.sqrt (P + winLen P) ≤ 2 * Real.sqrt P := by
    refine Real.sqrt_le_iff.2 ⟨by positivity, ?_⟩
    rw [mul_pow, Real.sq_sqrt hP0.le]
    nlinarith
  have hlogn : 0 ≤ Real.log (P + winLen P) := Real.log_nonneg (by linarith)
  have hQ0 : 0 ≤ Q := mul_nonneg (by positivity) hlogn
  have hQle : Q ≤ P / (4 * ℓ ^ 202) := by
    rw [le_div_iff₀ (by positivity)]
    have h1 : Q ≤ 8 * Real.sqrt P * ℓ :=
      calc Q = 2 * Real.sqrt (P + winLen P) * Real.log (P + winLen P) := rfl
        _ ≤ 2 * (2 * Real.sqrt P) * (2 * ℓ) := by gcongr
        _ = 8 * Real.sqrt P * ℓ := by ring
    calc Q * (4 * ℓ ^ 202) ≤ 8 * Real.sqrt P * ℓ * (4 * ℓ ^ 202) := by gcongr
      _ = Real.sqrt P * (32 * ℓ ^ 203) := by ring
      _ ≤ Real.sqrt P * Real.sqrt P := by gcongr
      _ = P := Real.mul_self_sqrt hP0.le
  have hs : 4 * (Q + C * P / ℓ ^ 202 + 2 * winLen P * (winLen P / P) / ℓ) ≤
      1 / (2 * ℓ ^ 99) * winLen P := by
    rw [hδeq, hLeq]
    have hm : 0 < P / ℓ ^ 202 := by positivity
    have hC : C ≤ |C| := le_abs_self C
    have hc : 1 + 4 * C + 8 * ℓ ≤ ℓ ^ 3 / 2 := by
      have h2 : 1024 ≤ ℓ ^ 2 := by nlinarith [abs_nonneg C]
      have h3 : 1024 * ℓ ≤ ℓ ^ 3 := by nlinarith
      linarith [abs_nonneg C]
    have e1 : C * P / ℓ ^ 202 = C * (P / ℓ ^ 202) := by ring
    have e2 : 2 * (P / ℓ ^ 100) * (1 / ℓ ^ 100) / ℓ = 2 * (P / ℓ ^ 202) * ℓ := by
      field_simp
    have e3 : 1 / (2 * ℓ ^ 99) * (P / ℓ ^ 100) = (P / ℓ ^ 202) * ℓ ^ 3 / 2 := by
      field_simp
    have hQ' : Q ≤ (P / ℓ ^ 202) / 4 := by
      refine hQle.trans (le_of_eq ?_)
      field_simp
    rw [e1, e2, e3]
    nlinarith [mul_le_mul_of_nonneg_left hc hm.le]
  rw [primeWindow_eq]
  set W := (intWindow P).filter Nat.Prime with hW
  have hτ1 : 1 / (2 * ℓ ^ 99) ≤ 1 := by
    rw [div_le_one (by positivity)]
    have := one_le_pow₀ (n := 99) hℓ1
    linarith
  have hE0 : 0 ≤ C * P / ℓ ^ 202 := (norm_nonneg _).trans hΛ
  have hS : ‖∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) * (fun _ => (1 : ℂ)) n -
      ∑ p ∈ W, ((Real.log p : ℝ) : ℂ) * (fun _ => (1 : ℂ)) p‖ ≤ Q :=
    avg_primepower hP1.le (fun _ => (1 : ℂ)) (by simp)
  have hV : ‖∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) * eC (u n) -
      ∑ p ∈ W, ((Real.log p : ℝ) : ℂ) * eC (u p)‖ ≤ Q :=
    avg_primepower hP1.le (fun n => eC (u n)) (fun n => (norm_eC _).le)
  have hz : (ℓ : ℂ) * ∑ p ∈ W, eC (u p) - ∑ p ∈ W, ((Real.log p : ℝ) : ℂ) * eC (u p) =
      ∑ p ∈ W, ((ℓ - Real.log p : ℝ) : ℂ) * eC (u p) := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun p _ => by push_cast; ring
  have ha : ‖∑ p ∈ W, ((ℓ - Real.log p : ℝ) : ℂ) * eC (u p)‖ ≤ W.card * (winLen P / P) := by
    refine (norm_sum_le _ _).trans ?_
    calc ∑ p ∈ W, ‖((ℓ - Real.log p : ℝ) : ℂ) * eC (u p)‖ ≤ ∑ p ∈ W, (winLen P / P) :=
          Finset.sum_le_sum fun p hp => by
            have hw := avg_weight hP1.le (Finset.mem_filter.1 hp).1
            rw [norm_mul, Complex.norm_real, norm_eC, mul_one, Real.norm_eq_abs, abs_le]
            constructor <;> linarith [hw.1, hw.2]
      _ = W.card * (winLen P / P) := by rw [Finset.sum_const, nsmul_eq_mul]
  refine avg_alg W.card ℓ (winLen P / P) (winLen P) Q (C * P / ℓ ^ 202)
    (∑ p ∈ W, Real.log p) _ _ _ hℓ0 hδ0 ?_ hQ0 hE0 hτ1 hL0 ?_ ?_ ?_ ?_ ?_ hs
  · rw [hδeq]
    have : 1 / ℓ ^ 100 ≤ 1 := by
      rw [div_le_one (by positivity)]; exact hd1
    linarith [abs_nonneg C]
  · have := intervalIntegral.norm_integral_le_of_norm_le_const (a := P) (b := P + winLen P)
      (C := 1) (f := fun t => eC (u t)) (fun t _ => (norm_eC _).le)
    simpa [abs_of_nonneg hL0.le] using this
  · have hsplit : (ℓ : ℂ) * ∑ p ∈ W, eC (u p) - ∫ t in P..(P + winLen P), eC (u t) =
        ((ℓ : ℂ) * ∑ p ∈ W, eC (u p) - ∑ p ∈ W, ((Real.log p : ℝ) : ℂ) * eC (u p)) +
        (∑ p ∈ W, ((Real.log p : ℝ) : ℂ) * eC (u p) -
          ∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) * eC (u n)) +
        (∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) * eC (u n) -
          ∫ t in P..(P + winLen P), eC (u t)) := by ring
    rw [hsplit, hz]
    refine (norm_add_le _ _).trans ?_
    have := norm_add_le (∑ p ∈ W, ((ℓ - Real.log p : ℝ) : ℂ) * eC (u p))
      (∑ p ∈ W, ((Real.log p : ℝ) : ℂ) * eC (u p) -
          ∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) * eC (u n))
    rw [norm_sub_rev (∑ p ∈ W, _)] at this
    linarith
  · have hΛ' : |∑ n ∈ intWindow P, Λ n - winLen P| ≤ C * P / ℓ ^ 202 := by
      have h1 : ((∑ n ∈ intWindow P, Λ n - winLen P : ℝ) : ℂ) =
          ∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) - ((winLen P : ℝ) : ℂ) := by push_cast; rfl
      rw [← Real.norm_eq_abs, ← Complex.norm_real, h1]
      exact hΛ
    have hS' : |∑ n ∈ intWindow P, Λ n - ∑ p ∈ W, Real.log p| ≤ Q := by
      have h1 : ((∑ n ∈ intWindow P, Λ n - ∑ p ∈ W, Real.log p : ℝ) : ℂ) =
          ∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) * (fun _ => (1 : ℂ)) n -
          ∑ p ∈ W, ((Real.log p : ℝ) : ℂ) * (fun _ => (1 : ℂ)) p := by
        push_cast; simp
      rw [← Real.norm_eq_abs, ← Complex.norm_real, h1]
      exact hS
    rw [abs_le] at hΛ' hS' ⊢
    constructor <;> linarith [hΛ'.1, hΛ'.2, hS'.1, hS'.2]
  · have := Finset.card_nsmul_le_sum W (fun p => Real.log p) ℓ
      (fun p hp => (avg_weight hP1.le (Finset.mem_filter.1 hp).1).1)
    simpa [nsmul_eq_mul] using this
  · have := Finset.sum_le_card_nsmul W (fun p => Real.log p) (ℓ + winLen P / P)
      (fun p hp => (avg_weight hP1.le (Finset.mem_filter.1 hp).1).2)
    rw [nsmul_eq_mul] at this
    exact this

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.TypeI -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Type I sums

MRSTT, proof of Proposition 1.12 (i): the Type I sums of Vaughan's identity
`∑_n (α * 1)(n) e(f n)` and `∑_n (α' * log)(n) e(f n)` over the window, from the exponential
sums over integers (`IntSumBound`) applied at the scale `X = P / m`.
-/

namespace Singmaster

open ArithmeticFunction
open scoped ArithmeticFunction ArithmeticFunction.Moebius ArithmeticFunction.zeta

theorem t1_one_le_log {P : ℝ} (hP : 8 ≤ P) : 1 ≤ Real.log P := by
  rw [Real.le_log_iff_exp_le (by linarith)]
  have := Real.exp_one_lt_d9
  linarith

/-- Partial summation with nonnegative increasing weights. -/
theorem t1_abel (w : ℕ → ℝ) (hw0 : ∀ k, 0 ≤ w k) (hw : Monotone w) (u : ℕ → ℂ) (k₀ k₁ : ℕ)
    (S : ℝ) (hS0 : 0 ≤ S)
    (hS : ∀ k ∈ Finset.Icc k₀ k₁, ‖∑ k' ∈ Finset.Icc k₀ k, u k'‖ ≤ S) :
    ‖∑ k ∈ Finset.Icc k₀ k₁, (w k : ℂ) * u k‖ ≤ 2 * w k₁ * S := by
  by_cases hk : k₀ ≤ k₁
  swap
  · rw [Finset.Icc_eq_empty (by omega), Finset.sum_empty, norm_zero]
    have := hw0 k₁
    positivity
  have key : ∀ n, k₀ ≤ n → n ≤ k₁ →
      ‖∑ k ∈ Finset.Icc k₀ n, (w k : ℂ) * u k - (w n : ℂ) * ∑ k ∈ Finset.Icc k₀ n, u k‖ ≤
        S * (w n - w k₀) := by
    intro n hn
    induction n, hn using Nat.le_induction with
    | base => intro _; simp
    | succ n hn ih =>
      intro hn1
      have ih := ih (by omega)
      rw [Finset.sum_Icc_succ_top (by omega), Finset.sum_Icc_succ_top (by omega)]
      have hS' := hS n (Finset.mem_Icc.2 ⟨hn, by omega⟩)
      have hmono : w n ≤ w (n + 1) := hw (Nat.le_succ n)
      have e : ∑ k ∈ Finset.Icc k₀ n, (w k : ℂ) * u k + (w (n + 1) : ℂ) * u (n + 1) -
          (w (n + 1) : ℂ) * (∑ k ∈ Finset.Icc k₀ n, u k + u (n + 1)) =
          (∑ k ∈ Finset.Icc k₀ n, (w k : ℂ) * u k - (w n : ℂ) * ∑ k ∈ Finset.Icc k₀ n, u k) +
            (((w n - w (n + 1) : ℝ)) : ℂ) * ∑ k ∈ Finset.Icc k₀ n, u k := by
        push_cast; ring
      rw [e]
      calc _ ≤ ‖∑ k ∈ Finset.Icc k₀ n, (w k : ℂ) * u k -
            (w n : ℂ) * ∑ k ∈ Finset.Icc k₀ n, u k‖ +
            ‖(((w n - w (n + 1) : ℝ)) : ℂ) * ∑ k ∈ Finset.Icc k₀ n, u k‖ := norm_add_le _ _
        _ ≤ S * (w n - w k₀) + (w (n + 1) - w n) * S := by
          gcongr
          rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonpos (by linarith)]
          gcongr
          · linarith
        _ = S * (w (n + 1) - w k₀) := by ring
  have h1 := key k₁ hk le_rfl
  have h2 := hS k₁ (Finset.mem_Icc.2 ⟨hk, le_rfl⟩)
  have h3 : ‖(w k₁ : ℂ) * ∑ k ∈ Finset.Icc k₀ k₁, u k‖ ≤ w k₁ * S := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hw0 k₁)]
    exact mul_le_mul_of_nonneg_left h2 (hw0 k₁)
  have h4 := hw0 k₀
  calc ‖∑ k ∈ Finset.Icc k₀ k₁, (w k : ℂ) * u k‖
      = ‖(∑ k ∈ Finset.Icc k₀ k₁, (w k : ℂ) * u k -
          (w k₁ : ℂ) * ∑ k ∈ Finset.Icc k₀ k₁, u k) +
          (w k₁ : ℂ) * ∑ k ∈ Finset.Icc k₀ k₁, u k‖ := by congr 1; ring
    _ ≤ _ := norm_add_le _ _
    _ ≤ S * (w k₁ - w k₀) + w k₁ * S := add_le_add h1 h3
    _ ≤ 2 * w k₁ * S := by nlinarith

theorem t1_harm (n : ℕ) : ∑ m ∈ Finset.Icc 1 n, (1 / (m : ℝ)) ≤ 1 + Real.log n := by
  have := harmonic_le_one_add_log n
  simp_rw [harmonic_eq_sum_Icc, Rat.cast_sum, Rat.cast_inv, Rat.cast_natCast] at this
  simpa [one_div] using this

/-- The sum over `k` with `m k` in the window, at the scale `X = P / m`. -/
theorem t1_core {ε A c B C P₁ : ℝ} (h : IntSumBound ε A c B C P₁) (hC : 0 ≤ C)
    {P N M : ℝ} {j : ℕ} (hP1 : P₁ ≤ P) (hP : 8 ≤ P) (hj : 2 ≤ j)
    (hjl : (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ))
    (hN : |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)))
    (hM : |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε))) {m : ℕ} (hm1 : 1 ≤ m)
    (hm : (m : ℝ) ≤ P ^ (2 / 3 : ℝ)) {b : ℝ} (hb : b ≤ (P + winLen P) / m) :
    ‖∑ k ∈ Finset.Icc ⌈P / m⌉₊ ⌊b⌋₊, eC (phaseF N M j ((m : ℝ) * k))‖ ≤
      C * (P / m) * ((1 + sizeF P N M j) ^ (-c) * Real.log P ^ (B * A) +
        1 / Real.log P ^ A) := by
  have hP0 : 0 < P := by linarith
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm1
  have hm1' : (1 : ℝ) ≤ m := by exact_mod_cast hm1
  have hF : 0 ≤ sizeF P N M j :=
    add_nonneg (div_nonneg (abs_nonneg _) hP0.le) (div_nonneg (abs_nonneg _) (pow_pos hP0 j).le)
  have hR : 0 ≤ C * (P / m) * ((1 + sizeF P N M j) ^ (-c) * Real.log P ^ (B * A) +
        1 / Real.log P ^ A) := by
    have hl : 0 ≤ Real.log P := by linarith [t1_one_le_log hP]
    have h1 : 0 ≤ (1 + sizeF P N M j) ^ (-c) := Real.rpow_nonneg (by linarith) _
    have h2 : 0 ≤ Real.log P ^ (B * A) := Real.rpow_nonneg hl _
    have h3 : 0 ≤ 1 / Real.log P ^ A := by positivity
    positivity
  by_cases hab : P / m ≤ b
  · have hN' : |N / m| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) := by
      rw [abs_div, abs_of_pos hm0]
      exact (div_le_self (abs_nonneg N) hm1').trans hN
    have hM' : |M / (m : ℝ) ^ j| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) := by
      rw [abs_div, abs_of_pos (pow_pos hm0 j)]
      exact (div_le_self (abs_nonneg M) (one_le_pow₀ hm1')).trans hM
    have h1 : P ^ (1 / 3 : ℝ) ≤ P / m := by
      rw [le_div_iff₀ hm0]
      calc P ^ (1 / 3 : ℝ) * m ≤ P ^ (1 / 3 : ℝ) * P ^ (2 / 3 : ℝ) :=
            mul_le_mul_of_nonneg_left hm (Real.rpow_nonneg hP0.le _)
        _ = P := by rw [← Real.rpow_add hP0]; norm_num
    have h2 : P / m ≤ P := div_le_self hP0.le hm1'
    have h3 : b ≤ P / m + (P / m) / Real.log P ^ (100 : ℝ) := by
      have : (P + winLen P) / m = P / m + (P / m) / Real.log P ^ (100 : ℝ) := by
        unfold winLen; ring
      linarith
    have key := h P (P / m) (N / m) (M / (m : ℝ) ^ j) (P / m) b j hP1 hj hjl hN' hM' h1 h2
      le_rfl hab h3
    have hF' : |N / m| / (P / m) + |M / (m : ℝ) ^ j| / (P / m) ^ j = sizeF P N M j := by
      unfold sizeF
      rw [abs_div, abs_div, abs_of_pos hm0, abs_of_pos (pow_pos hm0 j)]
      have e1 : |N| / m / (P / m) = |N| / P := by field_simp
      have e2 : |M| / (m : ℝ) ^ j / (P / m) ^ j = |M| / P ^ j := by
        rw [div_pow]; field_simp
      rw [e1, e2]
    rw [hF'] at key
    have hs : ∑ k ∈ Finset.Icc ⌈P / m⌉₊ ⌊b⌋₊, eC (phaseF N M j ((m : ℝ) * k)) =
        ∑ n ∈ Finset.Icc ⌈P / m⌉₊ ⌊b⌋₊, eC (N / m / n + M / (m : ℝ) ^ j / (n : ℝ) ^ j) := by
      refine Finset.sum_congr rfl fun k _ => ?_
      unfold phaseF
      congr 1
      rw [div_div, mul_pow, div_div]
    rw [hs]
    calc _ ≤ _ := key
      _ = _ := by ring
  · rw [Finset.Icc_eq_empty, Finset.sum_empty, norm_zero]
    · exact hR
    · intro hle
      have hpos : 0 < ⌈P / m⌉₊ := Nat.ceil_pos.2 (by positivity)
      have : ⌊b⌋₊ < ⌈P / m⌉₊ := by
        rw [Nat.floor_lt' hpos.ne']
        exact lt_of_lt_of_le (not_le.1 hab) (Nat.le_ceil _)
      omega

/-- The cofactors `k` with `m k` in the window form an interval. -/
theorem t1_inner {P : ℝ} (hP : 1 ≤ P) (N M : ℝ) (j : ℕ) (f g : ArithmeticFunction ℝ) {m : ℕ}
    (hm : 1 ≤ m) :
    ∑ k ∈ Finset.Icc 1 ⌊P + winLen P⌋₊, ((f m * g k : ℝ) : ℂ) *
        (if P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P then
          eC (phaseF N M j ((m : ℝ) * k)) else 0) =
      (f m : ℂ) * ∑ k ∈ Finset.Icc ⌈P / m⌉₊ ⌊(P + winLen P) / m⌋₊,
        (g k : ℂ) * eC (phaseF N M j ((m : ℝ) * k)) := by
  have hP0 : 0 < P := by linarith
  have hm0 : (0 : ℝ) < m := by exact_mod_cast hm
  have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast hm
  have hL := winLen_nonneg hP
  have hfil : (Finset.Icc 1 ⌊P + winLen P⌋₊).filter
      (fun k : ℕ => P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P) =
      Finset.Icc ⌈P / m⌉₊ ⌊(P + winLen P) / m⌋₊ := by
    have hpos : 0 < ⌈P / m⌉₊ := Nat.ceil_pos.2 (by positivity)
    have hfl : ⌊(P + winLen P) / m⌋₊ ≤ ⌊P + winLen P⌋₊ :=
      Nat.floor_le_floor (div_le_self (by linarith) hm1)
    ext k
    simp only [Finset.mem_filter, Finset.mem_Icc]
    have hc : ⌈P / m⌉₊ ≤ k ↔ P ≤ (m : ℝ) * k := by
      rw [Nat.ceil_le, div_le_iff₀ hm0, mul_comm]
    have hf : k ≤ ⌊(P + winLen P) / m⌋₊ ↔ (m : ℝ) * k ≤ P + winLen P := by
      rw [Nat.le_floor_iff (div_nonneg (by linarith) hm0.le), le_div_iff₀ hm0, mul_comm]
    rw [hc, hf]
    constructor
    · rintro ⟨_, h1, h2⟩
      exact ⟨h1, h2⟩
    · rintro ⟨h1, h2⟩
      have hk : 1 ≤ k := le_trans hpos (hc.2 h1)
      refine ⟨⟨hk, ?_⟩, h1, h2⟩
      exact le_trans (hf.2 h2) hfl
  have e : ∀ k : ℕ, ((f m * g k : ℝ) : ℂ) *
      (if P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P then
        eC (phaseF N M j ((m : ℝ) * k)) else 0) =
      (f m : ℂ) * (if P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P then
        (g k : ℂ) * eC (phaseF N M j ((m : ℝ) * k)) else 0) := by
    intro k
    split_ifs <;> push_cast <;> ring
  simp_rw [e]
  rw [← Finset.mul_sum, ← Finset.sum_filter, hfil]

theorem t1_master {ε A c B C P₁ : ℝ} (h : IntSumBound ε A c B C P₁) (hC : 0 ≤ C)
    (f g : ArithmeticFunction ℝ) (Cf G : ℝ) (hCf : 0 ≤ Cf) (hG0 : 0 ≤ G)
    {P N M : ℝ} {j : ℕ} (hP1 : P₁ ≤ P) (hP : 8 ≤ P) (hj : 2 ≤ j)
    (hjl : (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ))
    (hN : |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)))
    (hM : |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)))
    (hfY : ∀ m : ℕ, P ^ (2 / 3 : ℝ) < m → f m = 0) (hf : ∀ m, |f m| ≤ Cf)
    (hg0 : ∀ k, 0 ≤ g k) (hgm : Monotone fun k : ℕ => g k)
    (hG : ∀ k, k ≤ ⌊P + winLen P⌋₊ → g k ≤ G) :
    ‖winSum P N M j (f * g)‖ ≤ 4 * Cf * G * C * P * Real.log P *
      ((1 + sizeF P N M j) ^ (-c) * Real.log P ^ (B * A) + 1 / Real.log P ^ A) := by
  have hP0 : 0 < P := by linarith
  have hl1 := t1_one_le_log hP
  have hl : 0 ≤ Real.log P := by linarith
  have hF : 0 ≤ sizeF P N M j :=
    add_nonneg (div_nonneg (abs_nonneg _) hP0.le) (div_nonneg (abs_nonneg _) (pow_pos hP0 j).le)
  have hR0 : 0 ≤ (1 + sizeF P N M j) ^ (-c) * Real.log P ^ (B * A) + 1 / Real.log P ^ A := by
    have h1 : 0 ≤ (1 + sizeF P N M j) ^ (-c) := Real.rpow_nonneg (by linarith) _
    have h2 : 0 ≤ Real.log P ^ (B * A) := Real.rpow_nonneg hl _
    have h3 : 0 ≤ 1 / Real.log P ^ A := by positivity
    positivity
  set R := (1 + sizeF P N M j) ^ (-c) * Real.log P ^ (B * A) + 1 / Real.log P ^ A with hR
  set K := Cf * 2 * G * C * P * R with hK
  have hK0 : 0 ≤ K := by positivity
  rw [winSum_mul (by linarith)]
  have hterm : ∀ m ∈ Finset.Icc 1 ⌊P + winLen P⌋₊,
      ‖∑ k ∈ Finset.Icc 1 ⌊P + winLen P⌋₊, ((f m * g k : ℝ) : ℂ) *
        (if P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P then
          eC (phaseF N M j ((m : ℝ) * k)) else 0)‖ ≤
      if (m : ℝ) ≤ P ^ (2 / 3 : ℝ) then K * (1 / (m : ℝ)) else 0 := by
    intro m hm
    have hm1 : 1 ≤ m := (Finset.mem_Icc.1 hm).1
    rw [t1_inner (by linarith) N M j f g hm1]
    split_ifs with hmY
    · have hm0 : (0 : ℝ) < m := by exact_mod_cast hm1
      have hS0 : 0 ≤ C * (P / m) * R := by positivity
      have hab := t1_abel (fun k => g k) hg0 hgm
        (fun k => eC (phaseF N M j ((m : ℝ) * k))) ⌈P / m⌉₊ ⌊(P + winLen P) / m⌋₊
        (C * (P / m) * R) hS0 (by
          intro k hk
          have hk' : (k : ℝ) ≤ (P + winLen P) / m :=
            le_trans (Nat.cast_le.2 (Finset.mem_Icc.1 hk).2) (Nat.floor_le
              (div_nonneg (by linarith [winLen_nonneg (by linarith : 1 ≤ P)]) hm0.le))
          have := t1_core h hC hP1 hP hj hjl hN hM hm1 hmY hk'
          rwa [Nat.floor_natCast] at this)
      have hk1 : ⌊(P + winLen P) / m⌋₊ ≤ ⌊P + winLen P⌋₊ :=
        Nat.floor_le_floor (div_le_self (by linarith [winLen_nonneg (by linarith : 1 ≤ P)])
          (by exact_mod_cast hm1))
      have hgk := hG _ hk1
      rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
      calc |f m| * ‖∑ k ∈ Finset.Icc ⌈P / m⌉₊ ⌊(P + winLen P) / m⌋₊,
            (g k : ℂ) * eC (phaseF N M j ((m : ℝ) * k))‖
          ≤ Cf * (2 * G * (C * (P / m) * R)) := by
            gcongr
            · exact (hf m)
            · refine hab.trans ?_
              gcongr
        _ = K * (1 / (m : ℝ)) := by rw [hK]; field_simp
    · rw [hfY m (not_le.1 hmY)]
      simp
  refine (norm_sum_le _ _).trans ((Finset.sum_le_sum hterm).trans ?_)
  rw [← Finset.sum_filter]
  have hsub : (Finset.Icc 1 ⌊P + winLen P⌋₊).filter (fun m : ℕ => (m : ℝ) ≤ P ^ (2 / 3 : ℝ)) ⊆
      Finset.Icc 1 ⌊P ^ (2 / 3 : ℝ)⌋₊ := by
    intro m hm
    rw [Finset.mem_filter, Finset.mem_Icc] at hm
    exact Finset.mem_Icc.2 ⟨hm.1.1, Nat.le_floor hm.2⟩
  refine (Finset.sum_le_sum_of_subset_of_nonneg hsub (fun m _ _ => by positivity)).trans ?_
  rw [← Finset.mul_sum]
  have hlog : Real.log (⌊P ^ (2 / 3 : ℝ)⌋₊ : ℝ) ≤ Real.log P := by
    by_cases h0 : ⌊P ^ (2 / 3 : ℝ)⌋₊ = 0
    · rw [h0]; simpa using hl
    · apply Real.log_le_log (by exact_mod_cast Nat.pos_of_ne_zero h0)
      refine (Nat.floor_le (Real.rpow_nonneg hP0.le _)).trans ?_
      calc P ^ (2 / 3 : ℝ) ≤ P ^ (1 : ℝ) :=
            Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
        _ = P := Real.rpow_one P
  calc K * ∑ m ∈ Finset.Icc 1 ⌊P ^ (2 / 3 : ℝ)⌋₊, (1 / (m : ℝ))
      ≤ K * (1 + Real.log P) :=
        mul_le_mul_of_nonneg_left ((t1_harm _).trans (by linarith)) hK0
    _ ≤ K * (2 * Real.log P) := mul_le_mul_of_nonneg_left (by linarith) hK0
    _ = _ := by rw [hK]; ring

theorem t1_nat_monotone_log : Monotone fun k : ℕ => ArithmeticFunction.log k := by
  intro a b hab
  simp only [ArithmeticFunction.log_apply]
  rcases Nat.eq_zero_or_pos a with rfl | ha
  · simpa using Real.log_natCast_nonneg b
  · exact Real.log_le_log (by exact_mod_cast ha) (by exact_mod_cast hab)

theorem t1_trunc_mu_le (y : ℝ) (n : ℕ) : |truncLE (μ : ArithmeticFunction ℝ) y n| ≤ 1 := by
  rw [truncLE_apply]
  split_ifs
  · rw [ArithmeticFunction.intCoe_apply]
    have := abs_moebius_le_one (n := n)
    exact_mod_cast this
  · simp

theorem t1_log_nat_le {P : ℝ} (hP : 1 ≤ P) {m : ℕ} (hm : (m : ℝ) ≤ P) :
    Real.log m ≤ Real.log P := by
  rcases Nat.eq_zero_or_pos m with rfl | h0
  · simpa using Real.log_nonneg hP
  · exact Real.log_le_log (by exact_mod_cast h0) hm

theorem t1_vA_apply_le (P : ℝ) (m : ℕ) : |vA P m| ≤ Real.log m := by
  unfold vA
  rw [ArithmeticFunction.mul_apply, ← ArithmeticFunction.vonMangoldt_sum,
    ← Nat.sum_divisorsAntidiagonal' (fun a b => (Λ b : ℝ))]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun x _ => ?_)
  rw [abs_mul]
  have h1 := t1_trunc_mu_le (vY P) x.1
  have h2 : |truncLE Λ (vY P) x.2| ≤ Λ x.2 := by
    rw [truncLE_apply]
    split_ifs
    · rw [abs_of_nonneg ArithmeticFunction.vonMangoldt_nonneg]
    · simp
  calc |truncLE (μ : ArithmeticFunction ℝ) (vY P) x.1| * |truncLE Λ (vY P) x.2|
      ≤ 1 * Λ x.2 := mul_le_mul h1 h2 (abs_nonneg _) zero_le_one
    _ = Λ x.2 := one_mul _

theorem t1_vA_support {P : ℝ} (hP : 0 < P) (m : ℕ) (hm : P ^ (2 / 3 : ℝ) < m) : vA P m = 0 := by
  unfold vA
  rw [ArithmeticFunction.mul_apply]
  refine Finset.sum_eq_zero fun x hx => ?_
  rw [Nat.mem_divisorsAntidiagonal] at hx
  have hxm : (x.1 : ℝ) * x.2 = m := by exact_mod_cast hx.1
  have hy : vY P * vY P = P ^ (2 / 3 : ℝ) := by
    unfold vY; rw [← Real.rpow_add hP]; norm_num
  have hy0 : 0 ≤ vY P := Real.rpow_nonneg hP.le _
  by_cases h1 : (x.1 : ℝ) ≤ vY P
  · by_cases h2 : (x.2 : ℝ) ≤ vY P
    · exfalso
      have : (x.1 : ℝ) * x.2 ≤ vY P * vY P :=
        mul_le_mul h1 h2 (Nat.cast_nonneg _) hy0
      linarith
    · simp [truncLE_apply, h2]
  · simp [truncLE_apply, h1]

theorem typeI_zeta {ε A c B C P₁ : ℝ} (h : IntSumBound ε A c B C P₁) (hC : 0 ≤ C) (hB : 0 ≤ B)
    (hA : 1 ≤ A) :
    ∃ C' P₂ : ℝ, 0 ≤ C' ∧ ∀ (P N M : ℝ) (j : ℕ), max P₁ P₂ ≤ P → 2 ≤ j →
      (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) →
      |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) → |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) →
      ‖winSum P N M j (vA P * (ζ : ArithmeticFunction ℝ))‖ ≤
        C' * P * Real.log P ^ 2 *
          ((1 + sizeF P N M j) ^ (-c) * Real.log P ^ (B * A) + 1 / Real.log P ^ A) := by
  have _hA := hA
  have _hB := hB
  refine ⟨4 * C, 8, by positivity, fun P N M j hPm hj hjl hN hM => ?_⟩
  have hP1 : P₁ ≤ P := le_trans (le_max_left _ _) hPm
  have hP : 8 ≤ P := le_trans (le_max_right _ _) hPm
  have hP0 : 0 < P := by linarith
  have hl := t1_one_le_log hP
  have hP23 : P ^ (2 / 3 : ℝ) ≤ P := by
    calc P ^ (2 / 3 : ℝ) ≤ P ^ (1 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
      _ = P := Real.rpow_one P
  have key := t1_master h hC (vA P) (ζ : ArithmeticFunction ℝ) (Real.log P) 1 (by linarith)
    zero_le_one hP1 hP hj hjl hN hM (fun m hm => t1_vA_support hP0 m hm)
    (fun m => by
      by_cases hm : (m : ℝ) ≤ P ^ (2 / 3 : ℝ)
      · exact (t1_vA_apply_le P m).trans (t1_log_nat_le (by linarith) (hm.trans hP23))
      · rw [t1_vA_support hP0 m (not_le.1 hm)]
        simpa using (by linarith : (0 : ℝ) ≤ Real.log P))
    (fun k => by
      by_cases hk : k = 0 <;>
        simp [ArithmeticFunction.natCoe_apply, ArithmeticFunction.zeta_apply, hk])
    (fun a b hab => by
      by_cases ha : a = 0 <;> by_cases hb : b = 0 <;>
        simp [ArithmeticFunction.natCoe_apply, ArithmeticFunction.zeta_apply, ha, hb]
      omega)
    (fun k _ => by
      by_cases hk : k = 0 <;>
        simp [ArithmeticFunction.natCoe_apply, ArithmeticFunction.zeta_apply, hk])
  calc _ ≤ _ := key
    _ = _ := by ring

theorem typeI_log {ε A c B C P₁ : ℝ} (h : IntSumBound ε A c B C P₁) (hC : 0 ≤ C) (hB : 0 ≤ B)
    (hA : 1 ≤ A) :
    ∃ C' P₂ : ℝ, 0 ≤ C' ∧ ∀ (P N M : ℝ) (j : ℕ), max P₁ P₂ ≤ P → 2 ≤ j →
      (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) →
      |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) → |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) →
      ‖winSum P N M j (vT1 P)‖ ≤
        C' * P * Real.log P ^ 2 *
          ((1 + sizeF P N M j) ^ (-c) * Real.log P ^ (B * A) + 1 / Real.log P ^ A) := by
  have _hA := hA
  have _hB := hB
  refine ⟨8 * C, 8, by positivity, fun P N M j hPm hj hjl hN hM => ?_⟩
  have hP1 : P₁ ≤ P := le_trans (le_max_left _ _) hPm
  have hP : 8 ≤ P := le_trans (le_max_right _ _) hPm
  have hP0 : 0 < P := by linarith
  have hl := t1_one_le_log hP
  have hy : vY P ≤ P ^ (2 / 3 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
  have hL : winLen P ≤ P := by
    unfold winLen
    exact div_le_self hP0.le (Real.one_le_rpow hl (by norm_num))
  have hlog2 : Real.log 2 ≤ Real.log P := Real.log_le_log two_pos (by linarith)
  have key := t1_master h hC (truncLE (μ : ArithmeticFunction ℝ) (vY P)) ArithmeticFunction.log
    1 (2 * Real.log P) zero_le_one (by linarith) hP1 hP hj hjl hN hM
    (fun m hm => by
      rw [truncLE_apply, ite_eq_right_iff.2 fun h => absurd h (not_le.2 (lt_of_le_of_lt hy hm))])
    (t1_trunc_mu_le _)
    (fun k => by simpa [ArithmeticFunction.log_apply] using Real.log_natCast_nonneg k)
    t1_nat_monotone_log
    (fun k hk => by
      have hkP : (k : ℝ) ≤ 2 * P := by
        have : (k : ℝ) ≤ P + winLen P :=
          (Nat.cast_le.2 hk).trans
            (Nat.floor_le (by linarith [winLen_nonneg (by linarith : 1 ≤ P)]))
        linarith
      rw [ArithmeticFunction.log_apply]
      have := t1_log_nat_le (by linarith : 1 ≤ 2 * P) hkP
      rw [Real.log_mul two_ne_zero hP0.ne'] at this
      linarith)
  calc _ ≤ _ := key
    _ = _ := by ring

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.Pair -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The pair estimate for Type II sums

MRSTT, proof of Proposition 1.12 (i), Type II: the sums `X_{n,n'}`, i.e. the exponential sum over
the block variable `m` of `e(f(m k) - f(m k'))`, with phase
`N (1/k - 1/k') / m + M (1/k^j - 1/k'^j) / m^j`, to which `IntSumBound` applies at the scale
`X = K`. Its size is at least `F |k - k'| / (4 P / K)`.
-/

namespace Singmaster

theorem pair_pow_sub (i : ℕ) {k k' : ℝ} (hk : 0 < k) (hkk : k ≤ k') :
    k ^ i * (k' - k) ≤ k' ^ (i + 1) - k ^ (i + 1) := by
  rw [← geom_sum₂_mul]
  have hk' : 0 ≤ k' := hk.le.trans hkk
  have hd : 0 ≤ k' - k := by linarith
  refine mul_le_mul_of_nonneg_right ?_ hd
  have h0 : (0 : ℕ) ∈ Finset.range (i + 1) := by simp
  have := Finset.single_le_sum (f := fun l => k' ^ l * k ^ (i + 1 - 1 - l))
    (fun l _ => by positivity) h0
  simpa using this

theorem pair_inv_sub {k k' N₀ u : ℝ} (hk : 0 < k) (hkk : k ≤ k') (hN₀ : 0 < N₀)
    (hk' : k' ≤ N₀ * u) (hu : u ^ 2 ≤ 2) :
    (k' - k) / (2 * N₀ ^ 2) ≤ 1 / k - 1 / k' := by
  have hk'0 : 0 < k' := hk.trans_le hkk
  have h1 : 1 / k - 1 / k' = (k' - k) / (k * k') := by field_simp
  rw [h1]
  have hd : 0 ≤ k' - k := by linarith
  have hu0 : 0 ≤ u := by
    by_contra h
    have := mul_neg_of_pos_of_neg hN₀ (not_le.1 h)
    linarith
  refine div_le_div_of_nonneg_left hd (by positivity) ?_
  calc k * k' ≤ k' * k' := by gcongr
    _ ≤ (N₀ * u) * (N₀ * u) := by gcongr
    _ = N₀ ^ 2 * u ^ 2 := by ring
    _ ≤ N₀ ^ 2 * 2 := by gcongr
    _ = 2 * N₀ ^ 2 := by ring

theorem pair_inv_pow_sub (i : ℕ) {k k' N₀ u : ℝ} (hk : 0 < k) (hkk : k ≤ k') (hN₀ : 0 < N₀)
    (hk' : k' ≤ N₀ * u) (hu : u ^ (i + 2) ≤ 2) :
    (k' - k) / (2 * N₀ ^ (i + 2)) ≤ 1 / k ^ (i + 1) - 1 / k' ^ (i + 1) := by
  have hk'0 : 0 < k' := hk.trans_le hkk
  have hd : 0 ≤ k' - k := by linarith
  have h1 : 1 / k ^ (i + 1) - 1 / k' ^ (i + 1) =
      (k' ^ (i + 1) - k ^ (i + 1)) / (k ^ (i + 1) * k' ^ (i + 1)) := by field_simp
  have h2 : (k' - k) / (k * k' ^ (i + 1)) ≤
      (k' ^ (i + 1) - k ^ (i + 1)) / (k ^ (i + 1) * k' ^ (i + 1)) := by
    have e : (k' - k) / (k * k' ^ (i + 1)) =
        (k ^ i * (k' - k)) / (k ^ (i + 1) * k' ^ (i + 1)) := by
      field_simp
      ring
    rw [e]
    exact div_le_div_of_nonneg_right (pair_pow_sub i hk hkk) (by positivity)
  rw [h1]
  refine le_trans ?_ h2
  refine div_le_div_of_nonneg_left hd (by positivity) ?_
  calc k * k' ^ (i + 1) ≤ k' * k' ^ (i + 1) := by gcongr
    _ = k' ^ (i + 2) := by ring
    _ ≤ (N₀ * u) ^ (i + 2) := by gcongr
    _ = N₀ ^ (i + 2) * u ^ (i + 2) := by rw [mul_pow]
    _ ≤ N₀ ^ (i + 2) * 2 := by gcongr
    _ = 2 * N₀ ^ (i + 2) := by ring

/-- Key size inequality, for `k ≤ k'`. -/
theorem pair_key_le (N M : ℝ) (j : ℕ) (hj : 1 ≤ j) {K N₀ P k k' u : ℝ} (hK : 0 < K)
    (hN₀ : 0 < N₀) (hP : K * N₀ = P) (hk : 0 < k) (hkk : k ≤ k') (hk' : k' ≤ N₀ * u)
    (hu : u ^ (j + 1) ≤ 2) (hu1 : 1 ≤ u) :
    (|N| / P + |M| / P ^ j) * ((k' - k) / N₀) / 2 ≤
      |N * (1 / k - 1 / k')| / K + |M * (1 / k ^ j - 1 / k' ^ j)| / K ^ j := by
  obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
  have hu2 : u ^ 2 ≤ 2 := by
    refine le_trans ?_ hu
    exact pow_le_pow_right₀ hu1 (by omega)
  have hu3 : u ^ (i + 2) ≤ 2 := hu
  have hd : 0 ≤ k' - k := by linarith
  have hA := pair_inv_sub hk hkk hN₀ hk' hu2
  have hB := pair_inv_pow_sub i hk hkk hN₀ hk' hu3
  have hk'0 : 0 < k' := hk.trans_le hkk
  have hA0 : 0 ≤ 1 / k - 1 / k' := le_trans (by positivity) hA
  have hB0 : 0 ≤ 1 / k ^ (i + 1) - 1 / k' ^ (i + 1) := le_trans (by positivity) hB
  have hKP : 0 < P := hP ▸ mul_pos hK hN₀
  have e1 : |N * (1 / k - 1 / k')| / K = |N| * (1 / k - 1 / k') / K := by
    rw [abs_mul, abs_of_nonneg hA0]
  have e2 : |M * (1 / k ^ (i + 1) - 1 / k' ^ (i + 1))| / K ^ (i + 1) =
      |M| * (1 / k ^ (i + 1) - 1 / k' ^ (i + 1)) / K ^ (i + 1) := by
    rw [abs_mul, abs_of_nonneg hB0]
  rw [e1, e2]
  have p1 : |N| / P * ((k' - k) / N₀) / 2 ≤ |N| * (1 / k - 1 / k') / K := by
    have : |N| / P * ((k' - k) / N₀) / 2 = |N| * ((k' - k) / (2 * N₀ ^ 2)) / K := by
      rw [← hP]
      field_simp
    rw [this]
    gcongr
  have p2 : |M| / P ^ (i + 1) * ((k' - k) / N₀) / 2 ≤
      |M| * (1 / k ^ (i + 1) - 1 / k' ^ (i + 1)) / K ^ (i + 1) := by
    have : |M| / P ^ (i + 1) * ((k' - k) / N₀) / 2 =
        |M| * ((k' - k) / (2 * N₀ ^ (i + 2))) / K ^ (i + 1) := by
      rw [← hP]
      field_simp
      ring
    rw [this]
    gcongr
  calc (|N| / P + |M| / P ^ (i + 1)) * ((k' - k) / N₀) / 2
      = |N| / P * ((k' - k) / N₀) / 2 + |M| / P ^ (i + 1) * ((k' - k) / N₀) / 2 := by ring
    _ ≤ _ := add_le_add p1 p2

/-- Key size inequality. -/
theorem pair_key (N M : ℝ) (j : ℕ) (hj : 1 ≤ j) {K N₀ P k k' u : ℝ} (hK : 0 < K)
    (hN₀ : 0 < N₀) (hP : K * N₀ = P) (hk : 0 < k) (hk0 : 0 < k') (hk1 : k ≤ N₀ * u)
    (hk' : k' ≤ N₀ * u) (hu : u ^ (j + 1) ≤ 2) (hu1 : 1 ≤ u) :
    (|N| / P + |M| / P ^ j) * (|k - k'| / N₀) / 2 ≤
      |N * (1 / k - 1 / k')| / K + |M * (1 / k ^ j - 1 / k' ^ j)| / K ^ j := by
  rcases le_total k k' with h | h
  · rw [abs_of_nonpos (by linarith : k - k' ≤ 0), neg_sub]
    exact pair_key_le N M j hj hK hN₀ hP hk h hk' hu hu1
  · have := pair_key_le N M j hj hK hN₀ hP hk0 h hk1 hu hu1
    rw [abs_of_nonneg (by linarith : 0 ≤ k - k')]
    have e1 : N * (1 / k' - 1 / k) = -(N * (1 / k - 1 / k')) := by ring
    have e2 : M * (1 / k' ^ j - 1 / k ^ j) = -(M * (1 / k ^ j - 1 / k' ^ j)) := by ring
    rw [e1, e2, abs_neg, abs_neg] at this
    exact this

theorem pair_u_le {P : ℝ} (hP : Real.exp 4 ≤ P) {j : ℕ}
    (hj : (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ)) :
    (1 + 1 / Real.log P ^ (100 : ℝ)) ^ (j + 1) ≤ 2 := by
  have hP0 : 0 < P := lt_of_lt_of_le (Real.exp_pos 4) hP
  have hl4 : 4 ≤ Real.log P := by
    have := Real.log_le_log (Real.exp_pos 4) hP
    rwa [Real.log_exp] at this
  have hl1 : 1 ≤ Real.log P := by linarith
  have hD : Real.log P ^ (100 : ℝ) = Real.log P ^ 100 := by
    exact_mod_cast Real.rpow_natCast (Real.log P) 100
  have hsq : Real.log P ^ (1 / 2 : ℝ) ≤ Real.log P := by
    calc Real.log P ^ (1 / 2 : ℝ) ≤ Real.log P ^ (1 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le hl1 (by norm_num)
      _ = Real.log P := Real.rpow_one _
  have hD4 : 4 * Real.log P ≤ Real.log P ^ 100 := by
    calc 4 * Real.log P ≤ Real.log P * Real.log P := by gcongr
      _ = Real.log P ^ 2 := by ring
      _ ≤ Real.log P ^ 100 := pow_le_pow_right₀ hl1 (by norm_num)
  rw [hD]
  have hjl : (j : ℝ) + 1 ≤ 2 * Real.log P := by linarith
  generalize Real.log P ^ 100 = D at hD4 ⊢
  have hDpos : 0 < D := by linarith
  have hjδ : ((j + 1 : ℕ) : ℝ) * (1 / D) ≤ 1 / 2 := by
    rw [Nat.cast_add, Nat.cast_one, ← mul_div_assoc, mul_one, div_le_iff₀ hDpos]
    linarith
  have hδ0 : 0 ≤ 1 / D := by positivity
  generalize 1 / D = δ at hjδ hδ0 ⊢
  calc (1 + δ) ^ (j + 1) ≤ (Real.exp δ) ^ (j + 1) := by
        gcongr
        linarith [Real.add_one_le_exp δ]
    _ = Real.exp (((j + 1 : ℕ) : ℝ) * δ) := by
        rw [← Real.exp_nat_mul]
    _ ≤ Real.exp (Real.log 2) := by
        apply Real.exp_le_exp.2
        linarith [Real.log_two_gt_d9]
    _ = 2 := Real.exp_log (by norm_num)

theorem pairBound_of_intSum {ε A c B C P₁ : ℝ} (h : IntSumBound ε A c B C P₁) (hC : 0 ≤ C)
    (hc : 0 ≤ c) : ∃ P₂ : ℝ, PairBound ε A c B C P₂ := by
  refine ⟨max P₁ (Real.exp 4), ?_⟩
  intro P N M K a₁ b₁ j k k' hP hj2 hj hN hM hK1 hK2 hKa hab hb hk hkP hk' hk'P
  have hP1 : P₁ ≤ P := le_trans (le_max_left _ _) hP
  have hPe : Real.exp 4 ≤ P := le_trans (le_max_right _ _) hP
  have hP0 : 0 < P := lt_of_lt_of_le (Real.exp_pos 4) hPe
  have hl4 : 4 ≤ Real.log P := by
    have := Real.log_le_log (Real.exp_pos 4) hPe
    rwa [Real.log_exp] at this
  have hl0 : 0 < Real.log P := by linarith
  have hK0 : 0 < K := lt_of_lt_of_le (Real.rpow_pos_of_pos hP0 _) hK1
  have hD : 0 < Real.log P ^ (100 : ℝ) := Real.rpow_pos_of_pos hl0 _
  have hL : winLen P = P * (1 / Real.log P ^ (100 : ℝ)) := by
    unfold winLen
    rw [div_eq_mul_one_div]
  have hu1 : 1 ≤ 1 + 1 / Real.log P ^ (100 : ℝ) := by
    have : 0 ≤ 1 / Real.log P ^ (100 : ℝ) := by positivity
    linarith
  have hu : (1 + 1 / Real.log P ^ (100 : ℝ)) ^ (j + 1) ≤ 2 := pair_u_le hPe hj
  have hN₀ : 0 < P / K := div_pos hP0 hK0
  have hKN : K * (P / K) = P := mul_div_cancel₀ _ hK0.ne'
  have hUk : ∀ x : ℝ, x ≤ (P + winLen P) / K → x ≤ P / K * (1 + 1 / Real.log P ^ (100 : ℝ)) := by
    intro x hx
    refine hx.trans (le_of_eq ?_)
    rw [hL]
    field_simp
  have hpos : ∀ x : ℕ, P / (K * (1 + 1 / Real.log P ^ (100 : ℝ))) ≤ x → 1 ≤ (x : ℝ) := by
    intro x hx
    have h0 : 0 < (x : ℝ) := lt_of_lt_of_le (by positivity) hx
    exact Nat.one_le_cast.2 (by exact_mod_cast h0)
  have hk1 := hpos k hk
  have hk'1 := hpos k' hk'
  have hk0 : (0 : ℝ) < k := by linarith
  have hk'0 : (0 : ℝ) < k' := by linarith
  -- the combined phase
  set N' : ℝ := N * (1 / (k : ℝ) - 1 / k') with hN'
  set M' : ℝ := M * (1 / (k : ℝ) ^ j - 1 / (k' : ℝ) ^ j) with hM'
  have hinv1 : ∀ x : ℝ, 1 ≤ x → 0 < 1 / x ∧ 1 / x ≤ 1 := by
    intro x hx
    exact ⟨by positivity, by rw [div_le_one (by linarith)]; exact hx⟩
  have hdiff : ∀ x y : ℝ, 0 < x → x ≤ 1 → 0 < y → y ≤ 1 → |x - y| ≤ 1 := by
    intro x y hx hx1 hy hy1
    rw [abs_le]
    constructor <;> linarith
  have hN'le : |N'| ≤ |N| := by
    rw [hN', abs_mul]
    have := hdiff _ _ (hinv1 _ hk1).1 (hinv1 _ hk1).2 (hinv1 _ hk'1).1 (hinv1 _ hk'1).2
    calc |N| * |1 / (k : ℝ) - 1 / k'| ≤ |N| * 1 := by gcongr
      _ = |N| := mul_one _
  have hM'le : |M'| ≤ |M| := by
    rw [hM', abs_mul]
    have h1 := hinv1 _ (one_le_pow₀ hk1 : 1 ≤ (k : ℝ) ^ j)
    have h2 := hinv1 _ (one_le_pow₀ hk'1 : 1 ≤ (k' : ℝ) ^ j)
    have := hdiff _ _ h1.1 h1.2 h2.1 h2.2
    calc |M| * |1 / (k : ℝ) ^ j - 1 / (k' : ℝ) ^ j| ≤ |M| * 1 := by gcongr
      _ = |M| := mul_one _
  have hphase : ∀ m : ℕ, phaseF N M j ((m : ℝ) * k) - phaseF N M j ((m : ℝ) * k') =
      N' / m + M' / (m : ℝ) ^ j := by
    intro m
    simp only [phaseF, hN', hM', div_eq_mul_inv, mul_inv, mul_pow, one_mul]
    ring
  -- the interval
  set a : ℝ := max a₁ (max (P / k) (P / k')) with ha
  set b : ℝ := min b₁ (min ((P + winLen P) / k) ((P + winLen P) / k')) with hbdef
  have hb₁ : 0 ≤ b₁ := by
    have : 0 < K := hK0
    linarith
  have hL0 : 0 ≤ P + winLen P := by
    have h1 : 1 ≤ P := by linarith [Real.add_one_le_exp (4 : ℝ)]
    linarith [winLen_nonneg h1]
  have hb0 : 0 ≤ b := by
    rw [hbdef]
    refine le_min hb₁ (le_min ?_ ?_) <;> positivity
  have hset : (Finset.Icc ⌈a₁⌉₊ ⌊b₁⌋₊).filter (fun m : ℕ =>
      P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P ∧
      P ≤ (m : ℝ) * k' ∧ (m : ℝ) * k' ≤ P + winLen P) = Finset.Icc ⌈a⌉₊ ⌊b⌋₊ := by
    ext m
    simp only [Finset.mem_filter, Finset.mem_Icc, Nat.ceil_le, Nat.le_floor_iff hb₁,
      Nat.le_floor_iff hb0]
    simp only [ha, hbdef, max_le_iff, le_min_iff, div_le_iff₀ hk0,
      div_le_iff₀ hk'0, le_div_iff₀ hk0, le_div_iff₀ hk'0]
    tauto
  have hsum : ∑ m ∈ (Finset.Icc ⌈a₁⌉₊ ⌊b₁⌋₊).filter (fun m : ℕ =>
          P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P ∧
          P ≤ (m : ℝ) * k' ∧ (m : ℝ) * k' ≤ P + winLen P),
        eC (phaseF N M j ((m : ℝ) * k) - phaseF N M j ((m : ℝ) * k')) =
      ∑ m ∈ Finset.Icc ⌈a⌉₊ ⌊b⌋₊, eC (N' / m + M' / (m : ℝ) ^ j) := by
    rw [hset]
    exact Finset.sum_congr rfl fun m _ => by rw [hphase m]
  rw [hsum]
  have hnn : 0 ≤ C * (K * (1 + sizeF P N M j / 4 * (|(k : ℝ) - k'| / (P / K))) ^ (-c) *
          Real.log P ^ (B * A) + K / Real.log P ^ A) := by
    have hsz : 0 ≤ sizeF P N M j := by unfold sizeF; positivity
    have : 0 ≤ 1 + sizeF P N M j / 4 * (|(k : ℝ) - k'| / (P / K)) := by positivity
    have h1 : 0 ≤ Real.log P ^ (B * A) := Real.rpow_nonneg hl0.le _
    have h2 : 0 ≤ Real.log P ^ A := Real.rpow_nonneg hl0.le _
    positivity
  by_cases hab' : a ≤ b
  · have hmain := h P K N' M' a b j hP1 hj2 hj (hN'le.trans hN) (hM'le.trans hM) hK1 hK2
      (le_trans hKa (le_max_left _ _)) hab'
      (by
        refine (min_le_left _ _).trans (hb.trans (le_of_eq ?_))
        field_simp)
    refine hmain.trans ?_
    have key := pair_key N M j (by omega) hK0 hN₀ hKN hk0 hk'0 (hUk _ hkP) (hUk _ hk'P) hu hu1
    have hsz : 0 ≤ sizeF P N M j := by unfold sizeF; positivity
    have hX : 0 ≤ sizeF P N M j * (|(k : ℝ) - k'| / (P / K)) := by positivity
    have hF : sizeF P N M j / 4 * (|(k : ℝ) - k'| / (P / K)) ≤ |N'| / K + |M'| / K ^ j := by
      unfold sizeF at hX ⊢
      rw [← hN', ← hM'] at key
      nlinarith
    have hpow : (1 + (|N'| / K + |M'| / K ^ j)) ^ (-c) ≤
        (1 + sizeF P N M j / 4 * (|(k : ℝ) - k'| / (P / K))) ^ (-c) :=
      Real.rpow_le_rpow_of_nonpos (by positivity) (by linarith) (by linarith)
    have h1 : 0 ≤ Real.log P ^ (B * A) := Real.rpow_nonneg hl0.le _
    gcongr
  · have hlt : ⌊b⌋₊ < ⌈a⌉₊ := by
      rw [Nat.lt_ceil]
      exact lt_of_le_of_lt (Nat.floor_le hb0) (not_le.1 hab')
    rw [Finset.Icc_eq_empty_of_lt hlt, Finset.sum_empty, norm_zero]
    exact hnn

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.BlockInequalities -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Real inequalities for the block estimate of the Type II sums

Sums of `(1 + s |d|)^{-c}` over integers and over the distances `|k - k'|` of a block
(`blk_sum_dist`), powers of logarithms against powers of `P` (`blk_log_rpow_le`), and the final
comparison of exponents (`blk_alg`), used in `Singmaster.MRSTT.PrimeSums.Block`.
-/

namespace Singmaster

/-- `x ^ (1 - c) ≤ ...`: the increment bound `x ^ (-c) ≤ 2 (x ^ (1 - c) - (x - 1) ^ (1 - c))`. -/
theorem blk_rpow_step {x c : ℝ} (hx : 1 ≤ x) (hc : 0 ≤ c) (hc2 : c ≤ 1 / 2) :
    x ^ (-c) ≤ 2 * (x ^ (1 - c) - (x - 1) ^ (1 - c)) := by
  have hx0 : 0 < x := by linarith
  have h1 : (x - 1) ^ (1 - c) = x ^ (1 - c) * (1 + (-1 / x)) ^ (1 - c) := by
    rw [← Real.mul_rpow hx0.le]
    · congr 1
      field_simp
      ring
    · have : -1 / x ≥ -1 := by
        rw [ge_iff_le, le_div_iff₀ hx0]; linarith
      linarith
  have h2 : (1 + (-1 / x)) ^ (1 - c) ≤ 1 + (1 - c) * (-1 / x) := by
    apply rpow_one_add_le_one_add_mul_self
    · rw [le_div_iff₀ hx0]; linarith
    · linarith
    · linarith
  have h3 : x ^ (1 - c) = x ^ (-c) * x := by
    rw [sub_eq_add_neg, add_comm, Real.rpow_add_one hx0.ne']
  have hpos : 0 < x ^ (1 - c) := Real.rpow_pos_of_pos hx0 _
  have hxc : 0 < x ^ (-c) := Real.rpow_pos_of_pos hx0 _
  have h4 : (x - 1) ^ (1 - c) ≤ x ^ (1 - c) * (1 + (1 - c) * (-1 / x)) := by
    rw [h1]
    exact mul_le_mul_of_nonneg_left h2 hpos.le
  have h5 : x ^ (1 - c) * (1 + (1 - c) * (-1 / x)) = x ^ (1 - c) - (1 - c) * x ^ (-c) := by
    rw [h3]
    field_simp
    ring
  nlinarith

theorem blk_sum_rpow_le {c : ℝ} (hc : 0 ≤ c) (hc2 : c ≤ 1 / 2) (n : ℕ) :
    ∑ d ∈ Finset.Icc 1 n, ((d : ℝ)) ^ (-c) ≤ 2 * (n : ℝ) ^ (1 - c) := by
  induction n with
  | zero =>
    simp only [Order.lt_one_iff, Finset.Icc_eq_empty_of_lt, Finset.sum_empty,
      CharP.cast_eq_zero, Nat.ofNat_pos, mul_nonneg_iff_of_pos_left]
    exact Real.rpow_nonneg le_rfl _
  | succ n ih =>
    rw [Finset.sum_Icc_succ_top (by omega)]
    have h := blk_rpow_step (x := ((n + 1 : ℕ) : ℝ)) (by simp) hc hc2
    have : ((n + 1 : ℕ) : ℝ) - 1 = n := by push_cast; ring
    rw [this] at h
    linarith

/-- `(1 + s d) ^ (-c) ≤ s ^ (-c) d ^ (-c)`. -/
theorem blk_term_le {s c : ℝ} (hs : 0 < s) (hc : 0 ≤ c) {d : ℝ} (hd : 0 < d) :
    (1 + s * d) ^ (-c) ≤ s ^ (-c) * d ^ (-c) := by
  rw [← Real.mul_rpow hs.le hd.le]
  apply Real.rpow_le_rpow_of_nonpos (by positivity) (by linarith) (by linarith)

theorem blk_sum_icc_le {s c : ℝ} (hs : 0 < s) (hc : 0 < c) (hc2 : c ≤ 1 / 2) (n : ℕ) :
    ∑ d ∈ Finset.Icc 1 n, (1 + s * (d : ℝ)) ^ (-c) ≤ 2 * s ^ (-c) * (n : ℝ) ^ (1 - c) := by
  calc ∑ d ∈ Finset.Icc 1 n, (1 + s * (d : ℝ)) ^ (-c)
      ≤ ∑ d ∈ Finset.Icc 1 n, s ^ (-c) * (d : ℝ) ^ (-c) := by
        apply Finset.sum_le_sum
        intro d hd
        have : (0 : ℝ) < d := by
          have := (Finset.mem_Icc.1 hd).1
          exact_mod_cast this
        exact blk_term_le hs hc.le this
    _ = s ^ (-c) * ∑ d ∈ Finset.Icc 1 n, (d : ℝ) ^ (-c) := by rw [Finset.mul_sum]
    _ ≤ s ^ (-c) * (2 * (n : ℝ) ^ (1 - c)) :=
        mul_le_mul_of_nonneg_left (blk_sum_rpow_le hc.le hc2 n)
          (Real.rpow_nonneg hs.le _)
    _ = 2 * s ^ (-c) * (n : ℝ) ^ (1 - c) := by ring

/-- Sum of `(1 + s |k - k'|) ^ (-c)` over an interval `J = [a, b]` of integers containing `k`. -/
theorem blk_sum_dist {s c : ℝ} (hs : 0 < s) (hc : 0 < c) (hc2 : c ≤ 1 / 2) {a b k : ℕ}
    (hk : k ∈ Finset.Icc a b) :
    ∑ k' ∈ Finset.Icc a b, (1 + s * |(k : ℝ) - k'|) ^ (-c) ≤
      1 + 4 * s ^ (-c) * (((Finset.Icc a b).card : ℕ) : ℝ) ^ (1 - c) := by
  obtain ⟨hak, hkb⟩ := Finset.mem_Icc.1 hk
  set f : ℕ → ℝ := fun k' => (1 + s * |(k : ℝ) - k'|) ^ (-c) with hf
  set D := (Finset.Icc a b).card with hD
  have hDv : D = b + 1 - a := by simp [hD]
  have hsplit : Finset.Icc a b = Finset.Ico a k ∪ insert k (Finset.Ioc k b) := by
    ext x; simp only [Finset.mem_Icc, Finset.mem_union, Finset.mem_Ico, Finset.mem_insert,
      Finset.mem_Ioc]; omega
  have hd1 : Disjoint (Finset.Ico a k) (insert k (Finset.Ioc k b)) := by
    rw [Finset.disjoint_left]
    intro x hx hx'
    simp only [Finset.mem_Ico, Finset.mem_insert, Finset.mem_Ioc] at hx hx'
    omega
  have hk1 : k ∉ Finset.Ioc k b := by simp
  rw [hsplit, Finset.sum_union hd1, Finset.sum_insert hk1]
  have hfk : f k = 1 := by simp [hf]
  have hL : ∑ x ∈ Finset.Ico a k, f x ≤ 2 * s ^ (-c) * (D : ℝ) ^ (1 - c) := by
    have : ∑ x ∈ Finset.Ico a k, f x = ∑ d ∈ Finset.Icc 1 (k - a), (1 + s * (d : ℝ)) ^ (-c) := by
      refine Finset.sum_nbij' (fun x => k - x) (fun d => k - d) ?_ ?_ ?_ ?_ ?_
      · intro x hx
        simp only [Finset.mem_Ico, Finset.mem_Icc] at hx ⊢
        omega
      · intro d hd
        simp only [Finset.mem_Ico, Finset.mem_Icc] at hd ⊢
        omega
      · intro x hx
        simp only [Finset.mem_Ico] at hx
        omega
      · intro d hd
        simp only [Finset.mem_Icc] at hd
        omega
      · intro x hx
        simp only [Finset.mem_Ico] at hx
        have : |(k : ℝ) - x| = ((k - x : ℕ) : ℝ) := by
          rw [Nat.cast_sub (by omega), abs_of_nonneg]
          have : (x : ℝ) ≤ k := by exact_mod_cast hx.2.le
          linarith
        simp only [hf, this]
    rw [this]
    calc _ ≤ 2 * s ^ (-c) * ((k - a : ℕ) : ℝ) ^ (1 - c) := blk_sum_icc_le hs hc hc2 _
      _ ≤ _ := by
        have h1 : ((k - a : ℕ) : ℝ) ≤ D := by
          rw [hDv]; exact_mod_cast (by omega : k - a ≤ b + 1 - a)
        have := Real.rpow_le_rpow (Nat.cast_nonneg _) h1 (by linarith : (0 : ℝ) ≤ 1 - c)
        have h2 : 0 ≤ 2 * s ^ (-c) := by positivity
        exact mul_le_mul_of_nonneg_left this h2
  have hR : ∑ x ∈ Finset.Ioc k b, f x ≤ 2 * s ^ (-c) * (D : ℝ) ^ (1 - c) := by
    have : ∑ x ∈ Finset.Ioc k b, f x = ∑ d ∈ Finset.Icc 1 (b - k), (1 + s * (d : ℝ)) ^ (-c) := by
      refine Finset.sum_nbij' (fun x => x - k) (fun d => k + d) ?_ ?_ ?_ ?_ ?_
      · intro x hx
        simp only [Finset.mem_Ioc, Finset.mem_Icc] at hx ⊢
        omega
      · intro d hd
        simp only [Finset.mem_Ioc, Finset.mem_Icc] at hd ⊢
        omega
      · intro x hx
        simp only [Finset.mem_Ioc] at hx
        omega
      · intro d hd
        simp only [Finset.mem_Icc] at hd
        omega
      · intro x hx
        simp only [Finset.mem_Ioc] at hx
        have : |(k : ℝ) - x| = ((x - k : ℕ) : ℝ) := by
          rw [Nat.cast_sub (by omega), abs_sub_comm, abs_of_nonneg]
          have : (k : ℝ) ≤ x := by exact_mod_cast hx.1.le
          linarith
        simp only [hf, this]
    rw [this]
    calc _ ≤ 2 * s ^ (-c) * ((b - k : ℕ) : ℝ) ^ (1 - c) := blk_sum_icc_le hs hc hc2 _
      _ ≤ _ := by
        have h1 : ((b - k : ℕ) : ℝ) ≤ D := by
          rw [hDv]; exact_mod_cast (by omega : b - k ≤ b + 1 - a)
        have := Real.rpow_le_rpow (Nat.cast_nonneg _) h1 (by linarith : (0 : ℝ) ≤ 1 - c)
        have h2 : 0 ≤ 2 * s ^ (-c) := by positivity
        exact mul_le_mul_of_nonneg_left this h2
  rw [show (1 + s * |(k : ℝ) - k|) ^ (-c) = 1 by simp]
  simp only [hf] at hL hR
  linarith

/-- For `P` large, `log P ^ r ≤ P ^ (1/3) / 2`. -/
theorem blk_log_rpow_le (r : ℝ) : ∃ P₀ : ℝ, ∀ P : ℝ, P₀ ≤ P →
    Real.log P ^ r ≤ P ^ (1 / 3 : ℝ) / 2 := by
  have h := (isLittleO_log_rpow_rpow_atTop (s := 1 / 3) r (by norm_num)).def
    (by norm_num : (0 : ℝ) < 1 / 2)
  obtain ⟨P₀, hP₀⟩ := Filter.eventually_atTop.1 (h.and (Filter.eventually_ge_atTop 1))
  refine ⟨P₀, fun P hP => ?_⟩
  obtain ⟨h1, h2⟩ := hP₀ P hP
  have hl : 0 ≤ Real.log P := Real.log_nonneg h2
  rw [Real.norm_of_nonneg (Real.rpow_nonneg hl _),
    Real.norm_of_nonneg (Real.rpow_nonneg (by linarith) _)] at h1
  linarith

theorem blk_four_rpow_le {c : ℝ} (hc2 : c ≤ 1 / 2) : (4 : ℝ) ^ c ≤ 2 := by
  have h1 : (4 : ℝ) ^ c ≤ (4 : ℝ) ^ (1 / 2 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le (by norm_num) hc2
  have h2 : (4 : ℝ) ^ (1 / 2 : ℝ) = 2 := by
    rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]
    norm_num
  linarith

theorem blk_one_add_rpow {F c : ℝ} (hF : 1 ≤ F) (hc : 0 ≤ c) (hc2 : c ≤ 1 / 2) :
    F ^ (-c) ≤ 2 * (1 + F) ^ (-c) := by
  have hF0 : 0 < F := by linarith
  have h1 : (1 + F) ^ c ≤ 2 * F ^ c := by
    calc (1 + F) ^ c ≤ (2 * F) ^ c :=
          Real.rpow_le_rpow (by linarith) (by linarith) hc
      _ = 2 ^ c * F ^ c := Real.mul_rpow (by norm_num) hF0.le
      _ ≤ 2 * F ^ c := by
        have : (2 : ℝ) ^ c ≤ 2 ^ (1 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le (by norm_num) (by linarith)
        rw [Real.rpow_one] at this
        exact mul_le_mul_of_nonneg_right this (Real.rpow_nonneg hF0.le _)
  rw [Real.rpow_neg hF0.le, Real.rpow_neg (by linarith)]
  have h2 : 0 < F ^ c := Real.rpow_pos_of_pos hF0 _
  have h3 : 0 < (1 + F) ^ c := Real.rpow_pos_of_pos (by linarith) _
  rw [inv_eq_one_div, inv_eq_one_div, mul_one_div, div_le_div_iff₀ h2 h3]
  nlinarith

theorem blk_sum_bound2 {F N₀ nJ c : ℝ} (hF : 1 ≤ F) (hN : 0 < N₀) (hnJ0 : 0 ≤ nJ)
    (hnJ : nJ ≤ N₀) (hc : 0 < c) (hc2 : c ≤ 1 / 2) :
    4 * (F / 4 / N₀) ^ (-c) * nJ ^ (1 - c) ≤ 16 * N₀ * (1 + F) ^ (-c) := by
  have hF0 : 0 < F := by linarith
  have hs : (F / 4 / N₀) ^ (-c) = 4 ^ c * N₀ ^ c * F ^ (-c) := by
    rw [Real.rpow_neg (by positivity), ← Real.inv_rpow (by positivity)]
    rw [show (F / 4 / N₀)⁻¹ = 4 * N₀ / F by field_simp, Real.div_rpow (by positivity) hF0.le,
      Real.mul_rpow (by norm_num) hN.le, Real.rpow_neg hF0.le, div_eq_mul_inv]
  have h1 : nJ ^ (1 - c) ≤ N₀ ^ (1 - c) :=
    Real.rpow_le_rpow hnJ0 hnJ (by linarith)
  have h2 : N₀ ^ c * N₀ ^ (1 - c) = N₀ := by
    rw [← Real.rpow_add hN]; simp
  have h3 := blk_four_rpow_le hc2
  have h4 := blk_one_add_rpow hF hc.le hc2
  have h5 : 0 ≤ F ^ (-c) := Real.rpow_nonneg hF0.le _
  have h6 : 0 ≤ N₀ ^ c := Real.rpow_nonneg hN.le _
  have h7 : 0 ≤ nJ ^ (1 - c) := Real.rpow_nonneg hnJ0 _
  rw [hs]
  calc 4 * (4 ^ c * N₀ ^ c * F ^ (-c)) * nJ ^ (1 - c)
      ≤ 4 * (2 * N₀ ^ c * F ^ (-c)) * N₀ ^ (1 - c) := by
        have : 4 ^ c * N₀ ^ c ≤ 2 * N₀ ^ c := mul_le_mul_of_nonneg_right h3 h6
        have h8 : 4 ^ c * N₀ ^ c * F ^ (-c) ≤ 2 * N₀ ^ c * F ^ (-c) :=
          mul_le_mul_of_nonneg_right this h5
        have h9 : 0 ≤ 2 * N₀ ^ c * F ^ (-c) := by positivity
        have := mul_le_mul h8 h1 h7 h9
        linarith
    _ = 8 * (N₀ ^ c * N₀ ^ (1 - c)) * F ^ (-c) := by ring
    _ = 8 * N₀ * F ^ (-c) := by rw [h2]
    _ ≤ 16 * N₀ * (1 + F) ^ (-c) := by nlinarith

theorem blk_alg {X nB nJ ℓ K N₀ P D E e Q C : ℝ}
    (hX : X ^ 2 ≤ nB * (2 * ℓ) ^ 2 * (nJ * (C * (K * E * (1 + 16 * N₀ * Q) + K * nJ * e))))
    (hnB : nB ≤ 2 * K / D) (hnJ0 : 0 ≤ nJ) (hnJ : nJ ≤ 3 * N₀ / D)
    (hD : 4 ≤ D) (hE : 1 ≤ E) (he : 0 ≤ e) (hK : 0 < K) (hN : 0 < N₀) (hP : P = K * N₀)
    (hKE : K * E ≤ P * e) (hQ : 0 ≤ Q) (hC : 1 ≤ C) :
    X ^ 2 ≤ 384 * C * ((P / D) ^ 2 * ℓ ^ 2 * (Q * E + e)) := by
  have hD0 : 0 < D := by linarith
  have hPpos : 0 < P := by rw [hP]; positivity
  have h3D : 3 / D ≤ 1 := by rw [div_le_one hD0]; linarith
  have hKn : K * nJ * e ≤ P * e := by
    have : K * nJ ≤ K * (3 * N₀ / D) := mul_le_mul_of_nonneg_left hnJ hK.le
    have h2 : K * (3 * N₀ / D) = P * (3 / D) := by rw [hP]; ring
    have : K * nJ ≤ P := by
      calc K * nJ ≤ P * (3 / D) := by linarith
        _ ≤ P * 1 := mul_le_mul_of_nonneg_left h3D hPpos.le
        _ = P := mul_one _
    exact mul_le_mul_of_nonneg_right this he
  have hV : K * E * (1 + 16 * N₀ * Q) + K * nJ * e ≤ 16 * P * (Q * E + e) := by
    have h1 : K * E * (1 + 16 * N₀ * Q) = K * E + 16 * P * (Q * E) := by rw [hP]; ring
    have : 0 ≤ P * (Q * E) := by positivity
    have : 0 ≤ P * e := by positivity
    nlinarith
  have hV0 : 0 ≤ K * E * (1 + 16 * N₀ * Q) + K * nJ * e := by
    have : 0 ≤ K * E * (1 + 16 * N₀ * Q) := by
      have : 0 ≤ E := by linarith
      positivity
    have : 0 ≤ K * nJ * e := by positivity
    linarith
  have hnn : nB * nJ ≤ 6 * P / D ^ 2 := by
    have := mul_le_mul hnB hnJ hnJ0 (by positivity)
    calc nB * nJ ≤ 2 * K / D * (3 * N₀ / D) := this
      _ = 6 * P / D ^ 2 := by rw [hP]; field_simp; ring
  have hC0 : 0 ≤ C := by linarith
  calc X ^ 2 ≤ nB * (2 * ℓ) ^ 2 * (nJ * (C * (K * E * (1 + 16 * N₀ * Q) + K * nJ * e))) := hX
    _ = (nB * nJ) * (4 * ℓ ^ 2) * C * (K * E * (1 + 16 * N₀ * Q) + K * nJ * e) := by ring
    _ ≤ (6 * P / D ^ 2) * (4 * ℓ ^ 2) * C * (16 * P * (Q * E + e)) := by
        have h4 : 0 ≤ 4 * ℓ ^ 2 := by positivity
        gcongr
    _ = 384 * C * ((P / D) ^ 2 * ℓ ^ 2 * (Q * E + e)) := by field_simp; ring

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.Block -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The block estimate for Type II sums

MRSTT, proof of Proposition 1.12 (i), Type II: Cauchy–Schwarz over the block variable `m`,
expansion of the square, the pair estimate for each pair `(k, k')` of cofactors, and the sum
over `k'`.
-/

namespace Singmaster

/-- Cauchy–Schwarz over the block variable, then expansion of the square. -/
theorem blk_cs_sum (B J : Finset ℕ) (β γ : ℕ → ℂ) (u : ℕ → ℕ → ℂ) (G : ℝ)
    (hβ : ∀ m, ‖β m‖ ≤ 1) (hγ : ∀ k, ‖γ k‖ ≤ G) :
    ‖∑ m ∈ B, ∑ k ∈ J, β m * γ k * u m k‖ ^ 2 ≤
      B.card * G ^ 2 * ∑ k ∈ J, ∑ k' ∈ J, ‖∑ m ∈ B, u m k * (starRingEnd ℂ) (u m k')‖ := by
  set T : ℕ → ℂ := fun m => ∑ k ∈ J, γ k * u m k with hT
  have hS : ∑ m ∈ B, ∑ k ∈ J, β m * γ k * u m k = ∑ m ∈ B, β m * T m := by
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [hT, Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring
  have h1 : ‖∑ m ∈ B, ∑ k ∈ J, β m * γ k * u m k‖ ≤ ∑ m ∈ B, ‖T m‖ := by
    rw [hS]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun m _ => ?_)
    rw [norm_mul]
    calc ‖β m‖ * ‖T m‖ ≤ 1 * ‖T m‖ := mul_le_mul_of_nonneg_right (hβ m) (norm_nonneg _)
      _ = ‖T m‖ := one_mul _
  have h2 : (∑ m ∈ B, ‖T m‖) ^ 2 ≤ B.card * ∑ m ∈ B, ‖T m‖ ^ 2 :=
    sq_sum_le_card_mul_sum_sq
  have h3 : (((∑ m ∈ B, ‖T m‖ ^ 2 : ℝ)) : ℂ) =
      ∑ k ∈ J, ∑ k' ∈ J, γ k * (starRingEnd ℂ) (γ k') *
        ∑ m ∈ B, u m k * (starRingEnd ℂ) (u m k') := by
    push_cast
    have : ∀ m ∈ B, ((‖T m‖ : ℂ)) ^ 2 =
        ∑ k ∈ J, ∑ k' ∈ J, γ k * (starRingEnd ℂ) (γ k') *
          (u m k * (starRingEnd ℂ) (u m k')) := by
      intro m _
      have := Complex.mul_conj' (T m)
      rw [← this, hT, map_sum, Finset.sum_mul_sum]
      refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun k' _ => ?_
      rw [map_mul]
      ring
    rw [Finset.sum_congr rfl this, Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k' _ => ?_
    rw [Finset.mul_sum]
  have h4 : ∑ m ∈ B, ‖T m‖ ^ 2 ≤
      G ^ 2 * ∑ k ∈ J, ∑ k' ∈ J, ‖∑ m ∈ B, u m k * (starRingEnd ℂ) (u m k')‖ := by
    have h5 : ∑ m ∈ B, ‖T m‖ ^ 2 =
        ‖∑ k ∈ J, ∑ k' ∈ J, γ k * (starRingEnd ℂ) (γ k') *
          ∑ m ∈ B, u m k * (starRingEnd ℂ) (u m k')‖ := by
      rw [← h3, Complex.norm_real, Real.norm_of_nonneg]
      exact Finset.sum_nonneg fun m _ => sq_nonneg _
    rw [h5, Finset.mul_sum]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun k _ => ?_)
    rw [Finset.mul_sum]
    refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun k' _ => ?_)
    rw [norm_mul, norm_mul, Complex.norm_conj]
    have hG : 0 ≤ G := (norm_nonneg _).trans (hγ 0)
    have : ‖γ k‖ * ‖γ k'‖ ≤ G ^ 2 := by
      rw [sq]
      exact mul_le_mul (hγ k) (hγ k') (norm_nonneg _) hG
    exact mul_le_mul_of_nonneg_right this (norm_nonneg _)
  calc ‖∑ m ∈ B, ∑ k ∈ J, β m * γ k * u m k‖ ^ 2 ≤ (∑ m ∈ B, ‖T m‖) ^ 2 :=
        pow_le_pow_left₀ (norm_nonneg _) h1 2
    _ ≤ B.card * ∑ m ∈ B, ‖T m‖ ^ 2 := h2
    _ ≤ B.card * (G ^ 2 * ∑ k ∈ J, ∑ k' ∈ J, ‖∑ m ∈ B, u m k * (starRingEnd ℂ) (u m k')‖) :=
        mul_le_mul_of_nonneg_left h4 (Nat.cast_nonneg _)
    _ = _ := by ring

set_option maxHeartbeats 1600000 in
-- Heavy elaboration: Cauchy–Schwarz, pair estimate and double sum in a single proof.
theorem blockBound_of_pairBound {ε A c B C P₁ : ℝ} (hp : PairBound ε A c B C P₁) (hc : 0 < c)
    (hc2 : c ≤ 1 / 2) (hB : 0 ≤ B) (hA : 1 ≤ A) (hC : 1 ≤ C) :
    ∃ C₃ P₂ : ℝ, BlockBound ε A c B C₃ P₂ := by
  obtain ⟨P₀, hP₀⟩ := blk_log_rpow_le 100
  obtain ⟨P₀', hP₀'⟩ := blk_log_rpow_le (B * A + A)
  obtain ⟨P₂, hP₂⟩ := Filter.eventually_atTop.1
    ((Filter.eventually_ge_atTop (max (max P₀ P₀') (max P₁ 1))).and
      (Real.tendsto_log_atTop.eventually_ge_atTop 4))
  refine ⟨384 * C, P₂, ?_⟩
  intro P N M K j m₀ m₁ β γ hP hj2 hjl hN hM hF hK1 hK2 hKm hm₁ hβ hγ
  obtain ⟨hPmax, hlog4⟩ := hP₂ P hP
  have hPP₀ : P₀ ≤ P := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hPmax
  have hPP₀' : P₀' ≤ P := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hPmax
  have hPP₁ : P₁ ≤ P := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hPmax
  have hP1 : 1 ≤ P := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hPmax
  have hP0 : 0 < P := by linarith
  have hC0 : 0 ≤ C := by linarith
  set ℓ := Real.log P with hℓ
  set D := ℓ ^ (100 : ℝ) with hDdef
  set Y := P ^ (1 / 3 : ℝ) with hYdef
  have hℓ0 : 0 < ℓ := by linarith
  have hD4 : 4 ≤ D := by
    have : ℓ ^ (1 : ℝ) ≤ ℓ ^ (100 : ℝ) :=
      Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
    rw [Real.rpow_one] at this; linarith
  have hD0 : 0 < D := by linarith
  have hDY : D ≤ Y / 2 := hP₀ P hPP₀
  have hEY : ℓ ^ (B * A + A) ≤ Y / 2 := hP₀' P hPP₀'
  have hY0 : 0 < Y := Real.rpow_pos_of_pos hP0 _
  have hY3 : Y * Y * Y = P := by
    rw [hYdef, ← Real.rpow_add hP0, ← Real.rpow_add hP0]; norm_num
  have hY23 : P ^ (2 / 3 : ℝ) = Y * Y := by
    rw [hYdef, ← Real.rpow_add hP0]; norm_num
  have hY8 : 8 ≤ Y := by linarith
  have hKpos : 0 < K := lt_of_lt_of_le hY0 hK1
  have hK2' : K ≤ 2 * (Y * Y) := by rw [← hY23]; exact hK2
  set N₀ := P / K with hN₀
  have hN0pos : 0 < N₀ := by positivity
  have hKN : K * N₀ = P := by rw [hN₀]; field_simp
  have hN₀Y : Y / 2 ≤ N₀ := by
    rw [hN₀, le_div_iff₀ hKpos]
    have := mul_le_mul_of_nonneg_left hK2' hY0.le
    nlinarith
  have hKP : K ≤ P := by
    nlinarith [mul_nonneg (mul_nonneg hY0.le hY0.le) (sub_nonneg.2 (by linarith : (2 : ℝ) ≤ Y))]
  by_cases hm : m₁ ≤ m₀
  · rw [Finset.Ico_eq_empty_of_le hm]
    simp only [Finset.sum_empty, norm_zero]
    have h1 : 0 ≤ (1 + sizeF P N M j) ^ (-(c / 2)) := Real.rpow_nonneg (by linarith) _
    have h2 : 0 ≤ ℓ ^ (B * A) := Real.rpow_nonneg hℓ0.le _
    have h3 : 0 ≤ 1 / ℓ ^ (A / 2) := by positivity
    have h4 : 0 ≤ P / D := by positivity
    positivity
  push Not at hm
  set F := sizeF P N M j with hFdef
  have hF0 : 0 < F := by linarith
  have hkd : 1 ≤ K / D := by
    rw [le_div_iff₀ hD0]; linarith
  have hBcard : (((Finset.Ico m₀ m₁).card : ℕ) : ℝ) ≤ 2 * K / D := by
    rw [Nat.card_Ico, Nat.cast_sub hm.le]
    have h1 : K * (1 + 1 / D) = K + K / D := by field_simp
    have h2 : 2 * K / D = K / D + K / D := by ring
    linarith
  set x := P / (K * (1 + 1 / D)) with hx
  set y := (P + winLen P) / K with hy
  have hwin : winLen P = P / D := rfl
  have hx0 : 0 ≤ x := by positivity
  have hy0 : 0 ≤ y := by rw [hy, hwin]; positivity
  have hyN : y = N₀ * (1 + 1 / D) := by rw [hy, hwin, hN₀]; field_simp
  have hxN : N₀ * (1 - 1 / D) ≤ x := by
    have : x = N₀ * (1 / (1 + 1 / D)) := by rw [hx, hN₀]; field_simp
    rw [this]
    apply mul_le_mul_of_nonneg_left _ hN0pos.le
    rw [le_div_iff₀ (by positivity)]
    have h5 : (1 - 1 / D) * (1 + 1 / D) = 1 - (1 / D) ^ 2 := by ring
    rw [h5]
    linarith [sq_nonneg (1 / D)]
  set J := Finset.Icc ⌈x⌉₊ ⌊y⌋₊ with hJ
  have hND : 1 ≤ N₀ / D := by rw [le_div_iff₀ hD0]; linarith
  have hJcard : ((J.card : ℕ) : ℝ) ≤ 3 * N₀ / D := by
    rw [hJ, Nat.card_Icc]
    by_cases hab : ⌈x⌉₊ ≤ ⌊y⌋₊ + 1
    · rw [Nat.cast_sub hab]
      push_cast
      have h1 : (⌊y⌋₊ : ℝ) ≤ y := Nat.floor_le hy0
      have h2 : x ≤ ⌈x⌉₊ := Nat.le_ceil x
      have h3 : N₀ * (1 / D) = N₀ / D := by ring
      have h4 : 3 * N₀ / D = 3 * (N₀ / D) := by ring
      nlinarith
    · push Not at hab
      rw [Nat.sub_eq_zero_of_le hab.le]
      simp only [Nat.cast_zero]
      positivity
  have hJN : ((J.card : ℕ) : ℝ) ≤ N₀ := by
    have : 3 * N₀ / D ≤ N₀ := by
      rw [div_le_iff₀ hD0]; nlinarith
    linarith
  set U : ℕ → ℕ → ℂ := fun m k =>
    if P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P then eC (phaseF N M j ((m : ℝ) * k)) else 0
    with hU
  set E := ℓ ^ (B * A) with hE
  set e := 1 / ℓ ^ A with he
  set Q := (1 + F) ^ (-c) with hQ
  have hE1 : 1 ≤ E := Real.one_le_rpow (by linarith) (by positivity)
  have hℓA : 0 < ℓ ^ A := Real.rpow_pos_of_pos hℓ0 _
  have he0 : 0 ≤ e := by positivity
  have hQ0 : 0 ≤ Q := Real.rpow_nonneg (by linarith) _
  have hpair : ∀ k ∈ J, ∀ k' ∈ J,
      ‖∑ m ∈ Finset.Ico m₀ m₁, U m k * (starRingEnd ℂ) (U m k')‖ ≤
        C * (K * (1 + F / 4 * (|(k : ℝ) - k'| / N₀)) ^ (-c) * E + K * e) := by
    intro k hk k' hk'
    have hka : x ≤ k := (Nat.le_ceil x).trans (by exact_mod_cast (Finset.mem_Icc.1 hk).1)
    have hkb : (k : ℝ) ≤ y := (Nat.le_floor_iff hy0).1 (Finset.mem_Icc.1 hk).2
    have hka' : x ≤ k' := (Nat.le_ceil x).trans (by exact_mod_cast (Finset.mem_Icc.1 hk').1)
    have hkb' : (k' : ℝ) ≤ y := (Nat.le_floor_iff hy0).1 (Finset.mem_Icc.1 hk').2
    have hsum : ∑ m ∈ Finset.Ico m₀ m₁, U m k * (starRingEnd ℂ) (U m k') =
        ∑ m ∈ (Finset.Icc ⌈(m₀ : ℝ)⌉₊ ⌊(m₁ : ℝ) - 1⌋₊).filter (fun m : ℕ =>
          P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P ∧
          P ≤ (m : ℝ) * k' ∧ (m : ℝ) * k' ≤ P + winLen P),
          eC (phaseF N M j ((m : ℝ) * k) - phaseF N M j ((m : ℝ) * k')) := by
      have hI : Finset.Ico m₀ m₁ = Finset.Icc ⌈(m₀ : ℝ)⌉₊ ⌊(m₁ : ℝ) - 1⌋₊ := by
        rw [Nat.ceil_natCast, Nat.floor_sub_one, Nat.floor_natCast]
        ext m; simp only [Finset.mem_Ico, Finset.mem_Icc]; omega
      rw [hI, Finset.sum_filter]
      refine Finset.sum_congr rfl fun m _ => ?_
      simp only [hU]
      by_cases a1 : P ≤ (m : ℝ) * k <;> by_cases a2 : (m : ℝ) * k ≤ P + winLen P <;>
        by_cases a3 : P ≤ (m : ℝ) * k' <;> by_cases a4 : (m : ℝ) * k' ≤ P + winLen P <;>
        simp [a1, a2, a3, a4, eC_sub]
    rw [hsum]
    have := hp P N M K (m₀ : ℝ) ((m₁ : ℝ) - 1) j k k' hPP₁ hj2 hjl hN hM hK1 hKP hKm
      (by have : (m₀ : ℝ) + 1 ≤ m₁ := by exact_mod_cast hm
          linarith) hm₁ hka hkb hka' hkb'
    rw [he, mul_one_div]
    exact this
  have hrow : ∀ k ∈ J, ∑ k' ∈ J, ‖∑ m ∈ Finset.Ico m₀ m₁, U m k * (starRingEnd ℂ) (U m k')‖ ≤
      C * (K * E * (1 + 16 * N₀ * Q) + K * (J.card : ℝ) * e) := by
    intro k hk
    have hs : 0 < F / 4 / N₀ := by positivity
    have hdist := blk_sum_dist hs hc hc2 (a := ⌈x⌉₊) (b := ⌊y⌋₊) hk
    have hb2 := blk_sum_bound2 hF hN0pos (Nat.cast_nonneg J.card) hJN hc hc2
    have hsumt : ∑ k' ∈ J, (1 + F / 4 / N₀ * |(k : ℝ) - k'|) ^ (-c) ≤ 1 + 16 * N₀ * Q := by
      linarith
    have hCKE : 0 ≤ C * K * E := mul_nonneg (mul_nonneg hC0 hKpos.le) (by linarith)
    calc ∑ k' ∈ J, ‖∑ m ∈ Finset.Ico m₀ m₁, U m k * (starRingEnd ℂ) (U m k')‖
        ≤ ∑ k' ∈ J, (C * K * E * (1 + F / 4 / N₀ * |(k : ℝ) - k'|) ^ (-c) + C * K * e) := by
          refine Finset.sum_le_sum fun k' hk' => (hpair k hk k' hk').trans (le_of_eq ?_)
          have : F / 4 * (|(k : ℝ) - k'| / N₀) = F / 4 / N₀ * |(k : ℝ) - k'| := by ring
          rw [this]; ring
      _ = C * K * E * ∑ k' ∈ J, (1 + F / 4 / N₀ * |(k : ℝ) - k'|) ^ (-c) +
            J.card * (C * K * e) := by
          rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul]
      _ ≤ C * K * E * (1 + 16 * N₀ * Q) + J.card * (C * K * e) := by
          have := mul_le_mul_of_nonneg_left hsumt hCKE
          linarith
      _ = _ := by ring
  have htot : ∑ k ∈ J, ∑ k' ∈ J, ‖∑ m ∈ Finset.Ico m₀ m₁,
      U m k * (starRingEnd ℂ) (U m k')‖ ≤
      J.card * (C * (K * E * (1 + 16 * N₀ * Q) + K * (J.card : ℝ) * e)) := by
    calc _ ≤ ∑ k ∈ J, C * (K * E * (1 + 16 * N₀ * Q) + K * (J.card : ℝ) * e) :=
          Finset.sum_le_sum hrow
      _ = _ := by rw [Finset.sum_const, nsmul_eq_mul]
  have hcs := blk_cs_sum (Finset.Ico m₀ m₁) J β γ U (2 * ℓ) hβ hγ
  have hX := hcs.trans (mul_le_mul_of_nonneg_left htot (by positivity))
  have hKE : K * E ≤ P * e := by
    rw [he, mul_one_div, le_div_iff₀ hℓA]
    have h1 : E * ℓ ^ A = ℓ ^ (B * A + A) := by rw [hE, ← Real.rpow_add hℓ0]
    calc K * E * ℓ ^ A = K * (E * ℓ ^ A) := by ring
      _ ≤ K * N₀ := by rw [h1]; exact mul_le_mul_of_nonneg_left (hEY.trans hN₀Y) hKpos.le
      _ = P := hKN
  have hfin := blk_alg hX hBcard (Nat.cast_nonneg _) hJcard hD4 hE1 he0 hKpos hN0pos hKN.symm
    hKE hQ0 hC
  have hQ' : ((1 + F) ^ (-(c / 2))) ^ 2 = Q := by
    rw [hQ, ← Real.rpow_natCast, ← Real.rpow_mul (by linarith)]
    congr 1; push_cast; ring
  have hw2 : (1 / ℓ ^ (A / 2)) ^ 2 = e := by
    rw [he, div_pow, one_pow, ← Real.rpow_natCast, ← Real.rpow_mul hℓ0.le]
    congr 2; push_cast; ring
  set Q' := (1 + F) ^ (-(c / 2)) with hQ'def
  set w := 1 / ℓ ^ (A / 2) with hw
  have hQ'0 : 0 ≤ Q' := Real.rpow_nonneg (by linarith) _
  have hw0 : 0 ≤ w := by positivity
  have hZ : 0 ≤ (P / D) ^ 2 * ℓ ^ 2 := by positivity
  have hT0 : 0 ≤ 384 * C * (P / D) * ℓ * (Q' * E + w) := by
    have : 0 ≤ P / D := by positivity
    have : 0 ≤ Q' * E + w := add_nonneg (mul_nonneg hQ'0 (by linarith)) hw0
    positivity
  change ‖∑ m ∈ Finset.Ico m₀ m₁, ∑ k ∈ J, β m * γ k * U m k‖ ≤
    384 * C * (P / D) * ℓ * (Q' * E + w)
  rw [← sq_le_sq₀ (norm_nonneg _) hT0]
  have h1 : Q * E + e ≤ (Q' * E + w) ^ 2 := by
    have h2 : (Q' * E + w) ^ 2 = Q * E ^ 2 + 2 * (Q' * E * w) + e := by
      rw [← hQ', ← hw2]; ring
    have h3 : 0 ≤ Q' * E * w := mul_nonneg (mul_nonneg hQ'0 (by linarith)) hw0
    nlinarith [mul_nonneg (mul_nonneg hQ0 (by linarith : (0 : ℝ) ≤ E)) (sub_nonneg.2 hE1)]
  have h384 : 384 * C ≤ (384 * C) ^ 2 := by nlinarith
  calc _ ≤ 384 * C * ((P / D) ^ 2 * ℓ ^ 2 * (Q * E + e)) := hfin
    _ ≤ (384 * C) ^ 2 * ((P / D) ^ 2 * ℓ ^ 2 * (Q' * E + w) ^ 2) :=
        mul_le_mul h384 (mul_le_mul_of_nonneg_left h1 hZ) (by positivity) (by positivity)
    _ = _ := by ring

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums.TypeII -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Type II sums

MRSTT, proof of Proposition 1.12 (i): the Type II sum `∑_n (β * γ)(n) e(f n)` of Vaughan's
identity (`β = μ_{>y}`, `γ = 1 * Λ_{>z}`), from the block estimate: decompose the multiplier
`m ∈ (P^{1/3}, 2 P^{2/3})` into `≪ log^{101} P` blocks `[K_r, K_r (1 + log^{-100} P))`.
-/

namespace Singmaster

open ArithmeticFunction
open scoped ArithmeticFunction ArithmeticFunction.Moebius ArithmeticFunction.zeta

theorem t2_vB_apply (P : ℝ) (m : ℕ) :
    vB P m = (μ m : ℝ) - if (m : ℝ) ≤ vY P then (μ m : ℝ) else 0 := by
  simp [vB, sub_eq_add_neg]

theorem t2_vB_eq_zero {P : ℝ} {m : ℕ} (h : (m : ℝ) ≤ vY P) : vB P m = 0 := by
  rw [t2_vB_apply]
  simp [h]

theorem t2_abs_vB_le (P : ℝ) (m : ℕ) : |vB P m| ≤ 1 := by
  have h : |(μ m : ℝ)| ≤ 1 := by
    have := (abs_moebius_le_one (n := m))
    exact_mod_cast this
  rw [t2_vB_apply]
  split_ifs
  · simp
  · simpa using h

theorem t2_vC_apply (P : ℝ) (k : ℕ) :
    vC P k = ∑ d ∈ k.divisors, if (d : ℝ) ≤ vY P then 0 else Λ d := by
  unfold vC
  rw [coe_zeta_mul_apply]
  simp only [sub_eq_add_neg, ArithmeticFunction.add_apply, ArithmeticFunction.neg_apply,
    truncLE_apply]
  refine Finset.sum_congr rfl fun d _ => ?_
  split_ifs <;> simp

theorem t2_vC_eq_zero {P : ℝ} {k : ℕ} (h : (k : ℝ) ≤ vY P) : vC P k = 0 := by
  rw [t2_vC_apply]
  refine Finset.sum_eq_zero fun d hd => ?_
  have hdk : d ≤ k := Nat.divisor_le hd
  have hd' : (d : ℝ) ≤ vY P := le_trans (by exact_mod_cast hdk) h
  simp [hd']

theorem t2_vC_nonneg (P : ℝ) (k : ℕ) : 0 ≤ vC P k := by
  rw [t2_vC_apply]
  refine Finset.sum_nonneg fun d _ => ?_
  split_ifs
  · exact le_rfl
  · exact vonMangoldt_nonneg

theorem t2_vC_le (P : ℝ) (k : ℕ) : vC P k ≤ Real.log k := by
  rw [t2_vC_apply, ← vonMangoldt_sum]
  refine Finset.sum_le_sum fun d _ => ?_
  split_ifs
  · exact vonMangoldt_nonneg
  · exact le_rfl

/-- The summand of the bilinear form. -/
noncomputable def t2_G (P N M : ℝ) (j : ℕ) (β γ : ℕ → ℂ) (m k : ℕ) : ℂ :=
  β m * γ k * (if P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P then
    eC (phaseF N M j ((m : ℝ) * k)) else 0)

theorem t2_G_eq_zero {P N M : ℝ} {j : ℕ} {β γ : ℕ → ℂ} {m k : ℕ}
    (h : ¬ (P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P)) : t2_G P N M j β γ m k = 0 := by
  simp [t2_G, h]

theorem t2_inner_eq {P N M K : ℝ} {j m : ℕ} {β γ : ℕ → ℂ} (hP : 1 ≤ P) (hK : 1 ≤ K)
    (hKm : K ≤ m) (hmK : (m : ℝ) ≤ K * (1 + 1 / Real.log P ^ (100 : ℝ))) :
    ∑ k ∈ Finset.Icc 1 ⌊P + winLen P⌋₊, t2_G P N M j β γ m k =
      ∑ k ∈ Finset.Icc ⌈P / (K * (1 + 1 / Real.log P ^ (100 : ℝ)))⌉₊ ⌊(P + winLen P) / K⌋₊,
        t2_G P N M j β γ m k := by
  have hL := winLen_nonneg hP
  have hδ : 0 ≤ 1 / Real.log P ^ (100 : ℝ) :=
    div_nonneg zero_le_one (Real.rpow_nonneg (Real.log_nonneg hP) _)
  have hK0 : 0 < K := by linarith
  have hKδ : 0 < K * (1 + 1 / Real.log P ^ (100 : ℝ)) := by positivity
  symm
  refine Finset.sum_subset ?_ ?_
  · intro k hk
    rw [Finset.mem_Icc] at hk ⊢
    refine ⟨?_, ?_⟩
    · refine le_trans (Nat.one_le_iff_ne_zero.2 ?_) hk.1
      have : 0 < P / (K * (1 + 1 / Real.log P ^ (100 : ℝ))) := by positivity
      exact (Nat.ceil_pos.2 this).ne'
    · refine le_trans hk.2 (Nat.floor_le_floor ?_)
      exact div_le_self (by linarith) hK
  · intro k _ hk
    refine t2_G_eq_zero fun ⟨h1, h2⟩ => hk ?_
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    rw [Finset.mem_Icc]
    refine ⟨Nat.ceil_le.2 ?_, Nat.le_floor ?_⟩
    · rw [div_le_iff₀ hKδ]
      calc P ≤ (m : ℝ) * k := h1
        _ ≤ K * (1 + 1 / Real.log P ^ (100 : ℝ)) * k := by gcongr
        _ = _ := by ring
    · rw [le_div_iff₀ hK0]
      calc (k : ℝ) * K ≤ k * m := by gcongr
        _ = m * k := by ring
        _ ≤ _ := h2

theorem t2_sum_Ico_telescope (a : ℕ → ℕ) (ha : Monotone a) (f : ℕ → ℂ) (n : ℕ) :
    ∑ m ∈ Finset.Ico (a 0) (a n), f m =
      ∑ r ∈ Finset.range n, ∑ m ∈ Finset.Ico (a r) (a (r + 1)), f m := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ, ← ih]
    exact (Finset.sum_Ico_consecutive f (ha (Nat.zero_le n)) (ha n.le_succ)).symm

/-- The left coefficients `μ_{>y}`. -/
noncomputable def t2_beta (P : ℝ) (m : ℕ) : ℂ := ((vB P m : ℝ) : ℂ)

/-- The right coefficients `1 * Λ_{>z}`, cut off beyond the window. -/
noncomputable def t2_gamma (P : ℝ) (k : ℕ) : ℂ :=
  if (k : ℝ) ≤ P + winLen P then ((vC P k : ℝ) : ℂ) else 0

/-- The block endpoints `K_r = y (1 + δ) ^ r`. -/
noncomputable def t2_K (P : ℝ) (r : ℕ) : ℝ := vY P * (1 + 1 / Real.log P ^ (100 : ℝ)) ^ r

theorem t2_K_succ (P : ℝ) (r : ℕ) :
    t2_K P (r + 1) = t2_K P r * (1 + 1 / Real.log P ^ (100 : ℝ)) := by
  unfold t2_K; ring

theorem t2_vY_pos {P : ℝ} (hP : 0 < P) : 0 < vY P := Real.rpow_pos_of_pos hP _

theorem t2_vY_one_le {P : ℝ} (hP : 1 ≤ P) : 1 ≤ vY P :=
  Real.one_le_rpow hP (by norm_num)

theorem t2_vY_mul_vY {P : ℝ} (hP : 0 < P) : vY P * vY P = P ^ (2 / 3 : ℝ) := by
  unfold vY
  rw [← Real.rpow_add hP]; norm_num

theorem t2_vY_mul_rpow {P : ℝ} (hP : 0 < P) : P ^ (2 / 3 : ℝ) * vY P = P := by
  unfold vY
  rw [← Real.rpow_add hP]; norm_num

theorem t2_K_nonneg {P : ℝ} (hP : 1 ≤ P) (r : ℕ) : 0 ≤ t2_K P r := by
  have hδ : 0 ≤ 1 / Real.log P ^ (100 : ℝ) :=
    div_nonneg zero_le_one (Real.rpow_nonneg (Real.log_nonneg hP) _)
  have := t2_vY_pos (lt_of_lt_of_le zero_lt_one hP)
  unfold t2_K; positivity

theorem t2_K_mono {P : ℝ} (hP : 1 ≤ P) : Monotone (t2_K P) := by
  have hδ : 0 ≤ 1 / Real.log P ^ (100 : ℝ) :=
    div_nonneg zero_le_one (Real.rpow_nonneg (Real.log_nonneg hP) _)
  intro r s hrs
  have := t2_vY_pos (lt_of_lt_of_le zero_lt_one hP)
  unfold t2_K
  gcongr
  linarith

theorem t2_vY_le_K {P : ℝ} (hP : 1 ≤ P) (r : ℕ) : vY P ≤ t2_K P r := by
  have h := t2_K_mono hP (Nat.zero_le r)
  simpa [t2_K] using h

theorem t2_G_low {P N M : ℝ} {j m k : ℕ} (h : (m : ℝ) ≤ vY P) :
    t2_G P N M j (t2_beta P) (t2_gamma P) m k = 0 := by
  simp [t2_G, t2_beta, t2_vB_eq_zero h]

theorem t2_one_le_log {P : ℝ} (hP : 3 ≤ P) : 1 ≤ Real.log P := by
  rw [Real.le_log_iff_exp_le (by linarith)]
  linarith [Real.exp_one_lt_d9]

theorem t2_winLen_le {P : ℝ} (hP : 3 ≤ P) : winLen P ≤ P :=
  div_le_self (by linarith) (Real.one_le_rpow (t2_one_le_log hP) (by norm_num))

theorem t2_G_high {P N M : ℝ} {j m k : ℕ} (hP : 3 ≤ P) (h : 2 * P ^ (2 / 3 : ℝ) ≤ m) :
    t2_G P N M j (t2_beta P) (t2_gamma P) m k = 0 := by
  have hL := winLen_nonneg (show 1 ≤ P by linarith)
  have hLP := t2_winLen_le hP
  by_cases hind : P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P
  swap
  · exact t2_G_eq_zero hind
  by_cases hk : (k : ℝ) ≤ vY P
  · have : t2_gamma P k = 0 := by
      unfold t2_gamma
      split_ifs
      · rw [t2_vC_eq_zero hk]; simp
      · rfl
    simp [t2_G, this]
  · exfalso
    rw [not_le] at hk
    have hq : 0 < P ^ (2 / 3 : ℝ) := Real.rpow_pos_of_pos (by linarith) _
    have h1 := t2_vY_mul_rpow (show 0 < P by linarith)
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    have : 2 * P ^ (2 / 3 : ℝ) * k ≤ m * k := by gcongr
    nlinarith [hind.2]

theorem t2_G_out {P N M : ℝ} {j m k : ℕ} (hP : 3 ≤ P) (hm : ⌊P + winLen P⌋₊ < m) (hk : 1 ≤ k) :
    t2_G P N M j (t2_beta P) (t2_gamma P) m k = 0 := by
  have hL := winLen_nonneg (show 1 ≤ P by linarith)
  refine t2_G_eq_zero fun ⟨_, h2⟩ => ?_
  have h1 : P + winLen P < ⌊P + winLen P⌋₊ + 1 := Nat.lt_floor_add_one _
  have h3 : ((⌊P + winLen P⌋₊ : ℕ) : ℝ) + 1 ≤ m := by exact_mod_cast hm
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  nlinarith

theorem t2_winSum_eq_blocks {P N M : ℝ} {j : ℕ} (hP : 3 ≤ P) {R : ℕ}
    (hR : 2 * P ^ (2 / 3 : ℝ) ≤ t2_K P R) :
    winSum P N M j (vB P * vC P) =
      ∑ r ∈ Finset.range R, ∑ m ∈ Finset.Ico ⌈t2_K P r⌉₊ ⌈t2_K P (r + 1)⌉₊,
        ∑ k ∈ Finset.Icc ⌈P / (t2_K P r * (1 + 1 / Real.log P ^ (100 : ℝ)))⌉₊
          ⌊(P + winLen P) / t2_K P r⌋₊,
        t2_G P N M j (t2_beta P) (t2_gamma P) m k := by
  have hP1 : 1 ≤ P := by linarith
  set b := ⌊P + winLen P⌋₊ with hb
  rw [winSum_mul hP1]
  have h1 : ∑ m ∈ Finset.Icc 1 b, ∑ k ∈ Finset.Icc 1 b, ((vB P m * vC P k : ℝ) : ℂ) *
      (if P ≤ (m : ℝ) * k ∧ (m : ℝ) * k ≤ P + winLen P then
        eC (phaseF N M j ((m : ℝ) * k)) else 0) =
      ∑ m ∈ Finset.Icc 1 b, ∑ k ∈ Finset.Icc 1 b, t2_G P N M j (t2_beta P) (t2_gamma P) m k := by
    refine Finset.sum_congr rfl fun m _ => Finset.sum_congr rfl fun k hk => ?_
    have hkb : (k : ℝ) ≤ P + winLen P :=
      le_trans (Nat.floor_le (by linarith [winLen_nonneg hP1])
        |> fun h => le_trans (by exact_mod_cast (Finset.mem_Icc.1 hk).2) h) le_rfl
    simp [t2_G, t2_beta, t2_gamma, hkb]
  rw [h1]
  set F : ℕ → ℂ := fun m => ∑ k ∈ Finset.Icc 1 b,
    t2_G P N M j (t2_beta P) (t2_gamma P) m k with hF
  have hmono : Monotone (fun r => ⌈t2_K P r⌉₊) := fun r s h => Nat.ceil_mono (t2_K_mono hP1 h)
  have hy0 : 0 < vY P := t2_vY_pos (by linarith)
  have hFlow : ∀ m, m < ⌈t2_K P 0⌉₊ → F m = 0 := by
    intro m hm
    have : (m : ℝ) < t2_K P 0 := Nat.lt_ceil.1 hm
    simp only [t2_K, pow_zero, mul_one] at this
    exact Finset.sum_eq_zero fun k _ => t2_G_low this.le
  have hFhigh : ∀ m, ⌈t2_K P R⌉₊ ≤ m → F m = 0 := by
    intro m hm
    have : t2_K P R ≤ m := le_trans (Nat.le_ceil _) (by exact_mod_cast hm)
    exact Finset.sum_eq_zero fun k _ => t2_G_high hP (le_trans hR this)
  have hFout : ∀ m, m ∉ Finset.Icc 1 b → F m = 0 := by
    intro m hm
    rw [Finset.mem_Icc, not_and_or, not_le, not_le] at hm
    rcases hm with hm | hm
    · have : m = 0 := by omega
      subst this
      exact Finset.sum_eq_zero fun k _ => t2_G_low (by simpa using hy0.le)
    · exact Finset.sum_eq_zero fun k hk => t2_G_out hP hm (Finset.mem_Icc.1 hk).1
  have hmain : ∑ m ∈ Finset.Icc 1 b, F m = ∑ m ∈ Finset.Ico ⌈t2_K P 0⌉₊ ⌈t2_K P R⌉₊, F m := by
    have e1 : ∑ m ∈ Finset.Icc 1 b ∩ Finset.Ico ⌈t2_K P 0⌉₊ ⌈t2_K P R⌉₊, F m =
        ∑ m ∈ Finset.Icc 1 b, F m := by
      refine Finset.sum_subset Finset.inter_subset_left fun m hm hn => ?_
      rw [Finset.mem_inter, not_and, Finset.mem_Ico, not_and_or, not_le, not_lt] at hn
      rcases hn hm with h | h
      · exact hFlow m h
      · exact hFhigh m h
    have e2 : ∑ m ∈ Finset.Icc 1 b ∩ Finset.Ico ⌈t2_K P 0⌉₊ ⌈t2_K P R⌉₊, F m =
        ∑ m ∈ Finset.Ico ⌈t2_K P 0⌉₊ ⌈t2_K P R⌉₊, F m := by
      refine Finset.sum_subset Finset.inter_subset_right fun m hm hn => ?_
      refine hFout m fun h => hn (Finset.mem_inter.2 ⟨h, hm⟩)
    rw [← e1, e2]
  rw [hmain, t2_sum_Ico_telescope (fun r => ⌈t2_K P r⌉₊) hmono F R]
  refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun m hm => ?_
  rw [Finset.mem_Ico] at hm
  have hK1 : 1 ≤ t2_K P r := le_trans (t2_vY_one_le hP1) (t2_vY_le_K hP1 r)
  have hKm : t2_K P r ≤ m := le_trans (Nat.le_ceil _) (by exact_mod_cast hm.1)
  have hmK : (m : ℝ) ≤ t2_K P r * (1 + 1 / Real.log P ^ (100 : ℝ)) := by
    rw [← t2_K_succ]
    have h1 : ((m : ℕ) : ℝ) + 1 ≤ ⌈t2_K P (r + 1)⌉₊ := by exact_mod_cast hm.2
    have h2 := Nat.ceil_lt_add_one (t2_K_nonneg hP1 (r + 1))
    linarith
  exact t2_inner_eq hP1 hK1 hKm hmK

theorem t2_exists_R {P : ℝ} (hP : 3 ≤ P) : ∃ R : ℕ, 2 * P ^ (2 / 3 : ℝ) ≤ t2_K P R := by
  have hP1 : 1 ≤ P := by linarith
  have hD : 0 < Real.log P ^ (100 : ℝ) :=
    Real.rpow_pos_of_pos (by linarith [t2_one_le_log hP]) _
  have hy := t2_vY_pos (show 0 < P by linarith)
  have h1 : (1 : ℝ) < 1 + 1 / Real.log P ^ (100 : ℝ) := by
    have : 0 < 1 / Real.log P ^ (100 : ℝ) := by positivity
    linarith
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (2 * P ^ (2 / 3 : ℝ) / vY P) h1
  refine ⟨n, ?_⟩
  rw [div_lt_iff₀ hy] at hn
  unfold t2_K
  linarith

theorem t2_R_bound {P : ℝ} (hP : 3 ≤ P) {R : ℕ}
    (hmin : ∀ r < R, t2_K P r < 2 * P ^ (2 / 3 : ℝ)) :
    (R : ℝ) ≤ 4 * Real.log P * Real.log P ^ (100 : ℝ) := by
  have hl := t2_one_le_log hP
  have hD1 : 1 ≤ Real.log P ^ (100 : ℝ) := Real.one_le_rpow hl (by norm_num)
  have hlD : 1 ≤ Real.log P * Real.log P ^ (100 : ℝ) := by nlinarith
  rcases Nat.eq_zero_or_pos R with h0 | hpos
  · subst h0
    simp only [Nat.cast_zero]
    positivity
  obtain ⟨R', rfl⟩ : ∃ R', R = R' + 1 := ⟨R - 1, by omega⟩
  have h1 := hmin R' (Nat.lt_succ_self R')
  have hP0 : 0 < P := by linarith
  have hy := t2_vY_pos hP0
  have hq := t2_vY_mul_vY hP0
  set D := Real.log P ^ (100 : ℝ) with hDdef
  set δ : ℝ := 1 / D with hδdef
  have hD0 : 0 < D := by linarith
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ ≤ 1 := by rw [hδdef, div_le_one hD0]; exact hD1
  have h2 : (1 + δ) ^ R' < 2 * vY P := by
    unfold t2_K at h1
    rw [← hq] at h1
    have : vY P * (1 + δ) ^ R' < vY P * (2 * vY P) := by linarith
    exact lt_of_mul_lt_mul_left this hy.le
  have h3 : (R' : ℝ) * Real.log (1 + δ) ≤ Real.log 2 + Real.log P / 3 := by
    rw [← Real.log_pow]
    refine le_trans (Real.log_le_log (by positivity) h2.le) ?_
    rw [Real.log_mul (by norm_num) hy.ne']
    unfold vY
    rw [Real.log_rpow hP0]
    linarith
  have h4 : δ / 2 ≤ Real.log (1 + δ) := by
    have := Real.one_sub_inv_le_log_of_pos (show 0 < 1 + δ by positivity)
    have h5 : 1 - (1 + δ)⁻¹ = δ / (1 + δ) := by field_simp; ring
    rw [h5] at this
    refine le_trans ?_ this
    exact div_le_div_of_nonneg_left hδ0.le (by positivity) (by linarith)
  have h6 : (R' : ℝ) * (δ / 2) ≤ 4 / 3 * Real.log P := by
    have := Real.log_two_lt_d9
    calc (R' : ℝ) * (δ / 2) ≤ R' * Real.log (1 + δ) := by gcongr
      _ ≤ _ := h3
      _ ≤ _ := by linarith
  have h7 : (R' : ℝ) = R' * (δ / 2) * (2 * D) := by
    rw [hδdef]; field_simp
  have h8 : (R' : ℝ) ≤ 4 / 3 * Real.log P * (2 * D) := by
    rw [h7]; gcongr
  push_cast
  nlinarith

theorem t2_norm_gamma_le {P : ℝ} (hP : 3 ≤ P) (k : ℕ) :
    ‖t2_gamma P k‖ ≤ 2 * Real.log P := by
  have hl := t2_one_le_log hP
  have hP0 : 0 < P := by linarith
  unfold t2_gamma
  split_ifs with h
  · rw [Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (t2_vC_nonneg P k)]
    refine le_trans (t2_vC_le P k) ?_
    rcases Nat.eq_zero_or_pos k with hk | hk
    · subst hk
      simp
      linarith
    · have hk' : (0 : ℝ) < k := by exact_mod_cast hk
      have h1 := Real.log_le_log hk' h
      have h2 : Real.log (P + winLen P) ≤ Real.log (2 * P) :=
        Real.log_le_log (by linarith [winLen_nonneg (show 1 ≤ P by linarith)])
          (by linarith [t2_winLen_le hP])
      rw [Real.log_mul (by norm_num) hP0.ne'] at h2
      have := Real.log_two_lt_d9
      linarith
  · simp
    linarith

theorem t2_norm_beta_le (P : ℝ) (m : ℕ) : ‖t2_beta P m‖ ≤ 1 := by
  unfold t2_beta
  rw [Complex.norm_real, Real.norm_eq_abs]
  exact t2_abs_vB_le P m

theorem typeII_of_blockBound {ε A c B C₃ P₂ : ℝ} (hc : 0 < c) (hB : 0 ≤ B) (hA : 1 ≤ A)
    (hbl : BlockBound ε A c B C₃ P₂) :
    ∃ C' P₃ : ℝ, 0 ≤ C' ∧ ∀ (P N M : ℝ) (j : ℕ), max P₂ P₃ ≤ P → 2 ≤ j →
      (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) →
      |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) → |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) →
      1 ≤ sizeF P N M j →
      ‖winSum P N M j (vB P * vC P)‖ ≤
        C' * P * Real.log P ^ 3 *
          ((1 + sizeF P N M j) ^ (-(c / 2)) * Real.log P ^ (B * A) +
            1 / Real.log P ^ (A / 2)) := by
  have _ := hc
  have _ := hB
  have _ := hA
  refine ⟨4 * |C₃|, 3, by positivity, ?_⟩
  intro P N M j hP hj2 hj hN hM hF
  have hP3 : 3 ≤ P := le_trans (le_max_right _ _) hP
  have hP2 : P₂ ≤ P := le_trans (le_max_left _ _) hP
  have hP1 : 1 ≤ P := by linarith
  have hP0 : 0 < P := by linarith
  have hl := t2_one_le_log hP3
  have hD1 : 1 ≤ Real.log P ^ (100 : ℝ) := Real.one_le_rpow hl (by norm_num)
  classical
  have hex := t2_exists_R hP3
  set R := Nat.find hex with hRdef
  have hR : 2 * P ^ (2 / 3 : ℝ) ≤ t2_K P R := Nat.find_spec hex
  have hmin : ∀ r < R, t2_K P r < 2 * P ^ (2 / 3 : ℝ) := fun r hr => not_le.1 (Nat.find_min hex hr)
  have hRb := t2_R_bound hP3 hmin
  set ℓ := Real.log P with hℓ
  set D := ℓ ^ (100 : ℝ) with hD
  set E : ℝ := (1 + sizeF P N M j) ^ (-(c / 2)) * ℓ ^ (B * A) + 1 / ℓ ^ (A / 2) with hE
  have hE0 : 0 ≤ E := by
    have h1 : 0 ≤ 1 + sizeF P N M j := by linarith
    have h2 : 0 ≤ ℓ := by linarith
    positivity
  rw [t2_winSum_eq_blocks hP3 hR]
  have hblock : ∀ r ∈ Finset.range R,
      ‖∑ m ∈ Finset.Ico ⌈t2_K P r⌉₊ ⌈t2_K P (r + 1)⌉₊,
        ∑ k ∈ Finset.Icc ⌈P / (t2_K P r * (1 + 1 / ℓ ^ (100 : ℝ)))⌉₊
          ⌊(P + winLen P) / t2_K P r⌋₊,
        t2_G P N M j (t2_beta P) (t2_gamma P) m k‖ ≤ C₃ * (P / D) * ℓ * E := by
    intro r hr
    have hr' := Finset.mem_range.1 hr
    refine hbl P N M (t2_K P r) j ⌈t2_K P r⌉₊ ⌈t2_K P (r + 1)⌉₊ (t2_beta P) (t2_gamma P)
      hP2 hj2 hj hN hM hF (t2_vY_le_K hP1 r) (hmin r hr').le (Nat.le_ceil _) ?_
      (t2_norm_beta_le P) (t2_norm_gamma_le hP3)
    have h2 := Nat.ceil_lt_add_one (t2_K_nonneg hP1 (r + 1))
    rw [← t2_K_succ]
    linarith
  calc ‖∑ r ∈ Finset.range R, ∑ m ∈ Finset.Ico ⌈t2_K P r⌉₊ ⌈t2_K P (r + 1)⌉₊,
        ∑ k ∈ Finset.Icc ⌈P / (t2_K P r * (1 + 1 / ℓ ^ (100 : ℝ)))⌉₊
          ⌊(P + winLen P) / t2_K P r⌋₊,
        t2_G P N M j (t2_beta P) (t2_gamma P) m k‖
      ≤ ∑ r ∈ Finset.range R, C₃ * (P / D) * ℓ * E :=
        le_trans (norm_sum_le _ _) (Finset.sum_le_sum hblock)
    _ = R * (C₃ * (P / D) * ℓ * E) := by simp
    _ ≤ R * (|C₃| * (P / D) * ℓ * E) := by
        have : 0 ≤ P / D * ℓ * E := by
          have : 0 ≤ ℓ := by linarith
          have : 0 < D := by linarith
          positivity
        have h2 : C₃ * (P / D) * ℓ * E ≤ |C₃| * (P / D) * ℓ * E := by
          have := mul_le_mul_of_nonneg_right (le_abs_self C₃) this
          linarith
        exact mul_le_mul_of_nonneg_left h2 (Nat.cast_nonneg R)
    _ ≤ (4 * ℓ * D) * (|C₃| * (P / D) * ℓ * E) := by
        refine mul_le_mul_of_nonneg_right hRb ?_
        have : 0 ≤ ℓ := by linarith
        have : 0 < D := by linarith
        positivity
    _ = 4 * |C₃| * P * ℓ ^ 2 * E := by
        have : D ≠ 0 := by linarith
        field_simp
    _ ≤ 4 * |C₃| * P * ℓ ^ 3 * E := by
        have h0 : 0 ≤ 4 * |C₃| * P * E := by positivity
        have h1 : 0 ≤ ℓ ^ 2 * (ℓ - 1) := mul_nonneg (by positivity) (by linarith)
        nlinarith [mul_nonneg h0 h1]

end Singmaster
end

section
/- Singmaster.MRSTT.PrimeSums -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# MRSTT Proposition 1.12 (i): equidistribution of `N / p + M / p ^ j` over primes

`primeEquidistribution_of_expSum` proves `PrimeEquidistribution` (MRSTT (3.7)) from
`ExpSumIntegersEstimate` (MRSTT Proposition 4.2), following Section 4 of the paper after
Proposition 4.2:

* `winSum_vaughan`: Vaughan's identity on the window `[P, P + P / log^{100} P]` splits the
  `Λ`-weighted sum into the Type I sums `vT1`, `vA * ζ` and the Type II sum `vB * vC`;
* `lambda_estimate`: `∑_{n ∈ window} Λ(n) e(N / n + M / n ^ j)` equals the integral of the phase
  up to `P log^{-A} P`. For `F = |N| / P + |M| / P ^ j ≤ log^T P` this is `smallF` (summation by
  parts and the PNT); for `F > log^T P` the integral is small (`bigF_integral`) and so is the
  sum (`typeI_zeta`, `typeI_log`, `typeII_of_blockBound`);
* `primeEquidistribution_of_expSum`: dividing by the number of primes in the window
  (`avg_of_lambda`) and reducing to `2 ≤ j ≤ log^{1/2} P`.
-/

namespace Singmaster

open ArithmeticFunction
open scoped ArithmeticFunction ArithmeticFunction.Moebius ArithmeticFunction.zeta

/-- `e` is `2π`-Lipschitz. -/
theorem norm_eC_sub_le (x y : ℝ) : ‖eC x - eC y‖ ≤ 2 * Real.pi * |x - y| := by
  have h : eC x - eC y =
      eC y * (Complex.exp (Complex.I * ((2 * Real.pi * (x - y) : ℝ) : ℂ)) - 1) := by
    simp only [eC]
    rw [mul_sub, mul_one, ← Complex.exp_add]
    congr 2
    push_cast
    ring
  rw [h, norm_mul, norm_eC, one_mul]
  refine Real.norm_exp_I_mul_ofReal_sub_one_le.trans ?_
  rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * Real.pi)]

/-- **Vaughan's identity on the window**. -/
theorem winSum_vaughan {P : ℝ} (hP : 1 < P) (N M : ℝ) (j : ℕ) :
    winSum P N M j Λ = winSum P N M j (vT1 P) - winSum P N M j (vA P * (ζ : ArithmeticFunction ℝ)) +
      winSum P N M j (vB P * vC P) := by
  unfold winSum
  rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' := ((mem_intWindow hP.le).1 hn).1
  have hy : vY P < n := by
    refine lt_of_lt_of_le ?_ hn'
    calc vY P = P ^ (1 / 3 : ℝ) := rfl
      _ < P ^ (1 : ℝ) := Real.rpow_lt_rpow_of_exponent_lt hP (by norm_num)
      _ = P := Real.rpow_one P
  have hv := vonMangoldt_eq_vaughan (vY P) (vY P) hy
  have e1 : (vA P * (ζ : ArithmeticFunction ℝ)) n =
      (truncLE (μ : ArithmeticFunction ℝ) (vY P) * (ζ : ArithmeticFunction ℝ) *
        truncLE Λ (vY P)) n := by
    unfold vA
    rw [mul_right_comm]
  have e2 : (vB P * vC P) n = (((μ : ArithmeticFunction ℝ) - truncLE (μ : ArithmeticFunction ℝ)
      (vY P)) * (ζ : ArithmeticFunction ℝ) * (Λ - truncLE Λ (vY P))) n := by
    unfold vB vC
    rw [mul_assoc]
  rw [e1, e2, vT1]
  rw [hv]
  push_cast
  ring

/-- The saving `(1 + F) ^ (-γ)` beats every power of `log P` once `F ≥ log^T P`. -/
theorem decay_aux {ℓ F T γ B A A₂ a : ℝ} (n : ℕ) (hℓ : 1 ≤ ℓ) (hγ : 0 < γ) (hF : ℓ ^ T ≤ F)
    (hn : (n : ℝ) + A₂ ≤ a) (hT : (n : ℝ) + B * A + A₂ ≤ γ * T) :
    ℓ ^ n * ((1 + F) ^ (-γ) * ℓ ^ (B * A) + 1 / ℓ ^ a) ≤ 2 / ℓ ^ A₂ := by
  have hℓ0 : 0 < ℓ := by linarith
  have h2 : ℓ ^ (n : ℕ) = ℓ ^ (n : ℝ) := (Real.rpow_natCast ℓ n).symm
  have hpos : 0 < ℓ ^ T := Real.rpow_pos_of_pos hℓ0 T
  have h1 : (1 + F) ^ (-γ) ≤ (ℓ ^ T) ^ (-γ) :=
    Real.rpow_le_rpow_of_nonpos hpos (by linarith) (by linarith)
  have e1 : ℓ ^ n * ((1 + F) ^ (-γ) * ℓ ^ (B * A)) ≤ 1 / ℓ ^ A₂ := by
    calc ℓ ^ n * ((1 + F) ^ (-γ) * ℓ ^ (B * A))
        ≤ ℓ ^ (n : ℝ) * ((ℓ ^ T) ^ (-γ) * ℓ ^ (B * A)) := by
          rw [h2]
          gcongr
      _ = ℓ ^ ((n : ℝ) + (T * (-γ) + B * A)) := by
          rw [← Real.rpow_mul hℓ0.le, ← Real.rpow_add hℓ0, ← Real.rpow_add hℓ0]
      _ ≤ ℓ ^ (-A₂) := Real.rpow_le_rpow_of_exponent_le hℓ (by nlinarith)
      _ = 1 / ℓ ^ A₂ := by rw [Real.rpow_neg hℓ0.le, one_div]
  have e2 : ℓ ^ n * (1 / ℓ ^ a) ≤ 1 / ℓ ^ A₂ := by
    calc ℓ ^ n * (1 / ℓ ^ a) = ℓ ^ ((n : ℝ) + (-a)) := by
          rw [h2, Real.rpow_add hℓ0, Real.rpow_neg hℓ0.le, one_div, mul_comm, mul_comm]
      _ ≤ ℓ ^ (-A₂) := Real.rpow_le_rpow_of_exponent_le hℓ (by linarith)
      _ = 1 / ℓ ^ A₂ := by rw [Real.rpow_neg hℓ0.le, one_div]
  calc ℓ ^ n * ((1 + F) ^ (-γ) * ℓ ^ (B * A) + 1 / ℓ ^ a)
      = ℓ ^ n * ((1 + F) ^ (-γ) * ℓ ^ (B * A)) + ℓ ^ n * (1 / ℓ ^ a) := by ring
    _ ≤ 1 / ℓ ^ A₂ + 1 / ℓ ^ A₂ := add_le_add e1 e2
    _ = 2 / ℓ ^ A₂ := by ring

/-- **The `Λ`-weighted sum over the window equals the integral** (MRSTT, proof of
Proposition 1.12 (i)): `∑_{n ∈ window} Λ(n) e(N / n + M / n ^ j) = ∫ e(N / t + M / t ^ j) dt +
O(P log^{-A₂} P)` for `2 ≤ j ≤ log^{1/2} P` and `|N|, |M| ≤ exp(log^{3/2 - ε} P)`. -/
theorem lambda_estimate (hPNT : LtsQuantPNT) (hX : ExpSumIntegersEstimate) {ε : ℝ} (hε0 : 0 < ε) (hε1 : ε < 1)
    {A₂ : ℝ} (hA₂ : 1 ≤ A₂) :
    ∃ C P₁ : ℝ, ∀ (P N M : ℝ) (j : ℕ), P₁ ≤ P → 2 ≤ j →
      (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) →
      |N| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) → |M| ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) →
      ‖winSum P N M j Λ - phaseInt P N M j‖ ≤ C * P / Real.log P ^ A₂ := by
  obtain ⟨c, hc, hc2, B, hB, H⟩ := intSumBound_of_expSum hX
  obtain ⟨C, P₁, hC1, hP₁, h⟩ := H ε hε0 hε1 (2 * A₂ + 8) (by linarith)
  have hA1 : (1 : ℝ) ≤ 2 * A₂ + 8 := by linarith
  obtain ⟨C₁, Q₁, hC₁, hT1⟩ := typeI_zeta h (by linarith) hB.le hA1
  obtain ⟨C₂, Q₂, hC₂, hT2⟩ := typeI_log h (by linarith) hB.le hA1
  obtain ⟨R₁, hpair⟩ := pairBound_of_intSum h (by linarith) hc.le
  obtain ⟨C₃, R₂, hbl⟩ := blockBound_of_pairBound hpair hc hc2 hB.le hA1 hC1
  obtain ⟨C₄, Q₃, hC₄, hT3⟩ := typeII_of_blockBound hc hB.le hA1 hbl
  obtain ⟨T₀, C₀, S₀, hT₀, hC₀, hosc⟩ := bigF_integral A₂
  set T : ℝ := max T₀ (2 * (B * (2 * A₂ + 8) + A₂ + 3) / c) with hT
  have hT0 : 0 ≤ T := le_trans hT₀ (le_max_left _ _)
  obtain ⟨Cs, S₁, hCs, hsm⟩ := smallF hPNT T A₂ hT0 (by linarith)
  refine ⟨max Cs (2 * (C₁ + C₂ + C₄) + C₀),
    max (max (max P₁ Q₁) (max Q₂ Q₃)) (max (max R₂ S₀) (max S₁ (Real.exp 1))), ?_⟩
  intro P N M j hP hj2 hj hN hM
  have hP1 : P₁ ≤ P := by
    refine le_trans ?_ hP
    exact (le_max_left _ _).trans ((le_max_left _ _).trans (le_max_left _ _))
  have hPQ₁ : max P₁ Q₁ ≤ P := le_trans (le_max_left _ _) ((le_max_left _ _).trans hP)
  have hPQ₂ : max P₁ Q₂ ≤ P := by
    refine max_le hP1 ?_
    exact (le_max_left _ _).trans ((le_max_right _ _).trans ((le_max_left _ _).trans hP))
  have hPQ₃ : max R₂ Q₃ ≤ P := by
    refine max_le ?_ ?_
    · exact (le_max_left _ _).trans ((le_max_left _ _).trans ((le_max_right _ _).trans hP))
    · exact (le_max_right _ _).trans ((le_max_right _ _).trans ((le_max_left _ _).trans hP))
  have hPQ₁' : max P₁ Q₁ ≤ P := hPQ₁
  have hPQ₂' : max P₁ Q₂ ≤ P := hPQ₂
  have hPQ₃' : max R₂ Q₃ ≤ P := hPQ₃
  have hPS₀ : S₀ ≤ P :=
    (le_max_right _ _).trans ((le_max_left _ _).trans ((le_max_right _ _).trans hP))
  have hPS₁ : S₁ ≤ P :=
    (le_max_left _ _).trans ((le_max_right _ _).trans ((le_max_right _ _).trans hP))
  have hPe : Real.exp 1 ≤ P :=
    (le_max_right _ _).trans ((le_max_right _ _).trans ((le_max_right _ _).trans hP))
  have he1 : (1 : ℝ) < Real.exp 1 := by
    have := Real.add_one_lt_exp (one_ne_zero (α := ℝ))
    linarith
  have hP0 : 1 < P := lt_of_lt_of_le he1 hPe
  have hℓ1 : 1 ≤ Real.log P := by
    rw [Real.le_log_iff_exp_le (by linarith)]
    exact hPe
  have hℓ0 : 0 < Real.log P := by linarith
  have hnn : 0 ≤ P / Real.log P ^ A₂ := div_nonneg (by linarith) (Real.rpow_nonneg hℓ0.le _)
  by_cases hF : sizeF P N M j ≤ Real.log P ^ T
  · have := hsm P N M j hPS₁ (by omega) hj hF
    refine this.trans ?_
    rw [mul_div_assoc, mul_div_assoc]
    exact mul_le_mul_of_nonneg_right (le_max_left _ _) hnn
  · have hFT : Real.log P ^ T ≤ sizeF P N M j := (not_le.1 hF).le
    have hF1 : 1 ≤ sizeF P N M j :=
      le_trans (Real.one_le_rpow hℓ1 hT0) hFT
    have hI : ‖phaseInt P N M j‖ ≤ C₀ * P / Real.log P ^ A₂ := by
      refine hosc P N M j hPS₀ hj2 hj ?_
      exact le_trans (Real.rpow_le_rpow_of_exponent_le hℓ1 (le_max_left _ _)) hFT
    have h1 := hT1 P N M j hPQ₁' hj2 hj hN hM
    have h2 := hT2 P N M j hPQ₂' hj2 hj hN hM
    have h3 := hT3 P N M j hPQ₃' hj2 hj hN hM hF1
    have hTc1 : (2 : ℕ) + B * (2 * A₂ + 8) + A₂ ≤ c * T := by
      have : 2 * (B * (2 * A₂ + 8) + A₂ + 3) / c ≤ T := le_max_right _ _
      rw [div_le_iff₀ hc] at this
      push_cast
      nlinarith [mul_pos hB (by linarith : (0 : ℝ) < 2 * A₂ + 8)]
    have hTc2 : (3 : ℕ) + B * (2 * A₂ + 8) + A₂ ≤ c / 2 * T := by
      have : 2 * (B * (2 * A₂ + 8) + A₂ + 3) / c ≤ T := le_max_right _ _
      rw [div_le_iff₀ hc] at this
      push_cast
      nlinarith
    have d1 := decay_aux (B := B) (A := 2 * A₂ + 8) (A₂ := A₂) (a := 2 * A₂ + 8) 2 hℓ1 hc hFT
      (by push_cast; linarith) hTc1
    have d2 := decay_aux (B := B) (A := 2 * A₂ + 8) (A₂ := A₂) (a := (2 * A₂ + 8) / 2) 3 hℓ1
      (by linarith) hFT (by push_cast; linarith) hTc2
    have hpow2 : Real.log P ^ 2 = Real.log P ^ (2 : ℕ) := rfl
    have hdec := winSum_vaughan hP0 N M j
    have b1 : ‖winSum P N M j (vT1 P)‖ ≤ C₂ * P * (2 / Real.log P ^ A₂) :=
      h2.trans (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left d1 (by positivity))
    have b2 : ‖winSum P N M j (vA P * (ζ : ArithmeticFunction ℝ))‖ ≤
        C₁ * P * (2 / Real.log P ^ A₂) :=
      h1.trans (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left d1 (by positivity))
    have b3 : ‖winSum P N M j (vB P * vC P)‖ ≤ C₄ * P * (2 / Real.log P ^ A₂) :=
      h3.trans (by rw [mul_assoc]; exact mul_le_mul_of_nonneg_left d2 (by positivity))
    calc ‖winSum P N M j Λ - phaseInt P N M j‖
        ≤ ‖winSum P N M j (vT1 P)‖ + ‖winSum P N M j (vA P * (ζ : ArithmeticFunction ℝ))‖ +
          ‖winSum P N M j (vB P * vC P)‖ + ‖phaseInt P N M j‖ := by
          rw [hdec]
          refine (norm_sub_le _ _).trans ?_
          gcongr
          exact (norm_add_le _ _).trans (add_le_add (norm_sub_le _ _) le_rfl)
      _ ≤ C₂ * P * (2 / Real.log P ^ A₂) + C₁ * P * (2 / Real.log P ^ A₂) +
          C₄ * P * (2 / Real.log P ^ A₂) + C₀ * P / Real.log P ^ A₂ := by gcongr
      _ = (2 * (C₁ + C₂ + C₄) + C₀) * P / Real.log P ^ A₂ := by ring
      _ ≤ max Cs (2 * (C₁ + C₂ + C₄) + C₀) * P / Real.log P ^ A₂ := by
          rw [mul_div_assoc, mul_div_assoc]
          exact mul_le_mul_of_nonneg_right (le_max_right _ _) hnn

/-- Elementary inequalities in `x = log P`, for `x` large. -/
theorem ev_aux {ε : ℝ} (hε0 : 0 < ε) (hε1 : ε < 1) :
    ∃ x₀ : ℝ, ∀ x : ℝ, x₀ ≤ x → 4 ≤ x ∧
      2 * Real.exp (x ^ (3 / 2 - ε)) ≤ Real.exp (x ^ (3 / 2 - ε / 2)) ∧
      4 * Real.pi * Real.exp (x ^ (3 / 2 - ε) - x ^ (3 / 2 : ℝ)) ≤ 1 / (2 * x ^ (99 : ℝ)) := by
  have ht : Filter.Tendsto (fun x : ℝ => x ^ (99 : ℝ) * Real.exp (-(x ^ (3 / 2 : ℝ) / 2)))
      Filter.atTop (nhds 0) := by
    have h1 : Filter.Tendsto (fun x : ℝ => x ^ (3 / 2 : ℝ) / 2) Filter.atTop Filter.atTop :=
      Filter.Tendsto.atTop_div_const (by norm_num) (tendsto_rpow_atTop (by norm_num))
    have h2 := (Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 66).comp h1
    have h3 := h2.const_mul (2 ^ 66 : ℝ)
    rw [mul_zero] at h3
    refine h3.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop (0 : ℝ)] with x hx
    simp only [Function.comp_apply]
    have h99 : (x ^ (3 / 2 : ℝ)) ^ (66 : ℕ) = x ^ (99 : ℝ) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul hx.le]
      norm_num
    rw [div_pow, h99]
    field_simp
  have hpos : (0 : ℝ) < 1 / (8 * Real.pi) := by positivity
  obtain ⟨x₁, hx₁⟩ := Filter.eventually_atTop.1 (ht.eventually (gt_mem_nhds hpos))
  refine ⟨max (max 4 (2 ^ (2 / ε))) x₁, fun x hx => ?_⟩
  have hx4 : 4 ≤ x := (le_max_left _ _).trans ((le_max_left _ _).trans hx)
  have hx2 : (2 : ℝ) ^ (2 / ε) ≤ x := (le_max_right _ _).trans ((le_max_left _ _).trans hx)
  have hx1 : x₁ ≤ x := (le_max_right _ _).trans hx
  have hx0 : 0 < x := by linarith
  have hxε : (2 : ℝ) ≤ x ^ (ε / 2) := by
    calc (2 : ℝ) = ((2 : ℝ) ^ (2 / ε)) ^ (ε / 2) := by
          rw [← Real.rpow_mul (by norm_num)]
          rw [show 2 / ε * (ε / 2) = 1 by field_simp, Real.rpow_one]
      _ ≤ x ^ (ε / 2) := Real.rpow_le_rpow (by positivity) hx2 (by positivity)
  have hxε' : (2 : ℝ) ≤ x ^ ε := by
    calc (2 : ℝ) ≤ x ^ (ε / 2) := hxε
      _ ≤ x ^ ε := Real.rpow_le_rpow_of_exponent_le (by linarith) (by linarith)
  have hs : x ^ (3 / 2 - ε / 2) = x ^ (3 / 2 - ε) * x ^ (ε / 2) := by
    rw [← Real.rpow_add hx0]; ring_nf
  have hhalf : (2 : ℝ) ≤ x ^ (1 / 2 : ℝ) := by
    calc (2 : ℝ) = (4 : ℝ) ^ (1 / 2 : ℝ) := by
          rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
      _ ≤ x ^ (1 / 2 : ℝ) := Real.rpow_le_rpow (by norm_num) hx4 (by norm_num)
  have h32 : (2 : ℝ) ≤ x ^ (3 / 2 - ε) := by
    refine hhalf.trans (Real.rpow_le_rpow_of_exponent_le (by linarith) (by linarith))
  refine ⟨hx4, ?_, ?_⟩
  · calc 2 * Real.exp (x ^ (3 / 2 - ε)) ≤ Real.exp 2 * Real.exp (x ^ (3 / 2 - ε)) := by
          gcongr
          have := Real.add_one_le_exp (2 : ℝ)
          have h3 : (1 : ℝ) + 2 ≤ Real.exp 2 := by linarith
          have := Real.add_one_le_exp (1 : ℝ)
          nlinarith [Real.exp_pos 1, Real.exp_add 1 1]
      _ = Real.exp (2 + x ^ (3 / 2 - ε)) := (Real.exp_add _ _).symm
      _ ≤ Real.exp (x ^ (3 / 2 - ε / 2)) := by
          apply Real.exp_le_exp.2
          rw [hs]
          nlinarith
  · have h1 : x ^ (3 / 2 - ε) ≤ x ^ (3 / 2 : ℝ) / 2 := by
      have : x ^ (3 / 2 : ℝ) = x ^ (3 / 2 - ε) * x ^ ε := by
        rw [← Real.rpow_add hx0]; ring_nf
      rw [this]
      have : 0 ≤ x ^ (3 / 2 - ε) := Real.rpow_nonneg hx0.le _
      nlinarith
    have h2 := hx₁ x hx1
    have h99 : 0 < x ^ (99 : ℝ) := Real.rpow_pos_of_pos hx0 _
    calc 4 * Real.pi * Real.exp (x ^ (3 / 2 - ε) - x ^ (3 / 2 : ℝ))
        ≤ 4 * Real.pi * Real.exp (-(x ^ (3 / 2 : ℝ) / 2)) := by
          gcongr
          linarith
      _ ≤ 1 / (2 * x ^ (99 : ℝ)) := by
          rw [le_div_iff₀ (by positivity)]
          have h3 : x ^ (99 : ℝ) * Real.exp (-(x ^ (3 / 2 : ℝ) / 2)) < 1 / (8 * Real.pi) := h2
          rw [lt_div_iff₀ (by positivity)] at h3
          nlinarith

theorem phaseF_continuousOn (N M : ℝ) (j : ℕ) {P : ℝ} (hP : 0 < P) :
    ContinuousOn (phaseF N M j) (Set.Ici P) := by
  unfold phaseF
  refine ContinuousOn.add (continuousOn_const.div continuousOn_id fun t ht =>
    (lt_of_lt_of_le hP ht).ne') (continuousOn_const.div (continuousOn_id.pow j) fun t ht => ?_)
  exact pow_ne_zero _ (lt_of_lt_of_le hP ht).ne'

/-- Perturbing the phase by at most `η` on the window changes the discrepancy by `≤ 4 π η`. -/
theorem avg_perturb {P : ℝ} (hP : 1 < P) {u v : ℝ → ℝ} (hu : ContinuousOn u (Set.Ici P))
    (hv : ContinuousOn v (Set.Ici P)) {η : ℝ}
    (hη : ∀ t, P ≤ t → t ≤ P + winLen P → |u t - v t| ≤ η) :
    ‖(((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (u p) -
        ((winLen P : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + winLen P), eC (u t)) -
      (((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (v p) -
        ((winLen P : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + winLen P), eC (v t))‖ ≤ 4 * Real.pi * η := by
  have hL0 : 0 ≤ winLen P := winLen_nonneg hP.le
  have hℓ : 0 < Real.log P := Real.log_pos hP
  have hLpos : 0 < winLen P := div_pos (by linarith) (Real.rpow_pos_of_pos hℓ _)
  have hη0 : 0 ≤ η := (abs_nonneg _).trans (hη P le_rfl (by linarith))
  have hpt : ∀ t, P ≤ t → t ≤ P + winLen P → ‖eC (u t) - eC (v t)‖ ≤ 2 * Real.pi * η :=
    fun t h1 h2 => (norm_eC_sub_le _ _).trans
      (mul_le_mul_of_nonneg_left (hη t h1 h2) (by positivity))
  have hsum : ‖((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (u p) -
      ((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (v p)‖ ≤ 2 * Real.pi * η := by
    rw [← mul_sub, ← Finset.sum_sub_distrib, norm_mul, norm_inv, Complex.norm_natCast]
    have h1 : ‖∑ p ∈ primeWindow P, (eC (u p) - eC (v p))‖ ≤
        (primeWindow P).card * (2 * Real.pi * η) := by
      refine (norm_sum_le _ _).trans ?_
      have h2 : ∑ p ∈ primeWindow P, ‖eC (u p) - eC (v p)‖ ≤
          ∑ p ∈ primeWindow P, (2 * Real.pi * η) := by
        refine Finset.sum_le_sum fun p hp => hpt p ?_ ?_
        · exact ((mem_intWindow hP.le).1 (Finset.mem_filter.1 hp).1).1
        · exact ((mem_intWindow hP.le).1 (Finset.mem_filter.1 hp).1).2
      rw [Finset.sum_const, nsmul_eq_mul] at h2
      exact h2
    rcases Nat.eq_zero_or_pos (primeWindow P).card with h0 | h0
    · simp only [h0, CharP.cast_eq_zero, inv_zero, Finset.sum_sub_distrib, zero_mul, ge_iff_le]
      positivity
    · have : (0 : ℝ) < (primeWindow P).card := by exact_mod_cast h0
      calc ((primeWindow P).card : ℝ)⁻¹ * ‖∑ p ∈ primeWindow P, (eC (u p) - eC (v p))‖
          ≤ ((primeWindow P).card : ℝ)⁻¹ * ((primeWindow P).card * (2 * Real.pi * η)) := by
            gcongr
        _ = 2 * Real.pi * η := by field_simp
  have hcont : ∀ w : ℝ → ℝ, ContinuousOn w (Set.Ici P) →
      IntervalIntegrable (fun t => eC (w t)) MeasureTheory.volume P (P + winLen P) := by
    intro w hw
    refine ContinuousOn.intervalIntegrable ?_
    refine (continuous_eC.comp_continuousOn hw).mono ?_
    rw [Set.uIcc_of_le (by linarith)]
    intro t ht
    exact ht.1
  have hint : ‖(((winLen P : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + winLen P), eC (u t)) -
      (((winLen P : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + winLen P), eC (v t))‖ ≤ 2 * Real.pi * η := by
    rw [← mul_sub, ← intervalIntegral.integral_sub (hcont u hu) (hcont v hv), norm_mul,
      norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hLpos]
    have h1 : ‖∫ t in P..(P + winLen P), (eC (u t) - eC (v t))‖ ≤
        2 * Real.pi * η * |P + winLen P - P| := by
      refine intervalIntegral.norm_integral_le_of_norm_le_const fun t ht => ?_
      rw [Set.uIoc_of_le (by linarith)] at ht
      exact hpt t ht.1.le ht.2
    rw [show P + winLen P - P = winLen P by ring, abs_of_pos hLpos] at h1
    calc (winLen P)⁻¹ * ‖∫ t in P..(P + winLen P), (eC (u t) - eC (v t))‖
        ≤ (winLen P)⁻¹ * (2 * Real.pi * η * winLen P) := by gcongr
      _ = 2 * Real.pi * η := by field_simp
  calc _ = ‖(((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (u p) -
        ((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (v p)) -
      ((((winLen P : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + winLen P), eC (u t)) -
        (((winLen P : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + winLen P), eC (v t)))‖ := by
        congr 1; ring
    _ ≤ _ := (norm_sub_le _ _).trans (by linarith)

/-- **MRSTT (3.7)** from Proposition 4.2: the primes in `[P, P + P / log^{100} P]` equidistribute
`N / p + M / p ^ j` like the integers. -/
theorem primeEquidistribution_of_expSum (hPNT : LtsQuantPNT) (hX : ExpSumIntegersEstimate) :
    PrimeEquidistribution := by
  intro ε hε0 hε1
  obtain ⟨C, P₁, h⟩ := lambda_estimate hPNT hX (ε := ε / 2) (by linarith) (by linarith)
    (A₂ := 202) (by norm_num)
  obtain ⟨P₂, havg⟩ := avg_of_lambda C
  obtain ⟨x₀, hx₀⟩ := ev_aux hε0 hε1
  refine ⟨max (max P₁ P₂) (Real.exp x₀), fun P N M j hP hj1 hN hM => ?_⟩
  have hP1 : P₁ ≤ P := (le_max_left _ _).trans ((le_max_left _ _).trans hP)
  have hP2 : P₂ ≤ P := (le_max_right _ _).trans ((le_max_left _ _).trans hP)
  have hPx : Real.exp x₀ ≤ P := (le_max_right _ _).trans hP
  have hPpos : 0 < P := lt_of_lt_of_le (Real.exp_pos _) hPx
  have hx : x₀ ≤ Real.log P := (Real.le_log_iff_exp_le hPpos).2 hPx
  obtain ⟨hℓ4, hE1, hE2⟩ := hx₀ _ hx
  have hℓ1 : 1 ≤ Real.log P := by linarith
  have hP1' : 1 < P := (Real.log_pos_iff hPpos.le).1 (by linarith)
  have hℓ0 : 0 < Real.log P := by linarith
  have hsq : (2 : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) := by
    calc (2 : ℝ) = (4 : ℝ) ^ (1 / 2 : ℝ) := by
          rw [show (4 : ℝ) = 2 ^ (2 : ℝ) by norm_num, ← Real.rpow_mul (by norm_num)]; norm_num
      _ ≤ Real.log P ^ (1 / 2 : ℝ) := Real.rpow_le_rpow (by norm_num) hℓ4 (by norm_num)
  have hmono : Real.exp (Real.log P ^ (3 / 2 - ε)) ≤ Real.exp (Real.log P ^ (3 / 2 - ε / 2)) :=
    Real.exp_le_exp.2 (Real.rpow_le_rpow_of_exponent_le hℓ1 (by linarith))
  -- the count of the window, from the trivial phase
  have hcount : ‖∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) - ((winLen P : ℝ) : ℂ)‖ ≤
      C * P / Real.log P ^ (202 : ℝ) := by
    have h0 := h P 0 0 2 hP1 le_rfl (by simpa using hsq) (by simpa using (Real.exp_pos _).le)
      (by simpa using (Real.exp_pos _).le)
    have e1 : ∀ t : ℝ, eC (phaseF 0 0 2 t) = 1 := fun t => by simp [phaseF, eC]
    have e2 : winSum P 0 0 2 Λ = ∑ n ∈ intWindow P, ((Λ n : ℝ) : ℂ) := by
      simp only [winSum, e1, mul_one]
    have e3 : phaseInt P 0 0 2 = ((winLen P : ℝ) : ℂ) := by
      simp only [phaseInt, e1, intervalIntegral.integral_const]
      simp
    rwa [e2, e3] at h0
  -- the core estimate for admissible parameters
  have core : ∀ (N' M' : ℝ) (j' : ℕ), 2 ≤ j' → (j' : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ) →
      |N'| ≤ Real.exp (Real.log P ^ (3 / 2 - ε / 2)) →
      |M'| ≤ Real.exp (Real.log P ^ (3 / 2 - ε / 2)) →
      ‖((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (phaseF N' M' j' p) -
        ((winLen P : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + winLen P), eC (phaseF N' M' j' t)‖ ≤
        1 / (2 * Real.log P ^ (99 : ℝ)) := by
    intro N' M' j' hj' hjs hN' hM'
    exact havg P (phaseF N' M' j') hP2 (h P N' M' j' hP1 hj' hjs hN' hM') hcount
  have hP0 := hP1'
  change ‖((primeWindow P).card : ℂ)⁻¹ * ∑ p ∈ primeWindow P, eC (phaseF N M j p) -
      ((winLen P : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + winLen P), eC (phaseF N M j t)‖ ≤
      1 / Real.log P ^ (99 : ℝ)
  have hhalf : 1 / (2 * Real.log P ^ (99 : ℝ)) + 1 / (2 * Real.log P ^ (99 : ℝ)) =
      1 / Real.log P ^ (99 : ℝ) := by
    have : 0 < Real.log P ^ (99 : ℝ) := Real.rpow_pos_of_pos hℓ0 _
    field_simp
    ring
  have hnn : 0 ≤ 1 / (2 * Real.log P ^ (99 : ℝ)) := by positivity
  by_cases hj2 : j = 1
  · -- `j = 1`: absorb `M` into `N`
    subst hj2
    have heq : phaseF N M 1 = phaseF (N + M) 0 2 := by
      funext t
      simp only [phaseF]
      ring
    rw [heq]
    refine (core (N + M) 0 2 le_rfl (by simpa using hsq) ?_
      (by simpa using (Real.exp_pos _).le)).trans ?_
    · calc |N + M| ≤ |N| + |M| := abs_add_le _ _
        _ ≤ 2 * Real.exp (Real.log P ^ (3 / 2 - ε)) := by linarith
        _ ≤ _ := hE1
    · linarith [hhalf, hnn]
  · have hj2' : 2 ≤ j := by omega
    by_cases hjs : (j : ℝ) ≤ Real.log P ^ (1 / 2 : ℝ)
    · exact (core N M j hj2' hjs (hN.trans hmono) (hM.trans hmono)).trans (by linarith [hhalf, hnn])
    · push Not at hjs
      -- `j > log^{1/2} P`: the `M`-term is negligible
      set η : ℝ := Real.exp (Real.log P ^ (3 / 2 - ε) - Real.log P ^ (3 / 2 : ℝ)) with hη
      have hpt : ∀ t : ℝ, P ≤ t → t ≤ P + winLen P →
          |phaseF N M j t - phaseF N 0 2 t| ≤ η := by
        intro t ht _
        have ht0 : 0 < t := by linarith
        have e1 : phaseF N M j t - phaseF N 0 2 t = M / t ^ j := by
          simp only [phaseF]
          ring
        rw [e1, abs_div, abs_of_pos (pow_pos ht0 j)]
        have hPj : Real.exp ((j : ℝ) * Real.log P) = P ^ j := by
          rw [Real.exp_nat_mul, Real.exp_log hPpos]
        have h1 : Real.log P ^ (3 / 2 : ℝ) ≤ (j : ℝ) * Real.log P := by
          calc Real.log P ^ (3 / 2 : ℝ) = Real.log P ^ (1 / 2 : ℝ) * Real.log P := by
                rw [show (3 / 2 : ℝ) = 1 / 2 + 1 by norm_num, Real.rpow_add hℓ0, Real.rpow_one]
            _ ≤ (j : ℝ) * Real.log P := by gcongr
        calc |M| / t ^ j ≤ |M| / P ^ j :=
              div_le_div_of_nonneg_left (abs_nonneg _) (pow_pos hPpos j)
                (pow_le_pow_left₀ hPpos.le ht j)
          _ ≤ Real.exp (Real.log P ^ (3 / 2 - ε)) / Real.exp ((j : ℝ) * Real.log P) := by
              rw [hPj]
              exact div_le_div_of_nonneg_right hM (pow_pos hPpos j).le
          _ = Real.exp (Real.log P ^ (3 / 2 - ε) - (j : ℝ) * Real.log P) := by
              rw [Real.exp_sub]
          _ ≤ η := Real.exp_le_exp.2 (by linarith)
      have hpert := avg_perturb (u := phaseF N M j) (v := phaseF N 0 2) hP1'
        (phaseF_continuousOn N M j hPpos) (phaseF_continuousOn N 0 2 hPpos) hpt
      have hc := core N 0 2 le_rfl (by simpa using hsq) (hN.trans hmono)
        (by simpa using (Real.exp_pos _).le)
      have hηle : 4 * Real.pi * η ≤ 1 / (2 * Real.log P ^ (99 : ℝ)) := hE2
      have key : ∀ Du Dv : ℂ, ‖Du - Dv‖ ≤ 4 * Real.pi * η →
          ‖Dv‖ ≤ 1 / (2 * Real.log P ^ (99 : ℝ)) → ‖Du‖ ≤ 1 / Real.log P ^ (99 : ℝ) := by
        intro Du Dv h1 h2
        have h3 := norm_sub_norm_le Du Dv
        linarith [hhalf, hηle]
      exact key _ _ hpert hc

end Singmaster
end

theorem OMA.solution : OMA.R_Singmaster_singmaster_R1_H2_R1_H3_R2.H2 :=
  Singmaster.primeEquidistribution_of_expSum
