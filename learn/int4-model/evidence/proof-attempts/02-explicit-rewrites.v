(** Pair the two adjacent INT4 lanes in one byte, then reuse KCert's
    existing exact conversion for lanes at offsets 0 and 16. *)
From Stdlib Require Import Lists.List ZArith.ZArith Bool.Bool Lia.
From Kcert.Spec.ir Require Import Scalar FloatingMode FloatingCompute.
From Kcert.Spec.target Require Import PackedHalfLanes.
From Kcert.Analyses.vector Require Import PackedHalfArithmetic.
From Kcert.Analyses.int4 Require Import PackedInt4Decode PackedInt4SourceBits.

Local Open Scope Z_scope.

Definition adjacent_byte (word pair : Z) : Z :=
  Z.land (Z.shiftr word (8 * pair)) 255.

Definition repack_byte (byte : Z) : Z :=
  Z.lor (Z.land byte 15) (Z.shiftl (Z.land byte 240) 12).

Definition adjacent_packet (word pair : Z) : Z :=
  repack_byte (adjacent_byte word pair).

Lemma adjacent_byte_mod (word pair : Z) :
  adjacent_byte word pair = Z.shiftr word (8 * pair) mod 256.
Proof.
  unfold adjacent_byte.
  replace 255 with (Z.ones 8) by reflexivity.
  rewrite Z.land_ones by lia.
  reflexivity.
Qed.

(** The only finite enumeration is the complete domain of the isolated byte,
    after proving it is in range for every original word. *)
Definition repack_byte_check : bool :=
  forallb (fun n =>
    let byte := Z.of_nat n in
    repack_byte byte =? byte mod 16 + (byte / 16) * 65536)
    (seq 0 256).

Lemma repack_byte_checked : repack_byte_check = true.
Proof. vm_compute. reflexivity. Qed.

Lemma repack_byte_arithmetic (byte : Z) :
  0 <= byte < 256 ->
  repack_byte byte = byte mod 16 + (byte / 16) * 65536.
Proof.
  intro Byte.
  pose proof repack_byte_checked as Checked.
  unfold repack_byte_check in Checked.
  apply forallb_forall with (x := Z.to_nat byte) in Checked.
  - rewrite Z2Nat.id in Checked by lia.
    apply Z.eqb_eq. exact Checked.
  - apply in_seq. lia.
Qed.

Lemma low_of_byte (word : Z) :
  (word mod 256) mod 16 = word mod 16.
Proof.
  pose proof (Z.div_mod word 256 ltac:(lia)).
  pose proof (Z.div_mod (word mod 256) 16 ltac:(lia)).
  pose proof (Z.mod_pos_bound (word mod 256) 16 ltac:(lia)).
  apply Z.mod_unique with (q := 16 * (word / 256) + (word mod 256) / 16);
    lia.
Qed.

Lemma high_of_byte (word : Z) :
  (word mod 256) / 16 = (word / 16) mod 16.
Proof.
  pose proof (Z.div_mod word 256 ltac:(lia)).
  pose proof (Z.div_mod (word mod 256) 16 ltac:(lia)).
  pose proof (Z.mod_pos_bound (word mod 256) 16 ltac:(lia)).
  pose proof (Z.mod_pos_bound word 256 ltac:(lia)) as Byte.
  assert (Quotient : word / 16 = (word mod 256) / 16 + (word / 256) * 16).
  { symmetry. apply Z.div_unique with (r := (word mod 256) mod 16); lia. }
  rewrite Quotient, Z.mod_add by lia.
  symmetry. apply Z.mod_small.
  split; [apply Z.div_pos | apply Z.div_lt_upper_bound]; lia.
Qed.

Lemma adjacent_packet_arithmetic (word pair : Z) :
  0 <= pair < 4 ->
  adjacent_packet word pair =
  int4_nibble word (8 * pair) + int4_nibble word (8 * pair + 4) * 65536.
Proof.
  intro Pair.
  unfold adjacent_packet.
  rewrite adjacent_byte_mod, repack_byte_arithmetic by
    (apply Z.mod_pos_bound; lia).
  rewrite low_of_byte, high_of_byte.
  unfold int4_nibble.
  rewrite <- (Z.shiftr_shiftr word (8 * pair) 4) by lia.
  rewrite (Z.shiftr_div_pow2 (Z.shiftr word (8 * pair)) 4) by lia.
  reflexivity.
Qed.

Theorem adjacent_packet_lanes (word pair : Z) :
  0 <= pair < 4 ->
  int4_nibble (adjacent_packet word pair) 0 = int4_nibble word (8 * pair) /\
  int4_nibble (adjacent_packet word pair) 16 = int4_nibble word (8 * pair + 4).
