# KCert 实验｜从模型生成顺序 INT4 算子到 Rocq 和 A100

当前 Codex 会话生成了顺序打包的 W4A16 反量化与 GEMV 变体、调度候选、Rocq 证明和独立参考。模型生成环节没有另外接 API。Rocq 9.1.1 检查证明，KCert 0.1.0 检查调度并生成 CUBIN，A100 执行逐位校验。实验在独立工作目录使用 A100 第 7 张卡执行。[环境、源码快照版本与检查器哈希](evidence/a100/environment/environment.log)

## 模型怎样生成和修订证明

1. 固定新布局。第 `p` 对列从权重与零点字的 `8p`、`8p+4` 读两个 INT4，作差后转成 FP16，用各列原有的 scale。旧布局对应配对偏移相差 16 位。反例 `w=0x00010020, z=0, p=0` 中，新语义给出 `(0,2)`，照搬旧偏移得到 `(0,1)`。
2. 模型把新配对约化为旧问题。取相应字节，将低半字节留在位 0，将高半字节移到位 16。Rocq 先枚举掩码后的全部 256 种字节值，再用移位和取模引理将两条位片等式推广到任意权重字与零点字。另证两列访问同一个字、移位合法、结果属于 32 位表示。
3. 初稿在第 90 行被 Rocq 拒绝。未指定项的重写命中了内层右移，剩下的等式仍在比较外层右移 4 位和除以 16。定稿明确指定外层项后通过，保留了原算子语义。定稿由静态审阅先修出，并先上机通过，随后在同一环境复跑初稿，确认并保留实际报错。
4. 模型用位片等式实例化库里的 `int4_native_pair_matches_source_conversions`。新增的组合定理 `adjacent_packet_dequant_exact` 继续证明，在两列保持原有 scale 时，重排前后的两路 FP16 反量化值一致。显式 MLIR 原型按同一公式生成，在反量化和 GEMV 两个算子上执行。

[初稿、定稿与修订差异](evidence/proof-attempts/README.md) · [FP16 反量化组合证明](AdjacentDequant.v) · [三次实际 Rocq 检查](proof-attempts.csv)

## 哪些是已有证明，哪些由模型新写

| 直接复用的 KCert 定理 | 用处 |
|---|---|
| `normalize_bits_small` | 证明合法 32 位包经过整数归一化后不变 |
| `int4_source_signed_half_exact` | 把标量转换化为两片 INT4 作差后转 FP16 |
| `int4_native_pair_matches_source_conversions` | 在重排后的权重字和零点字上复用旧双路半精度转换 |

模型生成了 **12 项证明**，含一个反例，最终保留 **95 行非空证明体**。位片文件保留初稿和一次修订，定稿 88 行，反量化组合证明增加 7 行。签名、定义、注释及独立脚本未计入证明体。Rocq 实际运行 **3 次，2 次通过，1 次拒绝**。直接使用的 KCert 定理去重后为 3 项；Rocq 标准库和传递依赖未计入。两份通过的证明的假设检查输出均为 `Closed under the global context`。[逐条证明清单](proofs.csv) · [位片定稿日志](evidence/a100/proof-01/proof.log) · [组合证明日志](evidence/a100/proof-dequant/proof.log)

## 搜索结果

共记录 **14 个候选、66 次 `Session.lower` 请求，45 次接受、21 次拒绝**。候选含对照、无优化参考和复核提案。重放与实卡验证独立计数。拒绝后的可编译前缀也保留在各候选记录中。

| 阶段 | 候选 | Pass 请求 | 接受 | 拒绝 |
|---|---:|---:|---:|---:|
| GEMV 旧库对照 | 5 | 31 | 30 | 1 |
| 反量化旧库对照 | 3 | 11 | 3 | 8 |
| 反量化显式重排 | 1 | 1 | 1 | 0 |
| GEMV 移植同一重排 | 2 | 8 | 8 | 0 |
| 反量化映射后复核 | 3 | 15 | 3 | 12 |
| 合计 | 14 | 66 | 45 | 21 |

