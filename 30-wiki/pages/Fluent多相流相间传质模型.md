---
type: concept
title: Fluent多相流相间传质模型
question: Fluent 多相流相间传质模型的 Mass 标签如何设置，启用传质时有哪些总体限制？
description: 相间传质的 Mass 标签入口与设置步骤、单相变机制限制，及空化、蒸发-冷凝、组分传质等模型的速查入口。
aliases: ["相间传质模型", "Mass标签多相流"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.2.10
    lines: "#L85655-#L85717"
related: ["[[Fluent相间传质机制选型与适用限制]]", "[[Fluent空化模型参数与默认值速查]]", "[[Fluent蒸发冷凝模型参数速查]]", "[[Fluent组分传质模型与传质系数选项速查]]", "[[Ansys Fluent User's Guide]]", "[[Fluent多相流相间传质替代能量源公式与潜热]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多相流相间传质模型

> 覆盖：《Ansys Fluent User's Guide》（#L85655-#L85717）。页型：P-04 查表页。

## 查询对象与口径
查询对象为 Mass 标签的启用步骤与总体限制；各机制的参数表见链接专页。

## 键值表


### 定义

多相流传质在 Phase Interaction > Heat, Mass, Reactions > **Mass** 标签设置，可选：单向常速率、UDF 指定、群体平衡、空化、蒸发-冷凝、组分传质、沸腾（《Ansys Fluent User's Guide》§26.2.10 `#L85655-#L85667`）。

### Mass 标签设置步骤（`#L85681-#L85717`）

1. 给 Number of Mass Transfer Mechanisms。
2. 每机制指定 From Phase（源相；选空化/蒸发-冷凝/沸腾时须为液相）；若该相为混合物材料且涉及组分输运，再选源相 Species。
3. 指定 To Phase（目标相；选空化/蒸发-冷凝/沸腾时须为蒸汽相；选 species-mass-transfer 时气相必须是 To Phase）；若为混合物材料再选目标相 Species。
4. Mechanism 下拉选机制，点 Apply。
- **重要限制**：一般只用**一个**传质机制。虽允许多个（含同一相对），但不推荐：这些模型是针对单一传质过程建立的，未考虑两种机制间相互作用；需多种物理时可用 user-defined 选项。除 species-mass-transfer 外，若同一传质模型被选给多个机制，则**最近编辑**的机制子模型（参数、选项、常数，不含汽化压力/饱和温度等材料物性）会应用到所有机制（`#L85685`、`#L85707`）。
- 多组分传质机制可选不同子模型（Raoult、Henry 等），但因模型间无相互作用须谨慎（`#L85709`）。传质同时输运动量、能量与湍流；Fluent 假定反应物充分混合（`#L85711`）。含组分输运时必须先在 Species Model 选 Species Transport（`#L85717`）。

## 相关
- [[Fluent相间传质机制选型与适用限制]]
- [[Fluent空化模型参数与默认值速查]]
- [[Fluent蒸发冷凝模型参数速查]]
- [[Fluent组分传质模型与传质系数选项速查]]
- [[Ansys Fluent User's Guide]]
