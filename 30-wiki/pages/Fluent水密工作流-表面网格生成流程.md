---
type: concept
title: Fluent水密工作流-表面网格生成流程
question: Fluent 水密几何工作流中 Generate Surface Mesh 与 Improve Surface Mesh 的操作顺序、关键选项和完成判据是什么？
description: 依据 Fluent 2024 R2 用户指南 §3.5 与 §3.18，列出从尺寸源选择、重划范围、尺寸函数与高级选项到生成/改进表面网格的有序步骤，并给出质量阈值、自交检查、去台阶与自动重网格的注意。
aliases: [Generate Surface Mesh watertight, Create Surface Mesh, Improve Surface Mesh workflow, 水密表面网格生成, 表面网格改进]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.5
    lines: "#L12440-#L12693"
  - book: Ansys Fluent User's Guide
    section: §3.18
    lines: "#L13974-#L14035"
related: ["[[Fluent水密工作流-几何与局部尺寸导入流程]]", "[[Fluent水密工作流-边界名称自动类型映射速查]]", "[[Fluent水密工作流-几何描述与共享拓扑应用流程]]", "[[Fluent水密工作流-周期边界设置流程]]", "[[Fluent薄体积网格-水密工作流参数与约束速查]]", "[[Ansys Fluent User's Guide]]", "[[Fluent共享拓扑-最大间隙距离上限判据]]", "[[Fluent薄体积网格-薄区厚度比上限5判据]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent水密工作流-表面网格生成流程

> 覆盖：《Ansys Fluent User's Guide》§3.5 Generating the Surface Mesh（#L12440-#L12693）、§3.18 Improving the Surface Mesh（#L13974-#L14035）

## 目标与前提

目标：在导入几何的所有对象上创建共形、连通的表面，或重划导入表面网格的全部/局部，并识别之后填充体网格的 regions（#L12442）。前提：已通过 Import Geometry 导入几何/表面网格；若需局部尺寸控制，已在 Add Local Sizing 中配置（Add Local Sizing 必须在本任务之前，见 §3.4）。

## 有序步骤（Generate Surface Mesh）

| 步骤 | 操作 | 选项与默认 | 产出 / 判据 |
|:---:|:---|:---|:---|
| 1 | 选择 Use Custom Size Field/Control Files? | No（默认，本页配置）/ Yes, size field file（可 Preview Size Field）/ Yes, size control file / Yes, both files（#L12444-#L12454） | size field 含 BOI 或 FOI 时不能用 Size Field File，改用对应 size control file（#L12450） |
| 2 | 若导入的是表面网格，选择重划范围 | 无 local sizing：All（默认）/ Selected / None；有 local sizing：All / Assigned in Local Sizing / Assigned in Local Sizing and Selected（#L12458-#L12480） | 改变导入网格尺寸永远需要 local size control；相邻 zones 总随 assigned local sizing zones 一并包含；Selected 不能全选表面，全选须用 All（#L12464、#L12470、#L12484） |
| 3 | 设 Minimum Size、Maximum Size、Growth Rate | 面网格 facet 的最小/最大尺寸与增长率（#L12486-#L12498） | 点击尺寸输入框显示红立方预览，Clear Preview 隐藏（#L12490、#L12496） |
| 4 | 选 Size Function | Curvature / Proximity / 默认 Curvature and Proximity（#L12500-#L12512） | 若已有 local sizing，曲率与邻近控制追加到 local sizes，合成 size field 驱动表面网格（#L12512） |
| 5 | 设 Ignore Proximity Across Objects? | 默认/可选 Yes：忽略物体/体间小人工间隙（#L12516） | Yes 等效每体一套 proximity，去掉装配重复面边造成的人工细化并提升性能；配 Interface Connect 时强烈推荐 Yes（#L12516-#L12520） |
| 6 | 设置曲率与邻近参数 | Curvature Normal Angle（默认 18°，约对应圆柱周向 20 个 facet）；Cells Per Gap（实数，最小 0.01）；Scope Proximity To（edges/faces/both）（#L12522-#L12526） | 仅对 Curvature/Proximity 对应组合生效 |
| 7 | 选择是否按角分离边界区 | Separate Out Boundary Zones by Angle? 默认 No；Yes 时设 Separation Angle（#L12530-#L12536） | 仅在需按面 capping、边界条件或局部 inflation 且 CAD 未预定义命名选择时开；角度越小 zones 越多；体网格任务可再合并（#L12532、#L12540） |
| 8 | （重划时）选择 zone 或 label | Select By label/zone name（#L12542-#L12550） | 仅第 2 步选了 Selected 相关分支时需选 |
| 9 | 配置 Advanced Options | 见下节“高级选项” | 完成后点 Generate the Surface Mesh，控制台输出 body labels 的 skewness、面数等统计（#L12670、#L12684） |

## 高级选项与判据

| 高级选项 | 作用、默认与触发条件 |
|:---|:---|
| Check Self-Intersection? | 在表面网格创建时检查面自交（例如漏用 share topology、局部尺寸远大于管径）（#L12554-#L12564）。不确定是否需 shared topology：启用 Check（默认设置），shared topology 会自动启用；确定需要但想手动控制：关 Check，手动启用 Apply Share Topology；确定不需要：关 Check 且不启用任务，避免大网格的计算开销（#L12568-#L12576） |
| Smooth Folded Faces/Repair Free Nodes Limit | 限制表面网格创建中折叠面修复的自由节点处理（#L12578） |
| Auto Assign Zone Types? | 按边界名包含的子串自动赋边界类型；仅 exterior boundary zones 赋外边界类型（#L12580-#L12612）。键值表见 [[Fluent水密工作流-边界名称自动类型映射速查]] |
| Invoke Quality Improve? | 对 skewness 超 Quality Improve Skewness Limit 的三角形提质；启用时连续做四次尝试，每次用更大的相邻角，直至 Quality Improve Max Angle；之后若剩余三角形超 Quality Improve Collapse Skewness Limit，则以固定最大角 120° 激进移除（#L12614-#L12620） |
| Set Volume Mesh Max Size? | 默认 No；Yes 可填 Volume Mesh Max Size，省去体网格阶段额外的 size function 计算（有 BOI、body sizing、local refinement regions 时）（#L12624） |
| Remove Steps? | Yes 需填 Max Step Width；在 auto-remesh 前执行，典型 90° 台阶被替换为平坦网格，消除人工压降，局部可能变粗（#L12626-#L12628）。仅当台阶及相邻三角形同属同一 face zone 或 label 时才移除；加 label 到台阶或相邻面、或做 zone separation 可保护台阶；同 zone/label 内所有台阶一起检查，一个台阶邻 label 可保护整组（#L12638-#L12646）。可移除条件：台阶及相邻面不属于任何 named selection，或与相邻面同属同一 named selection（#L12650-#L12654） |
| Auto Remesh to Remove Clustering? | auto/yes/no；可选 no, use re-faceting 以更快重面化（适合 face-face proximity 驱动、原 faceting 不够细的薄体积网格）（#L12658-#L12668）。导入网格文件时 auto 默认不重划，仅 remesh all faces 且设为 yes 才重划；导入 size field 文件时 auto 默认不重划，应设 yes；其余情况 auto 仅在添加 Add Local Sizing 时自动重划（#L12662-#L12666） |

注意：若几何启用 Shared Topology，Automatic zone separation、Automatic remesh to remove clustering、Final surface mesh improvement 三项高级功能实际在 Shared Topology 任务末执行（#L12674-#L12680）。若初始 CAD 装配未启 shared topology，工作流在 Describe Geometry 提供 Shared Topology 任务（#L12672）。

## 改进表面网格（Improve Surface Mesh）

| 步骤 | 操作 | 依据 |
|:---:|:---|:---|
| 1 | 填 Face Quality Limit | #L13978 |
| 2 | Advanced Options：Quality Method（Orthogonal 默认 / Enhanced Orthogonal / Skewness）；Quality Improve Max Angle（相邻面法向最大角）；Quality Improve Iterations；Quality Improve Collapse Skewness Limit | #L13980-#L13988 |
| 3 | 可选 Remove Steps?：Yes 需 Max Step Width 与 Step Skewness Quality Limit（防止移除充分细化的好台阶） | #L13994 |
| 4 | 点 Improve Surface Mesh；之后可继续下一工作流任务 | #L14026-#L14030 |

- 默认 Quality Method 继承 Generate the Volume Mesh 中的设置，但本任务可另选（#L13982）。
- 超过 Quality Improve Collapse Skewness Limit 的三角形用固定最大 120° 角移除；Face Quality Limit 增大时该默认限制会自动变化（#L13988-#L13992）。
- Remove Steps 的典型对象是 90° 台阶，移除后消除 artificial pressure loss；保护规则与 §3.5 相同：加 label 或 zone separation 可保护，同 zone/label 的台阶一起处理（#L13996-#L14016）。有些情况下可关闭 Generate Surface Mesh 的质量改进以获得更干净的台阶移除（#L14024）。
- 完成判据：点 Improve Surface Mesh 后设置生效；但 Face Quality Limit 改得太激进会导致表面网格剧烈变化（#L14026、#L14034）。

## 相关

- [[Fluent水密工作流-几何与局部尺寸导入流程]]：尺寸控制的添加。
- [[Fluent水密工作流-边界名称自动类型映射速查]]：Auto Assign Zone Types 的完整键值表。
- [[Fluent水密工作流-几何描述与共享拓扑应用流程]]：Shared Topology 与后续几何描述。
- [[Fluent水密工作流-周期边界设置流程]]：表面网格生成后可插入的周期任务。
- [[Fluent薄体积网格-水密工作流参数与约束速查]]：薄体积网格对表面网格尺寸与重面化的要求。
