(** AWQ GEMV 单列算术见证。独立运行 rocq compile Counterexample.v。
    数值以 2^(-24) 为单位，整数 1 表示最小的正 FP16 次正规数。
    仅处理下述有限输入、恰好落在此网格上的乘积及无溢出的 FP32 中间值。
    省略零的符号、NaN 输入、地址和同步。此文件没有证明与 Flocq、KCert
    或硬件实现的对应关系，也没有重新证明 KCert 的通用优化定理。 *)
From Stdlib Require Import ZArith.ZArith Lists.List Bool.Bool.
Import ListNotations.
Open Scope Z_scope.

Definition unit1 : Z := 2 ^ 24.

(** 保留 p 个有效位。余数恰为半格时，只有奇数商才进位。
    最小间距为一个单位，故 FP16 的次正规尾数也适用。 *)
Definition round_even (p x : Z) : Z :=
  let a := Z.abs x in
  let step := 2 ^ (Z.max 0 (Z.log2 a + 1 - p)) in
  let q := a / step in
  let twice := 2 * (a mod step) in
  let up := (step <? twice) || ((twice =? step) && Z.odd q) in
  Z.sgn x * (if up then q + 1 else q) * step.

Inductive half_result := HFinite (units : Z) | HPosInf | HNegInf.
Definition store16 (x : Z) : half_result :=
  let y := round_even 11 x in
  if Z.abs y <? 2 ^ 16 * unit1 then HFinite y
  else if y <? 0 then HNegInf else HPosInf.

(** 每个 q=1，零点为 0，故反量化权重等于给定的 FP16 scale。
    输入检查还验证乘积没有因整数除法被截断。 *)
Definition is_half (x : Z) : bool :=
  (Z.abs x <=? 65504 * unit1) && (round_even 11 x =? x).
Definition inputs_ok (scale : Z) (xs : list Z) : bool :=
  is_half scale && forallb (fun x => is_half x && ((x * scale) mod unit1 =? 0)) xs.
Definition terms (scale : Z) (xs : list Z) : list Z :=
  map (fun x => round_even 24 (x * scale / unit1)) xs.

Definition ordered (ts : list Z) : Z :=
  fold_left (fun acc t => round_even 24 (acc + t)) ts 0.
Definition partial (ts : list Z) (lane : nat) : Z :=
  let ids := filter (fun i => Nat.eqb (Nat.modulo i 32) lane) (seq 0 (length ts)) in
  ordered (map (fun i => nth i ts 0) ids).
Definition reordered (ts : list Z) : Z :=
  ordered (map (partial ts) (seq 0 32)).
Definition can_use_fast_path (ts : list Z) : bool :=
  forallb (fun t => Z.abs t <=? 8 * unit1) ts.
Definition guarded (ts : list Z) : half_result :=
  store16 (if can_use_fast_path ts then reordered ts else ordered ts).

(** 此处只刻画有限值的绝对误差和无穷的类别约束。 *)
Definition within (budget : Z) (a b : half_result) : bool :=
  match a, b with
  | HFinite x, HFinite y => Z.abs (x - y) <=? budget
  | HPosInf, HPosInf | HNegInf, HNegInf => true
  | _, _ => false
  end.

(** 活跃行数 34，非零行 0、1、32、33。容量 4096 对应乘积上限 8。 *)
Definition scale_a := 8192 * unit1.
Definition xa := [4096 * unit1; -4096 * unit1] ++ repeat 0 30 ++
                 [15 * unit1 / 8192; 65504 * unit1 / 8192].
Definition ta := terms scale_a xa.

Theorem overflow_witness :
  inputs_ok scale_a xa = true /\
  ordered ta = 65519 * unit1 /\ reordered ta = 65520 * unit1 /\
  store16 (ordered ta) = HFinite (65504 * unit1) /\
  store16 (reordered ta) = HPosInf /\
  can_use_fast_path ta = false /\ guarded ta = store16 (ordered ta).
Proof. vm_compute; repeat split; reflexivity. Qed.

Theorem no_budget_repairs_overflow : forall budget : Z,
  within budget (store16 (ordered ta)) (store16 (reordered ta)) = false.
Proof. intro budget. vm_compute; reflexivity. Qed.

(** 活跃行数 33，非零行 0、1、32。差 4 个最小单位，即 2^(-22)。
    实际允许的预算由 KCert 另行给出，此处只计算差值。 *)
Definition scale_b := unit1 / 1024.
Definition xb := [8192 * unit1; -8192 * unit1] ++ repeat 0 30 ++ [unit1 / 4096].
Definition tb := terms scale_b xb.

Theorem finite_witness :
  inputs_ok scale_b xb = true /\ can_use_fast_path tb = true /\
  store16 (ordered tb) = HFinite 4 /\ guarded tb = HFinite 0 /\
  within 3 (store16 (ordered tb)) (guarded tb) = false /\
  within 4 (store16 (ordered tb)) (guarded tb) = true.
Proof. vm_compute; repeat split; reflexivity. Qed.

Print Assumptions overflow_witness.
Print Assumptions no_budget_repairs_overflow.
Print Assumptions finite_witness.
