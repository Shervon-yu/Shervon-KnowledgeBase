---
type: concept
title: Fluent网格Morpher-质量门控与中间保存默认值速查
question: Fluent Mesh Morpher/Optimizer 中 Minimum Orthogonal Quality、Save Every 与 Maximum Number Retained 三个键分别对应什么默认值、判据或行为？
description: 依据 §52.2.77：Minimum Orthogonal Quality 取 0–1（0 最差，开启拒绝差质量网格且低于阈值即不求解并进入下一设计）；Save Every 默认 0 不保存中间文件；Maximum Number Retained 超上限后覆盖最早中间 case/data 文件集；Optimizer=none 时质量组不可用，none/workbench 时自动保存不可用。
aliases: [Minimum Orthogonal Quality, Reject Poor Quality Meshes, Save Every, Maximum Number Retained, Mesh Morpher quality]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §52.2（各类对话框参考，整节）
    lines: "#L159681-#L169643"
  - book: Ansys Fluent User's Guide
    section: §52.2.77（Mesh Morpher/Optimizer，质量门控与中间保存）
    lines: "#L164816-#L164918"
related:
  - "[[Fluent网格Morpher-变形参数单位口径]]"
  - "[[Fluent网格质量评价指标]]"
  - "[[Fluent求解模式与分析能力范围]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent网格Morpher-质量门控与中间保存默认值速查

《Ansys Fluent User's Guide》§52.2.77（#L164816-#L164918）给出 Mesh Morpher/Optimizer 中网格质量门控与中间 case/data 自动保存的控件。本页为 **P-04 查表页**：按控件名（键）查取值范围、默认值、判据/行为与可用条件；变形参数单位口径见 [[Fluent网格Morpher-变形参数单位口径]]。

## 查询对象与口径

- 查询键：`Minimum Orthogonal Quality`、`Save Every`、`Maximum Number Retained`（均属 §52.2.77 的 Mesh Morpher/Optimizer）。
- 值：取值范围、默认值、判据或触发行为、控件可用条件。
- 口径：质量门控用于**拒绝差质量候选网格**，不改变网格质量本身；中间保存默认不写盘，设为按设计迭代次数间隔保存；正交质量指标本身的定义不在本页。

## 键值表

| 控件（键） | 对应值 / 默认 / 判据 / 行为 | 约束或例外 | 出处 |
|:---|:---|:---|:---|
| **Minimum Orthogonal Quality** | 取值 **0–1**，**0 表示最差**；启用 `Reject Poor Quality Meshes` 后，若任意单元的正交质量低于该值，该网格不计算求解，Fluent 进入下一个设计 | 该质量门控在 Optimizer 选 `none` 时不可用 | §52.2.77 #L164890-#L164900 |
| **Save Every**（中间 case/data 自动保存间隔） | 默认 **0**，表示**不保存中间文件**；可设为按设计迭代次数保存 | 自动保存组在 Optimizer 选 `none` 或 `workbench` 时不可用 | §52.2.77 #L164904-#L164912 |
| **Maximum Number Retained** | 允许保留的中间 case/data 文件集上限；超过上限后，Fluent 开始**覆盖最早已有的中间文件集** | 仅在 Save Every 产生中间文件时才有覆盖对象 | §52.2.77 #L164914-#L164916 |

## 未定项与边界

- 本页只收这三个控件；变形参数范围、`translations`/`radial motions` 用米与 `rotations` 用度的单位口径见 [[Fluent网格Morpher-变形参数单位口径]]。
- 最低正交质量阈值用于**拒绝差质量候选网格**，不改变网格质量本身；该组在 Optimizer 选 `none` 时不可用（#L164890-#L164900）。正交质量指标的定义与评价见 [[Fluent网格质量评价指标]]。
- 中间文件默认不写盘（Save Every 默认 0）；自动保存组在 Optimizer 选 `none` 或 `workbench` 时不可用（#L164904-#L164912）。
- 手册此段未展开被覆盖文件的命名、保留集合的精确计数单位与优化器算法，本页不推断。

## 相关

- [[Fluent网格Morpher-变形参数单位口径]]：平移/径向位移用米、旋转角用度且不受 case 单位制影响。
- [[Fluent网格质量评价指标]]：正交质量等网格质量指标的定义与判读。
- [[Fluent求解模式与分析能力范围]]：求解前网格与模型适用性总览。
- [[Ansys Fluent User's Guide]]
