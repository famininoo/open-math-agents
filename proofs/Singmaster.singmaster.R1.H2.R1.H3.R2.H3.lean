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
/- Singmaster.MRSTT.Distance.Oscillatory -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Oscillatory integral bounds for the averages of MRSTT (3.7)

Over `I = [P, P + P / log^100 P]` we bound the averages of `e(M / t ^ j)` and
`e(A / t + M / t ^ j)` (the first derivative test with a weight of
`Singmaster.MRSTT.OscillatoryIntegral`) and show that `e(K / t)` has average close to `1` for
small `K`.
-/

namespace Singmaster

open Set intervalIntegral MeasureTheory
open scoped Real

/-- Average of `g` over `I = [P, P + P / log^100 P]`, in the exact shape of
`PrimeEquidistribution`. -/
noncomputable def Iavg (P : ℝ) (g : ℝ → ℂ) : ℂ :=
  ((P / Real.log P ^ (100 : ℝ) : ℝ) : ℂ)⁻¹ * ∫ t in P..(P + P / Real.log P ^ (100 : ℝ)), g t

/-! ### Averages over the interval -/

private lemma norm_Iavg_le {P : ℝ} (hP0 : 0 < P) (hP : 4 ≤ Real.log P) (g : ℝ → ℂ) {C : ℝ}
    (h : ‖∫ t in P..(P + P / Real.log P ^ (100 : ℝ)), g t‖ ≤ C) :
    ‖Iavg P g‖ ≤ C * Real.log P ^ (100 : ℝ) / P := by
  have hL0 : 0 < Real.log P := by linarith
  have hD : 0 < Real.log P ^ (100 : ℝ) := Real.rpow_pos_of_pos hL0 _
  unfold Iavg
  rw [norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by positivity),
    inv_div]
  calc Real.log P ^ (100 : ℝ) / P * ‖∫ t in P..(P + P / Real.log P ^ (100 : ℝ)), g t‖
      ≤ Real.log P ^ (100 : ℝ) / P * C := mul_le_mul_of_nonneg_left h (by positivity)
    _ = _ := by ring

/-! ### The three bounds -/

/-- single frequency: `|M| ≥ P^j log^1000 P`. -/
theorem norm_Iavg_pow_le {P : ℝ} (hP0 : 0 < P) (hP : 4 ≤ Real.log P) {j : ℕ} (hj : 1 ≤ j)
    (hjL : (j : ℝ) ≤ Real.log P ^ (99 : ℝ)) {M : ℝ}
    (hM : P ^ j * Real.log P ^ (1000 : ℝ) ≤ |M|) :
    ‖Iavg P (fun t => eC (M / t ^ j))‖ ≤ 16 / Real.log P ^ (900 : ℝ) := by
  obtain ⟨k, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
  have hP1 := osc_one_lt hP0 hP
  have hL0 : 0 < Real.log P := by linarith
  have hk : (k : ℝ) ≤ Real.log P ^ (99 : ℝ) := by
    have : (k : ℝ) ≤ ((k + 1 : ℕ) : ℝ) := by push_cast; linarith
    exact this.trans hjL
  have hD1 : 1 ≤ Real.log P ^ (100 : ℝ) := Real.one_le_rpow (by linarith) (by norm_num)
  have hE : 0 < Real.log P ^ (1000 : ℝ) := Real.rpow_pos_of_pos hL0 _
  have hE9 : 0 < Real.log P ^ (900 : ℝ) := Real.rpow_pos_of_pos hL0 _
  have h1000 : Real.log P ^ (1000 : ℝ) = Real.log P ^ (900 : ℝ) * Real.log P ^ (100 : ℝ) := by
    rw [← Real.rpow_add hL0]; norm_num
  have hδ : 0 ≤ P / Real.log P ^ (100 : ℝ) := by positivity
  have hδP : P / Real.log P ^ (100 : ℝ) ≤ P := div_le_self hP0.le hD1
  have hTpos : 0 < P * Real.log P ^ (1000 : ℝ) / 2 := by positivity
  refine (norm_Iavg_le hP0 hP _ (C := 8 * P ^ 2 / (P * Real.log P ^ (1000 : ℝ) / 2)) ?_).trans ?_
  · have := osc_U hP1.le le_rfl (by linarith : P ≤ P + P / Real.log P ^ (100 : ℝ))
      (by linarith) k 0 M _ hTpos ?_
    · simpa only [zero_div, zero_add] using this
    · intro t ht
      have ht0 : 0 < t := by linarith [ht.1]
      have hp := osc_pow_le hP0 hP hk ht.1 ht.2
      have htk : 0 < t ^ k := pow_pos ht0 k
      unfold oscH
      rw [zero_add, abs_div, abs_mul, abs_of_pos htk, le_div_iff₀ htk]
      have h1 : (k + 1 : ℝ) = |((k : ℝ) + 1)| := by rw [abs_of_nonneg (by positivity)]
      rw [← h1]
      have h2 : |M| ≤ ((k : ℝ) + 1) * |M| := by
        nlinarith [abs_nonneg M, (Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
      have h3 : P ^ (k + 1) * Real.log P ^ (1000 : ℝ) ≤ |M| := hM
      have h4 : P * Real.log P ^ (1000 : ℝ) / 2 * t ^ k ≤
          P * Real.log P ^ (1000 : ℝ) / 2 * (2 * P ^ k) :=
        mul_le_mul_of_nonneg_left hp hTpos.le
      have h5 : P * Real.log P ^ (1000 : ℝ) / 2 * (2 * P ^ k) =
          P ^ (k + 1) * Real.log P ^ (1000 : ℝ) := by ring
      linarith
  · have : 8 * P ^ 2 / (P * Real.log P ^ (1000 : ℝ) / 2) * Real.log P ^ (100 : ℝ) / P =
        16 / Real.log P ^ (900 : ℝ) := by
      rw [h1000]; field_simp; ring
    rw [this]

/-- two frequencies, `j ≥ 2`: any `A`, and `|M| ≥ P^j log^1000 P`. -/
theorem norm_Iavg_two_le {P : ℝ} (hP0 : 0 < P) (hP : 4 ≤ Real.log P) {j : ℕ} (hj : 2 ≤ j)
    (hjL : (j : ℝ) ≤ Real.log P ^ (99 : ℝ)) (A : ℝ) {M : ℝ}
    (hM : P ^ j * Real.log P ^ (1000 : ℝ) ≤ |M|) :
    ‖Iavg P (fun t => eC (A / t + M / t ^ j))‖ ≤ 40 / Real.log P ^ (400 : ℝ) := by
  obtain ⟨k, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast (by omega : 1 ≤ k)
  have hP1 := osc_one_lt hP0 hP
  have hL0 : 0 < Real.log P := by linarith
  have hjL' : ((k + 1 : ℕ) : ℝ) ≤ Real.log P ^ (99 : ℝ) := hjL
  have hD1 : 1 ≤ Real.log P ^ (100 : ℝ) := Real.one_le_rpow (by linarith) (by norm_num)
  have hE : 0 < Real.log P ^ (1000 : ℝ) := Real.rpow_pos_of_pos hL0 _
  have hE5 : 0 < Real.log P ^ (500 : ℝ) := Real.rpow_pos_of_pos hL0 _
  have hE4 : 0 < Real.log P ^ (400 : ℝ) := Real.rpow_pos_of_pos hL0 _
  have hD : 0 < Real.log P ^ (100 : ℝ) := Real.rpow_pos_of_pos hL0 _
  have h1000 : Real.log P ^ (1000 : ℝ) = Real.log P ^ (500 : ℝ) * Real.log P ^ (500 : ℝ) := by
    rw [← Real.rpow_add hL0]; norm_num
  have h500 : Real.log P ^ (500 : ℝ) = Real.log P ^ (400 : ℝ) * Real.log P ^ (100 : ℝ) := by
    rw [← Real.rpow_add hL0]; norm_num
  have hδ : 0 ≤ P / Real.log P ^ (100 : ℝ) := by positivity
  have hδP : P / Real.log P ^ (100 : ℝ) ≤ P := div_le_self hP0.le hD1
  have hμ : 0 < Real.log P ^ (500 : ℝ) * Real.log P ^ (500 : ℝ) := by positivity
  have hT : 0 < P * Real.log P ^ (500 : ℝ) := by positivity
  refine (norm_Iavg_le hP0 hP _ (C := 16 * P ^ 2 / (P * Real.log P ^ (500 : ℝ)) +
    4 * (P * Real.log P ^ (500 : ℝ)) /
      (Real.log P ^ (500 : ℝ) * Real.log P ^ (500 : ℝ))) ?_).trans ?_
  · refine osc_cut hP1.le le_rfl (by linarith) (by linarith) k A M _ _ hT hμ ?_
    -- sign of the derivative
    have key : ∀ t ∈ Icc P (P + P / Real.log P ^ (100 : ℝ)),
        Real.log P ^ (500 : ℝ) * Real.log P ^ (500 : ℝ) * t ^ (k + 1) ≤
          ((k : ℝ) + 1) * k * |M| := by
      intro t ht
      have hp := osc_pow_le hP0 hP hjL' ht.1 ht.2
      have h2 : (2 : ℝ) ≤ ((k : ℝ) + 1) * k := by nlinarith
      rw [← h1000]
      have h3 : Real.log P ^ (1000 : ℝ) * t ^ (k + 1) ≤
          Real.log P ^ (1000 : ℝ) * (2 * P ^ (k + 1)) :=
        mul_le_mul_of_nonneg_left hp hE.le
      nlinarith [abs_nonneg M, pow_pos hP0 (k + 1)]
    rcases le_or_gt 0 M with hM0 | hM0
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
      have e : -(((k : ℝ) + 1) * k * M) / t ^ (k + 1) = (((k : ℝ) + 1) * k * -M) / t ^ (k + 1) := by
        ring
      rw [e, le_div_iff₀ (pow_pos ht0 _)]
      linarith
  · have : (16 * P ^ 2 / (P * Real.log P ^ (500 : ℝ)) +
        4 * (P * Real.log P ^ (500 : ℝ)) / (Real.log P ^ (500 : ℝ) * Real.log P ^ (500 : ℝ))) *
          Real.log P ^ (100 : ℝ) / P = 20 / Real.log P ^ (400 : ℝ) := by
      rw [h500]; field_simp; ring
    rw [this]
    exact div_le_div_of_nonneg_right (by norm_num) hE4.le

/-- a small frequency leaves the average near `1`. -/
theorem norm_Iavg_sub_one_le {P : ℝ} (hP0 : 0 < P) (hP : 4 ≤ Real.log P) (K : ℝ) :
    ‖Iavg P (fun t => eC (K / t)) - 1‖ ≤ 7 * |K| / P := by
  have hL0 : 0 < Real.log P := by linarith
  have hD : 0 < Real.log P ^ (100 : ℝ) := Real.rpow_pos_of_pos hL0 _
  have hδ : 0 < P / Real.log P ^ (100 : ℝ) := by positivity
  have hcont : ∀ x ∈ Icc P (P + P / Real.log P ^ (100 : ℝ)), 0 < x := fun x hx => by
    linarith [hx.1]
  have hint : IntervalIntegrable (fun t => eC (K / t)) volume P
      (P + P / Real.log P ^ (100 : ℝ)) := by
    have := osc_integrable 0 K 0 (x := P) (y := P + P / Real.log P ^ (100 : ℝ)) hP0
      (by linarith)
    simpa using this
  have h1 : Iavg P (fun t => eC (K / t)) - 1 =
      ((P / Real.log P ^ (100 : ℝ) : ℝ) : ℂ)⁻¹ *
        ∫ t in P..(P + P / Real.log P ^ (100 : ℝ)), (eC (K / t) - 1) := by
    unfold Iavg
    rw [intervalIntegral.integral_sub hint intervalIntegrable_const,
      intervalIntegral.integral_const]
    have hne : ((P / Real.log P ^ (100 : ℝ) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hδ.ne'
    simp only [add_sub_cancel_left, mul_sub]
    rw [Complex.real_smul, mul_one]
    field_simp
  rw [h1, norm_mul, norm_inv, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hδ]
  have hb := intervalIntegral.norm_integral_le_of_norm_le_const
    (f := fun t => eC (K / t) - 1) (a := P) (b := P + P / Real.log P ^ (100 : ℝ))
    (C := 7 * |K| / P) (by
      intro x hx
      have hx' : P < x := by rw [uIoc_of_le (by linarith)] at hx; exact hx.1
      have hx0 : 0 < x := by linarith
      have h2 : ‖eC (K / x) - 1‖ ≤ 2 * π * |K / x| := by
        have := Real.norm_exp_I_mul_ofReal_sub_one_le (x := 2 * π * (K / x))
        have e : eC (K / x) = Complex.exp (Complex.I * ((2 * π * (K / x) : ℝ) : ℂ)) := by
          rw [eC]; push_cast; ring_nf
        rw [e]
        refine this.trans ?_
        rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * π)]
      have h3 : |K / x| ≤ |K| / P := by
        rw [abs_div, abs_of_pos hx0]
        exact div_le_div_of_nonneg_left (abs_nonneg K) hP0 hx'.le
      have h4 : 2 * π ≤ 7 := by linarith [Real.pi_lt_d2]
      calc ‖eC (K / x) - 1‖ ≤ 2 * π * |K / x| := h2
        _ ≤ 7 * (|K| / P) := by
          apply mul_le_mul h4 h3 (abs_nonneg _) (by norm_num)
        _ = 7 * |K| / P := by ring)
  have hb' : ‖∫ t in P..(P + P / Real.log P ^ (100 : ℝ)), (eC (K / t) - 1)‖ ≤
      7 * |K| / P * (P / Real.log P ^ (100 : ℝ)) := by
    have e : P + P / Real.log P ^ (100 : ℝ) - P = P / Real.log P ^ (100 : ℝ) := by ring
    rw [e, abs_of_pos hδ] at hb
    exact hb
  calc (P / Real.log P ^ (100 : ℝ))⁻¹ *
        ‖∫ t in P..(P + P / Real.log P ^ (100 : ℝ)), (eC (K / t) - 1)‖
      ≤ (P / Real.log P ^ (100 : ℝ))⁻¹ * (7 * |K| / P * (P / Real.log P ^ (100 : ℝ))) :=
        mul_le_mul_of_nonneg_left hb' (by positivity)
    _ = 7 * |K| / P := by field_simp

end Singmaster
end

section
/- Singmaster.MRSTT.Sawtooth -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The truncated Fourier series of the sawtooth

Iwaniec–Kowalski (4.18), used as equation (3.5) of Matomäki–Radziwiłł–Shao–Tao–Teräväinen,
*Singmaster's conjecture in the interior of Pascal's triangle*:
`|1/2 - {x} - ∑_{n ≤ N} sin (2 π n x) / (π n)| ≤ 6 / (1 + N ‖x‖)`
(`abs_sawtooth_sub_sawPartial_le`). The complex form of the partial sum is
`sum_exp_div_eq_sum_sin`.

The proof avoids the convergence of the full series. Put `S_N(t) = ∑_{n ≤ N} sin (2 π n t)/(π n)`
and `g(t) = 1/2 - t - S_N(t)`. The derivative of `g` is `-D_N(t)`, with the Dirichlet kernel
`D_N(t) = sin ((2N+1) π t) / sin (π t)`, and `g (1/2) = 0`. With `a = (2N+1) π`, the two
functions `g(t) - (cos (a t) ∓ 1) / (a sin (π t))` are monotone on `(0, 1/2]`, which gives
`|g(t)| ≤ 2 / (a sin (π t))`. Periodicity and oddness reduce the general case to `(0, 1/2]`.
-/

namespace Singmaster

open Real

/-- The partial sum `∑_{n ≤ N} sin (2 π n t) / (π n)` of the Fourier series of the sawtooth. -/
noncomputable def sawPartial (N : ℕ) (t : ℝ) : ℝ :=
  ∑ n ∈ Finset.Icc 1 N, Real.sin (2 * π * n * t) / (π * n)

/-- The Dirichlet kernel identity `1 + 2 ∑_{n ≤ N} cos (2 n θ) = sin ((2N+1) θ) / sin θ`. -/
theorem dirichlet_kernel (N : ℕ) {θ : ℝ} (h : Real.sin θ ≠ 0) :
    1 + 2 * ∑ n ∈ Finset.Icc 1 N, Real.cos (2 * n * θ) =
      Real.sin ((2 * N + 1) * θ) / Real.sin θ := by
  induction N with
  | zero => simp [div_self h]
  | succ N ih =>
    rw [Finset.sum_Icc_succ_top (by omega), mul_add, ← add_assoc, ih]
    have h1 : (2 * ((N + 1 : ℕ) : ℝ) + 1) * θ = 2 * ((N + 1 : ℕ) : ℝ) * θ + θ := by ring
    have h2 : (2 * (N : ℝ) + 1) * θ = 2 * ((N + 1 : ℕ) : ℝ) * θ - θ := by push_cast; ring
    rw [h1, h2, Real.sin_add, Real.sin_sub]
    field_simp
    ring

theorem hasDerivAt_sawPartial (N : ℕ) (t : ℝ) :
    HasDerivAt (sawPartial N) (2 * ∑ n ∈ Finset.Icc 1 N, Real.cos (2 * π * n * t)) t := by
  have h : ∀ n ∈ Finset.Icc 1 N, HasDerivAt (fun t : ℝ => Real.sin (2 * π * n * t) / (π * n))
      (2 * Real.cos (2 * π * n * t)) t := by
    intro n hn
    have hn0 : (n : ℝ) ≠ 0 := by
      have := (Finset.mem_Icc.1 hn).1
      positivity
    have h1 : HasDerivAt (fun t : ℝ => 2 * π * n * t) (2 * π * n) t := by
      simpa using (hasDerivAt_id t).const_mul (2 * π * n)
    have h2 := (h1.sin).div_const (π * n)
    refine h2.congr_deriv ?_
    field_simp <;> ring
  have := HasDerivAt.fun_sum h
  rw [← Finset.mul_sum] at this
  exact this

theorem hasDerivAt_saw_g (N : ℕ) {t : ℝ} (ht : Real.sin (π * t) ≠ 0) :
    HasDerivAt (fun t : ℝ => 1 / 2 - t - sawPartial N t)
      (-(Real.sin ((2 * N + 1) * π * t) / Real.sin (π * t))) t := by
  have h := ((hasDerivAt_const t (1 / 2 : ℝ)).sub (hasDerivAt_id t)).sub (hasDerivAt_sawPartial N t)
  refine h.congr_deriv ?_
  have heq := dirichlet_kernel N ht
  have e : ∀ n : ℕ, 2 * π * n * t = 2 * n * (π * t) := fun n => by ring
  simp_rw [e]
  rw [show (2 * (N : ℝ) + 1) * π * t = (2 * N + 1) * (π * t) by ring, ← heq]
  ring

/-- The comparison function `g(t) - (cos (a t) + c) / (a sin (π t))`, `a = (2N+1) π`. -/
noncomputable def sawF (N : ℕ) (c t : ℝ) : ℝ :=
  1 / 2 - t - sawPartial N t -
    (Real.cos ((2 * N + 1) * π * t) + c) / ((2 * N + 1) * π * Real.sin (π * t))

theorem hasDerivAt_sawF (N : ℕ) (c : ℝ) {t : ℝ} (ht : Real.sin (π * t) ≠ 0) :
    HasDerivAt (sawF N c) (π * Real.cos (π * t) * (Real.cos ((2 * N + 1) * π * t) + c) /
        ((2 * N + 1) * π * Real.sin (π * t) ^ 2)) t := by
  have hπ : π ≠ 0 := Real.pi_ne_zero
  have ha : (2 * (N : ℝ) + 1) * π ≠ 0 := by positivity
  have h1 : HasDerivAt (fun t : ℝ => (2 * (N : ℝ) + 1) * π * t) ((2 * (N : ℝ) + 1) * π) t := by
    simpa using (hasDerivAt_id t).const_mul ((2 * (N : ℝ) + 1) * π)
  have hc := h1.cos.add_const c
  have h2 : HasDerivAt (fun t : ℝ => (2 * (N : ℝ) + 1) * π * Real.sin (π * t))
      ((2 * (N : ℝ) + 1) * π * (Real.cos (π * t) * π)) t := by
    have := ((hasDerivAt_id t).const_mul π).sin.const_mul ((2 * (N : ℝ) + 1) * π)
    simpa using this
  have hq := hc.div h2 (mul_ne_zero ha ht)
  have h := (hasDerivAt_saw_g N ht).sub hq
  refine h.congr_deriv ?_
  field_simp
  ring

theorem sawF_half (N : ℕ) (c : ℝ) : sawF N c (1 / 2) = -c / ((2 * N + 1) * π) := by
  have h0 : sawPartial N (1 / 2) = 0 := by
    refine Finset.sum_eq_zero fun n _ => ?_
    rw [show 2 * π * (n : ℝ) * (1 / 2) = n * π by ring, Real.sin_nat_mul_pi, zero_div]
  have hc : Real.cos ((2 * N + 1) * π * (1 / 2)) = 0 := by
    rw [show (2 * (N : ℝ) + 1) * π * (1 / 2) = N * π + π / 2 by ring, Real.cos_add_pi_div_two,
      Real.sin_nat_mul_pi, neg_zero]
  have : Real.sin (π * (1 / 2)) = 1 := by
    rw [show π * (1 / 2) = π / 2 by ring, Real.sin_pi_div_two]
  rw [sawF, h0, hc, this]
  ring

theorem sawF_antitoneOn (N : ℕ) {c : ℝ} (hc : c ≤ -1) :
    AntitoneOn (sawF N c) (Set.Ioc 0 (1 / 2)) := by
  have hπ : 0 < π := Real.pi_pos
  have hs : ∀ t : ℝ, t ∈ Set.Ioc (0 : ℝ) (1 / 2) → 0 < Real.sin (π * t) := fun t ht =>
    Real.sin_pos_of_pos_of_lt_pi (by have := ht.1; positivity) (by nlinarith [ht.2])
  refine antitoneOn_of_deriv_nonpos (convex_Ioc 0 (1 / 2)) ?_ ?_ ?_
  · exact fun t ht => (hasDerivAt_sawF N c (hs t ht).ne').continuousAt.continuousWithinAt
  · rw [interior_Ioc]
    exact fun t ht => (hasDerivAt_sawF N c
      (hs t ⟨ht.1, ht.2.le⟩).ne').differentiableAt.differentiableWithinAt
  · rw [interior_Ioc]
    intro t ht
    rw [(hasDerivAt_sawF N c (hs t ⟨ht.1, ht.2.le⟩).ne').deriv]
    have h1 : 0 ≤ Real.cos (π * t) :=
      Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by nlinarith [ht.1]) (by nlinarith [ht.2])
    have h2 := Real.cos_le_one ((2 * N + 1) * π * t)
    have h3 := hs t ⟨ht.1, ht.2.le⟩
    apply div_nonpos_of_nonpos_of_nonneg
    · exact mul_nonpos_of_nonneg_of_nonpos (by positivity) (by linarith)
    · positivity

theorem sawF_monotoneOn (N : ℕ) {c : ℝ} (hc : 1 ≤ c) :
    MonotoneOn (sawF N c) (Set.Ioc 0 (1 / 2)) := by
  have hπ : 0 < π := Real.pi_pos
  have hs : ∀ t : ℝ, t ∈ Set.Ioc (0 : ℝ) (1 / 2) → 0 < Real.sin (π * t) := fun t ht =>
    Real.sin_pos_of_pos_of_lt_pi (by have := ht.1; positivity) (by nlinarith [ht.2])
  refine monotoneOn_of_deriv_nonneg (convex_Ioc 0 (1 / 2)) ?_ ?_ ?_
  · exact fun t ht => (hasDerivAt_sawF N c (hs t ht).ne').continuousAt.continuousWithinAt
  · rw [interior_Ioc]
    exact fun t ht => (hasDerivAt_sawF N c
      (hs t ⟨ht.1, ht.2.le⟩).ne').differentiableAt.differentiableWithinAt
  · rw [interior_Ioc]
    intro t ht
    rw [(hasDerivAt_sawF N c (hs t ⟨ht.1, ht.2.le⟩).ne').deriv]
    have h1 : 0 ≤ Real.cos (π * t) :=
      Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by nlinarith [ht.1]) (by nlinarith [ht.2])
    have h2 := Real.neg_one_le_cos ((2 * N + 1) * π * t)
    have h3 := hs t ⟨ht.1, ht.2.le⟩
    apply div_nonneg
    · exact mul_nonneg (by positivity) (by linarith)
    · positivity

/-- On `(0, 1/2]`, `|1/2 - u - S_N(u)| ≤ 2 / ((2N+1) π sin (π u))`. -/
theorem abs_saw_g_le (N : ℕ) {u : ℝ} (hu0 : 0 < u) (hu1 : u ≤ 1 / 2) :
    |1 / 2 - u - sawPartial N u| ≤ 2 / ((2 * N + 1) * π * Real.sin (π * u)) := by
  have hπ : 0 < π := Real.pi_pos
  have ha : 0 < (2 * (N : ℝ) + 1) * π := by positivity
  have hs : 0 < Real.sin (π * u) :=
    Real.sin_pos_of_pos_of_lt_pi (by positivity) (by nlinarith)
  have hmem : u ∈ Set.Ioc (0 : ℝ) (1 / 2) := ⟨hu0, hu1⟩
  have hmem' : (1 / 2 : ℝ) ∈ Set.Ioc (0 : ℝ) (1 / 2) := ⟨by norm_num, le_rfl⟩
  have h1 := sawF_antitoneOn N (c := -1) le_rfl hmem hmem' hu1
  have h2 := sawF_monotoneOn N (c := 1) le_rfl hmem hmem' hu1
  rw [sawF_half] at h1 h2
  unfold sawF at h1 h2
  have hpos : 0 < (2 * (N : ℝ) + 1) * π * Real.sin (π * u) := mul_pos ha hs
  have hcos1 := Real.cos_le_one ((2 * N + 1) * π * u)
  have hcos2 := Real.neg_one_le_cos ((2 * N + 1) * π * u)
  have e1 : (Real.cos ((2 * N + 1) * π * u) + 1) / ((2 * N + 1) * π * Real.sin (π * u)) ≤
      2 / ((2 * N + 1) * π * Real.sin (π * u)) :=
    div_le_div_of_nonneg_right (by linarith) hpos.le
  have e2 : -(2 / ((2 * N + 1) * π * Real.sin (π * u))) ≤
      (Real.cos ((2 * N + 1) * π * u) + -1) / ((2 * N + 1) * π * Real.sin (π * u)) := by
    rw [← neg_div]
    exact div_le_div_of_nonneg_right (by linarith) hpos.le
  have e3 : 0 < 1 / ((2 * (N : ℝ) + 1) * π) := by positivity
  rw [abs_le]
  constructor
  · have : -(-1 : ℝ) / ((2 * N + 1) * π) = 1 / ((2 * N + 1) * π) := by ring
    linarith
  · have : -(1 : ℝ) / ((2 * N + 1) * π) = -(1 / ((2 * N + 1) * π)) := by ring
    linarith

theorem abs_sawPartial_le (N : ℕ) {u : ℝ} (hu : 0 ≤ u) : |sawPartial N u| ≤ N * (2 * u) := by
  have hπ : 0 < π := Real.pi_pos
  calc |sawPartial N u| ≤ ∑ n ∈ Finset.Icc 1 N, |Real.sin (2 * π * n * u) / (π * n)| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _n ∈ Finset.Icc 1 N, 2 * u := by
        refine Finset.sum_le_sum fun n hn => ?_
        have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast (Finset.mem_Icc.1 hn).1
        have hpn : 0 < π * n := by positivity
        rw [abs_div, abs_of_pos hpn, div_le_iff₀ hpn]
        have := Real.abs_sin_le_abs (x := 2 * π * n * u)
        rw [abs_of_nonneg (show 0 ≤ 2 * π * n * u by positivity)] at this
        nlinarith
    _ = N * (2 * u) := by simp

/-- Bound of `g` on `(0, 1/2]` in the final shape `6 / (1 + N u)`. -/
theorem abs_saw_g_le_six (N : ℕ) {u : ℝ} (hu0 : 0 < u) (hu1 : u ≤ 1 / 2) :
    |1 / 2 - u - sawPartial N u| ≤ 6 / (1 + N * u) := by
  have hπ : 0 < π := Real.pi_pos
  have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have hNu : 0 ≤ (N : ℝ) * u := by positivity
  by_cases h : (N : ℝ) * u < 1
  · have h1 := abs_sawPartial_le N hu0.le
    have h2 : |1 / 2 - u - sawPartial N u| ≤ |1 / 2 - u| + |sawPartial N u| := abs_sub _ _
    have h3 : |1 / 2 - u| ≤ 1 / 2 := by
      rw [abs_le]; constructor <;> linarith
    rw [le_div_iff₀ (by positivity)]
    nlinarith
  · replace h := not_lt.1 h
    refine (abs_saw_g_le N hu0 hu1).trans ?_
    have hs : 2 * u ≤ Real.sin (π * u) := by
      have := Real.mul_le_sin (x := π * u) (by positivity) (by nlinarith)
      have e : 2 / π * (π * u) = 2 * u := by field_simp
      linarith
    have ha : (0 : ℝ) < (2 * N + 1) * π := by positivity
    have h4 : (2 * (N : ℝ) + 1) * π * (2 * u) ≤ (2 * N + 1) * π * Real.sin (π * u) :=
      mul_le_mul_of_nonneg_left hs ha.le
    have h5 : 12 * ((N : ℝ) * u) ≤ (2 * (N : ℝ) + 1) * π * (2 * u) := by
      nlinarith [mul_nonneg hNu (sub_nonneg.2 Real.pi_gt_three.le)]
    have hpos : 0 < (2 * (N : ℝ) + 1) * π * Real.sin (π * u) :=
      mul_pos ha (lt_of_lt_of_le (by positivity) hs)
    rw [div_le_div_iff₀ hpos (by positivity)]
    nlinarith

theorem sawPartial_add_int (N : ℕ) (y : ℝ) (r : ℤ) : sawPartial N (y + r) = sawPartial N y := by
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [show 2 * π * (n : ℝ) * (y + r) = 2 * π * n * y + ((n * r : ℤ) : ℝ) * (2 * π) by
    push_cast; ring, Real.sin_add_int_mul_two_pi]

theorem sawPartial_neg (N : ℕ) (y : ℝ) : sawPartial N (-y) = -sawPartial N y := by
  rw [sawPartial, sawPartial, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [mul_neg, Real.sin_neg, neg_div]

theorem sawPartial_zero (N : ℕ) : sawPartial N 0 = 0 := by simp [sawPartial]

/-- **Truncated Fourier series of the sawtooth** (IK (4.18)):
`|1/2 - {x} - ∑_{n ≤ N} sin (2πnx) / (πn)| ≤ 6 / (1 + N ‖x‖)`, where `‖x‖ = |x - round x|`. -/
theorem abs_sawtooth_sub_sawPartial_le (N : ℕ) (x : ℝ) :
    |(1 / 2 - Int.fract x) - sawPartial N x| ≤ 6 / (1 + N * |x - round x|) := by
  have hyb : |x - round x| ≤ 1 / 2 := abs_sub_round x
  obtain ⟨hyl, hyu⟩ := abs_le.1 hyb
  have hS : sawPartial N x = sawPartial N (x - round x) := by
    have := sawPartial_add_int N (x - round x) (round x)
    rwa [sub_add_cancel] at this
  rw [hS]
  rcases le_or_gt 0 (x - round x) with h0 | h0
  · have hf : Int.fract x = x - round x :=
      Int.fract_eq_iff.2 ⟨h0, by linarith, round x, by ring⟩
    rw [hf, abs_of_nonneg h0]
    rcases h0.eq_or_lt with h | h
    · rw [← h, sawPartial_zero]
      norm_num
    · exact abs_saw_g_le_six N h hyu
  · have hf : Int.fract x = x - round x + 1 :=
      Int.fract_eq_iff.2 ⟨by linarith, by linarith, round x - 1, by push_cast; ring⟩
    rw [hf, abs_of_neg h0]
    have : (1 / 2 - (x - round x + 1)) - sawPartial N (x - round x) =
        -(1 / 2 - -(x - round x) - sawPartial N (-(x - round x))) := by
      rw [sawPartial_neg]; ring
    rw [this, abs_neg]
    exact abs_saw_g_le_six N (neg_pos.2 h0) (by linarith)

/-- Complex form: `∑_{0<|n|≤N} e(nx)/(2πin) = ∑_{n ≤ N} sin(2πnx)/(πn)`. -/
theorem sum_exp_div_eq_sum_sin (x : ℝ) (N : ℕ) :
    ∑ n ∈ Finset.Icc 1 N, (Complex.exp (2 * π * Complex.I * n * x) -
        Complex.exp (-(2 * π * Complex.I * n * x))) / (2 * π * Complex.I * n) =
      ((∑ n ∈ Finset.Icc 1 N, Real.sin (2 * π * n * x) / (π * n) : ℝ) : ℂ) := by
  rw [Complex.ofReal_sum]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn0 : (n : ℂ) ≠ 0 := by
    have := (Finset.mem_Icc.1 hn).1
    exact_mod_cast (by omega : n ≠ 0)
  have hπ : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  push_cast
  have h := Complex.two_sin (2 * π * n * x : ℂ)
  have e1 : (2 * π * Complex.I * n * x : ℂ) = (2 * π * n * x) * Complex.I := by ring
  rw [e1]
  rw [neg_mul] at h
  rw [div_eq_div_iff (by simp [hπ, hn0, Complex.I_ne_zero]) (mul_ne_zero hπ hn0)]
  linear_combination (-(π : ℂ) * Complex.I * n) * h +
    ((π : ℂ) * n * (Complex.exp (2 * π * n * x * Complex.I) -
      Complex.exp (-(2 * π * n * x * Complex.I)))) * Complex.I_sq

end Singmaster
end

section
/- Singmaster.MRSTT.Distance.Fourier -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Fourier averaging lemmas for the distance bound

Abstract averaging lemmas used in Proposition 3.2 of Matomäki–Radziwiłł–Shao–Tao–Teräväinen,
*Singmaster's conjecture in the interior of Pascal's triangle*. They only use bounds for the
exponential sums `avg e(d Z)`.

* `avg_distInd_le`: a Fejér-type majorant bounds the proportion of `p` with `dist(Z p, ℤ)` small.
* `norm_avgC_saw_le`, `norm_avgC_saw_mul_saw_add_le`: averages of the sawtooth `1/2 - {x}` and of
  products of two sawtooths, via the truncated Fourier expansion `sawC`.
-/

namespace Singmaster

open scoped Real

/-- Complex average over a finite set. -/
noncomputable def avgC (W : Finset ℕ) (f : ℕ → ℂ) : ℂ := (W.card : ℂ)⁻¹ * ∑ p ∈ W, f p

/-- The sawtooth `1/2 - {x}`. -/
noncomputable def saw (x : ℝ) : ℝ := 1 / 2 - Int.fract x

/-- Nonzero frequencies `0 < |k| ≤ N0`. -/
noncomputable def freqs (N0 : ℕ) : Finset ℤ := (Finset.Icc (-(N0 : ℤ)) N0).erase 0

/-- Indicator of `dist(x, ℤ) ≤ 1/(6R)`. -/
noncomputable def distInd (R : ℕ) (x : ℝ) : ℝ := if |x - round x| ≤ 1 / (6 * R) then 1 else 0

/-! ### Linearity of `avgC` -/

private theorem avgC_add (W : Finset ℕ) (f g : ℕ → ℂ) :
    avgC W (fun p => f p + g p) = avgC W f + avgC W g := by
  simp [avgC, Finset.sum_add_distrib, mul_add]

private theorem avgC_mul_left (W : Finset ℕ) (c : ℂ) (f : ℕ → ℂ) :
    avgC W (fun p => c * f p) = c * avgC W f := by
  simp only [avgC, ← Finset.mul_sum]; ring

private theorem avgC_sum {ι : Type*} (W : Finset ℕ) (s : Finset ι) (f : ι → ℕ → ℂ) :
    avgC W (fun p => ∑ i ∈ s, f i p) = ∑ i ∈ s, avgC W (f i) := by
  simp only [avgC]
  rw [← Finset.mul_sum, Finset.sum_comm]

private theorem norm_prime_cov_avgC_le (W : Finset ℕ) (f : ℕ → ℂ) (g : ℕ → ℝ)
    (h : ∀ p ∈ W, ‖f p‖ ≤ g p) : ‖avgC W f‖ ≤ (W.card : ℝ)⁻¹ * ∑ p ∈ W, g p := by
  rw [avgC, norm_mul, norm_inv, Complex.norm_natCast]
  exact mul_le_mul_of_nonneg_left ((norm_sum_le _ _).trans (Finset.sum_le_sum h)) (by positivity)

private theorem avg_const (W : Finset ℕ) (hW : W.Nonempty) (c : ℝ) :
    (W.card : ℝ)⁻¹ * ∑ _p ∈ W, c = c := by
  have : (W.card : ℝ) ≠ 0 := by exact_mod_cast hW.card_pos.ne'
  simp [Finset.sum_const]
  field_simp

private theorem avgC_re (W : Finset ℕ) (f : ℕ → ℂ) :
    (avgC W f).re = (W.card : ℝ)⁻¹ * ∑ p ∈ W, (f p).re := by
  rw [avgC, show ((W.card : ℂ)⁻¹) = (((W.card : ℝ)⁻¹ : ℝ) : ℂ) by push_cast; rfl,
    Complex.re_ofReal_mul, Complex.re_sum]

/-! ### The sawtooth and its truncated Fourier series -/

/-- Fourier coefficient `1 / (2 π i k)` of the sawtooth. -/
noncomputable def sawCoef (k : ℤ) : ℂ := 1 / (2 * π * Complex.I * k)

/-- Truncated Fourier series `∑_{0<|k|≤N0} e(k x) / (2π i k)` of the sawtooth. -/
noncomputable def sawC (N0 : ℕ) (x : ℝ) : ℂ := ∑ k ∈ freqs N0, sawCoef k * eC (k * x)

private theorem sum_freqs (N : ℕ) (f : ℤ → ℂ) :
    ∑ k ∈ freqs N, f k = ∑ n ∈ Finset.Icc 1 N, (f n + f (-n)) := by
  induction N with
  | zero => simp [freqs]
  | succ N ih =>
    have h : freqs (N + 1) = insert ((N + 1 : ℕ) : ℤ) (insert (-((N + 1 : ℕ) : ℤ)) (freqs N)) := by
      ext k
      simp only [freqs, Finset.mem_insert, Finset.mem_erase, Finset.mem_Icc]
      push_cast
      omega
    have h1 : ((N + 1 : ℕ) : ℤ) ∉ insert (-((N + 1 : ℕ) : ℤ)) (freqs N) := by
      simp only [freqs, Finset.mem_insert, Finset.mem_erase, Finset.mem_Icc]
      push_cast
      omega
    have h2 : -((N + 1 : ℕ) : ℤ) ∉ freqs N := by
      simp only [freqs, Finset.mem_erase, Finset.mem_Icc]
      push_cast
      omega
    rw [h, Finset.sum_insert h1, Finset.sum_insert h2, ih, Finset.sum_Icc_succ_top (by omega)]
    ring

private theorem sawC_eq (N : ℕ) (x : ℝ) : sawC N x = ((sawPartial N x : ℝ) : ℂ) := by
  rw [sawC, sum_freqs, sawPartial, ← sum_exp_div_eq_sum_sin]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn0 : (n : ℂ) ≠ 0 := by
    have := (Finset.mem_Icc.1 hn).1
    exact_mod_cast (by omega : n ≠ 0)
  have hπ : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  simp only [sawCoef, eC]
  push_cast
  have e1 : (2 * π * Complex.I * (-(n : ℂ) * x) : ℂ) = -(2 * π * Complex.I * n * x) := by ring
  have e2 : (2 * π * Complex.I * ((n : ℂ) * x) : ℂ) = 2 * π * Complex.I * n * x := by ring
  rw [e1, e2]
  field_simp
  ring

private theorem norm_saw_sub_sawC_le (N : ℕ) (x : ℝ) :
    ‖((saw x : ℝ) : ℂ) - sawC N x‖ ≤ 6 / (1 + N * |x - round x|) := by
  rw [sawC_eq, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs]
  exact abs_sawtooth_sub_sawPartial_le N x

private theorem norm_saw_sub_sawC_le_six (N : ℕ) (x : ℝ) :
    ‖((saw x : ℝ) : ℂ) - sawC N x‖ ≤ 6 := by
  refine (norm_saw_sub_sawC_le N x).trans ?_
  have : (0 : ℝ) ≤ N * |x - round x| := by positivity
  exact div_le_self (by norm_num) (by linarith)

private theorem norm_saw_sub_sawC_le_w (R : ℕ) (hR : 1 ≤ R) (x : ℝ) :
    ‖((saw x : ℝ) : ℂ) - sawC (36 * R ^ 2) x‖ ≤ 6 * (distInd R x + 1 / (6 * R)) := by
  have hR' : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have hRpos : (0 : ℝ) < R := by linarith
  refine (norm_saw_sub_sawC_le (36 * R ^ 2) x).trans ?_
  unfold distInd
  split_ifs with hd
  · have h6 : (0 : ℝ) ≤ ((36 * R ^ 2 : ℕ) : ℝ) * |x - round x| := by positivity
    have : 6 / (1 + ((36 * R ^ 2 : ℕ) : ℝ) * |x - round x|) ≤ 6 :=
      div_le_self (by norm_num) (by linarith)
    have : (0 : ℝ) ≤ 1 / (6 * R) := by positivity
    linarith
  · replace hd := not_le.1 hd
    have h1 : 6 * (R : ℝ) ≤ 1 + ((36 * R ^ 2 : ℕ) : ℝ) * |x - round x| := by
      have h2 : 1 < 6 * (R : ℝ) * |x - round x| := by
        rw [div_lt_iff₀ (by positivity)] at hd
        linarith
      push_cast
      nlinarith
    calc 6 / (1 + ((36 * R ^ 2 : ℕ) : ℝ) * |x - round x|) ≤ 6 / (6 * R) :=
          div_le_div_of_nonneg_left (by norm_num) (by positivity) h1
      _ = 6 * (0 + 1 / (6 * R)) := by ring

/-! ### The Fejér majorant -/

/-- `∑_{k,l<R} e((k-l) z) = |∑_{k<R} e(k z)|²`. -/
private noncomputable def fejerT (R : ℕ) (z : ℝ) : ℂ :=
  ∑ k ∈ Finset.range R, ∑ l ∈ Finset.range R, eC ((((k : ℤ) - (l : ℤ) : ℤ) : ℝ) * z)

private theorem fejerT_eq (R : ℕ) (z : ℝ) :
    fejerT R z = ((‖∑ k ∈ Finset.range R, eC (k * z)‖ ^ 2 : ℝ) : ℂ) := by
  have h := Complex.mul_conj' (∑ k ∈ Finset.range R, eC (k * z))
  rw [Complex.ofReal_pow, ← h, map_sum, Finset.sum_mul_sum, fejerT]
  refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
  rw [← eC_sub]
  congr 1
  push_cast
  ring

private theorem re_D_ge (R : ℕ) (hR : 1 ≤ R) (z : ℝ) (hz : |z - round z| ≤ 1 / (6 * R)) :
    (R : ℝ) / 2 ≤ (∑ k ∈ Finset.range R, eC (k * z)).re := by
  have hR' : (1 : ℝ) ≤ R := by exact_mod_cast hR
  rw [Complex.re_sum]
  calc (R : ℝ) / 2 = ∑ _k ∈ Finset.range R, (1 / 2 : ℝ) := by simp; ring
    _ ≤ _ := by
      refine Finset.sum_le_sum fun k hk => ?_
      have hk' : (k : ℝ) ≤ R := by exact_mod_cast (Finset.mem_range.1 hk).le
      have he : eC (k * z) = eC (k * (z - round z)) := by
        rw [← eC_sub_intCast (k * z) (k * round z)]
        congr 1
        push_cast
        ring
      rw [he, kl_eC_re]
      have hθ : |2 * π * (k * (z - round z))| ≤ π / 3 := by
        rw [abs_mul (2 * π), abs_of_nonneg (by positivity : (0 : ℝ) ≤ 2 * π), abs_mul,
          abs_of_nonneg (Nat.cast_nonneg k)]
        have h1 : (k : ℝ) * |z - round z| ≤ R * (1 / (6 * R)) :=
          mul_le_mul hk' hz (abs_nonneg _) (by positivity)
        have h2 : (R : ℝ) * (1 / (6 * R)) = 1 / 6 := by field_simp
        nlinarith [Real.pi_pos]
      rw [← Real.cos_abs, ← Real.cos_pi_div_three]
      exact Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith [Real.pi_pos]) hθ

private theorem distInd_le_fejerT (R : ℕ) (hR : 1 ≤ R) (z : ℝ) :
    distInd R z ≤ 4 / (R : ℝ) ^ 2 * (fejerT R z).re := by
  have hR' : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have hRpos : (0 : ℝ) < R := by linarith
  rw [fejerT_eq, Complex.ofReal_re]
  unfold distInd
  split_ifs with hz
  · have h1 := re_D_ge R hR z hz
    have h2 := (Complex.re_le_norm (∑ k ∈ Finset.range R, eC (k * z)))
    have h3 : (R : ℝ) ^ 2 / 4 ≤ ‖∑ k ∈ Finset.range R, eC (k * z)‖ ^ 2 := by nlinarith
    calc (1 : ℝ) = 4 / (R : ℝ) ^ 2 * ((R : ℝ) ^ 2 / 4) := by field_simp
      _ ≤ _ := by gcongr
  · positivity

/-- Fejér-type bound: if the exponential sums `avg e(d Z)` are `≤ τ` for `0 < |d| < R`, then
`Z` is within `1/(6R)` of an integer with probability `≤ 4/R + 4τ`. -/
theorem avg_distInd_le (W : Finset ℕ) (hW : W.Nonempty) (Z : ℕ → ℝ) (R : ℕ) (hR : 1 ≤ R)
    (τ : ℝ) (hτ0 : 0 ≤ τ)
    (hτ : ∀ d : ℤ, d ≠ 0 → |d| < R → ‖avgC W (fun p => eC (d * Z p))‖ ≤ τ) :
    (W.card : ℝ)⁻¹ * ∑ p ∈ W, distInd R (Z p) ≤ 4 / R + 4 * τ := by
  have hR' : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have hRpos : (0 : ℝ) < R := by linarith
  have hcard : (0 : ℝ) < W.card := by exact_mod_cast hW.card_pos
  have h1 : (W.card : ℝ)⁻¹ * ∑ p ∈ W, distInd R (Z p) ≤
      4 / (R : ℝ) ^ 2 * (avgC W (fun p => fejerT R (Z p))).re := by
    have h0 : (W.card : ℝ)⁻¹ * ∑ p ∈ W, distInd R (Z p) ≤
        (W.card : ℝ)⁻¹ * ∑ p ∈ W, 4 / (R : ℝ) ^ 2 * (fejerT R (Z p)).re :=
      mul_le_mul_of_nonneg_left
        (Finset.sum_le_sum fun p _ => distInd_le_fejerT R hR (Z p)) (by positivity)
    refine h0.trans (le_of_eq ?_)
    rw [avgC_re, ← Finset.mul_sum]
    ring
  have h2 : (avgC W (fun p => fejerT R (Z p))).re ≤ R + R * R * τ := by
    have hA : avgC W (fun p => fejerT R (Z p)) = ∑ k ∈ Finset.range R, ∑ l ∈ Finset.range R,
        avgC W (fun p => eC ((((k : ℤ) - (l : ℤ) : ℤ) : ℝ) * Z p)) := by
      simp only [fejerT]
      rw [avgC_sum]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [avgC_sum]
    rw [hA]
    refine (Complex.re_le_norm _).trans ((norm_sum_le _ _).trans ?_)
    have hb : ∀ k ∈ Finset.range R, ‖∑ l ∈ Finset.range R,
        avgC W (fun p => eC ((((k : ℤ) - (l : ℤ) : ℤ) : ℝ) * Z p))‖ ≤ 1 + R * τ := by
      intro k hk
      refine (norm_sum_le _ _).trans ?_
      calc _ ≤ ∑ l ∈ Finset.range R, ((if k = l then (1 : ℝ) else 0) + τ) := by
            refine Finset.sum_le_sum fun l hl => ?_
            by_cases hkl : k = l
            · subst hkl
              have : ‖avgC W (fun p => eC ((((k : ℤ) - (k : ℤ) : ℤ) : ℝ) * Z p))‖ ≤ 1 := by
                refine (norm_prime_cov_avgC_le W _ (fun _ => 1) fun p _ => ?_).trans
                  (le_of_eq (avg_const W hW 1))
                exact (norm_eC _).le
              simp only [ite_true]; linarith
            · simp only [hkl, ↓reduceIte, zero_add]
              refine hτ _ ?_ ?_
              · omega
              · have := Finset.mem_range.1 hk
                have := Finset.mem_range.1 hl
                rw [abs_lt]; constructor <;> omega
        _ = 1 + R * τ := by
            simp [Finset.sum_add_distrib, Finset.mem_range.1 hk]
    calc _ ≤ ∑ k ∈ Finset.range R, (1 + R * τ) := Finset.sum_le_sum hb
      _ = R + R * R * τ := by simp; ring
  calc _ ≤ _ := h1
    _ ≤ 4 / (R : ℝ) ^ 2 * (R + R * R * τ) := by gcongr
    _ = 4 / R + 4 * τ := by field_simp

/-! ### Averages of the sawtooth -/

private theorem norm_sawCoef_le (k : ℤ) (hk : k ≠ 0) : ‖sawCoef k‖ ≤ 1 := by
  have hk1 : (1 : ℝ) ≤ |(k : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hk
  have hn : ‖(2 * π * Complex.I * k : ℂ)‖ = 2 * π * |(k : ℝ)| := by
    simp [abs_of_pos Real.pi_pos]
  rw [sawCoef, norm_div, norm_one, hn, div_le_one (by positivity)]
  nlinarith [Real.pi_gt_three]

private theorem card_freqs_le (N : ℕ) : (freqs N).card ≤ 2 * N := by
  rw [freqs, Finset.card_erase_of_mem (by simp)]
  simp only [Int.card_Icc]
  omega

private theorem norm_saw_le (x : ℝ) : ‖((saw x : ℝ) : ℂ)‖ ≤ 1 / 2 := by
  rw [Complex.norm_real, Real.norm_eq_abs, saw, abs_le]
  have h0 := Int.fract_nonneg x
  have h1 := Int.fract_lt_one x
  constructor <;> linarith

private theorem norm_sawC_le (N : ℕ) (x : ℝ) : ‖sawC N x‖ ≤ 13 / 2 := by
  have h : sawC N x = ((saw x : ℝ) : ℂ) - (((saw x : ℝ) : ℂ) - sawC N x) := by ring
  rw [h]
  refine (norm_sub_le _ _).trans ?_
  linarith [norm_saw_le x, norm_saw_sub_sawC_le_six N x]

private theorem avgC_sawC (W : Finset ℕ) (N : ℕ) (X : ℕ → ℝ) :
    avgC W (fun p => sawC N (X p)) =
      ∑ k ∈ freqs N, sawCoef k * avgC W (fun p => eC (k * X p)) := by
  simp only [sawC]
  rw [avgC_sum]
  exact Finset.sum_congr rfl fun k _ => avgC_mul_left W _ _

private theorem norm_avgC_sawC_le (W : Finset ℕ) (N : ℕ) (X : ℕ → ℝ) (τ : ℝ) (hτ0 : 0 ≤ τ)
    (hτ : ∀ d ∈ freqs N, ‖avgC W (fun p => eC (d * X p))‖ ≤ τ) :
    ‖avgC W (fun p => sawC N (X p))‖ ≤ 2 * N * τ := by
  rw [avgC_sawC]
  refine (norm_sum_le _ _).trans ?_
  calc _ ≤ ∑ _k ∈ freqs N, τ := by
        refine Finset.sum_le_sum fun k hk => ?_
        rw [norm_mul]
        have hk0 : k ≠ 0 := (Finset.mem_erase.1 hk).1
        calc _ ≤ 1 * τ := mul_le_mul (norm_sawCoef_le k hk0) (hτ k hk) (norm_nonneg _) zero_le_one
          _ = τ := one_mul τ
    _ = (freqs N).card * τ := by simp
    _ ≤ 2 * N * τ := by
        gcongr
        exact_mod_cast card_freqs_le N

private theorem avg_w (W : Finset ℕ) (hW : W.Nonempty) (Z : ℕ → ℝ) (R : ℕ) (m : ℝ) :
    (W.card : ℝ)⁻¹ * ∑ p ∈ W, m * (distInd R (Z p) + 1 / (6 * R)) =
      m * ((W.card : ℝ)⁻¹ * ∑ p ∈ W, distInd R (Z p)) + m * (1 / (6 * R)) := by
  have h := avg_const W hW (m * (1 / (6 * R)))
  simp only [mul_add, Finset.sum_add_distrib, ← Finset.mul_sum, mul_add] at h ⊢
  rw [h]
  ring

private theorem mem_freqs_abs_le (N : ℕ) {k : ℤ} (hk : k ∈ freqs N) : k ≠ 0 ∧ |k| ≤ N := by
  simp only [freqs, Finset.mem_erase, Finset.mem_Icc] at hk
  exact ⟨hk.1, abs_le.2 ⟨hk.2.1, hk.2.2⟩⟩

/-- Expectation of the sawtooth is small. -/
theorem norm_avgC_saw_le (W : Finset ℕ) (hW : W.Nonempty) (X : ℕ → ℝ) (R : ℕ) (hR : 1 ≤ R)
    (τ : ℝ) (hτ0 : 0 ≤ τ)
    (hτ : ∀ d : ℤ, d ≠ 0 → |d| ≤ 36 * (R : ℤ) ^ 2 → ‖avgC W (fun p => eC (d * X p))‖ ≤ τ) :
    ‖avgC W (fun p => ((saw (X p) : ℝ) : ℂ))‖ ≤ (72 * (R : ℝ) ^ 2 + 24) * τ + 25 / R := by
  have hR' : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have hRpos : (0 : ℝ) < R := by linarith
  have hA : ‖avgC W (fun p => sawC (36 * R ^ 2) (X p))‖ ≤ 72 * (R : ℝ) ^ 2 * τ := by
    refine (norm_avgC_sawC_le W (36 * R ^ 2) X τ hτ0 fun d hd => ?_).trans (le_of_eq ?_)
    · obtain ⟨h0, h1⟩ := mem_freqs_abs_le _ hd
      exact hτ d h0 (by exact_mod_cast h1)
    · push_cast; ring
  have hD := avg_distInd_le W hW X R hR τ hτ0 fun d hd hlt => hτ d hd (by nlinarith)
  have hB : ‖avgC W (fun p => ((saw (X p) : ℝ) : ℂ) - sawC (36 * R ^ 2) (X p))‖ ≤
      6 * (4 / R + 4 * τ) + 1 / R := by
    refine (norm_prime_cov_avgC_le W _ (fun p => 6 * (distInd R (X p) + 1 / (6 * R)))
      fun p _ => norm_saw_sub_sawC_le_w R hR (X p)).trans ?_
    rw [avg_w W hW X R 6]
    have : (6 : ℝ) * (1 / (6 * R)) = 1 / R := by field_simp
    nlinarith
  have hsplit : avgC W (fun p => ((saw (X p) : ℝ) : ℂ)) =
      avgC W (fun p => sawC (36 * R ^ 2) (X p)) +
        avgC W (fun p => ((saw (X p) : ℝ) : ℂ) - sawC (36 * R ^ 2) (X p)) := by
    rw [← avgC_add]
    congr 1
    funext p
    ring
  rw [hsplit]
  refine (norm_add_le _ _).trans ?_
  have : (25 : ℝ) / R = 24 / R + 1 / R := by ring
  have h2 : 6 * (4 / (R : ℝ)) = 24 / R := by ring
  nlinarith

private theorem distInd_nonneg (R : ℕ) (x : ℝ) : 0 ≤ distInd R x := by
  unfold distInd
  split_ifs <;> norm_num

private theorem sawCoef_mul {k l : ℤ} (hk : k ≠ 0) (hl : l ≠ 0) :
    sawCoef k * sawCoef l = -((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) := by
  have hk' : (k : ℂ) ≠ 0 := by exact_mod_cast hk
  have hl' : (l : ℂ) ≠ 0 := by exact_mod_cast hl
  have hπ : (π : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 Real.pi_ne_zero
  simp only [sawCoef]
  push_cast
  field_simp
  rw [Complex.I_sq]
  ring

private theorem avgC_sawC_mul (W : Finset ℕ) (N : ℕ) (X Y : ℕ → ℝ) :
    avgC W (fun p => sawC N (X p) * sawC N (Y p)) =
      ∑ k ∈ freqs N, ∑ l ∈ freqs N,
        (sawCoef k * sawCoef l) * avgC W (fun p => eC (k * X p + l * Y p)) := by
  have h : ∀ p, sawC N (X p) * sawC N (Y p) = ∑ k ∈ freqs N, ∑ l ∈ freqs N,
      (sawCoef k * sawCoef l) * eC (k * X p + l * Y p) := by
    intro p
    simp only [sawC]
    rw [Finset.sum_mul_sum]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => ?_
    rw [eC_add]
    ring
  simp only [h]
  rw [avgC_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [avgC_sum]
  exact Finset.sum_congr rfl fun l _ => avgC_mul_left W _ _

/-- Expectation of a product of two sawtooths equals the Fourier double sum, up to `O(1/R + τ)`. -/
theorem norm_avgC_saw_mul_saw_add_le (W : Finset ℕ) (hW : W.Nonempty) (X Y : ℕ → ℝ) (R : ℕ)
    (hR : 1 ≤ R) (τ : ℝ) (hτ0 : 0 ≤ τ)
    (hX : ∀ d : ℤ, d ≠ 0 → |d| < R → ‖avgC W (fun p => eC (d * X p))‖ ≤ τ)
    (hY : ∀ d : ℤ, d ≠ 0 → |d| < R → ‖avgC W (fun p => eC (d * Y p))‖ ≤ τ) :
    ‖avgC W (fun p => ((saw (X p) * saw (Y p) : ℝ) : ℂ)) +
        ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
          ((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
            avgC W (fun p => eC (k * X p + l * Y p))‖ ≤ 300 / R + 400 * τ := by
  have hR' : (1 : ℝ) ≤ R := by exact_mod_cast hR
  have hRpos : (0 : ℝ) < R := by linarith
  set N := 36 * R ^ 2 with hN
  have hDX := avg_distInd_le W hW X R hR τ hτ0 hX
  have hDY := avg_distInd_le W hW Y R hR τ hτ0 hY
  -- pointwise decomposition
  have hpt : ∀ p, (((saw (X p) * saw (Y p) : ℝ)) : ℂ) = sawC N (X p) * sawC N (Y p) +
      (((((saw (X p) : ℝ) : ℂ) - sawC N (X p)) * ((saw (Y p) : ℝ) : ℂ)) +
        sawC N (X p) * (((saw (Y p) : ℝ) : ℂ) - sawC N (Y p))) := by
    intro p
    push_cast
    ring
  have hSS : avgC W (fun p => sawC N (X p) * sawC N (Y p)) =
      -∑ k ∈ freqs N, ∑ l ∈ freqs N, ((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
        avgC W (fun p => eC (k * X p + l * Y p)) := by
    rw [avgC_sawC_mul, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun l hl => ?_
    rw [sawCoef_mul (mem_freqs_abs_le N hk).1 (mem_freqs_abs_le N hl).1]
    ring
  have hrem : ‖avgC W (fun p => (((saw (X p) : ℝ) : ℂ) - sawC N (X p)) *
        ((saw (Y p) : ℝ) : ℂ) + sawC N (X p) * (((saw (Y p) : ℝ) : ℂ) - sawC N (Y p)))‖ ≤
      42 * (4 / R + 4 * τ + 1 / (6 * R)) := by
    refine (norm_prime_cov_avgC_le W _ (fun p => 3 * (distInd R (X p) + 1 / (6 * R)) +
      39 * (distInd R (Y p) + 1 / (6 * R))) fun p _ => ?_).trans ?_
    · refine (norm_add_le _ _).trans ?_
      rw [norm_mul, norm_mul]
      have a1 := norm_saw_sub_sawC_le_w R hR (X p)
      have a2 := norm_saw_le (Y p)
      have a3 := norm_sawC_le N (X p)
      have a4 := norm_saw_sub_sawC_le_w R hR (Y p)
      have n1 := norm_nonneg (((saw (X p) : ℝ) : ℂ) - sawC N (X p))
      have n2 := norm_nonneg (((saw (Y p) : ℝ) : ℂ) - sawC N (Y p))
      have n3 := norm_nonneg (sawC N (X p))
      have n4 := norm_nonneg (((saw (Y p) : ℝ) : ℂ))
      have d0 := distInd_nonneg R (X p)
      have b1 := mul_le_mul a1 a2 n4 (by positivity)
      have b2 := mul_le_mul a3 a4 n2 (by norm_num)
      linarith
    · have e : ∀ f g : ℕ → ℝ, (W.card : ℝ)⁻¹ * ∑ p ∈ W, (f p + g p) =
          (W.card : ℝ)⁻¹ * ∑ p ∈ W, f p + (W.card : ℝ)⁻¹ * ∑ p ∈ W, g p := by
        intro f g; rw [Finset.sum_add_distrib, mul_add]
      rw [e, avg_w W hW X R 3, avg_w W hW Y R 39]
      have : (1 : ℝ) / (6 * R) ≥ 0 := by positivity
      nlinarith
  have hfin : (42 : ℝ) * (4 / R + 4 * τ + 1 / (6 * R)) ≤ 300 / R + 400 * τ := by
    have h1 : (42 : ℝ) * (4 / R + 4 * τ + 1 / (6 * R)) = 175 / R + 168 * τ := by
      field_simp; ring
    have h2 : (175 : ℝ) / R ≤ 300 / R := div_le_div_of_nonneg_right (by norm_num) hRpos.le
    linarith
  have hsplit : avgC W (fun p => ((saw (X p) * saw (Y p) : ℝ) : ℂ)) +
      ∑ k ∈ freqs N, ∑ l ∈ freqs N, ((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
        avgC W (fun p => eC (k * X p + l * Y p)) =
      avgC W (fun p => (((saw (X p) : ℝ) : ℂ) - sawC N (X p)) * ((saw (Y p) : ℝ) : ℂ) +
        sawC N (X p) * (((saw (Y p) : ℝ) : ℂ) - sawC N (Y p))) := by
    simp only [hpt]
    rw [avgC_add, hSS]
    ring
  rw [hsplit]
  exact hrem.trans hfin

end Singmaster
end

section
/- Singmaster.MRSTT.Distance.Covariance -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Covariance estimates (MRSTT Proposition 3.2)

The covariance `cj P j N M` of `{N/p}` and `{M/p^j}` over the primes `p ∈ primeWindow P`, and
the tools for Proposition 3.2:

* `transfer`: `PrimeEquidistribution` (MRSTT (3.7)) at a fixed scale `P` (`TransferOK`);
* `cj_expansion`: the covariance through the truncated Fourier series of the sawtooth (3.5);
* `tauX`, `tauY`, `pair_two`: the exponential sums over the primes that appear in it, compared
  with the integrals over the interval (`Singmaster.MRSTT.Distance.Oscillatory`);
* `cj_two_le`: Proposition 3.2 (i), `|c_j(N, M)| ≪ log^{-2} P` for `j ≥ 2`.
-/

namespace Singmaster

open scoped Real

/-- Real average over a finite set. -/
noncomputable def avgR (W : Finset ℕ) (f : ℕ → ℝ) : ℝ := (W.card : ℝ)⁻¹ * ∑ p ∈ W, f p

/-- Covariance over a finite set. -/
noncomputable def covW (W : Finset ℕ) (f g : ℕ → ℝ) : ℝ :=
  avgR W (fun p => f p * g p) - avgR W f * avgR W g

/-- The covariance `c_j(N, M)` of `{N/p}` and `{M/p^j}` over the primes `p` in `primeWindow P`. -/
noncomputable def cj (P : ℝ) (j : ℕ) (N M : ℝ) : ℝ :=
  covW (primeWindow P) (fun p => Int.fract (N / p)) (fun p => Int.fract (M / (p : ℝ) ^ j))

theorem avgR_const {W : Finset ℕ} (hW : W.Nonempty) (a : ℝ) : avgR W (fun _ => a) = a := by
  have : (W.card : ℝ) ≠ 0 := by exact_mod_cast hW.card_pos.ne'
  simp only [avgR, Finset.sum_const, nsmul_eq_mul]
  field_simp

theorem avgR_sub (W : Finset ℕ) (f g : ℕ → ℝ) :
    avgR W (fun p => f p - g p) = avgR W f - avgR W g := by
  simp only [avgR, Finset.sum_sub_distrib]; ring

theorem avgR_mul_const (W : Finset ℕ) (f : ℕ → ℝ) (a : ℝ) :
    avgR W (fun p => a * f p) = a * avgR W f := by
  simp only [avgR, ← Finset.mul_sum]; ring

theorem avgR_add (W : Finset ℕ) (f g : ℕ → ℝ) :
    avgR W (fun p => f p + g p) = avgR W f + avgR W g := by
  simp only [avgR, Finset.sum_add_distrib]; ring

theorem covW_sub_half {W : Finset ℕ} (hW : W.Nonempty) (f g : ℕ → ℝ) :
    covW W (fun p => 1 / 2 - f p) (fun p => 1 / 2 - g p) = covW W f g := by
  have h1 : avgR W (fun p => 1 / 2 - f p) = 1 / 2 - avgR W f := by
    rw [avgR_sub, avgR_const hW]
  have h2 : avgR W (fun p => 1 / 2 - g p) = 1 / 2 - avgR W g := by
    rw [avgR_sub, avgR_const hW]
  have h3 : avgR W (fun p => (1 / 2 - f p) * (1 / 2 - g p)) =
      1 / 4 - 1 / 2 * avgR W f - 1 / 2 * avgR W g + avgR W (fun p => f p * g p) := by
    have : (fun p => (1 / 2 - f p) * (1 / 2 - g p)) =
        fun p => ((1 / 4 - 1 / 2 * f p) - 1 / 2 * g p) + f p * g p := by
      funext p; ring
    rw [this, avgR_add, avgR_sub, avgR_sub, avgR_const hW, avgR_mul_const, avgR_mul_const]
  rw [covW, covW, h1, h2, h3]; ring

theorem cj_eq (P : ℝ) (hW : (primeWindow P).Nonempty) (j : ℕ) (N M : ℝ) :
    cj P j N M = avgR (primeWindow P) (fun p => saw (N / p) * saw (M / (p : ℝ) ^ j)) -
      avgR (primeWindow P) (fun p => saw (N / p)) *
        avgR (primeWindow P) (fun p => saw (M / (p : ℝ) ^ j)) := by
  rw [cj, ← covW_sub_half hW]
  rfl

theorem ofReal_avgR (W : Finset ℕ) (f : ℕ → ℝ) :
    ((avgR W f : ℝ) : ℂ) = avgC W (fun p => (f p : ℂ)) := by
  simp [avgR, avgC]

theorem norm_avgC_le {W : Finset ℕ} (hW : W.Nonempty) (f : ℕ → ℂ) (B : ℝ)
    (h : ∀ p ∈ W, ‖f p‖ ≤ B) : ‖avgC W f‖ ≤ B := by
  have hc : (0 : ℝ) < W.card := by exact_mod_cast hW.card_pos
  rw [avgC, norm_mul, norm_inv, Complex.norm_natCast]
  have := norm_sum_le W f
  have h2 : ∑ p ∈ W, ‖f p‖ ≤ ∑ p ∈ W, B := Finset.sum_le_sum h
  rw [Finset.sum_const, nsmul_eq_mul] at h2
  calc (W.card : ℝ)⁻¹ * ‖∑ p ∈ W, f p‖ ≤ (W.card : ℝ)⁻¹ * (W.card * B) :=
        mul_le_mul_of_nonneg_left (this.trans h2) (inv_nonneg.2 hc.le)
    _ = B := by field_simp

theorem Iavg_one {P : ℝ} (hP0 : 0 < P) (hL : 0 < Real.log P) :
    Iavg P (fun _ => 1) = 1 := by
  have hpos : 0 < P / Real.log P ^ (100 : ℝ) := by positivity
  rw [Iavg, intervalIntegral.integral_const]
  simp only [add_sub_cancel_left, Complex.real_smul, mul_one]
  rw [inv_mul_cancel₀]
  exact_mod_cast hpos.ne'

/-- Transfer of `PrimeEquidistribution` to `avgC` / `Iavg`, together with nonemptiness of the
window. -/
theorem transfer (hE : PrimeEquidistribution) {η : ℝ} (h0 : 0 < η) (h1 : η < 1) :
    ∃ P₀ : ℝ, Real.exp 4 ≤ P₀ ∧ ∀ P : ℝ, P₀ ≤ P →
      (primeWindow P).Nonempty ∧
      ∀ (N' M' : ℝ) (j : ℕ), 1 ≤ j →
        |N'| ≤ Real.exp (Real.log P ^ (3 / 2 - η)) →
        |M'| ≤ Real.exp (Real.log P ^ (3 / 2 - η)) →
        ‖avgC (primeWindow P) (fun p => eC (N' / p + M' / (p : ℝ) ^ j)) -
          Iavg P (fun t => eC (N' / t + M' / t ^ j))‖ ≤ 1 / Real.log P ^ (99 : ℝ) := by
  obtain ⟨P₁, hP₁⟩ := hE η h0 h1
  refine ⟨max P₁ (Real.exp 4), le_max_right _ _, fun P hP => ?_⟩
  have hPe : Real.exp 4 ≤ P := (le_max_right _ _).trans hP
  have hPP : P₁ ≤ P := (le_max_left _ _).trans hP
  have hP0 : 0 < P := lt_of_lt_of_le (Real.exp_pos 4) hPe
  have hL : 4 ≤ Real.log P := by
    have := Real.log_le_log (Real.exp_pos 4) hPe
    rwa [Real.log_exp] at this
  have hL0 : 0 < Real.log P := by linarith
  have hmain : ∀ (N' M' : ℝ) (j : ℕ), 1 ≤ j →
        |N'| ≤ Real.exp (Real.log P ^ (3 / 2 - η)) →
        |M'| ≤ Real.exp (Real.log P ^ (3 / 2 - η)) →
        ‖avgC (primeWindow P) (fun p => eC (N' / p + M' / (p : ℝ) ^ j)) -
          Iavg P (fun t => eC (N' / t + M' / t ^ j))‖ ≤ 1 / Real.log P ^ (99 : ℝ) :=
    fun N' M' j hj hN hM => hP₁ P N' M' j hPP hj hN hM
  refine ⟨?_, hmain⟩
  by_contra hne
  rw [Finset.not_nonempty_iff_eq_empty] at hne
  have h := hmain 0 0 1 le_rfl (by simp [(Real.exp_pos _).le]) (by simp [(Real.exp_pos _).le])
  have e1 : (fun p : ℕ => eC ((0 : ℝ) / p + 0 / (p : ℝ) ^ 1)) = fun _ => 1 := by
    funext p; simp [eC]
  have e2 : (fun t : ℝ => eC ((0 : ℝ) / t + 0 / t ^ 1)) = fun _ => 1 := by
    funext t; simp [eC]
  rw [e1, e2, Iavg_one hP0 hL0, hne] at h
  have h0' : avgC (∅ : Finset ℕ) (fun _ => (1 : ℂ)) = 0 := by simp [avgC]
  rw [h0', zero_sub, norm_neg, norm_one] at h
  have : (1 : ℝ) < Real.log P ^ (99 : ℝ) := Real.one_lt_rpow (by linarith) (by norm_num)
  rw [le_div_iff₀ (by linarith)] at h
  linarith

theorem abs_saw_le (x : ℝ) : |saw x| ≤ 1 / 2 := by
  have h0 := Int.fract_nonneg x
  have h1 := Int.fract_lt_one x
  rw [saw, abs_le]; constructor <;> linarith

theorem cj_expansion {P : ℝ} (hW : (primeWindow P).Nonempty) (j : ℕ) (N M : ℝ) (R : ℕ)
    (hR : 1 ≤ R) (τ : ℝ) (hτ0 : 0 ≤ τ)
    (hX : ∀ d : ℤ, d ≠ 0 → |d| ≤ 36 * (R : ℤ) ^ 2 →
      ‖avgC (primeWindow P) (fun p => eC (d * (N / p)))‖ ≤ τ)
    (hY : ∀ d : ℤ, d ≠ 0 → |d| ≤ 36 * (R : ℤ) ^ 2 →
      ‖avgC (primeWindow P) (fun p => eC (d * (M / (p : ℝ) ^ j)))‖ ≤ τ) :
    ‖(cj P j N M : ℂ) +
      ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        ((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
          avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ j)))‖ ≤
      300 / R + 400 * τ + ((72 * (R : ℝ) ^ 2 + 24) * τ + 25 / R) / 2 := by
  have hRle : (R : ℤ) ≤ 36 * (R : ℤ) ^ 2 := by nlinarith [(by exact_mod_cast hR : (1 : ℤ) ≤ R)]
  have hX' : ∀ d : ℤ, d ≠ 0 → |d| < R →
      ‖avgC (primeWindow P) (fun p => eC (d * (N / p)))‖ ≤ τ :=
    fun d hd h => hX d hd (by omega)
  have hY' : ∀ d : ℤ, d ≠ 0 → |d| < R →
      ‖avgC (primeWindow P) (fun p => eC (d * (M / (p : ℝ) ^ j)))‖ ≤ τ :=
    fun d hd h => hY d hd (by omega)
  have h1 := norm_avgC_saw_mul_saw_add_le (primeWindow P) hW (fun p => N / p)
    (fun p => M / (p : ℝ) ^ j) R hR τ hτ0 hX' hY'
  have h2 := norm_avgC_saw_le (primeWindow P) hW (fun p => N / p) R hR τ hτ0 hX
  have h3 : ‖avgC (primeWindow P) (fun p => ((saw (M / (p : ℝ) ^ j) : ℝ) : ℂ))‖ ≤ 1 / 2 :=
    norm_avgC_le hW _ _ fun p _ => by
      rw [Complex.norm_real, Real.norm_eq_abs]; exact abs_saw_le _
  have hc : (cj P j N M : ℂ) =
      avgC (primeWindow P) (fun p => ((saw (N / p) * saw (M / (p : ℝ) ^ j) : ℝ) : ℂ)) -
        avgC (primeWindow P) (fun p => ((saw (N / p) : ℝ) : ℂ)) *
          avgC (primeWindow P) (fun p => ((saw (M / (p : ℝ) ^ j) : ℝ) : ℂ)) := by
    rw [cj_eq P hW, Complex.ofReal_sub, Complex.ofReal_mul, ofReal_avgR, ofReal_avgR, ofReal_avgR]
  rw [hc, sub_add_eq_add_sub]
  refine (norm_sub_le _ _).trans ?_
  rw [norm_mul]
  have h4 : ‖avgC (primeWindow P) (fun p => ((saw (N / p) : ℝ) : ℂ))‖ *
      ‖avgC (primeWindow P) (fun p => ((saw (M / (p : ℝ) ^ j) : ℝ) : ℂ))‖ ≤
      ((72 * (R : ℝ) ^ 2 + 24) * τ + 25 / R) * (1 / 2) :=
    mul_le_mul h2 h3 (norm_nonneg _) (by positivity)
  linarith

/-- The consequence of `PrimeEquidistribution` used below, at a fixed `P`. -/
def TransferOK (P η : ℝ) : Prop :=
  ∀ (N' M' : ℝ) (j : ℕ), 1 ≤ j →
    |N'| ≤ Real.exp (Real.log P ^ (3 / 2 - η)) →
    |M'| ≤ Real.exp (Real.log P ^ (3 / 2 - η)) →
    ‖avgC (primeWindow P) (fun p => eC (N' / p + M' / (p : ℝ) ^ j)) -
      Iavg P (fun t => eC (N' / t + M' / t ^ j))‖ ≤ 1 / Real.log P ^ (99 : ℝ)

theorem one_div_rpow_le {L a b : ℝ} (hL : 1 ≤ L) (hab : a ≤ b) :
    1 / L ^ b ≤ 1 / L ^ a := by
  have h0 : 0 < L := by linarith
  exact one_div_le_one_div_of_le (Real.rpow_pos_of_pos h0 a)
    (Real.rpow_le_rpow_of_exponent_le hL hab)

theorem tauX {P η : ℝ} (hT : TransferOK P η) (hP0 : 0 < P) (hL : 4 ≤ Real.log P) {N : ℝ}
    (hN : P * Real.log P ^ (1000 : ℝ) ≤ |N|) {d : ℤ} (hd : d ≠ 0)
    (hB : |(d : ℝ) * N| ≤ Real.exp (Real.log P ^ (3 / 2 - η))) :
    ‖avgC (primeWindow P) (fun p => eC (d * (N / p)))‖ ≤ 17 / Real.log P ^ (99 : ℝ) := by
  have h1 := hT (d * N) 0 1 le_rfl hB (by simp [(Real.exp_pos _).le])
  have e1 : (fun p : ℕ => eC ((d : ℝ) * N / p + 0 / (p : ℝ) ^ 1)) =
      fun p : ℕ => eC ((d : ℝ) * (N / p)) := by
    funext p; simp [mul_div_assoc]
  have e2 : (fun t : ℝ => eC ((d : ℝ) * N / t + 0 / t ^ 1)) =
      fun t : ℝ => eC (((d : ℝ) * N) / t ^ 1) := by
    funext t; simp
  rw [e1, e2] at h1
  have hd1 : (1 : ℝ) ≤ |(d : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hd
  have h2 := norm_Iavg_pow_le hP0 hL (j := 1) le_rfl (by
    rw [Nat.cast_one]; exact Real.one_le_rpow (by linarith) (by norm_num)) (M := d * N) (by
    rw [pow_one, abs_mul]
    calc P * Real.log P ^ (1000 : ℝ) ≤ |N| := hN
      _ = 1 * |N| := (one_mul _).symm
      _ ≤ |(d : ℝ)| * |N| := mul_le_mul_of_nonneg_right hd1 (abs_nonneg _))
  have hL1 : (1 : ℝ) ≤ Real.log P := by linarith
  have h3 : 16 / Real.log P ^ (900 : ℝ) ≤ 16 / Real.log P ^ (99 : ℝ) := by
    have := one_div_rpow_le hL1 (show (99 : ℝ) ≤ 900 by norm_num)
    rw [div_eq_mul_one_div 16, div_eq_mul_one_div 16]
    exact mul_le_mul_of_nonneg_left this (by norm_num)
  calc ‖avgC (primeWindow P) (fun p => eC (d * (N / p)))‖
      ≤ ‖avgC (primeWindow P) (fun p => eC (d * (N / p))) -
          Iavg P (fun t => eC (((d : ℝ) * N) / t ^ 1))‖ +
          ‖Iavg P (fun t => eC (((d : ℝ) * N) / t ^ 1))‖ := norm_le_norm_sub_add _ _
    _ ≤ 1 / Real.log P ^ (99 : ℝ) + 16 / Real.log P ^ (900 : ℝ) := add_le_add h1 h2
    _ ≤ 17 / Real.log P ^ (99 : ℝ) := by
        have : 17 / Real.log P ^ (99 : ℝ) = 1 / Real.log P ^ (99 : ℝ) +
            16 / Real.log P ^ (99 : ℝ) := by ring
        linarith

theorem card_freqs (N0 : ℕ) : (freqs N0).card = 2 * N0 := by
  rw [freqs, Finset.card_erase_of_mem (by simp), Int.card_Icc]
  omega

theorem mem_freqs {N0 : ℕ} {k : ℤ} : k ∈ freqs N0 ↔ k ≠ 0 ∧ |k| ≤ N0 := by
  simp [freqs, abs_le, and_comm, and_assoc]

theorem tiny_poly {L : ℝ} (hL : 100 ≤ L) : L ^ 8 / L ^ (99 : ℝ) ≤ 1 / (10 ^ 12 * L ^ 2) := by
  have h0 : 0 < L := by linarith
  have h1 : L ^ (99 : ℝ) = L ^ 10 * L ^ (89 : ℝ) := by
    rw [show (99 : ℝ) = ((10 : ℕ) : ℝ) + 89 by norm_num, Real.rpow_add h0, Real.rpow_natCast]
  have h2 : (100 : ℝ) ^ 6 ≤ L ^ (89 : ℝ) := by
    calc (100 : ℝ) ^ 6 ≤ L ^ 6 := pow_le_pow_left₀ (by norm_num) hL 6
      _ = L ^ (6 : ℝ) := by rw [show (6 : ℝ) = ((6 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
      _ ≤ L ^ (89 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
  rw [h1, div_le_div_iff₀ (by positivity) (by positivity)]
  have h3 : (10 : ℝ) ^ 12 ≤ L ^ (89 : ℝ) := by norm_num at h2 ⊢; linarith
  have h4 : 0 < L ^ 8 * L ^ 2 := by positivity
  nlinarith [mul_le_mul_of_nonneg_left h3 h4.le]

theorem tauY {P η : ℝ} (hT : TransferOK P η) (hP0 : 0 < P) (hL : 4 ≤ Real.log P) {j : ℕ}
    (hj : 1 ≤ j) (hjL : (j : ℝ) ≤ Real.log P ^ (99 : ℝ)) {M : ℝ}
    (hM : P ^ j * Real.log P ^ (1000 : ℝ) ≤ |M|) {d : ℤ} (hd : d ≠ 0)
    (hB : |(d : ℝ) * M| ≤ Real.exp (Real.log P ^ (3 / 2 - η))) :
    ‖avgC (primeWindow P) (fun p => eC (d * (M / (p : ℝ) ^ j)))‖ ≤
      17 / Real.log P ^ (99 : ℝ) := by
  have h1 := hT 0 (d * M) j hj (by simp [(Real.exp_pos _).le]) hB
  have e1 : (fun p : ℕ => eC ((0 : ℝ) / p + (d : ℝ) * M / (p : ℝ) ^ j)) =
      fun p : ℕ => eC ((d : ℝ) * (M / (p : ℝ) ^ j)) := by
    funext p; simp [mul_div_assoc]
  have e2 : (fun t : ℝ => eC ((0 : ℝ) / t + (d : ℝ) * M / t ^ j)) =
      fun t : ℝ => eC (((d : ℝ) * M) / t ^ j) := by
    funext t; simp
  rw [e1, e2] at h1
  have hd1 : (1 : ℝ) ≤ |(d : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hd
  have h2 := norm_Iavg_pow_le hP0 hL hj hjL (M := d * M) (by
    rw [abs_mul]
    calc P ^ j * Real.log P ^ (1000 : ℝ) ≤ |M| := hM
      _ = 1 * |M| := (one_mul _).symm
      _ ≤ |(d : ℝ)| * |M| := mul_le_mul_of_nonneg_right hd1 (abs_nonneg _))
  have hL1 : (1 : ℝ) ≤ Real.log P := by linarith
  have h3 : 16 / Real.log P ^ (900 : ℝ) ≤ 16 / Real.log P ^ (99 : ℝ) := by
    have := one_div_rpow_le hL1 (show (99 : ℝ) ≤ 900 by norm_num)
    rw [div_eq_mul_one_div 16, div_eq_mul_one_div 16]
    exact mul_le_mul_of_nonneg_left this (by norm_num)
  calc ‖avgC (primeWindow P) (fun p => eC (d * (M / (p : ℝ) ^ j)))‖
      ≤ ‖avgC (primeWindow P) (fun p => eC (d * (M / (p : ℝ) ^ j))) -
          Iavg P (fun t => eC (((d : ℝ) * M) / t ^ j))‖ +
          ‖Iavg P (fun t => eC (((d : ℝ) * M) / t ^ j))‖ := norm_le_norm_sub_add _ _
    _ ≤ 1 / Real.log P ^ (99 : ℝ) + 16 / Real.log P ^ (900 : ℝ) := add_le_add h1 h2
    _ ≤ 17 / Real.log P ^ (99 : ℝ) := by
        have : 17 / Real.log P ^ (99 : ℝ) = 1 / Real.log P ^ (99 : ℝ) +
            16 / Real.log P ^ (99 : ℝ) := by ring
        linarith

theorem pair_two {P η : ℝ} (hT : TransferOK P η) (hP0 : 0 < P) (hL : 4 ≤ Real.log P) {j : ℕ}
    (hj : 2 ≤ j) (hjL : (j : ℝ) ≤ Real.log P ^ (99 : ℝ)) {N M : ℝ}
    (hM : P ^ j * Real.log P ^ (1000 : ℝ) ≤ |M|) {k l : ℤ} (hl : l ≠ 0)
    (hBk : |(k : ℝ) * N| ≤ Real.exp (Real.log P ^ (3 / 2 - η)))
    (hBl : |(l : ℝ) * M| ≤ Real.exp (Real.log P ^ (3 / 2 - η))) :
    ‖avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ j)))‖ ≤
      41 / Real.log P ^ (99 : ℝ) := by
  have h1 := hT (k * N) (l * M) j (by omega) hBk hBl
  have e1 : (fun p : ℕ => eC ((k : ℝ) * N / p + (l : ℝ) * M / (p : ℝ) ^ j)) =
      fun p : ℕ => eC ((k : ℝ) * (N / p) + (l : ℝ) * (M / (p : ℝ) ^ j)) := by
    funext p; simp [mul_div_assoc]
  rw [e1] at h1
  have hl1 : (1 : ℝ) ≤ |(l : ℝ)| := by
    rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hl
  have h2 := norm_Iavg_two_le hP0 hL hj hjL (k * N) (M := l * M) (by
    rw [abs_mul]
    calc P ^ j * Real.log P ^ (1000 : ℝ) ≤ |M| := hM
      _ = 1 * |M| := (one_mul _).symm
      _ ≤ |(l : ℝ)| * |M| := mul_le_mul_of_nonneg_right hl1 (abs_nonneg _))
  have hL1 : (1 : ℝ) ≤ Real.log P := by linarith
  have h3 : 40 / Real.log P ^ (400 : ℝ) ≤ 40 / Real.log P ^ (99 : ℝ) := by
    have := one_div_rpow_le hL1 (show (99 : ℝ) ≤ 400 by norm_num)
    rw [div_eq_mul_one_div 40, div_eq_mul_one_div 40]
    exact mul_le_mul_of_nonneg_left this (by norm_num)
  calc ‖avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ j)))‖
      ≤ ‖avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ j))) -
          Iavg P (fun t => eC (((k : ℝ) * N) / t + ((l : ℝ) * M) / t ^ j))‖ +
          ‖Iavg P (fun t => eC (((k : ℝ) * N) / t + ((l : ℝ) * M) / t ^ j))‖ :=
        norm_le_norm_sub_add _ _
    _ ≤ 1 / Real.log P ^ (99 : ℝ) + 40 / Real.log P ^ (400 : ℝ) := add_le_add h1 h2
    _ ≤ 41 / Real.log P ^ (99 : ℝ) := by
        have : 41 / Real.log P ^ (99 : ℝ) = 1 / Real.log P ^ (99 : ℝ) +
            40 / Real.log P ^ (99 : ℝ) := by ring
        linarith

theorem freq_bound {L η D : ℝ} (hD : 1 ≤ D) {N : ℝ} (hN0 : 0 ≤ N)
    (hN : N ≤ Real.exp (L ^ (3 / 2 - 2 * η)))
    (hf : Real.log D + L ^ (3 / 2 - 2 * η) ≤ L ^ (3 / 2 - η)) {d : ℤ}
    (hd : |(d : ℝ)| ≤ D) : |(d : ℝ) * N| ≤ Real.exp (L ^ (3 / 2 - η)) := by
  rw [abs_mul, abs_of_nonneg hN0]
  calc |(d : ℝ)| * N ≤ D * Real.exp (L ^ (3 / 2 - 2 * η)) :=
        mul_le_mul hd hN hN0 (by linarith)
    _ = Real.exp (Real.log D + L ^ (3 / 2 - 2 * η)) := by
        rw [Real.exp_add, Real.exp_log (by linarith)]
    _ ≤ Real.exp (L ^ (3 / 2 - η)) := Real.exp_le_exp.2 hf

theorem mem_primeWindow {P : ℝ} {p : ℕ} (hp : p ∈ primeWindow P) : P ≤ p ∧ p.Prime := by
  rw [primeWindow, Finset.mem_filter, Finset.mem_Icc] at hp
  exact ⟨Nat.ceil_le.1 hp.1.1, hp.2⟩

theorem avgR_mono {W : Finset ℕ} {f g : ℕ → ℝ} (h : ∀ p ∈ W, f p ≤ g p) :
    avgR W f ≤ avgR W g :=
  mul_le_mul_of_nonneg_left (Finset.sum_le_sum h) (inv_nonneg.2 (Nat.cast_nonneg _))

theorem avgR_nonneg {W : Finset ℕ} {f : ℕ → ℝ} (h : ∀ p ∈ W, 0 ≤ f p) : 0 ≤ avgR W f :=
  mul_nonneg (inv_nonneg.2 (Nat.cast_nonneg _)) (Finset.sum_nonneg h)

theorem avgR_le_of_le {W : Finset ℕ} (hW : W.Nonempty) {f : ℕ → ℝ} {B : ℝ}
    (h : ∀ p ∈ W, f p ≤ B) : avgR W f ≤ B := by
  have := avgR_mono (g := fun _ => B) h
  rwa [avgR_const hW] at this

theorem abs_covW_le {W : Finset ℕ} (hW : W.Nonempty) {f g : ℕ → ℝ} {ε : ℝ}
    (hf : ∀ p ∈ W, 0 ≤ f p ∧ f p ≤ ε) (hg : ∀ p ∈ W, 0 ≤ g p ∧ g p ≤ 1) :
    |covW W f g| ≤ ε := by
  have hε : 0 ≤ ε := by
    obtain ⟨p, hp⟩ := hW
    exact (hf p hp).1.trans (hf p hp).2
  have hg0 : 0 ≤ avgR W g := avgR_nonneg fun p hp => (hg p hp).1
  have hg1 : avgR W g ≤ 1 := avgR_le_of_le hW fun p hp => (hg p hp).2
  have hf0 : 0 ≤ avgR W f := avgR_nonneg fun p hp => (hf p hp).1
  have hf1 : avgR W f ≤ ε := avgR_le_of_le hW fun p hp => (hf p hp).2
  have h1 : 0 ≤ avgR W (fun p => f p * g p) := avgR_nonneg fun p hp =>
    mul_nonneg (hf p hp).1 (hg p hp).1
  have h2 : avgR W (fun p => f p * g p) ≤ ε * avgR W g := by
    have := avgR_mono (W := W) (f := fun p => f p * g p) (g := fun p => ε * g p) fun p hp =>
      mul_le_mul_of_nonneg_right (hf p hp).2 (hg p hp).1
    rwa [avgR_mul_const] at this
  have h3 : avgR W f * avgR W g ≤ ε * avgR W g := mul_le_mul_of_nonneg_right hf1 hg0
  have h4 : 0 ≤ avgR W f * avgR W g := mul_nonneg hf0 hg0
  have h5 : ε * avgR W g ≤ ε := by nlinarith
  rw [covW, abs_le]; constructor <;> nlinarith

theorem covW_comm (W : Finset ℕ) (f g : ℕ → ℝ) : covW W f g = covW W g f := by
  simp only [covW, mul_comm]

theorem fract_div_le {x : ℝ} {ε : ℝ} (hx0 : 0 ≤ x) (hx : x ≤ ε) (hε : ε < 1) :
    0 ≤ Int.fract x ∧ Int.fract x ≤ ε := by
  have : Int.fract x = x := Int.fract_eq_self.2 ⟨hx0, by linarith⟩
  rw [this]; exact ⟨hx0, hx⟩

theorem cj_small_left {P : ℝ} (hW : (primeWindow P).Nonempty) (hP0 : 0 < P)
    (hL : 4 ≤ Real.log P) (j : ℕ) {N : ℝ} (hN0 : 0 ≤ N)
    (hN : N ≤ P / Real.log P ^ (1000 : ℝ)) (M : ℝ) :
    |cj P j N M| ≤ 1 / Real.log P ^ (1000 : ℝ) := by
  have hLp : 1 < Real.log P ^ (1000 : ℝ) := Real.one_lt_rpow (by linarith) (by norm_num)
  have hlt : 1 / Real.log P ^ (1000 : ℝ) < 1 := by
    rw [div_lt_one (by linarith)]; exact hLp
  refine abs_covW_le hW (fun p hp => ?_) (fun p hp => ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩)
  obtain ⟨hpP, -⟩ := mem_primeWindow hp
  have hpp : 0 < (p : ℝ) := lt_of_lt_of_le hP0 hpP
  apply fract_div_le (div_nonneg hN0 hpp.le) _ hlt
  calc N / p ≤ N / P := div_le_div_of_nonneg_left hN0 hP0 hpP
    _ ≤ P / Real.log P ^ (1000 : ℝ) / P := div_le_div_of_nonneg_right hN hP0.le
    _ = 1 / Real.log P ^ (1000 : ℝ) := by field_simp

theorem cj_small_right {P : ℝ} (hW : (primeWindow P).Nonempty) (hP0 : 0 < P)
    (hL : 4 ≤ Real.log P) (j : ℕ) (N : ℝ) {M : ℝ} (hM0 : 0 ≤ M)
    (hM : M ≤ P ^ j / Real.log P ^ (1000 : ℝ)) :
    |cj P j N M| ≤ 1 / Real.log P ^ (1000 : ℝ) := by
  have hLp : 1 < Real.log P ^ (1000 : ℝ) := Real.one_lt_rpow (by linarith) (by norm_num)
  have hlt : 1 / Real.log P ^ (1000 : ℝ) < 1 := by
    rw [div_lt_one (by linarith)]; exact hLp
  have : cj P j N M = covW (primeWindow P) (fun p => Int.fract (M / (p : ℝ) ^ j))
      (fun p => Int.fract (N / p)) := covW_comm _ _ _
  rw [this]
  refine abs_covW_le hW (fun p hp => ?_) (fun p hp => ⟨Int.fract_nonneg _, (Int.fract_lt_one _).le⟩)
  obtain ⟨hpP, -⟩ := mem_primeWindow hp
  have hpp : 0 < (p : ℝ) := lt_of_lt_of_le hP0 hpP
  have hpj : P ^ j ≤ (p : ℝ) ^ j := pow_le_pow_left₀ hP0.le hpP j
  have hPj : 0 < P ^ j := pow_pos hP0 j
  apply fract_div_le (div_nonneg hM0 (pow_pos hpp j).le) _ hlt
  calc M / (p : ℝ) ^ j ≤ M / P ^ j := div_le_div_of_nonneg_left hM0 hPj hpj
    _ ≤ P ^ j / Real.log P ^ (1000 : ℝ) / P ^ j := div_le_div_of_nonneg_right hM hPj.le
    _ = 1 / Real.log P ^ (1000 : ℝ) := by field_simp

theorem abs_coeff_le {k l : ℤ} (hk : k ≠ 0) (hl : l ≠ 0) :
    ‖((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ)‖ ≤ 1 := by
  rw [Complex.norm_real, Real.norm_eq_abs, abs_div, abs_one, div_le_one (by positivity)]
  have hk1 : (1 : ℝ) ≤ |(k : ℝ)| := by rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hk
  have hl1 : (1 : ℝ) ≤ |(l : ℝ)| := by rw [← Int.cast_abs]; exact_mod_cast Int.one_le_abs hl
  rw [abs_mul, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 4 * π ^ 2)]
  have : (1 : ℝ) ≤ π ^ 2 := by nlinarith [Real.pi_gt_three]
  nlinarith [mul_le_mul hk1 hl1 zero_le_one (by linarith)]

theorem small_le {L : ℝ} (hL : 1 ≤ L) : 1 / L ^ (1000 : ℝ) ≤ 400 / L ^ 2 := by
  have h := one_div_rpow_le hL (show (2 : ℝ) ≤ 1000 by norm_num)
  have h2 : L ^ (2 : ℝ) = L ^ 2 := by
    rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
  rw [h2] at h
  have : 0 ≤ 1 / L ^ 2 := by positivity
  calc 1 / L ^ (1000 : ℝ) ≤ 1 / L ^ 2 := h
    _ ≤ 400 / L ^ 2 := by
        rw [div_le_div_iff_of_pos_right (by positivity)]; norm_num

theorem cj_two_le {P η : ℝ} (hT : TransferOK P η) (hW : (primeWindow P).Nonempty)
    (hP0 : 0 < P) (hL : 100 ≤ Real.log P)
    (hf : Real.log (36 * (⌈Real.log P ^ 2⌉₊ : ℝ) ^ 2) + Real.log P ^ (3 / 2 - 2 * η) ≤
      Real.log P ^ (3 / 2 - η))
    {j : ℕ} (hj : 2 ≤ j) (hjL : (j : ℝ) ≤ Real.log P ^ (99 : ℝ)) {N M : ℝ}
    (hN0 : 0 ≤ N) (hM0 : 0 ≤ M)
    (hN : N ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)))
    (hM : M ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)))
    (hNd : N ≤ P / Real.log P ^ (1000 : ℝ) ∨ P * Real.log P ^ (1000 : ℝ) ≤ N)
    (hMd : M ≤ P ^ j / Real.log P ^ (1000 : ℝ) ∨ P ^ j * Real.log P ^ (1000 : ℝ) ≤ M) :
    |cj P j N M| ≤ 400 / Real.log P ^ 2 := by
  set L := Real.log P with hLdef
  have hL1 : (1 : ℝ) ≤ L := by linarith
  have hL4 : (4 : ℝ) ≤ L := by linarith
  rcases hNd with hNs | hNl
  · exact (cj_small_left hW hP0 hL4 j hN0 hNs M).trans (small_le hL1)
  rcases hMd with hMs | hMl
  · exact (cj_small_right hW hP0 hL4 j N hM0 hMs).trans (small_le hL1)
  set R : ℕ := ⌈L ^ 2⌉₊ with hRdef
  have hL2 : (1 : ℝ) ≤ L ^ 2 := one_le_pow₀ hL1
  have hRge : L ^ 2 ≤ (R : ℝ) := Nat.le_ceil _
  have hRle : (R : ℝ) ≤ 2 * L ^ 2 := by
    have := Nat.ceil_lt_add_one (show 0 ≤ L ^ 2 by positivity)
    linarith
  have hR1 : 1 ≤ R := by
    have : (1 : ℝ) ≤ R := hL2.trans hRge
    exact_mod_cast this
  have hRpos : (0 : ℝ) < R := by linarith
  have hD1 : (1 : ℝ) ≤ 36 * (R : ℝ) ^ 2 := by nlinarith
  have hcast : ∀ d : ℤ, |d| ≤ 36 * (R : ℤ) ^ 2 → |(d : ℝ)| ≤ 36 * (R : ℝ) ^ 2 := by
    intro d hd
    have : ((|d| : ℤ) : ℝ) ≤ ((36 * (R : ℤ) ^ 2 : ℤ) : ℝ) := by exact_mod_cast hd
    simpa [Int.cast_abs] using this
  have hNabs : P * L ^ (1000 : ℝ) ≤ |N| := by rwa [abs_of_nonneg hN0]
  have hMabs : P ^ j * L ^ (1000 : ℝ) ≤ |M| := by rwa [abs_of_nonneg hM0]
  have hX : ∀ d : ℤ, d ≠ 0 → |d| ≤ 36 * (R : ℤ) ^ 2 →
      ‖avgC (primeWindow P) (fun p => eC (d * (N / p)))‖ ≤ 17 / L ^ (99 : ℝ) :=
    fun d hd hdb => tauX hT hP0 hL4 hNabs hd (freq_bound hD1 hN0 hN hf (hcast d hdb))
  have hY : ∀ d : ℤ, d ≠ 0 → |d| ≤ 36 * (R : ℤ) ^ 2 →
      ‖avgC (primeWindow P) (fun p => eC (d * (M / (p : ℝ) ^ j)))‖ ≤ 17 / L ^ (99 : ℝ) :=
    fun d hd hdb => tauY hT hP0 hL4 (by omega) hjL hMabs hd
      (freq_bound hD1 hM0 hM hf (hcast d hdb))
  have hexp := cj_expansion hW j N M R hR1 (17 / L ^ (99 : ℝ)) (by positivity) hX hY
  -- the double sum
  have hsum : ‖∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        ((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
          avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ j)))‖ ≤
      ((2 * (36 * (R : ℝ) ^ 2)) ^ 2) * (41 / L ^ (99 : ℝ)) := by
    have hterm : ∀ k ∈ freqs (36 * R ^ 2), ∀ l ∈ freqs (36 * R ^ 2),
        ‖((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
          avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ j)))‖ ≤
          41 / L ^ (99 : ℝ) := by
      intro k hk l hl
      obtain ⟨hk0, hkb⟩ := mem_freqs.1 hk
      obtain ⟨hl0, hlb⟩ := mem_freqs.1 hl
      have hkb' : |k| ≤ 36 * (R : ℤ) ^ 2 := by exact_mod_cast hkb
      have hlb' : |l| ≤ 36 * (R : ℤ) ^ 2 := by exact_mod_cast hlb
      rw [norm_mul]
      calc ‖((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ)‖ * _ ≤ 1 * (41 / L ^ (99 : ℝ)) :=
            mul_le_mul (abs_coeff_le hk0 hl0)
              (pair_two hT hP0 hL4 hj hjL hMabs hl0 (freq_bound hD1 hN0 hN hf (hcast k hkb'))
                (freq_bound hD1 hM0 hM hf (hcast l hlb'))) (norm_nonneg _) zero_le_one
        _ = _ := one_mul _
    calc _ ≤ ∑ k ∈ freqs (36 * R ^ 2), ‖∑ l ∈ freqs (36 * R ^ 2),
          ((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
            avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ j)))‖ :=
          norm_sum_le _ _
      _ ≤ ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2), (41 / L ^ (99 : ℝ)) :=
          Finset.sum_le_sum fun k hk =>
            (norm_sum_le _ _).trans (Finset.sum_le_sum fun l hl => hterm k hk l hl)
      _ = ((2 * (36 * (R : ℝ) ^ 2)) ^ 2) * (41 / L ^ (99 : ℝ)) := by
          simp only [Finset.sum_const, card_freqs, nsmul_eq_mul]
          push_cast; ring
  have hcj : |cj P j N M| ≤
      ‖(cj P j N M : ℂ) + ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        ((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
          avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ j)))‖ +
      ‖∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        ((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
          avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ j)))‖ := by
    rw [← Real.norm_eq_abs, ← Complex.norm_real]
    exact norm_le_add_norm_add _ _
  -- arithmetic
  set u : ℝ := 1 / L ^ (99 : ℝ) with hu
  have hu0 : 0 ≤ u := by positivity
  have hw : L ^ 8 * u ≤ 1 / L ^ 2 / 10 ^ 12 := by
    have := tiny_poly (show 100 ≤ L from hL)
    rw [hu, ← div_eq_mul_one_div]
    calc L ^ 8 / L ^ (99 : ℝ) ≤ 1 / (10 ^ 12 * L ^ 2) := this
      _ = 1 / L ^ 2 / 10 ^ 12 := by field_simp
  have hinvR : 1 / (R : ℝ) ≤ 1 / L ^ 2 := one_div_le_one_div_of_le (by positivity) hRge
  have hs : (R : ℝ) ^ 2 ≤ 4 * L ^ 4 := by nlinarith
  have hs2 : ((R : ℝ) ^ 2) ^ 2 ≤ 16 * L ^ 8 := by
    have : ((R : ℝ) ^ 2) ^ 2 ≤ (4 * L ^ 4) ^ 2 := pow_le_pow_left₀ (by positivity) hs 2
    nlinarith
  have hL8 : (1 : ℝ) ≤ L ^ 8 := one_le_pow₀ hL1
  have hL48 : L ^ 4 ≤ L ^ 8 := pow_le_pow_right₀ hL1 (by norm_num)
  have f1 : u ≤ L ^ 8 * u := by
    have := mul_le_mul_of_nonneg_right hL8 hu0
    linarith
  have f2 : (R : ℝ) ^ 2 * u ≤ 4 * (L ^ 8 * u) := by
    have h1 := mul_le_mul_of_nonneg_right hs hu0
    have h2 := mul_le_mul_of_nonneg_right hL48 hu0
    linarith
  have f3 : ((R : ℝ) ^ 2) ^ 2 * u ≤ 16 * (L ^ 8 * u) := by
    have := mul_le_mul_of_nonneg_right hs2 hu0
    linarith
  have hv : 0 ≤ 1 / L ^ 2 := by positivity
  have e17 : 17 / L ^ (99 : ℝ) = 17 * u := by rw [hu]; ring
  have e41 : 41 / L ^ (99 : ℝ) = 41 * u := by rw [hu]; ring
  rw [e17] at hexp
  rw [e41] at hsum
  have e300 : 300 / (R : ℝ) = 300 * (1 / R) := by ring
  have e25 : 25 / (R : ℝ) = 25 * (1 / R) := by ring
  rw [e300, e25] at hexp
  have e400 : 400 / L ^ 2 = 400 * (1 / L ^ 2) := by ring
  rw [e400]
  have hexpand : (2 * (36 * (R : ℝ) ^ 2)) ^ 2 * (41 * u) = 5184 * 41 * (((R : ℝ) ^ 2) ^ 2 * u) := by
    ring
  rw [hexpand] at hsum
  have : (72 * (R : ℝ) ^ 2 + 24) * (17 * u) = 72 * 17 * ((R : ℝ) ^ 2 * u) + 24 * 17 * u := by ring
  nlinarith [mul_le_mul_of_nonneg_left hinvR (show (0 : ℝ) ≤ 300 by norm_num),
    mul_le_mul_of_nonneg_left hinvR (show (0 : ℝ) ≤ 25 by norm_num)]

end Singmaster
end

section
/- Singmaster.MRSTT.Distance.IndexSets -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Index-set lemmas for Proposition 3.2 (iii), (iv) of MRSTT

If `|k N + l M| ≤ e` with `k, l` nonzero frequencies of size at most `N0`, then `(k, l)` is
`g (a', -b')` with `a', b'` coprime and `|a' N - b' M| ≤ e`. If a coprime pair `(a, b)` is matched
(`|a N - b M| ≤ e`), all such `(k, l)` are the multiples `κ (a, -b)`.
-/

namespace Singmaster

private lemma mem_freqs' {N0 : ℕ} {k : ℤ} : k ∈ freqs N0 ↔ k ≠ 0 ∧ |k| ≤ N0 := by
  rw [freqs, Finset.mem_erase, Finset.mem_Icc, abs_le]

/-- Removing the gcd from a pair of positive naturals. -/
private lemma idx_core_nat {N M e : ℝ} {N0 : ℕ} {p q : ℕ} (hp : 1 ≤ p) (hq : 1 ≤ q)
    (hpN : p ≤ N0) (hqN : q ≤ N0) (hs : |(p : ℝ) * N - q * M| ≤ e) :
    ∃ a' b' d : ℕ, 1 ≤ a' ∧ 1 ≤ b' ∧ 1 ≤ d ∧ a' ≤ N0 ∧ b' ≤ N0 ∧ Nat.Coprime a' b' ∧
      p = a' * d ∧ q = b' * d ∧ |(a' : ℝ) * N - b' * M| ≤ e := by
  obtain ⟨a', b', hc, hpa, hqb⟩ := Nat.exists_coprime p q
  have hd : 0 < p.gcd q := Nat.gcd_pos_of_pos_left _ hp
  set d := p.gcd q
  have ha' : 1 ≤ a' := by
    rcases Nat.eq_zero_or_pos a' with h | h
    · rw [h] at hpa; omega
    · exact h
  have hb' : 1 ≤ b' := by
    rcases Nat.eq_zero_or_pos b' with h | h
    · rw [h] at hqb; omega
    · exact h
  refine ⟨a', b', d, ha', hb', hd, ?_, ?_, hc, hpa, hqb, ?_⟩
  · calc a' ≤ a' * d := Nat.le_mul_of_pos_right _ hd
      _ = p := hpa.symm
      _ ≤ N0 := hpN
  · calc b' ≤ b' * d := Nat.le_mul_of_pos_right _ hd
      _ = q := hqb.symm
      _ ≤ N0 := hqN
  · have h1 : (p : ℝ) * N - q * M = ((a' : ℝ) * N - b' * M) * d := by
      rw [hpa, hqb]; push_cast; ring
    rw [h1, abs_mul] at hs
    have hd1 : (1 : ℝ) ≤ |(d : ℝ)| := by
      rw [abs_of_nonneg (Nat.cast_nonneg _)]; exact_mod_cast hd
    calc |(a' : ℝ) * N - b' * M| ≤ |(a' : ℝ) * N - b' * M| * |(d : ℝ)| :=
          le_mul_of_one_le_right (abs_nonneg _) hd1
      _ ≤ e := hs

/-- A nonzero pair with `|k N + l M| ≤ e` is a multiple of a coprime matched pair. -/
private lemma idx_core_int {N M e Λ : ℝ} {N0 : ℕ} (he : 0 < e) (heΛ : e < Λ)
    (hN : Λ ≤ N) (hM : Λ ≤ M) {k l : ℤ} (hk : k ≠ 0) (hl : l ≠ 0)
    (hkN : |k| ≤ N0) (hlN : |l| ≤ N0) (hs : |(k : ℝ) * N + l * M| ≤ e) :
    ∃ a' b' : ℕ, 1 ≤ a' ∧ 1 ≤ b' ∧ a' ≤ N0 ∧ b' ≤ N0 ∧ Nat.Coprime a' b' ∧
      |(a' : ℝ) * N - b' * M| ≤ e ∧ ∃ g : ℤ, k = g * a' ∧ l = -(g * b') := by
  have hN0 : 0 < N := by linarith
  have hM0 : 0 < M := by linarith
  rcases lt_or_gt_of_ne hk with hk0 | hk0 <;> rcases lt_or_gt_of_ne hl with hl0 | hl0
  · -- both negative
    exfalso
    have h1 : (k : ℝ) ≤ -1 := by exact_mod_cast (by omega : k ≤ -1)
    have h2 : (l : ℝ) ≤ -1 := by exact_mod_cast (by omega : l ≤ -1)
    have h3 : (k : ℝ) * N + l * M ≤ -N := by nlinarith
    have := neg_abs_le ((k : ℝ) * N + l * M)
    have := abs_le.1 hs
    linarith [this.1]
  · -- k < 0 < l
    obtain ⟨p, hp⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.2 hk0.le)
    obtain ⟨q, hq⟩ := Int.eq_ofNat_of_zero_le hl0.le
    have hp1 : 1 ≤ p := by omega
    have hq1 : 1 ≤ q := by omega
    have hpN : p ≤ N0 := by
      rw [abs_of_neg hk0] at hkN; omega
    have hqN : q ≤ N0 := by
      rw [abs_of_pos hl0] at hlN; omega
    have hkp : (k : ℝ) = -p := by
      have : k = -(p : ℤ) := by omega
      rw [this]; push_cast; ring
    have hlq : (l : ℝ) = q := by exact_mod_cast hq
    have hs' : |(p : ℝ) * N - q * M| ≤ e := by
      rw [hkp, hlq] at hs
      rw [← abs_neg]
      convert hs using 2
      ring
    obtain ⟨a', b', d, ha', hb', hd, ha'N, hb'N, hc, hpa, hqb, hab⟩ :=
      idx_core_nat (N := N) (M := M) hp1 hq1 hpN hqN hs'
    refine ⟨a', b', ha', hb', ha'N, hb'N, hc, hab, -(d : ℤ), ?_, ?_⟩
    · have : k = -(p : ℤ) := by omega
      rw [this, hpa]; push_cast; ring
    · rw [show l = (q : ℤ) by omega, hqb]; push_cast; ring
  · -- k > 0 > l
    obtain ⟨p, hp⟩ := Int.eq_ofNat_of_zero_le hk0.le
    obtain ⟨q, hq⟩ := Int.eq_ofNat_of_zero_le (neg_nonneg.2 hl0.le)
    have hp1 : 1 ≤ p := by omega
    have hq1 : 1 ≤ q := by omega
    have hpN : p ≤ N0 := by
      rw [abs_of_pos hk0] at hkN; omega
    have hqN : q ≤ N0 := by
      rw [abs_of_neg hl0] at hlN; omega
    have hkp : (k : ℝ) = p := by exact_mod_cast hp
    have hlq : (l : ℝ) = -q := by
      have : l = -(q : ℤ) := by omega
      rw [this]; push_cast; ring
    have hs' : |(p : ℝ) * N - q * M| ≤ e := by
      rw [hkp, hlq] at hs
      convert hs using 2
      ring
    obtain ⟨a', b', d, ha', hb', hd, ha'N, hb'N, hc, hpa, hqb, hab⟩ :=
      idx_core_nat (N := N) (M := M) hp1 hq1 hpN hqN hs'
    refine ⟨a', b', ha', hb', ha'N, hb'N, hc, hab, (d : ℤ), ?_, ?_⟩
    · rw [show k = (p : ℤ) by omega, hpa]; push_cast; ring
    · have : l = -(q : ℤ) := by omega
      rw [this, hqb]; push_cast; ring
  · -- both positive
    exfalso
    have h1 : (1 : ℝ) ≤ k := by exact_mod_cast (by omega : 1 ≤ k)
    have h2 : (1 : ℝ) ≤ l := by exact_mod_cast (by omega : 1 ≤ l)
    have h3 : N ≤ (k : ℝ) * N + l * M := by nlinarith
    have := (abs_le.1 hs).2
    linarith

/-- (iv): no coprime proportionality ⇒ no pair `(k,l)` of nonzero frequencies with `kN + lM ≈ 0`. -/
theorem qset_eq_empty {N M e Λ B : ℝ} {N0 : ℕ} (he : 0 < e) (heΛ : e < Λ)
    (hB : (N0 : ℝ) ≤ B) (_hΛ : 2 * B * e < Λ) (hN : Λ ≤ N) (hM : Λ ≤ M)
    (hno : ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ B → (b : ℝ) ≤ B → Nat.Coprime a b →
      e < |(a : ℝ) * N - b * M|) :
    (freqs N0 ×ˢ freqs N0).filter (fun kl : ℤ × ℤ => |(kl.1 : ℝ) * N + kl.2 * M| ≤ e) = ∅ := by
  rw [Finset.filter_eq_empty_iff]
  rintro ⟨k, l⟩ hkl hle
  rw [Finset.mem_product, mem_freqs', mem_freqs'] at hkl
  obtain ⟨a', b', ha', hb', ha'N, hb'N, hc, hab, g, -, -⟩ :=
    idx_core_int (N := N) (M := M) he heΛ hN hM hkl.1.1 hkl.2.1 hkl.1.2 hkl.2.2 hle
  have h1 : (a' : ℝ) ≤ B := le_trans (by exact_mod_cast ha'N) hB
  have h2 : (b' : ℝ) ≤ B := le_trans (by exact_mod_cast hb'N) hB
  exact absurd hab (not_le.2 (hno a' b' ha' hb' h1 h2 hc))

/-- Uniqueness of the coprime representation. -/
private lemma idx_coprime_unique {a b a' b' : ℕ} (ha : 1 ≤ a) (hab : Nat.Coprime a b)
    (hab' : Nat.Coprime a' b') (h : a * b' = a' * b) : a = a' ∧ b = b' := by
  have h1 : a ∣ a' := by
    have : a ∣ a' * b := ⟨b', by rw [← h]⟩
    exact hab.dvd_of_dvd_mul_right this
  have h2 : a' ∣ a := by
    have : a' ∣ a * b' := ⟨b, by rw [h]⟩
    exact hab'.dvd_of_dvd_mul_right this
  have hae : a = a' := Nat.dvd_antisymm h1 h2
  subst hae
  exact ⟨rfl, (Nat.eq_of_mul_eq_mul_left ha h).symm⟩

/-- (iii): the pairs with `kN + lM ≈ 0` are exactly the multiples `κ (a, -b)` of the matched
pair. -/
theorem qset_sum_eq {N M e Λ B : ℝ} {N0 : ℕ} (he : 0 < e) (heΛ : e < Λ)
    (hB : (N0 : ℝ) ≤ B) (hΛ : 2 * B * e < Λ) (hN : Λ ≤ N) (hM : Λ ≤ M)
    {a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (_haB : (a : ℝ) ≤ B) (hbB : (b : ℝ) ≤ B)
    (hab : Nat.Coprime a b) (hm : |(a : ℝ) * N - b * M| ≤ e)
    (H : ∀ k l : ℤ, |k| ≤ N0 → |l| ≤ N0 →
      |(k : ℝ) * N + l * M| ≤ e ∨ Λ ≤ |(k : ℝ) * N + l * M|)
    (g : ℤ × ℤ → ℂ) :
    ∑ kl ∈ (freqs N0 ×ˢ freqs N0).filter (fun kl : ℤ × ℤ => |(kl.1 : ℝ) * N + kl.2 * M| ≤ e),
        g kl =
      ∑ κ ∈ (Finset.Icc (-(N0 : ℤ)) N0).filter
        (fun κ : ℤ => κ ≠ 0 ∧ |κ| * (a : ℤ) ≤ N0 ∧ |κ| * (b : ℤ) ≤ N0),
        g (κ * a, -(κ * b)) := by
  have hN0 : 0 < N := by linarith
  have hB0 : 0 ≤ B := le_trans (Nat.cast_nonneg _) hB
  have haZ : (1 : ℤ) ≤ a := by exact_mod_cast ha
  have hbZ : (1 : ℤ) ≤ b := by exact_mod_cast hb
  rw [← Finset.sum_image (f := g) (g := fun κ : ℤ => (κ * a, -(κ * b)))]
  · refine Finset.sum_congr ?_ fun _ _ => rfl
    ext ⟨k, l⟩
    rw [Finset.mem_filter, Finset.mem_product, mem_freqs', mem_freqs', Finset.mem_image]
    constructor
    · rintro ⟨⟨⟨hk, hkN⟩, hl, hlN⟩, hle⟩
      obtain ⟨a', b', ha', hb', ha'N, hb'N, hc, hab', g0, hkg, hlg⟩ :=
        idx_core_int (N := N) (M := M) he heΛ hN hM hk hl hkN hlN hle
      dsimp only at hkg hlg
      -- uniqueness of the representation
      have hb'B : (b' : ℝ) ≤ B := le_trans (by exact_mod_cast hb'N) hB
      have hz : ((a : ℤ) * b' - a' * b : ℤ) = 0 := by
        by_contra hz
        have hz1 : (1 : ℝ) ≤ |(((a : ℤ) * b' - a' * b : ℤ) : ℝ)| := by
          have : (1 : ℤ) ≤ |((a : ℤ) * b' - a' * b : ℤ)| := Int.one_le_abs hz
          exact_mod_cast this
        have hid : (((a : ℤ) * b' - a' * b : ℤ) : ℝ) * N =
            b' * ((a : ℝ) * N - b * M) - b * ((a' : ℝ) * N - b' * M) := by
          push_cast; ring
        have hbound : |(((a : ℤ) * b' - a' * b : ℤ) : ℝ) * N| ≤ 2 * B * e := by
          rw [hid]
          have t1 : |(b' : ℝ) * ((a : ℝ) * N - b * M)| ≤ B * e := by
            rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg _)]
            exact mul_le_mul hb'B hm (abs_nonneg _) hB0
          have t2 : |(b : ℝ) * ((a' : ℝ) * N - b' * M)| ≤ B * e := by
            rw [abs_mul, abs_of_nonneg (Nat.cast_nonneg _)]
            exact mul_le_mul hbB hab' (abs_nonneg _) hB0
          calc _ ≤ |(b' : ℝ) * ((a : ℝ) * N - b * M)| +
                |(b : ℝ) * ((a' : ℝ) * N - b' * M)| := abs_sub _ _
            _ ≤ 2 * B * e := by linarith
        rw [abs_mul, abs_of_pos hN0] at hbound
        nlinarith
      have hz' : a * b' = a' * b := by
        have : ((a : ℤ) * b' : ℤ) = a' * b := by omega
        exact_mod_cast this
      obtain ⟨rfl, rfl⟩ := idx_coprime_unique ha hab hc hz'
      refine ⟨g0, ?_, by rw [← hkg, ← hlg]⟩
      rw [Finset.mem_filter, Finset.mem_Icc]
      have hg0 : g0 ≠ 0 := by
        rintro rfl
        simp only [zero_mul] at hkg
        exact hk hkg
      have h1 : |k| = |g0| * a := by
        rw [hkg, abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ a)]
      have h2 : |l| = |g0| * b := by
        rw [hlg, abs_neg, abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ b)]
      refine ⟨⟨?_, ?_⟩, hg0, by rw [← h1]; exact hkN, by rw [← h2]; exact hlN⟩
      · have : |g0| ≤ |g0| * a := le_mul_of_one_le_right (abs_nonneg _) haZ
        have := neg_abs_le g0
        nlinarith [abs_nonneg g0]
      · have : |g0| ≤ |g0| * a := le_mul_of_one_le_right (abs_nonneg _) haZ
        have := le_abs_self g0
        nlinarith [abs_nonneg g0]
    · rintro ⟨κ, hκ, hκkl⟩
      rw [Finset.mem_filter, Finset.mem_Icc] at hκ
      obtain ⟨⟨hκ1, hκ2⟩, hκ0, hκa, hκb⟩ := hκ
      have hk : k = κ * a := (Prod.ext_iff.1 hκkl).1.symm
      have hl : l = -(κ * b) := (Prod.ext_iff.1 hκkl).2.symm
      have h1 : |k| = |κ| * a := by
        rw [hk, abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ a)]
      have h2 : |l| = |κ| * b := by
        rw [hl, abs_neg, abs_mul, abs_of_nonneg (by positivity : (0 : ℤ) ≤ b)]
      have hk0 : k ≠ 0 := by
        rw [hk]; exact mul_ne_zero hκ0 (by omega)
      have hl0 : l ≠ 0 := by
        rw [hl]; exact neg_ne_zero.2 (mul_ne_zero hκ0 (by omega))
      have hkN : |k| ≤ N0 := by rw [h1]; exact hκa
      have hlN : |l| ≤ N0 := by rw [h2]; exact hκb
      refine ⟨⟨⟨hk0, hkN⟩, hl0, hlN⟩, ?_⟩
      have hκN : |κ| ≤ N0 := by
        have : |κ| ≤ |κ| * a := le_mul_of_one_le_right (abs_nonneg _) haZ
        omega
      have hκR : |(κ : ℝ)| ≤ N0 := by exact_mod_cast hκN
      have hval : (k : ℝ) * N + l * M = κ * ((a : ℝ) * N - b * M) := by
        rw [hk, hl]; push_cast; ring
      have hlt : |(k : ℝ) * N + l * M| < Λ := by
        rw [hval, abs_mul]
        calc |(κ : ℝ)| * |(a : ℝ) * N - b * M| ≤ N0 * e :=
              mul_le_mul hκR hm (abs_nonneg _) (Nat.cast_nonneg _)
          _ ≤ B * e := mul_le_mul_of_nonneg_right hB he.le
          _ < Λ := by nlinarith
      rcases H k l hkN hlN with h | h
      · exact h
      · exact absurd hlt (not_lt.2 h)
  · intro x _ y _ hxy
    have := (Prod.ext_iff.1 hxy).1
    simp only at this
    exact mul_right_cancel₀ (by omega : (a : ℤ) ≠ 0) this

end Singmaster
end

section
/- Singmaster.MRSTT.Distance.Basel -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The Basel step in Proposition 3.2 (iii) of MRSTT

The main term `∑_{κ ≠ 0, |κ| max(a,b) ≤ N₀} 1 / (4π²κ² a b)` is within `δ` of `1 / (12 a b)` as soon
as `N₀` is large enough, uniformly in `a, b ≥ 1`. This follows from `∑ 1/n² = π²/6` together with
the tail bound `∑_{n > K} 1/n² ≤ 1/K`.
-/

namespace Singmaster

/-- Sum of an even function vanishing at `0` over a symmetric interval of integers. -/
private lemma basel_sum_symm (g : ℤ → ℝ) (hg : ∀ k, g (-k) = g k) (h0 : g 0 = 0) (K : ℕ) :
    ∑ κ ∈ Finset.Icc (-(K : ℤ)) K, g κ = 2 * ∑ n ∈ Finset.range (K + 1), g n := by
  induction K with
  | zero => simp [h0]
  | succ K ih =>
    have hI : Finset.Icc (-((K + 1 : ℕ) : ℤ)) ((K + 1 : ℕ) : ℤ) =
        insert (-((K + 1 : ℕ) : ℤ)) (insert ((K + 1 : ℕ) : ℤ) (Finset.Icc (-(K : ℤ)) K)) := by
      ext x
      simp only [Finset.mem_Icc, Finset.mem_insert]
      push_cast
      omega
    rw [hI, Finset.sum_insert (by simp only [Finset.mem_insert, Finset.mem_Icc]; push_cast; omega),
      Finset.sum_insert (by simp only [Finset.mem_Icc]; push_cast; omega), ih,
      Finset.sum_range_succ _ (K + 1), hg]
    ring

/-- Partial sums of the Basel series, including the (vanishing) term `n = 0`. -/
private noncomputable def baselP (K : ℕ) : ℝ := ∑ n ∈ Finset.range (K + 1), 1 / (n : ℝ) ^ 2

private lemma baselP_nonneg (K : ℕ) : 0 ≤ baselP K :=
  Finset.sum_nonneg fun n _ => by positivity

private lemma baselP_le (K : ℕ) : baselP K ≤ Real.pi ^ 2 / 6 := by
  have h := hasSum_zeta_two
  have := sum_le_hasSum (Finset.range (K + 1)) (fun n _ => by positivity) h
  exact this

private lemma baselP_step (K M : ℕ) (hK : 1 ≤ K) (hM : K ≤ M) :
    baselP M ≤ baselP K + 1 / (K : ℝ) - 1 / (M : ℝ) := by
  induction M, hM using Nat.le_induction with
  | base => linarith
  | succ M hKM ih =>
    have hM1 : (1 : ℝ) ≤ M := by exact_mod_cast hK.trans hKM
    have hP : baselP (M + 1) = baselP M + 1 / ((M + 1 : ℕ) : ℝ) ^ 2 := by
      unfold baselP
      rw [Finset.sum_range_succ _ (M + 1)]
    have hle : 1 / ((M + 1 : ℕ) : ℝ) ^ 2 ≤ 1 / (M : ℝ) - 1 / ((M + 1 : ℕ) : ℝ) := by
      push_cast
      have h0 : (0 : ℝ) < M := by linarith
      rw [div_sub_div _ _ h0.ne' (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    rw [hP]
    linarith

private lemma baselP_tail (K : ℕ) (hK : 1 ≤ K) : Real.pi ^ 2 / 6 ≤ baselP K + 1 / (K : ℝ) := by
  have hT : Filter.Tendsto baselP Filter.atTop (nhds (Real.pi ^ 2 / 6)) := by
    have := hasSum_zeta_two.tendsto_sum_nat
    exact this.comp (Filter.tendsto_add_atTop_nat 1)
  refine le_of_tendsto hT (Filter.eventually_atTop.2 ⟨K, fun M hM => ?_⟩)
  have := baselP_step K M hK hM
  have : (0 : ℝ) ≤ 1 / (M : ℝ) := by positivity
  linarith

/-- Reduction of the filtered sum over `κ` to a partial Basel sum. -/
private lemma basel_sum_eq (N0 a b : ℕ) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    ∑ κ ∈ (Finset.Icc (-(N0 : ℤ)) N0).filter
        (fun κ : ℤ => κ ≠ 0 ∧ |κ| * (a : ℤ) ≤ N0 ∧ |κ| * (b : ℤ) ≤ N0),
        1 / (4 * Real.pi ^ 2 * (κ : ℝ) ^ 2 * a * b)
      = 1 / (2 * Real.pi ^ 2 * a * b) * baselP (N0 / max a b) := by
  set s := max a b with hs
  have hspos : 0 < s := lt_of_lt_of_le ha (le_max_left a b)
  set K0 := N0 / s with hK0
  have hmem : ∀ κ : ℤ, (κ ∈ Finset.Icc (-(K0 : ℤ)) K0) ↔
      (|κ| * (a : ℤ) ≤ N0 ∧ |κ| * (b : ℤ) ≤ N0) := by
    intro κ
    rw [Finset.mem_Icc, Int.abs_eq_natAbs]
    have h1 : κ.natAbs ≤ K0 ↔ κ.natAbs * s ≤ N0 := Nat.le_div_iff_mul_le hspos
    have h2 : (-(K0 : ℤ) ≤ κ ∧ κ ≤ K0) ↔ κ.natAbs ≤ K0 := by omega
    rw [h2, h1]
    have h3 : (κ.natAbs * a ≤ N0 ∧ κ.natAbs * b ≤ N0) ↔ κ.natAbs * s ≤ N0 := by
      rw [hs]
      rcases le_total a b with h | h
      · rw [max_eq_right h]
        exact ⟨fun h => h.2, fun h' => ⟨(Nat.mul_le_mul_left _ h).trans h', h'⟩⟩
      · rw [max_eq_left h]
        exact ⟨fun h => h.1, fun h' => ⟨h', (Nat.mul_le_mul_left _ h).trans h'⟩⟩
    rw [← h3]
    constructor
    · rintro ⟨h4, h5⟩
      exact ⟨by exact_mod_cast h4, by exact_mod_cast h5⟩
    · rintro ⟨h4, h5⟩
      exact ⟨by exact_mod_cast h4, by exact_mod_cast h5⟩
  have hK0N : K0 ≤ N0 := Nat.div_le_self _ _
  have hsub : (Finset.Icc (-(N0 : ℤ)) N0).filter
        (fun κ : ℤ => κ ≠ 0 ∧ |κ| * (a : ℤ) ≤ N0 ∧ |κ| * (b : ℤ) ≤ N0) ⊆
      Finset.Icc (-(K0 : ℤ)) K0 := by
    intro κ hκ
    rw [Finset.mem_filter] at hκ
    exact (hmem κ).2 hκ.2.2
  rw [Finset.sum_subset hsub]
  · rw [basel_sum_symm (fun κ : ℤ => 1 / (4 * Real.pi ^ 2 * (κ : ℝ) ^ 2 * a * b))
      (by intro k; simp) (by simp)]
    unfold baselP
    rw [Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    simp only [Int.cast_natCast]
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · have : (n : ℝ) ≠ 0 := by exact_mod_cast hn.ne'
      have : (a : ℝ) ≠ 0 := by exact_mod_cast (by omega : a ≠ 0)
      have : (b : ℝ) ≠ 0 := by exact_mod_cast (by omega : b ≠ 0)
      field_simp
      ring
  · intro κ hκ hκ'
    by_cases h0 : κ = 0
    · subst h0; simp
    · exfalso
      apply hκ'
      rw [Finset.mem_filter]
      have := (hmem κ).1 hκ
      refine ⟨?_, h0, this⟩
      rw [Finset.mem_Icc] at hκ ⊢
      constructor <;> omega

open Real in
theorem basel_main (δ : ℝ) (hδ : 0 < δ) : ∃ N₁ : ℕ, ∀ N0 : ℕ, N₁ ≤ N0 → ∀ a b : ℕ, 1 ≤ a → 1 ≤ b →
    |(∑ κ ∈ (Finset.Icc (-(N0 : ℤ)) N0).filter
        (fun κ : ℤ => κ ≠ 0 ∧ |κ| * (a : ℤ) ≤ N0 ∧ |κ| * (b : ℤ) ≤ N0),
        1 / (4 * π ^ 2 * (κ : ℝ) ^ 2 * a * b)) - 1 / (12 * (a : ℝ) * b)| ≤ δ := by
  set T : ℕ := ⌈1 / (12 * δ)⌉₊ + 1 with hT
  have hTpos : 0 < T := Nat.succ_pos _
  have hTR : 1 / (12 * δ) ≤ (T : ℝ) := by
    have := Nat.le_ceil (1 / (12 * δ))
    rw [hT]; push_cast; linarith
  set L : ℕ := ⌈1 / δ⌉₊ + 1 with hL
  have hLR : 1 / δ ≤ (L : ℝ) := by
    have := Nat.le_ceil (1 / δ)
    rw [hL]; push_cast; linarith
  refine ⟨L * T, fun N0 hN a b ha hb => ?_⟩
  rw [basel_sum_eq N0 a b ha hb]
  have haR : (1 : ℝ) ≤ a := by exact_mod_cast ha
  have hbR : (1 : ℝ) ≤ b := by exact_mod_cast hb
  have hpi : 0 < π := Real.pi_pos
  have hab : (0 : ℝ) < a * b := by positivity
  set c : ℝ := 1 / (2 * π ^ 2 * a * b) with hc
  have hcpos : 0 < c := by positivity
  have hkey : 1 / (12 * (a : ℝ) * b) = c * (π ^ 2 / 6) := by
    rw [hc]; field_simp; ring
  rw [hkey, ← mul_sub, abs_mul, abs_of_pos hcpos, abs_sub_comm,
    abs_of_nonneg (sub_nonneg.2 (baselP_le _))]
  have hP0 := baselP_nonneg (N0 / max a b)
  by_cases hcase : T ≤ a * b
  · -- both quantities are small
    have h1 : c * (π ^ 2 / 6 - baselP (N0 / max a b)) ≤ c * (π ^ 2 / 6) := by
      apply mul_le_mul_of_nonneg_left (by linarith) hcpos.le
    rw [← hkey] at h1
    refine h1.trans ?_
    have hTab : (T : ℝ) ≤ a * b := by exact_mod_cast hcase
    rw [div_le_iff₀ (by positivity)]
    have : 1 ≤ (T : ℝ) * (12 * δ) := by
      rw [div_le_iff₀ (by positivity)] at hTR
      exact hTR
    nlinarith
  · -- the Basel sum is nearly complete
    push Not at hcase
    have hs : max a b ≤ a * b := by
      rcases max_cases a b with ⟨h, _⟩ | ⟨h, _⟩ <;> rw [h]
      · exact Nat.le_mul_of_pos_right _ hb
      · exact Nat.le_mul_of_pos_left _ ha
    have hspos : 0 < max a b := lt_of_lt_of_le ha (le_max_left a b)
    have hsT : max a b ≤ T := (hs.trans hcase.le)
    have hK : L ≤ N0 / max a b := by
      refine (Nat.le_div_iff_mul_le hspos).2 ?_
      calc L * max a b ≤ L * T := Nat.mul_le_mul_left _ hsT
        _ ≤ N0 := hN
    have hLpos : 1 ≤ L := Nat.succ_pos _
    have hKR : (L : ℝ) ≤ ((N0 / max a b : ℕ) : ℝ) := by exact_mod_cast hK
    have hK1 : 1 ≤ N0 / max a b := hLpos.trans hK
    have htail := baselP_tail _ hK1
    have hinv : 1 / ((N0 / max a b : ℕ) : ℝ) ≤ δ := by
      have hL0 : (0 : ℝ) < L := by exact_mod_cast hLpos
      have : 1 / δ ≤ ((N0 / max a b : ℕ) : ℝ) := hLR.trans hKR
      have hKpos : (0 : ℝ) < ((N0 / max a b : ℕ) : ℝ) := lt_of_lt_of_le hL0 hKR
      rw [div_le_iff₀ hδ] at this
      rw [div_le_iff₀ hKpos]
      linarith
    have hc1 : c ≤ 1 := by
      rw [hc, div_le_one (by positivity)]
      have : (1 : ℝ) ≤ a * b := by nlinarith
      have h3 : (3 : ℝ) < π := Real.pi_gt_three
      nlinarith [mul_pos hpi hpi]
    calc c * (π ^ 2 / 6 - baselP (N0 / max a b))
        ≤ c * (1 / ((N0 / max a b : ℕ) : ℝ)) :=
          mul_le_mul_of_nonneg_left (by linarith) hcpos.le
      _ ≤ 1 * (1 / ((N0 / max a b : ℕ) : ℝ)) :=
          mul_le_mul_of_nonneg_right hc1 (by positivity)
      _ ≤ δ := by linarith

end Singmaster
end

section
/- Singmaster.MRSTT.Distance.LinearCovariance -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Covariance estimates for `j = 1` (MRSTT Proposition 3.2 (ii)–(iv))

For `j = 1` the Fourier expansion of the covariance is
`c_1(N, M) ≈ -∑_{0 < |k|, |l| ≤ N₀} (4π² k l)⁻¹ avg_{t ∈ I} e((k N + l M)/t)`
(`cj_one_approx`). The terms with `|k N + l M|` small are the multiples `κ (a, -b)` of one
coprime pair with `a N ≈ b M` (`Distance.IndexSets`); their sum is the partial Basel sum
`≈ 1/(12 a b)` (`Distance.Basel`). The other terms are small by
`Distance.Oscillatory`. `cj_one_core` states (ii)–(iv) at a fixed `P` with all largeness
conditions as hypotheses.
-/

namespace Singmaster

open scoped Real

/-- Coefficient `1/(4π² k l)` of the Fourier double sum. -/
noncomputable def covCoeff (k l : ℤ) : ℝ := 1 / (4 * π ^ 2 * (k : ℝ) * l)

theorem cj_one_approx {P η : ℝ} (hT : TransferOK P η) (hW : (primeWindow P).Nonempty)
    (hP0 : 0 < P) (hL : 100 ≤ Real.log P) (R : ℕ) (hR1 : 1 ≤ R)
    (hf : Real.log (36 * (R : ℝ) ^ 2) + Real.log P ^ (3 / 2 - 2 * η) ≤
      Real.log P ^ (3 / 2 - η))
    {N M : ℝ} (hN0 : 0 ≤ N) (hM0 : 0 ≤ M)
    (hN : N ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)))
    (hM : M ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)))
    (hNL : P * Real.log P ^ (1000 : ℝ) ≤ N) (hML : P * Real.log P ^ (1000 : ℝ) ≤ M) :
    ‖(cj P 1 N M : ℂ) + ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        (covCoeff k l : ℂ) * Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t))‖ ≤
      300 / R + 400 * (17 / Real.log P ^ (99 : ℝ)) +
        ((72 * (R : ℝ) ^ 2 + 24) * (17 / Real.log P ^ (99 : ℝ)) + 25 / R) / 2 +
        (2 * (36 * (R : ℝ) ^ 2)) ^ 2 * (1 / Real.log P ^ (99 : ℝ)) := by
  set L := Real.log P with hLdef
  have hL4 : (4 : ℝ) ≤ L := by linarith
  have hRpos : (0 : ℝ) < R := by exact_mod_cast hR1
  have hD1 : (1 : ℝ) ≤ 36 * (R : ℝ) ^ 2 := by
    have : (1 : ℝ) ≤ R := by exact_mod_cast hR1
    nlinarith
  have hcast : ∀ d : ℤ, |d| ≤ 36 * (R : ℤ) ^ 2 → |(d : ℝ)| ≤ 36 * (R : ℝ) ^ 2 := by
    intro d hd
    have : ((|d| : ℤ) : ℝ) ≤ ((36 * (R : ℤ) ^ 2 : ℤ) : ℝ) := by exact_mod_cast hd
    simpa [Int.cast_abs] using this
  have hNabs : P * L ^ (1000 : ℝ) ≤ |N| := by rwa [abs_of_nonneg hN0]
  have hMabs : P ^ 1 * L ^ (1000 : ℝ) ≤ |M| := by rwa [pow_one, abs_of_nonneg hM0]
  have hj1 : ((1 : ℕ) : ℝ) ≤ L ^ (99 : ℝ) := by
    rw [Nat.cast_one]; exact Real.one_le_rpow (by linarith) (by norm_num)
  have hX : ∀ d : ℤ, d ≠ 0 → |d| ≤ 36 * (R : ℤ) ^ 2 →
      ‖avgC (primeWindow P) (fun p => eC (d * (N / p)))‖ ≤ 17 / L ^ (99 : ℝ) :=
    fun d hd hdb => tauX hT hP0 hL4 hNabs hd (freq_bound hD1 hN0 hN hf (hcast d hdb))
  have hY : ∀ d : ℤ, d ≠ 0 → |d| ≤ 36 * (R : ℤ) ^ 2 →
      ‖avgC (primeWindow P) (fun p => eC (d * (M / (p : ℝ) ^ 1)))‖ ≤ 17 / L ^ (99 : ℝ) :=
    fun d hd hdb => tauY hT hP0 hL4 le_rfl hj1 hMabs hd
      (freq_bound hD1 hM0 hM hf (hcast d hdb))
  have hexp := cj_expansion hW 1 N M R hR1 (17 / L ^ (99 : ℝ)) (by positivity) hX hY
  have hterm : ∀ k ∈ freqs (36 * R ^ 2), ∀ l ∈ freqs (36 * R ^ 2),
      ‖(covCoeff k l : ℂ) * (avgC (primeWindow P)
          (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ 1))) -
        Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t)))‖ ≤ 1 / L ^ (99 : ℝ) := by
    intro k hk l hl
    obtain ⟨hk0, hkb⟩ := mem_freqs.1 hk
    obtain ⟨hl0, hlb⟩ := mem_freqs.1 hl
    have hkb' : |k| ≤ 36 * (R : ℤ) ^ 2 := by exact_mod_cast hkb
    have hlb' : |l| ≤ 36 * (R : ℤ) ^ 2 := by exact_mod_cast hlb
    have h1 := hT (k * N) (l * M) 1 le_rfl (freq_bound hD1 hN0 hN hf (hcast k hkb'))
      (freq_bound hD1 hM0 hM hf (hcast l hlb'))
    have e1 : (fun p : ℕ => eC ((k : ℝ) * N / p + (l : ℝ) * M / (p : ℝ) ^ 1)) =
        fun p : ℕ => eC ((k : ℝ) * (N / p) + (l : ℝ) * (M / (p : ℝ) ^ 1)) := by
      funext p; simp [mul_div_assoc]
    have e2 : (fun t : ℝ => eC ((k : ℝ) * N / t + (l : ℝ) * M / t ^ 1)) =
        fun t : ℝ => eC (((k : ℝ) * N + l * M) / t) := by
      funext t; simp [add_div]
    rw [e1, e2] at h1
    rw [norm_mul]
    calc ‖(covCoeff k l : ℂ)‖ * _ ≤ 1 * (1 / L ^ (99 : ℝ)) :=
          mul_le_mul (abs_coeff_le hk0 hl0) h1 (norm_nonneg _) zero_le_one
      _ = _ := one_mul _
  have hsum : ‖∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
      (covCoeff k l : ℂ) * (avgC (primeWindow P)
          (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ 1))) -
        Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t)))‖ ≤
      (2 * (36 * (R : ℝ) ^ 2)) ^ 2 * (1 / L ^ (99 : ℝ)) := by
    calc _ ≤ ∑ k ∈ freqs (36 * R ^ 2), ‖∑ l ∈ freqs (36 * R ^ 2),
          (covCoeff k l : ℂ) * (avgC (primeWindow P)
            (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ 1))) -
          Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t)))‖ := norm_sum_le _ _
      _ ≤ ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2), (1 / L ^ (99 : ℝ)) :=
          Finset.sum_le_sum fun k hk =>
            (norm_sum_le _ _).trans (Finset.sum_le_sum fun l hl => hterm k hk l hl)
      _ = (2 * (36 * (R : ℝ) ^ 2)) ^ 2 * (1 / L ^ (99 : ℝ)) := by
          simp only [Finset.sum_const, card_freqs, nsmul_eq_mul]
          push_cast; ring
  have hsplit : (cj P 1 N M : ℂ) + ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        (covCoeff k l : ℂ) * Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t)) =
      ((cj P 1 N M : ℂ) + ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        ((1 / (4 * π ^ 2 * (k : ℝ) * l) : ℝ) : ℂ) *
          avgC (primeWindow P) (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ 1)))) -
      ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        (covCoeff k l : ℂ) * (avgC (primeWindow P)
          (fun p => eC (k * (N / p) + l * (M / (p : ℝ) ^ 1))) -
        Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t))) := by
    simp only [covCoeff, mul_sub, Finset.sum_sub_distrib]
    ring
  rw [hsplit]
  refine (norm_sub_le _ _).trans ?_
  linarith

theorem sum_Iavg_eval {P : ℝ} (hP0 : 0 < P) (hL : 100 ≤ Real.log P) (N0 : ℕ) {N M : ℝ}
    (H : ∀ k l : ℤ, |k| ≤ N0 → |l| ≤ N0 →
      |(k : ℝ) * N + l * M| ≤ P / Real.log P ^ (1000 : ℝ) ∨
        P * Real.log P ^ (1000 : ℝ) ≤ |(k : ℝ) * N + l * M|) :
    ‖∑ k ∈ freqs N0, ∑ l ∈ freqs N0,
        (covCoeff k l : ℂ) * Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t)) -
      ∑ kl ∈ (freqs N0 ×ˢ freqs N0).filter
        (fun kl : ℤ × ℤ => |(kl.1 : ℝ) * N + kl.2 * M| ≤ P / Real.log P ^ (1000 : ℝ)),
        (covCoeff kl.1 kl.2 : ℂ)‖ ≤
      (2 * (N0 : ℝ)) ^ 2 * (7 / Real.log P ^ (1000 : ℝ) + 16 / Real.log P ^ (900 : ℝ)) := by
  set L := Real.log P with hLdef
  have hL4 : (4 : ℝ) ≤ L := by linarith
  have hL0 : 0 < L := by linarith
  rw [Finset.sum_filter, ← Finset.sum_product' (f := fun k l =>
      (covCoeff k l : ℂ) * Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t))),
    ← Finset.sum_sub_distrib]
  refine (norm_sum_le _ _).trans ?_
  have hpair : ∀ x ∈ freqs N0 ×ˢ freqs N0,
      ‖(covCoeff x.1 x.2 : ℂ) * Iavg P (fun t => eC (((x.1 : ℝ) * N + x.2 * M) / t)) -
        (if |(x.1 : ℝ) * N + x.2 * M| ≤ P / L ^ (1000 : ℝ) then (covCoeff x.1 x.2 : ℂ)
          else 0)‖ ≤ 7 / L ^ (1000 : ℝ) + 16 / L ^ (900 : ℝ) := by
    intro x hx
    obtain ⟨hk, hl⟩ := Finset.mem_product.1 hx
    obtain ⟨hk0, hkb⟩ := mem_freqs.1 hk
    obtain ⟨hl0, hlb⟩ := mem_freqs.1 hl
    have hc := abs_coeff_le hk0 hl0
    have hc' : ‖(covCoeff x.1 x.2 : ℂ)‖ ≤ 1 := hc
    have h900 : 0 ≤ 16 / L ^ (900 : ℝ) := by positivity
    have h1000 : 0 ≤ 7 / L ^ (1000 : ℝ) := by positivity
    split_ifs with hs
    · have h1 := norm_Iavg_sub_one_le hP0 hL4 ((x.1 : ℝ) * N + x.2 * M)
      have h2 : 7 * |(x.1 : ℝ) * N + x.2 * M| / P ≤ 7 / L ^ (1000 : ℝ) := by
        rw [div_le_div_iff₀ hP0 (by positivity)]
        calc 7 * |(x.1 : ℝ) * N + x.2 * M| * L ^ (1000 : ℝ) ≤
            7 * (P / L ^ (1000 : ℝ)) * L ^ (1000 : ℝ) :=
              mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hs (by norm_num))
                (by positivity)
          _ = 7 * P := by field_simp
      calc _ = ‖(covCoeff x.1 x.2 : ℂ) *
            (Iavg P (fun t => eC (((x.1 : ℝ) * N + x.2 * M) / t)) - 1)‖ := by
            congr 1; ring
        _ ≤ 1 * (7 / L ^ (1000 : ℝ)) := by
            rw [norm_mul]
            exact mul_le_mul hc' (h1.trans h2) (norm_nonneg _) zero_le_one
        _ ≤ _ := by linarith
    · have hbig : P * L ^ (1000 : ℝ) ≤ |(x.1 : ℝ) * N + x.2 * M| := by
        rcases H x.1 x.2 hkb hlb with h | h
        · exact absurd h hs
        · exact h
      have h1 := norm_Iavg_pow_le hP0 hL4 (j := 1) le_rfl (by
        rw [Nat.cast_one]; exact Real.one_le_rpow (by linarith) (by norm_num))
        (M := (x.1 : ℝ) * N + x.2 * M) (by rwa [pow_one])
      have h2 : Iavg P (fun t => eC (((x.1 : ℝ) * N + x.2 * M) / t ^ 1)) =
          Iavg P (fun t => eC (((x.1 : ℝ) * N + x.2 * M) / t)) := by simp
      rw [h2] at h1
      calc _ = ‖(covCoeff x.1 x.2 : ℂ) * Iavg P (fun t => eC (((x.1 : ℝ) * N + x.2 * M) / t))‖ := by
            congr 1; ring
        _ ≤ 1 * (16 / L ^ (900 : ℝ)) := by
            rw [norm_mul]
            exact mul_le_mul hc' h1 (norm_nonneg _) zero_le_one
        _ ≤ _ := by linarith
  refine (Finset.sum_le_sum hpair).trans ?_
  rw [Finset.sum_const, Finset.card_product, card_freqs, nsmul_eq_mul]
  push_cast
  nlinarith

/-- The total error in the `j = 1` covariance formula. -/
noncomputable def errOne (L : ℝ) (R : ℕ) : ℝ :=
  300 / R + 400 * (17 / L ^ (99 : ℝ)) +
        ((72 * (R : ℝ) ^ 2 + 24) * (17 / L ^ (99 : ℝ)) + 25 / R) / 2 +
        (2 * (36 * (R : ℝ) ^ 2)) ^ 2 * (1 / L ^ (99 : ℝ)) +
      (2 * (36 * R ^ 2 : ℕ)) ^ 2 * (7 / L ^ (1000 : ℝ) + 16 / L ^ (900 : ℝ))

theorem cj_one_Q {P η : ℝ} (hT : TransferOK P η) (hW : (primeWindow P).Nonempty)
    (hP0 : 0 < P) (hL : 100 ≤ Real.log P) (R : ℕ) (hR1 : 1 ≤ R)
    (hf : Real.log (36 * (R : ℝ) ^ 2) + Real.log P ^ (3 / 2 - 2 * η) ≤
      Real.log P ^ (3 / 2 - η))
    {N M : ℝ} (hN0 : 0 ≤ N) (hM0 : 0 ≤ M)
    (hN : N ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)))
    (hM : M ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)))
    (hNL : P * Real.log P ^ (1000 : ℝ) ≤ N) (hML : P * Real.log P ^ (1000 : ℝ) ≤ M)
    (H : ∀ k l : ℤ, |k| ≤ ((36 * R ^ 2 : ℕ) : ℤ) → |l| ≤ ((36 * R ^ 2 : ℕ) : ℤ) →
      |(k : ℝ) * N + l * M| ≤ P / Real.log P ^ (1000 : ℝ) ∨
        P * Real.log P ^ (1000 : ℝ) ≤ |(k : ℝ) * N + l * M|) :
    |cj P 1 N M + ∑ kl ∈ (freqs (36 * R ^ 2) ×ˢ freqs (36 * R ^ 2)).filter
        (fun kl : ℤ × ℤ => |(kl.1 : ℝ) * N + kl.2 * M| ≤ P / Real.log P ^ (1000 : ℝ)),
        covCoeff kl.1 kl.2| ≤ errOne (Real.log P) R := by
  have h1 := cj_one_approx hT hW hP0 hL R hR1 hf hN0 hM0 hN hM hNL hML
  have h2 := sum_Iavg_eval hP0 hL (36 * R ^ 2) (N := N) (M := M) H
  rw [← Real.norm_eq_abs]
  have : ((cj P 1 N M + ∑ kl ∈ (freqs (36 * R ^ 2) ×ˢ freqs (36 * R ^ 2)).filter
        (fun kl : ℤ × ℤ => |(kl.1 : ℝ) * N + kl.2 * M| ≤ P / Real.log P ^ (1000 : ℝ)),
        covCoeff kl.1 kl.2 : ℝ) : ℂ) =
      ((cj P 1 N M : ℂ) + ∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        (covCoeff k l : ℂ) * Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t))) -
      (∑ k ∈ freqs (36 * R ^ 2), ∑ l ∈ freqs (36 * R ^ 2),
        (covCoeff k l : ℂ) * Iavg P (fun t => eC (((k : ℝ) * N + l * M) / t)) -
      ∑ kl ∈ (freqs (36 * R ^ 2) ×ˢ freqs (36 * R ^ 2)).filter
        (fun kl : ℤ × ℤ => |(kl.1 : ℝ) * N + kl.2 * M| ≤ P / Real.log P ^ (1000 : ℝ)),
        (covCoeff kl.1 kl.2 : ℂ)) := by
    push_cast; ring
  rw [← Complex.norm_real, this]
  refine (norm_sub_le _ _).trans ?_
  unfold errOne
  push_cast at h2 ⊢
  linarith

theorem errOne_le {L : ℝ} (hL : 1 ≤ L) {R : ℕ} (hR : 1 ≤ R) :
    errOne L R ≤ 313 / R + (6800 + (72 * (R : ℝ) ^ 2 + 24) * 17 / 2 +
      24 * (72 * (R : ℝ) ^ 2) ^ 2) / L := by
  have hRpos : (0 : ℝ) < R := by exact_mod_cast hR
  have hL0 : 0 < L := by linarith
  have h99 : 1 / L ^ (99 : ℝ) ≤ 1 / L := by
    have := one_div_rpow_le hL (show (1 : ℝ) ≤ 99 by norm_num)
    rwa [Real.rpow_one] at this
  have h1000 : 1 / L ^ (1000 : ℝ) ≤ 1 / L := by
    have := one_div_rpow_le hL (show (1 : ℝ) ≤ 1000 by norm_num)
    rwa [Real.rpow_one] at this
  have h900 : 1 / L ^ (900 : ℝ) ≤ 1 / L := by
    have := one_div_rpow_le hL (show (1 : ℝ) ≤ 900 by norm_num)
    rwa [Real.rpow_one] at this
  unfold errOne
  push_cast
  have e1 : ∀ a : ℝ, a / L ^ (99 : ℝ) = a * (1 / L ^ (99 : ℝ)) := fun a => by ring
  have e2 : ∀ a : ℝ, a / L ^ (1000 : ℝ) = a * (1 / L ^ (1000 : ℝ)) := fun a => by ring
  have e3 : ∀ a : ℝ, a / L ^ (900 : ℝ) = a * (1 / L ^ (900 : ℝ)) := fun a => by ring
  rw [e1 17, e2 7, e3 16]
  have hA : 0 ≤ 72 * (R : ℝ) ^ 2 + 24 := by positivity
  have hB : 0 ≤ (2 * (36 * (R : ℝ) ^ 2)) ^ 2 := by positivity
  have c1 := mul_le_mul_of_nonneg_left h99 (show (0 : ℝ) ≤ 17 by norm_num)
  have c2 := mul_le_mul_of_nonneg_left h99 hB
  have c3 := mul_le_mul_of_nonneg_left h1000 (show (0 : ℝ) ≤ 7 by norm_num)
  have c4 := mul_le_mul_of_nonneg_left h900 (show (0 : ℝ) ≤ 16 by norm_num)
  have c5 := mul_le_mul_of_nonneg_left (add_le_add c3 c4) hB
  have c6 := mul_le_mul_of_nonneg_left c1 hA
  have c7 := mul_le_mul_of_nonneg_left c1 (show (0 : ℝ) ≤ 400 by norm_num)
  have e4 : 300 / (R : ℝ) + 25 / R / 2 ≤ 313 / R := by
    rw [show (300 : ℝ) / R + 25 / R / 2 = (625 / 2) / R by ring]
    exact div_le_div_of_nonneg_right (by norm_num) hRpos.le
  have e5 : (2 * (36 * (R : ℝ) ^ 2)) ^ 2 = (72 * (R : ℝ) ^ 2) ^ 2 := by ring
  rw [e5] at c2 c5 hB ⊢
  have key : (400 * (17 * (1 / L ^ (99 : ℝ))) +
      ((72 * (R : ℝ) ^ 2 + 24) * (17 * (1 / L ^ (99 : ℝ))) + 25 / R) / 2 +
        (72 * (R : ℝ) ^ 2) ^ 2 * (1 / L ^ (99 : ℝ)) +
      (72 * (R : ℝ) ^ 2) ^ 2 * (7 * (1 / L ^ (1000 : ℝ)) + 16 * (1 / L ^ (900 : ℝ)))) ≤
      25 / R / 2 + (6800 + (72 * (R : ℝ) ^ 2 + 24) * 17 / 2 +
        24 * (72 * (R : ℝ) ^ 2) ^ 2) / L := by
    have : (6800 + (72 * (R : ℝ) ^ 2 + 24) * 17 / 2 + 24 * (72 * (R : ℝ) ^ 2) ^ 2) / L =
        (6800 + (72 * (R : ℝ) ^ 2 + 24) * 17 / 2 + 24 * (72 * (R : ℝ) ^ 2) ^ 2) * (1 / L) := by
      ring
    rw [this]
    nlinarith [c2, c5, c6, c7]
  have hfinal : 300 / (R : ℝ) + 25 / R / 2 ≤ 313 / R := e4
  linarith

/-- The `j = 1` covariance estimates (ii)-(iv) at a fixed `P`, with all largeness conditions as
hypotheses. -/
theorem cj_one_core {P η : ℝ} (hT : TransferOK P η) (hW : (primeWindow P).Nonempty)
    (hP0 : 0 < P) (hL : 100 ≤ Real.log P) (R : ℕ) (hR : 10 ^ 7 ≤ R)
    (hbasel : ∀ a b : ℕ, 1 ≤ a → 1 ≤ b →
      |(∑ κ ∈ (Finset.Icc (-((36 * R ^ 2 : ℕ) : ℤ)) ((36 * R ^ 2 : ℕ) : ℤ)).filter
        (fun κ : ℤ => κ ≠ 0 ∧ |κ| * (a : ℤ) ≤ ((36 * R ^ 2 : ℕ) : ℤ) ∧
          |κ| * (b : ℤ) ≤ ((36 * R ^ 2 : ℕ) : ℤ)),
        1 / (4 * π ^ 2 * (κ : ℝ) ^ 2 * a * b)) - 1 / (12 * (a : ℝ) * b)| ≤ 1 / 40000)
    (hCL : (6800 + (72 * (R : ℝ) ^ 2 + 24) * 17 / 2 + 24 * (72 * (R : ℝ) ^ 2) ^ 2) ≤
      Real.log P * (1 / 40000))
    (hf : Real.log (36 * (R : ℝ) ^ 2) + Real.log P ^ (3 / 2 - 2 * η) ≤
      Real.log P ^ (3 / 2 - η))
    (hBN : ((36 * R ^ 2 : ℕ) : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ))
    (hBe : 2 * Real.log P ^ (1 / 100 : ℝ) * (P / Real.log P ^ (1000 : ℝ)) <
      P * Real.log P ^ (1000 : ℝ))
    {N M : ℝ} (hN0 : 0 ≤ N) (hM0 : 0 ≤ M)
    (hN : N ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)))
    (hM : M ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)))
    (H : ∀ k l : ℤ, |k| ≤ ((36 * R ^ 2 : ℕ) : ℤ) → |l| ≤ ((36 * R ^ 2 : ℕ) : ℤ) →
      |(k : ℝ) * N + l * M| ≤ P / Real.log P ^ (1000 : ℝ) ∨
        P * Real.log P ^ (1000 : ℝ) ≤ |(k : ℝ) * N + l * M|) :
    ((N ≤ P / Real.log P ^ (1000 : ℝ) ∨ M ≤ P / Real.log P ^ (1000 : ℝ)) →
        |cj P 1 N M| ≤ 1 / 10000) ∧
    (P / Real.log P ^ (1000 : ℝ) < N → P / Real.log P ^ (1000 : ℝ) < M →
      ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) →
        (b : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) → Nat.Coprime a b →
        |(a : ℝ) * N - b * M| ≤ P / Real.log P ^ (1000 : ℝ) →
        |cj P 1 N M - 1 / (12 * (a : ℝ) * b)| ≤ 1 / 10000) ∧
    (P / Real.log P ^ (1000 : ℝ) < N → P / Real.log P ^ (1000 : ℝ) < M →
      (∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) →
        (b : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) → Nat.Coprime a b →
        P / Real.log P ^ (1000 : ℝ) < |(a : ℝ) * N - b * M|) →
      |cj P 1 N M| ≤ 1 / 10000) := by
  set L := Real.log P with hLdef
  have hL4 : (4 : ℝ) ≤ L := by linarith
  have hL1 : (1 : ℝ) ≤ L := by linarith
  have hLp : 1 < L ^ (1000 : ℝ) := Real.one_lt_rpow (by linarith) (by norm_num)
  have he : 0 < P / L ^ (1000 : ℝ) := by positivity
  have heΛ : P / L ^ (1000 : ℝ) < P * L ^ (1000 : ℝ) := by
    rw [div_lt_iff₀ (by positivity)]
    nlinarith [mul_pos hP0 (show (0 : ℝ) < L ^ (1000 : ℝ) - 1 by linarith)]
  have hR1 : 1 ≤ R := by
    have : (1 : ℕ) ≤ 10 ^ 7 := by norm_num
    omega
  have hRr : (10 : ℝ) ^ 7 ≤ R := by exact_mod_cast hR
  have herr : errOne L R ≤ 1 / 10000 - 1 / 40000 := by
    have h1 := errOne_le (L := L) hL1 hR1
    have h2 : 313 / (R : ℝ) ≤ 313 / 10 ^ 7 :=
      div_le_div_of_nonneg_left (by norm_num) (by norm_num) hRr
    have h3 : (6800 + (72 * (R : ℝ) ^ 2 + 24) * 17 / 2 + 24 * (72 * (R : ℝ) ^ 2) ^ 2) / L ≤
        1 / 40000 := by
      rw [div_le_iff₀ (by linarith)]; linarith
    norm_num at h2 ⊢
    linarith
  -- the common estimate
  have key : ∀ (hNL : P * L ^ (1000 : ℝ) ≤ N) (hML : P * L ^ (1000 : ℝ) ≤ M),
      |cj P 1 N M + ∑ kl ∈ (freqs (36 * R ^ 2) ×ˢ freqs (36 * R ^ 2)).filter
        (fun kl : ℤ × ℤ => |(kl.1 : ℝ) * N + kl.2 * M| ≤ P / L ^ (1000 : ℝ)),
        covCoeff kl.1 kl.2| ≤ 1 / 10000 - 1 / 40000 := fun hNL hML =>
    (cj_one_Q hT hW hP0 hL R hR1 hf hN0 hM0 hN hM hNL hML H).trans herr
  have hN01 : (1 : ℤ) ≤ ((36 * R ^ 2 : ℕ) : ℤ) := by
    exact_mod_cast (by nlinarith [hR1] : 1 ≤ 36 * R ^ 2)
  have hNΛ : P / L ^ (1000 : ℝ) < N → P * L ^ (1000 : ℝ) ≤ N := fun h => by
    have := H 1 0 (by simpa using hN01) (by simp)
    simp only [Int.cast_one, one_mul, Int.cast_zero, zero_mul, add_zero, abs_of_nonneg hN0] at this
    rcases this with h' | h'
    · exact absurd h' (not_le.2 h)
    · exact h'
  have hMΛ : P / L ^ (1000 : ℝ) < M → P * L ^ (1000 : ℝ) ≤ M := fun h => by
    have := H 0 1 (by simp) (by simpa using hN01)
    simp only [Int.cast_one, one_mul, Int.cast_zero, zero_mul, zero_add, abs_of_nonneg hM0] at this
    rcases this with h' | h'
    · exact absurd h' (not_le.2 h)
    · exact h'
  have hL1000 : (10000 : ℝ) ≤ L ^ (1000 : ℝ) := by
    calc (10000 : ℝ) ≤ 100 ^ (2 : ℝ) := by norm_num
      _ ≤ L ^ (2 : ℝ) := Real.rpow_le_rpow (by norm_num) hL (by norm_num)
      _ ≤ L ^ (1000 : ℝ) := Real.rpow_le_rpow_of_exponent_le hL1 (by norm_num)
  have hsmall : 1 / L ^ (1000 : ℝ) ≤ 1 / 10000 :=
    one_div_le_one_div_of_le (by norm_num) hL1000
  refine ⟨?_, ?_, ?_⟩
  · rintro (hs | hs)
    · exact (cj_small_left hW hP0 hL4 1 hN0 hs M).trans hsmall
    · exact (cj_small_right hW hP0 hL4 1 N hM0 (by rwa [pow_one])).trans hsmall
  · intro heN heM a b ha hb haB hbB hab hm
    have hq := qset_sum_eq (e := P / L ^ (1000 : ℝ)) (Λ := P * L ^ (1000 : ℝ))
      (B := L ^ (1 / 100 : ℝ)) (N0 := 36 * R ^ 2) he heΛ hBN hBe (hNΛ heN) (hMΛ heM) ha hb haB
      hbB hab hm H (fun kl => (covCoeff kl.1 kl.2 : ℂ))
    have hqR : ∑ kl ∈ (freqs (36 * R ^ 2) ×ˢ freqs (36 * R ^ 2)).filter
        (fun kl : ℤ × ℤ => |(kl.1 : ℝ) * N + kl.2 * M| ≤ P / L ^ (1000 : ℝ)),
        covCoeff kl.1 kl.2 = ∑ κ ∈ (Finset.Icc (-((36 * R ^ 2 : ℕ) : ℤ))
            ((36 * R ^ 2 : ℕ) : ℤ)).filter
          (fun κ : ℤ => κ ≠ 0 ∧ |κ| * (a : ℤ) ≤ ((36 * R ^ 2 : ℕ) : ℤ) ∧
            |κ| * (b : ℤ) ≤ ((36 * R ^ 2 : ℕ) : ℤ)),
          covCoeff (κ * a) (-(κ * b)) := by
      apply Complex.ofReal_injective
      simpa [Complex.ofReal_sum] using hq
    have hKeq : ∑ κ ∈ (Finset.Icc (-((36 * R ^ 2 : ℕ) : ℤ)) ((36 * R ^ 2 : ℕ) : ℤ)).filter
          (fun κ : ℤ => κ ≠ 0 ∧ |κ| * (a : ℤ) ≤ ((36 * R ^ 2 : ℕ) : ℤ) ∧
            |κ| * (b : ℤ) ≤ ((36 * R ^ 2 : ℕ) : ℤ)),
          covCoeff (κ * a) (-(κ * b)) = -(∑ κ ∈ (Finset.Icc (-((36 * R ^ 2 : ℕ) : ℤ))
            ((36 * R ^ 2 : ℕ) : ℤ)).filter
          (fun κ : ℤ => κ ≠ 0 ∧ |κ| * (a : ℤ) ≤ ((36 * R ^ 2 : ℕ) : ℤ) ∧
            |κ| * (b : ℤ) ≤ ((36 * R ^ 2 : ℕ) : ℤ)),
          1 / (4 * π ^ 2 * (κ : ℝ) ^ 2 * a * b)) := by
      rw [← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun κ _ => ?_
      unfold covCoeff
      push_cast
      rw [show 4 * π ^ 2 * ((κ : ℝ) * a) * (-((κ : ℝ) * b)) =
        -(4 * π ^ 2 * (κ : ℝ) ^ 2 * a * b) by ring, one_div, one_div, inv_neg]
    have h1 := key (hNΛ heN) (hMΛ heM)
    have h2 := hbasel a b ha hb
    rw [hqR, hKeq] at h1
    rw [abs_le] at h1 h2 ⊢
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  · intro heN heM hno
    have hE := qset_eq_empty (e := P / L ^ (1000 : ℝ)) (Λ := P * L ^ (1000 : ℝ))
      (B := L ^ (1 / 100 : ℝ)) (N0 := 36 * R ^ 2) he heΛ hBN hBe (hNΛ heN) (hMΛ heM) hno
    have h1 := key (hNΛ heN) (hMΛ heM)
    rw [hE, Finset.sum_empty, add_zero] at h1
    linarith

end Singmaster
end

section
/- Singmaster.MRSTT.Distance.Prop32 -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Proposition 3.2 as existence statements in `P`

`prop32_two` (part (i), `j ≥ 2`) and `prop32_one` (parts (ii)–(iv), `j = 1`): from
`PrimeEquidistribution`, there is `P₁` such that the covariance estimates of MRSTT
Proposition 3.2 hold for every `P ≥ P₁`. The largeness conditions of `cj_two_le` and
`cj_one_core` are discharged here.
-/

namespace Singmaster

open scoped Real

theorem add_rpow_le_rpow_of_le {L η : ℝ} (hη1 : η ≤ 1 / 4) (hL1 : 1 ≤ L) (hLη : 2 ≤ L ^ η) {x : ℝ}
    (hx : x ≤ L) : x + L ^ (3 / 2 - 2 * η) ≤ L ^ (3 / 2 - η) := by
  have h0 : 0 < L := by linarith
  have h1 : L ^ (3 / 2 - η) = L ^ (3 / 2 - 2 * η) * L ^ η := by
    rw [← Real.rpow_add h0]; ring_nf
  have h2 : L ≤ L ^ (3 / 2 - 2 * η) := by
    calc L = L ^ (1 : ℝ) := (Real.rpow_one L).symm
      _ ≤ L ^ (3 / 2 - 2 * η) := Real.rpow_le_rpow_of_exponent_le hL1 (by linarith)
  have h3 : 0 < L ^ (3 / 2 - 2 * η) := Real.rpow_pos_of_pos h0 _
  rw [h1]
  nlinarith

theorem two_le_rpow_of_ge {L η : ℝ} (hη : 0 < η) (hL : (2 : ℝ) ^ (1 / η) ≤ L) :
    2 ≤ L ^ η := by
  have h : ((2 : ℝ) ^ (1 / η)) ^ η ≤ L ^ η := Real.rpow_le_rpow (by positivity) hL hη.le
  rwa [← Real.rpow_mul (by norm_num), one_div, inv_mul_cancel₀ hη.ne', Real.rpow_one] at h

theorem log_ceil_le {L : ℝ} (hL : 1000 ≤ L) :
    Real.log (36 * (⌈L ^ 2⌉₊ : ℝ) ^ 2) ≤ L := by
  have hL0 : 0 < L := by linarith
  have hL2 : (1 : ℝ) ≤ L ^ 2 := one_le_pow₀ (by linarith)
  have hRle : (⌈L ^ 2⌉₊ : ℝ) ≤ 2 * L ^ 2 := by
    have := Nat.ceil_lt_add_one (show 0 ≤ L ^ 2 by positivity)
    linarith
  have hRpos : (0 : ℝ) < ⌈L ^ 2⌉₊ := by
    have : L ^ 2 ≤ (⌈L ^ 2⌉₊ : ℝ) := Nat.le_ceil _
    linarith
  have h1 : 36 * (⌈L ^ 2⌉₊ : ℝ) ^ 2 ≤ 144 * L ^ 4 := by
    have : (⌈L ^ 2⌉₊ : ℝ) ^ 2 ≤ (2 * L ^ 2) ^ 2 := pow_le_pow_left₀ hRpos.le hRle 2
    nlinarith
  have h2 : Real.log (36 * (⌈L ^ 2⌉₊ : ℝ) ^ 2) ≤ Real.log (144 * L ^ 4) :=
    Real.log_le_log (by positivity) h1
  have h8 : Real.log (144 * L ^ 4) = Real.log 144 + 4 * Real.log L := by
    rw [Real.log_mul (by norm_num) (by positivity), Real.log_pow]; push_cast; ring
  have h3 : Real.log 144 ≤ 143 := by
    have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 144 by norm_num)
    linarith
  have h4 : Real.log L ≤ 2 * Real.sqrt L := by
    have hs : 0 < Real.sqrt L := Real.sqrt_pos.2 hL0
    have : Real.log L = 2 * Real.log (Real.sqrt L) := by
      rw [← Real.log_rpow hs]
      rw [show Real.sqrt L ^ (2 : ℝ) = L by rw [Real.rpow_two, Real.sq_sqrt hL0.le]]
    have h5 := Real.log_le_sub_one_of_pos hs
    linarith
  have h5 : 16 ≤ Real.sqrt L := by
    rw [show (16 : ℝ) = Real.sqrt (16 ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt (by linarith)
  have h6 : Real.sqrt L * Real.sqrt L = L := Real.mul_self_sqrt hL0.le
  have h7 : 8 * Real.sqrt L ≤ L / 2 := by nlinarith
  linarith

theorem le_log_of_ge {P x : ℝ} (hP0 : 0 < P) (h : Real.exp x ≤ P) : x ≤ Real.log P :=
  (Real.le_log_iff_exp_le hP0).2 h

theorem two_rpow_mul_div_lt_mul_rpow {P : ℝ} (hP0 : 0 < P) {L : ℝ} (hL : 100 ≤ L) :
    2 * L ^ (1 / 100 : ℝ) * (P / L ^ (1000 : ℝ)) < P * L ^ (1000 : ℝ) := by
  have hL1 : (1 : ℝ) ≤ L := by linarith
  have hb : 100 ≤ L ^ (1000 : ℝ) := by
    calc (100 : ℝ) ≤ L := hL
      _ = L ^ (1 : ℝ) := (Real.rpow_one L).symm
      _ ≤ L ^ (1000 : ℝ) := Real.rpow_le_rpow_of_exponent_le hL1 (by norm_num)
  have ha : L ^ (1 / 100 : ℝ) ≤ L ^ (1000 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le hL1 (by norm_num)
  have ha0 : 0 < L ^ (1 / 100 : ℝ) := Real.rpow_pos_of_pos (by linarith) _
  have hb0 : 0 < L ^ (1000 : ℝ) := Real.rpow_pos_of_pos (by linarith) _
  rw [mul_div_assoc', div_lt_iff₀ hb0]
  have : 2 * L ^ (1 / 100 : ℝ) < L ^ (1000 : ℝ) * L ^ (1000 : ℝ) := by nlinarith
  nlinarith

theorem prop32_two (hE : PrimeEquidistribution) {η : ℝ} (h0 : 0 < η) (h1 : η ≤ 1 / 4) :
    ∃ P₁ : ℝ, ∀ P : ℝ, P₁ ≤ P → 0 < P ∧ 100 ≤ Real.log P ∧ (primeWindow P).Nonempty ∧
      ∀ (j : ℕ) (N M : ℝ), 2 ≤ j → (j : ℝ) ≤ Real.log P ^ (99 : ℝ) → 0 ≤ N → 0 ≤ M →
        N ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)) →
        M ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)) →
        (N ≤ P / Real.log P ^ (1000 : ℝ) ∨ P * Real.log P ^ (1000 : ℝ) ≤ N) →
        (M ≤ P ^ j / Real.log P ^ (1000 : ℝ) ∨ P ^ j * Real.log P ^ (1000 : ℝ) ≤ M) →
        |cj P j N M| ≤ 400 / Real.log P ^ 2 := by
  obtain ⟨P₀, hP₀e, hP₀⟩ := transfer hE h0 (by linarith)
  refine ⟨max P₀ (Real.exp (max 1000 ((2 : ℝ) ^ (1 / η)))), fun P hP => ?_⟩
  have hPP₀ : P₀ ≤ P := (le_max_left _ _).trans hP
  have hPe : Real.exp (max 1000 ((2 : ℝ) ^ (1 / η))) ≤ P := (le_max_right _ _).trans hP
  have hP0 : 0 < P := lt_of_lt_of_le (Real.exp_pos _) hPe
  have hLm : max 1000 ((2 : ℝ) ^ (1 / η)) ≤ Real.log P := le_log_of_ge hP0 hPe
  have hL1000 : 1000 ≤ Real.log P := (le_max_left _ _).trans hLm
  have hLη : (2 : ℝ) ^ (1 / η) ≤ Real.log P := (le_max_right _ _).trans hLm
  obtain ⟨hW, hT⟩ := hP₀ P hPP₀
  refine ⟨hP0, by linarith, hW, fun j N M hj hjL hN0 hM0 hN hM hNd hMd => ?_⟩
  exact cj_two_le hT hW hP0 (by linarith)
    (add_rpow_le_rpow_of_le h1 (by linarith) (two_le_rpow_of_ge h0 hLη) (log_ceil_le hL1000))
    hj hjL hN0 hM0 hN hM hNd hMd

theorem prop32_one (hE : PrimeEquidistribution) {η : ℝ} (h0 : 0 < η) (h1 : η ≤ 1 / 4) :
    ∃ N0 : ℕ, 4 ≤ N0 ∧ ∃ P₁ : ℝ, ∀ P : ℝ, P₁ ≤ P → 0 < P ∧ 100 ≤ Real.log P ∧
      2 * (N0 : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) ∧ (primeWindow P).Nonempty ∧
      ∀ N M : ℝ, 0 ≤ N → 0 ≤ M →
        N ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)) →
        M ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * η)) →
        (∀ k l : ℤ, |k| ≤ (N0 : ℤ) → |l| ≤ (N0 : ℤ) →
          |(k : ℝ) * N + l * M| ≤ P / Real.log P ^ (1000 : ℝ) ∨
            P * Real.log P ^ (1000 : ℝ) ≤ |(k : ℝ) * N + l * M|) →
        ((N ≤ P / Real.log P ^ (1000 : ℝ) ∨ M ≤ P / Real.log P ^ (1000 : ℝ)) →
            |cj P 1 N M| ≤ 1 / 10000) ∧
        (P / Real.log P ^ (1000 : ℝ) < N → P / Real.log P ^ (1000 : ℝ) < M →
          ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) →
            (b : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) → Nat.Coprime a b →
            |(a : ℝ) * N - b * M| ≤ P / Real.log P ^ (1000 : ℝ) →
            |cj P 1 N M - 1 / (12 * (a : ℝ) * b)| ≤ 1 / 10000) ∧
        (P / Real.log P ^ (1000 : ℝ) < N → P / Real.log P ^ (1000 : ℝ) < M →
          (∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) →
            (b : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) → Nat.Coprime a b →
            P / Real.log P ^ (1000 : ℝ) < |(a : ℝ) * N - b * M|) →
          |cj P 1 N M| ≤ 1 / 10000) := by
  obtain ⟨P₀, hP₀e, hP₀⟩ := transfer hE h0 (by linarith)
  obtain ⟨N₁, hN₁⟩ := basel_main (1 / 40000) (by norm_num)
  set R : ℕ := 10 ^ 7 + N₁ with hRdef
  have hR : 10 ^ 7 ≤ R := Nat.le_add_right _ _
  have hR1 : 1 ≤ R := by omega
  have hN0le : N₁ ≤ 36 * R ^ 2 := by
    have : R ≤ 36 * R ^ 2 := by nlinarith
    omega
  have hN01 : 4 ≤ 36 * R ^ 2 := by nlinarith
  set Cs : ℝ := 6800 + (72 * (R : ℝ) ^ 2 + 24) * 17 / 2 + 24 * (72 * (R : ℝ) ^ 2) ^ 2 with hCs
  refine ⟨36 * R ^ 2, hN01, max P₀ (Real.exp (max (max 1000 ((2 : ℝ) ^ (1 / η)))
    (max (Cs * 40000) (max (36 * (R : ℝ) ^ 2) ((2 * ((36 * R ^ 2 : ℕ) : ℝ)) ^ (100 : ℝ)))))),
    fun P hP => ?_⟩
  have hPP₀ : P₀ ≤ P := (le_max_left _ _).trans hP
  have hPe := (le_max_right _ _).trans hP
  have hP0 : 0 < P := lt_of_lt_of_le (Real.exp_pos _) hPe
  have hLm := le_log_of_ge hP0 hPe
  have hL1000 : 1000 ≤ Real.log P := (le_max_left _ _).trans ((le_max_left _ _).trans hLm)
  have hLη : (2 : ℝ) ^ (1 / η) ≤ Real.log P :=
    (le_max_right _ _).trans ((le_max_left _ _).trans hLm)
  have hLC : Cs * 40000 ≤ Real.log P := (le_max_left _ _).trans ((le_max_right _ _).trans hLm)
  have hLR : 36 * (R : ℝ) ^ 2 ≤ Real.log P :=
    ((le_max_left _ _).trans (le_max_right _ _)).trans ((le_max_right _ _).trans hLm)
  have hLB : (2 * ((36 * R ^ 2 : ℕ) : ℝ)) ^ (100 : ℝ) ≤ Real.log P :=
    ((le_max_right _ _).trans (le_max_right _ _)).trans ((le_max_right _ _).trans hLm)
  have hL0 : 0 < Real.log P := by linarith
  have hBB : 2 * ((36 * R ^ 2 : ℕ) : ℝ) ≤ Real.log P ^ (1 / 100 : ℝ) := by
    have h := Real.rpow_le_rpow (by positivity) hLB (show (0 : ℝ) ≤ 1 / 100 by norm_num)
    rwa [← Real.rpow_mul (by positivity), show (100 : ℝ) * (1 / 100) = 1 by norm_num,
      Real.rpow_one] at h
  obtain ⟨hW, hT⟩ := hP₀ P hPP₀
  have hRpos : (0 : ℝ) < 36 * (R : ℝ) ^ 2 := by
    have : (1 : ℝ) ≤ R := by exact_mod_cast hR1
    positivity
  have hRlog : Real.log (36 * (R : ℝ) ^ 2) ≤ Real.log P := by
    have := Real.log_le_sub_one_of_pos hRpos
    linarith
  refine ⟨hP0, by linarith, hBB, hW, fun N M hN0 hM0 hN hM H => ?_⟩
  refine cj_one_core hT hW hP0 (by linarith) R hR
    (fun a b ha hb => hN₁ (36 * R ^ 2) hN0le a b ha hb) (by linarith)
    (add_rpow_le_rpow_of_le h1 (by linarith) (two_le_rpow_of_ge h0 hLη) hRlog)
    (by linarith) (two_rpow_mul_div_lt_mul_rpow hP0 (by linarith)) hN0 hM0 hN hM ?_
  intro k l hk hl
  exact H k l (by exact_mod_cast hk) (by exact_mod_cast hl)

end Singmaster
end

section
/- Singmaster.MRSTT.Legendre -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# `p`-adic valuations of binomial coefficients through fractional parts

Equations (1.12) and (1.13) of Matomäki–Radziwiłł–Shao–Tao–Teräväinen, *Singmaster's conjecture
in the interior of Pascal's triangle*: for a prime `p` and `k ≤ n`,

  `v_p(C(n, k)) = ∑_{j ≥ 1} ({k / p^j} + {(n - k) / p^j} - {n / p^j})`,

so two solutions of `C(n, k) = C(n', k')` give equal sums for every prime `p`. Mathlib's
`Nat.factorization_choose` counts the carries; each carry is one of the fractional-part terms
(`fract_add_fract_sub_fract`).
-/

namespace Singmaster

open Finset

/-- `{a/q} + {c/q} - {(a+c)/q}` is the carry of `a + c` in base `q > 0`. -/
theorem fract_add_fract_sub_fract (a c : ℕ) {q : ℕ} (hq : 0 < q) :
    Int.fract ((a : ℝ) / q) + Int.fract ((c : ℝ) / q) - Int.fract (((a + c : ℕ) : ℝ) / q) =
      if q ≤ a % q + c % q then 1 else 0 := by
  have hq' : (0 : ℝ) < q := by exact_mod_cast hq
  simp only [Int.fract_div_natCast_eq_div_natCast_mod]
  have h := Nat.add_mod_add_ite a c q
  rw [← add_div, ← sub_div, div_eq_iff hq'.ne']
  split_ifs with hc
  · rw [if_pos hc] at h
    have h' : (((a + c) % q : ℕ) : ℝ) + q = ((a % q : ℕ) : ℝ) + ((c % q : ℕ) : ℝ) := by
      exact_mod_cast h
    linarith
  · rw [if_neg hc, add_zero] at h
    have h' : (((a + c) % q : ℕ) : ℝ) = ((a % q : ℕ) : ℝ) + ((c % q : ℕ) : ℝ) := by
      exact_mod_cast h
    linarith

/-- **Legendre's formula with fractional parts** (MRSTT (1.12)): for a prime `p`, `k ≤ n` and
`log_p n < b`, `v_p(C(n, k)) = ∑_{1 ≤ j < b} ({k/p^j} + {(n-k)/p^j} - {n/p^j})`. -/
theorem factorization_choose_eq_sum_fract {p n k b : ℕ} (hp : p.Prime) (hkn : k ≤ n)
    (hnb : Nat.log p n < b) :
    ((n.choose k).factorization p : ℝ) = ∑ j ∈ Ico 1 b,
      (Int.fract ((k : ℝ) / (p ^ j : ℕ)) + Int.fract (((n - k : ℕ) : ℝ) / (p ^ j : ℕ)) -
        Int.fract ((n : ℝ) / (p ^ j : ℕ))) := by
  rw [Nat.factorization_choose hp hkn hnb, Finset.card_filter, Nat.cast_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  have h := fract_add_fract_sub_fract k (n - k) (pow_pos hp.pos j)
  rw [Nat.add_sub_cancel' hkn] at h
  rw [h]
  split_ifs <;> simp

/-- **Equal binomial coefficients have equal fractional-part sums** (MRSTT (1.13)): if
`C(n, k) = C(n', k')` with `k ≤ n`, `k' ≤ n'`, then for every prime `p` and every `b` with
`log_p n < b` and `log_p n' < b`, the sums of `factorization_choose_eq_sum_fract` agree. -/
theorem sum_fract_eq_of_choose_eq {p n k n' k' b : ℕ} (hp : p.Prime) (hkn : k ≤ n)
    (hkn' : k' ≤ n') (hnb : Nat.log p n < b) (hnb' : Nat.log p n' < b)
    (h : n.choose k = n'.choose k') :
    ∑ j ∈ Ico 1 b, (Int.fract ((k : ℝ) / (p ^ j : ℕ)) +
        Int.fract (((n - k : ℕ) : ℝ) / (p ^ j : ℕ)) - Int.fract ((n : ℝ) / (p ^ j : ℕ))) =
      ∑ j ∈ Ico 1 b, (Int.fract ((k' : ℝ) / (p ^ j : ℕ)) +
        Int.fract (((n' - k' : ℕ) : ℝ) / (p ^ j : ℕ)) - Int.fract ((n' : ℝ) / (p ^ j : ℕ))) := by
  rw [← factorization_choose_eq_sum_fract hp hkn hnb,
    ← factorization_choose_eq_sum_fract hp hkn' hnb', h]

end Singmaster
end

section
/- Singmaster.MRSTT.Distance.Identity -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The covariance identity (MRSTT (3.4))

Taking the covariance of both sides of (1.13) with `{N/p}` over the primes in `primeWindow P`.
-/

namespace Singmaster

open scoped Real
open Finset

theorem avgR_congr {W : Finset ℕ} {f g : ℕ → ℝ} (h : ∀ p ∈ W, f p = g p) :
    avgR W f = avgR W g := by
  unfold avgR
  rw [Finset.sum_congr rfl h]

theorem covW_congr_right {W : Finset ℕ} (f : ℕ → ℝ) {g g' : ℕ → ℝ} (h : ∀ p ∈ W, g p = g' p) :
    covW W f g = covW W f g' := by
  unfold covW
  rw [avgR_congr (g := fun p => f p * g' p) (fun p hp => by rw [h p hp]),
    avgR_congr (g := g') h]

theorem avgR_sum (W : Finset ℕ) (s : Finset ℕ) (g : ℕ → ℕ → ℝ) :
    avgR W (fun p => ∑ j ∈ s, g j p) = ∑ j ∈ s, avgR W (g j) := by
  unfold avgR
  rw [Finset.sum_comm, Finset.mul_sum]

theorem covW_sum_right (W : Finset ℕ) (f : ℕ → ℝ) (s : Finset ℕ) (g : ℕ → ℕ → ℝ) :
    covW W f (fun p => ∑ j ∈ s, g j p) = ∑ j ∈ s, covW W f (g j) := by
  unfold covW
  simp only [Finset.mul_sum]
  rw [avgR_sum, avgR_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]

theorem covW_add_sub_right (W : Finset ℕ) (f u v w : ℕ → ℝ) :
    covW W f (fun p => u p + v p - w p) = covW W f u + covW W f v - covW W f w := by
  unfold covW
  have e1 : (fun p => f p * (u p + v p - w p)) =
      fun p => (f p * u p + f p * v p) - f p * w p := by funext p; ring
  rw [e1, avgR_sub, avgR_add, show (fun p => u p + v p - w p) =
    fun p => (u p + v p) - w p from rfl, avgR_sub, avgR_add]
  ring

/-- The identity (c1) summed over `j`. -/
theorem cov_identity {P : ℝ} {n m n' m' : ℕ} (hmn : m ≤ n) (hmn' : m' ≤ n')
    (hc : n.choose m = n'.choose m') (J : ℕ)
    (hJ : ∀ p ∈ primeWindow P, Nat.log p n < J + 1 ∧ Nat.log p n' < J + 1) (N : ℝ) :
    ∑ j ∈ Ico 1 (J + 1), (cj P j N m + cj P j N ((n : ℝ) - m) - cj P j N n) =
      ∑ j ∈ Ico 1 (J + 1), (cj P j N m' + cj P j N ((n' : ℝ) - m') - cj P j N n') := by
  set W := primeWindow P
  set f : ℕ → ℝ := fun p => Int.fract (N / p)
  have key : ∀ (a b : ℕ) (hab : b ≤ a),
      ∑ j ∈ Ico 1 (J + 1), (cj P j N b + cj P j N ((a : ℝ) - b) - cj P j N a) =
      covW W f (fun p => ∑ j ∈ Ico 1 (J + 1), (Int.fract ((b : ℝ) / (p : ℝ) ^ j) +
        Int.fract (((a : ℝ) - b) / (p : ℝ) ^ j) - Int.fract ((a : ℝ) / (p : ℝ) ^ j))) := by
    intro a b hab
    rw [covW_sum_right W f (Ico 1 (J + 1)) (fun j p => Int.fract ((b : ℝ) / (p : ℝ) ^ j) +
        Int.fract (((a : ℝ) - b) / (p : ℝ) ^ j) - Int.fract ((a : ℝ) / (p : ℝ) ^ j))]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [covW_add_sub_right]
    rfl
  rw [key n m hmn, key n' m' hmn']
  refine covW_congr_right f fun p hp => ?_
  obtain ⟨-, hpp⟩ := mem_primeWindow hp
  obtain ⟨h1, h2⟩ := hJ p hp
  have h := sum_fract_eq_of_choose_eq hpp hmn hmn' h1 h2 hc
  simp only [Nat.cast_pow, Nat.cast_sub hmn, Nat.cast_sub hmn'] at h
  exact h

end Singmaster
end

section
/- Singmaster.MRSTT.Distance.Casework -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Case analysis of MRSTT Section 3

The pure inequality bookkeeping of the three-case contradiction of MRSTT Section 3, abstracted
from the analytic covariance input (Proposition 3.2) and the arithmetic input (Lemma 3.1).
-/

namespace Singmaster

/-- The six numbers `m, n - m, n, m', n' - m', n'` of MRSTT Section 3. -/
def Six (m m' n n' N : ℝ) : Prop :=
  N = m ∨ N = n - m ∨ N = n ∨ N = m' ∨ N = n' - m' ∨ N = n'

set_option maxHeartbeats 4000000 in
-- The whole three-case argument is one large theorem; it needs more than the default heartbeats.
theorem distance_casework (m m' n n' e G Λ B δ : ℝ) (c : ℝ → ℝ → ℝ)
    (hm' : 0 ≤ m') (hmm' : m' < m) (hmn : 2 * m ≤ n) (hm'n' : 2 * m' ≤ n') (hnn' : n < n')
    (he : 0 < e) (heG : e < G) (hB : 8 ≤ B) (hΛ : 8 * B * e < Λ)
    (hδ0 : 0 < δ) (hδ : δ ≤ 1 / 10000)
    -- Lemma 3.1 (ii) for j = 1: dichotomy for small integer combinations
    (hD : ∀ a a' b b' : ℤ, |(a : ℝ)| ≤ B → |(a' : ℝ)| ≤ B → |(b : ℝ)| ≤ B → |(b' : ℝ)| ≤ B →
      |(a : ℝ) * m + a' * m' + b * n + b' * n'| ≤ e ∨
        Λ ≤ |(a : ℝ) * m + a' * m' + b * n + b' * n'|)
    -- Lemma 3.1 (iii): separation
    (hS : G ≤ m - m' ∨ (G ≤ m' ∧ G ≤ n' - n))
    -- Proposition 3.2 (ii): a number `≈ 0` has tiny covariance
    (hcii : ∀ N M : ℝ, Six m m' n n' N → Six m m' n n' M → (N ≤ e ∨ M ≤ e) → |c N M| ≤ δ)
    -- Proposition 3.2 (iii): coprime proportionality `aN ≈ bM` gives `1/(12ab)`
    (hciii : ∀ N M : ℝ, Six m m' n n' N → Six m m' n n' M → e < N → e < M →
      ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ B → (b : ℝ) ≤ B → Nat.Coprime a b →
        |(a : ℝ) * N - b * M| ≤ e → |c N M - 1 / (12 * a * b)| ≤ δ)
    -- Proposition 3.2 (iv): no such proportionality gives tiny covariance
    (hciv : ∀ N M : ℝ, Six m m' n n' N → Six m m' n n' M → e < N → e < M →
      (∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ B → (b : ℝ) ≤ B → Nat.Coprime a b →
        e < |(a : ℝ) * N - b * M|) → |c N M| ≤ δ)
    -- identity (c1): covariance of both sides of (1.13) with {N/p}
    (hcid : ∀ N : ℝ, Six m m' n n' N →
      |(c N m + c N (n - m) - c N n) - (c N m' + c N (n' - m') - c N n')| ≤ δ) :
    False := by
  have hB0 : (0 : ℝ) < B := by linarith
  have hBe : (B + 1) * e < Λ := by
    have : 0 ≤ e * (7 * B - 1) := mul_nonneg he.le (by linarith)
    nlinarith
  -- closure of the dichotomy
  have hcl : ∀ (a a' b b' : ℤ) (y : ℝ), |(a : ℝ)| ≤ B → |(a' : ℝ)| ≤ B → |(b : ℝ)| ≤ B →
      |(b' : ℝ)| ≤ B → y = a * m + a' * m' + b * n + b' * n' → |y| ≤ (B + 1) * e → |y| ≤ e := by
    intro a a' b b' y ha ha' hb hb' hy hye
    have h := hD a a' b b' ha ha' hb hb'
    rw [← hy] at h
    rcases h with h | h
    · exact h
    · exfalso; linarith
  have s1 : Six m m' n n' m := Or.inl rfl
  have s2 : Six m m' n n' (n - m) := Or.inr (Or.inl rfl)
  have s3 : Six m m' n n' n := Or.inr (Or.inr (Or.inl rfl))
  have s4 : Six m m' n n' m' := Or.inr (Or.inr (Or.inr (Or.inl rfl)))
  have s5 : Six m m' n n' (n' - m') := Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
  have s6 : Six m m' n n' n' := Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl))))
  -- lower bound
  have hL : ∀ N M : ℝ, Six m m' n n' N → Six m m' n n' M → -δ ≤ c N M := by
    intro N M hN hM
    by_cases h1 : N ≤ e ∨ M ≤ e
    · have := (abs_le.mp (hcii N M hN hM h1)).1
      linarith
    · push Not at h1
      by_cases h2 : ∃ a b : ℕ, 1 ≤ a ∧ 1 ≤ b ∧ (a : ℝ) ≤ B ∧ (b : ℝ) ≤ B ∧ Nat.Coprime a b ∧
          |(a : ℝ) * N - b * M| ≤ e
      · obtain ⟨a, b, ha, hb, haB, hbB, hab, h⟩ := h2
        have h3 := (abs_le.mp (hciii N M hN hM h1.1 h1.2 a b ha hb haB hbB hab h)).1
        have ha' : (0 : ℝ) < a := Nat.cast_pos.mpr ha
        have hb' : (0 : ℝ) < b := Nat.cast_pos.mpr hb
        have hpos : (0 : ℝ) < 1 / (12 * a * b) :=
          div_pos one_pos (mul_pos (mul_pos (by norm_num) ha') hb')
        linarith
      · push Not at h2
        have := (abs_le.mp (hciv N M hN hM h1.1 h1.2
          (fun a b ha hb haB hbB hab => h2 a b ha hb haB hbB hab))).1
        linarith
  -- generic upper bound
  have hU : ∀ N M r : ℝ, Six m m' n n' N → Six m m' n n' M → e < N → e < M → 0 ≤ r →
      (∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ B → (b : ℝ) ≤ B → Nat.Coprime a b →
        |(a : ℝ) * N - b * M| ≤ e → 1 / (12 * (a : ℝ) * b) ≤ r) → c N M ≤ r + δ := by
    intro N M r hN hM hNe hMe hr hmatch
    by_cases h2 : ∃ a b : ℕ, 1 ≤ a ∧ 1 ≤ b ∧ (a : ℝ) ≤ B ∧ (b : ℝ) ≤ B ∧ Nat.Coprime a b ∧
        |(a : ℝ) * N - b * M| ≤ e
    · obtain ⟨a, b, ha, hb, haB, hbB, hab, h⟩ := h2
      have h3 := (abs_le.mp (hciii N M hN hM hNe hMe a b ha hb haB hbB hab h)).2
      have h4 := hmatch a b ha hb haB hbB hab h
      linarith
    · push Not at h2
      have := (abs_le.mp (hciv N M hN hM hNe hMe
        (fun a b ha hb haB hbB hab => h2 a b ha hb haB hbB hab))).2
      linarith
  have hinv : ∀ (a b : ℕ) (k : ℝ), 0 < k → k ≤ (a : ℝ) * b →
      1 / (12 * (a : ℝ) * b) ≤ 1 / (12 * k) := by
    intro a b k hk hkab
    apply one_div_le_one_div_of_le (by linarith)
    rw [mul_assoc]
    linarith
  have hU1 : ∀ N M : ℝ, Six m m' n n' N → Six m m' n n' M → e < N → e < M → e < |N - M| →
      c N M ≤ 1 / 24 + δ := by
    intro N M hN hM hNe hMe hNM
    apply hU N M _ hN hM hNe hMe (by norm_num)
    intro a b ha hb haB hbB hab h
    by_cases h2 : 2 ≤ a * b
    · have h2' : (2 : ℝ) ≤ (a : ℝ) * b := by exact_mod_cast h2
      have := hinv a b 2 (by norm_num) h2'
      have h24 : (12 : ℝ) * 2 = 24 := by norm_num
      rw [h24] at this
      exact this
    · exfalso
      have h1 : a * b = 1 := by
        have : 0 < a * b := Nat.mul_pos ha hb
        omega
      obtain ⟨rfl, rfl⟩ := mul_eq_one.mp h1
      norm_num at h
      linarith
  have hU2 : ∀ N M : ℝ, Six m m' n n' N → Six m m' n n' M → e < N → e < M → e < |N - M| →
      e < |2 * N - M| → e < |N - 2 * M| → c N M ≤ 1 / 36 + δ := by
    intro N M hN hM hNe hMe hNM h2NM hN2M
    apply hU N M _ hN hM hNe hMe (by norm_num)
    intro a b ha hb haB hbB hab h
    by_cases h2 : 3 ≤ a * b
    · have h2' : (3 : ℝ) ≤ (a : ℝ) * b := by exact_mod_cast h2
      have := hinv a b 3 (by norm_num) h2'
      have h24 : (12 : ℝ) * 3 = 36 := by norm_num
      rw [h24] at this
      exact this
    · exfalso
      push Not at h2
      have ha2 : a ≤ 2 := by
        by_contra hh
        push Not at hh
        have : 3 ≤ a * b := by nlinarith
        omega
      have hb2 : b ≤ 2 := by
        by_contra hh
        push Not at hh
        have : 3 ≤ a * b := by nlinarith
        omega
      interval_cases a <;> interval_cases b <;> norm_num at h h2 <;> linarith
  have hE : ∀ N : ℝ, Six m m' n n' N → e < N → |c N N - 1 / 12| ≤ δ := by
    intro N hN hNe
    have := hciii N N hN hN hNe hNe 1 1 le_rfl le_rfl (by push_cast; linarith)
      (by push_cast; linarith) (by norm_num)
      (by simp only [Nat.cast_one, one_mul, sub_self, abs_zero]; exact he.le)
    norm_num at this
    exact this
  have hswap : ∀ N M M' : ℝ, Six m m' n n' N → Six m m' n n' M → Six m m' n n' M' →
      e < N → e < M → e < M' →
      (∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ B → (b : ℝ) ≤ B → Nat.Coprime a b →
        (|(a : ℝ) * N - b * M| ≤ e ↔ |(a : ℝ) * N - b * M'| ≤ e)) →
      |c N M - c N M'| ≤ 2 * δ := by
    intro N M M' hN hM hM' hNe hMe hM'e hiff
    by_cases h2 : ∃ a b : ℕ, 1 ≤ a ∧ 1 ≤ b ∧ (a : ℝ) ≤ B ∧ (b : ℝ) ≤ B ∧ Nat.Coprime a b ∧
        |(a : ℝ) * N - b * M| ≤ e
    · obtain ⟨a, b, ha, hb, haB, hbB, hab, h⟩ := h2
      have h' := (hiff a b ha hb haB hbB hab).mp h
      obtain ⟨e1, e1'⟩ := abs_le.mp (hciii N M hN hM hNe hMe a b ha hb haB hbB hab h)
      obtain ⟨e2, e2'⟩ := abs_le.mp (hciii N M' hN hM' hNe hM'e a b ha hb haB hbB hab h')
      rw [abs_le]
      constructor <;> linarith
    · push Not at h2
      have h2' : ∀ a b : ℕ, 1 ≤ a → 1 ≤ b → (a : ℝ) ≤ B → (b : ℝ) ≤ B → Nat.Coprime a b →
          e < |(a : ℝ) * N - b * M'| := by
        intro a b ha hb haB hbB hab
        by_contra hcon
        push Not at hcon
        have := (hiff a b ha hb haB hbB hab).mpr hcon
        have := h2 a b ha hb haB hbB hab
        linarith
      obtain ⟨e1, e1'⟩ := abs_le.mp (hciv N M hN hM hNe hMe
        (fun a b ha hb haB hbB hab => h2 a b ha hb haB hbB hab))
      obtain ⟨e2, e2'⟩ := abs_le.mp (hciv N M' hN hM' hNe hM'e h2')
      rw [abs_le]
      constructor <;> linarith
  -- the three cases
  rcases le_or_gt m' e with hc1 | hc1
  · -- Case 1: `m' ≈ 0`
    have hme : e < m := by
      rcases hS with h | h
      · linarith
      · linarith [h.1]
    have hn1 : e < n - m := by linarith
    have hn2 : e < n := by linarith
    have hn3 : e < n' - m' := by linarith
    have hn4 : e < n' := by linarith
    obtain ⟨hc0a, hc0b⟩ := abs_le.mp (hcid m s1)
    obtain ⟨hcm'a, hcm'b⟩ := abs_le.mp (hcii m m' s1 s4 (Or.inr hc1))
    obtain ⟨hcmma, hcmmb⟩ := abs_le.mp (hE m s1 hme)
    have hcmn1 := hL m (n - m) s1 s2
    obtain ⟨hsw1, hsw2⟩ := abs_le.mp (hswap m (n' - m') n' s1 s5 s6 hme hn3 hn4 (by
      intro a b ha hb haB hbB hab
      have ha0 : (0 : ℝ) ≤ a := Nat.cast_nonneg a
      have hb0 : (0 : ℝ) ≤ b := Nat.cast_nonneg b
      have hbm : (b : ℝ) * m' ≤ B * e := mul_le_mul hbB hc1 hm' hB0.le
      have hbm0 : 0 ≤ (b : ℝ) * m' := mul_nonneg hb0 hm'
      constructor
      · intro h
        refine hcl a 0 0 (-(b : ℤ)) _ (by simpa using haB) (by simp; linarith)
          (by simp; linarith) (by simpa using hbB) (by push_cast; ring) ?_
        obtain ⟨h1, h2⟩ := abs_le.mp h
        rw [abs_le]
        constructor <;> nlinarith
      · intro h
        refine hcl a (b : ℤ) 0 (-(b : ℤ)) _ (by simpa using haB) (by simpa using hbB)
          (by simp; linarith) (by simpa using hbB) (by push_cast; ring) ?_
        obtain ⟨h1, h2⟩ := abs_le.mp h
        rw [abs_le]
        constructor <;> nlinarith))
    have hu := hU1 m n s1 s3 hme hn2 (by
      rw [abs_of_neg (by linarith)]
      linarith)
    linarith
  rcases le_or_gt (m - m') e with hc2 | hc2
  · -- Case 3: `m ≈ m'`, `m' ≉ 0`
    have hnn'e : e < n' - n := by
      rcases hS with h | h
      · linarith
      · linarith [h.2]
    have hme : e < m := by linarith
    have hn1 : e < n - m := by linarith
    have hn2 : e < n := by linarith
    have hn3 : e < n' - m' := by linarith
    have hn4 : e < n' := by linarith
    obtain ⟨hc0a, hc0b⟩ := abs_le.mp (hcid n s3)
    obtain ⟨hsw1, hsw2⟩ := abs_le.mp (hswap n m m' s3 s1 s4 hn2 hme hc1 (by
      intro a b ha hb haB hbB hab
      have hb0 : (0 : ℝ) ≤ b := Nat.cast_nonneg b
      have hbm : (b : ℝ) * (m - m') ≤ B * e := mul_le_mul hbB hc2 (by linarith) hB0.le
      have hbm0 : 0 ≤ (b : ℝ) * (m - m') := mul_nonneg hb0 (by linarith)
      constructor
      · intro h
        refine hcl 0 (-(b : ℤ)) a 0 _ (by simp; linarith) (by simpa using hbB)
          (by simpa using haB) (by simp; linarith) (by push_cast; ring) ?_
        obtain ⟨h1, h2⟩ := abs_le.mp h
        rw [abs_le]
        constructor <;> nlinarith
      · intro h
        refine hcl (-(b : ℤ)) 0 a 0 _ (by simpa using hbB) (by simp; linarith)
          (by simpa using haB) (by simp; linarith) (by push_cast; ring) ?_
        obtain ⟨h1, h2⟩ := abs_le.mp h
        rw [abs_le]
        constructor <;> nlinarith))
    obtain ⟨hnna, hnnb⟩ := abs_le.mp (hE n s3 hn2)
    have hL5 := hL n (n' - m') s3 s5
    have hsum : 1 / 12 - 5 * δ ≤ c n (n - m) + c n n' := by linarith
    by_cases e1 : |n - 2 * (n - m)| ≤ e
    · by_cases e2 : |2 * n - n'| ≤ e
      · obtain ⟨e1a, e1b⟩ := abs_le.mp e1
        obtain ⟨e2a, e2b⟩ := abs_le.mp e2
        have v1 := hciii n (n - m) s3 s2 hn2 hn1 1 2 le_rfl (by norm_num)
          (by push_cast; linarith) (by push_cast; linarith) (by norm_num) (by
            push_cast; rw [abs_le]; constructor <;> linarith)
        have v2 := hciii n n' s3 s6 hn2 hn4 2 1 (by norm_num) le_rfl
          (by push_cast; linarith) (by push_cast; linarith) (by norm_num) (by
            push_cast; rw [abs_le]; constructor <;> linarith)
        have hy : |3 * n - 2 * (n' - m')| ≤ e := by
          refine hcl 0 2 3 (-2) _ (by simp; linarith) (by simp; linarith) (by simp; linarith)
            (by simp; linarith) (by push_cast; ring) ?_
          rw [abs_le]
          constructor <;> nlinarith
        have v3 := hciii n (n' - m') s3 s5 hn2 hn3 3 2 (by norm_num) (by norm_num)
          (by push_cast; linarith) (by push_cast; linarith) (by norm_num) (by
            push_cast; rw [abs_le]; obtain ⟨y1, y2⟩ := abs_le.mp hy; constructor <;> linarith)
        norm_num at v1 v2 v3
        obtain ⟨v1a, v1b⟩ := abs_le.mp v1
        obtain ⟨v2a, v2b⟩ := abs_le.mp v2
        obtain ⟨v3a, v3b⟩ := abs_le.mp v3
        linarith
      · push Not at e2
        have u1 := hU1 n (n - m) s3 s2 hn2 hn1 (by
          rw [abs_of_pos (by linarith)]; linarith)
        have u2 := hU2 n n' s3 s6 hn2 hn4 (by
          rw [abs_of_neg (by linarith)]; linarith) e2 (by
          rw [abs_of_neg (by linarith)]; linarith)
        linarith
    · push Not at e1
      have u1 := hU2 n (n - m) s3 s2 hn2 hn1 (by
          rw [abs_of_pos (by linarith)]; linarith) (by
          rw [abs_of_pos (by linarith)]; linarith) e1
      have u2 := hU1 n n' s3 s6 hn2 hn4 (by
          rw [abs_of_neg (by linarith)]; linarith)
      linarith
  · -- Case 2: `m ≉ m'`, `m' ≉ 0`
    have hme : e < m := by linarith
    have hn1 : e < n - m := by linarith
    have hn2 : e < n := by linarith
    have hn3 : e < n' - m' := by linarith
    have hn4 : e < n' := by linarith
    obtain ⟨hc0a, hc0b⟩ := abs_le.mp (hcid m' s4)
    obtain ⟨hmma, hmmb⟩ := abs_le.mp (hE m' s4 hc1)
    have hcn := hL m' n s4 s3
    have hL5 := hL m' (n' - m') s4 s5
    have hdiff : -2 * δ ≤ c m' (n' - m') - c m' n' := by
      by_cases h : ∃ a b : ℕ, 1 ≤ a ∧ 1 ≤ b ∧ (a : ℝ) ≤ B ∧ (b : ℝ) ≤ B ∧ Nat.Coprime a b ∧
          |(a : ℝ) * m' - b * n'| ≤ e
      · obtain ⟨a, b, ha, hb, haB, hbB, hab, h⟩ := h
        obtain ⟨h1, h2⟩ := abs_le.mp h
        have hb0 : (0 : ℝ) ≤ b := Nat.cast_nonneg b
        have hba : b < a := by
          by_contra hh
          push Not at hh
          have h3 : (a : ℝ) ≤ b := Nat.cast_le.mpr hh
          have h4 : (a : ℝ) * m' ≤ b * m' := mul_le_mul_of_nonneg_right h3 hm'
          have h5 : (1 : ℝ) * m' ≤ b * m' :=
            mul_le_mul_of_nonneg_right (by exact_mod_cast hb) hm'
          have h6 : (b : ℝ) * (2 * m') ≤ b * n' := mul_le_mul_of_nonneg_left hm'n' hb0
          linarith
        have hd : ((a - b : ℕ) : ℝ) = a - b := Nat.cast_sub hba.le
        have hdle : ((a - b : ℕ) : ℝ) ≤ a := by rw [hd]; linarith
        have hdpos : (0 : ℝ) < ((a - b : ℕ) : ℝ) := Nat.cast_pos.mpr (by omega)
        have hcop : Nat.Coprime (a - b) b := (Nat.coprime_sub_self_left hba.le).mpr hab
        have v1 := hciii m' (n' - m') s4 s5 hc1 hn3 (a - b) b (by omega) hb
          (by linarith) hbB hcop (by
            rw [hd, abs_le]
            constructor <;> nlinarith)
        have v2 := hciii m' n' s4 s6 hc1 hn4 a b ha hb haB hbB hab h
        obtain ⟨v1a, v1b⟩ := abs_le.mp v1
        obtain ⟨v2a, v2b⟩ := abs_le.mp v2
        have ha0 : (0 : ℝ) < a := Nat.cast_pos.mpr ha
        have hb1 : (0 : ℝ) < b := Nat.cast_pos.mpr hb
        have hle : 1 / (12 * (a : ℝ) * b) ≤ 1 / (12 * ((a - b : ℕ) : ℝ) * b) := by
          apply one_div_le_one_div_of_le (by positivity)
          have : ((a - b : ℕ) : ℝ) * b ≤ a * b := mul_le_mul_of_nonneg_right hdle hb0
          nlinarith
        linarith
      · push Not at h
        have := abs_le.mp (hciv m' n' s4 s6 hc1 hn4
          (fun a b ha hb haB hbB hab => h a b ha hb haB hbB hab))
        linarith [this.1, this.2]
    have hCsum : 1 / 12 - 4 * δ ≤ c m' m + c m' (n - m) - c m' n := by linarith
    by_cases e1 : |m - 2 * m'| ≤ e
    · by_cases e2 : |n - m - 2 * m'| ≤ e
      · obtain ⟨e1a, e1b⟩ := abs_le.mp e1
        obtain ⟨e2a, e2b⟩ := abs_le.mp e2
        have hy : |4 * m' - n| ≤ e := by
          have : |n - 4 * m'| ≤ e := by
            refine hcl 0 (-4) 1 0 _ (by simp; linarith) (by simp; linarith) (by simp; linarith)
              (by simp; linarith) (by push_cast; ring) ?_
            rw [abs_le]
            constructor <;> nlinarith
          rw [abs_sub_comm]
          exact this
        have v1 := hciii m' m s4 s1 hc1 hme 2 1 (by norm_num) le_rfl
          (by push_cast; linarith) (by push_cast; linarith) (by norm_num) (by
            push_cast; rw [abs_le]; constructor <;> linarith)
        have v2 := hciii m' (n - m) s4 s2 hc1 hn1 2 1 (by norm_num) le_rfl
          (by push_cast; linarith) (by push_cast; linarith) (by norm_num) (by
            push_cast; rw [abs_le]; constructor <;> linarith)
        have v3 := hciii m' n s4 s3 hc1 hn2 4 1 (by norm_num) le_rfl
          (by push_cast; linarith) (by push_cast; linarith) (by norm_num) (by
            push_cast; rw [abs_le]; obtain ⟨y1, y2⟩ := abs_le.mp hy; constructor <;> linarith)
        norm_num at v1 v2 v3
        obtain ⟨v1a, v1b⟩ := abs_le.mp v1
        obtain ⟨v2a, v2b⟩ := abs_le.mp v2
        obtain ⟨v3a, v3b⟩ := abs_le.mp v3
        linarith
      · push Not at e2
        have u1 := hU1 m' m s4 s1 hc1 hme (by
          rw [abs_of_neg (by linarith)]; linarith)
        have u2 := hU2 m' (n - m) s4 s2 hc1 hn1 (by
          rw [abs_of_neg (by linarith)]; linarith) (by
          rw [abs_sub_comm]; exact e2) (by
          rw [abs_of_neg (by linarith)]; linarith)
        linarith
    · push Not at e1
      have u1 := hU2 m' m s4 s1 hc1 hme (by
          rw [abs_of_neg (by linarith)]; linarith) (by
          rw [abs_sub_comm]; exact e1) (by
          rw [abs_of_neg (by linarith)]; linarith)
      have u2 := hU1 m' (n - m) s4 s2 hc1 hn1 (by
          rw [abs_of_neg (by linarith)]; linarith)
      linarith

end Singmaster
end

section
/- Singmaster.MRSTT.Distance.IdentityBound -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The covariance identity (c1) with the error from `j ≥ 2` (MRSTT (3.4))

`identity_bound`: if `C(n, m) = C(n', m')` and all covariances `c_j` with `2 ≤ j ≤ log^{99} P`
are `≤ 400 / log² P`, then the alternating sum of the six covariances `c_1(N, ·)` at
`m, n - m, n` and `m', n' - m', n'` is at most `10⁻⁴`. This is the covariance identity
(`cov_identity`, from Legendre's formula) after dropping the terms `j ≥ 2`.
-/

namespace Singmaster

open scoped Real
open Finset

theorem identity_bound {P : ℝ} {n m n' m' : ℕ} (hP0 : 0 < P) (hL : 100000 ≤ Real.log P)
    (hmn : m ≤ n) (hmn' : m' ≤ n') (hc : n.choose m = n'.choose m') (hnn' : n ≤ n')
    (hn' : (n' : ℝ) ≤ Real.exp (Real.log P * Real.sqrt (Real.log P)))
    (hbound : ∀ (j : ℕ), 2 ≤ j → (j : ℝ) ≤ Real.log P ^ (99 : ℝ) → ∀ N M : ℝ,
      Six m m' n n' N → Six m m' n n' M → |cj P j N M| ≤ 400 / Real.log P ^ 2)
    {N : ℝ} (hN : Six (m : ℝ) m' n n' N) :
    |(cj P 1 N m + cj P 1 N ((n : ℝ) - m) - cj P 1 N n) -
      (cj P 1 N m' + cj P 1 N ((n' : ℝ) - m') - cj P 1 N n')| ≤ 1 / 10000 := by
  set L := Real.log P with hLdef
  have hL0 : 0 < L := by linarith
  set J : ℕ := ⌊Real.sqrt L⌋₊ with hJdef
  have hsq0 : 0 ≤ Real.sqrt L := Real.sqrt_nonneg _
  have hJle : (J : ℝ) ≤ Real.sqrt L := Nat.floor_le hsq0
  have hJlt : Real.sqrt L < J + 1 := Nat.lt_floor_add_one _
  have hsq1 : 1 ≤ Real.sqrt L := by
    rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt (by linarith)
  have hsqL : Real.sqrt L ≤ L := by
    have := Real.mul_self_sqrt hL0.le
    nlinarith
  have hJ1 : 1 ≤ J := Nat.le_floor (by simpa using hsq1)
  have hJ : ∀ p ∈ primeWindow P, Nat.log p n < J + 1 ∧ Nat.log p n' < J + 1 := by
    intro p hp
    obtain ⟨hpP, hpp⟩ := mem_primeWindow hp
    have hPJ : (n' : ℝ) < (P : ℝ) ^ (J + 1) := by
      have h1 : (P : ℝ) ^ (J + 1) = Real.exp (((J + 1 : ℕ) : ℝ) * L) := by
        rw [Real.exp_nat_mul, hLdef, Real.exp_log hP0]
      rw [h1]
      refine lt_of_le_of_lt hn' (Real.exp_lt_exp.2 ?_)
      push_cast
      nlinarith
    have hpJ : (n' : ℝ) < (p : ℝ) ^ (J + 1) :=
      lt_of_lt_of_le hPJ (pow_le_pow_left₀ hP0.le hpP _)
    have hpJ' : n' < p ^ (J + 1) := by exact_mod_cast hpJ
    exact ⟨Nat.log_lt_of_lt_pow' (Nat.succ_ne_zero J) (lt_of_le_of_lt hnn' hpJ'),
      Nat.log_lt_of_lt_pow' (Nat.succ_ne_zero J) hpJ'⟩
  have hid := cov_identity (P := P) hmn hmn' hc J hJ N
  rw [Finset.sum_eq_sum_Ico_succ_bot (by omega : 1 < J + 1),
    Finset.sum_eq_sum_Ico_succ_bot (by omega : 1 < J + 1)] at hid
  have hbd : ∀ j ∈ Ico (1 + 1) (J + 1),
      |cj P j N m + cj P j N ((n : ℝ) - m) - cj P j N n| ≤ 3 * (400 / L ^ 2) ∧
      |cj P j N m' + cj P j N ((n' : ℝ) - m') - cj P j N n'| ≤ 3 * (400 / L ^ 2) := by
    intro j hj
    obtain ⟨hj1, hj2⟩ := Finset.mem_Ico.1 hj
    have hjL : (j : ℝ) ≤ L ^ (99 : ℝ) := by
      have : (j : ℝ) ≤ L := by
        have : (j : ℝ) ≤ J := by exact_mod_cast (by omega : j ≤ J)
        linarith
      calc (j : ℝ) ≤ L := this
        _ = L ^ (1 : ℝ) := (Real.rpow_one L).symm
        _ ≤ L ^ (99 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
    have hs : ∀ M : ℝ, Six (m : ℝ) m' n n' M → |cj P j N M| ≤ 400 / L ^ 2 :=
      fun M hM => hbound j (by omega) hjL N M hN hM
    have s1 : Six (m : ℝ) m' n n' (m : ℝ) := Or.inl rfl
    have s2 : Six (m : ℝ) m' n n' ((n : ℝ) - m) := Or.inr (Or.inl rfl)
    have s3 : Six (m : ℝ) m' n n' (n : ℝ) := Or.inr (Or.inr (Or.inl rfl))
    have s4 : Six (m : ℝ) m' n n' (m' : ℝ) := Or.inr (Or.inr (Or.inr (Or.inl rfl)))
    have s5 : Six (m : ℝ) m' n n' ((n' : ℝ) - m') :=
      Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))
    have s6 : Six (m : ℝ) m' n n' (n' : ℝ) :=
      Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl))))
    have a1 := hs _ s1
    have a2 := hs _ s2
    have a3 := hs _ s3
    have a4 := hs _ s4
    have a5 := hs _ s5
    have a6 := hs _ s6
    rw [abs_le] at a1 a2 a3 a4 a5 a6
    constructor <;> rw [abs_le] <;> constructor <;> linarith [a1.1, a1.2, a2.1, a2.2, a3.1, a3.2,
      a4.1, a4.2, a5.1, a5.2, a6.1, a6.2]
  have hsumb : ∀ (f : ℕ → ℝ), (∀ j ∈ Ico (1 + 1) (J + 1), |f j| ≤ 3 * (400 / L ^ 2)) →
      |∑ j ∈ Ico (1 + 1) (J + 1), f j| ≤ J * (3 * (400 / L ^ 2)) := by
    intro f hf
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    refine (Finset.sum_le_sum hf).trans ?_
    rw [Finset.sum_const, Nat.card_Ico, nsmul_eq_mul]
    have : ((J + 1 - (1 + 1) : ℕ) : ℝ) ≤ J := by
      exact_mod_cast (by omega : J + 1 - (1 + 1) ≤ J)
    exact mul_le_mul_of_nonneg_right this (by positivity)
  have h1 := hsumb (fun j => cj P j N m + cj P j N ((n : ℝ) - m) - cj P j N n)
    (fun j hj => (hbd j hj).1)
  have h2 := hsumb (fun j => cj P j N m' + cj P j N ((n' : ℝ) - m') - cj P j N n')
    (fun j hj => (hbd j hj).2)
  have hfin : (J : ℝ) * (3 * (400 / L ^ 2)) * 2 ≤ 1 / 10000 := by
    have hJL : (J : ℝ) ≤ L / 316 := by
      have hs316 : 316 ≤ Real.sqrt L := by
        rw [show (316 : ℝ) = Real.sqrt (316 ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
        exact Real.sqrt_le_sqrt (by linarith)
      have := Real.mul_self_sqrt hL0.le
      nlinarith
    have hL2 : 0 < L ^ 2 := by positivity
    calc (J : ℝ) * (3 * (400 / L ^ 2)) * 2 ≤ (L / 316) * (3 * (400 / L ^ 2)) * 2 := by
          gcongr
      _ = (2400 / 316) / L := by field_simp; norm_num
      _ ≤ 1 / 10000 := by
          rw [div_le_div_iff₀ hL0 (by norm_num)]; nlinarith
  rw [abs_le] at h1 h2 ⊢
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

end Singmaster
end

section
/- Singmaster.MRSTT.Scale -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Selection of the scale (Lemma 3.1 of MRSTT)

Lemma 3.1 of Matomäki–Radziwiłł–Shao–Tao–Teräväinen, *Singmaster's conjecture in the interior of
Pascal's triangle*: for `m' < m < n < n'` with `n'` large, and either `m - m'` or both `m'` and
`n' - n` at least `exp ((log n') ^ (2/3 + ε))`, there is a scale `P` with
`n' ≤ exp ((log P) ^ (3/2 - ε/10))` such that no small integer combination
`a m + a' m' + b n + b' n'` lies in the range `(P ^ j / log ^ 1000 P, P ^ j log ^ 1000 P)`, and
`P log ^ 100 P` is at most `m - m'` (or at most `m'` and `n' - n`).

The proof is a counting argument. With `L = log n'` and `X = L ^ (2/3 + ε/2)`, take `P = 2 ^ i`
for the `≥ X - 1` integers `i ∈ [X, 2 X]`. For `j ≥ 10 L / X` the combination is automatically
smaller than `P ^ j / log ^ 1000 P`. For each of the `≪ X ^ (1/25) (X ^ (1/2) + 1)` remaining
tuples `(a, a', b, b', j)` at most `3000 log (2 X) + 1` values of `i` are bad (they lie in an
interval of length `≪ log X / j`), and this is smaller than `X - 1` for `X` large.
-/

namespace Singmaster

open Filter

/-- A finite set of naturals within distance `ρ` of a real number has at most `2 ρ + 1`
elements. -/
theorem card_le_of_forall_abs_sub_lt (S : Finset ℕ) (c ρ : ℝ) (hρ : 0 ≤ ρ)
    (h : ∀ i ∈ S, |(i : ℝ) - c| < ρ) : (S.card : ℝ) ≤ 2 * ρ + 1 := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · simp only [Finset.card_empty, Nat.cast_zero]
    linarith
  · have hsub : S ⊆ Finset.Icc (S.min' hne) (S.max' hne) := fun i hi =>
      Finset.mem_Icc.2 ⟨S.min'_le i hi, S.le_max' i hi⟩
    have hle : S.min' hne ≤ S.max' hne := S.min'_le _ (S.max'_mem hne)
    have hcard : S.card ≤ S.max' hne + 1 - S.min' hne := by
      simpa using Finset.card_le_card hsub
    have h1 := abs_lt.1 (h _ (S.max'_mem hne))
    have h2 := abs_lt.1 (h _ (S.min'_mem hne))
    have h3 : (S.card : ℝ) ≤ (S.max' hne : ℝ) + 1 - S.min' hne := by
      have := (Nat.cast_le (α := ℝ)).2 hcard
      rwa [Nat.cast_sub (by omega), Nat.cast_add, Nat.cast_one] at this
    linarith [h1.2, h2.1]

/-- For fixed `v` with `|v| ≥ 1` and `j ≥ 1`, at most `3000 log (2 X) + 1` of the scales `2 ^ i`,
`i ≤ 2 X`, satisfy `P ^ j / log ^ 1000 P < |v| < P ^ j log ^ 1000 P`. -/
theorem card_bad_le (v : ℝ) (hv : 1 ≤ |v|) (j : ℕ) (hj : 1 ≤ j) (X : ℝ) (hX : 1 ≤ X)
    (I : Finset ℕ) (hI : ∀ i ∈ I, 1 ≤ i ∧ (i : ℝ) ≤ 2 * X) :
    ((I.filter fun i => ((2 : ℝ) ^ i) ^ j / Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ) < |v| ∧
        |v| < ((2 : ℝ) ^ i) ^ j * Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ)).card : ℝ) ≤
      3000 * Real.log (2 * X) + 1 := by
  have hl2 : (0.6931471803 : ℝ) < Real.log 2 := Real.log_two_gt_d9
  have hl2' : Real.log 2 < 1 := by linarith [Real.log_two_lt_d9]
  have hLX : 0 ≤ Real.log (2 * X) := Real.log_nonneg (by linarith)
  have hvpos : 0 < |v| := by linarith
  refine le_trans (card_le_of_forall_abs_sub_lt _ (Real.log |v| / (j * Real.log 2))
    (1500 * Real.log (2 * X)) (by positivity) ?_) (by linarith)
  intro i hi
  obtain ⟨hi1, hi2⟩ := Finset.mem_filter.1 hi
  obtain ⟨hi3, hi4⟩ := hI i hi1
  have hi3' : (1 : ℝ) ≤ i := by exact_mod_cast hi3
  have hlogQ : Real.log ((2 : ℝ) ^ i) = i * Real.log 2 := by rw [Real.log_pow]
  have hpos : 0 < (i : ℝ) * Real.log 2 := by positivity
  have hQ : (0 : ℝ) < (2 : ℝ) ^ i := by positivity
  have hRpos : 0 < ((i : ℝ) * Real.log 2) ^ (1000 : ℝ) := Real.rpow_pos_of_pos hpos _
  rw [hlogQ] at hi2
  obtain ⟨hlo, hhi⟩ := hi2
  have hlogR : Real.log (((i : ℝ) * Real.log 2) ^ (1000 : ℝ)) = 1000 * Real.log (i * Real.log 2) :=
    Real.log_rpow hpos _
  have hlogQj : Real.log (((2 : ℝ) ^ i) ^ j) = j * (i * Real.log 2) := by
    rw [Real.log_pow, Real.log_pow]
  have hA := Real.log_lt_log (by positivity) hlo
  rw [Real.log_div (by positivity) hRpos.ne', hlogQj, hlogR] at hA
  have hB := Real.log_lt_log hvpos hhi
  rw [Real.log_mul (by positivity) hRpos.ne', hlogQj, hlogR] at hB
  have hle : Real.log (i * Real.log 2) ≤ Real.log (2 * X) :=
    Real.log_le_log hpos (by nlinarith)
  have hjl : (2 / 3 : ℝ) ≤ j * Real.log 2 := by
    have : (1 : ℝ) ≤ j := by exact_mod_cast hj
    nlinarith
  have hjpos : 0 < (j : ℝ) * Real.log 2 := by linarith
  have key : ((i : ℝ) - Real.log |v| / (j * Real.log 2)) * (j * Real.log 2) =
      j * (i * Real.log 2) - Real.log |v| := by
    field_simp
  rw [abs_lt]
  constructor
  · by_contra hcon
    rw [not_lt] at hcon
    have : ((i : ℝ) - Real.log |v| / (j * Real.log 2)) * (j * Real.log 2) ≤
        -(1500 * Real.log (2 * X)) * (j * Real.log 2) :=
      mul_le_mul_of_nonneg_right hcon hjpos.le
    nlinarith
  · by_contra hcon
    rw [not_lt] at hcon
    have : (1500 * Real.log (2 * X)) * (j * Real.log 2) ≤
        ((i : ℝ) - Real.log |v| / (j * Real.log 2)) * (j * Real.log 2) :=
      mul_le_mul_of_nonneg_right hcon hjpos.le
    nlinarith

/-- The counting step: if `j ≥ J` is automatically good and the number of exceptional scales is
smaller than the number of scales, then some scale `2 ^ i`, `X ≤ i ≤ 2 X`, is good for all
tuples. -/
theorem exists_good_index (v : ℤ → ℤ → ℤ → ℤ → ℝ)
    (hv : ∀ a a' b b', v a a' b b' = 0 ∨ 1 ≤ |v a a' b b'|) (X : ℝ) (hX : 1 ≤ X) (k J : ℕ)
    (hJ : ∀ i ∈ Finset.Icc ⌈X⌉₊ ⌊2 * X⌋₊, ∀ j : ℕ, J ≤ j → ∀ a a' b b' : ℤ,
      a ∈ Finset.Icc (-(k : ℤ)) k → a' ∈ Finset.Icc (-(k : ℤ)) k →
      b ∈ Finset.Icc (-(k : ℤ)) k → b' ∈ Finset.Icc (-(k : ℤ)) k →
      |v a a' b b'| ≤ ((2 : ℝ) ^ i) ^ j / Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ))
    (hcount : (((2 * k + 1) ^ 4 * J : ℕ) : ℝ) * (3000 * Real.log (2 * X) + 1) < X - 1) :
    ∃ i ∈ Finset.Icc ⌈X⌉₊ ⌊2 * X⌋₊, ∀ j : ℕ, 1 ≤ j → ∀ a a' b b' : ℤ,
      a ∈ Finset.Icc (-(k : ℤ)) k → a' ∈ Finset.Icc (-(k : ℤ)) k →
      b ∈ Finset.Icc (-(k : ℤ)) k → b' ∈ Finset.Icc (-(k : ℤ)) k →
      |v a a' b b'| ≤ ((2 : ℝ) ^ i) ^ j / Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ) ∨
        ((2 : ℝ) ^ i) ^ j * Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ) ≤ |v a a' b b'| := by
  classical
  set I : Finset ℕ := Finset.Icc ⌈X⌉₊ ⌊2 * X⌋₊ with hIdef
  have hIm : ∀ i ∈ I, 1 ≤ i ∧ (i : ℝ) ≤ 2 * X := by
    intro i hi
    obtain ⟨h1, h2⟩ := Finset.mem_Icc.1 hi
    refine ⟨?_, ?_⟩
    · exact le_trans (Nat.one_le_iff_ne_zero.2 (by
        have := Nat.ceil_pos.2 (show 0 < X by linarith); omega)) h1
    · exact (Nat.cast_le.2 h2).trans (Nat.floor_le (by linarith))
  have hIcard : X - 1 ≤ (I.card : ℝ) := by
    have h1 : ⌊2 * X⌋₊ + 1 ≤ (⌊2 * X⌋₊ + 1 - ⌈X⌉₊) + ⌈X⌉₊ := by omega
    have h2 : ((⌊2 * X⌋₊ + 1 : ℕ) : ℝ) ≤ ((⌊2 * X⌋₊ + 1 - ⌈X⌉₊ : ℕ) : ℝ) + (⌈X⌉₊ : ℝ) := by
      exact_mod_cast h1
    have h3 := Nat.lt_floor_add_one (2 * X)
    have h4 := Nat.ceil_lt_add_one (show 0 ≤ X by linarith)
    rw [hIdef, Nat.card_Icc]
    push_cast at h2
    linarith
  let T : Finset (ℤ × ℤ × ℤ × ℤ × ℕ) :=
    Finset.Icc (-(k : ℤ)) k ×ˢ Finset.Icc (-(k : ℤ)) k ×ˢ Finset.Icc (-(k : ℤ)) k ×ˢ
      Finset.Icc (-(k : ℤ)) k ×ˢ Finset.Ico 1 J
  let bad : ℤ × ℤ × ℤ × ℤ × ℕ → Finset ℕ := fun t =>
    I.filter fun i => ((2 : ℝ) ^ i) ^ t.2.2.2.2 / Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ) <
        |v t.1 t.2.1 t.2.2.1 t.2.2.2.1| ∧ |v t.1 t.2.1 t.2.2.1 t.2.2.2.1| <
        ((2 : ℝ) ^ i) ^ t.2.2.2.2 * Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ)
  have hbad : ∀ t ∈ T, (bad t).card ≤ ⌊3000 * Real.log (2 * X) + 1⌋₊ := by
    rintro ⟨a, a', b, b', j⟩ ht
    have hj : 1 ≤ j := (Finset.mem_Ico.1 (Finset.mem_product.1 (Finset.mem_product.1
      (Finset.mem_product.1 (Finset.mem_product.1 ht).2).2).2).2).1
    apply Nat.le_floor
    rcases hv a a' b b' with h0 | h1
    · have : bad (a, a', b, b', j) = ∅ := by
        refine Finset.filter_eq_empty_iff.2 fun i hi hcon => ?_
        have hRpos : 0 < Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ) :=
          Real.rpow_pos_of_pos (by
            rw [Real.log_pow]
            have := (hIm i hi).1
            have : (1 : ℝ) ≤ i := by exact_mod_cast this
            have := Real.log_pos (one_lt_two (α := ℝ))
            positivity) _
        have := hcon.1
        simp only [h0, abs_zero] at this
        have : 0 < ((2 : ℝ) ^ i) ^ j / Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ) := by positivity
        linarith
      rw [this, Finset.card_empty, Nat.cast_zero]
      have := Real.log_nonneg (show (1 : ℝ) ≤ 2 * X by linarith)
      linarith
    · exact card_bad_le _ h1 j hj X hX I hIm
  have hB : (T.biUnion bad).card < I.card := by
    have h1 : (T.biUnion bad).card ≤ T.card * ⌊3000 * Real.log (2 * X) + 1⌋₊ :=
      Finset.card_biUnion_le_card_mul _ _ _ hbad
    have hTcard : T.card ≤ (2 * k + 1) ^ 4 * J := by
      simp only [T, Finset.card_product, Int.card_Icc, Nat.card_Ico]
      have : (((k : ℤ) + 1 - -(k : ℤ)).toNat) = 2 * k + 1 := by omega
      rw [this]
      calc _ = (2 * k + 1) ^ 4 * (J - 1) := by ring
        _ ≤ _ := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
    have hfl : (⌊3000 * Real.log (2 * X) + 1⌋₊ : ℝ) ≤ 3000 * Real.log (2 * X) + 1 :=
      Nat.floor_le (by
        have := Real.log_nonneg (show (1 : ℝ) ≤ 2 * X by linarith)
        linarith)
    have h2 : ((T.biUnion bad).card : ℝ) < I.card := by
      calc ((T.biUnion bad).card : ℝ) ≤ (T.card : ℝ) * ⌊3000 * Real.log (2 * X) + 1⌋₊ := by
            exact_mod_cast h1
        _ ≤ (((2 * k + 1) ^ 4 * J : ℕ) : ℝ) * (3000 * Real.log (2 * X) + 1) := by
            apply mul_le_mul (by exact_mod_cast hTcard) hfl (by positivity) (by positivity)
        _ < X - 1 := hcount
        _ ≤ I.card := hIcard
    exact_mod_cast h2
  obtain ⟨i, hiI, hiB⟩ := Finset.exists_mem_notMem_of_card_lt_card hB
  refine ⟨i, hiI, fun j hj a a' b b' ha ha' hb hb' => ?_⟩
  by_cases hjJ : J ≤ j
  · exact Or.inl (hJ i hiI j hjJ a a' b b' ha ha' hb hb')
  · have hjT : (a, a', b, b', j) ∈ T := by
      simp only [T, Finset.mem_product]
      exact ⟨ha, ha', hb, hb', Finset.mem_Ico.2 ⟨hj, by omega⟩⟩
    have : i ∉ bad (a, a', b, b', j) := fun h =>
      hiB (Finset.mem_biUnion.2 ⟨_, hjT, h⟩)
    simp only [bad, Finset.mem_filter, not_and] at this
    rcases le_or_gt |v a a' b b'| (((2 : ℝ) ^ i) ^ j / Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ))
      with h | h
    · exact Or.inl h
    · exact Or.inr (not_lt.1 (this hiI h))

/-- The number of exceptional scales is smaller than the number of scales, for `X` large. -/
theorem count_ineq (X L : ℝ) (hX1 : 1 ≤ X) (hL : L ≤ X ^ (3 / 2 : ℝ)) (hL0 : 0 ≤ L)
    (hbig : 4 * (81 * 11 * 300001) ≤ (2 * X) ^ (9 / 20 : ℝ)) (hY : 8 ≤ 2 * X) :
    (((2 * ⌊(2 * X) ^ (1 / 100 : ℝ)⌋₊ + 1) ^ 4 * ⌈10 * L / X⌉₊ : ℕ) : ℝ) *
      (3000 * Real.log (2 * X) + 1) < X - 1 := by
  set Y : ℝ := 2 * X with hYdef
  have hY0 : 0 < Y := by linarith
  have hXpos : 0 < X := by linarith
  set A : ℝ := Y ^ (1 / 100 : ℝ) with hA
  have hA1 : 1 ≤ A := Real.one_le_rpow (by linarith) (by norm_num)
  have hk : (⌊A⌋₊ : ℝ) ≤ A := Nat.floor_le (by linarith)
  have h1 : (2 * (⌊A⌋₊ : ℝ) + 1) ^ 4 ≤ 81 * Y ^ (1 / 25 : ℝ) := by
    have h2 : 2 * (⌊A⌋₊ : ℝ) + 1 ≤ 3 * A := by linarith
    have h3 : (2 * (⌊A⌋₊ : ℝ) + 1) ^ 4 ≤ (3 * A) ^ 4 :=
      pow_le_pow_left₀ (by positivity) h2 4
    have h4 : A ^ 4 = Y ^ (1 / 25 : ℝ) := by
      rw [hA, ← Real.rpow_natCast, ← Real.rpow_mul hY0.le]
      norm_num
    calc _ ≤ (3 * A) ^ 4 := h3
      _ = 81 * Y ^ (1 / 25 : ℝ) := by rw [mul_pow, h4]; norm_num
  have hsq : 1 ≤ X ^ (1 / 2 : ℝ) := Real.one_le_rpow hX1 (by norm_num)
  have h5 : (⌈10 * L / X⌉₊ : ℝ) ≤ 11 * Y ^ (1 / 2 : ℝ) := by
    have h6 : (⌈10 * L / X⌉₊ : ℝ) < 10 * L / X + 1 := Nat.ceil_lt_add_one (by positivity)
    have h7 : L ≤ X * X ^ (1 / 2 : ℝ) := by
      have : X ^ (3 / 2 : ℝ) = X * X ^ (1 / 2 : ℝ) := by
        rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add hXpos, Real.rpow_one]
      linarith
    have h8 : 10 * L / X ≤ 10 * X ^ (1 / 2 : ℝ) := by
      rw [div_le_iff₀ hXpos]; nlinarith
    have h9 : X ^ (1 / 2 : ℝ) ≤ Y ^ (1 / 2 : ℝ) :=
      Real.rpow_le_rpow hXpos.le (by linarith) (by norm_num)
    linarith
  have h10 : 3000 * Real.log Y + 1 ≤ 300001 * Y ^ (1 / 100 : ℝ) := by
    have := Real.log_le_rpow_div hY0.le (show (0 : ℝ) < 1 / 100 by norm_num)
    rw [← hA] at this ⊢
    have h : Real.log Y ≤ 100 * A := by linarith
    linarith
  have hprod : Y ^ (1 / 25 : ℝ) * Y ^ (1 / 2 : ℝ) * Y ^ (1 / 100 : ℝ) = Y ^ (11 / 20 : ℝ) := by
    rw [← Real.rpow_add hY0, ← Real.rpow_add hY0]; norm_num
  have hsplit : Y ^ (11 / 20 : ℝ) * Y ^ (9 / 20 : ℝ) = Y := by
    rw [← Real.rpow_add hY0]; norm_num
  have hpos1 : 0 < Y ^ (1 / 25 : ℝ) := Real.rpow_pos_of_pos hY0 _
  have hpos2 : 0 < Y ^ (1 / 2 : ℝ) := Real.rpow_pos_of_pos hY0 _
  have hpos3 : 0 < Y ^ (11 / 20 : ℝ) := Real.rpow_pos_of_pos hY0 _
  push_cast
  calc (2 * (⌊A⌋₊ : ℝ) + 1) ^ 4 * ⌈10 * L / X⌉₊ * (3000 * Real.log Y + 1)
      ≤ (81 * Y ^ (1 / 25 : ℝ)) * (11 * Y ^ (1 / 2 : ℝ)) * (300001 * Y ^ (1 / 100 : ℝ)) := by
        have hlog : 0 ≤ Real.log Y := Real.log_nonneg (by linarith)
        apply mul_le_mul (mul_le_mul h1 h5 (by positivity) (by positivity)) h10
          (by linarith) (by positivity)
    _ = (81 * 11 * 300001) * Y ^ (11 / 20 : ℝ) := by rw [← hprod]; ring
    _ ≤ Y ^ (9 / 20 : ℝ) / 4 * Y ^ (11 / 20 : ℝ) := by
        apply mul_le_mul_of_nonneg_right _ hpos3.le
        linarith
    _ = Y / 4 := by linear_combination (1 / 4) * hsplit
    _ < X - 1 := by rw [hYdef]; linarith

theorem eventually_log_le {c : ℝ} (hc : 0 < c) : ∀ᶠ x : ℝ in atTop, Real.log x ≤ c * x := by
  filter_upwards [Real.isLittleO_log_id_atTop.bound hc, eventually_ge_atTop (1 : ℝ)] with x hx h1
  rw [Real.norm_of_nonneg (Real.log_nonneg h1), id, Real.norm_of_nonneg (by linarith)] at hx
  exact hx

theorem mem_Icc_of_abs_le (a : ℤ) (A : ℝ) (hA : 0 ≤ A) (h : |(a : ℝ)| ≤ A) :
    a ∈ Finset.Icc (-(⌊A⌋₊ : ℤ)) ⌊A⌋₊ := by
  have h1 : (a : ℝ) ≤ A := (le_abs_self _).trans h
  have h2 : -A ≤ (a : ℝ) := by linarith [neg_abs_le (a : ℝ)]
  rw [Finset.mem_Icc, Int.natCast_floor_eq_floor hA]
  refine ⟨?_, Int.le_floor.2 h1⟩
  have : -a ≤ ⌊A⌋ := Int.le_floor.2 (by push_cast; linarith)
  omega

theorem abs_le_of_mem_Icc (a : ℤ) (k : ℕ) (h : a ∈ Finset.Icc (-(k : ℤ)) k) :
    |(a : ℝ)| ≤ k := by
  obtain ⟨h1, h2⟩ := Finset.mem_Icc.1 h
  rw [abs_le]
  constructor
  · exact_mod_cast h1
  · exact_mod_cast h2

theorem two_pow_pow_eq (i j : ℕ) :
    ((2 : ℝ) ^ i) ^ j = Real.exp (j * (i * Real.log 2)) := by
  have h : (2 : ℝ) ^ i = Real.exp (i * Real.log 2) := by
    rw [← Real.log_pow, Real.exp_log (by positivity)]
  rw [h, ← Real.exp_nat_mul]

theorem exponent_ineq (ε : ℝ) (h0 : 0 < ε) (h1 : ε < 1) :
    1 + ε / 2 ≤ (2 / 3 + ε / 2) * (3 / 2 - ε / 10) := by
  nlinarith [mul_lt_mul_of_pos_left h1 h0]

/-- Lemma 3.1 with the "sufficiently large" conditions on `L = log n'` made into hypotheses. -/
theorem exists_good_scale_aux (ε : ℝ) (hε0 : 0 < ε) (hε1 : ε < 1) (L X : ℝ)
    (hX : X = L ^ (2 / 3 + ε / 2 : ℝ)) (hL1 : 1 ≤ L) (hL2 : 4 ≤ L ^ (ε / 2 : ℝ))
    (hbig : 4 * (81 * 11 * 300001) ≤ (2 * X) ^ (9 / 20 : ℝ)) (hY8 : 8 ≤ 2 * X)
    (hlogY : 100 * Real.log (2 * X) ≤ X) (hE4 : 1003 * Real.log (2 * X) ≤ 4 * L)
    (m m' n n' : ℕ) (hm' : m' < m) (hmn : m < n) (hnn : n < n') (hn : Real.log n' = L)
    (hyp : Real.exp (L ^ (2 / 3 + ε : ℝ)) ≤ (m : ℝ) - m' ∨
      (Real.exp (L ^ (2 / 3 + ε : ℝ)) ≤ m' ∧ Real.exp (L ^ (2 / 3 + ε : ℝ)) ≤ (n' : ℝ) - n)) :
    ∃ P : ℝ, 1 < P ∧
      ((n' : ℝ) ≤ Real.exp (Real.log P ^ (3 / 2 - ε / 10 : ℝ))) ∧
      (∀ a a' b b' : ℤ, ∀ j : ℕ, 1 ≤ j →
        |(a : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) → |(a' : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
        |(b : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) → |(b' : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
        |(a * m + a' * m' + b * n + b' * n' : ℝ)| ≤ P ^ j / Real.log P ^ (1000 : ℝ) ∨
          P ^ j * Real.log P ^ (1000 : ℝ) ≤ |(a * m + a' * m' + b * n + b' * n' : ℝ)|) ∧
      (P * Real.log P ^ (100 : ℝ) ≤ (m : ℝ) - m' ∨
        (P * Real.log P ^ (100 : ℝ) ≤ m' ∧ P * Real.log P ^ (100 : ℝ) ≤ (n' : ℝ) - n)) := by
  have hL0 : 0 < L := by linarith
  have hXge : 1 ≤ X := by linarith
  have hXpos : 0 < X := by linarith
  have hY0 : 0 < 2 * X := by linarith
  have hn'pos : (0 : ℝ) < n' := by
    have : (n' : ℝ) ≠ 0 := by
      intro h
      rw [h, Real.log_zero] at hn
      linarith
    positivity
  have hexpL : Real.exp L = n' := by rw [← hn, Real.exp_log hn'pos]
  have hlog2 : (0.6931471803 : ℝ) < Real.log 2 := Real.log_two_gt_d9
  have hlog2' : Real.log 2 < 1 := by linarith [Real.log_two_lt_d9]
  set A : ℝ := (2 * X) ^ (1 / 100 : ℝ) with hAdef
  have hA1 : 1 ≤ A := Real.one_le_rpow (by linarith) (by norm_num)
  have hA0 : 0 ≤ A := by linarith
  have hAY : A ≤ 2 * X := by
    calc A ≤ (2 * X) ^ (1 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
      _ = 2 * X := Real.rpow_one _
  have hlog2h : 1 / 2 ≤ Real.log 2 := by linarith
  have hiprops : ∀ i ∈ Finset.Icc ⌈X⌉₊ ⌊2 * X⌋₊, X ≤ i ∧ (i : ℝ) ≤ 2 * X ∧
      X / 2 ≤ i * Real.log 2 ∧ (i : ℝ) * Real.log 2 ≤ 2 * X ∧ (0 : ℝ) < i := by
    intro i hi
    obtain ⟨hi1, hi2⟩ := Finset.mem_Icc.1 hi
    have h1 : X ≤ i := (Nat.le_ceil X).trans (by exact_mod_cast hi1)
    have h2 : (i : ℝ) ≤ 2 * X := (Nat.cast_le.2 hi2).trans (Nat.floor_le hY0.le)
    have h3 : X * (1 / 2) ≤ X * Real.log 2 := mul_le_mul_of_nonneg_left hlog2h hXpos.le
    have h4 : X * Real.log 2 ≤ i * Real.log 2 :=
      mul_le_mul_of_nonneg_right h1 (by linarith)
    have h5 : (i : ℝ) * Real.log 2 ≤ i * 1 := mul_le_mul_of_nonneg_left hlog2'.le (by linarith)
    exact ⟨h1, h2, by linarith, by linarith, by linarith⟩
  have hlogQ : ∀ i : ℕ, Real.log ((2 : ℝ) ^ i) = i * Real.log 2 := fun i => by
    rw [Real.log_pow]
  let v : ℤ → ℤ → ℤ → ℤ → ℝ := fun a a' b b' => (a : ℝ) * m + a' * m' + b * n + b' * n'
  have hv : ∀ a a' b b', v a a' b b' = 0 ∨ 1 ≤ |v a a' b b'| := by
    intro a a' b b'
    have h : v a a' b b' = ((a * m + a' * m' + b * n + b' * n' : ℤ) : ℝ) := by
      simp only [v]; push_cast; ring
    rw [h]
    by_cases h0 : (a * m + a' * m' + b * n + b' * n' : ℤ) = 0
    · left; rw [h0]; simp
    · right
      rw [← Int.cast_abs]
      exact_mod_cast Int.one_le_abs h0
  have hLX : L ≤ X ^ (3 / 2 : ℝ) := by
    rw [hX, ← Real.rpow_mul hL0.le]
    calc L = L ^ (1 : ℝ) := (Real.rpow_one L).symm
      _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hL1 (by nlinarith)
  have hcount := count_ineq X L hXge hLX hL0.le hbig hY8
  have hJ : ∀ i ∈ Finset.Icc ⌈X⌉₊ ⌊2 * X⌋₊, ∀ j : ℕ, ⌈10 * L / X⌉₊ ≤ j → ∀ a a' b b' : ℤ,
      a ∈ Finset.Icc (-(⌊A⌋₊ : ℤ)) ⌊A⌋₊ → a' ∈ Finset.Icc (-(⌊A⌋₊ : ℤ)) ⌊A⌋₊ →
      b ∈ Finset.Icc (-(⌊A⌋₊ : ℤ)) ⌊A⌋₊ → b' ∈ Finset.Icc (-(⌊A⌋₊ : ℤ)) ⌊A⌋₊ →
      |v a a' b b'| ≤ ((2 : ℝ) ^ i) ^ j / Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ) := by
    intro i hi j hj a a' b b' ha ha' hb hb'
    obtain ⟨hiX, hiY, hQlo, hQhi, hi0⟩ := hiprops i hi
    have hQpos : 0 < Real.log ((2 : ℝ) ^ i) := by
      rw [hlogQ]; positivity
    have hQY : Real.log ((2 : ℝ) ^ i) ≤ 2 * X := by
      rw [hlogQ]; exact hQhi
    have hk : ∀ c : ℤ, c ∈ Finset.Icc (-(⌊A⌋₊ : ℤ)) ⌊A⌋₊ → |(c : ℝ)| ≤ A := fun c hc =>
      (abs_le_of_mem_Icc c _ hc).trans (Nat.floor_le hA0)
    have hm1 : (m : ℝ) ≤ n' := by exact_mod_cast (by omega : m ≤ n')
    have hm2 : (m' : ℝ) ≤ n' := by exact_mod_cast (by omega : m' ≤ n')
    have hm3 : (n : ℝ) ≤ n' := by exact_mod_cast (by omega : n ≤ n')
    have t1 : |(a : ℝ) * m| ≤ A * n' := by
      rw [abs_mul, Nat.abs_cast]; exact mul_le_mul (hk a ha) hm1 (by positivity) hA0
    have t2 : |(a' : ℝ) * m'| ≤ A * n' := by
      rw [abs_mul, Nat.abs_cast]; exact mul_le_mul (hk a' ha') hm2 (by positivity) hA0
    have t3 : |(b : ℝ) * n| ≤ A * n' := by
      rw [abs_mul, Nat.abs_cast]; exact mul_le_mul (hk b hb) hm3 (by positivity) hA0
    have t4 : |(b' : ℝ) * n'| ≤ A * n' := by
      rw [abs_mul, Nat.abs_cast]
      exact mul_le_mul (hk b' hb') le_rfl (by positivity) hA0
    have e1 := abs_add_le ((a : ℝ) * m + a' * m' + b * n) (b' * n')
    have e2 := abs_add_le ((a : ℝ) * m + a' * m') (b * n)
    have e3 := abs_add_le ((a : ℝ) * m) (a' * m')
    have hvle : |v a a' b b'| ≤ (2 * X) ^ 3 * Real.exp L := by
      have h1 : |v a a' b b'| ≤ A * (4 * n') := by
        change |(a : ℝ) * m + a' * m' + b * n + b' * n'| ≤ _
        linarith
      have h2 : A * (4 * n') ≤ (2 * X) ^ 3 * n' := by
        have hY2 : 4 ≤ (2 * X) ^ 2 := by nlinarith
        have h4 : 4 * A ≤ (2 * X) ^ 3 := by
          calc 4 * A ≤ 4 * (2 * X) := by linarith
            _ ≤ (2 * X) ^ 2 * (2 * X) := mul_le_mul_of_nonneg_right hY2 hY0.le
            _ = (2 * X) ^ 3 := by ring
        calc A * (4 * n') = (4 * A) * n' := by ring
          _ ≤ (2 * X) ^ 3 * n' := mul_le_mul_of_nonneg_right h4 hn'pos.le
      rw [hexpL]
      linarith
    rw [le_div_iff₀ (Real.rpow_pos_of_pos hQpos _), two_pow_pow_eq]
    have hR1 : Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ) ≤ Real.exp (Real.log (2 * X) * 1000) := by
      rw [← Real.rpow_def_of_pos hY0]
      exact Real.rpow_le_rpow hQpos.le hQY (by norm_num)
    have hY3 : (2 * X) ^ 3 = Real.exp (3 * Real.log (2 * X)) := by
      have := Real.exp_nat_mul (Real.log (2 * X)) 3
      rw [Real.exp_log hY0] at this
      push_cast at this
      exact this.symm
    have hjge : 5 * L ≤ j * (i * Real.log 2) := by
      have h1 : 10 * L / X ≤ j := (Nat.le_ceil _).trans (by exact_mod_cast hj)
      have h2 : X / 2 ≤ i * Real.log 2 := hQlo
      calc 5 * L = 10 * L / X * (X / 2) := by field_simp; ring
        _ ≤ j * (i * Real.log 2) :=
            mul_le_mul h1 h2 (by positivity) (by positivity)
    calc |v a a' b b'| * Real.log ((2 : ℝ) ^ i) ^ (1000 : ℝ)
        ≤ (Real.exp (3 * Real.log (2 * X)) * Real.exp L) * Real.exp (Real.log (2 * X) * 1000) := by
          rw [← hY3]
          apply mul_le_mul hvle hR1 (Real.rpow_pos_of_pos hQpos _).le (by positivity)
      _ = Real.exp (L + 1003 * Real.log (2 * X)) := by
          rw [← Real.exp_add, ← Real.exp_add]; congr 1; ring
      _ ≤ Real.exp (j * (i * Real.log 2)) := Real.exp_le_exp.2 (by linarith)
  obtain ⟨i, hiI, hi⟩ := exists_good_index v hv X hXge _ _ hJ hcount
  obtain ⟨hiX, hiY, hQlo, hQhi, hi0⟩ := hiprops i hiI
  have hQpos : 0 < Real.log ((2 : ℝ) ^ i) := by
    rw [hlogQ]; positivity
  have hQY : Real.log ((2 : ℝ) ^ i) ≤ 2 * X := by
    rw [hlogQ]; exact hQhi
  have hLeps : L ^ (2 / 3 + ε : ℝ) = X * L ^ (ε / 2 : ℝ) := by
    rw [hX, ← Real.rpow_add hL0]; congr 1; ring
  refine ⟨(2 : ℝ) ^ i, one_lt_pow₀ (by norm_num) (by
      have : (1 : ℝ) ≤ i := by linarith
      have : 1 ≤ i := by exact_mod_cast this
      omega), ?_, ?_, ?_⟩
  · -- (i)
    rw [← hexpL]
    apply Real.exp_le_exp.2
    set s : ℝ := 3 / 2 - ε / 10 with hs
    have hs0 : 0 ≤ s := by rw [hs]; linarith
    have h1 : X / 2 ≤ Real.log ((2 : ℝ) ^ i) := by rw [hlogQ]; exact hQlo
    have h2 : (X / 2) ^ s ≤ Real.log ((2 : ℝ) ^ i) ^ s :=
      Real.rpow_le_rpow (by positivity) h1 hs0
    have h3 : (X / 2) ^ s = X ^ s / 2 ^ s := Real.div_rpow hXpos.le (by norm_num) s
    have h4 : X ^ s = L ^ ((2 / 3 + ε / 2) * s) := by rw [hX, ← Real.rpow_mul hL0.le]
    have h5 : L ^ (1 + ε / 2 : ℝ) ≤ L ^ ((2 / 3 + ε / 2) * s) :=
      Real.rpow_le_rpow_of_exponent_le hL1 (exponent_ineq ε hε0 hε1)
    have h6 : L ^ (1 + ε / 2 : ℝ) = L * L ^ (ε / 2 : ℝ) := by
      rw [Real.rpow_add hL0, Real.rpow_one]
    have h7 : (2 : ℝ) ^ s ≤ 4 := by
      calc (2 : ℝ) ^ s ≤ (2 : ℝ) ^ (2 : ℝ) :=
            Real.rpow_le_rpow_of_exponent_le (by norm_num) (by rw [hs]; linarith)
        _ = 4 := by norm_num
    have h8 : 0 < (2 : ℝ) ^ s := Real.rpow_pos_of_pos (by norm_num) _
    have h9 : L * 2 ^ s ≤ X ^ s := by
      calc L * 2 ^ s ≤ L * 4 := mul_le_mul_of_nonneg_left h7 hL0.le
        _ ≤ L * L ^ (ε / 2 : ℝ) := mul_le_mul_of_nonneg_left hL2 hL0.le
        _ ≤ X ^ s := by rw [h4, ← h6]; exact h5
    have h10 : L ≤ (X / 2) ^ s := by rw [h3, le_div_iff₀ h8]; exact h9
    exact h10.trans h2
  · intro a a' b b' j hj ha ha' hb hb'
    have hle : Real.log ((2 : ℝ) ^ i) ^ (1 / 100 : ℝ) ≤ A :=
      Real.rpow_le_rpow hQpos.le hQY (by norm_num)
    exact hi j hj a a' b b' (mem_Icc_of_abs_le _ _ hA0 (ha.trans hle))
      (mem_Icc_of_abs_le _ _ hA0 (ha'.trans hle)) (mem_Icc_of_abs_le _ _ hA0 (hb.trans hle))
      (mem_Icc_of_abs_le _ _ hA0 (hb'.trans hle))
  · -- (iii)
    have hR1 : Real.log ((2 : ℝ) ^ i) ^ (100 : ℝ) ≤ Real.exp X := by
      calc Real.log ((2 : ℝ) ^ i) ^ (100 : ℝ) ≤ (2 * X) ^ (100 : ℝ) :=
            Real.rpow_le_rpow hQpos.le hQY (by norm_num)
        _ = Real.exp (Real.log (2 * X) * 100) := Real.rpow_def_of_pos hY0 _
        _ ≤ Real.exp X := Real.exp_le_exp.2 (by linarith)
    have hP : (2 : ℝ) ^ i ≤ Real.exp (2 * X) := by
      calc (2 : ℝ) ^ i = Real.exp (Real.log ((2 : ℝ) ^ i)) := (Real.exp_log (by positivity)).symm
        _ ≤ Real.exp (2 * X) := Real.exp_le_exp.2 hQY
    have key : (2 : ℝ) ^ i * Real.log ((2 : ℝ) ^ i) ^ (100 : ℝ) ≤
        Real.exp (L ^ (2 / 3 + ε : ℝ)) := by
      calc (2 : ℝ) ^ i * Real.log ((2 : ℝ) ^ i) ^ (100 : ℝ) ≤ Real.exp (2 * X) * Real.exp X :=
            mul_le_mul hP hR1 (Real.rpow_pos_of_pos hQpos _).le (Real.exp_pos _).le
        _ = Real.exp (2 * X + X) := (Real.exp_add _ _).symm
        _ ≤ _ := Real.exp_le_exp.2 (by
          rw [hLeps]; linarith [mul_le_mul_of_nonneg_left hL2 hXpos.le])
    rcases hyp with h | ⟨h1, h2⟩
    · exact Or.inl (key.trans h)
    · exact Or.inr ⟨key.trans h1, key.trans h2⟩

/-- **Selection of the scale** (MRSTT, Lemma 3.1). Condition (i) of the paper for `m, m', n, n'`
follows from the one for `n'`, since `m' < m < n < n'`. -/
theorem exists_good_scale : ∀ ε : ℝ, 0 < ε → ε < 1 → ∃ N₀ : ℝ, ∀ m m' n n' : ℕ,
    m' < m → m < n → n < n' → N₀ ≤ n' →
    (Real.exp (Real.log n' ^ (2 / 3 + ε)) ≤ (m : ℝ) - m' ∨
      (Real.exp (Real.log n' ^ (2 / 3 + ε)) ≤ m' ∧
        Real.exp (Real.log n' ^ (2 / 3 + ε)) ≤ (n' : ℝ) - n)) →
    ∃ P : ℝ, 1 < P ∧
      ((n' : ℝ) ≤ Real.exp (Real.log P ^ (3 / 2 - ε / 10))) ∧
      (∀ a a' b b' : ℤ, ∀ j : ℕ, 1 ≤ j →
        |(a : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) → |(a' : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
        |(b : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) → |(b' : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
        |(a * m + a' * m' + b * n + b' * n' : ℝ)| ≤ P ^ j / Real.log P ^ (1000 : ℝ) ∨
          P ^ j * Real.log P ^ (1000 : ℝ) ≤ |(a * m + a' * m' + b * n + b' * n' : ℝ)|) ∧
      (P * Real.log P ^ (100 : ℝ) ≤ (m : ℝ) - m' ∨
        (P * Real.log P ^ (100 : ℝ) ≤ m' ∧ P * Real.log P ^ (100 : ℝ) ≤ (n' : ℝ) - n)) := by
  intro ε hε0 hε1
  have hX : Tendsto (fun L : ℝ => L ^ (2 / 3 + ε / 2 : ℝ)) atTop atTop :=
    tendsto_rpow_atTop (by positivity)
  have hY : Tendsto (fun L : ℝ => 2 * L ^ (2 / 3 + ε / 2 : ℝ)) atTop atTop :=
    hX.const_mul_atTop two_pos
  have hy : ∀ᶠ y : ℝ in atTop, 4 * (81 * 11 * 300001) ≤ y ^ (9 / 20 : ℝ) ∧ 8 ≤ y ∧
      Real.log y ≤ 1 / 200 * y :=
    ((tendsto_rpow_atTop (by norm_num : (0 : ℝ) < 9 / 20)).eventually_ge_atTop _).and
      ((eventually_ge_atTop 8).and (eventually_log_le (by norm_num)))
  have hE : ∀ᶠ L : ℝ in atTop, (1003 ≤ L ∧ Real.log L ≤ 1 / 10000 * L) ∧
      4 ≤ L ^ (ε / 2 : ℝ) ∧ (4 * (81 * 11 * 300001) ≤ (2 * L ^ (2 / 3 + ε / 2 : ℝ)) ^ (9 / 20 : ℝ) ∧
        8 ≤ 2 * L ^ (2 / 3 + ε / 2 : ℝ) ∧
        Real.log (2 * L ^ (2 / 3 + ε / 2 : ℝ)) ≤ 1 / 200 * (2 * L ^ (2 / 3 + ε / 2 : ℝ))) :=
    ((eventually_ge_atTop (1003 : ℝ)).and (eventually_log_le (by norm_num))).and
      (((tendsto_rpow_atTop (by positivity : (0 : ℝ) < ε / 2)).eventually_ge_atTop 4).and
        (hY.eventually hy))
  obtain ⟨L₀, hL₀⟩ := eventually_atTop.1 hE
  refine ⟨Real.exp L₀, fun m m' n n' hm' hmn hnn hN hyp => ?_⟩
  have hn'pos : (0 : ℝ) < n' := lt_of_lt_of_le (Real.exp_pos _) hN
  have hLL : L₀ ≤ Real.log n' := (Real.le_log_iff_exp_le hn'pos).2 hN
  obtain ⟨⟨hL1, hLlog⟩, hL2, hbig, hY8, hlogY⟩ := hL₀ _ hLL
  set L : ℝ := Real.log n' with hLdef
  set X : ℝ := L ^ (2 / 3 + ε / 2 : ℝ) with hXdef
  have hL0 : 0 < L := by linarith
  have hXpos : 0 < X := by linarith
  have hlogX : Real.log X = (2 / 3 + ε / 2) * Real.log L := Real.log_rpow hL0 _
  have hlogL0 : 0 ≤ Real.log L := Real.log_nonneg (by linarith)
  have hlog2 : Real.log 2 < 1 := by linarith [Real.log_two_lt_d9]
  have hE4 : 1003 * Real.log (2 * X) ≤ 4 * L := by
    rw [Real.log_mul (by norm_num) hXpos.ne', hlogX]
    have h1 : (2 / 3 + ε / 2) * Real.log L ≤ 7 / 6 * Real.log L :=
      mul_le_mul_of_nonneg_right (by linarith) hlogL0
    linarith
  exact exists_good_scale_aux ε hε0 hε1 L X hXdef (by linarith) hL2 hbig hY8 (by linarith) hE4
    m m' n n' hm' hmn hnn rfl hyp

end Singmaster
end

section
/- Singmaster.Defs -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Multiplicities in Pascal's triangle and the main statement of MRSTT Theorem 1.3

* `reps t`: the positions `(n, k)` of Pascal's triangle with `C(n, k) = t`, and `N t`, their
  number. Singmaster's conjecture (1971) asserts that `N t` is bounded for `t ≥ 2`.
* `MRSTT`: the main statement of Theorem 1.3 of Matomäki, Radziwiłł, Shao, Tao, Teräväinen,
  *Singmaster's conjecture in the interior of Pascal's triangle*, Q. J. Math. 73 (2022)
  1137–1177 (arXiv:2106.03335): at most two solutions with `exp((log n)^(2/3+ε)) ≤ m ≤ n/2`.
  The definition is identical, up to the `Real.` prefix, to the hypothesis `Singmaster.MRSTT` of
  B. Whitmore's Lean repository (github.com/benwh1/singmaster-bound), so that the two can be
  compared directly. It is proved in `Singmaster.Main` as `Singmaster.mrstt`.
-/

namespace Singmaster

/-- All positions `(n, k)` of Pascal's triangle holding the value `t`.
For `t ≥ 2`, every such position has `k ≤ n ≤ t` (because `Nat.choose n 1 = n`), so the
search box `[0, t] × [0, t]` is complete (`mem_reps`). -/
def reps (t : ℕ) : Finset (ℕ × ℕ) :=
  ((Finset.range (t + 1)) ×ˢ (Finset.range (t + 1))).filter fun p => Nat.choose p.1 p.2 = t

/-- Number of occurrences of `t` in Pascal's triangle. -/
def N (t : ℕ) : ℕ := (reps t).card

/-- **MRSTT Theorem 1.3, main statement** (Singmaster's conjecture in the interior of Pascal's
triangle): for
`0 < ε < 1` and `t` large enough in terms of `ε`, at most two solutions of `C(n, m) = t` satisfy
`exp ((log n) ^ (2/3 + ε)) ≤ m ≤ n / 2`. -/
def MRSTT : Prop :=
  ∀ ε : ℝ, 0 < ε → ε < 1 → ∃ t₁ : ℕ, ∀ t : ℕ, t₁ ≤ t →
    {p : ℕ × ℕ | p.1.choose p.2 = t ∧ Real.exp (Real.log p.1 ^ ((2 : ℝ) / 3 + ε)) ≤ p.2 ∧
      2 * p.2 ≤ p.1}.ncard ≤ 2

end Singmaster
end

section
/- Singmaster.LeftHalf -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The left half of Pascal's triangle and Singmaster's bound `N t ≤ 2 log₂ t`

Elementary facts used by both main theorems.

* Monotonicity: entries of a row increase up to the middle (`choose_le_choose_of_le_half`) and
  entries of a column increase strictly (`choose_lt_choose_of_lt`, `choose_left_injective`).
* A value `t ≥ 2` occurs only strictly inside a row (`pos_lt_of_choose_eq`) and only in rows
  `n ≤ t` (`le_of_choose_eq`), so the finite search box of `reps` is complete (`mem_reps`).
* By the symmetry `C(n, k) = C(n, n - k)` it is enough to count the occurrences with `2 k ≤ n`,
  the set `halfReps t` (the set `S(t)` of Whitmore, hexagon:2611.00106, §1.3):
  `N t ≤ 2 |halfReps t|` (`N_le_two_mul_card_halfReps`). In that half an occurrence is determined
  by its column (`halfReps_injOn_snd`), and `2 ^ k ≤ C(n, k)`, which gives Singmaster's bound
  `N t ≤ 2 log₂ t` (Amer. Math. Monthly 78 (1971) 385–386; `N_le_two_mul_log`).
-/

namespace Singmaster

/-- Entries of a row increase up to the middle. -/
theorem choose_le_choose_of_le_half {n r s : ℕ} (hrs : r ≤ s) (hs : 2 * s ≤ n) :
    n.choose r ≤ n.choose s := by
  induction s, hrs using Nat.le_induction with
  | base => exact le_rfl
  | succ s _ ih => exact (ih (by omega)).trans (Nat.choose_le_succ_of_lt_half_left (by omega))

/-- Entries of a column increase strictly. -/
theorem choose_lt_choose_of_lt {n n' k : ℕ} (hk : 0 < k) (hkn : k ≤ n + 1) (h : n < n') :
    n.choose k < n'.choose k := by
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have h' : n + 1 ≤ n' := h
  induction n', h' using Nat.le_induction with
  | base =>
    rw [Nat.choose_succ_succ']
    have := Nat.choose_pos (show j ≤ n by omega)
    omega
  | succ n' _ ih =>
    rw [Nat.choose_succ_succ']
    have := ih (by omega)
    omega

/-- A column of Pascal's triangle never repeats a value. -/
theorem choose_left_injective {n n' k : ℕ} (hk : 0 < k) (hn : k ≤ n) (hn' : k ≤ n')
    (h : n.choose k = n'.choose k) : n = n' := by
  rcases lt_trichotomy n n' with hlt | heq | hgt
  · exact absurd h (choose_lt_choose_of_lt hk (by omega) hlt).ne
  · exact heq
  · exact absurd h (choose_lt_choose_of_lt hk (by omega) hgt).ne'

/-- A value `t ≥ 2` only occurs strictly inside a row. -/
theorem pos_lt_of_choose_eq {n k t : ℕ} (ht : 2 ≤ t) (h : n.choose k = t) : 0 < k ∧ k < n := by
  refine ⟨Nat.pos_of_ne_zero ?_, ?_⟩
  · rintro rfl
    simp at h
    omega
  · by_contra hkn
    rcases (not_lt.1 hkn).lt_or_eq with hlt | heq
    · rw [Nat.choose_eq_zero_of_lt hlt] at h
      omega
    · subst heq
      simp at h
      omega

/-- A value `t ≥ 2` only occurs in rows `n ≤ t`. -/
theorem le_of_choose_eq {n k t : ℕ} (ht : 2 ≤ t) (h : n.choose k = t) : n ≤ t := by
  obtain ⟨hk0, hkn⟩ := pos_lt_of_choose_eq ht h
  have h1 : n.choose 1 ≤ n.choose (min k (n - k)) :=
    choose_le_choose_of_le_half (by omega) (by omega)
  have h2 : n.choose (min k (n - k)) = n.choose k := by
    rcases le_total k (n - k) with h' | h'
    · rw [min_eq_left h']
    · rw [min_eq_right h', Nat.choose_symm hkn.le]
  rw [Nat.choose_one_right, h2, h] at h1
  exact h1

/-- For `t ≥ 2` the search box of `reps` is complete. -/
theorem mem_reps {t : ℕ} (ht : 2 ≤ t) {p : ℕ × ℕ} : p ∈ reps t ↔ p.1.choose p.2 = t := by
  simp only [reps, Finset.mem_filter, Finset.mem_product, Finset.mem_range, and_iff_right_iff_imp]
  intro h
  have h1 := le_of_choose_eq ht h
  have h2 := pos_lt_of_choose_eq ht h
  omega

/-- Occurrences of `t` in the left half `2 k ≤ n` of the triangle. -/
def halfReps (t : ℕ) : Finset (ℕ × ℕ) := (reps t).filter fun p => 2 * p.2 ≤ p.1

theorem mem_halfReps {t : ℕ} (ht : 2 ≤ t) {p : ℕ × ℕ} :
    p ∈ halfReps t ↔ p.1.choose p.2 = t ∧ 2 * p.2 ≤ p.1 := by
  rw [halfReps, Finset.mem_filter, mem_reps ht]

/-- A left-half occurrence is determined by its column. -/
theorem halfReps_injOn_snd {t : ℕ} (ht : 2 ≤ t) :
    Set.InjOn Prod.snd (halfReps t : Set (ℕ × ℕ)) := by
  rintro ⟨n, k⟩ hp ⟨n', k'⟩ hp' (rfl : k = k')
  rw [Finset.mem_coe, mem_halfReps ht] at hp hp'
  dsimp only at hp hp'
  obtain ⟨hk0, hkn⟩ := pos_lt_of_choose_eq ht hp.1
  obtain ⟨-, hkn'⟩ := pos_lt_of_choose_eq ht hp'.1
  rw [choose_left_injective hk0 hkn.le hkn'.le (hp.1.trans hp'.1.symm)]

/-- Every occurrence is a left-half occurrence or the mirror image of one. -/
theorem N_le_two_mul_card_halfReps {t : ℕ} (ht : 2 ≤ t) : N t ≤ 2 * (halfReps t).card := by
  have hsub : reps t ⊆ halfReps t ∪ (halfReps t).image fun p => (p.1, p.1 - p.2) := by
    rintro ⟨n, k⟩ hp
    rw [mem_reps ht] at hp
    obtain ⟨hk0, hkn⟩ := pos_lt_of_choose_eq ht hp
    rw [Finset.mem_union, Finset.mem_image]
    by_cases h : 2 * k ≤ n
    · exact Or.inl ((mem_halfReps ht).2 ⟨hp, h⟩)
    · refine Or.inr ⟨(n, n - k), (mem_halfReps ht).2 ⟨?_, ?_⟩, ?_⟩
      · change n.choose (n - k) = t
        rw [Nat.choose_symm hkn.le]
        exact hp
      · change 2 * (n - k) ≤ n
        omega
      · change (n, n - (n - k)) = (n, k)
        rw [Nat.sub_sub_self hkn.le]
  calc N t = (reps t).card := rfl
    _ ≤ (halfReps t ∪ (halfReps t).image fun p => (p.1, p.1 - p.2)).card :=
        Finset.card_le_card hsub
    _ ≤ (halfReps t).card + ((halfReps t).image fun p => (p.1, p.1 - p.2)).card :=
        Finset.card_union_le _ _
    _ ≤ (halfReps t).card + (halfReps t).card := Nat.add_le_add_left Finset.card_image_le _
    _ = 2 * (halfReps t).card := by ring

/-- `2 ^ k ≤ C(n, k)` in the left half. -/
theorem two_pow_le_choose : ∀ {k n : ℕ}, 2 * k ≤ n → 2 ^ k ≤ n.choose k
  | 0, _, _ => by simp
  | _ + 1, 0, h => by omega
  | k + 1, n + 1, h => by
    have ih : 2 ^ k ≤ n.choose k := two_pow_le_choose (by omega)
    have h2 : 2 * (k + 1) * 2 ^ k ≤ (n + 1) * n.choose k := Nat.mul_le_mul (by omega) ih
    rw [Nat.add_one_mul_choose_eq] at h2
    have h3 : 2 ^ (k + 1) * (k + 1) ≤ (n + 1).choose (k + 1) * (k + 1) := by
      calc 2 ^ (k + 1) * (k + 1) = 2 * (k + 1) * 2 ^ k := by ring
        _ ≤ _ := h2
    exact Nat.le_of_mul_le_mul_right h3 (by omega)

/-- A value `t ≥ 2` occurs in at most `log₂ t` columns of the left half. -/
theorem card_halfReps_le_log {t : ℕ} (ht : 2 ≤ t) : (halfReps t).card ≤ Nat.log 2 t := by
  have hsub : (halfReps t).image Prod.snd ⊆ Finset.Icc 1 (Nat.log 2 t) := by
    intro k hk
    obtain ⟨⟨n, k'⟩, hp, rfl⟩ := Finset.mem_image.1 hk
    rw [mem_halfReps ht] at hp
    obtain ⟨hk0, -⟩ := pos_lt_of_choose_eq ht hp.1
    have h2 : 2 ^ k' ≤ t := hp.1 ▸ two_pow_le_choose hp.2
    exact Finset.mem_Icc.2 ⟨hk0, Nat.le_log_of_pow_le (by norm_num) h2⟩
  calc (halfReps t).card = ((halfReps t).image Prod.snd).card :=
        (Finset.card_image_of_injOn (halfReps_injOn_snd ht)).symm
    _ ≤ (Finset.Icc 1 (Nat.log 2 t)).card := Finset.card_le_card hsub
    _ = Nat.log 2 t := by simp

/-- **Singmaster's bound** (1971): `N t ≤ 2 log₂ t`. -/
theorem N_le_two_mul_log {t : ℕ} (ht : 2 ≤ t) : N t ≤ 2 * Nat.log 2 t :=
  (N_le_two_mul_card_halfReps ht).trans (Nat.mul_le_mul_left 2 (card_halfReps_le_log ht))

end Singmaster
end

section
/- Singmaster.MRSTT.Distance -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The distance bound (MRSTT Proposition 1.9, proved in Section 3)

If `C(n, m) = C(n', m')` with `m' < m` in the left half and `n'` large, then `m - m'` is smaller
than `exp(log^{2/3+ε} n')`, and so is `n' - n` as soon as `m' ≥ exp(log^{2/3+ε} n')`.
The proof assumes `PrimeEquidistribution` (MRSTT (3.7)). Suppose the conclusion fails. Lemma 3.1
(`exists_good_scale`) provides a scale `P`; the covariance estimates of Proposition 3.2
(`prop32_one`, `prop32_two`), the identity (c1) (`identity_bound`) and the case analysis
(`distance_casework`) give the contradiction.
-/

namespace Singmaster

open scoped Real

theorem choose_lt_choose_succ {n r : ℕ} (hr : 2 * (r + 1) ≤ n) :
    n.choose r < n.choose (r + 1) := by
  have h := Nat.choose_succ_right_eq n r
  have hpos : 0 < n.choose r := Nat.choose_pos (by omega)
  by_contra hle
  push Not at hle
  have h1 : n.choose (r + 1) * (r + 1) ≤ n.choose r * (r + 1) := Nat.mul_le_mul_right _ hle
  have h3 : n.choose r * (r + 1) < n.choose r * (n - r) :=
    Nat.mul_lt_mul_of_pos_left (by omega) hpos
  omega

/-- MRSTT "Fact 0": entries increase along rows up to the middle and decrease down columns. -/
theorem lt_of_choose_eq {n m n' m' : ℕ} (hm'1 : 1 ≤ m') (hm' : m' < m) (hmn : 2 * m ≤ n)
    (h : n.choose m = n'.choose m') : n < n' := by
  by_contra hle
  push Not at hle
  have h1 : n'.choose m' ≤ n.choose m' := Nat.choose_le_choose m' hle
  have h2 : n.choose m' ≤ n.choose (m - 1) :=
    choose_le_choose_of_le_half (by omega) (by omega)
  have h3 : n.choose (m - 1) < n.choose m := by
    have := choose_lt_choose_succ (n := n) (r := m - 1) (by omega)
    rwa [Nat.sub_add_cancel (by omega)] at this
  omega

theorem six_nonneg {m m' n n' : ℕ} (hmn : m ≤ n) (hm'n' : m' ≤ n') {N : ℝ}
    (h : Six (m : ℝ) m' n n' N) : 0 ≤ N := by
  have h1 : (m : ℝ) ≤ n := by exact_mod_cast hmn
  have h2 : (m' : ℝ) ≤ n' := by exact_mod_cast hm'n'
  have h3 : (0 : ℝ) ≤ m := by positivity
  have h4 : (0 : ℝ) ≤ m' := by positivity
  have h5 : (0 : ℝ) ≤ n := by positivity
  have h6 : (0 : ℝ) ≤ n' := by positivity
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> linarith

theorem six_le {m m' n n' : ℕ} (hmn : m ≤ n) (hm'n' : m' ≤ n') (hnn' : n ≤ n') {N : ℝ}
    (h : Six (m : ℝ) m' n n' N) : N ≤ n' := by
  have h1 : (m : ℝ) ≤ n := by exact_mod_cast hmn
  have h2 : (n : ℝ) ≤ n' := by exact_mod_cast hnn'
  have h3 : (0 : ℝ) ≤ m := by positivity
  have h4 : (0 : ℝ) ≤ m' := by positivity
  have h5 : (m' : ℝ) ≤ n' := by exact_mod_cast hm'n'
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> linarith

theorem six_vec {m m' n n' N : ℝ} (h : Six m m' n n' N) :
    ∃ a a' b b' : ℤ, |a| ≤ 1 ∧ |a'| ≤ 1 ∧ |b| ≤ 1 ∧ |b'| ≤ 1 ∧
      N = a * m + a' * m' + b * n + b' * n' := by
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨1, 0, 0, 0, by norm_num, by norm_num, by norm_num, by norm_num, by simp⟩
  · exact ⟨-1, 0, 1, 0, by norm_num, by norm_num, by norm_num, by norm_num, by simp; ring⟩
  · exact ⟨0, 0, 1, 0, by norm_num, by norm_num, by norm_num, by norm_num, by simp⟩
  · exact ⟨0, 1, 0, 0, by norm_num, by norm_num, by norm_num, by norm_num, by simp⟩
  · exact ⟨0, -1, 0, 1, by norm_num, by norm_num, by norm_num, by norm_num, by simp; ring⟩
  · exact ⟨0, 0, 0, 1, by norm_num, by norm_num, by norm_num, by norm_num, by simp⟩

/-- Dichotomy for all small integer combinations, transported to two of the six numbers. -/
theorem six_pair_dich {m m' n n' B Q Λ' : ℝ}
    (hD : ∀ a a' b b' : ℤ, |(a : ℝ)| ≤ B → |(a' : ℝ)| ≤ B → |(b : ℝ)| ≤ B → |(b' : ℝ)| ≤ B →
      |(a : ℝ) * m + a' * m' + b * n + b' * n'| ≤ Q ∨
        Λ' ≤ |(a : ℝ) * m + a' * m' + b * n + b' * n'|)
    {N M : ℝ} (hN : Six m m' n n' N) (hM : Six m m' n n' M) {k l : ℤ}
    (hk : |(k : ℝ)| ≤ B / 2) (hl : |(l : ℝ)| ≤ B / 2) :
    |(k : ℝ) * N + l * M| ≤ Q ∨ Λ' ≤ |(k : ℝ) * N + l * M| := by
  obtain ⟨a₁, a₁', b₁, b₁', ha₁, ha₁', hb₁, hb₁', hNe⟩ := six_vec hN
  obtain ⟨a₂, a₂', b₂, b₂', ha₂, ha₂', hb₂, hb₂', hMe⟩ := six_vec hM
  have key : ∀ x y : ℤ, |x| ≤ 1 → |y| ≤ 1 → |((k * x + l * y : ℤ) : ℝ)| ≤ B := by
    intro x y hx hy
    have hx' : |(x : ℝ)| ≤ 1 := by exact_mod_cast hx
    have hy' : |(y : ℝ)| ≤ 1 := by exact_mod_cast hy
    push_cast
    calc |(k : ℝ) * x + l * y| ≤ |(k : ℝ) * x| + |(l : ℝ) * y| := abs_add_le _ _
      _ = |(k : ℝ)| * |(x : ℝ)| + |(l : ℝ)| * |(y : ℝ)| := by rw [abs_mul, abs_mul]
      _ ≤ B / 2 * 1 + B / 2 * 1 := by
          gcongr
          · exact (abs_nonneg _).trans hk
          · exact (abs_nonneg _).trans hl
      _ = B := by ring
  have := hD (k * a₁ + l * a₂) (k * a₁' + l * a₂') (k * b₁ + l * b₂) (k * b₁' + l * b₂')
    (key _ _ ha₁ ha₂) (key _ _ ha₁' ha₂') (key _ _ hb₁ hb₂) (key _ _ hb₁' hb₂')
  have e : (k : ℝ) * N + l * M = ((k * a₁ + l * a₂ : ℤ) : ℝ) * m +
      ((k * a₁' + l * a₂' : ℤ) : ℝ) * m' + ((k * b₁ + l * b₂ : ℤ) : ℝ) * n +
      ((k * b₁' + l * b₂' : ℤ) : ℝ) * n' := by
    rw [hNe, hMe]; push_cast; ring
  rw [e]
  exact this

theorem rpow_three_halves {L : ℝ} (hL : 0 < L) : L ^ (3 / 2 : ℝ) = L * Real.sqrt L := by
  rw [Real.sqrt_eq_rpow, ← Real.rpow_one_add' hL.le (by norm_num)]
  norm_num

theorem hBe8 {P : ℝ} (hP0 : 0 < P) {L : ℝ} (hL : 100 ≤ L) :
    8 * L ^ (1 / 100 : ℝ) * (P / L ^ (1000 : ℝ)) < P * L ^ (1000 : ℝ) := by
  have hL1 : (1 : ℝ) ≤ L := by linarith
  have hb : 100 ≤ L ^ (1000 : ℝ) := by
    calc (100 : ℝ) ≤ L := hL
      _ = L ^ (1 : ℝ) := (Real.rpow_one L).symm
      _ ≤ L ^ (1000 : ℝ) := Real.rpow_le_rpow_of_exponent_le hL1 (by norm_num)
  have ha : L ^ (1 / 100 : ℝ) ≤ L ^ (1000 : ℝ) :=
    Real.rpow_le_rpow_of_exponent_le hL1 (by norm_num)
  have ha0 : 0 < L ^ (1 / 100 : ℝ) := Real.rpow_pos_of_pos (by linarith) _
  have hb0 : 0 < L ^ (1000 : ℝ) := Real.rpow_pos_of_pos (by linarith) _
  rw [mul_div_assoc', div_lt_iff₀ hb0]
  have : 8 * L ^ (1 / 100 : ℝ) < L ^ (1000 : ℝ) * L ^ (1000 : ℝ) := by nlinarith
  nlinarith

theorem six_single_dich {m m' n n' B Q Λ' : ℝ} (hB : 2 ≤ B)
    (hD : ∀ a a' b b' : ℤ, |(a : ℝ)| ≤ B → |(a' : ℝ)| ≤ B → |(b : ℝ)| ≤ B → |(b' : ℝ)| ≤ B →
      |(a : ℝ) * m + a' * m' + b * n + b' * n'| ≤ Q ∨
        Λ' ≤ |(a : ℝ) * m + a' * m' + b * n + b' * n'|)
    {N : ℝ} (hN : Six m m' n n' N) (hN0 : 0 ≤ N) : N ≤ Q ∨ Λ' ≤ N := by
  have := six_pair_dich hD hN hN (k := 0) (l := 1) (by simp; linarith) (by simp; linarith)
  simpa [abs_of_nonneg hN0] using this

/-- **MRSTT Proposition 1.9** (the distance bound), assuming the prime equidistribution
estimate `PrimeEquidistribution` (MRSTT (3.7)). -/
theorem distance_bound (hE : PrimeEquidistribution) :
    ∀ ε : ℝ, 0 < ε → ε < 1 → ∃ N₀ : ℝ, ∀ n m n' m' : ℕ,
      1 ≤ m' → m' < m → 2 * m ≤ n → 2 * m' ≤ n' → n.choose m = n'.choose m' →
      N₀ ≤ n' →
      (m : ℝ) - m' < Real.exp (Real.log n' ^ (2 / 3 + ε)) ∧
        (Real.exp (Real.log n' ^ (2 / 3 + ε)) ≤ m' →
          (n' : ℝ) - n < Real.exp (Real.log n' ^ (2 / 3 + ε))) := by
  intro ε hε0 hε1
  have hη0 : 0 < ε / 20 := by positivity
  have hη1 : ε / 20 ≤ 1 / 4 := by linarith
  obtain ⟨N₀s, hscale⟩ := exists_good_scale ε hε0 hε1
  obtain ⟨NN0, hNN0, P₁a, hP1a⟩ := prop32_one hE hη0 hη1
  obtain ⟨P₁b, hP1b⟩ := prop32_two hE hη0 hη1
  set P₁ : ℝ := max P₁a (max P₁b (Real.exp 100000)) with hP₁def
  set Λ₁ : ℝ := max 1 (Real.log P₁) with hΛ₁
  refine ⟨max N₀s (Real.exp (Λ₁ ^ (3 / 2 : ℝ)) + 1), ?_⟩
  intro n m n' m' hm'1 hm'm h2m h2m' hc hN
  have hN₀s : N₀s ≤ n' := (le_max_left _ _).trans hN
  have hNbig : Real.exp (Λ₁ ^ (3 / 2 : ℝ)) + 1 ≤ n' := (le_max_right _ _).trans hN
  have hmn : m < n := by omega
  have hnn' : n < n' := lt_of_choose_eq hm'1 hm'm h2m hc
  have hm'n' : m' ≤ n' := by omega
  have hmR : (m' : ℝ) < m := by exact_mod_cast hm'm
  have hmnR : 2 * (m : ℝ) ≤ n := by exact_mod_cast h2m
  have hm'n'R : 2 * (m' : ℝ) ≤ n' := by exact_mod_cast h2m'
  have hnn'R : (n : ℝ) < n' := by exact_mod_cast hnn'
  by_contra hcon
  have hyp : Real.exp (Real.log n' ^ (2 / 3 + ε)) ≤ (m : ℝ) - m' ∨
      (Real.exp (Real.log n' ^ (2 / 3 + ε)) ≤ m' ∧
        Real.exp (Real.log n' ^ (2 / 3 + ε)) ≤ (n' : ℝ) - n) := by
    by_cases hA : (m : ℝ) - m' < Real.exp (Real.log n' ^ (2 / 3 + ε))
    · right
      by_contra hB
      apply hcon
      refine ⟨hA, fun h1 => ?_⟩
      by_contra h2
      exact hB ⟨h1, not_lt.1 h2⟩
    · left; exact not_lt.1 hA
  obtain ⟨P, hP1, hP2, hP3, hP4⟩ := hscale m m' n n' hm'm hmn hnn' hN₀s hyp
  have hP0 : 0 < P := by linarith
  have hPge : P₁ ≤ P := by
    by_contra hlt
    push Not at hlt
    have hlog : Real.log P < Real.log P₁ := Real.log_lt_log hP0 hlt
    have hLpos : 0 < Real.log P := Real.log_pos hP1
    have hLle : Real.log P ≤ Λ₁ := hlog.le.trans (le_max_right _ _)
    have h1 : Real.log P ^ (3 / 2 - ε / 10 : ℝ) ≤ Λ₁ ^ (3 / 2 : ℝ) :=
      calc Real.log P ^ (3 / 2 - ε / 10 : ℝ) ≤ Λ₁ ^ (3 / 2 - ε / 10 : ℝ) :=
            Real.rpow_le_rpow hLpos.le hLle (by linarith)
        _ ≤ Λ₁ ^ (3 / 2 : ℝ) :=
            Real.rpow_le_rpow_of_exponent_le (le_max_left _ _) (by linarith)
    have h2 : (n' : ℝ) ≤ Real.exp (Λ₁ ^ (3 / 2 : ℝ)) := hP2.trans (Real.exp_le_exp.2 h1)
    linarith
  have hPa : P₁a ≤ P := (le_max_left _ _).trans hPge
  have hPb : P₁b ≤ P := ((le_max_left _ _).trans (le_max_right _ _)).trans hPge
  have hPe : Real.exp 100000 ≤ P := ((le_max_right _ _).trans (le_max_right _ _)).trans hPge
  have hL5 : 100000 ≤ Real.log P := le_log_of_ge hP0 hPe
  obtain ⟨-, hL100, hBN, hW, hmain⟩ := hP1a P hPa
  obtain ⟨-, -, -, hmain2⟩ := hP1b P hPb
  have hL1 : (1 : ℝ) ≤ Real.log P := by linarith
  have hLp1000 : (1 : ℝ) < Real.log P ^ (1000 : ℝ) := Real.one_lt_rpow (by linarith) (by norm_num)
  have hLp100 : (1 : ℝ) < Real.log P ^ (100 : ℝ) := Real.one_lt_rpow (by linarith) (by norm_num)
  have hB8 : 8 ≤ Real.log P ^ (1 / 100 : ℝ) := by
    have : (4 : ℝ) ≤ NN0 := by exact_mod_cast hNN0
    linarith
  have hD1 : ∀ a a' b b' : ℤ, |(a : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
      |(a' : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) → |(b : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
      |(b' : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
      |(a : ℝ) * m + a' * m' + b * n + b' * n'| ≤ P / Real.log P ^ (1000 : ℝ) ∨
        P * Real.log P ^ (1000 : ℝ) ≤ |(a : ℝ) * m + a' * m' + b * n + b' * n'| := by
    intro a a' b b' h1 h2 h3 h4
    simpa only [pow_one] using hP3 a a' b b' 1 le_rfl h1 h2 h3 h4
  have hnn'le : n ≤ n' := hnn'.le
  have hexpN : ∀ N : ℝ, Six (m : ℝ) m' n n' N →
      N ≤ Real.exp (Real.log P ^ (3 / 2 - 2 * (ε / 20))) := by
    intro N hN
    have h1 := six_le (by omega) hm'n' hnn'le hN
    have h2 : (3 : ℝ) / 2 - 2 * (ε / 20) = 3 / 2 - ε / 10 := by ring
    rw [h2]
    exact h1.trans hP2
  have hnonneg : ∀ N : ℝ, Six (m : ℝ) m' n n' N → 0 ≤ N :=
    fun N hN => six_nonneg (by omega) hm'n' hN
  have hH : ∀ N M : ℝ, Six (m : ℝ) m' n n' N → Six (m : ℝ) m' n n' M →
      ∀ k l : ℤ, |k| ≤ (NN0 : ℤ) → |l| ≤ (NN0 : ℤ) →
        |(k : ℝ) * N + l * M| ≤ P / Real.log P ^ (1000 : ℝ) ∨
          P * Real.log P ^ (1000 : ℝ) ≤ |(k : ℝ) * N + l * M| := by
    intro N M hN hM k l hk hl
    refine six_pair_dich hD1 hN hM ?_ ?_
    · have : |(k : ℝ)| ≤ NN0 := by exact_mod_cast hk
      linarith
    · have : |(l : ℝ)| ≤ NN0 := by exact_mod_cast hl
      linarith
  have hbound : ∀ (j : ℕ), 2 ≤ j → (j : ℝ) ≤ Real.log P ^ (99 : ℝ) → ∀ N M : ℝ,
      Six (m : ℝ) m' n n' N → Six (m : ℝ) m' n n' M →
      |cj P j N M| ≤ 400 / Real.log P ^ 2 := by
    intro j hj hjL N M hN hM
    refine hmain2 j N M hj hjL (hnonneg N hN) (hnonneg M hM) (hexpN N hN) (hexpN M hM)
      (six_single_dich (by linarith) hD1 hN (hnonneg N hN)) ?_
    have hDj : ∀ a a' b b' : ℤ, |(a : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
        |(a' : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) → |(b : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
        |(b' : ℝ)| ≤ Real.log P ^ (1 / 100 : ℝ) →
        |(a : ℝ) * m + a' * m' + b * n + b' * n'| ≤ P ^ j / Real.log P ^ (1000 : ℝ) ∨
          P ^ j * Real.log P ^ (1000 : ℝ) ≤ |(a : ℝ) * m + a' * m' + b * n + b' * n'| :=
      fun a a' b b' h1 h2 h3 h4 => hP3 a a' b b' j (by omega) h1 h2 h3 h4
    exact six_single_dich (by linarith) hDj hM (hnonneg M hM)
  have hn' : (n' : ℝ) ≤ Real.exp (Real.log P * Real.sqrt (Real.log P)) := by
    refine hP2.trans (Real.exp_le_exp.2 ?_)
    rw [← rpow_three_halves (by linarith)]
    exact Real.rpow_le_rpow_of_exponent_le hL1 (by linarith)
  have he : 0 < P / Real.log P ^ (1000 : ℝ) := by positivity
  have heG : P / Real.log P ^ (1000 : ℝ) < P * Real.log P ^ (100 : ℝ) := by
    calc P / Real.log P ^ (1000 : ℝ) ≤ P := div_le_self hP0.le hLp1000.le
      _ < P * Real.log P ^ (100 : ℝ) := by nlinarith
  refine distance_casework (m : ℝ) m' n n' (P / Real.log P ^ (1000 : ℝ))
    (P * Real.log P ^ (100 : ℝ)) (P * Real.log P ^ (1000 : ℝ)) (Real.log P ^ (1 / 100 : ℝ))
    (1 / 10000) (fun N M => cj P 1 N M) (by positivity) hmR (by linarith) (by linarith)
    hnn'R he heG hB8 (hBe8 hP0 hL100) (by norm_num) le_rfl hD1 hP4 ?_ ?_ ?_ ?_
  · intro N M hN hM h
    exact (hmain N M (hnonneg N hN) (hnonneg M hM) (hexpN N hN) (hexpN M hM)
      (hH N M hN hM)).1 h
  · intro N M hN hM h1 h2 a b ha hb haB hbB hab hm
    exact (hmain N M (hnonneg N hN) (hnonneg M hM) (hexpN N hN) (hexpN M hM)
      (hH N M hN hM)).2.1 h1 h2 a b ha hb haB hbB hab hm
  · intro N M hN hM h1 h2 hno
    exact (hmain N M (hnonneg N hN) (hnonneg M hM) (hexpN N hN) (hexpN M hM)
      (hH N M hN hM)).2.2 h1 h2 hno
  · intro N hN
    exact identity_bound hP0 hL5 (by omega) hm'n' hc hnn'le hn' hbound hN

end Singmaster
end

section
/- Singmaster.MRSTT.Digamma -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Digamma, trigamma and Stirling asymptotics on the positive reals

Facts (2.1)–(2.4) of Matomäki–Radziwiłł–Shao–Tao–Teräväinen, *Singmaster's conjecture in the
interior of Pascal's triangle*: the derivatives `ψ = (log Γ)'`, `ψ'`, `ψ''` on `(0, ∞)` and their
asymptotics `ψ(x) = log x + O(1/x)`, `ψ'(x) = 1/x + O(1/x²)`, `ψ''(x) = -1/x² + O(1/x³)`, together
with Stirling's formula `log Γ(x) = x log x - x - (log x) / 2 + log √(2π) + O(1/x)`.

Proof outline. Log-convexity of `Γ` gives `ψ(x) ≤ log x ≤ ψ(x + 1) = ψ(x) + 1/x`. The recurrence
yields `ψ(x) - ψ(1) = ∑ₙ (1/(n+1) - 1/(n+x))`, which is differentiated term by term. The tails of
`∑ 1/(n+x)^2` and `∑ 1/(n+x)^3` are compared with telescoping sums. For Stirling, the remainder
`E` satisfies `E(x) - E(x+1) = (x + 1/2) log (1 + 1/x) - 1 ∈ [0, 1/x²]`, and `E(n) → 0` along the
integers by the factorial form of Stirling's formula, while `|E'| ≤ 3 / (2x)` controls `E` between
integers.
-/

namespace Singmaster

open Real Filter Topology

/-- The real digamma function `ψ = (log Γ)'`. -/
noncomputable def digammaR (x : ℝ) : ℝ := deriv (fun y => Real.log (Real.Gamma y)) x

/-- The real trigamma function `ψ'`. -/
noncomputable def trigammaR (x : ℝ) : ℝ := ∑' n : ℕ, 1 / ((n : ℝ) + x) ^ 2

/-- `ψ''`. -/
noncomputable def tetragammaR (x : ℝ) : ℝ := -2 * ∑' n : ℕ, 1 / ((n : ℝ) + x) ^ 3

theorem hasDerivAt_log_Gamma {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y => Real.log (Real.Gamma y)) (digammaR x) x := by
  have hG : DifferentiableAt ℝ Real.Gamma x :=
    Real.differentiableAt_Gamma fun m => by
      have : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      linarith
  exact (hG.log (Real.Gamma_pos_of_pos hx).ne').hasDerivAt

private theorem log_Gamma_add_one {x : ℝ} (hx : 0 < x) :
    Real.log (Real.Gamma (x + 1)) = Real.log (Real.Gamma x) + Real.log x := by
  rw [Real.Gamma_add_one hx.ne', Real.log_mul hx.ne' (Real.Gamma_pos_of_pos hx).ne', add_comm]

theorem digammaR_add_one {x : ℝ} (hx : 0 < x) : digammaR (x + 1) = digammaR x + 1 / x := by
  have h1 : HasDerivAt (fun y => Real.log (Real.Gamma (y + 1))) (digammaR (x + 1)) x := by
    have := (hasDerivAt_log_Gamma (by linarith : 0 < x + 1)).comp x ((hasDerivAt_id x).add_const 1)
    exact this.congr_deriv (mul_one _)
  have h2 : HasDerivAt (fun y => Real.log (Real.Gamma y) + Real.log y) (digammaR x + 1 / x) x := by
    exact ((hasDerivAt_log_Gamma hx).fun_add (Real.hasDerivAt_log hx.ne')).congr_deriv (by rw [one_div])
  refine h1.unique (h2.congr_of_eventuallyEq ?_)
  filter_upwards [Ioi_mem_nhds hx] with y hy using log_Gamma_add_one hy

private theorem digammaR_add_nat {x : ℝ} (hx : 0 < x) (N : ℕ) :
    digammaR (x + N) = digammaR x + ∑ k ∈ Finset.range N, 1 / (x + k) := by
  induction N with
  | zero => simp
  | succ N ih =>
    have hxN : 0 < x + N := by positivity
    rw [show x + ((N + 1 : ℕ) : ℝ) = (x + N) + 1 by push_cast; ring, digammaR_add_one hxN, ih,
      Finset.sum_range_succ]
    ring

/-- Slope bounds from log-convexity: `ψ(x) ≤ log x ≤ ψ(x+1)`. -/
private theorem digammaR_le_log {x : ℝ} (hx : 0 < x) : digammaR x ≤ Real.log x := by
  have hc := Real.convexOn_log_Gamma
  have h := hc.deriv_le_slope (Set.mem_Ioi.2 hx) (Set.mem_Ioi.2 (by linarith : 0 < x + 1))
    (by linarith) (hasDerivAt_log_Gamma hx).differentiableAt
  have hd : deriv (Real.log ∘ Real.Gamma) x = digammaR x := rfl
  rw [hd, slope_def_field] at h
  simp only [Function.comp, add_sub_cancel_left, div_one] at h
  rwa [log_Gamma_add_one hx, add_sub_cancel_left] at h

private theorem log_le_digammaR_add_one {x : ℝ} (hx : 0 < x) : Real.log x ≤ digammaR (x + 1) := by
  have hc := Real.convexOn_log_Gamma
  have h := hc.slope_le_deriv (Set.mem_Ioi.2 hx) (Set.mem_Ioi.2 (by linarith : 0 < x + 1))
    (by linarith) (hasDerivAt_log_Gamma (by linarith : 0 < x + 1)).differentiableAt
  have hd : deriv (Real.log ∘ Real.Gamma) (x + 1) = digammaR (x + 1) := rfl
  rw [hd, slope_def_field] at h
  simp only [Function.comp, add_sub_cancel_left, div_one] at h
  rwa [log_Gamma_add_one hx, add_sub_cancel_left] at h

private theorem abs_digammaR_sub_log_le_of_pos {x : ℝ} (hx : 0 < x) :
    |digammaR x - Real.log x| ≤ 1 / x := by
  have h1 := digammaR_le_log hx
  have h2 := log_le_digammaR_add_one hx
  rw [digammaR_add_one hx] at h2
  rw [abs_le]
  constructor <;> simp only [one_div] at * <;> linarith

theorem abs_digammaR_sub_log_le : ∃ C : ℝ, ∀ x : ℝ, 1 ≤ x → |digammaR x - Real.log x| ≤ C / x :=
  ⟨1, fun _ hx => abs_digammaR_sub_log_le_of_pos (by linarith)⟩

private theorem summable_inv_add_pow {a : ℝ} (ha : 0 < a) {k : ℕ} (hk : 2 ≤ k) :
    Summable fun n : ℕ => 1 / ((n : ℝ) + a) ^ k := by
  have h := (Real.summable_one_div_nat_add_rpow a k).2 (by exact_mod_cast hk)
  refine h.congr fun n => ?_
  rw [abs_of_pos (by positivity), Real.rpow_natCast]

private theorem tendsto_digammaR_sub {x : ℝ} (hx : 0 < x) :
    Tendsto (fun N : ℕ => digammaR (x + N) - digammaR (1 + N)) atTop (𝓝 0) := by
  have hinv : ∀ a : ℝ, 0 < a → Tendsto (fun N : ℕ => 1 / (a + N)) atTop (𝓝 0) := fun a ha =>
    tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ a tendsto_natCast_atTop_atTop)
  have hD : ∀ a : ℝ, 0 < a →
      Tendsto (fun N : ℕ => digammaR (a + N) - Real.log (a + N)) atTop (𝓝 0) := fun a ha =>
    squeeze_zero_norm (fun N => by
      simpa [Real.norm_eq_abs] using
        abs_digammaR_sub_log_le_of_pos (by positivity : 0 < a + (N : ℝ))) (hinv a ha)
  have hratio : Tendsto (fun N : ℕ => (x + N) / (1 + N)) atTop (𝓝 1) := by
    have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul (x - 1)
    have h2 := h.const_add 1
    simp only [mul_zero, add_zero] at h2
    refine h2.congr fun N => ?_
    have : (0 : ℝ) < 1 + N := by positivity
    field_simp
    ring
  have hlog : Tendsto (fun N : ℕ => Real.log (x + N) - Real.log (1 + N)) atTop (𝓝 0) := by
    have := (Real.continuousAt_log one_ne_zero).tendsto.comp hratio
    simp only [Real.log_one] at this
    refine this.congr fun N => ?_
    simp only [Function.comp]
    rw [Real.log_div (by positivity) (by positivity)]
  have := ((hD x hx).sub (hD 1 one_pos)).add hlog
  simp only [sub_self, add_zero] at this
  refine this.congr fun N => ?_
  ring

private theorem summable_dgTerm {x : ℝ} (hx : 0 < x) :
    Summable fun n : ℕ => 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + x) := by
  have hs := ((summable_inv_add_pow one_pos le_rfl).add
    (summable_inv_add_pow hx le_rfl)).mul_left (|x - 1| / 2)
  refine Summable.of_norm_bounded hs fun n => ?_
  have hu : (0 : ℝ) < n + 1 := by positivity
  have hv : (0 : ℝ) < n + x := by positivity
  have h1 : 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + x) =
      (x - 1) * ((1 / ((n : ℝ) + 1)) * (1 / ((n : ℝ) + x))) := by
    field_simp
    ring
  rw [Real.norm_eq_abs, h1, abs_mul, abs_of_pos (by positivity : 0 < (1 / ((n : ℝ) + 1)) *
    (1 / ((n : ℝ) + x)))]
  have h2 : (1 / ((n : ℝ) + 1)) * (1 / ((n : ℝ) + x)) ≤
      (1 / ((n : ℝ) + 1) ^ 2 + 1 / ((n : ℝ) + x) ^ 2) / 2 := by
    have := sq_nonneg (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + x))
    have e1 : (1 / ((n : ℝ) + 1)) ^ 2 = 1 / ((n : ℝ) + 1) ^ 2 := by rw [one_div_pow]
    have e2 : (1 / ((n : ℝ) + x)) ^ 2 = 1 / ((n : ℝ) + x) ^ 2 := by rw [one_div_pow]
    nlinarith
  calc |x - 1| * ((1 / ((n : ℝ) + 1)) * (1 / ((n : ℝ) + x)))
      ≤ |x - 1| * ((1 / ((n : ℝ) + 1) ^ 2 + 1 / ((n : ℝ) + x) ^ 2) / 2) :=
        mul_le_mul_of_nonneg_left h2 (abs_nonneg _)
    _ = |x - 1| / 2 * (1 / ((n : ℝ) + 1) ^ 2 + 1 / ((n : ℝ) + x) ^ 2) := by ring

/-- Partial sums of the series for `ψ(x) - ψ(1)`. -/
private theorem sum_dgTerm {x : ℝ} (hx : 0 < x) (N : ℕ) :
    ∑ k ∈ Finset.range N, (1 / ((k : ℝ) + 1) - 1 / ((k : ℝ) + x)) =
      (digammaR (1 + N) - digammaR 1) - (digammaR (x + N) - digammaR x) := by
  rw [digammaR_add_nat one_pos, digammaR_add_nat hx, Finset.sum_sub_distrib]
  simp only [add_sub_cancel_left, add_comm (1 : ℝ), add_comm x]

private theorem digammaR_eq_series {x : ℝ} (hx : 0 < x) :
    digammaR x = digammaR 1 + ∑' n : ℕ, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + x)) := by
  have h1 := (summable_dgTerm hx).hasSum.tendsto_sum_nat
  have h2 : Tendsto (fun N : ℕ => (digammaR (1 + N) - digammaR 1) - (digammaR (x + N) - digammaR x))
      atTop (𝓝 (digammaR x - digammaR 1)) := by
    have := (tendsto_digammaR_sub hx).neg.add_const (digammaR x - digammaR 1)
    simp only [neg_zero, zero_add] at this
    refine this.congr fun N => ?_
    ring
  have h3 := tendsto_nhds_unique h1 (h2.congr fun N => (sum_dgTerm hx N).symm)
  linarith

private theorem hasDerivAt_dgSeries {x : ℝ} (hx : 0 < x) :
    HasDerivAt (fun y => ∑' n : ℕ, (1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + y))) (trigammaR x) x := by
  set m := min x 1 / 2 with hm
  have hm0 : 0 < m := by positivity
  have hxm : m < x := by
    have := min_le_left x 1
    simp only [hm]; linarith
  have h1m : m < 1 := by
    have := min_le_right x 1
    simp only [hm]; linarith
  refine hasDerivAt_tsum_of_isPreconnected (u := fun n : ℕ => 1 / ((n : ℝ) + m) ^ 2)
    (g' := fun (n : ℕ) (y : ℝ) => 1 / ((n : ℝ) + y) ^ 2) (t := Set.Ioi m)
    (summable_inv_add_pow hm0 le_rfl) isOpen_Ioi isPreconnected_Ioi ?_ ?_
    (Set.mem_Ioi.2 h1m) (by simp) (Set.mem_Ioi.2 hxm) |>.congr_deriv rfl
  · intro n y hy
    have hy1 : 0 < y := hm0.trans (Set.mem_Ioi.1 hy)
    have hy0 : 0 < (n : ℝ) + y := by positivity
    have := (((hasDerivAt_id y).const_add (n : ℝ)).inv hy0.ne').const_sub (1 / ((n : ℝ) + 1))
    convert this using 1
    · simp [one_div]
    · simp only [id]
      ring
  · intro n y hy
    have hy := Set.mem_Ioi.1 hy
    have hy1 : 0 < y := hm0.trans hy
    rw [Real.norm_eq_abs, abs_of_pos (by positivity)]
    gcongr

theorem hasDerivAt_digammaR {x : ℝ} (hx : 0 < x) : HasDerivAt digammaR (trigammaR x) x := by
  refine ((hasDerivAt_dgSeries hx).const_add (digammaR 1)).congr_of_eventuallyEq ?_
  filter_upwards [Ioi_mem_nhds hx] with y hy using digammaR_eq_series hy

theorem hasDerivAt_trigammaR {x : ℝ} (hx : 0 < x) : HasDerivAt trigammaR (tetragammaR x) x := by
  set m := x / 2 with hm
  have hm0 : 0 < m := by positivity
  have hxm : m < x := by simp only [hm]; linarith
  have h := hasDerivAt_tsum_of_isPreconnected (u := fun n : ℕ => 2 * (1 / ((n : ℝ) + m) ^ 3))
    (g := fun (n : ℕ) (y : ℝ) => 1 / ((n : ℝ) + y) ^ 2)
    (g' := fun (n : ℕ) (y : ℝ) => -2 * (1 / ((n : ℝ) + y) ^ 3)) (t := Set.Ioi m)
    ((summable_inv_add_pow hm0 (by norm_num)).mul_left 2) isOpen_Ioi isPreconnected_Ioi ?_ ?_
    (Set.mem_Ioi.2 hxm) (summable_inv_add_pow (hm0.trans hxm) le_rfl) (Set.mem_Ioi.2 hxm)
  · rw [tsum_mul_left] at h
    exact h
  · intro n y hy
    have hy1 : 0 < y := hm0.trans (Set.mem_Ioi.1 hy)
    have hy0 : 0 < (n : ℝ) + y := by positivity
    have hp : HasDerivAt (fun y : ℝ => ((n : ℝ) + y) ^ 2) (2 * ((n : ℝ) + y)) y := by
      have h1 : HasDerivAt (fun y : ℝ => (n : ℝ) + y) 1 y := (hasDerivAt_id y).const_add (n : ℝ)
      exact ((hasDerivAt_pow 2 ((n : ℝ) + y)).comp y h1).congr_deriv (by simp)
    have hq := (hasDerivAt_const y (1 : ℝ)).fun_div hp (by positivity)
    refine hq.congr_deriv ?_
    field_simp
    ring
  · intro n y hy
    have hy := Set.mem_Ioi.1 hy
    have hy1 : 0 < y := hm0.trans hy
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : 0 < 1 / ((n : ℝ) + y) ^ 3)]
    have : (1 : ℝ) / ((n : ℝ) + y) ^ 3 ≤ 1 / ((n : ℝ) + m) ^ 3 := by
      gcongr
    simp only [abs_neg, abs_two]
    linarith

theorem trigammaR_pos {x : ℝ} (hx : 0 < x) : 0 < trigammaR x :=
  (summable_inv_add_pow hx le_rfl).tsum_pos (fun n => by positivity) 0 (by positivity)

private theorem hasSum_telescope {f : ℕ → ℝ} (h0 : ∀ n, f (n + 1) ≤ f n)
    (hf : Tendsto f atTop (𝓝 0)) : HasSum (fun n => f n - f (n + 1)) (f 0) := by
  rw [hasSum_iff_tendsto_nat_of_nonneg (fun n => sub_nonneg.2 (h0 n))]
  simp only [Finset.sum_range_sub']
  simpa using hf.const_sub (f 0)

private theorem tendsto_inv_add_nat {a : ℝ} :
    Tendsto (fun N : ℕ => 1 / (a + N)) atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_left _ a tendsto_natCast_atTop_atTop)

/-- `∑ₙ 1 / ((n + x) (n + x + 1)) = 1 / x`. -/
private theorem hasSum_inv_mul_succ {x : ℝ} (hx : 0 < x) :
    HasSum (fun n : ℕ => 1 / (((n : ℝ) + x) * ((n : ℝ) + x + 1))) (1 / x) := by
  have h := hasSum_telescope (f := fun n : ℕ => 1 / ((n : ℝ) + x)) (fun n => by
    push_cast
    exact one_div_le_one_div_of_le (by positivity) (by linarith))
    (by simpa [add_comm] using tendsto_inv_add_nat (a := x))
  simp only [Nat.cast_zero, zero_add] at h
  refine h.congr_fun fun n => ?_
  have : (0 : ℝ) < (n : ℝ) + x := by positivity
  push_cast
  field_simp
  ring

/-- `∑ₙ 2 / ((n + x) (n + x + 1) (n + x + 2)) = 1 / (x (x + 1))`. -/
private theorem hasSum_inv_mul_succ_succ {x : ℝ} (hx : 0 < x) :
    HasSum (fun n : ℕ => 2 / (((n : ℝ) + x) * ((n : ℝ) + x + 1) * ((n : ℝ) + x + 2)))
      (1 / (x * (x + 1))) := by
  have h := hasSum_telescope
    (f := fun n : ℕ => 1 / (((n : ℝ) + x) * ((n : ℝ) + x + 1))) (fun n => by
      push_cast
      refine one_div_le_one_div_of_le (by positivity) ?_
      have : (0 : ℝ) < (n : ℝ) + x := by positivity
      nlinarith)
    (by
      refine squeeze_zero (fun n => by positivity) (fun n => ?_)
        (tendsto_inv_add_nat (a := x) |>.congr fun N => by rw [add_comm])
      have : (0 : ℝ) < (n : ℝ) + x := by positivity
      refine one_div_le_one_div_of_le (by positivity) ?_
      nlinarith)
  simp only [Nat.cast_zero, zero_add] at h
  refine h.congr_fun fun n => ?_
  have : (0 : ℝ) < (n : ℝ) + x := by positivity
  push_cast
  field_simp
  ring

private theorem trigammaR_eq_add {x : ℝ} (hx : 0 < x) :
    trigammaR x = 1 / x ^ 2 + trigammaR (x + 1) := by
  unfold trigammaR
  rw [(summable_inv_add_pow hx le_rfl).tsum_eq_zero_add]
  simp only [Nat.cast_zero, zero_add]
  congr 1
  refine tsum_congr fun n => ?_
  push_cast
  ring_nf

private theorem tetragammaSum_eq_add {x : ℝ} (hx : 0 < x) :
    ∑' n : ℕ, 1 / ((n : ℝ) + x) ^ 3 =
      1 / x ^ 3 + ∑' n : ℕ, 1 / ((n : ℝ) + (x + 1)) ^ 3 := by
  rw [(summable_inv_add_pow hx (by norm_num)).tsum_eq_zero_add]
  simp only [Nat.cast_zero, zero_add]
  congr 1
  refine tsum_congr fun n => ?_
  push_cast
  ring_nf

private theorem inv_le_trigammaR {x : ℝ} (hx : 0 < x) : 1 / x ≤ trigammaR x := by
  refine hasSum_le (fun n => ?_) (hasSum_inv_mul_succ hx) (summable_inv_add_pow hx le_rfl).hasSum
  have : (0 : ℝ) < (n : ℝ) + x := by positivity
  exact one_div_le_one_div_of_le (by positivity) (by nlinarith)

private theorem trigammaR_add_one_le {x : ℝ} (hx : 0 < x) : trigammaR (x + 1) ≤ 1 / x := by
  refine hasSum_le (fun n => ?_) (summable_inv_add_pow (by linarith : 0 < x + 1) le_rfl).hasSum
    (hasSum_inv_mul_succ hx)
  have : (0 : ℝ) < (n : ℝ) + x := by positivity
  rw [show (n : ℝ) + (x + 1) = (n : ℝ) + x + 1 by ring]
  exact one_div_le_one_div_of_le (by positivity) (by nlinarith)

theorem abs_trigammaR_sub_inv_le : ∃ C : ℝ, ∀ x : ℝ, 1 ≤ x → |trigammaR x - 1 / x| ≤ C / x ^ 2 := by
  refine ⟨1, fun x hx => ?_⟩
  have hx0 : 0 < x := by linarith
  have h1 := inv_le_trigammaR hx0
  have h2 := trigammaR_add_one_le hx0
  have h3 := trigammaR_eq_add hx0
  rw [abs_le]
  constructor <;> linarith [one_div_nonneg.2 (sq_nonneg x)]

private theorem tetragammaSum_ge {x : ℝ} (hx : 0 < x) :
    1 / (x * (x + 1)) ≤ 2 * ∑' n : ℕ, 1 / ((n : ℝ) + x) ^ 3 := by
  refine hasSum_le (fun n => ?_) (hasSum_inv_mul_succ_succ hx)
    ((summable_inv_add_pow hx (by norm_num)).hasSum.mul_left 2)
  have : (0 : ℝ) < (n : ℝ) + x := by positivity
  rw [mul_one_div]
  refine div_le_div_of_nonneg_left (by norm_num) (by positivity) ?_
  nlinarith [sq_nonneg ((n : ℝ) + x)]

private theorem tetragammaSum_succ_le {x : ℝ} (hx : 0 < x) :
    2 * ∑' n : ℕ, 1 / ((n : ℝ) + (x + 1)) ^ 3 ≤ 1 / (x * (x + 1)) := by
  refine hasSum_le (fun n => ?_)
    ((summable_inv_add_pow (by linarith : 0 < x + 1) (by norm_num)).hasSum.mul_left 2)
    (hasSum_inv_mul_succ_succ hx)
  have : (0 : ℝ) < (n : ℝ) + x := by positivity
  rw [show (n : ℝ) + (x + 1) = (n : ℝ) + x + 1 by ring, mul_one_div]
  refine div_le_div_of_nonneg_left (by norm_num) (by positivity) ?_
  nlinarith [sq_nonneg ((n : ℝ) + x)]

theorem abs_tetragammaR_add_inv_sq_le :
    ∃ C : ℝ, ∀ x : ℝ, 1 ≤ x → |tetragammaR x + 1 / x ^ 2| ≤ C / x ^ 3 := by
  refine ⟨2, fun x hx => ?_⟩
  have hx0 : 0 < x := by linarith
  have h1 := tetragammaSum_ge hx0
  have h2 := tetragammaSum_succ_le hx0
  have h3 := tetragammaSum_eq_add hx0
  have hw1 : 1 / (x * (x + 1)) ≤ 1 / x ^ 2 :=
    one_div_le_one_div_of_le (by positivity) (by nlinarith)
  have hw2 : 1 / x ^ 2 - 1 / (x * (x + 1)) ≤ 1 / x ^ 3 := by
    have : 1 / x ^ 2 - 1 / (x * (x + 1)) = 1 / (x ^ 2 * (x + 1)) := by
      field_simp
      ring
    rw [this]
    exact one_div_le_one_div_of_le (by positivity) (by nlinarith [sq_nonneg x])
  have h4 : (0 : ℝ) ≤ 1 / x ^ 3 := by positivity
  have h5 : 2 / x ^ 3 = 2 * (1 / x ^ 3) := by ring
  unfold tetragammaR
  rw [abs_le, h5]
  constructor <;> nlinarith

/-- The remainder in Stirling's formula for `log Γ`. -/
private noncomputable def stirlingRem (y : ℝ) : ℝ :=
  Real.log (Real.Gamma y) - ((y - 1 / 2) * Real.log y - y + Real.log (Real.sqrt (2 * π)))

private theorem stirlingRem_sub {y : ℝ} (hy : 0 < y) :
    stirlingRem y - stirlingRem (y + 1) = (y + 1 / 2) * Real.log (1 + 1 / y) - 1 := by
  have hG := log_Gamma_add_one hy
  have hL : Real.log (1 + 1 / y) = Real.log (y + 1) - Real.log y := by
    rw [← Real.log_div (by positivity) hy.ne']
    congr 1
    field_simp
  rw [hL]
  unfold stirlingRem
  linear_combination (-1 : ℝ) * hG

/-- The step `a(y) = (y + 1/2) log (1 + 1/y) - 1` lies in `[0, 1/y²]`. -/
private theorem stirling_step_bounds {y : ℝ} (hy : 0 < y) :
    0 ≤ (y + 1 / 2) * Real.log (1 + 1 / y) - 1 ∧
      (y + 1 / 2) * Real.log (1 + 1 / y) - 1 ≤ 1 / y ^ 2 := by
  have hs0 : 0 < 1 / (2 * y + 1) := by positivity
  set s := 1 / (2 * y + 1) with hs
  have hs1 : s < 1 := by
    rw [hs, div_lt_one (by positivity)]
    linarith
  have hsy : (y + 1 / 2) * (2 * s) = 1 := by
    rw [hs]
    field_simp
  have hH := Real.hasSum_log_one_add_inv hy
  rw [← one_div] at hH
  refine ⟨?_, ?_⟩
  · have hle := le_hasSum hH 0 (fun j _ => by positivity)
    simp only [Nat.cast_zero, mul_zero, zero_add, div_one, mul_one, pow_one] at hle
    nlinarith
  · have hr : s ^ 2 < 1 := by nlinarith
    have hg : HasSum (fun k : ℕ => 2 * s / 3 * (s ^ 2) ^ k + (if k = 0 then 4 * s / 3 else 0))
        (2 * s / 3 * (1 - s ^ 2)⁻¹ + 4 * s / 3) :=
      ((hasSum_geometric_of_lt_one (by positivity) hr).mul_left (2 * s / 3)).add
        (hasSum_ite_eq 0 (4 * s / 3))
    have hle := hasSum_le (fun k => ?_) hH hg
    · have hval : (y + 1 / 2) * (2 * s / 3 * (1 - s ^ 2)⁻¹ + 4 * s / 3) =
          1 + 1 / (12 * y * (y + 1)) := by
        have hden : 1 - s ^ 2 = (4 * y * (y + 1)) / (2 * y + 1) ^ 2 := by
          rw [hs]
          field_simp
          ring
        rw [hden, hs]
        field_simp
        ring
      have h1 : (y + 1 / 2) * Real.log (1 + 1 / y) ≤ 1 + 1 / (12 * y * (y + 1)) := by
        rw [← hval]
        exact mul_le_mul_of_nonneg_left hle (by positivity)
      have h2 : 1 / (12 * y * (y + 1)) ≤ 1 / y ^ 2 :=
        one_div_le_one_div_of_le (by positivity) (by nlinarith [sq_nonneg y])
      linarith
    · rcases Nat.eq_zero_or_pos k with rfl | hk
      · simp only [Nat.cast_zero, mul_zero, zero_add, div_one, mul_one, pow_one, pow_zero, ite_true]
        linarith
      · have h3 : (1 : ℝ) / (2 * k + 1) ≤ 1 / 3 := by
          refine one_div_le_one_div_of_le (by norm_num) ?_
          have : (1 : ℝ) ≤ k := by exact_mod_cast hk
          linarith
        have h4 : s ^ (2 * k + 1) = s * (s ^ 2) ^ k := by ring
        simp only [hk.ne', ↓reduceIte, add_zero]
        rw [h4]
        have h5 : 0 ≤ s * (s ^ 2) ^ k := by positivity
        nlinarith

private theorem stirlingRem_nat_add_one (N : ℕ) :
    stirlingRem ((N : ℝ) + 1) =
      Real.log (Stirling.stirlingSeq (N + 1)) - Real.log (Real.sqrt π) := by
  have hN : (0 : ℝ) < (N : ℝ) + 1 := by positivity
  have hfac : (0 : ℝ) < (N.factorial : ℝ) := by exact_mod_cast N.factorial_pos
  rw [Stirling.log_stirlingSeq_formula, Nat.factorial_succ]
  unfold stirlingRem
  rw [Real.Gamma_nat_eq_factorial, Nat.cast_mul, Real.log_mul (by positivity) hfac.ne',
    Real.log_sqrt (by positivity), Real.log_sqrt Real.pi_pos.le,
    Real.log_mul (by norm_num) Real.pi_pos.ne', Nat.cast_succ,
    Real.log_mul (by norm_num) hN.ne', Real.log_div hN.ne' (Real.exp_pos 1).ne', Real.log_exp]
  ring

private theorem tendsto_stirlingRem_nat :
    Tendsto (fun N : ℕ => stirlingRem ((N : ℝ) + 1)) atTop (𝓝 0) := by
  have h1 := (tendsto_add_atTop_iff_nat 1).2 Stirling.tendsto_stirlingSeq_sqrt_pi
  have h2 := ((Real.continuousAt_log (Real.sqrt_pos.2 Real.pi_pos).ne').tendsto.comp h1).sub_const
    (Real.log (Real.sqrt π))
  simp only [sub_self] at h2
  exact h2.congr fun N => (stirlingRem_nat_add_one N).symm

private theorem hasDerivAt_stirlingRem {y : ℝ} (hy : 0 < y) :
    HasDerivAt stirlingRem (digammaR y - Real.log y + 1 / (2 * y)) y := by
  have h1 := (((hasDerivAt_id y).sub_const (1 / 2 : ℝ)).mul (Real.hasDerivAt_log hy.ne')).sub
    (hasDerivAt_id y) |>.add_const (Real.log (Real.sqrt (2 * π)))
  have h2 := (hasDerivAt_log_Gamma hy).sub h1
  refine h2.congr_deriv ?_
  simp only [id]
  field_simp
  ring

private theorem tendsto_stirlingRem_add_nat {x : ℝ} (hx : 0 < x) :
    Tendsto (fun N : ℕ => stirlingRem (x + N)) atTop (𝓝 0) := by
  have hB : ∀ N : ℕ, 1 ≤ N → ‖stirlingRem (x + N) - stirlingRem ((N : ℝ) + 1)‖ ≤
      3 / (2 * N) * |x - 1| := by
    intro N hN
    have hN1 : (1 : ℝ) ≤ N := by exact_mod_cast hN
    have := (convex_Ici (N : ℝ)).norm_image_sub_le_of_norm_hasDerivWithin_le
      (f := stirlingRem) (f' := fun y => digammaR y - Real.log y + 1 / (2 * y))
      (C := 3 / (2 * N)) (x := (N : ℝ) + 1) (y := x + N)
      (fun y hy =>
        (hasDerivAt_stirlingRem (by have := Set.mem_Ici.1 hy; linarith)).hasDerivWithinAt)
      (fun y hy => by
        have hy := Set.mem_Ici.1 hy
        have hy0 : 0 < y := by linarith
        have h1 := abs_digammaR_sub_log_le_of_pos hy0
        rw [Real.norm_eq_abs]
        have h2 : |1 / (2 * y)| = 1 / (2 * y) := abs_of_pos (by positivity)
        have h3 : 1 / y ≤ 1 / (N : ℝ) := one_div_le_one_div_of_le (by linarith) hy
        calc |digammaR y - Real.log y + 1 / (2 * y)|
            ≤ |digammaR y - Real.log y| + |1 / (2 * y)| := abs_add_le _ _
          _ ≤ 3 / (2 * N) := by
            rw [h2]
            have : 1 / (2 * y) = (1 / y) / 2 := by field_simp
            rw [this]
            have h4 : 3 / (2 * (N : ℝ)) = (1 / (N : ℝ)) * (3 / 2) := by field_simp
            rw [h4]
            nlinarith)
      (Set.mem_Ici.2 (by linarith)) (Set.mem_Ici.2 (by linarith))
    convert this using 2
    rw [Real.norm_eq_abs, show x + (N : ℝ) - ((N : ℝ) + 1) = x - 1 by ring]
  have hlim : Tendsto (fun N : ℕ => ‖stirlingRem ((N : ℝ) + 1)‖ + 3 / 2 * |x - 1| * (1 / (N : ℝ)))
      atTop (𝓝 0) := by
    have h1 := (tendsto_stirlingRem_nat).norm
    have h2 := (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul (3 / 2 * |x - 1|)
    simpa using h1.add h2
  refine squeeze_zero_norm' ?_ hlim
  filter_upwards [eventually_ge_atTop 1] with N hN
  have hb := hB N hN
  have hN0 : (0 : ℝ) < N := by exact_mod_cast hN
  have : 3 / (2 * (N : ℝ)) * |x - 1| = 3 / 2 * |x - 1| * (1 / (N : ℝ)) := by
    field_simp
  rw [this] at hb
  have h5 := norm_sub_norm_le (stirlingRem (x + N)) (stirlingRem ((N : ℝ) + 1))
  linarith

/-- Telescoping: `E(x) - E(x + N) = ∑_{k<N} a(x + k)`, hence it lies in `[0, 2/x]`. -/
private theorem stirlingRem_sub_add_nat_bounds {x : ℝ} (hx : 1 ≤ x) (N : ℕ) :
    0 ≤ stirlingRem x - stirlingRem (x + N) ∧ stirlingRem x - stirlingRem (x + N) ≤ 2 / x := by
  have hx0 : 0 < x := by linarith
  have key : stirlingRem x - stirlingRem (x + N) =
      ∑ k ∈ Finset.range N, ((x + k + 1 / 2) * Real.log (1 + 1 / (x + k)) - 1) := by
    induction N with
    | zero => simp
    | succ N ih =>
      rw [Finset.sum_range_succ, ← ih, ← stirlingRem_sub (by positivity : 0 < x + N)]
      push_cast
      rw [add_assoc x (N : ℝ) 1]
      ring
  rw [key]
  refine ⟨Finset.sum_nonneg fun k _ => (stirling_step_bounds (by positivity)).1, ?_⟩
  have hsum := (summable_inv_add_pow hx0 le_rfl).sum_le_tsum (Finset.range N)
    (fun i _ => by positivity)
  have hT : ∑' n : ℕ, 1 / ((n : ℝ) + x) ^ 2 ≤ 2 / x := by
    have h2 := trigammaR_add_one_le hx0
    have h3 := trigammaR_eq_add hx0
    have h4 : 1 / x ^ 2 ≤ 1 / x := one_div_le_one_div_of_le hx0 (by nlinarith)
    have : trigammaR x = ∑' n : ℕ, 1 / ((n : ℝ) + x) ^ 2 := rfl
    have h5 : 2 / x = 1 / x + 1 / x := by ring
    linarith
  refine le_trans (Finset.sum_le_sum fun k _ => ?_) (hsum.trans hT)
  rw [show 1 / ((k : ℝ) + x) ^ 2 = 1 / (x + k) ^ 2 by rw [add_comm]]
  exact (stirling_step_bounds (by positivity)).2

theorem abs_log_Gamma_sub_stirling_le : ∃ C : ℝ, ∀ x : ℝ, 1 ≤ x →
    |Real.log (Real.Gamma x) -
      (x * Real.log x - x - Real.log x / 2 + Real.log (Real.sqrt (2 * π)))| ≤ C / x := by
  refine ⟨2, fun x hx => ?_⟩
  have hx0 : 0 < x := by linarith
  have hE : Real.log (Real.Gamma x) -
      (x * Real.log x - x - Real.log x / 2 + Real.log (Real.sqrt (2 * π))) = stirlingRem x := by
    unfold stirlingRem
    ring
  rw [hE]
  have hlim : Tendsto (fun N : ℕ => stirlingRem x - stirlingRem (x + N)) atTop
      (𝓝 (stirlingRem x - 0)) := tendsto_const_nhds.sub (tendsto_stirlingRem_add_nat hx0)
  rw [sub_zero] at hlim
  have h1 : 0 ≤ stirlingRem x :=
    ge_of_tendsto' hlim fun N => (stirlingRem_sub_add_nat_bounds hx N).1
  have h2 : stirlingRem x ≤ 2 / x :=
    le_of_tendsto' hlim fun N => (stirlingRem_sub_add_nat_bounds hx N).2
  rw [abs_of_nonneg h1]
  exact h2

end Singmaster
end

section
/- Singmaster.MRSTT.BinomReal -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The real binomial coefficient and the function `f_t`

Section 2 of Matomäki–Radziwiłł–Shao–Tao–Teräväinen, *Singmaster's conjecture in the interior of
Pascal's triangle*. The binomial coefficient is extended to real arguments by
`binomR x y = Γ(x+1) / (Γ(y+1) Γ(x-y+1))`. For `t > 1` and `m > 0` the map `n ↦ binomR n m` is
strictly increasing on `[m, ∞)` from `1` to `∞`, so `fT t m` is the unique `n > m` with
`binomR n m = t` (`lt_fT`, `binomR_fT`, `eq_fT`); integer solutions of `C(n, m) = t` lie on this
curve (`natCast_eq_fT`). The implicit function theorem shows that `fT t` is smooth on `(0, ∞)`
(`contDiffOn_fT`), and differentiating `log binomR (f_t m) m = log t` gives the formula (2.11) for
`f_t'` (`deriv_fT`) and the second derivative formula (`iteratedDeriv_two_fT`). Proposition 2.1
(`fT_estimates`) gives the sizes of `f_t`, `f_t'`, `f_t''` for large `m` and `t` with
`2 m ≤ f_t(m)`; the analytic cores (`core_size`, `core_deriv`, `core_second`) rest on the
asymptotics of `ψ`, `ψ'`, `ψ''` and Stirling's formula from `Singmaster.MRSTT.Digamma`.
-/

namespace Singmaster

open Real Filter Topology

private theorem coreI_slope_bounds {a b : ℝ} (ha : 0 < a) (hab : a < b) :
    digammaR a * (b - a) ≤ Real.log (Real.Gamma b) - Real.log (Real.Gamma a) ∧
      Real.log (Real.Gamma b) - Real.log (Real.Gamma a) ≤ digammaR b * (b - a) := by
  have hb : 0 < b := ha.trans hab
  have hc := Real.convexOn_log_Gamma
  have hba : 0 < b - a := by linarith
  have h1 := hc.deriv_le_slope (Set.mem_Ioi.2 ha) (Set.mem_Ioi.2 hb)
    hab (hasDerivAt_log_Gamma ha).differentiableAt
  have h2 := hc.slope_le_deriv (Set.mem_Ioi.2 ha) (Set.mem_Ioi.2 hb)
    hab (hasDerivAt_log_Gamma hb).differentiableAt
  have hd1 : deriv (Real.log ∘ Real.Gamma) a = digammaR a := rfl
  have hd2 : deriv (Real.log ∘ Real.Gamma) b = digammaR b := rfl
  rw [hd1, slope_def_field] at h1
  rw [hd2, slope_def_field] at h2
  simp only [Function.comp] at h1 h2
  constructor
  · exact (le_div_iff₀ hba).1 h1
  · exact (div_le_iff₀ hba).1 h2

private theorem coreI_digamma_le_log {x : ℝ} (hx : 0 < x) : digammaR x ≤ Real.log x := by
  have hc := Real.convexOn_log_Gamma
  have h := hc.deriv_le_slope (Set.mem_Ioi.2 hx) (Set.mem_Ioi.2 (by linarith : 0 < x + 1))
    (by linarith) (hasDerivAt_log_Gamma hx).differentiableAt
  have hd : deriv (Real.log ∘ Real.Gamma) x = digammaR x := rfl
  rw [hd, slope_def_field] at h
  simp only [Function.comp, add_sub_cancel_left, div_one] at h
  have hG : Real.log (Real.Gamma (x + 1)) = Real.log (Real.Gamma x) + Real.log x := by
    rw [Real.Gamma_add_one hx.ne', Real.log_mul hx.ne' (Real.Gamma_pos_of_pos hx).ne', add_comm]
  rwa [hG, add_sub_cancel_left] at h

private theorem coreI_stirling : ∃ M : ℝ, ∀ m : ℝ, M ≤ m →
    1 ≤ m ∧ |Real.log (Real.Gamma (m + 1)) - (m * Real.log m - m)| ≤ m / 16 := by
  obtain ⟨C₂, hC₂⟩ := abs_log_Gamma_sub_stirling_le
  set K : ℝ := |C₂| + |Real.log (Real.sqrt (2 * π))| with hK
  have hlo := (Real.isLittleO_log_id_atTop).def (c := 1 / 32) (by norm_num)
  have hev : ∀ᶠ m : ℝ in atTop, 1 ≤ m ∧ ‖Real.log m‖ ≤ 1 / 32 * ‖id m‖ ∧ 32 * K ≤ m := by
    filter_upwards [eventually_ge_atTop (1 : ℝ), hlo, eventually_ge_atTop (32 * K)] with m h1 h2 h3
    exact ⟨h1, h2, h3⟩
  obtain ⟨M, hM⟩ := eventually_atTop.1 hev
  refine ⟨M, fun m hm => ?_⟩
  obtain ⟨h1, h2, h3⟩ := hM m hm
  refine ⟨h1, ?_⟩
  have hm0 : 0 < m := by linarith
  simp only [id, Real.norm_eq_abs] at h2
  rw [abs_of_pos hm0] at h2
  have hlogm := (abs_le.1 h2)
  have hS := hC₂ m h1
  have hGm : Real.log (Real.Gamma (m + 1)) = Real.log (Real.Gamma m) + Real.log m := by
    rw [Real.Gamma_add_one hm0.ne', Real.log_mul hm0.ne' (Real.Gamma_pos_of_pos hm0).ne',
      add_comm]
  have hCm : C₂ / m ≤ |C₂| := by
    calc C₂ / m ≤ |C₂ / m| := le_abs_self _
      _ = |C₂| / m := by rw [abs_div, abs_of_pos hm0]
      _ ≤ |C₂| := div_le_self (abs_nonneg _) h1
  have hCm' : -|C₂| ≤ -(C₂ / m) := by
    have : -(C₂ / m) ≥ -|C₂| := by
      have := neg_abs_le (C₂ / m)
      have h5 : |C₂ / m| ≤ |C₂| := by
        rw [abs_div, abs_of_pos hm0]; exact div_le_self (abs_nonneg _) h1
      linarith
    exact this
  have hs := abs_le.1 hS
  have hc0 := le_abs_self (Real.log (Real.sqrt (2 * π)))
  have hc1 := neg_abs_le (Real.log (Real.sqrt (2 * π)))
  have hCa := le_abs_self C₂
  have hCb := neg_abs_le C₂
  have hCm2 : C₂ / m ≤ |C₂| := hCm
  rw [abs_le]
  have hmK : K ≤ m / 32 := by linarith
  rw [hGm]
  constructor <;> linarith [abs_nonneg C₂, abs_nonneg (Real.log (Real.sqrt (2 * π)))]

private theorem coreI_digamma_lower : ∃ N : ℝ, 1 ≤ N ∧ ∀ y : ℝ, N ≤ y →
    Real.log y - 1 / 16 ≤ digammaR y := by
  obtain ⟨C₁, hC₁⟩ := abs_digammaR_sub_log_le
  refine ⟨max 1 (16 * |C₁|), le_max_left _ _, fun y hy => ?_⟩
  have hy1 : 1 ≤ y := (le_max_left _ _).trans hy
  have hy2 : 16 * |C₁| ≤ y := (le_max_right _ _).trans hy
  have hy0 : 0 < y := by linarith
  have h := hC₁ y hy1
  have h2 : C₁ / y ≤ 1 / 16 := by
    calc C₁ / y ≤ |C₁| / y := div_le_div_of_nonneg_right (le_abs_self _) hy0.le
      _ ≤ 1 / 16 := by rw [div_le_iff₀ hy0]; linarith
  have := (abs_le.1 h).1
  have h3 : -(C₁ / y) ≥ -(1 / 16) := by linarith
  linarith

theorem core_size : ∃ m₀ : ℝ, 0 < m₀ ∧ ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ t m n : ℝ,
    1 < t → m₀ ≤ m → 2 * m ≤ n →
    Real.log (Real.Gamma (n + 1)) - Real.log (Real.Gamma (n - m + 1)) -
      Real.log (Real.Gamma (m + 1)) = Real.log t →
    (c * m * t ^ (1 / m) ≤ n ∧ n ≤ C * m * t ^ (1 / m)) ∧ 1 / 2 ≤ Real.log t / m ∧
    Real.log t / m / 8 ≤ Real.log (n / m) ∧ Real.log (n / m) ≤ Real.log t / m := by
  obtain ⟨M, hM⟩ := coreI_stirling
  obtain ⟨N, hN1, hN⟩ := coreI_digamma_lower
  refine ⟨max (max M N) 10, by positivity, Real.exp (-2), 1, Real.exp_pos _, one_pos,
    fun t m n ht hm hn hD => ?_⟩
  have hmM : M ≤ m := ((le_max_left _ _).trans (le_max_left _ _)).trans hm
  have hmN : N ≤ m := ((le_max_right _ _).trans (le_max_left _ _)).trans hm
  have hm10 : 10 ≤ m := (le_max_right _ _).trans hm
  have hm0 : 0 < m := by linarith
  have hn0 : 0 < n := by linarith
  obtain ⟨hm1, hSt⟩ := hM m hmM
  have hSt' := abs_le.1 hSt
  set A : ℝ := n - m + 1 with hA
  have hAm : m + 1 ≤ A := by rw [hA]; linarith
  have hA0 : 0 < A := by linarith
  have hAn : n / 2 ≤ A := by rw [hA]; linarith
  have hAlt : A < n + 1 := by rw [hA]; linarith
  obtain ⟨hsl1, hsl2⟩ := coreI_slope_bounds hA0 hAlt
  have hdiff : n + 1 - A = m := by rw [hA]; ring
  rw [hdiff] at hsl1 hsl2
  have hψA : Real.log A - 1 / 16 ≤ digammaR A := hN A (by linarith)
  have hψn : digammaR (n + 1) ≤ Real.log (n + 1) :=
    coreI_digamma_le_log (by linarith)
  have hlog2 := Real.log_two_lt_d9
  have hlog2' := Real.log_two_gt_d9
  have hlogA : Real.log n - Real.log 2 ≤ Real.log A := by
    rw [← Real.log_div hn0.ne' (by norm_num)]
    exact Real.log_le_log (by positivity) hAn
  have hlogAm : Real.log m ≤ Real.log A := Real.log_le_log hm0 (by linarith)
  have hlogn1 : Real.log (n + 1) ≤ Real.log n + Real.log 2 := by
    rw [← Real.log_mul hn0.ne' (by norm_num)]
    exact Real.log_le_log (by linarith) (by linarith)
  have hL : Real.log t = m * (Real.log t / m) := by field_simp
  set L : ℝ := Real.log t / m with hLdef
  have hlogdiv : Real.log (n / m) = Real.log n - Real.log m := Real.log_div hn0.ne' hm0.ne'
  -- lower bound on L
  have h1 : m * (Real.log A - 1 / 16) ≤ m * digammaR A :=
    mul_le_mul_of_nonneg_left hψA hm0.le
  have h2 : m * digammaR (n + 1) ≤ m * Real.log (n + 1) :=
    mul_le_mul_of_nonneg_left hψn hm0.le
  have hLlow : m * (Real.log A - Real.log m + 7 / 8) ≤ m * L := by
    linarith
  have hLlow' : Real.log A - Real.log m + 7 / 8 ≤ L := le_of_mul_le_mul_left hLlow hm0
  have h4 : m * Real.log (n + 1) ≤ m * (Real.log n + Real.log 2) :=
    mul_le_mul_of_nonneg_left hlogn1 hm0.le
  have h5 : m * Real.log 2 ≤ m * (7 / 10) := mul_le_mul_of_nonneg_left (by linarith) hm0.le
  have hLup : m * L ≤ m * (Real.log n - Real.log m + 2) := by
    linarith
  have hLup' : L ≤ Real.log n - Real.log m + 2 := le_of_mul_le_mul_left hLup hm0
  have hL1 : Real.log (n / m) ≤ L := by rw [hlogdiv]; linarith
  have hL2 : L - 2 ≤ Real.log (n / m) := by rw [hlogdiv]; linarith
  have hL3 : 1 / 2 ≤ L := by linarith
  have hnm : 2 ≤ n / m := by rw [le_div_iff₀ hm0]; linarith
  have hlogR : Real.log 2 ≤ Real.log (n / m) := Real.log_le_log (by norm_num) hnm
  have hnm0 : 0 < n / m := by positivity
  have hrpow : t ^ (1 / m) = Real.exp L := by
    rw [Real.rpow_def_of_pos (by linarith), hLdef]; congr 1; ring
  refine ⟨⟨?_, ?_⟩, hL3, ?_, hL1⟩
  · rw [hrpow]
    have : Real.exp (L - 2) ≤ n / m := by
      rw [← Real.exp_log hnm0]; exact Real.exp_le_exp.2 hL2
    rw [Real.exp_sub] at this
    have h3 : Real.exp (-2) = Real.exp 0 / Real.exp 2 := by rw [← Real.exp_sub]; norm_num
    rw [le_div_iff₀ hm0] at this
    rw [h3, Real.exp_zero]
    calc 1 / Real.exp 2 * m * Real.exp L = Real.exp L / Real.exp 2 * m := by ring
      _ ≤ n := this
  · rw [hrpow]
    have : n / m ≤ Real.exp L := by
      rw [← Real.exp_log hnm0]; exact Real.exp_le_exp.2 hL1
    rw [div_le_iff₀ hm0] at this
    linarith
  · by_cases h : L ≤ 5
    · linarith
    · linarith

private theorem coreII_basic : ∃ y₀ : ℝ, 1 ≤ y₀ ∧ ∀ y : ℝ, y₀ ≤ y →
    (1 / (2 * y) ≤ trigammaR y ∧ trigammaR y ≤ 2 / y) ∧
    (1 / (2 * y ^ 2) ≤ -tetragammaR y ∧ -tetragammaR y ≤ 2 / y ^ 2) := by
  obtain ⟨C₁, h₁⟩ := abs_trigammaR_sub_inv_le
  obtain ⟨C₂, h₂⟩ := abs_tetragammaR_add_inv_sq_le
  refine ⟨max 1 (max (2 * |C₁|) (2 * |C₂|)), le_max_left _ _, fun y hy => ?_⟩
  have hy1 : 1 ≤ y := le_trans (le_max_left _ _) hy
  have hy2 : 2 * |C₁| ≤ y := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hy
  have hy3 : 2 * |C₂| ≤ y := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hy
  have hy0 : 0 < y := by linarith
  have e1 := h₁ y hy1
  have e2 := h₂ y hy1
  have k1 : C₁ / y ^ 2 ≤ 1 / (2 * y) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [le_abs_self C₁]
  have k2 : C₂ / y ^ 3 ≤ 1 / (2 * y ^ 2) := by
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith [le_abs_self C₂, sq_nonneg y]
  have a1 := abs_le.1 (e1.trans k1)
  have a2 := abs_le.1 (e2.trans k2)
  have f1 : 1 / y = 2 * (1 / (2 * y)) := by field_simp
  have f2 : 1 / y ^ 2 = 2 * (1 / (2 * y ^ 2)) := by field_simp
  have f3 : 2 / y = 4 * (1 / (2 * y)) := by field_simp; ring
  have f4 : 2 / y ^ 2 = 4 * (1 / (2 * y ^ 2)) := by field_simp; ring
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
  · linarith
  · linarith
  · linarith
  · linarith

private theorem coreII_mvt {f f' : ℝ → ℝ} {y₀ a b : ℝ}
    (hd : ∀ x, y₀ ≤ x → HasDerivAt f (f' x) x) (ha : y₀ ≤ a) (hab : a ≤ b) :
    ∃ ξ, a ≤ ξ ∧ ξ ≤ b ∧ f b - f a = f' ξ * (b - a) := by
  rcases hab.eq_or_lt with h | h
  · exact ⟨a, le_rfl, h.le, by rw [← h]; ring⟩
  · have hc : ContinuousOn f (Set.Icc a b) := fun x hx =>
      (hd x (ha.trans hx.1)).continuousAt.continuousWithinAt
    obtain ⟨ξ, hξ, hξ'⟩ := exists_hasDerivAt_eq_slope f f' h hc
      (fun x hx => hd x (ha.trans hx.1.le))
    refine ⟨ξ, hξ.1.le, hξ.2.le, ?_⟩
    rw [hξ']
    exact (div_mul_cancel₀ _ (sub_ne_zero.mpr h.ne')).symm

private theorem coreII_M1 : ∃ y₀ : ℝ, 1 ≤ y₀ ∧ ∀ a b : ℝ, y₀ ≤ a → a ≤ b →
    (b - a) / (2 * b) ≤ digammaR b - digammaR a ∧
      digammaR b - digammaR a ≤ 2 * (b - a) / a := by
  obtain ⟨y₀, hy₀, hb⟩ := coreII_basic
  refine ⟨y₀, hy₀, fun a b ha hab => ?_⟩
  have hapos : 0 < a := by linarith
  obtain ⟨ξ, hξa, hξb, he⟩ := coreII_mvt (f := digammaR) (f' := trigammaR) (y₀ := y₀)
    (fun x hx => hasDerivAt_digammaR (by linarith)) ha hab
  have hξ : 0 < ξ := by linarith
  have ⟨⟨l, u⟩, _⟩ := hb ξ (ha.trans hξa)
  have hba : 0 ≤ b - a := by linarith
  rw [he]
  constructor
  · calc (b - a) / (2 * b) = 1 / (2 * b) * (b - a) := by ring
      _ ≤ trigammaR ξ * (b - a) := by
        apply mul_le_mul_of_nonneg_right _ hba
        exact le_trans (by gcongr) l
  · calc trigammaR ξ * (b - a)
        _ ≤ 2 / a * (b - a) := by
          apply mul_le_mul_of_nonneg_right _ hba
          exact le_trans u (by gcongr)
        _ = 2 * (b - a) / a := by ring

private theorem coreII_M2 : ∃ y₀ : ℝ, 1 ≤ y₀ ∧ ∀ a b : ℝ, y₀ ≤ a → a ≤ b →
    (b - a) / (2 * b ^ 2) ≤ trigammaR a - trigammaR b ∧
      trigammaR a - trigammaR b ≤ 2 * (b - a) / a ^ 2 := by
  obtain ⟨y₀, hy₀, hb⟩ := coreII_basic
  refine ⟨y₀, hy₀, fun a b ha hab => ?_⟩
  have hapos : 0 < a := by linarith
  obtain ⟨ξ, hξa, hξb, he⟩ := coreII_mvt (f := trigammaR) (f' := tetragammaR) (y₀ := y₀)
    (fun x hx => hasDerivAt_trigammaR (by linarith)) ha hab
  have hξ : 0 < ξ := by linarith
  have ⟨_, ⟨l, u⟩⟩ := hb ξ (ha.trans hξa)
  have hba : 0 ≤ b - a := by linarith
  have he' : trigammaR a - trigammaR b = -tetragammaR ξ * (b - a) := by linarith
  rw [he']
  constructor
  · calc (b - a) / (2 * b ^ 2) = 1 / (2 * b ^ 2) * (b - a) := by ring
      _ ≤ -tetragammaR ξ * (b - a) := by
        apply mul_le_mul_of_nonneg_right _ hba
        exact le_trans (by gcongr) l
  · calc -tetragammaR ξ * (b - a)
        _ ≤ 2 / a ^ 2 * (b - a) := by
          apply mul_le_mul_of_nonneg_right _ hba
          exact le_trans u (by gcongr)
        _ = 2 * (b - a) / a ^ 2 := by ring

private theorem coreII_Log : ∃ y₀ : ℝ, 1 ≤ y₀ ∧ ∀ a b : ℝ, y₀ ≤ a → a ≤ b →
    (Real.log b - Real.log a) / 2 ≤ digammaR b - digammaR a ∧
      digammaR b - digammaR a ≤ 2 * (Real.log b - Real.log a) := by
  obtain ⟨y₀, hy₀, hb⟩ := coreII_basic
  refine ⟨y₀, hy₀, fun a b ha hab => ?_⟩
  have hapos : 0 < a := by linarith
  have hba : 0 ≤ b - a := by linarith
  obtain ⟨ξ, hξa, hξb, he⟩ := coreII_mvt
    (f := fun x => digammaR x - 1 / 2 * Real.log x)
    (f' := fun x => trigammaR x - 1 / 2 * x⁻¹) (y₀ := y₀)
    (fun x hx => (hasDerivAt_digammaR (by linarith)).sub
      ((Real.hasDerivAt_log (by linarith : x ≠ 0)).const_mul (1 / 2))) ha hab
  obtain ⟨ζ, hζa, hζb, he2⟩ := coreII_mvt
    (f := fun x => 2 * Real.log x - digammaR x)
    (f' := fun x => 2 * x⁻¹ - trigammaR x) (y₀ := y₀)
    (fun x hx => ((Real.hasDerivAt_log (by linarith : x ≠ 0)).const_mul 2).sub
      (hasDerivAt_digammaR (by linarith))) ha hab
  have hξ : 0 < ξ := by linarith
  have hζ : 0 < ζ := by linarith
  have ⟨⟨l, _⟩, _⟩ := hb ξ (ha.trans hξa)
  have ⟨⟨_, u⟩, _⟩ := hb ζ (ha.trans hζa)
  have e1 : 1 / 2 * ξ⁻¹ = 1 / (2 * ξ) := by field_simp
  have e2 : 2 * ζ⁻¹ = 2 / ζ := by field_simp
  have p1 : 0 ≤ (trigammaR ξ - 1 / 2 * ξ⁻¹) * (b - a) :=
    mul_nonneg (by rw [e1]; linarith) hba
  have p2 : 0 ≤ (2 * ζ⁻¹ - trigammaR ζ) * (b - a) :=
    mul_nonneg (by rw [e2]; linarith) hba
  constructor <;> nlinarith

private theorem coreII_half_log {x : ℝ} (hx : 0 < x) : Real.log x ≤ x / 2 := by
  have h1 := Real.log_le_sub_one_of_pos (by positivity : 0 < x / 2)
  have h2 : Real.log (x / 2) = Real.log x - Real.log 2 := Real.log_div hx.ne' (by norm_num)
  have h3 := Real.log_two_lt_d9
  linarith

private theorem coreII_G1 {m n : ℝ} (hm : 1 ≤ m) (hn : 2 * m ≤ n) :
    1 / 4 * ((n - 2 * m) / n) * Real.log (n / m) ≤ Real.log ((n - m + 1) / (m + 1)) ∧
    Real.log ((n - m + 1) / (m + 1)) ≤ 8 * ((n - 2 * m) / n) * Real.log (n / m) := by
  have hm0 : 0 < m := by linarith
  obtain ⟨x, rfl⟩ : ∃ x, n = x * m := ⟨n / m, by field_simp⟩
  have hx2 : 2 ≤ x := by nlinarith
  have hx0 : 0 < x := by linarith
  have hxm : x * m / m = x := mul_div_cancel_right₀ x hm0.ne'
  have hf : (x * m - 2 * m) / (x * m) = (x - 2) / x := by field_simp
  rw [hxm, hf]
  have hA : 0 < x * m - m + 1 := by nlinarith
  have hB : 0 < m + 1 := by linarith
  have hA' : x * m - m + 1 ≠ 0 := hA.ne'
  have hlx0 : 0 ≤ Real.log x := Real.log_nonneg (by linarith)
  have hlx2 : 1 / 2 ≤ Real.log x := by
    have := Real.log_le_log (by norm_num : (0 : ℝ) < 2) hx2
    have := Real.log_two_gt_d9
    linarith
  have hf0 : 0 ≤ (x - 2) / x := div_nonneg (by linarith) hx0.le
  have hratio : (x * m - m + 1) / (m + 1) ≤ x := by
    rw [div_le_iff₀ hB]; nlinarith
  have hl_le : Real.log ((x * m - m + 1) / (m + 1)) ≤ Real.log x :=
    Real.log_le_log (by positivity) hratio
  have hhalf := coreII_half_log hx0
  constructor
  · by_cases hx : 8 ≤ x
    · have h1 : 7 * x / 16 ≤ (x * m - m + 1) / (m + 1) := by
        rw [le_div_iff₀ hB]
        nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ x - 8) (by linarith : (0 : ℝ) ≤ m - 1)]
      have h2 : x ≤ (7 * x / 16) ^ 3 := by nlinarith [sq_nonneg x, mul_pos hx0 hx0]
      have h3 : x ≤ ((x * m - m + 1) / (m + 1)) ^ 3 :=
        h2.trans (pow_le_pow_left₀ (by positivity) h1 3)
      have h4 := Real.log_le_log hx0 h3
      rw [Real.log_pow] at h4
      have hf1 : (x - 2) / x ≤ 1 := by rw [div_le_one hx0]; linarith
      push_cast at h4
      nlinarith [mul_nonneg hlx0 (sub_nonneg.2 hf1)]
    · rw [not_le] at hx
      have h1 := Real.one_sub_inv_le_log_of_pos
        (by positivity : 0 < (x * m - m + 1) / (m + 1))
      rw [inv_div] at h1
      have h2 : (x - 2) / x ≤ 1 - (m + 1) / (x * m - m + 1) := by
        have : 1 - (m + 1) / (x * m - m + 1) = (x - 2) * m / (x * m - m + 1) := by
          rw [eq_div_iff hA', sub_mul, one_mul, div_mul_cancel₀ _ hA']; ring
        rw [this, div_le_div_iff₀ hx0 hA]
        nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ x - 2) (by linarith : (0 : ℝ) ≤ m - 1)]
      have h3 : 0 ≤ 1 - Real.log x / 4 := by linarith
      nlinarith [mul_nonneg hf0 h3]
  · by_cases hx : 4 ≤ x
    · have hf1 : 1 / 2 ≤ (x - 2) / x := by
        rw [div_le_div_iff₀ (by norm_num) hx0]; linarith
      nlinarith [mul_nonneg hlx0 (by linarith : (0 : ℝ) ≤ 8 * ((x - 2) / x) - 1)]
    · rw [not_le] at hx
      have h1 := Real.log_le_sub_one_of_pos
        (by positivity : 0 < (x * m - m + 1) / (m + 1))
      have h2 : (x * m - m + 1) / (m + 1) - 1 ≤ 4 * ((x - 2) / x) := by
        have : (x * m - m + 1) / (m + 1) - 1 = (x - 2) * m / (m + 1) := by
          field_simp; ring
        rw [this, show 4 * ((x - 2) / x) = 4 * (x - 2) / x by ring,
          div_le_div_iff₀ hB hx0]
        nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ x - 2) (by nlinarith : (0 : ℝ) ≤
          4 * m + 4 - x * m)]
      nlinarith [mul_nonneg hf0 (by linarith : (0 : ℝ) ≤ Real.log x - 1 / 2)]

private theorem coreII_G2 {m n : ℝ} (hm : 1 ≤ m) (hn : 2 * m ≤ n) :
    Real.log (n / m) / 6 ≤ Real.log ((n + 1) / (m + 1)) ∧
    Real.log ((n + 1) / (m + 1)) ≤ Real.log (n / m) := by
  have hm0 : 0 < m := by linarith
  obtain ⟨x, rfl⟩ : ∃ x, n = x * m := ⟨n / m, by field_simp⟩
  have hx2 : 2 ≤ x := by nlinarith
  have hx0 : 0 < x := by linarith
  have hxm : x * m / m = x := mul_div_cancel_right₀ x hm0.ne'
  rw [hxm]
  have hA : 0 < x * m + 1 := by nlinarith
  have hB : 0 < m + 1 := by linarith
  have hlx0 : 0 ≤ Real.log x := Real.log_nonneg (by linarith)
  have hratio : (x * m + 1) / (m + 1) ≤ x := by
    rw [div_le_iff₀ hB]; nlinarith
  have hhalf := coreII_half_log hx0
  refine ⟨?_, Real.log_le_log (by positivity) hratio⟩
  by_cases hx : 4 ≤ x
  · have h1 : x / 2 ≤ (x * m + 1) / (m + 1) := by
      rw [le_div_iff₀ hB]; nlinarith
    have h2 : x ≤ (x / 2) ^ 3 := by nlinarith [sq_nonneg x, mul_pos hx0 hx0]
    have h3 : x ≤ ((x * m + 1) / (m + 1)) ^ 3 :=
      h2.trans (pow_le_pow_left₀ (by positivity) h1 3)
    have h4 := Real.log_le_log hx0 h3
    rw [Real.log_pow] at h4
    push_cast at h4
    linarith
  · rw [not_le] at hx
    have h1 := Real.one_sub_inv_le_log_of_pos (by positivity : 0 < (x * m + 1) / (m + 1))
    rw [inv_div] at h1
    have h2 : 1 / 3 ≤ 1 - (m + 1) / (x * m + 1) := by
      have : 1 - (m + 1) / (x * m + 1) = (x - 1) * m / (x * m + 1) := by
        field_simp; ring
      rw [this, div_le_div_iff₀ (by norm_num) hA]
      nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ x - 2) (by linarith : (0 : ℝ) ≤ m - 1)]
    linarith

theorem core_deriv : ∃ m₀ : ℝ, 0 < m₀ ∧ ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ m n L : ℝ,
    m₀ ≤ m → 2 * m ≤ n → 1 / 2 ≤ L → L / 8 ≤ Real.log (n / m) → Real.log (n / m) ≤ L →
    c * (n - 2 * m) * L / m ≤
      (digammaR (n - m + 1) - digammaR (m + 1)) / (digammaR (n + 1) - digammaR (n - m + 1)) ∧
    (digammaR (n - m + 1) - digammaR (m + 1)) / (digammaR (n + 1) - digammaR (n - m + 1)) ≤
      C * (n - 2 * m) * L / m := by
  obtain ⟨y₁, hy₁, hM1⟩ := coreII_M1
  obtain ⟨y₂, hy₂, hLog⟩ := coreII_Log
  refine ⟨max y₁ y₂, lt_of_lt_of_le one_pos (hy₁.trans (le_max_left _ _)),
    1 / 256, 64, by norm_num, by norm_num, ?_⟩
  intro m n L hm hn hL1 hL2 hL3
  have hm1 : y₁ ≤ m := (le_max_left _ _).trans hm
  have hm2 : y₂ ≤ m := (le_max_right _ _).trans hm
  have hm' : 1 ≤ m := hy₁.trans hm1
  have hm0 : 0 < m := by linarith
  have hn0 : 0 < n := by linarith
  have hA : 0 < n - m + 1 := by linarith
  have hB : 0 < m + 1 := by linarith
  have hAB : m + 1 ≤ n - m + 1 := by linarith
  have hAn : n + 1 - (n - m + 1) = m := by ring
  obtain ⟨hQ1, hQ2⟩ := hM1 (n - m + 1) (n + 1) (by linarith) (by linarith)
  rw [hAn] at hQ1 hQ2
  obtain ⟨hP1, hP2⟩ := hLog (m + 1) (n - m + 1) (by linarith) hAB
  rw [← Real.log_div hA.ne' hB.ne'] at hP1 hP2
  obtain ⟨hG1, hG2⟩ := coreII_G1 hm' hn
  have hQlo : m / (4 * n) ≤ digammaR (n + 1) - digammaR (n - m + 1) := by
    refine le_trans ?_ hQ1
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have hQhi : digammaR (n + 1) - digammaR (n - m + 1) ≤ 4 * m / n := by
    refine hQ2.trans ?_
    rw [div_le_div_iff₀ hA hn0]
    nlinarith
  have hQpos : 0 < digammaR (n + 1) - digammaR (n - m + 1) := lt_of_lt_of_le (by positivity) hQlo
  have hf0 : 0 ≤ (n - 2 * m) / n := div_nonneg (by linarith) hn0.le
  have hL0 : 0 < L := by linarith
  have hlx : 0 ≤ Real.log (n / m) := by linarith
  have hfL : (n - 2 * m) / n * L = (n - 2 * m) * L / n := by ring
  have hfl := mul_le_mul_of_nonneg_left hL2 hf0
  have hfl2 := mul_le_mul_of_nonneg_left hL3 hf0
  have hnm : 0 ≤ (n - 2 * m) * L / m := div_nonneg (mul_nonneg (by linarith) hL0.le) hm0.le
  constructor
  · rw [le_div_iff₀ hQpos]
    have k1 := mul_le_mul_of_nonneg_left hQhi hnm
    have k2 : (n - 2 * m) * L / m * (4 * m / n) = 4 * ((n - 2 * m) / n * L) := by
      field_simp
    have k3 : 1 / 256 * (n - 2 * m) * L / m = 1 / 256 * ((n - 2 * m) * L / m) := by ring
    rw [k3, mul_assoc]
    nlinarith
  · rw [div_le_iff₀ hQpos]
    have k1 := mul_le_mul_of_nonneg_left hQlo hnm
    have k2 : (n - 2 * m) * L / m * (m / (4 * n)) = 1 / 4 * ((n - 2 * m) / n * L) := by
      field_simp
    have k3 : 64 * (n - 2 * m) * L / m = 64 * ((n - 2 * m) * L / m) := by ring
    rw [k3, mul_assoc]
    nlinarith

private theorem coreII_alg {a b c p q r m n h : ℝ} (hm : 0 < m) (hn : 2 * m ≤ n)
    (hh : 1 / 2 ≤ h) (hab : a ≤ b)
    (hD1 : (c - b) * n ≤ 4 * m) (hD2 : m ≤ 4 * n * (c - b))
    (hca1 : h / 12 ≤ c - a) (hca2 : c - a ≤ 2 * h)
    (hp0 : 0 < p) (hp : p * m ≤ 2) (hr0 : 0 < r) (hr : r * n ≤ 2)
    (hq1 : m ≤ 8 * n ^ 2 * (q - r)) (hq2 : n ^ 2 * (q - r) ≤ 8 * m) :
    h ^ 2 * m ≤ 1152 * (n ^ 2 * ((c - b) ^ 2 * p + (c - a) ^ 2 * q - (b - a) ^ 2 * r)) ∧
    n ^ 2 * ((c - b) ^ 2 * p + (c - a) ^ 2 * q - (b - a) ^ 2 * r) ≤ 224 * (h ^ 2 * m) := by
  have hn0 : 0 < n := by linarith
  have hD0 : 0 ≤ c - b := by
    by_contra hneg
    rw [not_le] at hneg
    nlinarith
  have hba : 0 ≤ b - a := by linarith
  have hT : (c - b) ^ 2 * p + (c - a) ^ 2 * q - (b - a) ^ 2 * r
      = (c - b) ^ 2 * p + (c - a) ^ 2 * (q - r) + r * ((c - b) * ((c - a) + (b - a))) := by
    ring
  have hca0 : 0 ≤ c - a := by linarith
  have hh0 : 0 < h := by linarith
  rw [hT]
  have t1 : 0 ≤ (c - b) ^ 2 * p := mul_nonneg (sq_nonneg _) hp0.le
  have t3 : 0 ≤ r * ((c - b) * ((c - a) + (b - a))) :=
    mul_nonneg hr0.le (mul_nonneg hD0 (by linarith))
  constructor
  · have e1 : (h / 12) ^ 2 ≤ (c - a) ^ 2 := pow_le_pow_left₀ (by positivity) hca1 2
    have e2 : (h / 12) ^ 2 * (m / 8) ≤ (c - a) ^ 2 * (n ^ 2 * (q - r)) :=
      mul_le_mul e1 (by linarith) (by positivity) (sq_nonneg _)
    have e3 : n ^ 2 * ((c - a) ^ 2 * (q - r)) = (c - a) ^ 2 * (n ^ 2 * (q - r)) := by ring
    have e4 : 0 ≤ n ^ 2 * ((c - b) ^ 2 * p) := by positivity
    have e5 : 0 ≤ n ^ 2 * (r * ((c - b) * ((c - a) + (b - a)))) := by positivity
    nlinarith
  · -- upper bounds on the three terms
    have u1 : n ^ 2 * ((c - b) ^ 2 * p) ≤ 32 * m := by
      have : ((c - b) * n) ^ 2 ≤ (4 * m) ^ 2 :=
        pow_le_pow_left₀ (mul_nonneg hD0 hn0.le) hD1 2
      have h2 : n ^ 2 * ((c - b) ^ 2 * p) = ((c - b) * n) ^ 2 * p := by ring
      rw [h2]
      calc ((c - b) * n) ^ 2 * p ≤ (4 * m) ^ 2 * p := mul_le_mul_of_nonneg_right this hp0.le
        _ = 16 * m * (p * m) := by ring
        _ ≤ 16 * m * 2 := mul_le_mul_of_nonneg_left hp (by positivity)
        _ = 32 * m := by ring
    have u2 : n ^ 2 * ((c - a) ^ 2 * (q - r)) ≤ 32 * (h ^ 2 * m) := by
      have e1 : (c - a) ^ 2 ≤ (2 * h) ^ 2 := pow_le_pow_left₀ hca0 hca2 2
      have e3 : n ^ 2 * ((c - a) ^ 2 * (q - r)) = (c - a) ^ 2 * (n ^ 2 * (q - r)) := by ring
      rw [e3]
      calc (c - a) ^ 2 * (n ^ 2 * (q - r)) ≤ (2 * h) ^ 2 * (8 * m) :=
            mul_le_mul e1 hq2 (by nlinarith) (sq_nonneg _)
        _ = 32 * (h ^ 2 * m) := by ring
    have u3 : n ^ 2 * (r * ((c - b) * ((c - a) + (b - a)))) ≤ 32 * (h * m) := by
      have h2 : n ^ 2 * (r * ((c - b) * ((c - a) + (b - a))))
          = (r * n) * ((c - b) * n) * ((c - a) + (b - a)) := by ring
      rw [h2]
      have hrD : (r * n) * ((c - b) * n) ≤ 2 * (4 * m) :=
        mul_le_mul hr hD1 (mul_nonneg hD0 hn0.le) (by norm_num)
      calc (r * n) * ((c - b) * n) * ((c - a) + (b - a))
          ≤ 2 * (4 * m) * ((c - a) + (b - a)) :=
            mul_le_mul_of_nonneg_right hrD (by linarith)
        _ ≤ 2 * (4 * m) * (4 * h) :=
            mul_le_mul_of_nonneg_left (by linarith) (by positivity)
        _ = 32 * (h * m) := by ring
    have hhh : h ≤ 2 * h ^ 2 := by nlinarith
    have hm1 : 1 ≤ 4 * h ^ 2 := by nlinarith
    nlinarith [mul_le_mul_of_nonneg_right hhh hm.le, mul_le_mul_of_nonneg_right hm1 hm.le]

private theorem coreII_second_abs {a b c p q r m n L lx lam : ℝ} (hm' : 1 ≤ m)
    (hn : 2 * m ≤ n) (hL2 : L / 8 ≤ lx) (hL3 : lx ≤ L) (hlx : 1 / 2 ≤ lx)
    (hQ1 : m / (2 * (n + 1)) ≤ c - b) (hQ2 : c - b ≤ 2 * m / (n - m + 1))
    (hR1 : m / (2 * (n + 1) ^ 2) ≤ q - r) (hR2 : q - r ≤ 2 * m / (n - m + 1) ^ 2)
    (hab : a ≤ b) (hS1 : lam / 2 ≤ c - a) (hS2 : c - a ≤ 2 * lam)
    (hG1 : lx / 6 ≤ lam) (hG2 : lam ≤ lx)
    (hp0 : 0 < p) (hp : p * m ≤ 2) (hr0 : 0 < r) (hr : r * n ≤ 2) :
    1 / 4718592 * n * (L / m) ^ 2 ≤ ((c - b) ^ 2 * p + (c - a) ^ 2 * q - (b - a) ^ 2 * r) /
        (c - b) ^ 3 ∧
    ((c - b) ^ 2 * p + (c - a) ^ 2 * q - (b - a) ^ 2 * r) / (c - b) ^ 3 ≤
      14336 * n * (L / m) ^ 2 := by
  have hm0 : 0 < m := by linarith
  have hn0 : 0 < n := by linarith
  have hA : 0 < n - m + 1 := by linarith
  have hQlo : m / (4 * n) ≤ c - b := by
    refine le_trans ?_ hQ1
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  have hQhi : c - b ≤ 4 * m / n := by
    refine hQ2.trans ?_
    rw [div_le_div_iff₀ hA hn0]
    nlinarith
  have hQpos : 0 < c - b := lt_of_lt_of_le (by positivity) hQlo
  rw [le_div_iff₀ hn0] at hQhi
  rw [div_le_iff₀ (by positivity)] at hQlo
  have hqr0 : 0 ≤ q - r := le_trans (by positivity) hR1
  have hq1 : m ≤ 8 * n ^ 2 * (q - r) := by
    rw [div_le_iff₀ (by positivity)] at hR1
    have h1 : 2 * (n + 1) ^ 2 ≤ 8 * n ^ 2 := by nlinarith
    calc m ≤ (q - r) * (2 * (n + 1) ^ 2) := hR1
      _ ≤ (q - r) * (8 * n ^ 2) := mul_le_mul_of_nonneg_left h1 hqr0
      _ = 8 * n ^ 2 * (q - r) := by ring
  have hq2 : n ^ 2 * (q - r) ≤ 8 * m := by
    rw [le_div_iff₀ (by positivity)] at hR2
    have h1 : n ^ 2 ≤ 4 * (n - m + 1) ^ 2 := by nlinarith
    calc n ^ 2 * (q - r) ≤ 4 * (n - m + 1) ^ 2 * (q - r) :=
          mul_le_mul_of_nonneg_right h1 hqr0
      _ = 4 * ((q - r) * (n - m + 1) ^ 2) := by ring
      _ ≤ 4 * (2 * m) := by linarith
      _ = 8 * m := by ring
  obtain ⟨hk1, hk2⟩ := coreII_alg (h := lx) hm0 hn hlx hab hQhi (by linarith only [hQlo])
    (by linarith only [hS1, hG1]) (by linarith only [hS2, hG2]) hp0 hp hr0 hr hq1 hq2
  have hD3a : n ^ 3 * (c - b) ^ 3 ≤ 64 * m ^ 3 := by
    have := pow_le_pow_left₀ (by positivity) hQhi 3
    nlinarith
  have hD3b : m ^ 3 ≤ 64 * (n ^ 3 * (c - b) ^ 3) := by
    have := pow_le_pow_left₀ (by positivity) hQlo 3
    nlinarith
  have hD3 : 0 < (c - b) ^ 3 := pow_pos hQpos 3
  have hL0 : 0 < L := by linarith
  have hlx0 : 0 ≤ lx := by linarith
  constructor
  · rw [le_div_iff₀ hD3]
    refine le_of_mul_le_mul_left ?_ (by positivity : 0 < n ^ 2)
    have e1 : n ^ 2 * (1 / 4718592 * n * (L / m) ^ 2 * (c - b) ^ 3) =
        1 / 4718592 * (L ^ 2 / m ^ 2) * (n ^ 3 * (c - b) ^ 3) := by
      field_simp
    have e2 : 1 / 4718592 * (L ^ 2 / m ^ 2) * (n ^ 3 * (c - b) ^ 3) ≤
        1 / 4718592 * (L ^ 2 / m ^ 2) * (64 * m ^ 3) :=
      mul_le_mul_of_nonneg_left hD3a (by positivity)
    have e3 : 1 / 4718592 * (L ^ 2 / m ^ 2) * (64 * m ^ 3) = L ^ 2 * m / 73728 := by
      field_simp; ring
    have e4 : (L / 8) ^ 2 ≤ lx ^ 2 := pow_le_pow_left₀ (by positivity) hL2 2
    have e5 := mul_le_mul_of_nonneg_right e4 hm0.le
    rw [e1]
    linarith only [e2, e3, e5, hk1]
  · rw [div_le_iff₀ hD3]
    refine le_of_mul_le_mul_left ?_ (by positivity : 0 < n ^ 2)
    have e1 : n ^ 2 * (14336 * n * (L / m) ^ 2 * (c - b) ^ 3) =
        14336 * (L ^ 2 / m ^ 2) * (n ^ 3 * (c - b) ^ 3) := by
      field_simp
    have e2 : 14336 * (L ^ 2 / m ^ 2) * (m ^ 3 / 64) ≤
        14336 * (L ^ 2 / m ^ 2) * (n ^ 3 * (c - b) ^ 3) :=
      mul_le_mul_of_nonneg_left (by linarith only [hD3b]) (by positivity)
    have e3 : 14336 * (L ^ 2 / m ^ 2) * (m ^ 3 / 64) = 224 * (L ^ 2 * m) := by
      field_simp; ring
    have e4 : lx ^ 2 ≤ L ^ 2 := pow_le_pow_left₀ hlx0 hL3 2
    have e5 := mul_le_mul_of_nonneg_right e4 hm0.le
    rw [e1]
    linarith only [e2, e3, e5, hk2]

theorem core_second : ∃ m₀ : ℝ, 0 < m₀ ∧ ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ m n L : ℝ,
    m₀ ≤ m → 2 * m ≤ n → 1 / 2 ≤ L → L / 8 ≤ Real.log (n / m) → Real.log (n / m) ≤ L →
    c * n * (L / m) ^ 2 ≤
      ((digammaR (n + 1) - digammaR (n - m + 1)) ^ 2 * trigammaR (m + 1) +
        (digammaR (n + 1) - digammaR (m + 1)) ^ 2 * trigammaR (n - m + 1) -
        (digammaR (n - m + 1) - digammaR (m + 1)) ^ 2 * trigammaR (n + 1)) /
        (digammaR (n + 1) - digammaR (n - m + 1)) ^ 3 ∧
    ((digammaR (n + 1) - digammaR (n - m + 1)) ^ 2 * trigammaR (m + 1) +
        (digammaR (n + 1) - digammaR (m + 1)) ^ 2 * trigammaR (n - m + 1) -
        (digammaR (n - m + 1) - digammaR (m + 1)) ^ 2 * trigammaR (n + 1)) /
        (digammaR (n + 1) - digammaR (n - m + 1)) ^ 3 ≤ C * n * (L / m) ^ 2 := by
  obtain ⟨y₁, hy₁, hM1⟩ := coreII_M1
  obtain ⟨y₂, hy₂, hM2⟩ := coreII_M2
  obtain ⟨y₃, hy₃, hLog⟩ := coreII_Log
  obtain ⟨y₄, hy₄, hbas⟩ := coreII_basic
  refine ⟨max (max y₁ y₂) (max y₃ y₄),
    lt_of_lt_of_le one_pos (hy₁.trans ((le_max_left _ _).trans (le_max_left _ _))),
    1 / 4718592, 14336, by norm_num, by norm_num, ?_⟩
  intro m n L hm hn hL1 hL2 hL3
  have hm1 : y₁ ≤ m := ((le_max_left _ _).trans (le_max_left _ _)).trans hm
  have hm2 : y₂ ≤ m := ((le_max_right _ _).trans (le_max_left _ _)).trans hm
  have hm3 : y₃ ≤ m := ((le_max_left _ _).trans (le_max_right _ _)).trans hm
  have hm4 : y₄ ≤ m := ((le_max_right _ _).trans (le_max_right _ _)).trans hm
  have hm' : 1 ≤ m := hy₁.trans hm1
  have hm0 : 0 < m := by linarith
  have hn0 : 0 < n := by linarith
  have hA : 0 < n - m + 1 := by linarith
  have hB : 0 < m + 1 := by linarith
  have hAB : m + 1 ≤ n - m + 1 := by linarith
  have hAn : n + 1 - (n - m + 1) = m := by ring
  have hx2 : 2 ≤ n / m := by rw [le_div_iff₀ hm0]; linarith
  have hlx : 1 / 2 ≤ Real.log (n / m) := by
    have := Real.log_le_log (by norm_num : (0 : ℝ) < 2) hx2
    have := Real.log_two_gt_d9
    linarith
  obtain ⟨hQ1, hQ2⟩ := hM1 (n - m + 1) (n + 1) (by linarith) (by linarith)
  rw [hAn] at hQ1 hQ2
  obtain ⟨hR1, hR2⟩ := hM2 (n - m + 1) (n + 1) (by linarith) (by linarith)
  rw [hAn] at hR1 hR2
  obtain ⟨hP1, -⟩ := hLog (m + 1) (n - m + 1) (by linarith) hAB
  rw [← Real.log_div hA.ne' hB.ne'] at hP1
  have hPnn : 0 ≤ Real.log ((n - m + 1) / (m + 1)) :=
    Real.log_nonneg ((one_le_div hB).2 hAB)
  obtain ⟨hS1, hS2⟩ := hLog (m + 1) (n + 1) (by linarith) (by linarith)
  rw [← Real.log_div (by linarith) hB.ne'] at hS1 hS2
  obtain ⟨hG1, hG2⟩ := coreII_G2 hm' hn
  have hp : trigammaR (m + 1) * m ≤ 2 := by
    have := (hbas (m + 1) (by linarith)).1.2
    rw [le_div_iff₀ hB] at this
    nlinarith
  have hr : trigammaR (n + 1) * n ≤ 2 := by
    have := (hbas (n + 1) (by linarith)).1.2
    rw [le_div_iff₀ (by linarith : (0 : ℝ) < n + 1)] at this
    nlinarith
  exact coreII_second_abs hm' hn hL2 hL3 hlx hQ1 hQ2 hR1 hR2
    (by linarith only [hP1, hPnn]) hS1 hS2 hG1 hG2 (trigammaR_pos hB)
    hp (trigammaR_pos (by linarith : (0 : ℝ) < n + 1)) hr

open Set
open scoped ContDiff

/-- The binomial coefficient of real arguments, `Γ(x+1)/(Γ(y+1)Γ(x-y+1))`. -/
noncomputable def binomR (x y : ℝ) : ℝ :=
  Real.Gamma (x + 1) / (Real.Gamma (y + 1) * Real.Gamma (x - y + 1))

theorem binomR_natCast {n m : ℕ} (h : m ≤ n) : binomR n m = n.choose m := by
  rw [Nat.cast_choose ℝ h, binomR, ← Real.Gamma_nat_eq_factorial, ← Real.Gamma_nat_eq_factorial,
    ← Real.Gamma_nat_eq_factorial, Nat.cast_sub h]

/-- `log Γ` is smooth on `(0, ∞)`. -/
private theorem contDiffAt_logGamma {n : WithTop ℕ∞} {x : ℝ} (hx : 0 < x) :
    ContDiffAt ℝ n (fun y => Real.log (Real.Gamma y)) x := by
  have hopen : IsOpen {s : ℂ | 0 < s.re} := isOpen_lt continuous_const Complex.continuous_re
  have hdiff : DifferentiableOn ℂ Complex.Gamma {s : ℂ | 0 < s.re} := fun s hs =>
    (Complex.differentiableAt_Gamma s fun m h => by
      have := congrArg Complex.re h
      simp only [Complex.neg_re, Complex.natCast_re] at this
      have h0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
      have hs' : 0 < s.re := hs
      linarith).differentiableWithinAt
  have h1 : ContDiffAt ℂ n Complex.Gamma (x : ℂ) :=
    (hdiff.contDiffOn hopen).contDiffAt (hopen.mem_nhds (by simpa using hx))
  have h2 : ContDiffAt ℝ n Complex.Gamma (x : ℂ) := h1.restrict_scalars ℝ
  have h3 : ContDiffAt ℝ n (fun y : ℝ => Complex.Gamma (y : ℂ)) x :=
    h2.comp x Complex.ofRealCLM.contDiff.contDiffAt
  have hG : ContDiffAt ℝ n Real.Gamma x :=
    (Complex.reCLM.contDiff.contDiffAt.comp x h3 :)
  exact (Real.contDiffAt_log.2 (Real.Gamma_pos_of_pos hx).ne').comp x hG

private theorem digammaR_strictMonoOn : StrictMonoOn digammaR (Ioi 0) := by
  refine strictMonoOn_of_deriv_pos (convex_Ioi 0) ?_ fun x hx => ?_
  · exact fun x hx => (hasDerivAt_digammaR hx).continuousAt.continuousWithinAt
  · rw [interior_Ioi] at hx
    rw [(hasDerivAt_digammaR hx).deriv]
    exact trigammaR_pos hx

/-- The logarithm of the real binomial coefficient, as a function of `(m, n)`. -/
private noncomputable def lb (m n : ℝ) : ℝ :=
  Real.log (Real.Gamma (n + 1)) - Real.log (Real.Gamma (m + 1)) -
    Real.log (Real.Gamma (n - m + 1))

private theorem binomR_pos {m n : ℝ} (hm : 0 < m) (hmn : m ≤ n) : 0 < binomR n m := by
  have h1 : 0 < n + 1 := by linarith
  have h2 : 0 < m + 1 := by linarith
  have h3 : 0 < n - m + 1 := by linarith
  unfold binomR
  have := Real.Gamma_pos_of_pos h1
  have := Real.Gamma_pos_of_pos h2
  have := Real.Gamma_pos_of_pos h3
  positivity

private theorem log_binomR {m n : ℝ} (hm : 0 < m) (hmn : m ≤ n) :
    Real.log (binomR n m) = lb m n := by
  have h1 := Real.Gamma_pos_of_pos (by linarith : 0 < n + 1)
  have h2 := Real.Gamma_pos_of_pos (by linarith : 0 < m + 1)
  have h3 := Real.Gamma_pos_of_pos (by linarith : 0 < n - m + 1)
  rw [binomR, lb, Real.log_div h1.ne' (mul_pos h2 h3).ne', Real.log_mul h2.ne' h3.ne']
  ring

private theorem lb_self {m : ℝ} : lb m m = 0 := by
  simp [lb]

private theorem hasDerivAt_lb {m n : ℝ} (hm : 0 < m) (hmn : m ≤ n) :
    HasDerivAt (lb m) (digammaR (n + 1) - digammaR (n - m + 1)) n := by
  have h1 : HasDerivAt (fun y : ℝ => Real.log (Real.Gamma (y + 1))) (digammaR (n + 1)) n := by
    have := (hasDerivAt_log_Gamma (by linarith : 0 < n + 1)).comp n
      ((hasDerivAt_id n).add_const 1)
    exact this.congr_deriv (mul_one _)
  have h2 : HasDerivAt (fun y : ℝ => Real.log (Real.Gamma (y - m + 1)))
      (digammaR (n - m + 1)) n := by
    have := (hasDerivAt_log_Gamma (by linarith : 0 < n - m + 1)).comp n
      (((hasDerivAt_id n).sub_const m).add_const 1)
    exact this.congr_deriv (mul_one _)
  have := (h1.sub (hasDerivAt_const n (Real.log (Real.Gamma (m + 1))))).sub h2
  refine (this.congr_deriv (by ring)).congr_of_eventuallyEq ?_
  exact Eventually.of_forall fun y => rfl

private theorem lb_strictMonoOn {m : ℝ} (hm : 0 < m) : StrictMonoOn (lb m) (Ici m) := by
  refine strictMonoOn_of_deriv_pos (convex_Ici m) ?_ fun n hn => ?_
  · exact fun n hn => (hasDerivAt_lb hm hn).continuousAt.continuousWithinAt
  · rw [interior_Ici] at hn
    have hn' : m < n := hn
    rw [(hasDerivAt_lb hm hn'.le).deriv, sub_pos]
    exact digammaR_strictMonoOn (Set.mem_Ioi.2 (by linarith)) (Set.mem_Ioi.2 (by linarith))
      (by linarith)

/-- `ψ` is unbounded above. -/
private theorem exists_digammaR_ge (B : ℝ) : ∃ y : ℝ, 1 ≤ y ∧ B ≤ digammaR y := by
  obtain ⟨C, hC⟩ := abs_digammaR_sub_log_le
  have hC0 : 0 ≤ C := by
    have := (abs_nonneg _).trans (hC 1 le_rfl)
    simpa using this
  refine ⟨max 1 (Real.exp (B + C)), le_max_left _ _, ?_⟩
  set y := max 1 (Real.exp (B + C)) with hy
  have hy1 : 1 ≤ y := le_max_left _ _
  have h1 := (abs_le.1 (hC y hy1)).1
  have h2 : C / y ≤ C := div_le_self hC0 hy1
  have h3 : B + C ≤ Real.log y := by
    calc B + C = Real.log (Real.exp (B + C)) := (Real.log_exp _).symm
      _ ≤ Real.log y := Real.log_le_log (Real.exp_pos _) (le_max_right _ _)
  linarith

/-- Slope bound from convexity: `m ψ(n - m + 1) ≤ log Γ(n+1) - log Γ(n-m+1)`. -/
private theorem mul_digammaR_le {m n : ℝ} (hm : 0 < m) (hmn : m ≤ n) :
    m * digammaR (n - m + 1) ≤
      Real.log (Real.Gamma (n + 1)) - Real.log (Real.Gamma (n - m + 1)) := by
  have hc := Real.convexOn_log_Gamma
  have h := hc.deriv_le_slope (Set.mem_Ioi.2 (by linarith : 0 < n - m + 1))
    (Set.mem_Ioi.2 (by linarith : 0 < n + 1)) (by linarith)
    (hasDerivAt_log_Gamma (by linarith : 0 < n - m + 1)).differentiableAt
  have hd : deriv (Real.log ∘ Real.Gamma) (n - m + 1) = digammaR (n - m + 1) := rfl
  rw [hd, slope_def_field] at h
  simp only [Function.comp, show n + 1 - (n - m + 1) = m by ring] at h
  rw [le_div_iff₀ hm] at h
  linarith

private theorem exists_lb_eq {t m : ℝ} (ht : 1 < t) (hm : 0 < m) :
    ∃ n : ℝ, m < n ∧ lb m n = Real.log t := by
  have hlt : 0 < Real.log t := Real.log_pos ht
  obtain ⟨y, hy1, hy⟩ := exists_digammaR_ge ((Real.log t + Real.log (Real.Gamma (m + 1))) / m)
  set N := y + m - 1 with hN
  have hmN : m ≤ N := by rw [hN]; linarith
  have hNm : N - m + 1 = y := by rw [hN]; ring
  have hlbN : Real.log t ≤ lb m N := by
    have h1 := mul_digammaR_le hm hmN
    rw [hNm] at h1
    have h2 : Real.log t + Real.log (Real.Gamma (m + 1)) ≤ m * digammaR y := by
      rwa [div_le_iff₀ hm, mul_comm] at hy
    unfold lb
    rw [hNm]
    linarith
  have hcont : ContinuousOn (lb m) (Icc m N) := fun n hn =>
    (hasDerivAt_lb hm hn.1).continuousAt.continuousWithinAt
  obtain ⟨n, hn, hne⟩ := intermediate_value_Icc hmN hcont
    ⟨by rw [lb_self]; exact hlt.le, hlbN⟩
  refine ⟨n, lt_of_le_of_ne hn.1 ?_, hne⟩
  rintro rfl
  rw [lb_self] at hne
  linarith

theorem exists_binomR_eq {t m : ℝ} (ht : 1 < t) (hm : 0 < m) :
    ∃ n : ℝ, m < n ∧ binomR n m = t := by
  obtain ⟨n, hn, h⟩ := exists_lb_eq ht hm
  refine ⟨n, hn, ?_⟩
  have h1 := binomR_pos hm hn.le
  have := log_binomR hm hn.le
  rw [h] at this
  exact Real.log_injOn_pos (Set.mem_Ioi.2 h1) (Set.mem_Ioi.2 (by linarith)) this

/-- `f_t(m)`: for `t > 1` and `m > 0`, the unique `n > m` with `binomR n m = t`
(any junk value otherwise). -/
noncomputable def fT (t m : ℝ) : ℝ := Classical.epsilon fun n => m < n ∧ binomR n m = t

private theorem fT_spec {t m : ℝ} (ht : 1 < t) (hm : 0 < m) :
    m < fT t m ∧ binomR (fT t m) m = t :=
  Classical.epsilon_spec (p := fun n => m < n ∧ binomR n m = t) (exists_binomR_eq ht hm)

theorem lt_fT {t m : ℝ} (ht : 1 < t) (hm : 0 < m) : m < fT t m := (fT_spec ht hm).1

theorem binomR_fT {t m : ℝ} (ht : 1 < t) (hm : 0 < m) : binomR (fT t m) m = t :=
  (fT_spec ht hm).2

theorem eq_fT {t m n : ℝ} (ht : 1 < t) (hm : 0 < m) (hmn : m < n) (h : binomR n m = t) :
    n = fT t m := by
  have h1 := lt_fT ht hm
  have h2 := binomR_fT ht hm
  have h3 : lb m n = lb m (fT t m) := by
    rw [← log_binomR hm hmn.le, ← log_binomR hm h1.le, h, h2]
  exact (lb_strictMonoOn hm).injOn (Set.mem_Ici.2 hmn.le) (Set.mem_Ici.2 h1.le) h3

/-- Integer solutions of `C(n, m) = t` lie on `f_t`. -/
theorem natCast_eq_fT {t n m : ℕ} (ht : 2 ≤ t) (hm : 1 ≤ m) (h : n.choose m = t) :
    (n : ℝ) = fT t m := by
  have hmn : m < n := by
    by_contra hcon
    rcases Nat.lt_or_ge n m with h1 | h1
    · rw [Nat.choose_eq_zero_of_lt h1] at h
      omega
    · have : n = m := le_antisymm (not_lt.1 hcon) h1
      subst this
      rw [Nat.choose_self] at h
      omega
  refine eq_fT (by exact_mod_cast ht) (by exact_mod_cast hm) (by exact_mod_cast hmn) ?_
  rw [binomR_natCast hmn.le, h]

private theorem isInvertible_of_apply_one_ne {f : ℝ →L[ℝ] ℝ} (h : f 1 ≠ 0) : f.IsInvertible := by
  have hf : ∀ x : ℝ, f x = x * f 1 := fun x => by
    simpa using f.map_smul x (1 : ℝ)
  refine ContinuousLinearMap.IsInvertible.of_inverse (g := (f 1)⁻¹ • ContinuousLinearMap.id ℝ ℝ)
    ?_ ?_
  · refine ContinuousLinearMap.ext fun x => ?_
    change f ((f 1)⁻¹ * x) = x
    rw [hf ((f 1)⁻¹ * x)]
    field_simp
  · refine ContinuousLinearMap.ext fun x => ?_
    change (f 1)⁻¹ * f x = x
    rw [hf x]
    field_simp

/-- The equation `lb m n = log t` as a function on `ℝ × ℝ`. -/
private noncomputable def lbp (p : ℝ × ℝ) : ℝ := lb p.1 p.2

private theorem contDiffAt_lbp {k : WithTop ℕ∞} {m n : ℝ} (hm : 0 < m) (hmn : m < n) :
    ContDiffAt ℝ k lbp (m, n) := by
  have hL : ∀ x : ℝ, 0 < x → ∀ f : ℝ × ℝ → ℝ, ContDiffAt ℝ k f (m, n) → f (m, n) = x →
      ContDiffAt ℝ k (fun p => Real.log (Real.Gamma (f p))) (m, n) := fun x hx f hf hfx =>
    (contDiffAt_logGamma (by rw [hfx]; exact hx)).comp (m, n) hf
  have h1 := hL (n + 1) (by linarith) (fun p => p.2 + 1)
    (contDiffAt_snd.add contDiffAt_const) rfl
  have h2 := hL (m + 1) (by linarith) (fun p => p.1 + 1)
    (contDiffAt_fst.add contDiffAt_const) rfl
  have h3 := hL (n - m + 1) (by linarith) (fun p => p.2 - p.1 + 1)
    ((contDiffAt_snd.sub contDiffAt_fst).add contDiffAt_const) rfl
  exact (h1.sub h2).sub h3

private theorem isInvertible_fderiv_lbp {m n : ℝ} (hm : 0 < m) (hmn : m < n) :
    (fderiv ℝ lbp (m, n) ∘SL ContinuousLinearMap.inr ℝ ℝ ℝ).IsInvertible := by
  have hG := contDiffAt_lbp (k := 1) hm hmn
  apply isInvertible_of_apply_one_ne
  have h1 : HasDerivAt (fun y : ℝ => lbp (m, y)) (fderiv ℝ lbp (m, n) (0, 1)) n := by
    have h0 : HasDerivAt (fun y : ℝ => (m, y)) ((0 : ℝ), (1 : ℝ)) n :=
      (hasDerivAt_const n m).prodMk (hasDerivAt_id n)
    exact (hG.differentiableAt one_ne_zero).hasFDerivAt.comp_hasDerivAt n h0
  have h2 := hasDerivAt_lb hm hmn.le
  have h3 : fderiv ℝ lbp (m, n) (0, 1) = digammaR (n + 1) - digammaR (n - m + 1) :=
    h1.unique h2
  have h4 : digammaR (n - m + 1) < digammaR (n + 1) :=
    digammaR_strictMonoOn (Set.mem_Ioi.2 (by linarith)) (Set.mem_Ioi.2 (by linarith))
      (by linarith)
  simp only [ContinuousLinearMap.comp_apply]
  rw [show (ContinuousLinearMap.inr ℝ ℝ ℝ) 1 = (0, 1) from rfl, h3]
  linarith

private theorem contDiffAt_fT {k : WithTop ℕ∞} (hk : k ≠ 0) {t m : ℝ} (ht : 1 < t)
    (hm : 0 < m) : ContDiffAt ℝ k (fT t) m := by
  have hmn : m < fT t m := lt_fT ht hm
  have hG := contDiffAt_lbp (k := k) hm hmn
  have hinv := isInvertible_fderiv_lbp hm hmn
  have hψ : ContDiffAt ℝ k (hG.implicitFunction hk hinv) m := hG.contDiffAt_implicitFunction hk hinv
  have h0 : hG.implicitFunction hk hinv m = fT t m := hG.implicitFunction_apply_self hk hinv
  have hev := hG.eventually_apply_implicitFunction hk hinv
  have hlogt : lbp (m, fT t m) = Real.log t := by
    unfold lbp
    rw [← log_binomR hm hmn.le, binomR_fT ht hm]
  have h1 : ∀ᶠ x in 𝓝 m, x < hG.implicitFunction hk hinv x := by
    have hc : ContinuousAt (fun x => hG.implicitFunction hk hinv x - x) m :=
      hψ.continuousAt.sub continuousAt_id
    have : 0 < hG.implicitFunction hk hinv m - m := by rw [h0]; linarith
    filter_upwards [hc.eventually (lt_mem_nhds this)] with x hx
    linarith
  have h2 : ∀ᶠ x in 𝓝 m, 0 < x := lt_mem_nhds hm
  refine hψ.congr_of_eventuallyEq ?_
  filter_upwards [hev, h1, h2] with x hx hx1 hx2
  refine (eq_fT ht hx2 hx1 ?_).symm
  have hpos := binomR_pos hx2 hx1.le
  have hlog := log_binomR hx2 hx1.le
  have : lb x (hG.implicitFunction hk hinv x) = Real.log t := by
    have := hx
    simp only [hlogt] at this
    exact this
  rw [this] at hlog
  exact Real.log_injOn_pos (Set.mem_Ioi.2 hpos) (Set.mem_Ioi.2 (by linarith)) hlog

theorem contDiffOn_fT {t : ℝ} (ht : 1 < t) : ContDiffOn ℝ 2 (fT t) (Set.Ioi 0) :=
  fun m hm => (contDiffAt_fT (by norm_num) ht (Set.mem_Ioi.1 hm)).contDiffWithinAt

theorem contDiffOn_fT_infty {t : ℝ} (ht : 1 < t) : ContDiffOn ℝ ∞ (fT t) (Set.Ioi 0) :=
  fun m hm => (contDiffAt_fT (by simp) ht (Set.mem_Ioi.1 hm)).contDiffWithinAt

private theorem hasDerivAt_fT {t m : ℝ} (ht : 1 < t) (hm : 0 < m) :
    HasDerivAt (fT t) (deriv (fT t) m) m :=
  ((contDiffAt_fT (k := 1) one_ne_zero ht hm).differentiableAt one_ne_zero).hasDerivAt

private theorem lb_fT {t x : ℝ} (ht : 1 < t) (hx : 0 < x) : lb x (fT t x) = Real.log t := by
  rw [← log_binomR hx (lt_fT ht hx).le, binomR_fT ht hx]

/-- Differentiating `log Γ(n+1) - log Γ(m+1) - log Γ(n-m+1) = log t` (equation (2.9)). -/
private theorem deriv_fT_eq {t m : ℝ} (ht : 1 < t) (hm : 0 < m) :
    deriv (fT t) m * digammaR (fT t m + 1) - digammaR (m + 1) -
      (deriv (fT t) m - 1) * digammaR (fT t m - m + 1) = 0 := by
  have hn := lt_fT ht hm
  have hf := hasDerivAt_fT ht hm
  have h1 : HasDerivAt (fun y : ℝ => Real.log (Real.Gamma (fT t y + 1)))
      (digammaR (fT t m + 1) * deriv (fT t) m) m := by
    have := (hasDerivAt_log_Gamma (by linarith : 0 < fT t m + 1)).comp m (hf.add_const 1)
    exact this
  have h2 : HasDerivAt (fun y : ℝ => Real.log (Real.Gamma (y + 1))) (digammaR (m + 1)) m := by
    have := (hasDerivAt_log_Gamma (by linarith : 0 < m + 1)).comp m
      ((hasDerivAt_id m).add_const 1)
    exact this.congr_deriv (mul_one _)
  have h3 : HasDerivAt (fun y : ℝ => Real.log (Real.Gamma (fT t y - y + 1)))
      (digammaR (fT t m - m + 1) * (deriv (fT t) m - 1)) m := by
    have := (hasDerivAt_log_Gamma (by linarith : 0 < fT t m - m + 1)).comp m
      ((hf.sub (hasDerivAt_id m)).add_const 1)
    exact this
  have h4 := (h1.sub h2).sub h3
  have h5 : HasDerivAt (fun y : ℝ => lb y (fT t y)) 0 m := by
    refine (hasDerivAt_const m (Real.log t)).congr_of_eventuallyEq ?_
    filter_upwards [lt_mem_nhds hm] with x hx
    exact lb_fT ht hx
  have h6 := h4.unique h5
  linarith

/-- (2.11): `f_t'(m) = (ψ(m+1) - ψ(n-m+1)) / (ψ(n+1) - ψ(n-m+1))` with `n = f_t(m)`. -/
theorem deriv_fT {t m : ℝ} (ht : 1 < t) (hm : 0 < m) :
    deriv (fT t) m = (digammaR (m + 1) - digammaR (fT t m - m + 1)) /
      (digammaR (fT t m + 1) - digammaR (fT t m - m + 1)) := by
  have hn := lt_fT ht hm
  have hpos : digammaR (fT t m - m + 1) < digammaR (fT t m + 1) :=
    digammaR_strictMonoOn (Set.mem_Ioi.2 (by linarith)) (Set.mem_Ioi.2 (by linarith))
      (by linarith)
  rw [eq_div_iff (sub_pos.2 hpos).ne']
  have := deriv_fT_eq ht hm
  linarith

/-- The second derivative of `f_t`: the identity obtained by differentiating (2.10) again. -/
theorem iteratedDeriv_two_fT {t m : ℝ} (ht : 1 < t) (hm : 0 < m) :
    iteratedDeriv 2 (fT t) m =
      ((digammaR (fT t m + 1) - digammaR (fT t m - m + 1)) ^ 2 * trigammaR (m + 1) +
        (digammaR (fT t m + 1) - digammaR (m + 1)) ^ 2 * trigammaR (fT t m - m + 1) -
        (digammaR (fT t m - m + 1) - digammaR (m + 1)) ^ 2 * trigammaR (fT t m + 1)) /
        (digammaR (fT t m + 1) - digammaR (fT t m - m + 1)) ^ 3 := by
  have hn := lt_fT ht hm
  have hf := hasDerivAt_fT ht hm
  set f' := deriv (fT t) m with hf'
  have hpos : digammaR (fT t m - m + 1) < digammaR (fT t m + 1) :=
    digammaR_strictMonoOn (Set.mem_Ioi.2 (by linarith)) (Set.mem_Ioi.2 (by linarith))
      (by linarith)
  have hD : 0 < digammaR (fT t m + 1) - digammaR (fT t m - m + 1) := sub_pos.2 hpos
  -- derivatives of the pieces
  have hA : HasDerivAt (fun y : ℝ => digammaR (fT t y - y + 1))
      (trigammaR (fT t m - m + 1) * (f' - 1)) m :=
    (hasDerivAt_digammaR (by linarith : 0 < fT t m - m + 1)).comp m
      ((hf.sub (hasDerivAt_id m)).add_const 1)
  have hB : HasDerivAt (fun y : ℝ => digammaR (y + 1)) (trigammaR (m + 1)) m := by
    have := (hasDerivAt_digammaR (by linarith : 0 < m + 1)).comp m
      ((hasDerivAt_id m).add_const 1)
    exact this.congr_deriv (mul_one _)
  have hC : HasDerivAt (fun y : ℝ => digammaR (fT t y + 1))
      (trigammaR (fT t m + 1) * f') m :=
    (hasDerivAt_digammaR (by linarith : 0 < fT t m + 1)).comp m (hf.add_const 1)
  have hNum := hB.fun_sub hA
  have hDen := hC.fun_sub hA
  have hq := hNum.fun_div hDen hD.ne'
  have heq : deriv (deriv (fT t)) m = deriv (fun y : ℝ =>
      (digammaR (y + 1) - digammaR (fT t y - y + 1)) /
        (digammaR (fT t y + 1) - digammaR (fT t y - y + 1))) m := by
    refine Filter.EventuallyEq.deriv_eq ?_
    filter_upwards [lt_mem_nhds hm] with x hx
    exact deriv_fT ht hx
  rw [iteratedDeriv_succ, iteratedDeriv_one, heq, hq.deriv]
  have hf'eq := deriv_fT ht hm
  rw [← hf'] at hf'eq
  set a := digammaR (m + 1)
  set b := digammaR (fT t m - m + 1)
  set c := digammaR (fT t m + 1)
  set p := trigammaR (m + 1)
  set q := trigammaR (fT t m - m + 1)
  set r := trigammaR (fT t m + 1)
  have hcb : c - b ≠ 0 := hD.ne'
  have hf'' : f' * (c - b) = a - b := by rw [hf'eq]; field_simp
  field_simp
  have h2 : f' = (a - b) / (c - b) := hf'eq
  rw [h2]
  field_simp
  ring

/-- **Proposition 2.1** (MRSTT): for `t, m` large with `2m ≤ f_t(m)`,
`f_t(m) ≍ m t^{1/m}`, `-f_t'(m) ≍ (f_t(m) - 2m) log t / m²`,
`f_t''(m) ≍ f_t(m) (log t / m²)²`. -/
theorem fT_estimates : ∃ m₀ > (0 : ℝ), ∃ c > (0 : ℝ), ∃ C > (0 : ℝ), ∀ t m : ℝ,
    m₀ ≤ m → m₀ ≤ t → 2 * m ≤ fT t m →
    (c * m * t ^ (1 / m) ≤ fT t m ∧ fT t m ≤ C * m * t ^ (1 / m)) ∧
    (c * (fT t m - 2 * m) * Real.log t / m ^ 2 ≤ -deriv (fT t) m ∧
      -deriv (fT t) m ≤ C * (fT t m - 2 * m) * Real.log t / m ^ 2) ∧
    (c * fT t m * (Real.log t / m ^ 2) ^ 2 ≤ iteratedDeriv 2 (fT t) m ∧
      iteratedDeriv 2 (fT t) m ≤ C * fT t m * (Real.log t / m ^ 2) ^ 2) := by
  obtain ⟨m₁, hm₁, c₁, C₁, hc₁, hC₁, h₁⟩ := core_size
  obtain ⟨m₂, hm₂, c₂, C₂, hc₂, hC₂, h₂⟩ := core_deriv
  obtain ⟨m₃, hm₃, c₃, C₃, hc₃, hC₃, h₃⟩ := core_second
  refine ⟨max (max m₁ m₂) (max m₃ 2), lt_max_of_lt_right (lt_max_of_lt_right (by norm_num)),
    min c₁ (min c₂ c₃), lt_min hc₁ (lt_min hc₂ hc₃), max C₁ (max C₂ C₃),
    lt_max_of_lt_left hC₁, fun t m hm ht hn => ?_⟩
  have hm1 : m₁ ≤ m := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hm
  have hm2 : m₂ ≤ m := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hm
  have hm3 : m₃ ≤ m := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hm
  have ht2 : 2 ≤ t := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) ht
  have ht1 : 1 < t := by linarith
  have hm0 : 0 < m := lt_of_lt_of_le hm₁ hm1
  have hlb : Real.log (Real.Gamma (fT t m + 1)) - Real.log (Real.Gamma (m + 1)) -
      Real.log (Real.Gamma (fT t m - m + 1)) = Real.log t := lb_fT ht1 hm0
  have hlb' : Real.log (Real.Gamma (fT t m + 1)) - Real.log (Real.Gamma (fT t m - m + 1)) -
      Real.log (Real.Gamma (m + 1)) = Real.log t := by linarith
  obtain ⟨⟨hs1, hs2⟩, hL1, hL2, hL3⟩ := h₁ t m (fT t m) ht1 hm1 hn hlb'
  set n := fT t m with hn_def
  set L := Real.log t / m with hL
  have hLm : Real.log t / m ^ 2 = L / m := by rw [hL, div_div, sq]
  have hnn : 0 ≤ n := by linarith
  have hL0 : 0 ≤ L := by linarith
  obtain ⟨hd1, hd2⟩ := h₂ m n L hm2 hn hL1 hL2 hL3
  obtain ⟨hs3, hs4⟩ := h₃ m n L hm3 hn hL1 hL2 hL3
  have hderiv : -deriv (fT t) m = (digammaR (n - m + 1) - digammaR (m + 1)) /
      (digammaR (n + 1) - digammaR (n - m + 1)) := by
    rw [deriv_fT ht1 hm0, ← hn_def, ← neg_div, neg_sub]
  have hX : 0 ≤ (n - 2 * m) * L / m := by
    have : 0 ≤ n - 2 * m := by linarith
    positivity
  have hXe : (n - 2 * m) * L / m = (n - 2 * m) * Real.log t / m ^ 2 := by
    rw [hL]; field_simp
  have hXe' : ∀ c : ℝ, c * (n - 2 * m) * Real.log t / m ^ 2 = c * ((n - 2 * m) * L / m) := by
    intro c
    rw [hXe]
    ring
  have hcmin1 : min c₁ (min c₂ c₃) ≤ c₁ := min_le_left _ _
  have hcmin2 : min c₁ (min c₂ c₃) ≤ c₂ := (min_le_right _ _).trans (min_le_left _ _)
  have hcmin3 : min c₁ (min c₂ c₃) ≤ c₃ := (min_le_right _ _).trans (min_le_right _ _)
  have hCmax1 : C₁ ≤ max C₁ (max C₂ C₃) := le_max_left _ _
  have hCmax2 : C₂ ≤ max C₁ (max C₂ C₃) := (le_max_left _ _).trans (le_max_right _ _)
  have hCmax3 : C₃ ≤ max C₁ (max C₂ C₃) := (le_max_right _ _).trans (le_max_right _ _)
  have hP : 0 ≤ m * t ^ (1 / m) := by positivity
  have hY : 0 ≤ n * (L / m) ^ 2 := by positivity
  rw [iteratedDeriv_two_fT ht1 hm0, hLm]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · calc min c₁ (min c₂ c₃) * m * t ^ (1 / m) = min c₁ (min c₂ c₃) * (m * t ^ (1 / m)) := by ring
      _ ≤ c₁ * (m * t ^ (1 / m)) := mul_le_mul_of_nonneg_right hcmin1 hP
      _ = c₁ * m * t ^ (1 / m) := by ring
      _ ≤ n := hs1
  · calc n ≤ C₁ * m * t ^ (1 / m) := hs2
      _ = C₁ * (m * t ^ (1 / m)) := by ring
      _ ≤ max C₁ (max C₂ C₃) * (m * t ^ (1 / m)) := mul_le_mul_of_nonneg_right hCmax1 hP
      _ = _ := by ring
  · rw [hderiv, hXe']
    calc min c₁ (min c₂ c₃) * ((n - 2 * m) * L / m)
        ≤ c₂ * ((n - 2 * m) * L / m) := mul_le_mul_of_nonneg_right hcmin2 hX
      _ = c₂ * (n - 2 * m) * L / m := by ring
      _ ≤ _ := hd1
  · rw [hderiv, hXe']
    calc _ ≤ C₂ * (n - 2 * m) * L / m := hd2
      _ = C₂ * ((n - 2 * m) * L / m) := by ring
      _ ≤ max C₁ (max C₂ C₃) * ((n - 2 * m) * L / m) :=
          mul_le_mul_of_nonneg_right hCmax2 hX
  · calc min c₁ (min c₂ c₃) * n * (L / m) ^ 2
        = min c₁ (min c₂ c₃) * (n * (L / m) ^ 2) := by ring
      _ ≤ c₃ * (n * (L / m) ^ 2) := mul_le_mul_of_nonneg_right hcmin3 hY
      _ = c₃ * n * (L / m) ^ 2 := by ring
      _ ≤ _ := hs3
  · calc _ ≤ C₃ * n * (L / m) ^ 2 := hs4
      _ = C₃ * (n * (L / m) ^ 2) := by ring
      _ ≤ max C₁ (max C₂ C₃) * (n * (L / m) ^ 2) := mul_le_mul_of_nonneg_right hCmax3 hY
      _ = _ := by ring

end Singmaster
end

section
/- Singmaster.MRSTT.FewIntegerValues -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# Few integer values of a function with a small nonzero derivative

Lemma 2.2 of Matomäki–Radziwiłł–Shao–Tao–Teräväinen, *Singmaster's conjecture in the interior of
Pascal's triangle* (it is implicit in Kane's work): if `0 < |f⁽ᵏ⁾(x) / k!| < |I|^(-k(k+1)/2)` on
an interval `I`, then `f` takes integer values at no more than `k` integers of `I`.

The proof interpolates `f` at `k + 1` integer points by a polynomial `P` of degree at most `k`
(`exists_iteratedDeriv_eq_zero` is the generalized Rolle theorem used to compare `f⁽ᵏ⁾` with
`P⁽ᵏ⁾`). The leading coefficient of `P` is computed by Cramer's rule from the Vandermonde system,
so it is an integer divided by the Vandermonde determinant.
-/

namespace Singmaster

open Set Polynomial Matrix

/-- **Generalized Rolle theorem**: `n + 1` increasing zeros of a `Cⁿ` function force a zero of
its `n`-th derivative between the first and the last one. -/
theorem exists_iteratedDeriv_eq_zero : ∀ (n : ℕ) {f : ℝ → ℝ} {U : Set ℝ} (x : Fin (n + 1) → ℝ),
    IsOpen U → ContDiffOn ℝ n f U → StrictMono x → Icc (x 0) (x (Fin.last n)) ⊆ U →
    (∀ i, f (x i) = 0) → ∃ ξ ∈ Icc (x 0) (x (Fin.last n)), iteratedDeriv n f ξ = 0
  | 0, f, U, x, _, _, _, _, hz => ⟨x 0, ⟨le_rfl, le_rfl⟩, by simpa using hz 0⟩
  | n + 1, f, U, x, hU, hf, hx, hsub, hz => by
    have key : ∀ i : Fin (n + 1), ∃ c ∈ Ioo (x i.castSucc) (x i.succ), deriv f c = 0 := by
      intro i
      refine exists_deriv_eq_zero (hx Fin.castSucc_lt_succ) (hf.continuousOn.mono ?_)
        (by rw [hz, hz])
      exact (Icc_subset_Icc (hx.monotone (Fin.zero_le _)) (hx.monotone (Fin.le_last _))).trans
        hsub
    choose ξ hξ hξ0 using key
    have hξmono : StrictMono ξ := by
      intro i j hij
      calc ξ i < x i.succ := (hξ i).2
        _ ≤ x j.castSucc := hx.monotone (by
            rw [Fin.le_def, Fin.val_succ, Fin.val_castSucc]; exact Fin.lt_def.1 hij)
        _ < ξ j := (hξ j).1
    have hsub' : Icc (ξ 0) (ξ (Fin.last n)) ⊆ Icc (x 0) (x (Fin.last (n + 1))) := by
      apply Icc_subset_Icc
      · simpa using (hξ 0).1.le
      · simpa using (hξ (Fin.last n)).2.le
    have hf' : ContDiffOn ℝ n (deriv f) U := hf.deriv_of_isOpen hU (by norm_cast)
    obtain ⟨c, hc, hc0⟩ := exists_iteratedDeriv_eq_zero n ξ hU hf' hξmono (hsub'.trans hsub) hξ0
    exact ⟨c, hsub' hc, by rw [iteratedDeriv_succ']; exact hc0⟩

/-- Iterated derivatives of a polynomial function. -/
theorem iteratedDeriv_eval (p : ℝ[X]) (j : ℕ) :
    iteratedDeriv j (fun x => p.eval x) = fun x => (derivative^[j] p).eval x := by
  induction j generalizing p with
  | zero => simp
  | succ j ih =>
    rw [iteratedDeriv_succ', show deriv (fun x => p.eval x) = fun x => p.derivative.eval x from
      funext fun x => p.deriv, ih, Function.iterate_succ_apply]

/-- The `k`-th derivative of `∑_{r ≤ k} c_r X^r` is the constant `k! c_k`. -/
theorem iterate_derivative_sum_fin (k : ℕ) (c : Fin (k + 1) → ℝ) (x : ℝ) :
    (derivative^[k] (∑ r : Fin (k + 1), C (c r) * X ^ (r : ℕ))).eval x =
      k.factorial * c (Fin.last k) := by
  rw [iterate_derivative_sum, eval_finsetSum, Fin.sum_univ_castSucc, Finset.sum_eq_zero]
  · rw [zero_add, iterate_derivative_C_mul, iterate_derivative_X_pow_eq_smul]
    simp only [Fin.val_last, Nat.descFactorial_self, Nat.sub_self, pow_zero, eval_mul, eval_C,
      eval_smul, eval_one, smul_eq_mul, mul_one]
    ring
  · intro r _
    simp [iterate_derivative_C_mul, iterate_derivative_X_pow_eq_smul,
      Nat.descFactorial_eq_zero_iff_lt.2 r.isLt]

/-- `∑_{i < k+1} #{j : i < j} = k(k+1)/2`: the number of pairs `i < j` in `Fin (k+1)`. -/
theorem sum_card_Ioi_fin (k : ℕ) :
    ∑ i : Fin (k + 1), (Finset.Ioi i).card = k * (k + 1) / 2 := by
  have h1 : ∑ i : Fin (k + 1), (Finset.Ioi i).card = ∑ i ∈ Finset.range (k + 1), (k - i) := by
    rw [← Fin.sum_univ_eq_sum_range (fun i => k - i)]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Fin.card_Ioi]
    omega
  have h2 := Finset.sum_range_reflect (fun i => i) (k + 1)
  have h3 := Finset.sum_range_id_mul_two (k + 1)
  simp only [Nat.add_sub_cancel] at h2 h3
  rw [h1, h2, Nat.mul_comm k]
  omega

open scoped Classical in
/-- **Small nonzero derivative implies few integer values** (MRSTT, Lemma 2.2). Let `f` be `Cᵏ`
on an open set containing `[a, b]`, with `0 < |f⁽ᵏ⁾(x)|` and `|f⁽ᵏ⁾(x)| / k! < (b-a)^(-k(k+1)/2)`
on `[a, b]`. Then at most `k` integers `m ∈ [a, b]` have `f m ∈ ℤ`. -/
theorem card_integer_values_le {k : ℕ} {f : ℝ → ℝ} {U : Set ℝ} {a b : ℝ} (hU : IsOpen U)
    (haU : Icc a b ⊆ U) (hf : ContDiffOn ℝ k f U)
    (hpos : ∀ y ∈ Icc a b, 0 < |iteratedDeriv k f y|)
    (hsmall : ∀ y ∈ Icc a b,
      |iteratedDeriv k f y| / k.factorial * (b - a) ^ (k * (k + 1) / 2) < 1) :
    ((Finset.Icc ⌈a⌉ ⌊b⌋).filter fun m : ℤ => ∃ z : ℤ, f m = z).card ≤ k := by
  set S := (Finset.Icc ⌈a⌉ ⌊b⌋).filter fun m : ℤ => ∃ z : ℤ, f m = z
  by_contra hcon
  push Not at hcon
  -- `k + 1` integer points of `S`, in increasing order.
  set m : Fin (k + 1) → ℤ := fun i => S.orderEmbOfFin rfl (Fin.castLE hcon i) with hm_def
  have hm_mono : StrictMono m := fun i j hij =>
    (S.orderEmbOfFin rfl).strictMono ((Fin.castLE_lt_castLE_iff hcon).2 hij)
  have hmS : ∀ i, m i ∈ S := fun i => S.orderEmbOfFin_mem rfl _
  have hmab : ∀ i, (m i : ℝ) ∈ Icc a b := by
    intro i
    have h := (Finset.mem_filter.1 (hmS i)).1
    rw [Finset.mem_Icc] at h
    exact ⟨Int.ceil_le.1 h.1, Int.le_floor.1 h.2⟩
  have hz : ∀ i, ∃ z : ℤ, f (m i) = z := fun i => (Finset.mem_filter.1 (hmS i)).2
  choose z hz using hz
  set v : Fin (k + 1) → ℝ := fun i => (m i : ℝ) with hv_def
  have hv_mono : StrictMono v := fun i j hij => Int.cast_lt.2 (hm_mono hij)
  -- The Vandermonde system and its solution by Cramer's rule.
  set V : Matrix (Fin (k + 1)) (Fin (k + 1)) ℝ := vandermonde v with hV_def
  set Vz : Matrix (Fin (k + 1)) (Fin (k + 1)) ℤ := vandermonde m with hVz_def
  have hVmap : V = Vz.map (Int.castRingHom ℝ) := by
    ext i j
    simp [hV_def, hVz_def, vandermonde_apply, hv_def]
  set y : Fin (k + 1) → ℝ := fun i => (z i : ℝ) with hy_def
  have hdet_pos : 0 < V.det := by
    rw [hV_def, det_vandermonde]
    exact Finset.prod_pos fun i _ => Finset.prod_pos fun j hj =>
      sub_pos.2 (hv_mono (Finset.mem_Ioi.1 hj))
  set c : Fin (k + 1) → ℝ := (V.det)⁻¹ • (V.adjugate *ᵥ y) with hc_def
  have hVc : V *ᵥ c = y := by
    rw [hc_def, mulVec_smul, mulVec_mulVec, mul_adjugate, smul_mulVec, one_mulVec, smul_smul,
      inv_mul_cancel₀ hdet_pos.ne', one_smul]
  have hdc : V.det * c (Fin.last k) = (V.adjugate *ᵥ y) (Fin.last k) := by
    rw [hc_def, Pi.smul_apply, smul_eq_mul, ← mul_assoc, mul_inv_cancel₀ hdet_pos.ne', one_mul]
  -- `det V * c_k` is an integer.
  obtain ⟨w, hw⟩ : ∃ w : ℤ, V.det * c (Fin.last k) = w := by
    refine ⟨(Vz.adjugate *ᵥ z) (Fin.last k), ?_⟩
    have hadj : (Vz.map (Int.castRingHom ℝ)).adjugate = Vz.adjugate.map (Int.castRingHom ℝ) := by
      simpa [RingHom.mapMatrix_apply] using (RingHom.map_adjugate (Int.castRingHom ℝ) Vz).symm
    rw [hdc, hVmap, hadj]
    simp [mulVec, dotProduct, hy_def]
  -- The interpolating polynomial.
  set P : ℝ[X] := ∑ r : Fin (k + 1), C (c r) * X ^ (r : ℕ) with hP_def
  have hPv : ∀ i, P.eval (v i) = f (v i) := by
    intro i
    have h := congrFun hVc i
    simp only [mulVec, dotProduct, hV_def, vandermonde_apply, hy_def] at h
    rw [hP_def, eval_finsetSum, hz i]
    simp only [eval_mul, eval_C, eval_pow, eval_X]
    rw [← h]
    exact Finset.sum_congr rfl fun r _ => mul_comm _ _
  have hPdiff : ContDiff ℝ k fun x => P.eval x := by
    have := Polynomial.contDiff_aeval (𝕜 := ℝ) P k
    simpa [Polynomial.coe_aeval_eq_eval] using this
  -- Generalized Rolle for `f - P`.
  have hsubU : Icc (v 0) (v (Fin.last k)) ⊆ U :=
    (Icc_subset_Icc (hmab 0).1 (hmab _).2).trans haU
  obtain ⟨ξ, hξ, hξ0⟩ := exists_iteratedDeriv_eq_zero k (f := fun x => f x - P.eval x) v hU
    (hf.sub hPdiff.contDiffOn) hv_mono hsubU (fun i => by simp [hPv i])
  have hξab : ξ ∈ Icc a b := Icc_subset_Icc (hmab 0).1 (hmab _).2 hξ
  have hfξ : ContDiffAt ℝ k f ξ := hf.contDiffAt (hU.mem_nhds (haU hξab))
  have hderiv : iteratedDeriv k f ξ = k.factorial * c (Fin.last k) := by
    have h := iteratedDeriv_fun_sub (n := k) hfξ hPdiff.contDiffAt (x := ξ)
    rw [hξ0, iteratedDeriv_eval] at h
    simp only [hP_def, iterate_derivative_sum_fin] at h
    linarith
  -- Size of the Vandermonde determinant.
  have hL : 0 ≤ b - a := sub_nonneg.2 ((hmab 0).1.trans (hmab 0).2)
  have hdet_le : V.det ≤ (b - a) ^ (k * (k + 1) / 2) := by
    rw [hV_def, det_vandermonde, ← sum_card_Ioi_fin, ← Finset.prod_pow_eq_pow_sum]
    refine Finset.prod_le_prod (fun i _ => Finset.prod_nonneg fun j hj =>
      (sub_pos.2 (hv_mono (Finset.mem_Ioi.1 hj))).le) fun i _ => ?_
    rw [← Finset.prod_const]
    refine Finset.prod_le_prod (fun j hj => (sub_pos.2 (hv_mono (Finset.mem_Ioi.1 hj))).le)
      fun j _ => ?_
    exact sub_le_sub (hmab j).2 (hmab i).1
  -- Conclusion: `|w| ≥ 1` but `|w| = det V * |c_k| < 1`.
  have hfact : (0 : ℝ) < k.factorial := by exact_mod_cast k.factorial_pos
  have hc_ne : c (Fin.last k) ≠ 0 := by
    intro h0
    have := hpos ξ hξab
    rw [hderiv, h0, mul_zero, abs_zero] at this
    exact lt_irrefl _ this
  have hw_ne : w ≠ 0 := by
    intro h0
    rw [h0, Int.cast_zero] at hw
    exact hc_ne ((mul_eq_zero.1 hw).resolve_left hdet_pos.ne')
  have hw1 : (1 : ℝ) ≤ |(w : ℝ)| := by
    rw [← Int.cast_abs]
    exact_mod_cast Int.one_le_abs hw_ne
  have hsm := hsmall ξ hξab
  rw [hderiv, abs_mul, abs_of_pos hfact, mul_div_cancel_left₀ _ hfact.ne'] at hsm
  have : |(w : ℝ)| < 1 := by
    rw [← hw, abs_mul, abs_of_pos hdet_pos]
    calc V.det * |c (Fin.last k)| ≤ (b - a) ^ (k * (k + 1) / 2) * |c (Fin.last k)| :=
          mul_le_mul_of_nonneg_right hdet_le (abs_nonneg _)
      _ = |c (Fin.last k)| * (b - a) ^ (k * (k + 1) / 2) := mul_comm _ _
      _ < 1 := hsm
  linarith

end Singmaster
end

section
/- Singmaster.MRSTT.Interior -/
-- Port for Lean 4.34.1 from SingmasterBounds 6bbbb938 (2026-12-16); compatibility changes only. See LICENSE-SingmasterBounds.
/-
Copyright (c) 2026 Mohammad Razeghi. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Mohammad Razeghi
-/

/-!
# The interior of Pascal's triangle: Proposition 1.10 and the deduction of Theorem 1.3

Section 1.2 and the end of Section 2 of Matomäki–Radziwiłł–Shao–Tao–Teräväinen, *Singmaster's
conjecture in the interior of Pascal's triangle*.

* `no_three_close_solutions`: the Kane-type estimate (Corollary 2.3 and Proposition 1.10). If
  three left-half solutions of `C(n, m) = t` with columns `m₂ < m₁ < m` were close together, the
  convexity of `f_t` and the size of `f_t'` would force `n / m` to be small, hence `m` large, and
  then `f_t''` would be so small on `[m₂, m]` that Lemma 2.2 (`card_integer_values_le`) allows at
  most two integer points with integer values.
* `mrstt_of_distanceBound`: Theorem 1.3 follows from the distance estimate `DistanceBound`
  (Proposition 1.9) and `no_three_close_solutions`.
-/

namespace Singmaster

open Set

/-! ### Elementary facts about left-half solutions -/

/-- Entries of a row increase strictly up to the middle. -/
private theorem choose_lt_choose_of_le_half {n r s : ℕ} (hrs : r < s) (hs : 2 * s ≤ n) :
    n.choose r < n.choose s := by
  have h1 : n.choose r < n.choose (r + 1) := by
    by_contra hcon
    have h2 := Nat.choose_succ_right_eq n r
    have h3 : 0 < n.choose r := Nat.choose_pos (by omega)
    have h4 : n.choose r * (n - r) ≤ n.choose r * (r + 1) := by
      rw [← h2]
      exact Nat.mul_le_mul_right _ (not_lt.1 hcon)
    have := Nat.le_of_mul_le_mul_left h4 h3
    omega
  exact h1.trans_le (choose_le_choose_of_le_half hrs hs)

/-- Two left-half solutions with `m' < m`: the row of the one with the smaller column is larger. -/
private theorem row_lt_of_col_lt {n m n' m' : ℕ} (h : n.choose m = n'.choose m')
    (hm : 2 * m ≤ n) (hlt : m' < m) : n < n' := by
  by_contra hcon
  have h1 : n'.choose m' ≤ n.choose m' := Nat.choose_le_choose _ (not_lt.1 hcon)
  have h2 : n.choose m' < n.choose m := choose_lt_choose_of_le_half hlt hm
  omega

/-- `log t ≤ n log 2` and `m log 2 ≤ log t` for a left-half solution. -/
private theorem log_bounds {t n m : ℕ} (ht : 2 ≤ t) (h : n.choose m = t) (hm : 2 * m ≤ n) :
    Real.log t ≤ n * Real.log 2 ∧ m * Real.log 2 ≤ Real.log t := by
  have hlt : (0 : ℝ) < t := by exact_mod_cast (by omega : 0 < t)
  constructor
  · have h1 : (t : ℝ) ≤ 2 ^ n := by
      have := Nat.choose_le_two_pow n m
      rw [h] at this
      exact_mod_cast this
    calc Real.log t ≤ Real.log (2 ^ n) := Real.log_le_log hlt h1
      _ = n * Real.log 2 := by rw [Real.log_pow]
  · have h1 : (2 : ℝ) ^ m ≤ t := by
      have := two_pow_le_choose hm
      rw [h] at this
      exact_mod_cast this
    calc (m : ℝ) * Real.log 2 = Real.log (2 ^ m) := by rw [Real.log_pow]
      _ ≤ Real.log t := Real.log_le_log (by positivity) h1

/-- A small column forces a small row: if `C(n, m) = C(n₂, k)` with `k < m ≤ n / 2` and
`n ≤ n₂ ≤ 2 n`, then `n ≤ (4 (k + 1)) ^ (k + 1)`. -/
private theorem row_le_of_small_col {n n₂ k m : ℕ} (hkm : k < m) (hm : 2 * m ≤ n)
    (h₂ : n₂ ≤ 2 * n) (h : n.choose m = n₂.choose k) : n ≤ (4 * (k + 1)) ^ (k + 1) := by
  have hn : 0 < n := by omega
  have h1 : n.choose (k + 1) ≤ n.choose m := choose_le_choose_of_le_half hkm hm
  have h2 : n₂.choose k ≤ n₂ ^ k := Nat.choose_le_pow n₂ k
  have h3 : (n + 1 - (k + 1)) ^ (k + 1) ≤ (k + 1).factorial * n.choose (k + 1) := by
    rw [← Nat.descFactorial_eq_factorial_mul_choose]
    exact Nat.pow_sub_le_descFactorial n (k + 1)
  have h4 : (k + 1).factorial ≤ (k + 1) ^ (k + 1) := Nat.factorial_le_pow (k + 1)
  have h5 : n ≤ 2 * (n + 1 - (k + 1)) := by omega
  have h6 : n ^ (k + 1) ≤ (2 * (n + 1 - (k + 1))) ^ (k + 1) := Nat.pow_le_pow_left h5 _
  have h7 : n.choose (k + 1) ≤ (2 * n) ^ k :=
    calc n.choose (k + 1) ≤ n₂.choose k := h1.trans h.le
      _ ≤ n₂ ^ k := h2
      _ ≤ (2 * n) ^ k := Nat.pow_le_pow_left h₂ _
  have h8 : n ^ (k + 1) ≤ 2 ^ (k + 1) * ((k + 1) ^ (k + 1) * (2 * n) ^ k) :=
    calc n ^ (k + 1) ≤ (2 * (n + 1 - (k + 1))) ^ (k + 1) := h6
      _ = 2 ^ (k + 1) * (n + 1 - (k + 1)) ^ (k + 1) := mul_pow _ _ _
      _ ≤ 2 ^ (k + 1) * ((k + 1).factorial * n.choose (k + 1)) := Nat.mul_le_mul_left _ h3
      _ ≤ 2 ^ (k + 1) * ((k + 1) ^ (k + 1) * (2 * n) ^ k) :=
          Nat.mul_le_mul_left _ (Nat.mul_le_mul h4 h7)
  have h9 : n * n ^ k ≤ (2 ^ (k + 1) * (k + 1) ^ (k + 1) * 2 ^ k) * n ^ k := by
    calc n * n ^ k = n ^ (k + 1) := (pow_succ' n k).symm
      _ ≤ _ := h8
      _ = _ := by rw [mul_pow]; ring
  have h10 := Nat.le_of_mul_le_mul_right h9 (Nat.pow_pos hn)
  calc n ≤ 2 ^ (k + 1) * (k + 1) ^ (k + 1) * 2 ^ k := h10
    _ ≤ 2 ^ (k + 1) * (k + 1) ^ (k + 1) * 2 ^ (k + 1) :=
        Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by norm_num) (by omega))
    _ = (4 * (k + 1)) ^ (k + 1) := by
        rw [mul_pow, show (4 : ℕ) = 2 * 2 by norm_num, mul_pow]; ring

/-! ### `f_t(x) ≥ 2 x` on the interval between two solutions -/

private theorem digamma_strictMonoOn : StrictMonoOn digammaR (Ioi 0) := by
  refine strictMonoOn_of_deriv_pos (convex_Ioi 0) ?_ fun x hx => ?_
  · exact fun x hx => (hasDerivAt_digammaR hx).continuousAt.continuousWithinAt
  · rw [interior_Ioi] at hx
    rw [(hasDerivAt_digammaR hx).deriv]
    exact trigammaR_pos hx

/-- The logarithm of `binomR y x`, as a function of `y`. -/
private noncomputable def logBin (x y : ℝ) : ℝ :=
  Real.log (Real.Gamma (y + 1)) - Real.log (Real.Gamma (x + 1)) -
    Real.log (Real.Gamma (y - x + 1))

private theorem log_binomR_eq {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) :
    Real.log (binomR y x) = logBin x y := by
  have h1 := Real.Gamma_pos_of_pos (by linarith : 0 < y + 1)
  have h2 := Real.Gamma_pos_of_pos (by linarith : 0 < x + 1)
  have h3 := Real.Gamma_pos_of_pos (by linarith : 0 < y - x + 1)
  rw [binomR, logBin, Real.log_div h1.ne' (mul_pos h2 h3).ne', Real.log_mul h2.ne' h3.ne']
  ring

private theorem hasDerivAt_logBin {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) :
    HasDerivAt (logBin x) (digammaR (y + 1) - digammaR (y - x + 1)) y := by
  have h1 : HasDerivAt (fun z : ℝ => Real.log (Real.Gamma (z + 1))) (digammaR (y + 1)) y := by
    have := (hasDerivAt_log_Gamma (by linarith : 0 < y + 1)).comp y
      ((hasDerivAt_id y).add_const 1)
    exact this.congr_deriv (mul_one _)
  have h2 : HasDerivAt (fun z : ℝ => Real.log (Real.Gamma (z - x + 1)))
      (digammaR (y - x + 1)) y := by
    have := (hasDerivAt_log_Gamma (by linarith : 0 < y - x + 1)).comp y
      (((hasDerivAt_id y).sub_const x).add_const 1)
    exact this.congr_deriv (mul_one _)
  have := (h1.sub (hasDerivAt_const y (Real.log (Real.Gamma (x + 1))))).sub h2
  refine (this.congr_deriv (by ring)).congr_of_eventuallyEq ?_
  exact Filter.Eventually.of_forall fun z => rfl

private theorem logBin_strictMonoOn {x : ℝ} (hx : 0 < x) : StrictMonoOn (logBin x) (Ici x) := by
  refine strictMonoOn_of_deriv_pos (convex_Ici x) ?_ fun y hy => ?_
  · exact fun y hy => (hasDerivAt_logBin hx hy).continuousAt.continuousWithinAt
  · rw [interior_Ici] at hy
    have hy' : x < y := hy
    rw [(hasDerivAt_logBin hx hy'.le).deriv, sub_pos]
    exact digamma_strictMonoOn (Set.mem_Ioi.2 (by linarith)) (Set.mem_Ioi.2 (by linarith))
      (by linarith)

/-- Convexity of `log Γ`: moving the two arguments `m, n - m` of a binomial coefficient apart
(keeping their sum) increases `log Γ(m+1) + log Γ(n-m+1)`. -/
private theorem logGamma_pair_le {x m n : ℝ} (hx : 0 < x) (hxm : x ≤ m) (hn : 2 * m ≤ n) :
    Real.log (Real.Gamma (m + 1)) + Real.log (Real.Gamma (n - m + 1)) ≤
      Real.log (Real.Gamma (x + 1)) + Real.log (Real.Gamma (n - x + 1)) := by
  rcases hxm.eq_or_lt with rfl | hlt
  · exact le_rfl
  have hd : 0 < n - 2 * x := by linarith
  set l := (n - x - m) / (n - 2 * x) with hl
  have hl0 : 0 ≤ l := div_nonneg (by linarith) hd.le
  have hl1 : l ≤ 1 := by rw [hl, div_le_one hd]; linarith
  have hlm : l * (n - 2 * x) = n - x - m := div_mul_cancel₀ _ hd.ne'
  have hconv := Real.convexOn_log_Gamma
  have hxa : x + 1 ∈ Ioi (0 : ℝ) := Set.mem_Ioi.2 (by linarith)
  have hxb : n - x + 1 ∈ Ioi (0 : ℝ) := Set.mem_Ioi.2 (by linarith)
  have h1 := hconv.2 hxa hxb hl0 (sub_nonneg.2 hl1) (by ring)
  have h2 := hconv.2 hxa hxb (sub_nonneg.2 hl1) hl0 (by ring)
  simp only [smul_eq_mul, Function.comp_apply] at h1 h2
  have e1 : l * (x + 1) + (1 - l) * (n - x + 1) = m + 1 := by linarith
  have e2 : (1 - l) * (x + 1) + l * (n - x + 1) = n - m + 1 := by linarith
  rw [e1] at h1
  rw [e2] at h2
  linarith

/-- If `binomR n m = t` with `x ≤ m` and `2 m ≤ n`, then `n ≤ f_t(x)`. -/
private theorem le_fT_of_binomR {t x m n : ℝ} (ht : 1 < t) (hx : 0 < x) (hxm : x ≤ m)
    (hn : 2 * m ≤ n) (hb : binomR n m = t) : n ≤ fT t x := by
  by_contra hcon
  have hlt : fT t x < n := not_le.1 hcon
  have hxN := lt_fT ht hx
  have hm : 0 < m := lt_of_lt_of_le hx hxm
  have hxn : x ≤ n := by linarith
  have hmn : m ≤ n := by linarith
  have h1 : logBin x (fT t x) < logBin x n :=
    logBin_strictMonoOn hx (Set.mem_Ici.2 hxN.le) (Set.mem_Ici.2 hxn) hlt
  have h2 : logBin x (fT t x) = Real.log t := by
    rw [← log_binomR_eq hx hxN.le, binomR_fT ht hx]
  have h3 : logBin m n = Real.log t := by
    rw [← log_binomR_eq hm hmn, hb]
  have h4 := logGamma_pair_le hx hxm hn
  have h5 : logBin x n ≤ logBin m n := by
    unfold logBin
    linarith
  linarith

/-! ### Estimates for `f_t` on an interval `[m₂, m]` -/

/-- **Estimates on `[m₂, m]`** (MRSTT Proposition 2.1 and convexity). If `2 m ≤ f_t(m)` and `m₂`
is large, then on `[m₂, m]` one has `2 x ≤ f_t(x)` and `f_t''(x) ≍ f_t(x) (log t / x²)²`; moreover
`f_t` is convex there, `f_t(m₂) ≥ f_t(m) - f_t'(m) (m - m₂)`, and `-f_t'(m)` is bounded below. -/
private theorem interval_estimates : ∃ m₀ > (0 : ℝ), ∃ c > (0 : ℝ), ∃ C > (0 : ℝ),
    ∀ t m₂ m : ℝ, m₀ ≤ t → m₀ ≤ m₂ → m₂ < m → 2 * m ≤ fT t m →
    (∀ x ∈ Icc m₂ m, 2 * x ≤ fT t x ∧
      c * fT t x * (Real.log t / x ^ 2) ^ 2 ≤ iteratedDeriv 2 (fT t) x ∧
      iteratedDeriv 2 (fT t) x ≤ C * fT t x * (Real.log t / x ^ 2) ^ 2) ∧
    (∀ x ∈ Icc m₂ m, fT t x ≤ max (fT t m₂) (fT t m)) ∧
    fT t m + -deriv (fT t) m * (m - m₂) ≤ fT t m₂ ∧
    c * (fT t m - 2 * m) * Real.log t / m ^ 2 ≤ -deriv (fT t) m := by
  obtain ⟨m₀, hm₀, c, hc, C, hC, hest⟩ := fT_estimates
  refine ⟨max m₀ 2, lt_max_of_lt_left hm₀, c, hc, C, hC, fun t m₂ m ht hm₂ hlt hn => ?_⟩
  have ht0 : m₀ ≤ t := (le_max_left _ _).trans ht
  have ht1 : 1 < t := by have := (le_max_right m₀ 2).trans ht; linarith
  have hm₂0 : m₀ ≤ m₂ := (le_max_left _ _).trans hm₂
  have hm₂p : 0 < m₂ := lt_of_lt_of_le hm₀ hm₂0
  have hL : 0 < Real.log t := Real.log_pos ht1
  have hfx : ∀ x ∈ Icc m₂ m, 2 * x ≤ fT t x := fun x hx => by
    have hxp : 0 < x := lt_of_lt_of_le hm₂p hx.1
    have := le_fT_of_binomR ht1 hxp hx.2 hn (binomR_fT ht1 (by linarith [hx.2, hx.1]))
    linarith [hx.2]
  have hbd : ∀ x ∈ Icc m₂ m, 2 * x ≤ fT t x ∧
      c * fT t x * (Real.log t / x ^ 2) ^ 2 ≤ iteratedDeriv 2 (fT t) x ∧
      iteratedDeriv 2 (fT t) x ≤ C * fT t x * (Real.log t / x ^ 2) ^ 2 := fun x hx => by
    have h := hest t x (hm₂0.trans hx.1) ht0 (hfx x hx)
    exact ⟨hfx x hx, h.2.2.1, h.2.2.2⟩
  have hsub : Icc m₂ m ⊆ Ioi 0 := fun x hx => lt_of_lt_of_le hm₂p hx.1
  have hconv : ConvexOn ℝ (Icc m₂ m) (fT t) := by
    refine convexOn_of_deriv2_nonneg (convex_Icc _ _)
      ((contDiffOn_fT ht1).continuousOn.mono hsub) ?_ ?_ ?_
    · rw [interior_Icc]
      exact ((contDiffOn_fT ht1).differentiableOn (by norm_num)).mono
        (Ioo_subset_Icc_self.trans hsub)
    · rw [interior_Icc]
      have h1 : ContDiffOn ℝ 1 (deriv (fT t)) (Ioi 0) :=
        (contDiffOn_fT_infty ht1).deriv_of_isOpen isOpen_Ioi (by
          change ((2 : ENat) : WithTop ENat) ≤ ((⊤ : ENat) : WithTop ENat)
          exact WithTop.coe_le_coe.mpr le_top)
      exact (h1.differentiableOn (by simp)).mono (Ioo_subset_Icc_self.trans hsub)
    · intro x hx
      rw [interior_Icc] at hx
      have hx' := Ioo_subset_Icc_self hx
      rw [← iteratedDeriv_eq_iterate]
      have h1 := (hbd x hx').2.1
      have hxp : 0 < x := hsub hx'
      have h2 : 0 < fT t x := by linarith [(hbd x hx').1]
      have : 0 ≤ c * fT t x * (Real.log t / x ^ 2) ^ 2 := by positivity
      linarith
  have hmI : m ∈ Icc m₂ m := ⟨hlt.le, le_rfl⟩
  have hm₂I : m₂ ∈ Icc m₂ m := ⟨le_rfl, hlt.le⟩
  have hdiff : DifferentiableAt ℝ (fT t) m :=
    ((contDiffOn_fT ht1).differentiableOn (by norm_num) m (hsub hmI)).differentiableAt
      (isOpen_Ioi.mem_nhds (hsub hmI))
  have hsl := hconv.slope_le_deriv hm₂I hmI hlt hdiff
  rw [slope_def_field] at hsl
  have hmm : 0 < m - m₂ := sub_pos.2 hlt
  rw [div_le_iff₀ hmm] at hsl
  refine ⟨hbd, fun x hx => hconv.le_max_of_mem_Icc hm₂I hmI hx, by nlinarith, ?_⟩
  exact (hest t m (hm₂0.trans hlt.le) ht0 hn).2.1.1

/-! ### `exp ((log log t)^(1-ε'))` is a small power of `log t` -/

private theorem exp_loglog_le {ε' : ℝ} (h0 : 0 < ε') :
    ∃ L₁ : ℝ, 1 ≤ L₁ ∧ ∀ L : ℝ, L₁ ≤ L →
      Real.exp (Real.log L ^ (1 - ε')) ≤ L ^ ((1 : ℝ) / 8) := by
  refine ⟨Real.exp ((8 : ℝ) ^ (1 / ε')), Real.one_le_exp (by positivity), fun L hL => ?_⟩
  have hL0 : 0 < L := lt_of_lt_of_le (Real.exp_pos _) hL
  have hℓ : (8 : ℝ) ^ (1 / ε') ≤ Real.log L := (Real.le_log_iff_exp_le hL0).2 hL
  have h8 : (1 : ℝ) ≤ 8 ^ (1 / ε') := Real.one_le_rpow (by norm_num) (by positivity)
  have hℓ0 : 0 < Real.log L := by linarith
  have h1 : (8 : ℝ) ≤ Real.log L ^ ε' := by
    calc (8 : ℝ) = ((8 : ℝ) ^ (1 / ε')) ^ ε' := by
          rw [← Real.rpow_mul (by norm_num), one_div, inv_mul_cancel₀ h0.ne', Real.rpow_one]
      _ ≤ Real.log L ^ ε' := Real.rpow_le_rpow (by positivity) hℓ h0.le
  have h2 : Real.log L ^ (1 - ε') ≤ Real.log L / 8 := by
    rw [Real.rpow_sub hℓ0, Real.rpow_one, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  rw [Real.rpow_def_of_pos hL0]
  exact Real.exp_le_exp.2 (by linarith)

/-! ### The Kane-type estimate -/

/-- Size of `n` from the lower bound for `-f_t'(m)` (the first step of Proposition 1.10). -/
private theorem kane_size {c D m n L l2 d : ℝ} (hc : 0 < c) (hl2 : 0 < l2) (hD1 : 1 ≤ D)
    (hm : 0 < m) (h2mn : 2 * m ≤ n) (hmL : m * l2 ≤ L)
    (hDm : c * (n - 2 * m) * L / m ^ 2 ≤ d) (hdD : d ≤ D) :
    n ≤ (1 / (c * l2) + 2) * D * m := by
  have hkey : c * (n - 2 * m) * L ≤ D * m ^ 2 :=
    (div_le_iff₀ (by positivity)).1 (hDm.trans hdD)
  have hkey2 : c * l2 * (n - 2 * m) ≤ D * m := by
    have h1 : c * (n - 2 * m) * (m * l2) ≤ c * (n - 2 * m) * L :=
      mul_le_mul_of_nonneg_left hmL (mul_nonneg hc.le (by linarith only [h2mn]))
    have h2 : c * l2 * (n - 2 * m) * m ≤ D * m * m := by
      nlinarith only [h1, hkey]
    exact le_of_mul_le_mul_right h2 hm
  have hq : 0 < c * l2 := by positivity
  have h1 : (n - 2 * m : ℝ) ≤ D * m / (c * l2) := by
    rw [le_div_iff₀ hq]; linarith only [hkey2]
  have h2 : (1 / (c * l2) + 2) * D * m = D * m / (c * l2) + 2 * (D * m) := by
    field_simp
  have h3 : 2 * m ≤ 2 * (D * m) := by nlinarith only [hD1, hm]
  linarith only [h1, h2, h3]

/-- Once `L ≤ K D m`, the column `m` is large: `2 u < m` and `16 C K³ D⁶ < m`, where
`u⁸ = L`, `D ≤ u` and `u` exceeds `A = 16 C K⁴ + 2 K + 1`. -/
private theorem kane_large {C K A D u L m : ℝ} (hK2 : 2 < K) (hA1 : 2 * K + 1 ≤ A)
    (hAu : A < u) (hu8 : u ^ 8 = L) (hDu : D ≤ u) (hD1 : 1 ≤ D) (hLK : L ≤ K * D * m)
    (hCA : 16 * C * K ^ 4 ≤ A) (hC : 0 < C) (hm : 0 < m) :
    2 * u < m ∧ 16 * C * K ^ 3 * D ^ 6 < m := by
  have hu1 : 1 ≤ u := by linarith only [hK2, hA1, hAu]
  have hu0 : 0 ≤ u := by linarith only [hu1]
  have hu7 : u ^ 7 ≤ K * m := by
    have h1 : u * u ^ 7 ≤ u * (K * m) := by
      have : u ^ 8 = u * u ^ 7 := by ring
      rw [← this, hu8]
      calc L ≤ K * D * m := hLK
        _ ≤ K * u * m := by
          have : 0 ≤ K * m := by have : 0 < K := by linarith only [hK2]
                                 positivity
          nlinarith only [this, hDu]
        _ = u * (K * m) := by ring
    exact le_of_mul_le_mul_left h1 (by linarith only [hu1])
  refine ⟨?_, ?_⟩
  · have hu6 : u ≤ u ^ 6 := le_self_pow₀ hu1 (by norm_num)
    have h1 : u * u ≤ u ^ 7 := by
      calc u * u ≤ u * u ^ 6 := mul_le_mul_of_nonneg_left hu6 hu0
        _ = u ^ 7 := by ring
    have h2 : u * (2 * K + 1) ≤ u * A := mul_le_mul_of_nonneg_left hA1 hu0
    have h3 : u * A < u * u := mul_lt_mul_of_pos_left hAu (by linarith only [hu1])
    have h4 : K * (2 * u) < K * m := by nlinarith only [h1, h2, h3, hu7, hu0, hK2]
    exact lt_of_mul_lt_mul_left h4 (by linarith only [hK2])
  · have h1 : D ^ 6 ≤ u ^ 6 := pow_le_pow_left₀ (by linarith only [hD1]) hDu 6
    have hCK : 16 * C * K ^ 4 < u := by linarith only [hCA, hAu]
    have h2 : K * (16 * C * K ^ 3 * D ^ 6) ≤ 16 * C * K ^ 4 * u ^ 6 := by
      have : K * (16 * C * K ^ 3 * D ^ 6) = 16 * C * K ^ 4 * D ^ 6 := by ring
      rw [this]
      have : 0 < K := by linarith only [hK2]
      exact mul_le_mul_of_nonneg_left h1 (by positivity)
    have h3 : 16 * C * K ^ 4 * u ^ 6 < u * u ^ 6 :=
      mul_lt_mul_of_pos_right hCK (by positivity)
    have h4 : K * (16 * C * K ^ 3 * D ^ 6) < K * m := by
      calc _ ≤ _ := h2
        _ < _ := h3
        _ = u ^ 7 := by ring
        _ ≤ _ := hu7
    exact lt_of_mul_lt_mul_left h4 (by linarith only [hK2])

open scoped Classical in
/-- Three integers `x < y < z` in `[a, b]` with integer values of `f` give more than two
elements of the set counted in `card_integer_values_le`. -/
private theorem two_lt_card_of_three {f : ℝ → ℝ} {a b : ℝ} {x y z : ℕ} (hxy : x < y)
    (hyz : y < z) (ha : a ≤ x) (hb : (z : ℝ) ≤ b) (hx : ∃ w : ℤ, f x = w)
    (hy : ∃ w : ℤ, f y = w) (hz : ∃ w : ℤ, f z = w) :
    2 < ((Finset.Icc ⌈a⌉ ⌊b⌋).filter fun m : ℤ => ∃ w : ℤ, f m = w).card := by
  have hmem : ∀ k : ℕ, x ≤ k → k ≤ z → (∃ w : ℤ, f k = w) →
      (k : ℤ) ∈ (Finset.Icc ⌈a⌉ ⌊b⌋).filter fun m : ℤ => ∃ w : ℤ, f m = w := by
    intro k hk1 hk2 hw
    refine Finset.mem_filter.2 ⟨Finset.mem_Icc.2 ⟨Int.ceil_le.2 ?_, Int.le_floor.2 ?_⟩, ?_⟩
    · push_cast
      exact ha.trans (by exact_mod_cast hk1)
    · push_cast
      exact (by exact_mod_cast hk2 : (k : ℝ) ≤ z).trans hb
    · simpa using hw
  rw [Finset.two_lt_card_iff]
  exact ⟨x, y, z, hmem x le_rfl (by omega) hx, hmem y (by omega) (by omega) hy,
    hmem z (by omega) le_rfl hz, by omega, by omega, by omega⟩

set_option maxHeartbeats 600000 in
/-- **Kane-type estimate** (MRSTT Corollary 2.3 and Proposition 1.10): for large `t` there are no
three left-half solutions of `C(n, m) = t` with columns `m₂ < m₁ < m` such that
`m - m₂` and `n₂ - n` are at most `exp((log log t)^{1-ε'})`. -/
theorem no_three_close_solutions : ∀ ε' : ℝ, 0 < ε' → ε' < 1 → ∃ t₀ : ℝ,
    ∀ t n m n₁ m₁ n₂ m₂ : ℕ, t₀ ≤ t →
    n.choose m = t → n₁.choose m₁ = t → n₂.choose m₂ = t →
    2 * m ≤ n → 2 * m₁ ≤ n₁ → 2 * m₂ ≤ n₂ → m₂ < m₁ → m₁ < m →
    (m : ℝ) - m₂ ≤ Real.exp (Real.log (Real.log t) ^ (1 - ε')) →
    (n₂ : ℝ) - n ≤ Real.exp (Real.log (Real.log t) ^ (1 - ε')) → False := by
  intro ε' h0 _
  obtain ⟨m₀, hm₀, c, hc, C, hC, hint⟩ := interval_estimates
  obtain ⟨L₁, hL₁, hLE⟩ := exp_loglog_le h0
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hlog2' : Real.log 2 < 1 := by linarith [Real.log_two_lt_d9]
  set K : ℝ := 1 / (c * Real.log 2) + 2 with hK
  have hK2 : 2 < K := by have : 0 < 1 / (c * Real.log 2) := by positivity
                         linarith
  set A : ℝ := 16 * C * K ^ 4 + 2 * K + 1 with hA
  have hA1 : 2 * K + 1 ≤ A := by have : 0 ≤ 16 * C * K ^ 4 := by positivity
                                 linarith
  set M₀ : ℕ := ⌈m₀⌉₊ with hM₀
  set Lmax : ℝ := max (max L₁ 2) (max (((4 * M₀) ^ M₀ : ℕ) + 1) (A ^ 8 + 1)) with hLmax
  refine ⟨max (Real.exp Lmax) m₀, ?_⟩
  intro t n m n₁ m₁ n₂ m₂ ht h h₁ h₂ hmn hmn₁ hmn₂ h21 h1m hmD hnD
  have htp : (0 : ℝ) < t :=
    lt_of_lt_of_le (Real.exp_pos _) ((le_max_left _ _).trans ht)
  have hLm : Lmax ≤ Real.log t := (Real.le_log_iff_exp_le htp).2 ((le_max_left _ _).trans ht)
  have hm₀t : m₀ ≤ (t : ℝ) := (le_max_right _ _).trans ht
  set L : ℝ := Real.log t with hL
  have hL2 : 2 ≤ L := (le_max_right _ _).trans ((le_max_left _ _).trans hLm)
  have hLL₁ : L₁ ≤ L := (le_max_left _ _).trans ((le_max_left _ _).trans hLm)
  have hLM : (((4 * M₀) ^ M₀ : ℕ) : ℝ) + 1 ≤ L :=
    (le_max_left _ _).trans ((le_max_right _ _).trans hLm)
  have hLA : A ^ 8 + 1 ≤ L := (le_max_right _ _).trans ((le_max_right _ _).trans hLm)
  have ht2' : (2 : ℝ) ≤ t := by
    have h2L : (2 : ℝ) ≤ Lmax := (le_max_right _ _).trans (le_max_left _ _)
    have : Real.exp 2 ≤ t := (Real.exp_le_exp.2 h2L).trans ((le_max_left _ _).trans ht)
    linarith [Real.add_one_le_exp (2 : ℝ)]
  have ht2 : 2 ≤ t := by exact_mod_cast ht2'
  have hL0 : 0 < L := by linarith
  -- the small power `u = L ^ (1/8)`
  set u : ℝ := L ^ ((1 : ℝ) / 8) with hu
  have hu0 : 0 ≤ u := Real.rpow_nonneg hL0.le _
  have hu8 : u ^ 8 = L := by
    rw [hu, ← Real.rpow_natCast, ← Real.rpow_mul hL0.le]; norm_num
  have hAu : A < u := by
    by_contra hcon
    have := pow_le_pow_left₀ hu0 (not_lt.1 hcon) 8
    linarith
  set D : ℝ := Real.exp (Real.log L ^ (1 - ε')) with hD
  have hD1 : 1 ≤ D :=
    Real.one_le_exp (Real.rpow_nonneg (Real.log_nonneg (by linarith)) _)
  have hDu : D ≤ u := hLE L hLL₁
  have hu1 : 1 ≤ u := by linarith
  have huL : u ≤ L := by
    rw [hu]
    calc L ^ ((1 : ℝ) / 8) ≤ L ^ (1 : ℝ) :=
          Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
      _ = L := Real.rpow_one L
  -- positivity of the columns and the shape of the solutions
  obtain ⟨hm₂0, -⟩ := pos_lt_of_choose_eq ht2 h₂
  obtain ⟨hm₁0, -⟩ := pos_lt_of_choose_eq ht2 h₁
  have hm0 : 0 < m := by omega
  obtain ⟨hnL, hmL⟩ := log_bounds ht2 h hmn
  obtain ⟨hn₂L, -⟩ := log_bounds ht2 h₂ hmn₂
  have hnn₂ : n < n₂ := row_lt_of_col_lt (h.trans h₂.symm) hmn (by omega)
  have hLn : L ≤ n :=
    calc L ≤ n * Real.log 2 := hnL
      _ ≤ n * 1 := mul_le_mul_of_nonneg_left hlog2'.le (Nat.cast_nonneg _)
      _ = n := mul_one _
  have hDn : D ≤ n := by linarith only [hDu, huL, hLn]
  have hn₂n : (n₂ : ℝ) ≤ 2 * n := by linarith only [hnD, hDn]
  have hn₂n' : n₂ ≤ 2 * n := by exact_mod_cast hn₂n
  -- the second column is large
  have hm₂M : M₀ ≤ m₂ := by
    by_contra hcon
    have h1 := row_le_of_small_col (by omega : m₂ < m) hmn hn₂n' (h.trans h₂.symm)
    have h2 : (4 * (m₂ + 1)) ^ (m₂ + 1) ≤ (4 * M₀) ^ M₀ :=
      calc (4 * (m₂ + 1)) ^ (m₂ + 1) ≤ (4 * M₀) ^ (m₂ + 1) :=
            Nat.pow_le_pow_left (by omega) _
        _ ≤ (4 * M₀) ^ M₀ := Nat.pow_le_pow_right (by omega) (by omega)
    have h3 : (n : ℝ) ≤ (((4 * M₀) ^ M₀ : ℕ) : ℝ) := by exact_mod_cast h1.trans h2
    linarith
  have hm₂m₀ : m₀ ≤ (m₂ : ℝ) := (Nat.le_ceil m₀).trans (by exact_mod_cast hm₂M)
  -- the solutions lie on the curve `f_t`
  have hnf : (n : ℝ) = fT t m := natCast_eq_fT ht2 hm0 h
  have hn₂f : (n₂ : ℝ) = fT t m₂ := natCast_eq_fT ht2 hm₂0 h₂
  have hn₁f : (n₁ : ℝ) = fT t m₁ := natCast_eq_fT ht2 hm₁0 h₁
  have hm₂m : (m₂ : ℝ) < m := by exact_mod_cast (by omega : m₂ < m)
  have hmpos : (0 : ℝ) < m := by exact_mod_cast hm0
  have h2mn : 2 * (m : ℝ) ≤ n := by exact_mod_cast hmn
  have h2mf : 2 * (m : ℝ) ≤ fT t m := by rw [← hnf]; exact h2mn
  obtain ⟨hA', hmax, hB, hDm⟩ := hint t m₂ m hm₀t hm₂m₀ hm₂m h2mf
  rw [← hnf, ← hn₂f] at hB
  rw [← hnf] at hDm
  have hm1r : (1 : ℝ) ≤ m - m₂ := by
    have : m₂ + 1 ≤ m := by omega
    have : ((m₂ + 1 : ℕ) : ℝ) ≤ m := by exact_mod_cast this
    push_cast at this
    linarith only [this]
  have hd0 : 0 ≤ -deriv (fT (t : ℝ)) (m : ℝ) :=
    le_trans (div_nonneg (mul_nonneg (mul_nonneg hc.le (by linarith only [h2mn])) hL0.le)
      (sq_nonneg _)) hDm
  have hdD : -deriv (fT (t : ℝ)) (m : ℝ) ≤ D := by
    have h1 : -deriv (fT (t : ℝ)) (m : ℝ) ≤ -deriv (fT (t : ℝ)) (m : ℝ) * (m - m₂) :=
      le_mul_of_one_le_right hd0 hm1r
    linarith only [h1, hB, hnD]
  have hkey : c * (n - 2 * m) * L ≤ D * m ^ 2 :=
    (div_le_iff₀ (by positivity)).1 (hDm.trans hdD)
  have hnK : (n : ℝ) ≤ K * D * m :=
    kane_size hc hlog2 hD1 hmpos h2mn hmL hDm hdD
  have hLK : L ≤ K * D * m := hLn.trans hnK
  obtain ⟨hm2u, hbig⟩ := kane_large hK2 hA1 hAu hu8 hDu hD1 hLK
    (by rw [hA]; linarith only [hK2]) hC hmpos
  -- `f_t''` is tiny on `[m₂, m]`
  have hsubU : Icc (m₂ : ℝ) m ⊆ Ioi 0 := fun x hx =>
    lt_of_lt_of_le (Nat.cast_pos.2 hm₂0) hx.1
  have hn₂n' : (n : ℝ) ≤ n₂ := by exact_mod_cast hnn₂.le
  have hsmall : ∀ x ∈ Icc (m₂ : ℝ) m,
      |iteratedDeriv 2 (fT (t : ℝ)) x| / ((2 : ℕ).factorial : ℝ) *
        ((m : ℝ) - m₂) ^ (2 * (2 + 1) / 2) < 1 := by
    intro x hx
    obtain ⟨hx2, hlow, hup⟩ := hA' x hx
    have hxpos : (0 : ℝ) < x := hsubU hx
    have hfpos : 0 < fT (t : ℝ) x := by linarith only [hx2, hxpos]
    have hd2 : 0 ≤ iteratedDeriv 2 (fT (t : ℝ)) x := le_trans (by positivity) hlow
    rw [abs_of_nonneg hd2]
    have hfle : fT (t : ℝ) x ≤ 2 * K * D * m := by
      have := hmax x hx
      rw [← hn₂f, ← hnf, max_eq_left hn₂n'] at this
      have h1 : (n : ℝ) ≤ K * D * m := hnK
      linarith only [this, hn₂n, h1]
    have hxm : (m : ℝ) / 2 ≤ x := by linarith only [hx.1, hmD, hDu, hm2u]
    have hr : L / x ^ 2 ≤ 4 * K * D / m := by
      rw [div_le_div_iff₀ (by positivity) hmpos]
      have h1 : (m : ℝ) ^ 2 / 4 ≤ x ^ 2 := by nlinarith only [hxm, hmpos]
      have h2 : L * m ≤ K * D * m * m := mul_le_mul_of_nonneg_right hLK hmpos.le
      have h3 : 0 < K * D := by positivity
      nlinarith only [h1, h2, h3]
    have hr0 : 0 ≤ L / x ^ 2 := by positivity
    have h1 : iteratedDeriv 2 (fT (t : ℝ)) x ≤ C * (2 * K * D * m) * (4 * K * D / m) ^ 2 :=
      hup.trans (mul_le_mul (mul_le_mul_of_nonneg_left hfle hC.le)
        (pow_le_pow_left₀ hr0 hr 2) (sq_nonneg _) (by positivity))
    have h2 : C * (2 * K * D * m) * (4 * K * D / m) ^ 2 = 32 * C * K ^ 3 * D ^ 3 / m := by
      field_simp
      ring
    have hp : ((m : ℝ) - m₂) ^ 3 ≤ D ^ 3 := pow_le_pow_left₀ (by linarith only [hm₂m]) hmD 3
    have e1 : ((2 : ℕ).factorial : ℝ) = 2 := by norm_num [Nat.factorial]
    have e2 : 2 * (2 + 1) / 2 = 3 := by norm_num
    rw [e1, e2]
    calc iteratedDeriv 2 (fT (t : ℝ)) x / 2 * ((m : ℝ) - m₂) ^ 3
        ≤ (32 * C * K ^ 3 * D ^ 3 / m) / 2 * D ^ 3 := by
          gcongr
          exact h1.trans h2.le
      _ = 16 * C * K ^ 3 * D ^ 6 / m := by ring
      _ < 1 := (div_lt_one hmpos).2 hbig
  have hpos : ∀ y ∈ Icc (m₂ : ℝ) m, 0 < |iteratedDeriv 2 (fT (t : ℝ)) y| := by
    intro y hy
    obtain ⟨hy2, hlow, -⟩ := hA' y hy
    have hypos : (0 : ℝ) < y := hsubU hy
    have hfpos : 0 < fT (t : ℝ) y := by linarith only [hy2, hypos]
    exact abs_pos.2 (lt_of_lt_of_le (by positivity) hlow).ne'
  have hcard := card_integer_values_le (k := 2) isOpen_Ioi hsubU
    (contDiffOn_fT (by linarith only [ht2'] : (1 : ℝ) < t)) hpos hsmall
  refine absurd hcard (not_le.2 (two_lt_card_of_three h21 h1m ?_ le_rfl ?_ ?_ ?_))
  · exact le_rfl
  · exact ⟨n₂, by rw [Int.cast_natCast, ← hn₂f]⟩
  · exact ⟨n₁, by rw [Int.cast_natCast, ← hn₁f]⟩
  · exact ⟨n, by rw [Int.cast_natCast, ← hnf]⟩

/-! ### Theorem 1.3 from the distance estimate -/

/-- `(2 ℓ) ^ r ≤ ℓ ^ s` for `0 < r < s`, `r ≤ 1` and `ℓ ≥ 2 ^ (1 / (s - r))`. -/
private theorem two_mul_rpow_le {r s ℓ : ℝ} (hr1 : r ≤ 1) (hrs : r < s)
    (hℓ : (2 : ℝ) ^ (1 / (s - r)) ≤ ℓ) : (2 * ℓ) ^ r ≤ ℓ ^ s := by
  have h2 : (1 : ℝ) ≤ 2 ^ (1 / (s - r)) := Real.one_le_rpow (by norm_num) (by
    have : 0 < s - r := by linarith
    positivity)
  have hℓ0 : 0 < ℓ := by linarith
  have h3 : (2 : ℝ) ≤ ℓ ^ (s - r) := by
    calc (2 : ℝ) = ((2 : ℝ) ^ (1 / (s - r))) ^ (s - r) := by
          rw [← Real.rpow_mul (by norm_num), one_div, inv_mul_cancel₀ (by linarith),
            Real.rpow_one]
      _ ≤ ℓ ^ (s - r) := Real.rpow_le_rpow (by positivity) hℓ (by linarith)
  have h4 : (2 : ℝ) ^ r ≤ 2 := by
    calc (2 : ℝ) ^ r ≤ 2 ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by norm_num) hr1
      _ = 2 := Real.rpow_one 2
  have h5 : ℓ ^ s = ℓ ^ r * ℓ ^ (s - r) := by
    rw [← Real.rpow_add hℓ0]; congr 1; ring
  rw [Real.mul_rpow (by norm_num) hℓ0.le, h5]
  have hpos : 0 ≤ ℓ ^ r := by positivity
  nlinarith [mul_le_mul h4 h3 (by norm_num) (by norm_num), hpos]

/-- **MRSTT Theorem 1.3** from the distance estimate. -/
theorem mrstt_of_distanceBound (hD : DistanceBound) : MRSTT := by
  intro ε h0 h1
  obtain ⟨N₀, hN₀⟩ := hD (ε / 2) (by positivity) (by linarith)
  have hab : (2 : ℝ) / 3 + ε / 2 < 2 / 3 + ε := by linarith
  have ha0 : (0 : ℝ) < 2 / 3 + ε := by linarith
  set r : ℝ := (2 / 3 + ε / 2) / (2 / 3 + ε) with hr
  have hr0 : 0 < r := by rw [hr]; positivity
  have hr1 : r < 1 := by rw [hr, div_lt_one ha0]; exact hab
  have hrab : (2 : ℝ) / 3 + ε / 2 = (2 / 3 + ε) * r := by rw [hr]; field_simp
  set ε' : ℝ := (1 - r) / 2 with hε'
  have hε'0 : 0 < ε' := by rw [hε']; linarith
  have hε'1 : ε' < 1 := by rw [hε']; linarith
  obtain ⟨t₀, ht₀⟩ := no_three_close_solutions ε' hε'0 hε'1
  set ℓ₀ : ℝ := (2 : ℝ) ^ (1 / (1 - ε' - r)) with hℓ₀
  have hℓ₀1 : 1 ≤ ℓ₀ := Real.one_le_rpow (by norm_num) (by
    have : 0 < 1 - ε' - r := by rw [hε']; linarith
    positivity)
  set Lmin : ℝ := max (max N₀ 3) (Real.exp ℓ₀) with hLmin
  set T : ℝ := max t₀ (Real.exp Lmin) with hT
  refine ⟨⌈T⌉₊, fun t ht => ?_⟩
  have htT : T ≤ t := (Nat.le_ceil T).trans (by exact_mod_cast ht)
  have htp : (0 : ℝ) < t := lt_of_lt_of_le (Real.exp_pos _) ((le_max_right _ _).trans htT)
  have hLm : Lmin ≤ Real.log t := (Real.le_log_iff_exp_le htp).2 ((le_max_right _ _).trans htT)
  have ht₀t : t₀ ≤ (t : ℝ) := (le_max_left _ _).trans htT
  set L : ℝ := Real.log t with hL
  have hLN : N₀ ≤ L := (le_max_left _ _).trans ((le_max_left _ _).trans hLm)
  have hL3 : 3 ≤ L := (le_max_right _ _).trans ((le_max_left _ _).trans hLm)
  have hLℓ : Real.exp ℓ₀ ≤ L := (le_max_right _ _).trans hLm
  have hℓL : ℓ₀ ≤ Real.log L := (Real.le_log_iff_exp_le (by linarith)).2 hLℓ
  have ht2 : 2 ≤ t := by
    have h3 : Real.exp 3 ≤ t := (Real.le_log_iff_exp_le htp).1 hL3
    have h4 : (2 : ℝ) ≤ t := by linarith [Real.add_one_le_exp (3 : ℝ)]
    exact_mod_cast h4
  have hlog2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hlog2' : Real.log 2 < 1 := by linarith [Real.log_two_lt_d9]
  have hlog2'' : 1 / 2 < Real.log 2 := by linarith [Real.log_two_gt_d9]
  have hrε : r < 1 - ε' := by rw [hε']; linarith
  have key : ∀ p₂ ∈ {p : ℕ × ℕ | p.1.choose p.2 = t ∧
      Real.exp (Real.log p.1 ^ ((2 : ℝ) / 3 + ε)) ≤ p.2 ∧ 2 * p.2 ≤ p.1},
      ∀ p₁ ∈ {p : ℕ × ℕ | p.1.choose p.2 = t ∧
      Real.exp (Real.log p.1 ^ ((2 : ℝ) / 3 + ε)) ≤ p.2 ∧ 2 * p.2 ≤ p.1},
      ∀ p ∈ {p : ℕ × ℕ | p.1.choose p.2 = t ∧
      Real.exp (Real.log p.1 ^ ((2 : ℝ) / 3 + ε)) ≤ p.2 ∧ 2 * p.2 ≤ p.1},
      p₂.2 < p₁.2 → p₁.2 < p.2 → False := by
    rintro ⟨n₂, m₂⟩ ⟨h2c, h2e, h2h⟩ ⟨n₁, m₁⟩ ⟨h1c, -, h1h⟩ ⟨n, m⟩ ⟨hc, -, hh⟩ h21 h1m
    dsimp only at h2c h2e h2h h1c h1h hc hh h21 h1m
    obtain ⟨hm₂0, -⟩ := pos_lt_of_choose_eq ht2 h2c
    obtain ⟨hn₂L, hmL⟩ := log_bounds ht2 h2c h2h
    have hn₂L' : L ≤ n₂ :=
      calc L ≤ n₂ * Real.log 2 := hn₂L
        _ ≤ n₂ * 1 := mul_le_mul_of_nonneg_left hlog2'.le (Nat.cast_nonneg _)
        _ = n₂ := mul_one _
    have hn₂pos : (0 : ℝ) < n₂ := by linarith only [hL3, hn₂L']
    have hd := hN₀ n m n₂ m₂ hm₂0 (by omega) hh h2h (hc.trans h2c.symm)
      (by linarith only [hLN, hn₂L'])
    have hx1 : 1 ≤ Real.log n₂ := by
      refine (Real.le_log_iff_exp_le hn₂pos).2 ?_
      have := Real.exp_one_lt_d9
      linarith only [this, hL3, hn₂L']
    have hx0 : 0 ≤ Real.log n₂ := by linarith only [hx1]
    have hm₂pos : (0 : ℝ) < m₂ := Nat.cast_pos.2 hm₂0
    have hEm : Real.exp (Real.log n₂ ^ ((2 : ℝ) / 3 + ε / 2)) ≤ m₂ :=
      (Real.exp_le_exp.2 (Real.rpow_le_rpow_of_exponent_le hx1 hab.le)).trans h2e
    have hxa : Real.log n₂ ^ ((2 : ℝ) / 3 + ε) ≤ 2 * Real.log L := by
      have h3 : Real.log n₂ ^ ((2 : ℝ) / 3 + ε) ≤ Real.log m₂ :=
        (Real.le_log_iff_exp_le hm₂pos).2 h2e
      have h4 : (m₂ : ℝ) ≤ 2 * L := by nlinarith only [hmL, hlog2'', hm₂pos]
      have h5 : Real.log m₂ ≤ Real.log (2 * L) := Real.log_le_log hm₂pos h4
      rw [Real.log_mul (by norm_num) (by linarith only [hL3])] at h5
      have h6 : Real.log 2 ≤ Real.log L := Real.log_le_log (by norm_num) (by linarith only [hL3])
      linarith only [h3, h5, h6]
    have hED : Real.exp (Real.log n₂ ^ ((2 : ℝ) / 3 + ε / 2)) ≤
        Real.exp (Real.log L ^ (1 - ε')) := by
      refine Real.exp_le_exp.2 ?_
      calc Real.log n₂ ^ ((2 : ℝ) / 3 + ε / 2)
          = (Real.log n₂ ^ ((2 : ℝ) / 3 + ε)) ^ r := by
            rw [hrab, Real.rpow_mul hx0]
        _ ≤ (2 * Real.log L) ^ r := Real.rpow_le_rpow (by positivity) hxa hr0.le
        _ ≤ Real.log L ^ (1 - ε') := two_mul_rpow_le hr1.le hrε hℓL
    exact ht₀ t n m n₁ m₁ n₂ m₂ ht₀t hc h1c h2c hh h1h h2h h21 h1m
      (hd.1.le.trans hED) ((hd.2 hEm).le.trans hED)
  have hfin : {p : ℕ × ℕ | p.1.choose p.2 = t ∧
      Real.exp (Real.log p.1 ^ ((2 : ℝ) / 3 + ε)) ≤ p.2 ∧ 2 * p.2 ≤ p.1}.Finite :=
    (Finset.finite_toSet (reps t)).subset fun p hp =>
      Finset.mem_coe.2 ((mem_reps ht2).2 hp.1)
  by_contra hcon
  obtain ⟨x, y, z, hx, hy, hz, hxy, hxz, hyz⟩ := (Set.two_lt_ncard_iff hfin).1 (not_le.1 hcon)
  have hne : ∀ p q : ℕ × ℕ, p.1.choose p.2 = t → 2 * p.2 ≤ p.1 → q.1.choose q.2 = t →
      2 * q.2 ≤ q.1 → p ≠ q → p.2 ≠ q.2 := fun p q hp hp' hq hq' hpq h2 =>
    hpq (halfReps_injOn_snd ht2 (Finset.mem_coe.2 ((mem_halfReps ht2).2 ⟨hp, hp'⟩))
      (Finset.mem_coe.2 ((mem_halfReps ht2).2 ⟨hq, hq'⟩)) h2)
  have h12 := hne x y hx.1 hx.2.2 hy.1 hy.2.2 hxy
  have h13 := hne x z hx.1 hx.2.2 hz.1 hz.2.2 hxz
  have h23 := hne y z hy.1 hy.2.2 hz.1 hz.2.2 hyz
  rcases Nat.lt_or_gt_of_ne h12 with a1 | a1 <;> rcases Nat.lt_or_gt_of_ne h13 with a2 | a2 <;>
    rcases Nat.lt_or_gt_of_ne h23 with a3 | a3 <;>
  first
    | omega
    | exact key x hx y hy z hz (by omega) (by omega)
    | exact key x hx z hz y hy (by omega) (by omega)
    | exact key y hy x hx z hz (by omega) (by omega)
    | exact key y hy z hz x hx (by omega) (by omega)
    | exact key z hz x hx y hy (by omega) (by omega)
    | exact key z hz y hy x hx (by omega) (by omega)

end Singmaster
end

theorem OMA.solution : OMA.R_Singmaster_singmaster_R1_H2_R1_H3_R2.H3 := by
  intro hE
  have hP : Singmaster.PrimeEquidistribution := hE
  have h := Singmaster.mrstt_of_distanceBound (Singmaster.distance_bound hP)
  obtain ⟨T, hT⟩ := h (1 / 12) (by norm_num) (by norm_num)
  refine ⟨T, ?_⟩
  intro t ht htt
  let S : Set (ℕ × ℕ) :=
    {p | p.1.choose p.2 = t ∧ Real.exp (Real.log (p.1 : ℝ) ^ (3 / 4 : ℝ)) ≤ (p.2 : ℝ) ∧
      2 * p.2 ≤ p.1}
  have hcount : S.ncard ≤ 2 := by
    have hh := hT t ht
    rw [show ((2 : ℝ) / 3 + 1 / 12) = (3 / 4 : ℝ) by norm_num] at hh
    exact hh
  have hs : S ⊆ (Singmaster.reps t : Set (ℕ × ℕ)) := by
    intro p hp
    exact (Singmaster.mem_reps (by omega : 2 ≤ t)).mpr hp.1
  have hfin := (Finset.finite_toSet (Singmaster.reps t)).subset hs
  refine ⟨hfin.toFinset, ?_, ?_⟩
  · exact (Set.ncard_eq_toFinset_card S hfin).symm.le.trans hcount
  · intro p hp hi hj
    exact hfin.mem_toFinset.mpr ⟨hp.2.2, hi, hj⟩
