---
type: concept
title: Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异
question: Fluent 容忍网格工作流中 Wrap 与 Target 尺寸场如何分工，Compute Size Field For 的 Both Wrap and Target、Target Only、Wrap Only 三种做法各有什么差异、何时选用？
description: 用户指南 §4.14.1：wrap 较细用于捕获特征并吸附特征边，随后按较粗 target 重划包面；默认 Both 两者同算，网格质量与读入工作流相同；Target Only 与 Wrap Only 各只算一种、另一种由 2/3 默认比例推导，得到两种不同网格，且可节省复杂模型的计算资源。
aliases: [Wrap Size, Target Size, Wrap/Target Size Field Ratio, Target Only, Wrap Only, Both Wrap and Target, Compute Size Field For]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.14
    lines: "#L16533-#L16622"
related: ["[[Fluent引导工作流-Use-Size-Field的内存限制]]", "[[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]]", "[[Fluent引导工作流-Global-Minimum默认值的推导规则]]", "[[Fluent容忍网格工作流-局部增长率扩展至全域]]", "[[Fluent容忍网格工作流-Extract-Edges的Auto阈值]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[FluentWrapping-尺寸下限与孔洞薄缝规则]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异

> 覆盖：《Ansys Fluent User's Guide》§4.14 Choosing Mesh Control Options 与 §4.14.1 Working With Wrap and Target Sizes（#L16533-#L16622）

## 选择任务与约束

**选择任务**：在容忍网格工作流中决定表面/体网格尺寸时，选择 **Compute Size Field For** 的计算范围（Both Wrap and Target、Target Only、Wrap Only），并配合 Wrap/Target 尺寸比例使用（《Ansys Fluent User's Guide》§4.14.1，`#L16597`、`#L16599`）。

**前提与共同机理**（`#L16597`、`#L16609-#L16613`）：

- Fluent Meshing 同时使用 **target** 与 **wrap** 两套尺寸场；先以**更细的 wrap 尺寸**包覆几何，再把包面节点吸附到 feature edges，最后用期望的、**更粗的 target 尺寸**重新划分包面。
- wrap 尺寸决定哪些特征被捕获、哪些被忽略；重划在尊重这些特征的前提下显著降低网格规模（因捕获特征用的 wrap 尺寸会产生过细表面网格）。
- **Initial (Wrap)** 是更细的尺寸控制，其数值由 wrap/target 比例与 target 尺寸计算；**Target** 是较粗、供求解的网格分辨率（`#L16609`、`#L16611`）。
- **Wrap/Target 尺寸比例默认 2/3**，多数情况下推荐使用；偶尔可减小以更好捕获几何（`#L16613`）。

## 候选×准则对照

| 候选（Compute Size Field For） | 计算内容与尺寸来源 | 网格结果 | 代价/适用条件 | 出处 |
|:--|:--|:--|:--|:--|
| **Both Wrap and Target** | 同时计算 wrap 与 target 尺寸场；Add Local Sizing 中需为 target 与 wrap 两类对象都设置属性（最小/最大尺寸、growth rate、curvature normal angle） | 生成的表面或体网格**质量与读入工作流的网格相同** | 两套尺寸场都计算；为默认计算方式 | `#L16599`、`#L16603`、`#L16617` |
| **Target Only** | 只计算 target 尺寸场；Add Local Sizing 中定义的尺寸同时用于表面与体网格，并直接决定 target 尺寸场 | 与 Wrap Only 得到**两种不同的网格**（两者 target 尺寸场不同） | Wrap/Target Size Field Ratio 会影响特征提取：比例越小计算成本越高、结果越精确 | `#L16599`、`#L16617`、`#L16619` |
| **Wrap Only** | 只计算 wrap 尺寸场；target 尺寸场由比例反推：target 尺寸场 = Wrap/Target 比例与 wrap 尺寸场乘积的倒数（含 BOI 与 soft 类型） | 与 Target Only 得到**两种不同的网格**；所得网格比设定的 wrap 尺寸更粗 | 需用 Show Size Box 预览，因实际网格比定义的 wrap 尺寸粗；两法中仅计算一种尺寸场，对非常复杂模型可能节省计算资源 | `#L16617`、`#L16621`、`#L16599` |

**读表要点**：Target Only 与 Wrap Only **不是同一张网格的近似**，原文明确指出二者得到两种不同的网格，原因是 target 尺寸场不同（`#L16617`）。

## 推荐分支

1. **未特别说明时用默认 Both Wrap and Target**：默认按 Both 计算；若目标是得到与读入工作流网格相同的质量，原文对应 Both（`#L16599`、`#L16617`）。
2. **模型非常复杂、想节省计算资源时可只算一种**：Target Only 或 Wrap Only 只重新计算其中一种尺寸场，另一种由比例决定，可能节省计算资源（`#L16599`）；代价是网格与另一选项不同，且 Target Only 的比例选择直接权衡特征提取精度与成本（`#L16619`）。
3. **选 Wrap Only 时必须预览尺寸**：用 Show Size Box 查看，否则实际网格会比定义的 wrap 尺寸粗（`#L16621`）。

## 验证要求与边界

- **全局最小值的验证**：Global Minimum 的默认值由已有 wrap/target 尺寸控制推导，见 [[Fluent引导工作流-Global-Minimum默认值的推导规则]]（`#L16917-#L16923`）。
- **比例不影响 BOI/soft**：Wrap/Target Size Field Ratio 对 BOI 与 soft 尺寸控制设为 1（`#L16567`、`#L16581`）。手册例：比例 0.67、target 最小 1、最大 16 → wrap 最小 0.67、最大 10.72（`#L16567`）。
- **默认值的界面上下文**：计算尺寸场默认 Both（`#L16599`）；在“读取已有 size field file”分支，字段 **Compute Size Field For** 的 Target Only 被标为该分支默认（`#L16563`），而同分支 **Existing Size Field For** 默认 Both Wrap and Target（`#L16575`）。两者是不同字段，不互相替换。
- **使用体网格阶段 Use Size Field 的内存限制是另一个问题**：见 [[Fluent引导工作流-Use-Size-Field的内存限制]]；关闭该选项后的体网格默认参数见 [[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]]。

## 相关

- [[Fluent引导工作流-Use-Size-Field的内存限制]]：体网格阶段启用尺寸场的内存/核数限制（P-01）。
- [[Fluent引导工作流-关闭尺寸场后的体网格参数默认值速查]]：关闭 Use Size Field 后的默认参数（P-04）。
- [[Fluent引导工作流-Global-Minimum默认值的推导规则]]：Global Minimum 默认值的推导。
- [[Fluent容忍网格工作流-局部增长率扩展至全域]]：局部 growth rate 并非只作用于局部的限制。
- [[Fluent容忍网格工作流-Extract-Edges的Auto阈值]]：CAD 导入阶段的边提取阈值。
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]：soft/BOI 等尺寸控制的基础概念。
- [[FluentWrapping-尺寸下限与孔洞薄缝规则]]：包面尺寸与几何特征捕获的通用规则。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
