(** Connect the packet proof to the two scalar FP16 dequantization outputs. *)
From Stdlib Require Import ZArith.ZArith.
From Kcert.Spec.ir Require Import Scalar FloatingMode FloatingCompute.
From Kcert.Analyses.int4 Require Import PackedInt4SourceBits.
Require Import AdjacentInt4.

Local Open Scope Z_scope.

Definition dequant_lane (iw : index_width) (word zero offset scale : Z) : option Z :=
  floating_compute_binary Binary16 NearestEven ComputeMultiply
    (int4_source_signed_half iw word zero offset) scale.

Theorem adjacent_packet_dequant_exact (iw : index_width) (word zero pair scale0 scale1 : Z) :
  0 <= pair < 4 ->
  (dequant_lane iw (adjacent_packet word pair) (adjacent_packet zero pair) 0 scale0,
   dequant_lane iw (adjacent_packet word pair) (adjacent_packet zero pair) 16 scale1) =
  (dequant_lane iw word zero (8 * pair) scale0,
   dequant_lane iw word zero (8 * pair + 4) scale1).
Proof.
  intro Pair.
  unfold dequant_lane.
  rewrite !int4_source_signed_half_exact.
  destruct (adjacent_packet_lanes word pair Pair) as [WeightLow WeightHigh].
  destruct (adjacent_packet_lanes zero pair Pair) as [ZeroLow ZeroHigh].
  rewrite WeightLow, WeightHigh, ZeroLow, ZeroHigh.
  reflexivity.
Qed.

Print Assumptions adjacent_packet_dequant_exact.
