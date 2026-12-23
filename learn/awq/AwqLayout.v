(* 只依赖 Rocq Stdlib。手写模型对应 full_4096x4096/source.mlir 的
   packed_column、shift_index、weight_index 和 zero_index。
   证明范围为地址和 INT4 整数解码，浮点归约与 GPU 执行另由 KCert 处理。 *)
From Stdlib Require Import ZArith.ZArith Lia.
Local Open Scope Z_scope.

Definition addr (base col : Z) := base + col / 8.
Definition shift (gap col : Z) :=
  let lane := col mod 8 in
  (lane mod 2) * gap + (lane / 2) * 4.

(* 每个 32 位字存 4 对列。p 是从 0 开始的列对编号。
   对任意基址和 gap，两列选同一字，移位距离恰好为 gap。 *)
Lemma pair_indices (p base gap : Z) :
  addr base (2*p) = base + p/4 /\
  addr base (2*p+1) = base + p/4 /\
  shift gap (2*p) = (p mod 4)*4 /\
  shift gap (2*p+1) = (p mod 4)*4 + gap.
Proof.
  pose proof (Z.div_mod p 4 ltac:(lia)) as D.
  pose proof (Z.mod_pos_bound p 4 ltac:(lia)) as R.
  assert (E : (2*p) mod 8 = 2*(p mod 4))
    by (symmetry; apply Z.mod_unique with (q:=p/4); lia).
  assert (O : (2*p+1) mod 8 = 2*(p mod 4)+1)
    by (symmetry; apply Z.mod_unique with (q:=p/4); lia).
  assert (E0 : (2*(p mod 4)) mod 2 = 0)
    by (symmetry; apply Z.mod_unique with (q:=p mod 4); lia).
  assert (O1 : (2*(p mod 4)+1) mod 2 = 1)
    by (symmetry; apply Z.mod_unique with (q:=p mod 4); lia).
  unfold addr, shift.
  rewrite E, O, E0, O1.
  pose proof (Z.div_mod (2*p) 8 ltac:(lia)).
  pose proof (Z.div_mod (2*p+1) 8 ltac:(lia)).
  pose proof (Z.div_mod (2*(p mod 4)) 2 ltac:(lia)).
  pose proof (Z.div_mod (2*(p mod 4)+1) 2 ltac:(lia)).
  repeat split; lia.
Qed.

(* row 为当前归约行，零点每 128 行共用一组。地址单位为 i32 字。 *)
Theorem awq_layout (row p : Z) :
  0 <= row < 4096 -> 0 <= p < 2048 ->
  let e := 2*p in let o := e+1 in
  let w := row*512 in let z := (row/128)*512 in
  0 <= e /\ o < 4096 /\
  addr w e = addr w o /\ 0 <= addr w e < 2097152 /\
  addr z e = addr z o /\ 0 <= addr z e < 16384 /\
  0 <= shift 16 e < 16 /\ shift 16 o = shift 16 e + 16 /\
  shift 16 e + 4 <= 16 /\ shift 16 o + 4 <= 32.
Proof.
  intros Hr Hp e o w z.
  destruct (pair_indices p w 16) as [We [Wo [Se So]]].
  destruct (pair_indices p z 16) as [Ze [Zo _]].
  pose proof (Z.div_mod p 4 ltac:(lia)).
  pose proof (Z.mod_pos_bound p 4 ltac:(lia)).
  pose proof (Z.div_mod row 128 ltac:(lia)).
  pose proof (Z.mod_pos_bound row 128 ltac:(lia)).
  unfold o, e, w, z in *.
  repeat split; lia.
Qed.

(* 对于无符号 32 位字，右移 s 位再取低四位，等价于下列整数运算。
   直接用配对列的首个偏移量加 16，可恢复第二列的权重与零点。 *)
Definition nibble (word s : Z) := (word / 2^s) mod 16.
Definition diff4 (weight zero s : Z) := nibble weight s - nibble zero s.
Definition scalar_pair (gap p weight zero : Z) :=
  (diff4 weight zero (shift gap (2*p)), diff4 weight zero (shift gap (2*p+1))).
Definition paired (p weight zero : Z) :=
  let s := shift 16 (2*p) in (diff4 weight zero s, diff4 weight zero (s+16)).

Theorem decode_equiv (p weight zero : Z) :
  scalar_pair 16 p weight zero = paired p weight zero.
Proof.
  destruct (pair_indices p 0 16) as [_ [_ [Se So]]].
  unfold scalar_pair, paired.
  rewrite Se, So. reflexivity.
Qed.

(* 第 1 列读 bit 12..15 还是 bit 16..19？
   全部 nibble 相同时，两者相同。仅置位 bit 16 就能把它们区分开。 *)
Example repeated_nibbles_hide_bug :
  scalar_pair 12 0 286331153 0 = paired 0 286331153 0.
Proof. reflexivity. Qed.

Example gap12_counterexample :
  shift 12 1 <> shift 12 0 + 16 /\
  scalar_pair 12 0 65536 0 = (0, 0) /\ paired 0 65536 0 = (0, 1).
Proof. split; [discriminate | split; reflexivity]. Qed.

Print Assumptions awq_layout.
Print Assumptions decode_equiv.
Print Assumptions repeated_nibbles_hide_bug.
Print Assumptions gap12_counterexample.
