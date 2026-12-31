---
type: concept
title: Fluent线性网格阵列-自定义图案脚本规则速查
question: Fluent 水密工作流 Add Linear Mesh Pattern 的自定义脚本中 number-of-operations、name1、namerule、type、copies 等键各是什么意思，Singular 与 Dual 规则有何不同？
description: 依据 Fluent 2024 R2 用户指南 §3.23.1，按脚本键名汇总其默认值/含义及 Singular、Dual 两类命名规则，并列出 regular、explicit、flip、type single/dual、copies 等值的行为与行序约束。
aliases: [custom pattern script, Singular Pattern, Dual Pattern, pattern name rule, 自定义图案脚本]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.23.1
    lines: "#L14342-#L14507"
related: ["[[Fluent水密工作流-线性网格阵列创建流程]]", "[[Fluent水密工作流-任务限制速查]]", "[[Fluent水密工作流-几何描述与共享拓扑应用流程]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent线性网格阵列-自定义图案脚本规则速查

> 覆盖：《Ansys Fluent User's Guide》§3.23.1 Creating Custom Patterns Using Scripts（#L14342-#L14507；含 §3.23.1.1 示例）

## 查询对象与口径

查询对象为 Add Linear Mesh Pattern 任务中 Use Custom Pattern? 输入的脚本键名与规则值；口径为 Fluent 2024 R2 用户指南文字说明。**未定项**：原书语法模板的代码片段在 OCR 抽取中缺失（#L14360 仅出现 where 与参数释义），因此本页只列文字可确认的键名/默认值/行为，不提供未经核实的完整语法行。

## 两类命名约定

| 名称 | 适用对象形态 | 规则与命名行为 |
|:---|:---|:---|
| Singular Pattern | 单一命名约定应用于全部对象；对象名形如“单词-数字”（如 `Cell1`） | 每次拷贝数字递增并插入前导 0（`Cell01`、`Cell02`、`Cell03`…）；命名规则 namerule 有 regular（默认）与 explicit 两种（#L14348） |
| Dual Pattern | 双命名约定应用于两组对象；对象名形如“单词-数字-单词-数字”（如 `C1P1`、`C1P2`） | 每次拷贝递增第一个数字，如 `C1P1-C1P2`、`C2P1-C2P2`、`C3P1-C3P2`…；namerule 有 regular（默认）与 flip 两种（#L14352） |
| explicit（Singular） | 只创建带指定前缀的单个拷贝 | 把名为 name1 前缀的 zones 复制成 name2 前缀的 zones（例如 `one`→`two`）；只允许顺序复制，name1 自动等于上一 pattern 的 name2；可与 regular 混用，且可在 regular 前有多条 explicit（#L14350、#L14430-#L14434、#L14464-#L14466） |
| flip（Dual） | 每次复制在对象间翻转前缀名 | 常用于拷贝包含 180° 旋转的情形（#L14354） |

## 键值表（键名 → 含义 / 默认值）

| 键名 | 含义与默认值 |
|:---|:---|
| `number-of-operations` | 组成该 pattern 的操作数；必须作为 pattern 定义中第一个给出的数字（#L14362-#L14364、#L14424） |
| `name1` | 第一个名称标识（#L14366） |
| `number1` | 第一个数字标识；默认 1（#L14370-#L14372） |
| `name2` | 第二个名称标识（随上下文）：Singular + explicit 时为拷贝的前缀；Dual 时为前缀中的第二个名称（#L14374-#L14376） |
| `number2` | 第二个数字标识（随上下文）：Singular 时为 number1 的增量；Dual 时为首缀中的第二个数字；默认 1（#L14378-#L14380） |
| `rotationaxis` | 旋转轴，默认 (0 1 0)；例如 `rotationaxis (0 0 1)` 表示拷贝绕 Z 轴旋转（#L14382-#L14384） |
| `rotation-angle` | 旋转角（若有，单位度），默认 0；例如 `rotation-angle 45` 表示每次拷贝旋转 45°（#L14386-#L14388） |
| `translation-vector` | 平移矢量（若有），默认 (0 0 1)；例如 `translation-vector (1 0 0)` 表示沿相对 X 方向平移；当 `pitch 0` 时代替为绝对 X/Y/Z 平移（#L14390-#L14392） |
| `pitch` | 位移因子（若有），默认 0；例如 `pitch 20` 表示相邻拷贝位移 20（#L14394-#L14396） |
| `namerule` | 命名规则变更（若有），默认 regular。Singular 可选 regular 或 explicit；Dual 可选 regular 或 flip（#L14400-#L14406） |
| `type` | pattern 类型（若有），默认 single；`type dual` 表示双命名约定应用于两组对象，single 表示单一命名约定应用于全部对象（#L14412-#L14414） |
| `copies` | 创建的拷贝数；例如 `copies 5` 表示该 pattern 由 5 个拷贝组成（#L14416-#L14418） |

## 行序与组合规则

- 每个 pattern 定义（或拷贝）必须各占独立一行；pattern 定义只需写会变化的键值对；其余 keyname-value 键值对的顺序不重要（#L14424-#L14428）。
- 多数情况下最新一次拷贝用来生成下一次拷贝：可做顺序组合 first→second、second→third、third→fourth…；不能从第一拷贝分叉出 first→third、first→fourth（explicit 与 regular 组合时例外，可在 regular 之前放多条 explicit pattern 命令）（#L14430-#L14434）。
- 一个任务输入文本可一次定义多个 pattern；示例原文称第一个 pattern 有 5 条命令（name1、number1、translation-vector、pitch、copies），第二个 2 条（pitch 与 singular copy），第三个 2 条（rotation-angle 180° 与 3 copies），最后用 `end` 结束（#L14442-#L14450）。
- explicit 示例：原始电池单元含三个子件，第一行复制这些子件把前缀 `first` 换成 `second`，并赋平移与 pitch；第二行基于第一拷贝把 `first` 换成 `third`；第三行再生成 `fourth`；最后得到 4 个顺序拷贝（#L14464-#L14474）。
- explicit+regular 示例：首行把 `s1` 替换为 `s2`，并给平移、旋转、pitch；第二行基于首 pattern 的平移再生成 6 个拷贝，前缀按 2 递增（`s01`→`s03`、`s05`、`s07`…）；总共得到 7 个顺序交替的电池单元集合（#L14488-#L14502）。

## 相关

- [[Fluent水密工作流-线性网格阵列创建流程]]：进入自定义脚本字段的操作流程与其他限制。
- [[Fluent水密工作流-任务限制速查]]：pattern 相关限制。
- [[Fluent水密工作流-几何描述与共享拓扑应用流程]]：阵列后需 Shared Topology 连接。
