---
type: concept
title: Fluent燃料电池电解模型-模型选项与默认状态速查
question: Fluent 的 Fuel Cell and Electrolysis Models 对话框 Model 选项卡有哪些模型分支与开关，哪些仅适用于低温 PEMFC，哪些是默认开启的？
description: 依据 §32.2.6.1：Model 选项卡可选 PEMFC/SOFC/SOEC；High Temperature PEM 关闭时为低温 PEMFC；Membrane Water Transport 与 Multiphase 仅低温 PEMFC 可用；Butler-Volmer Rate 默认开启；停用全部电化学效应须关 Electrochemistry Sources、膜水输运与多相。
aliases: [Fuel Cell and Electrolysis Model options, 燃料电池电解模型选项, SOEC模型选项]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §32.2
    lines: "#L100103-#L100992"
  - book: Ansys Fluent User's Guide
    section: §32.2.6.1
    lines: "#L100287-#L100355"
related: ["[[Ansys Fluent User's Guide]]", "[[FluentPEMFC模型选项-默认状态与适用条件速查]]", "[[Fluent燃料电池电解模型-电解模式电压电流符号约定]]", "[[FluentSOFC未解析电解质模型-模型参数选项速查]]", "[[Fluent燃料电池模型-收敛困难时的F循环与初始热源关闭]]", "[[Fluent燃料电池电解模型-孔隙堵塞对传递电流的修正]]", "[[Fluent燃料电池电解模型-电流收集器固液多孔与UDS扩散设置]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent燃料电池电解模型-模型选项与默认状态速查

> 覆盖：《Ansys Fluent User's Guide》§32.2.6.1（#L100287-#L100355）

## 查询对象与口径

本表查 `Fuel Cell and Electrolysis Models` 对话框 **Model 选项卡**的模型分支和开关。默认状态仅在原文写明“default”或“nearly all options are turned on by default”时记录；未写者不推断。`PEMFC` 分支可选单相或多相；`SOFC` 或 `SOEC` 可另行启用（`#L100289`）。

## 键值表

| 分支/选项（键） | 作用、默认与适用条件 | 出处 |
|:--|:--|:--|
| PEMFC / SOFC / SOEC | 在 Model 选项卡分别启用聚合物电解质膜燃料电池、固体氧化物燃料电池或电解（SOEC）；默认 PEMFC 已启用 | `#L100243`、`#L100289` |
| High Temperature PEM | 启用高温 PEMFC 模型（High-Temperature PEMFC）；不选则使用低温 PEMFC 模型 | `#L100299` |
| Joule Heating | 计入欧姆加热，对应 Eq. 20.82 中的欧姆项 | `#L100301` |
| Reaction Heating | 计入电化学反应产热：包含 $h_\text{reaction}$ 项及传递电流与过电位乘积，在 Eq. 20.82 能量源项中 | `#L100303` |
| Electrochemistry Sources | 计入电化学效应；只关心基本流场时可关闭以抑制大部分模型效应；若要关闭**全部**模型效应，还须关闭 Membrane Water Transport 与 Multiphase | `#L100305` |
| Butler-Volmer Rate | **默认**；用于计算催化剂层中的传递电流；关闭时用 Tafel 近似（Eq. 20.69） | `#L100307` |
| Membrane Water Transport | 计入穿膜水输运；**仅低温 PEMFC 可用**（High Temperature PEM 未选时） | `#L100309` |
| Multiphase | 计入近似液相输运，用于气体扩散层中的液相；**仅低温 PEMFC** | `#L100311` |
| Multicomponent Diffusion | 用完整多组分扩散 Eq. 20.89 计算气体组分质量扩散率，代替默认 Eq. 20.87 | `#L100313` |
| Anisotropic E-cond. in GDL/MPL | 用于多孔电极（GDL）的典型非各向同性电导率；启用后固体材料 Electrical Conductivity 被忽略，须改在 Create/Edit Materials 把 UDS Diffusivity 设为 defined-per-uds 并对 UDS-0 选 anisotropic / orthotropic / cyl-orthotropic | `#L100315-#L100331` |
| Knudsen Diffusion | 在 Eq. 20.89 有效气体扩散率中计入 Knudsen 扩散 | `#L100333` |
| Saturation Source（欠松弛） | 低温 PEMFC 可用；对 Eq. 20.84 的饱和源项 $r_w$ 欠松弛 | `#L100335-#L100337` |
| Water Content（欠松弛） | 低温 PEMFC 可用；对 Eq. 20.95 的水含量欠松弛 | `#L100339` |
| Enable Smooth Partition | 并行时启用平滑分区：用 Metis 方法分区、启用 Laplace Smoothing、把网格数据分区并分发到所有计算节点 | `#L100343-#L100351` |
| F-cycle for All Equations | 把所有要求解的方程的多重网格循环设为 F-cycle；覆盖 Advanced Solution Controls 中逐方程设置 | `#L100353` |
| 总体默认 | 原文称**几乎所有选项默认开启**；可按问题覆盖，例如不关心反应热时可关 Reaction Heating | `#L100355` |

## 未定项与边界

- 原文没有逐一列出每个选项的数值或布尔默认值，只总述“Nearly all options are turned on by default”。因此本表仅对明确写出的默认（Butler-Volmer Rate、默认 PEMFC）作确定记录。
- 原文 `#L100317` 在说明 Anisotropic E-cond. 时称“solid material used in the electrolyte”被忽略，但同段上下文是 GDL/MPL 多孔电极，疑为原文笔误；本表按同段“多孔电极（GDL）”限定，并保留该文字矛盾。
- 本页只属于 §32.2 的 Fuel Cell and Electrolysis 模型；§32.1 PEMFC 附加模块的 Model 表默认与选项名称不同，不能互相替代。

## 相关

- [[FluentPEMFC模型选项-默认状态与适用条件速查]]：§32.1 PEMFC 附加模块 Model 表，对照差异。
- [[Fluent燃料电池电解模型-电解模式电压电流符号约定]]：阳极/阴极与电压符号的模型惯例。
- [[FluentSOFC未解析电解质模型-模型参数选项速查]]：§32.3 独立 SOFC 模型选项。
- [[Ansys Fluent User's Guide]]：原书 §32.2.6.1。
