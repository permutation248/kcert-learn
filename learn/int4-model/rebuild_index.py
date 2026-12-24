"""Rebuild the experiment's GitHub index, file manifest and standalone HTML report."""

from __future__ import annotations

import csv
import html
import json
from collections import Counter
from pathlib import Path
from urllib.parse import quote

DIRECTORY = Path(__file__).resolve().parent
ROOT = DIRECTORY.parents[1]
REPOSITORY = "permutation248/kcert-learn"
REF = "main"
REPORT = "docs/experiments/int4-model/index.html"

GROUPS = {
    "report": "报告与索引",
    "proof": "Rocq 证明与修订",
    "input": "参考输入与契约",
    "runtime": "生成、搜索与实卡脚本",
    "search": "候选与验证汇总",
    "evidence": "运行证据与编译产物",
}
DETAILS = {
    "REPORT.md": ("report", "实验结论、证明过程、计时与复现"),
    "rebuild_index.py": ("report", "扫描实验文件并更新 GitHub 索引、清单和 HTML"),
    "AdjacentInt4.v": ("proof", "主证明。验证两路位片、32 位表示与旧 half2 定理的组合"),
    "AdjacentDequant.v": ("proof", "组合证明。保持逐列 scale 时的 FP16 反量化等价"),
    "evidence/proof-attempts/01-draft.v": ("proof", "首次生成的证明。Rocq 在第 90 行拒绝"),
    "evidence/proof-attempts/02-explicit-rewrites.v": ("proof", "指出外层右移匹配位置的修订稿"),
    "evidence/proof-attempts/01-to-02.diff": ("proof", "位片证明初稿到修订稿的逐行差异"),
    "evidence/proof-attempts/README.md": ("proof", "两版证明、错误原因与修订统计"),
    "proofs.csv": ("proof", "12 项模型新写证明与 3 项 KCert 直接复用定理"),
    "proof-attempts.csv": ("proof", "证明的编写顺序、执行顺序、结果与日志"),
    "kcert_int4_case.py": ("runtime", "生成顺序打包的 GEMV、反量化参考与数值用例"),
    "packet_a.py": ("runtime", "把同一显式位重排移入 GEMV 的标量解码"),
    "packet_b.py": ("runtime", "在独立反量化 MLIR 中生成显式重排"),
    "probe_a.py": ("runtime", "提交 GEMV 调度、记录拒绝、重放并编译"),
    "probe_b.py": ("runtime", "反量化旧规则对照、重放、解释执行与实卡检查"),
    "native_a.py": ("runtime", "在 A100 上逐位验算 GEMV 并记录 CUDA Event 计时"),
    "run.sh": ("runtime", "实验入口。配置工具并分阶段运行"),
    "inputs/cases.json": ("input", "反例、确定性测试输入、边界与结果摘要"),
    "inputs/gemv/source.mlir": ("input", "4096 × 4096 顺序 INT4 GEMV 参考 IR"),
    "inputs/dequant/source.mlir": ("input", "256 × 8 顺序 INT4 独立反量化参考 IR"),
    "inputs/controls/dequant/source.mlir": ("input", "旧间距布局的反量化对照 IR"),
    "candidates.csv": ("search", "全部 14 个调度提案、重放状态与实卡结果"),
    "passes.csv": ("search", "66 个实际 Pass 请求与前后 IR、诊断、差异和重放"),
}
PHASES = {
    "a": "GEMV 旧库对照",
    "a-gpu": "GEMV 基线实卡",
    "a-packet": "GEMV 显式重排移植",
    "a-packet-gpu": "GEMV 移植实卡",
    "b": "反量化旧库对照",
    "b-packet": "反量化显式重排",
    "b-grouped": "反量化 GPU 映射后复核",
    "b-packet-grouped": "显式重排 GPU 映射后复核",
    "proof-01": "Rocq 位片修订稿",
    "proof-draft01": "Rocq 位片初稿",
    "proof-dequant": "Rocq FP16 组合证明",
    "environment": "A100 与编译工具环境",
}
TEXT = {".csv", ".diff", ".json", ".log", ".md", ".mlir", ".ptx", ".py", ".sh", ".txt", ".v"}
TYPE = {".csv": "结构化记录", ".diff": "差异", ".json": "检查或重放数据", ".log": "执行日志",
        ".md": "说明", ".mlir": "编译 IR", ".ptx": "目标 PTX", ".py": "Python 源码",
        ".sh": "运行脚本", ".txt": "文本记录", ".v": "Rocq 源码"}
