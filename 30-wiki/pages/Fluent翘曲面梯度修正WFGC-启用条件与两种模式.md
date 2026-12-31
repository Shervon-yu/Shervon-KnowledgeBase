---
type: concept
title: Fluent翘曲面梯度修正WFGC-启用条件与两种模式
question: Fluent 的翘曲面梯度修正（WFGC）改善哪些梯度方法、何时默认启用，fast mode 与 memory saving mode 的代价各是什么，对左手面单元有效吗？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.21.6，WFGC 针对非平面面（多面体、六面体、混合网格等）改善 cell-based、node-based、least-squares-based 梯度精度；推荐 3D 多面体/六面体/混合网格及相邻单元体积差大的网格；读入含多面体网格时默认启用；
aliases: [WFGC, warped-face gradient correction, 翘曲面梯度修正, 梯度修正]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.21.6
    lines: "#L108028-#L108045"
related: ["[[Fluent劣质网格数值处理-默认启用与修正阶次选型]]", "[[Fluent能量方程数值噪声滤波-默认关闭与启用时机]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent翘曲面梯度修正WFGC-启用条件与两种模式

## 单点断言

翘曲面梯度修正（WFGC）改善所有梯度方法（cell based、node based、least squares based）的梯度精度，默认在读入**含多面体单元的网格**时启用（若向不含多面体的网格追加含多面体网格，需在 Solution Methods 任务页手动启用）；WFGC 不修正左手面单元——含左手面的网格必须用 poor mesh numerics 才能稳定求解（§36.21.6，`#L108030`、`#L108044`）。

## 依据

- **为何需要**：多面体、六面体及混合网格的单元面可能不完美平面，影响基于 Green-Gauss 曲面积分的整体精度；相邻单元体积差异大（如带 hanging node 界面的六面体网格）的数值困难也可用 WFGC（`#L108030-#L108034`）。
- **针对的误差源**：极高长宽比、边界层内非平面面、以及形式单元质心落在控制体之外的高度变形单元所导致的梯度精度退化（`#L108036`）。
- **推荐场景**：3D 的多面体、六面体及混合（六面体+多面体）网格（`#L108030`）；以及相邻单元体积差大的网格（`#L108034`）。

## 两种模式对照

| 模式 | 计算时间 | 内存 | 切换方式 |
|---|---|---|---|
| Fast mode | 静态网格上不增加梯度计算时间（例外：Green-Gauss Node Based 梯度 + 湍流模型）（`#L108038`） | 基础流动求解约 +22% 内存，且模型增多（湍流、组分、辐射等）不改变这部分开销（`#L108038`） | 在 Solution Methods 任务页启用 WFGC 即 fast mode（`#L108042`） |
| Memory saving mode | 会拖慢静态与动态网格的迭代执行时间（`#L108038`） | 不增加内存消耗（`#L108038`） | TUI `solve/set/warped-face-gradient-correction/enable?`，在 "use fast mode?" 提示答 no（`#L108042`） |

## 判据 / 操作

1. 读入含多面体网格后检查 Solution Methods 的 WFGC 是否已启用（追加网格情形需手动勾选）（`#L108030`）。
2. 内存充足、追求速度 → 用 GUI 启用（fast mode）；内存紧张 → TUI 切 memory saving mode（`#L108038-#L108042`）。
3. 若网格含左手面 → WFGC 无效，改用 poor mesh numerics（§36.21.5，`#L108044`）。
4. 若网格除左手面外仅质量低，可用 WFGC 并关闭 poor mesh numerics 维持二阶精度（§36.21.5 Note，`#L107914`）。

## 适用范围与边界

- 提升的是 cell based、node based、least squares based 三类梯度方法（`#L108030`）。
- 不修正左手面单元（`#L108044`）。
- 遗留说明：原文未给质量阈值的具体关闭条件，是否启用取决于网格类型与内存预算。

## 相关

- [[Fluent劣质网格数值处理-默认启用与修正阶次选型]]
- [[Fluent能量方程数值噪声滤波-默认关闭与启用时机]]
- [[Fluent网格质量评价指标]]
