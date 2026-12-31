---
type: concept
title: Fluent水密工作流-几何描述与共享拓扑应用流程
question: Fluent 水密几何工作流中 Describe Geometry 如何判定几何类型与选项，随后 Apply Share Topology 如何设置间隙距离、方法并完成共形化？
description: 依据 Fluent 2024 R2 用户指南 §3.7 与 §3.8，给出 Describe Geometry 的几何类型、流体-流体边界转换、共享拓扑/多区/非共形选择及有序步骤，以及共享拓扑的最大间隙、方法、高级选项与间隙标记排错。
aliases: [Describe Geometry watertight, Apply Share Topology workflow, 水密工作流几何描述, 共享拓扑应用流程]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.7
    lines: "#L12814-#L12889"
  - book: Ansys Fluent User's Guide
    section: §3.8
    lines: "#L12890-#L13017"
related: ["[[Fluent水密工作流-任务限制速查]]", "[[Fluent水密工作流-表面网格生成流程]]", "[[Fluent水密工作流-周期边界设置流程]]", "[[Fluent水密工作流-封盖与区域创建更新流程]]", "[[Ansys Fluent User's Guide]]", "[[Fluent共享拓扑-最大间隙距离上限判据]]", "[[Fluent水密工作流-自定义Journal任务流程]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-几何描述与共享拓扑应用流程

> 覆盖：《Ansys Fluent User's Guide》§3.7 Describing the Geometry（#L12814-#L12889）、§3.8 Applying Share Topology（#L12890-#L13017）

## 目标与前提

目标：在 Describe Geometry 中说明导入几何是固体、流体还是两者兼有，并决定是否封闭开口、提取流体区域以及启用共享拓扑/多区/非共形；若需要共享拓扑，则在 Apply Share Topology 中把接触的 bodies 变为共形共享面（#L12816、#L12892-#L12894）。

前提：已完成表面网格阶段或处于其后的工作流位置；Describe Geometry 涉及按边界命名约定的 zone 分配（#L12820）；非共形/共享拓扑的选择与表面网格和后续边界层选项有关（#L12836-#L12858）。

## 有序步骤 A：Describe Geometry

| 步骤 | 操作 | 选项与说明 |
|:---:|:---|:---|
| 1 | 选 Geometry Type | 仅固体：only solid regions；仅流体且无 voids：only fluid regions with no voids；流体与固体和/或 voids：both（#L12824-#L12830） |
| 2 | 指定目标 | 是否要封闭几何中的所有开口并提取 fluid region（#L12832） |
| 3 | 设置 fluid-fluid 边界 wall→internal | 默认 No；Yes 时仅两侧均为 fluid 的内部边界转 internal；名称含 `wall` 的 NS 排除；baffles 保留为 wall（#L12834） |
| 4 | 设置是否应用 Share Topology | 默认 No；Yes 时工作流添加 Apply Share Topology 任务（#L12836） |
| 5 | 设置是否多区网格 | 默认 No；Yes 时添加 Add Multizone Controls 与 Generate Multizone Mesh 任务（#L12842） |
| 6 | 设置 objects 间是否非共形网格 | 有重叠且要 non-conformal interfaces 时必须选；其他情况（含完全无重叠/不相连）选 Share Topology（#L12844-#L12852） |
| 7 | 点 Describe Geometry | 可 Edit 后 Update，或 Cancel；完成后进入下一任务（#L12862-#L12864） |

分支与约束：
- 几何已共形（已用 Share Topology）时 Non-conformal 选项不可用；该选项与 Add Boundary Layers 的 Modify Surface Mesh at Invalid Normals? 不兼容（#L12856-#L12858）。
- 仅固体模型：添加 capping 和计算 regions 子任务；仅流体无 voids：添加 Update Boundaries 子任务；两者/含 voids：添加 capping、Update Boundaries、计算 regions（#L12826-#L12830）。
- 非共形最佳实践（#L12870-#L12888）：使用 body labels 时所有 model bodies 且唯一命名；不能同时用 Non-Conformal Mesh between objects? 与 Apply Share Topology；最终体网格对每个 conformal part 顺序执行；提取 flow volume 时所有 parts 及其 caps 必须共形，不能创建包围非共形部件的 flow volumes；不同 non-conformal part 的边不能合成一个 edge label；SpaceClaim/DM/Discovery 的 force-share 若只启用 Only Create Contact Groups，会在非共形部件间创建 contact group NS，工作流启用 non-conformal 时转成 interface 类型（仅影响跨非共形界面，不影响共享 body-body 界面）。正确 CAD 设置：每个子组件内 bodies 共享（component 图标有红线），顶层组件图标不应有红线，否则 Generate Surface Mesh 无法完成（#L12884-#L12888）。

## 有序步骤 B：Apply Share Topology（若已启用）

| 步骤 | 操作 | 说明 / 判据 |
|:---:|:---|:---|
| 1 | 设定最大间隙距离 | 按方法为 Max Gap Distance for Join-Intersect 或 Max Gap Distance for Connect；最大间隙应 ≤ Generate Surface Mesh 的 Minimum Size 的一半，且绝不能超过 solid/fluid body 厚度（否则可能 collapse）；Minimum Size 相对间隙不应过小，否则 Share Topology 可能失败（#L12906-#L12916、#L12106） |
| 2 | （可选）Show Marked Gaps | 标出小于阈值的有问题间隙；若标记零散（sporadic）可适当增大阈值；阈值过大可能使整个几何 collapse；可能需反复调整（#L12908、#L12992-#L13016） |
| 3 | 选 Share Topology Method | Join-Intersect（默认）：join 和/或 intersect 问题面；Interface Connect：用 edge stitching + join 连接重叠面对应边，速度/鲁棒性潜力更高，建议同时用 Ignore Proximity Across Objects?，并高度建议在 SCDM/Discovery 对重叠面 imprint（#L12920-#L12930） |
| 4 | （仅 Interface Connect）设置 Interface Labels Selection Method | Automatic - Using Connect Topology（SCDM force share 的 Connect Topology labels 自动使用并在完成后移除）；Manual（手选接口 labels，含需保留的 labels）；Automatic（自动分 face zones、识别重叠面并赋 interface connect labels，适合未用 connect topology 或网格来自 DM，性能可能受影响）（#L12934-#L12944） |
| 5 | （仅 Interface Connect）设置是否会出现周期边界 | 选 yes 并列出周期边界，因为它们在任务中需特殊处理（#L12950） |
| 6 | （Join-Intersect）设 Join 参数 | Join Pair Normal Angle（重叠区特征角）；Initial Relative Tolerance（相对面边的重叠面定位/join 相对容差）；Number of Join Attempts；Join Tolerance Increment；Join and Intersect Method（join、intersect 或 both）（#L12952-#L12960） |
| 7 | 可选 Rename Internals Based on Body Names? | 输入几何的 body 名用于命名内部边界，例如 solid 与 body 间的 internal → `solid-body`（#L12962-#L12966） |
| 8 | 点 Apply Share Topology | 任务以一系列增量尝试定位并 join/intersect 问题间隙，直至等效于 shared topology；可 Edit → Update 或 Cancel（#L12972-#L12976） |

## 完成判据与注意

- 成功判据：间隙被定位并闭合，最终得到等效 shared topology 的共形模型（#L12974、#L12986）。
- 间隙标记的三个参考示例：Maximum Gap Distance = 0.15 时可完整标记；垫圈周围用 1.2 过度标记甚至 collapse；调到 0.8 得到 proper marking（#L13000-#L13014）。
- Force Share 失败处可能生成特殊命名选择（如 `Connect Topology 25`、`Connect Topology 100`）；可保留使用这些部分共享拓扑，但不得删除或重命名它们（#L12898）。
- 锐二面角须在 CAD 中先用 fillet 解决，否则共享拓扑可能意外 collapse（#L12902）。
- Interface Connect 在自动分区时 zones 会在体网格生成后合回（#L12948）；Join-Intersect 的容差可能激进，增加 Join Attempts 或在 SCDM 内 cross-imprint 重叠面得到一对一匹配可改善（#L12970）。

## 相关

- [[Fluent水密工作流-表面网格生成流程]]：共享拓扑启用时三项高级功能在共享拓扑任务末执行。
- [[Fluent水密工作流-周期边界设置流程]]：共享拓扑后执行周期任务。
- [[Fluent水密工作流-封盖与区域创建更新流程]]：几何描述后的 capping 与 regions 步骤。
- [[Fluent水密工作流-任务限制速查]]：Shared Topology 与导入等限制。
