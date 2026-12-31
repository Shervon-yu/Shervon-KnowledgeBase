---
type: concept
title: Fluent组分传质模型与传质系数选项速查
question: Fluent 组分传质模型的启用条件、相平衡选项与传质系数关联式有哪些？
description: 组分传质（仅 Mixture/Eulerian）前提、Raoult/Henry/Equilibrium Ratio、Per Phase/Overall 与 Sherwood/Ranz-Marshall/Hughmark/Higbie 等系数模型及适用 Re/Sc 范围。
aliases: ["组分传质", "Sherwood数", "传质系数模型"]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §26.2.10.2.6
    lines: "#L86025-#L86125"
related: ["[[Fluent相间传质机制选型与适用限制]]", "[[Fluent多相流相间传质模型]]", "[[Fluent多相流浮力可压与相间反应设置]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent组分传质模型与传质系数选项速查

> 覆盖：《Ansys Fluent User's Guide》（#L86025-#L86125）。页型：P-04 查表页。

## 查询对象与口径
查询键为组分传质的方向、相平衡模型、系数作用域与经验关联式。

## 键值表


### 组分传质机制（§26.2.10.2.6，`#L86025-#L86125`）

**适用条件**：仅 Mixture 或 Eulerian；两相都是至少含两组分的混合物且至少一种组分同时存在于两相；两混合物相接触并由界面分隔；只能同种组分跨相传递（如水液-水汽）；气混合物恒为 To Phase、液混合物为 From Phase；参与传质的组分质量分数须由输运方程直接求解。多个相对选该机制时共用同一套设置（`#L86027-#L86043`）。

**相平衡子模型**（Model Options）：
- **Raoult's Law**：液相可视为理想液体混合物的气液情形；需给饱和压力（常数/多项式/分段/user-defined DEFINE_PROPERTY/RGP 表）（`#L86055-#L86061`）。
- **Henry's Law**：气体组分溶入液体混合物；需指定 Molar Fraction 或 Molar Concentration 方法：常数、van't Hoff（给参考 Henry 常数 $K_H^0$（式 14.658）与温度依赖 $\Delta_{soln}H/R$）或 DEFINE_MASS_TRANSFER 的 UDF（`#L86063-#L86065`）。
- **Equilibrium Ratio**：平衡比用常数或 UDF（Molar Fraction/Molar Concentration/Mass Fraction）（`#L86067-#L86069`）。

**相间传质系数**：按 Per Phase（$k_p$、$k_q$，式 14.647）或 Overall（$k_{pq}$ 常数或 UDF；仅在两相系数未知时推荐）（`#L86071-#L86123`）。Per Phase 模型：constant；sherwood-number（由式 14.661 算系数）；ranz-marshall（边界层理论，适用 $0\le Re_q<200$、$0\le Sc_q<250$）；hughmark（向更大 $Re_q$ 扩展 Ranz-Marshall）；higbie（气液传质如搅拌槽中氧溶解；仅湍流；主相应为液相；主相必须选 higbie，次相任意）；zero-resistance（界面到主体传质极快，界面浓度=主体浓度）；user-defined（DEFINE_MASS_TRANSFER）（`#L86075-#L86113`）。连续相与近球形分散相之间的常用搭配：连续相 ranz-marshall 或 hughmark，分散相 zero-resistance（适用于液滴蒸发或气泡吸收/溶解；分散相侧阻力显著时改用其他关联式）（`#L86115-#L86121`）。

## 相关
- [[Fluent相间传质机制选型与适用限制]]
- [[Fluent多相流相间传质模型]]
- [[Fluent多相流浮力可压与相间反应设置]]
- [[Ansys Fluent User's Guide]]
