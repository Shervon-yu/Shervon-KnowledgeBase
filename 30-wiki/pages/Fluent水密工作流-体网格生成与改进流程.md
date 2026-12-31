---
type: concept
title: Fluent水密工作流-体网格生成与改进流程
question: Fluent 水密几何工作流中 Generate the Volume Mesh 如何选择求解器、填充类型与尺寸参数，随后 Improve Volume Mesh 如何设置质量阈值和改进选项？
description: 依据 Fluent 2024 R2 用户指南 §3.16 与 §3.20，列出体网格生成的 Solver/Fill With、流体/固体区域开关、Growth Rate/Buffer/Peel/尺寸、分区与并行、Persistent Renaming/Body Label 合并及高级边界层选项，以及 Improve Volume Mesh 的流程。
aliases: [Generate the Volume Mesh watertight, Improve Volume Mesh workflow, 水密体网格生成, 体网格改进]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.16
    lines: "#L13720-#L13889"
  - book: Ansys Fluent User's Guide
    section: §3.20
    lines: "#L14078-#L14103"
related: ["[[Fluent水密工作流-任务限制速查]]", "[[Fluent水密工作流-表面网格生成流程]]", "[[Fluent水密工作流-边界层添加流程]]", "[[Fluent水密工作流-多区控制与网格生成流程]]", "[[Fluent水密工作流-边界类型更新与添加流程]]", "[[Ansys Fluent User's Guide]]", "[[Fluent体网格挤出-操作流程与限制]]", "[[Fluent水密工作流-管理区域操作流程]]", "[[Fluent边界层-无效法向超万时的修改开关判据]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-体网格生成与改进流程

> 覆盖：《Ansys Fluent User's Guide》§3.16 Generating the Volume Mesh（#L13720-#L13889）、§3.20 Improving the Volume Mesh（#L14078-#L14103）

## 目标与前提

目标：为流体/固体区域生成体网格，并在需要时改进体网格质量（#L13722、#L14080）。

前提：已生成表面网格并完成必要的区域、边界层或多区控制；若所有 regions 均已由 Generate Multizone Mesh 网格化并全选中，该多区任务会取代本任务（#L13710）。

## 有序步骤 A：Generate the Volume Mesh

| 步骤 | 操作 | 选项与默认 |
|:---:|:---|:---|
| 1 | 选 Solver | 默认 Fluent；可选 CFX（仅当目标求解器为 CFX 时下列兼容性变更生效）（#L13724） |
| 2 | 选 Fill With | tetrahedral、hexcore、polyhedra、poly-hexcore（#L13738-#L13746） |
| 3 | 选 Mesh Fluid Regions / Mesh Solid Regions | 两者默认启用；可同时启用，但不可两者都禁用（#L13748-#L13750） |
| 4 | 按填充类型填尺寸参数 | tetrahedral/polyhedra：Growth Rate；hexcore/poly-hexcore：Buffer Layers、Peel Layers、Min Cell Length（#L13752-#L13756） |
| 5 | 填 Max Cell Length | 体网格最大单元长度；点击输入框红立方预览，可 Clear Preview 隐藏（#L13762-#L13766） |
| 6 | 处理 Merge Back the Separated Boundary Zones? | 若表面网格阶段按角分过 zones，此处出现提示，默认 No；计划用 body labels 合并 cell zones 或计划使用 Manage Zones 时不应启用（#L13768-#L13776） |
| 7 | 选 Sizing Method | Global（默认，使用全局 Growth Rate 与 Max Cell Length）或 Region-based Sizing（按 region 表赋局部控制）（#L13778-#L13786） |
| 8 | 按需 | 默认启用 Enable Parallel Meshing（BL 层数 >1 且并行处理器数 >1 时可用；仅需串行时禁用）（#L13794） |
| 9 | 配置 Advanced Options 与 Global Boundary Layer Settings | 见下节（#L13798-#L13868） |
| 10 | 点 Generate the Volume Mesh | 可 Edit → Update 或 Cancel；完成后可 Draw Mesh（#L13870-#L13874） |

## 关键选项与取值

| 选项 | 取值 / 行为 |
|:---|:---|
| CFX 目标求解器 | Volume Fill 只能选 tetrahedral 与 hexcore；hexcore 时 Avoid 1/8 octree transition 默认 Yes；Use default stair-step handling? 被设为 No, Exclude both checks（#L13730-#L13734） |
| Buffer Layers / Peel Layers | hexcore 或 poly-hexcore 的附加层：buffer 缓和由细到粗的快速过渡，peel 控制六面体核心与几何之间的间隙（#L13754） |
| region 级可设参数 | tetrahedral 或 polyhedra：按 region 可设 Max Cell Length 与 Growth Rate；hexcore 或 polyhexcore：按 region 只可设 Max Cell Length（#L13786） |
| body 的 Target Mesh Size vs region 的 Max Cell Length | 前者同时设定区域边界和内部尺寸，且发生在表面网格之前、影响表面网格；后者只控制体内部最大单元长度、不影响表面网格。推荐对 body 使用 Face Size Control，并令 Target Mesh Size 与 region Max Cell Length 同值，效果等同 body sizing（#L13790-#L13792） |
| 并行网格 | 默认启用；仅在 BL 层数 >1 且并行处理器 >1 时可用；适用于所有 Fill With（#L13794） |
| Quality Method | Orthogonal（工作流默认）、Enhanced Orthogonal、Skewness；之后 Improve Volume Mesh 默认继承，但可另选（#L13800） |
| Invoke Persistent Renaming | 为求解器生成持久且唯一名称：zone 名等同 region 名，cell/face zone 名唯一；强烈推荐参数化研究；仅当所有 body 名唯一时有效（#L13802-#L13806） |
| Merge Body Label Bodies | 多体标签/NS 时默认 Yes；Yes 后每个 body label 内所有 cell zones 合并为一个并取 label 名，相邻 face zones 合并，内部 face zones 重命名如 cella 与 cell-b 之间→cell-a-cell-b；所有 face labels 保留，已分离 face labels 自动合回；Body names 在各 body label 间须唯一（#L13808-#L13824） |
| Avoid 1/8 Octree Transition? | 是否用 polyhedral cells 替代 hexcore 区可能出现的 1:8 突然单元尺寸转变（#L13832） |
| Fill Polyhedra in Solids? | 仅 poly-hexcore 且至少有一个 solid 和一个 fluid region 时可用；用 polyhedra 填所有 solid regions，工作流假定最大体积区域为 fluid，从而让最大区由 poly-hexcore 填充获得更高质量（#L13834） |
| Use Size Field in Solids? | 在 Use Size Field? 与 Fill Polyhedra in Solids? 都启用时可用；有 BOI 涉及 polyhedra 区域时推荐，必须采用 size-field based sizing 才能让 BOI 在 polyhedra 区域生效（#L13836） |
| Solid Region Growth Rate | 仅 poly-hexcore 且 Fill Polyhedra in Solids?=Yes 时可用；默认 1.5（#L13838） |
| Quality Improve Limit | 正交质量阈值，低于阈值的质量改进自动触发（#L13840） |
| Check Self Proximity | 是否检查重叠面、很小间隙、很锐角等 proximity 问题；Yes 时图形窗高亮问题区域（#L13842） |
| Write Prism Control File | 有 BL 时可写出一个 `.pzmcontrol`（按 CAD 文件名写当前工作目录）；已存在时提示覆盖；advanced options（锐角、无效法向等）不保存进文件（#L13844-#L13848） |

Global Boundary Layer Settings（仅当已用 Add Boundary Layers 定义 BL 时可用，#L13850）：Merge Boundary Layer Cells Within Regions?（是否将 BL 合并入 bulk mesh）；Gap Factor（窄道两 BL caps 相对间隙；1 表示 gap 与膨胀层 cap 三角尺寸同量级）；Max Aspect Ratio（proximity compression 时的 BL 最大 AR）；Min Aspect Ratio；Keep First Boundary Layer Height?；Adjacent Attach Angle（BL 印到相邻边界的角度）；Use default stair-step handling?（默认 Yes；也可 No, Exclude proximity check / No, Exclude quality check / No, Exclude both checks）；Stairstep Exposed Quads（tetra+prism 时把 prism 暴露 quad 做阶梯处理，默认 No；Yes 可防 pyramid 创建时挂起/无响应并提升 pyramid 质量）（#L13852-#L13868）。

## 有序步骤 B：Improve Volume Mesh

| 步骤 | 操作 | 说明 |
|:---:|:---|:---|
| 1 | 选 Quality Method | Orthogonal（默认）、Enhanced Orthogonal、Skewness；默认继承 Generate the Volume Mesh（#L14082） |
| 2 | 填 Cell Quality Limit | 体单元质量限值（#L14084） |
| 3 | 配置 Advanced Options | Quality Improve Min Angle（改进时相邻面法向最小角）；Quality Improve Iterations；Allow Smoothing of Features for Remaining Bad Cells?（允许忽略剩余坏单元相关几何特征以改进网格）（#L14086-#L14094） |
| 4 | 点 Improve Volume Mesh | 可 Edit → Update 或 Cancel；之后进入下一任务（#L14096-#L14102） |

## 完成判据与注意

- 工作流生成体网格后，默认质量度量设为 Orthogonal Quality，查询网格质量时按此报告（#L13888）。
- 最差质量低于 Quality Warning Limit 时，最差体单元位置会自动显示（#L12138）。
- 非流形边连接体网格不支持（内部 baffle 的非流形连接支持）（#L12132）；不同 regions 不能用不同体网格填充类型（#L12134）。
- 体网格质量改进默认方法来自 Generate the Volume Mesh，但 Improve Volume Mesh 可另选（#L13800、#L14082）。

## 相关

- [[Fluent水密工作流-任务限制速查]]：体网格相关限制（无效法向、非流形、挤出/细化等）。
- [[Fluent水密工作流-表面网格生成流程]]：表面网格质量与分区设置。
- [[Fluent水密工作流-边界层添加流程]]：Global Boundary Layer Settings 依赖的 BL 任务。
- [[Fluent水密工作流-多区控制与网格生成流程]]：全区域多区时取代 Generate the Volume Mesh。
- [[Fluent水密工作流-边界类型更新与添加流程]]：体网格前后的边界类型维护。