Proof.
  intro Pair.
  rewrite adjacent_packet_arithmetic by exact Pair.
  pose proof (Z.mod_pos_bound (Z.shiftr word (8 * pair)) 16 ltac:(lia)) as Low.
  pose proof (Z.mod_pos_bound (Z.shiftr word (8 * pair + 4)) 16 ltac:(lia)) as High.
  unfold int4_nibble in *.
  split.
  - rewrite Z.shiftr_0_r.
    replace (Z.shiftr word (8 * pair + 4) mod 16 * 65536) with
      ((Z.shiftr word (8 * pair + 4) mod 16 * 4096) * 16) by ring.
    rewrite Z.mod_add by lia. apply Z.mod_small. exact Low.
  - rewrite (Z.shiftr_div_pow2 _ 16) by lia.
    change ((Z.shiftr word (8 * pair) mod 16 +
             Z.shiftr word (8 * pair + 4) mod 16 * 65536) / 65536 mod 16 =
             Z.shiftr word (8 * pair + 4) mod 16).
    rewrite Z.div_add by lia.
    rewrite (Z.div_small (Z.shiftr word (8 * pair) mod 16) 65536) by lia.
    rewrite Z.add_0_l. apply Z.mod_small. exact High.
Qed.

Theorem adjacent_packet_w32 (iw : index_width) (word pair : Z) :
  0 <= pair < 4 ->
  0 <= 8 * pair /\ 8 * pair + 4 < 32 /\
  make_bits iw (Integer W32) (adjacent_packet word pair) =
  Bits (Integer W32) (adjacent_packet word pair).
Proof.
  intro Pair. repeat split; try lia.
  unfold make_bits.
  rewrite normalize_bits_small; [reflexivity |].
  rewrite adjacent_packet_arithmetic by exact Pair.
  unfold int4_nibble.
  change (0 <= Z.shiftr word (8 * pair) mod 16 +
    Z.shiftr word (8 * pair + 4) mod 16 * 65536 < 4294967296).
  pose proof (Z.mod_pos_bound (Z.shiftr word (8 * pair)) 16 ltac:(lia)).
  pose proof (Z.mod_pos_bound (Z.shiftr word (8 * pair + 4)) 16 ltac:(lia)).
  lia.
Qed.

Theorem adjacent_native_pair_exact (iw : index_width) (word zero pair : Z) :
  0 <= pair < 4 ->
  half2_binary NearestEven ComputeAdd
    (int4_biased_packet false (adjacent_packet word pair) 0)
    (int4_biased_packet true (adjacent_packet zero pair) 0) =
  Some (half2_pack (int4_source_signed_half iw word zero (8 * pair))
                   (int4_source_signed_half iw word zero (8 * pair + 4))).
Proof.
  intro Pair.
  rewrite (int4_native_pair_matches_source_conversions iw
    (adjacent_packet word pair) (adjacent_packet zero pair) 0).
  change (Some (half2_pack
    (int4_source_signed_half iw (adjacent_packet word pair) (adjacent_packet zero pair) 0)
    (int4_source_signed_half iw (adjacent_packet word pair) (adjacent_packet zero pair) 16)) =
    Some (half2_pack (int4_source_signed_half iw word zero (8 * pair))
                    (int4_source_signed_half iw word zero (8 * pair + 4)))).
  rewrite !int4_source_signed_half_exact.
  destruct (adjacent_packet_lanes word pair Pair) as [WeightLow WeightHigh].
  destruct (adjacent_packet_lanes zero pair Pair) as [ZeroLow ZeroHigh].
  rewrite WeightLow, WeightHigh, ZeroLow, ZeroHigh.
  reflexivity.
Qed.

(** Pair number within an output row. Both columns select the same i32
    word for any base address (weight or zero point). *)
Theorem adjacent_pair_layout (base pair : Z) :
  base + (2 * pair) / 8 = base + pair / 4 /\
  base + (2 * pair + 1) / 8 = base + pair / 4 /\
  4 * ((2 * pair) mod 8) = 8 * (pair mod 4) /\
  4 * ((2 * pair + 1) mod 8) = 8 * (pair mod 4) + 4.
Proof.
  pose proof (Z.div_mod pair 4 ltac:(lia)).
  pose proof (Z.mod_pos_bound pair 4 ltac:(lia)).
  assert (Even : (2 * pair) mod 8 = 2 * (pair mod 4))
    by (symmetry; apply Z.mod_unique with (q := pair / 4); lia).
  assert (Odd : (2 * pair + 1) mod 8 = 2 * (pair mod 4) + 1)
    by (symmetry; apply Z.mod_unique with (q := pair / 4); lia).
  pose proof (Z.div_mod (2 * pair) 8 ltac:(lia)) as EvenDiv.
  pose proof (Z.div_mod (2 * pair + 1) 8 ltac:(lia)) as OddDiv.
  rewrite Even in EvenDiv.
  rewrite Odd in OddDiv.
  rewrite Even, Odd.
  repeat split; lia.
Qed.

Definition int4_pair_at (word zero offset gap : Z) : Z * Z :=
  (int4_nibble word offset - int4_nibble zero offset,
   int4_nibble word (offset + gap) - int4_nibble zero (offset + gap)).

Example wrong_gap_counterexample :
  int4_pair_at 65568 0 0 4 = (0, 2) /\
  int4_pair_at 65568 0 0 16 = (0, 1) /\
  int4_pair_at (adjacent_packet 65568 0) (adjacent_packet 0 0) 0 16 = (0, 2).
Proof. vm_compute. auto. Qed.

Print Assumptions repack_byte_arithmetic.
Print Assumptions adjacent_packet_lanes.
Print Assumptions adjacent_packet_w32.
Print Assumptions int4_native_pair_matches_source_conversions.
Print Assumptions adjacent_native_pair_exact.
Print Assumptions adjacent_pair_layout.
Print Assumptions wrong_gap_counterexample.
