From Stdlib Require Import Lists.List ZArith.ZArith.
From Kcert.Spec.ir Require Import FloatingBits.
From Kcert.Spec.numerics Require Import ParameterizedProductGuards HalfDotGuards.
From Kcert.Spec.problem Require Import NumericalProfiles.
From Kcert.Analyses Require Import halfdot.CapacityDotHeadroom base.RoundedReductionTree.
Open Scope Z_scope.

Example cap_selected : select_capacity_product_cap 4096 = Some ProductCap8.
Proof. vm_compute; reflexivity. Qed.
Example cap_16_refused : capacity_product_guardb ProductCap16 4096 = false.
Proof. vm_compute; reflexivity. Qed.
Theorem awq_headroom : forall ts : list Z, (length ts <= 4096)%nat ->
  Forall (fun t => Z.abs t <= bounded_product_units ProductCap8) ts ->
  dot_trace_guardb Binary16 DotFP32 (length ts) (reduction_terms_norm ts) = true /\
  dot_trace_guardb Binary32 DotFP32 (length ts) (reduction_terms_norm ts) = true.
Proof.
  intros ts Count Bounds.
  exact (capacity_product_terms_headroom ProductCap8 4096 ts
    (selected_capacity_product_cap_checked 4096 ProductCap8 cap_selected) Count Bounds).
Qed.
Print Assumptions cap_selected.
Print Assumptions cap_16_refused.
Print Assumptions awq_headroom.