[候选与重放汇总](candidates.csv) · [逐请求参数、位点、诊断及 IR 文件](passes.csv)

旧布局的 GEMV 通过原有九步调度。顺序布局走同一调度时，第六步 `integer.pack_int4_decode` 在 `[1,0,9,0,0,31]` 返回 `premise_missing`。模型保留标量解码，随后原调度的分块、展开和合并仍可通过。原版与顺序版的权重和零点按各自格式生成，表示同一逻辑输入。[旧库 GEMV 全记录](evidence/a100/a/run.log) · [逐请求 IR、差异与重放记录](passes.csv)

反量化起初在 GPU 映射前申请旧配对规则，新旧布局对照都被拒绝。随后先用 `loop.output-group` 映射到 GPU，再从输出 IR 定位四对相邻转换，对新布局、旧布局和显式重排版各试四次。十二次配对请求仍全部被拒绝，返回通用的 `premise_missing`。因此，反量化对照无法把拒绝单独归因于位间距。三版的映射后合法前缀均通过重放和七组实卡校验。[映射后新旧布局日志](evidence/a100/b-grouped/run.log) · [映射后显式重排日志](evidence/a100/b-packet-grouped/run.log)

## A100 上运行的原型和结果

- 独立反量化的 **256 × 8 显式重排原型**通过 KCert 的 `exact` 策略下的输出分组、重放和编译。A100 上 7 组边界用例逐位核对每组全部 2,048 个 FP16 槽及两端哨兵。包括 0、1、127、128、129、255、256 行。[生成的 IR 差异](evidence/a100/b-packet/input/source.diff) · [实卡日志](evidence/a100/b-packet/run.log)
- 同一个位重排移入 **4096 × 4096 GEMV**，一套串行参考和一套八步调度都在 A100 上通过 11 组用例。每组核对 4,096 个 FP16 槽和两端哨兵。重用了位片证明与现有调度，没有添加 GEMV 专用 Rocq 定理。[迁移 IR 差异](evidence/a100/a-packet/input/gemv/source.diff) · [实卡日志](evidence/a100/a-packet-gpu/run.log)
- 单次共享卡的满尺寸驻留输入计时中，顺序布局最佳合法标量调度为 **25.344 µs**，同为八步的显式重排版本为 **26.496 µs**，约多 4.5%。每个候选预热后做 9 批，每批 8 次，使用 CUDA Event，不含数据传输。小尺寸反量化只做正确性验证。此次测量没有显示显式重排加速，也没有建立多输入和多轮性能结论。[标量计时原始数据](evidence/a100/a-gpu/candidates/native.json) · [重排计时原始数据](evidence/a100/a-packet-gpu/candidates/native.json)

显式重排是模型生成的源 IR，Rocq 证明了重排和反量化的值关系，KCert 验证的是各候选相对于各自源程序的已注册变换。独立证明尚未接入编译器的规则注册、宏和后端，也没有重新提取 `source_core`。因此，本轮的跨算子结果是**同一个已证明的重排在两个算子中运行通过**。编译器自动匹配新布局并把它融合为 `add.rn.f16x2` 的新 Pass 仍未实现。

## 在 A100 上复跑

在支持 AWQ 实验的 KCert 克隆根目录执行以下命令。将 7 换成分配到的卡号，并在需要时设置 `KCERT_ENV_DIR` 指向已经准备好的工具环境。

```bash
CUDA_VISIBLE_DEVICES=7 bash learn/int4-model/run.sh b-packet outputs/learn/int4-model/b-packet-rerun
bash learn/int4-model/run.sh proof outputs/learn/int4-model/proof-rerun
```

检查 `PASS B proof-packet` 和 `PASS AdjacentInt4`。公开的 [证据目录](evidence/a100/) 保留版本、重放记录、IR、PTX 和经过路径清理的日志。复跑可重新生成 CUBIN。
