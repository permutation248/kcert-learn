# 顺序 INT4 证明复用实验

当前 Codex 会话生成了顺序 INT4 反量化和 GEMV 的候选。显式位重排通过 Rocq 验证，在 A100 上分别通过 7 组与 11 组校验。

本轮记录 **14 个候选、66 次 Pass 请求**，其中 45 次通过、21 次拒绝。模型新写 12 项证明，直接复用 3 项 KCert 定理。自动融合为 `add.rn.f16x2` 的新 Pass 仍待接入。

| 文件 | 对应内容 |
|---|---|
| [完整实验报告](REPORT.md) | 研究问题、实验结果、限制和复现 |
| [主证明](AdjacentInt4.v) | 位片等式、32 位范围、已有 half2 定理 |
| [反量化定理](AdjacentDequant.v) | 沿用原 scale 的两路 FP16 结果 |
| [证明初稿与修订](evidence/proof-attempts/README.md) | 失败位置、失败日志与改动 |
| [候选和实卡汇总](candidates.csv) | 每个候选的重放及 GPU 校验 |
| [Pass 请求](passes.csv) | 完整请求参数、检查结果及关联 IR |
| [Proof 统计](proofs.csv) | 新写与直接复用的定理和证据 |
| [生成与运行](run.sh) | 实验运行入口 |
| [文件清单](artifacts.json) | 全部已登记文件的类别、用途、路径及 GitHub 链接 |
| [HTML 报告](../../docs/experiments/int4-model/index.html) | 下载后可在浏览器打开 |

## 更新文件关联

在本目录添加经过整理的公开实验文件，然后从仓库根目录运行：

```bash
python3 learn/int4-model/rebuild_index.py
```

脚本按目录和文件类型生成类别与用途。需要更具体的说明时，修改脚本中的 `DETAILS` 条目。把新增文件与更新后的索引、清单和 HTML 一起提交，GitHub 的入口保持在本页。