GENERATED = {"README.md", "artifacts.json"}


def github(path: str) -> str:
    return f"https://github.com/{REPOSITORY}/blob/{REF}/{quote(path, safe='/')}"


def describe(relative: Path) -> tuple[str, str]:
    if relative.as_posix() in DETAILS:
        return DETAILS[relative.as_posix()]
    if relative.parts[0] == "inputs":
        return "input", f"参考输入 · {TYPE[relative.suffix]}"
    if relative.parts[:2] == ("evidence", "proof-attempts") or relative.suffix == ".v":
        return "proof", f"证明与修订 · {TYPE[relative.suffix]}"
    if relative.parts[0] == "evidence":
        phase = PHASES.get(relative.parts[2], "实验") if len(relative.parts) > 2 else "实验"
        if relative.name == "recipe.json":
            return "evidence", f"{phase} · 优化重放记录"
        return "evidence", f"{phase} · {TYPE[relative.suffix]}"
    if relative.suffix in {".py", ".sh"}:
        return "runtime", TYPE[relative.suffix]
    return "report", TYPE[relative.suffix]


def entry(path: str, section: str, purpose: str) -> dict[str, str]:
    return {"path": path, "section": section, "category": GROUPS[section],
            "purpose": purpose, "github_url": github(path)}


def entries() -> list[dict[str, str]]:
    records = []
    for path in sorted(DIRECTORY.rglob("*")):
        relative = path.relative_to(DIRECTORY)
        if (not path.is_file() or path.is_symlink() or path.suffix not in TEXT
                or relative.as_posix() in GENERATED or any(p.startswith(".") for p in relative.parts)):
            continue
        section, description = describe(relative)
        records.append(entry(path.relative_to(ROOT).as_posix(), section, description))
    records.extend((entry(REPORT, "report", "可独立打开的 HTML 报告和文件查询"),
                    entry("learn/int4-model/README.md", "report", "GitHub 可读的实验入口"),
                    entry("learn/int4-model/artifacts.json", "report", "文件、用途和 GitHub 链接清单")))
    return sorted(records, key=lambda record: (list(GROUPS).index(record["section"]), record["path"]))


def stats() -> dict[str, int]:
    def read(name):
        with (DIRECTORY / name).open(newline="", encoding="utf-8") as stream:
            return list(csv.DictReader(stream))

    attempts = read("passes.csv")
    accepted = sum(row["accepted"] == "True" for row in attempts)
    proofs = Counter(row["kind"] for row in read("proofs.csv"))
    return dict(candidates=len(read("candidates.csv")), passes=len(attempts), accepted=accepted,
                rejected=len(attempts)-accepted, new=proofs["new"], reused=proofs["reused"])


