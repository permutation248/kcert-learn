(* 直接调用当前仓库的证明，而非只验证下面两组输入。 *)
From Stdlib Require Import Lists.List Sorting.Permutation ZArith.ZArith Lia.
From Kcert.Spec.ir Require Import AccumulationBudget FloatingBits FloatingNumericalBudget.
From Kcert.Spec.problem Require Import NumericalProfiles.
From Kcert.Analyses Require Import base.RoundedReductionTree base.StridedReductionPartition
  execution.StridedReductionIteration.
Import ListNotations.
Open Scope Z_scope.

(* 128 个轮次足以覆盖每条 lane 分到的行。余数边界也包括在内。 *)
Theorem awq_coverage : forall n : nat, (n <= 4096)%nat ->
  let lanes := strided_reduction_indices 32 n in
  Permutation (seq 0 n) (concat lanes) /\ NoDup (concat lanes) /\
  forall t, (t < 32)%nat ->
    strided_runtime_indices 128 t n 32 = nth t lanes [].
Proof.
  intros n H lanes. unfold lanes. split.
  - apply strided_reduction_indices_complete; lia.
  - split.
    + apply strided_reduction_indices_unique; lia.
    + intros. apply strided_runtime_indices_are_source_lane; lia.
Qed.

(* 假设每次加法满足库中的 FP32 舍入前提，任意符合此分区的归约树
   在最终存入 FP16 之前，累积误差由源策略的预算约束。 *)
Theorem awq_striped : forall (xs:list Z) k v,
  rounded_reduction_tree 16777216 0 (concat (strided_reduction_terms 32 xs)) k v ->
  length xs = S k /\
  Z.abs (v - reduction_terms_sum xs) <=
    accumulation_error_budget (length xs) 2048 8388608 (reduction_terms_norm xs).
Proof.
  intros xs k v H. eapply fp32_reordered_tree_within_fp16_source_budget.
  2: exact H. apply strided_reduction_terms_complete; lia.
Qed.

(* 以下用库的实际输出比较器。raw16 为位模式，乘积范数单位 2^-48。 *)
Example finite_with_budget :
  let b := dot_output_budget DotFP16 33 (16*2^48 + 2^26) in
  b = 4624158 /\ floating_budget_equivb Binary16 b 4 0 = true /\
  floating_budget_equivb Binary16 0 4 0 = false.
Proof. vm_compute; repeat split; reflexivity. Qed.

(* 0x7bff 与 0x7c00, 分别为最大有限值和正无穷。 *)
Theorem infinity_is_never_close : forall b : Z,
  floating_budget_equivb Binary16 b 31743 31744 = false.
Proof.
  intro b. unfold floating_budget_equivb.
  destruct (0 <=? b); vm_compute; reflexivity.
Qed.

Print Assumptions awq_coverage.
Print Assumptions awq_striped.
Print Assumptions finite_dot_result_budget.
Print Assumptions finite_with_budget.
Print Assumptions infinity_is_never_close.
