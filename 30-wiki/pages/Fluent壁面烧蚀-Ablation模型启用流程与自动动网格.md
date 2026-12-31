---
type: concept
title: Fluent壁面烧蚀-Ablation模型启用流程与自动动网格
question: Fluent 壁面烧蚀（Ablation）模型的启用步骤是什么，开启后 Fluent 会自动做哪些动网格设置，有哪些前提与建议？
description: §17.9：烧蚀模型需额外 license 且仅用于瞬态；启用 Ablation Dynamic Mesh Coupling 后 Wall 出现 Ablation 页，Vielle 或 Surface Reaction 需相应 Species 反应设置；Apply 自动开 Dynamic Mesh、Smoothing/Remeshing 并建动网格区。
aliases: [Ablation, 烧蚀, Vielle's Model, Surface Reaction, Ablation Dynamic Mesh Coupling]
domain: 计算流体力学
status: stable
confidence: high
sources:
- book: Ansys Fluent User's Guide
  section: §17.9 The Ablation Condition at Wall Boundaries
  lines: "#L68511-#L68612"
related: ["[[Ansys Fluent User's Guide]]", "[[Fluent动网格光顺-弹簧与线弹性及RBF选型]]", "[[Fluent部分催化壁-空气混合物前提与重组系数选项]]", "[[Fluent稀薄气体温度跳跃-自动启用与壁面限制]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent壁面烧蚀-Ablation模型启用流程与自动动网格

## 模型范围与许可证

- 烧蚀模型用于超声速/高超声速飞行器热防护系统（TPS）的烧蚀材料：表面反应带走大量热并保持壁温低于熔点，同时考虑表面反应、传热传质以及几何变化引起的动网格运动（§17.9 #L68513）。
- 启用烧蚀模型需要**额外 feature license**（#L68515-#L68517）。
- 手册列出两种烧蚀模型：**Vielle's model**（经验式，退缩速率由绝对压力与 A、n 参数给出，Eq.17.11；若考虑质量/热量传递，以烧蚀材料密度和组分质量分数计算各组分注入质量通量，Eq.17.12）与 **Surface Reaction model**（由表面蚀刻速率与烧蚀材料密度给出退缩速率，Eq.17.13）（#L68519-#L68545）。
- 烧蚀模型**仅适用于瞬态模拟**；模型算出的表面退缩速率用于确定网格运动速度（#L68543-#L68545）。

## 启用与设置步骤

1. `Setup → Models → Ablation Edit...`：在 **Ablation Dynamic Mesh Coupling** 对话框勾选 **Ablation Dynamic Mesh Coupling**（#L68549-#L68561）。启用后 Wall 对话框出现 **Ablation** 页。
2. 若要考虑壁面表面反应：在 Species Model 启用 **Species Transport** 与 **Wall Surface**；对使用烧蚀表面反应条件的每个 wall，在 Wall 对话框 **Species** 页启用 **Reaction**（#L68565-#L68571）。若烧蚀位于流体-固体耦合壁，**Reaction 必须在流体侧开启**（#L68571）。
3. 在 Wall 对话框 **Ablation** 页为每个壁面从 **Ablation Model** 下拉选择模型；若为流体-固体耦合壁，**Ablation Model 必须在流体侧选择**（#L68573）：

| 模型 | 必填项与可选质量/热传递 |
|---|---|
| none（默认） | 该壁面不是烧蚀表面（#L68575） |
| Vielle's model | 输入 **Parameter A**、**Parameter n**；若考虑烧蚀质量/热传递，启用 **Species Flux** 并指定 **Ablative Material Density** 与 **Species Mass Fraction**，Fluent 按 Eq.17.12 计算各组分注入质量通量（#L68577-#L68589） |
| Surface Reaction | 输入 **Ablative Material Density**；仅当 Species Model 启用 Wall Surface 且在 Wall 对话框 Species 页启用 Reaction 时可用（#L68591-#L68595） |

## 点击 Apply 后自动发生的更改

当选择 Vielle's model 或 Surface Reaction 并点击 Wall 对话框 Apply 后，Fluent 自动（#L68597-#L68605）：

1. 启用 **Dynamic Mesh** 模型；
2. 在 Mesh Methods 组启用 **Smoothing** 与 **Remeshing**，并在 Mesh Method Settings 中启用相关光顺与重划方法；
3. 创建一个与施加烧蚀条件的 wall 同名的 dynamic mesh zone，并在 Dynamic Mesh Zones → Motion Attributes 把 **Mesh Motion UDF/Profile** 设为 **ablation**。

## 注意事项与边界

- Fluent 自动应用的动网格设置可能不适合具体案例，需要修改；例如在流体-固体之间的运动壁面做烧蚀时，必须为固体区创建一个使用 **radial basis function smoothing** 的 deforming zone（#L68607-#L68609）。
- 推荐先运行稳态计算，再启用烧蚀模型并以收敛稳态解作为瞬态模拟的初始点（#L68611）。
- Vielle's model 的 Eq.17.11–Eq.17.12、Surface Reaction 的 Eq.17.13 原文式见 §17.9；具体物性与反应参数仍需配合 Species/Wall Reaction 设置。

## 相关

- [[Fluent动网格光顺-弹簧与线弹性及RBF选型]]
- [[Fluent部分催化壁-空气混合物前提与重组系数选项]]
- [[Fluent稀薄气体温度跳跃-自动启用与壁面限制]]
- [[Ansys Fluent User's Guide]]