def build_readme(data: dict[str, int]) -> str:
    rows = [
        ("完整实验报告", "REPORT.md", "研究问题、实验结果、限制和复现"),
        ("主证明", "AdjacentInt4.v", "位片等式、32 位范围、已有 half2 定理"),
        ("反量化定理", "AdjacentDequant.v", "沿用原 scale 的两路 FP16 结果"),
        ("证明初稿与修订", "evidence/proof-attempts/README.md", "失败位置、失败日志与改动"),
        ("候选和实卡汇总", "candidates.csv", "每个候选的重放及 GPU 校验"),
        ("Pass 请求", "passes.csv", "完整请求参数、检查结果及关联 IR"),
        ("Proof 统计", "proofs.csv", "新写与直接复用的定理和证据"),
        ("生成与运行", "run.sh", "实验运行入口"),
        ("文件清单", "artifacts.json", "全部已登记文件的类别、用途、路径及 GitHub 链接"),
        ("HTML 报告", "../../" + REPORT, "下载后可在浏览器打开"),
    ]
    table = "\n".join(f"| [{title}]({target}) | {why} |" for title, target, why in rows)
    return f"""# 顺序 INT4 证明复用实验

当前 Codex 会话生成了顺序 INT4 反量化和 GEMV 的候选。显式位重排通过 Rocq 验证，在 A100 上分别通过 7 组与 11 组校验。

本轮记录 **{data['candidates']} 个候选、{data['passes']} 次 Pass 请求**，其中 {data['accepted']} 次通过、{data['rejected']} 次拒绝。模型新写 {data['new']} 项证明，直接复用 {data['reused']} 项 KCert 定理。自动融合为 `add.rn.f16x2` 的新 Pass 仍待接入。

| 文件 | 对应内容 |
|---|---|
{table}

## 更新文件关联

在本目录添加经过整理的公开实验文件，然后从仓库根目录运行：

```bash
python3 learn/int4-model/rebuild_index.py
```

脚本按目录和文件类型生成类别与用途。需要更具体的说明时，修改脚本中的 `DETAILS` 条目。把新增文件与更新后的索引、清单和 HTML 一起提交，GitHub 的入口保持在本页。
"""


