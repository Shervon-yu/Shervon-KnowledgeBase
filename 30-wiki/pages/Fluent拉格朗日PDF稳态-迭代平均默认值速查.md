---
type: concept
title: Fluent拉格朗日PDF稳态-迭代平均默认值速查
question: Fluent 稳态 Lagrangian PDF 输运的 Iterations in Average 默认是多少，Iteration Increment 应如何设置以压低统计残差？
description: 依据 §19.2.1，稳态 Lagrangian PDF 的 Iterations in Average 默认为 50；取得稳定解后，Iteration Increment 可在 0–1 间设置（建议 0.2），逐步增加所平均的迭代次数以降低统计残差。
aliases: [PDF Iterations in Average default 50, Iteration Increment 0.2, Lagrangian PDF averaging]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L71789-#L72132"
  - book: Ansys Fluent User's Guide
    section: §19.2
    lines: "#L72025-#L72029"
related: ["[[Fluent拉格朗日PDF稳态-收敛判据与后处理]]", "[[Fluent拉格朗日PDF非稳态-不做迭代平均]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent拉格朗日PDF稳态-迭代平均默认值速查

> 覆盖：《Ansys Fluent User's Guide》§19.2（#L71789-#L72132）

## 查询对象与口径

稳态 Lagrangian PDF Transport 后处理统计平均的两个控制量（`#L72025-#L72029`）。

## 键值表

| 控件 | 默认/取值范围 | 手册用法 |
|:--|:--|:--|
| **Iterations in Average** | 默认 **50**（`#L72025`） | 建议一直使用到取得稳定解（`#L72025-#L72027`） |
| **Iteration Increment** | 允许 **0–1**；手册建议 **0.2**（`#L72029`） | 在已经运行若干迭代后，逐步增大被平均的迭代窗口，以压低统计残差（`#L72027-#L72029`） |

## 例外与未定项

- Iteration Increment 的 0.2 是手册建议值而非“默认值”；实际起算窗口与结束条件需结合稳态判据。
- 非稳态 Lagrangian PDF 组分统计不采用迭代平均，见链接页。

## 相关

- [[Fluent拉格朗日PDF稳态-收敛判据与后处理]]：如何使用这些设置判断稳态收敛。
- [[Fluent拉格朗日PDF非稳态-不做迭代平均]]：非稳态下的不同规则。
- [[Ansys Fluent User's Guide]]：原书来源。
