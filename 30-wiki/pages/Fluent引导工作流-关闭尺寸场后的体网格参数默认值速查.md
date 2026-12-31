---
type: concept
title: Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查
question: Fluent 引导工作流 Generate the Volume Mesh 中，关闭 Use Size Field 后要调整哪些参数，Octree/Boundary Size Ratio、Buffer Layers、Tet/Poly Growth Rate 等键的默认值或行为是什么？
description: 依据用户指南 §4.23：不使用尺寸场时 Octree/Boundary Size Ratio 默认 2.5（八叉树面尺寸为边界面尺寸的 2.5 倍）；Buffer Layers 在未定义尺寸控制时默认 2、否则按最大增长尺寸计算；Tet/Poly Growth Rate 默认对应 1.2；Tet-Prism Stairstep Exposed Quads? 默认 No 且仅四面体填充可改。
aliases: [Use Size Field off, Octree/Boundary Size Ratio, Buffer Layers, Tet/Poly Growth Rate, Quality Improve Limit, Tet-Prism Stairstep Exposed Quads]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.23
    lines: "#L17265-#L17360"
related: ["[[Fluent引导工作流-Use-Size-Field的内存限制]]", "[[Fluent引导工作流-Global-Minimum默认值的推导规则]]", "[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]", "[[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查

> 覆盖：《Ansys Fluent User's Guide》§4.23 Generating the Volume Mesh（#L17265-#L17360）

## 查询对象与口径

本页是 P-04 查表页，按 **Generate the Volume Mesh** 任务的控件/参数名查默认值、范围或行为（§4.23，`#L17265-#L17359`）。其中 Use Size Field 关闭后需调整的三个键（Octree/Boundary Size Ratio、Buffer Layers、Tet/Poly Growth Rate）直接依赖“是否使用尺寸场”这一前提（`#L17307-#L17321`）；内存机制与选择理由见 P-01 页 [[Fluent引导工作流-Use-Size-Field的内存限制]]。

## 键值表

| 键 | 含义 | 默认值/取值/行为 | 出处 |
|:--|:--|:--|:--|
| Use Size Field | 生成体网格时是否使用 size fields | 开关；关闭时内存更省、可在有限 RAM 下用更多核，但需调整下面三项 | `#L17307` |
| Octree/Boundary Size Ratio | 八叉树面尺寸与边界面尺寸之比 | 默认 **2.5**：边界附近的 octree mesh 比 boundary mesh 大 2.5 倍 | `#L17309` |
| Buffer Layers | octree 体网格的缓冲层层数；额外单元层用于缓解细到粗的快速过渡 | 若此前**未定义 size controls**：默认 **2**；否则默认值根据 maximum growth size 计算 | `#L17313` |
| Tet/Poly Growth Rate | tet 与 poly 单元的最大增长率 | 默认对应增长率 **1.2** | `#L17321` |
| Quality Improve Limit | 自动触发网格质量改进的阈值（采用 orthogonal quality limit） | 原文建议取 **约 0.04**（或保留默认值）；原文未给出一个明确默认数值，不得把建议值当默认值 | `#L17269` |
| Quality Method | 网格质量控制类型 | 可选 **Orthogonal**（工作流默认）与 Enhanced Orthogonal；该选择也用于后续 Improve Volume Mesh 任务，但那里可另选 | `#L17287` |
| Enable Parallel Meshing for Fluids | 对流体区域的 poly、hexcore、poly-hexcore 填充启用并行体网格划分 | 启用后 Continuous 与 Stair-Step（又称 scoped）两种边界层生成方法都被并行化 | `#L17271` |
| Avoid 1/8 Octree Transition in Hexcore Region? | 是否避免 hexcore/polyhexcore 区域中潜在的 1:8 单元过渡 | 选择后以 tetrahedral 或 polyhedral 单元替代突变尺寸过渡；原文未给默认选项 | `#L17289` |
| Octree Peel Layers | 边界与核心之间移除的 octree 层数 | 形成的空腔在 hexcore 中填 tet、在 polyhexcore 中填 poly；原文未给默认数值 | `#L17295` |
| Conformal Prism Split | 是否共形拆分边界层单元 | `Yes` 时两区域 prism 侧面共享节点；**只在触发 stair-stepping 时可用**；相邻区域应有偶数倍的 prism layer 比 | `#L17333` |
| Tet-Prism Stairstep Exposed Quads? | 对 prism 单元暴露的四边形面启用阶梯化，避免生成 pyramids（一般会导致该处质量差） | **默认 No**；仅四面体+棱柱网格可用；对其它所有 volume fill 方法固定为 No 且不可改 | `#L17343`、`#L17347` |

## 例外与未定项

- **关闭 Use Size Field 后需调整的键只有** Octree/Boundary Size Ratio、Buffer Layers、Tet/Poly Growth Rate（“you must also make adjustments, if any, to the following fields”）（`#L17307`）。其它键的默认值不随该开关变化，本表仍列出以方便同任务查值（`#L17333`、`#L17343`）。
- Buffer Layers 的默认值分两种情况：无 size controls → 2；有 size controls → 按 maximum growth size 计算（公式或离散值原文未列）（`#L17313`）。
- 原文对 Quality Improve Limit 写的是“recommended to be around 0.04”，这是建议值，不是明示默认值（`#L17269`）。
- 未给默认值的行（Avoid 1/8 Octree Transition、Octree Peel Layers、Conformal Prism Split）已标“原文未给”，不补猜（`#L17289`、`#L17295`、`#L17333`）。
- 使用工作流生成体网格后，默认质量度量设为 **Orthogonal Quality** 并在查询网格质量时按此报告（`#L17359`）。

## 相关

- [[Fluent引导工作流-Use-Size-Field的内存限制]]：尺寸场按核复制导致的内存限制与关闭理由（P-01）。
- [[Fluent引导工作流-Global-Minimum默认值的推导规则]]：表面网格 Global Minimum 的推导。
- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：尺寸场的选择与推荐（P-05）。
- [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]：边界层方法选择（P-05）。
- [[Fluent体网格类型-Hexcore-CutCell与RapidOctree]]：体网格填充类型背景。
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]：尺寸控制硬/软优先级。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
