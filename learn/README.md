# 跑通 KCert 的三个最小样例

KCert 是一套编译和验证 GPU 内核的工具。运行下面的脚本后，终端会打印检查结果，生成文件，然后退出。三个样例都在 CPU 上完成，无需申请 GPU。

顺序 INT4 的模型生成、Rocq 修订和 A100 实卡验证记录见 [INT4 证明复用实验与文件索引](int4-model/README.md)。

## 已有实验环境

在 VS Code 的远程终端进入项目根目录。若原来的工具都安装在这里的 `temp/` 下，脚本会自动找到它们，无需手动激活虚拟环境。第一次建议先跑向量加法。

```bash
bash learn/run.sh replay
cat outputs/learn/vector-add/recipe.json
```

看到 `PASS  Session.replay produced identical MLIR`，说明按记录重新执行两步变换，得到了逐字节相同的 MLIR。要一次跑完三项并查看本次结果，执行

```bash
bash learn/run.sh
grep '^PASS' outputs/learn/logs/*.log
```

运行全部测试时，任何一步失败都会中止并返回非零状态。单项重跑只更新对应的日志和产物。原环境中的 `bash temp/run.sh` 也可继续使用，它的结果在 `temp/logs/` 和 `temp/artifacts/`。GitHub 仓库只包含 `learn/` 入口及源码。

## 各项看什么

| 单独运行 | 验证内容 | 建议打开的文件，均在 `outputs/learn/` 下 |
| --- | --- | --- |
| `bash learn/run.sh replay` | 向量加法做并行化和 4 路向量化，重放两步优化 | `vector-add/source.mlir`、`vector-add/recipe.json`、`vector-add/optimized.mlir` |
| `bash learn/run.sh proof` | 用 Rocq 重新编译两个证明文件，检查卷积恒等式及其依赖 | `logs/proof.log`、`rocq/` |
| `bash learn/run.sh compile` | 整数自增先拒绝不适用的变换，再重放三步优化，检查 n 从 0 到 4 的结果并离线编译 | `increment/00-original.mlir` 到 `04-vector.mlir`、`increment/build/cubins/increment.cubin`、`logs/compile.log` |

### 1. 对照向量加法的输入与输出

打开 [vector_add.py](vector_add.py)，找到 `s.lower` 的两次调用。第一步把循环映射到线程，第二步把向量宽度设为 4。重放记录里的 `steps` 对应这两次调用。运行后可以直接找出变换前后的关键指令。

```bash
grep -n 'scf.for' outputs/learn/vector-add/source.mlir
grep -nE 'gpu.thread_id|vector.load' outputs/learn/vector-add/optimized.mlir
```

也可以在 VS Code 中右键 `source.mlir` 选择「选择以进行比较」，再右键 `optimized.mlir` 选择「与已选项目进行比较」。

### 2. 看一个证明依赖了什么

[CheckCollapse.v](CheckCollapse.v) 读取 [DepthCollapse.v](../src/forms/collapse_conv_transpose_mean/DepthCollapse.v) 中的定理，使用 [PolicySums.v](../src/spec/numerics/PolicySums.v) 的有限求和工具。`ct_collapse_mean` 在输出深度与核深度为正等前提下，把三维转置卷积的深度均值写成二维卷积结果经缩放再加偏置的形式。日志中的 `Axioms:` 是 `Print Assumptions` 列出的依赖，检查是否成功看末尾的 `PASS`。这里验证的是实数恒等式，范围不包括浮点误差和整套编译器证明。

### 3. 看三步变换和离线编译

[quickstart.py](../docs/examples/quickstart.py) 依次执行加法交换、并行化和向量化。按文件名前缀打开 `00` 到 `04` 的 MLIR，观察每一步的变化。[compile_offline.py](compile_offline.py) 检查生成的 CUBIN。日志中的 `sm=80` 表示目标架构是 A100 对应的架构，`"native": false` 表示没有启动 GPU 内核。

## 新克隆的 Linux 环境

仓库不含虚拟环境、编译器二进制、缓存和运行日志。在同一台机器的新副本中，可以复用原环境，指定指向原 `temp/` 的路径，例如

```bash
KCERT_ENV_DIR="$HOME/projects/kcert/temp" bash learn/run.sh
```

全新机器可按需准备工具。脚本优先使用指定环境或仓库中的 `temp/venv` 和 `temp/deps`，也支持直接使用已激活的环境。

- **向量加法**用 KCert 0.1.0 的 Python wheel 和随包提供的 `source_core`。先按[安装说明](../docs/get-started/installation.md)安装 LLVM/MLIR 22，并确保 `mlir-opt` 或 `mlir-opt-22` 在 PATH 中。下面以 Linux x86_64、glibc 2.35+、Python 3.12 为例。
- **证明**单独需要 Rocq 9.1.1 和 Stdlib 9.1.0，激活对应环境后确认 `rocq --version` 可用。
- **离线编译**使用仓库的 Python 源码及 wheel 中的检查器，另需带 NVPTX 支持的 LLVM 22（`llc`）、`ptxas` 和 `cuobjdump`。脚本也会检查下列 NVIDIA 包的工具目录。

```bash
python3.12 -m venv temp/venv
temp/venv/bin/python -m pip install numpy==1.26.4 nvidia-cuda-nvcc-cu12==12.3.107 nvidia-cuda-cuobjdump==13.5.76 \
  https://github.com/UT-InfraAI/kcert/releases/download/v0.1.0/kcert-0.1.0-py3-none-manylinux_2_35_x86_64.whl
bash learn/run.sh replay
```

本学习版基于 [UT-InfraAI/kcert 的 8935144 版本](https://github.com/UT-InfraAI/kcert/commit/89351446411da14597089d69f3b47d69e562fedc01650bfaaa1c7e92f775e074)，保留[上游许可证](../LICENSE)。本仓库使用 SHA-1，上游使用 SHA-256，提交标识不同。