def build_html(records: list[dict[str, str]], data: dict[str, int]) -> str:
    escape = html.escape
    rows = []
    for record in records:
        display = record["path"].removeprefix("learn/int4-model/")
        rows.append(
            f'<tr data-group="{escape(record["section"])}"><td>{escape(record["category"])}</td>'
            f'<td><a href="{escape(record["github_url"])}">{escape(display)}</a></td>'
            f'<td>{escape(record["purpose"])}</td></tr>'
        )
    options = "".join(f'<option value="{key}">{name}</option>' for key, name in GROUPS.items())
    return f'''<!doctype html>
<html lang="zh-CN">
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>KCert 顺序 INT4 实验与文件索引</title>
<style>
*{{box-sizing:border-box}}body{{margin:0;background:#f1f5f1;color:#182c30;font:16px/1.65 system-ui,sans-serif}}
header{{background:#153332;color:#f4fcf4;padding:34px 20px;border-bottom:5px solid #acda85}}
main,.wrap{{width:min(1120px,calc(100% - 40px));margin:auto}}header h1{{font-size:clamp(1.7rem,4vw,3rem);margin:0;line-height:1.15}}
header a{{color:#cff5ab}}header p{{max-width:62ch;margin:12px 0}}a{{color:#155b3e;text-underline-offset:3px}}
section{{margin:25px 0}}h2{{margin:0 0 10px;line-height:1.3}}.grid{{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:12px}}
article,.metrics{{background:white;border:1px solid #d6e0d9;padding:14px;border-radius:10px}}article h3{{font-size:1.04rem;margin:0 0 5px}}
article p{{margin:0 0 10px}}.metrics{{margin-top:16px;display:flex;gap:22px;flex-wrap:wrap}}.metrics b{{font-size:1.4rem;color:#235943}}
label{{font-size:.86rem;color:#375456}}input,select{{font:inherit;padding:6px 8px;border:1px solid #aebfb6;border-radius:6px;background:#fff}}
.filters{{display:flex;gap:10px;align-items:center;flex-wrap:wrap;margin:10px 0}}.table{{overflow:auto;border:1px solid #d6e0d9;border-radius:8px}}
table{{width:100%;border-collapse:collapse;background:white;font-size:.9rem;text-align:left}}th,td{{padding:7px 10px;vertical-align:top;border-bottom:1px solid #e5eee8}}
th{{background:#e6efe8;white-space:nowrap}}td:nth-child(1){{white-space:nowrap}}td:nth-child(2){{overflow-wrap:anywhere}}[hidden]{{display:none}}
code{{background:#e7eee8;padding:0 .25em;border-radius:4px}}@media(max-width:700px){{.grid{{grid-template-columns:1fr}}main,.wrap{{width:calc(100% - 24px)}}}}
</style>
<header><div class="wrap">
<h1>KCert 顺序 INT4 实验</h1>
<p>从模型生成 MLIR 和位片证明，到 KCert 重放和 A100 逐位校验。每条文件记录均标注用途并链接到 GitHub。</p>
<a href="{github('learn/int4-model/README.md')}">GitHub 实验入口</a> · <a href="{github('learn/int4-model/REPORT.md')}">完整实验报告</a>
</div></header>
<main>
<div class="metrics"><span><b>{data["candidates"]}</b> 个候选</span><span><b>{data["passes"]}</b> 次请求</span>
<span><b>{data["accepted"]}</b> 通过 · <b>{data["rejected"]}</b> 拒绝</span><span><b>{data["new"]}</b> 项新证明 · 复用 <b>{data["reused"]}</b> 项</span></div>
<section><h2>按结果找对应文件</h2><div class="grid">
<article><h3>Rocq 证明</h3><p>初稿未统一两种移位表达式。明确指定外层右移后，位片定理和保持 scale 的组合证明通过。</p>
<a href="{github('learn/int4-model/proof-attempts.csv')}">三次 Rocq 运行</a> · <a href="{github('learn/int4-model/proofs.csv')}">定理清单</a></article>
<article><h3>A100 校验</h3><p>256 × 8 反量化通过 7 组，4096 × 4096 GEMV 通过 11 组。两者逐位核对输出与哨兵。</p>
<a href="{github('learn/int4-model/candidates.csv')}">候选和实卡结果</a></article>
<article><h3>编译检查</h3><p>显式位重排已在两个算子中跑通。编译器自动识别并融合为 <code>add.rn.f16x2</code> 的新 Pass 仍待接入。</p>
<a href="{github('learn/int4-model/passes.csv')}">逐次检查与 IR 对应关系</a></article>
</div></section>
<section><h2>文件索引</h2>
<div class="filters"><label>类别 <select id="group"><option value="">全部</option>{options}</select></label>
<label>文件或用途 <input id="q" type="search" placeholder="例如 AdjacentInt4"></label><span id="count" aria-live="polite">{len(records)} 项</span>
<a href="{github('learn/int4-model/artifacts.json')}">文件清单 JSON</a></div>
<div class="table"><table><thead><tr><th scope="col">类别</th><th scope="col">GitHub 文件</th><th scope="col">对应内容</th></tr></thead>
<tbody>{"".join(rows)}</tbody></table></div></section></main>
<script>
const group = document.getElementById('group');
const q = document.getElementById('q');
const count = document.getElementById('count');
const rows = Array.from(document.querySelectorAll('tbody tr'));
function filter() {{
  const words = q.value.trim().toLowerCase().split(/\s+/).filter(Boolean);
  let visible = 0;
  for (const row of rows) {{
    const searchable = row.textContent.toLowerCase();
    const match = (!group.value || group.value === row.dataset.group) && words.every(word => searchable.includes(word));
    row.hidden = !match;
    if (match) visible++;
  }}
  count.textContent = visible + ' / ' + rows.length + ' 项';
}}
group.addEventListener('change', filter);
q.addEventListener('input', filter);
</script>
</html>
'''


def main() -> None:
    records = entries()
    data = stats()
    destination = ROOT / REPORT
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(build_html(records, data), encoding="utf-8")
    (DIRECTORY / "README.md").write_text(build_readme(data), encoding="utf-8")
    manifest = {"version": 1, "repository": REPOSITORY, "ref": REF, "report": REPORT, "artifacts": records}
    (DIRECTORY / "artifacts.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2)+"\n",
                                             encoding="utf-8")
    print(f"Indexed {len(records)} files.")


if __name__ == "__main__":
    main()
