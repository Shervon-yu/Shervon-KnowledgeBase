---
type: concept
title: Fluent多孔介质非平衡热模型设置流程
question: 如何在 Fluent 多孔区启用非平衡热（dual cell）模型，重叠固体区、Afs 与 hfs 怎么设，有哪些不兼容与后处理禁忌？
description: 非平衡热在 Fluid 对话框 Thermal Model 选 Non-Equilibrium，启用与多孔流体区空间重叠的第二固体 cell zone（可自动创建或用 copy-movecell-zone 复制），定义界面面积密度 Afs 与换热系数 hfs；须先保存 Porous Zone 设置，不得同时选流固重叠区，密度基/辐射/多相/网格几何变化场景不支持。
aliases: [Fluent非平衡热模型, Fluent双cell多孔传热, Fluent non-equilibrium thermal model, dual cell porous]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §7.2.3.8.14
    lines: "#L42454-#L42512"
related: ["[[Fluent多孔介质用户输入设置流程]]", "[[Fluent多孔幂律孔隙率与相对粘度输入速查]]", "[[Fluent多孔介质能量方程与有效导热系数]]", "[[Ansys Fluent User's Guide]]", "[[Fluent多孔介质后处理变量与口径速查]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent多孔介质非平衡热模型设置流程

> 覆盖：《Ansys Fluent User's Guide》§7.2.3.8.14（#L42454-#L42512）。页型：P-02 操作流程页。

## 目标与前提

模拟多孔固体与流体间存在局部温差的情形（尾气后处理 light-off、燃料电池、催化转换器示例），采用 dual cell 法：第二固体 cell zone 与多孔流体 zone 空间重叠，同时求解、仅通过传热耦合（《Ansys Fluent User's Guide》§7.2.3.8.14.2 #L42472-#L42474）。传热建模不适用于无粘流（#L42456）。前提：已按 [[Fluent多孔介质用户输入设置流程]] 完成步骤 1–7（#L42482）。

## 有序步骤

| 步 | 操作 | 说明/注意 | 出处 |
|:---:|:---|:---|:---|
| 1 | 先完成步骤 1–7，点 Fluid 对话框 OK 保存 Porous Zone 设置 | 不保存则启用非平衡热时设置被重置为默认值 | #L42482 |
| 2 | 重开 Fluid 对话框→Porous Zone 标签阻力输入下方 Heat Transfer Settings→Thermal Model 选 Non-Equilibrium | 启用 dual cell 并显示相关输入；启辐射和/或多相模型时该按钮不可用 | #L42482-#L42486 |
| 3 | 若无与多孔流体区重合的 solid zone，用弹出的 Question 对话框自动创建重叠 solid zone | 新 solid cell zone 名显示于 Fluid 对话框 Solid Zone 文本框；也可事先手动用 TUI `mesh/modify-zones/copy-movecell-zone` 复制 cell zone，或读入已含两个 cell zone 的网格；重复区须定义为 solid，两区网格细化程度相近（流/固 cell 质心一对一映射） | #L42474、#L42482 |
| 4 | 定义 $A_{fs}$（Interfacial Area Density 界面面积密度）与 $h_{fs}$（Heat Transfer Coefficient 换热系数） | 各可设 Constant、New Input Parameter... 或 UDF（须 DEFINE_PROFILE 宏） | #L42492-#L42496 |
| 5 | 验证并设重叠固体区：Cell Zone Conditions 的 Zone 列表双击 Solid Zone 文本框所示 zone→Solid 对话框→Material Name 选合适材料 | Edit... 可查改材料属性；固体 Thermal Conductivity 可用 UDF（DEFINE_PROPERTY 宏）定义各向异性 | #L42498 |
| 6 | 初始化并计算；瞬态低孔隙率（典型 <0.2）时增大 Solid Time Step Size | 建议值约 1 s 或 Automatic，有助稳定与收敛 | #L42500-#L42502 |

## 完成判据与注意

- 不兼容与不支持：Note 非平衡热模型与密度基求解器不兼容（#L42470）；Important 对发生（或邻接发生）几何/网格变化的 zone 不支持：dynamic mesh、hanging node adaption、mesh morpher/optimizer、FSI 应用（#L42476-#L42478）；辐射和/或多相模型启用时不可用（#L42486）。
- 后处理重叠区禁忌：建 iso-surface 时 From Zones 列表不得同时选多孔流体区与重叠固体区（不选则全选）；Contours 的 Surfaces 列表不得同时选空间重合的流体区表面与固体区表面（#L42504-#L42508）。
- 后处理变量：可在 Temperature... 类显示 Non-Equilibrium Thermal Model Source，表示流固温差所致能量源项（#L42504）。
- 导热系数报告口径：流体区显示 $\gamma k_f$（$k_f$ 含湍流贡献 $k_t$），重叠固体区显示 $(1-\gamma)k_s$；$\gamma$ 孔隙率（#L42510）。
- 图7.24 为 GUI 截图，不引。

## 相关

- [[Fluent多孔介质用户输入设置流程]]
- [[Fluent多孔幂律孔隙率与相对粘度输入速查]]
- [[Fluent多孔介质能量方程与有效导热系数]]
- [[Fluent多孔介质毛细压力模型选型与设置流程]]
- [[Ansys Fluent User's Guide]]
