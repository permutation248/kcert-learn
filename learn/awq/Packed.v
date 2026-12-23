(* 把 AWQ 的两个位移同仓库中真实的 packed half2 定理接起来。 *)
From Stdlib Require Import ZArith.ZArith.
From Kcert.Spec.ir Require Import FloatingMode FloatingCompute.
From Kcert.Spec.target Require Import PackedHalfLanes.
From Kcert.Analyses.vector Require Import PackedHalfArithmetic.
From Kcert.Analyses.int4 Require Import PackedInt4Decode PackedInt4SourceBits.
Require Import AwqLayout.
Open Scope Z_scope.

Theorem awq_two_conversions : forall iw p word zero,
  let s := shift 16 (2*p) in
  half2_binary NearestEven ComputeAdd (int4_biased_packet false word s)
     (int4_biased_packet true zero s) =
  Some (half2_pack (int4_source_signed_half iw word zero s)
                   (int4_source_signed_half iw word zero (shift 16 (2*p+1)))).
Proof.
  intros iw p word zero s.
  destruct (pair_indices p 0 16) as [_ [_ [Se So]]].
  assert (Eq: shift 16 (2*p+1) = s+16) by (unfold s; rewrite Se; exact So).
  rewrite Eq. apply int4_native_pair_matches_source_conversions.
Qed.
Print Assumptions int4_native_pair_matches_source_conversions.
Print Assumptions awq_two_conversions.
