---
type: concept
title: Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制
question: Fluent 引导工作流用 Offset Surface 创建局部加密区时，在给定基础尺寸控制、Boundary Layer Levels 与 Wake Levels 下会自动生成哪些尺寸控制，各取什么尺寸？
description: 用户指南 §4.6 的汽车外流示例：基础尺寸控制 name 为 soft 8 mm、Boundary Layer Levels=2、Wake Levels=4 时，自动生成 name-1/name-2 两个 BOI（16、32 mm）及 name-wake-1 至 name-wake-4 四个 BOI（64、128、256、512 mm），从基础尺寸起每级翻倍。
aliases: [Offset Surface, Boundary Layer Levels, Wake Levels, body of influence, boi, soft size control, 局部加密区域]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.6
    lines: "#L15999-#L16114"
related: ["[[Fluent引导工作流-几何准备参数速查]]", "[[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]", "[[Fluent引导工作流-局部加密面区的保留与删除条件]]", "[[Fluent容忍网格工作流-局部增长率扩展至全域]]", "[[Fluent尺寸函数-硬尺寸与软尺寸优先级]]", "[[Fluent网格生成-全局最小尺寸下限]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制

> 覆盖：《Ansys Fluent User's Guide》§4.6 Creating Local Refinement Regions（#L15999-#L16114）

## 定义

在容忍网格工作流的 **Create Local Refinement Regions** 任务中，Method 选 **Offset Surface** 时，加密区是从所选对象表面沿流动方向偏置出来的一个区域，并围绕它自动生成尺寸控制（body of influence，BOI）（《Ansys Fluent User's Guide》§4.6，`#L16065-#L16077`）。

## 单点示例：汽车外流局部加密自动生成的尺寸控制

原文以汽车外流模型为例：基础尺寸控制名为 `name`，其软尺寸为 **8 mm**；设置 **Boundary Layer Levels = 2**、**Wake Levels = 4** 后，Fluent 自动生成如下尺寸控制（`#L16067-#L16077`）：

| 自动生成的尺寸控制 | 类型 | 尺寸（mm） | 与基础值的关系 | 出处 |
|:--|:--|--:|:--|:--|
| `name`（用户给定的基础控制） | soft | 8 | 基准 | `#L16069` |
| `name-1` | boi | 16 | 8 × 2 | `#L16075-#L16077` |
| `name-2` | boi | 32 | 16 × 2 | `#L16075-#L16077` |
| `name-wake-1` | boi | 64 | 32 × 2 | `#L16075-#L16077` |
| `name-wake-2` | boi | 128 | 64 × 2 | `#L16075-#L16077` |
| `name-wake-3` | boi | 256 | 128 × 2 | `#L16075-#L16077` |
| `name-wake-4` | boi | 512 | 256 × 2 | `#L16075-#L16077` |

**规则概括**：Boundary Layer Levels 每增加一级，沿基础尺寸控制以 2 倍递增生成一个 BOI；Wake Levels 继续在尾流方向生成 4 个逐级翻倍的 BOI（示例中从 32 mm 翻到 64、128、256、512 mm）（`#L16067-#L16077`）。图4.22、图4.23 是该类多级加密区围绕车辆布置的示例：

![](../../20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024---图片/图4.22%20An%20Example%20of%20Multiple%20Refinement%20Regions%20Around%20a%20Car.jpg)

图4.22 展示多个局部加密区围绕汽车布置的示例。

![](../../20-md/流体仿真/Ansys Fluent User's Guide_Ansys_2024 R2_2024---图片/图4.23%20An%20Example%20of%20Multiple%20Refinement%20Regions%20Around%20a%20Veh.jpg)

图4.23 展示围绕车辆外形的多个加密区布置示例。

## 适用范围与边界

- **这是原书给定参数下的示例结果，不是可任意套用的通用公式**：基础尺寸控制名为 `name`、其 soft 尺寸为 8 mm、Boundary Layer Levels=2、Wake Levels=4（`#L16067-#L16075`）。改变基础尺寸、层数或命名，自动生成的名称、个数与数值会随输入变化；其它输入下的输出原文未在本页列出。
- 表中 8 个尺寸控制合计 1 个用户基础 soft 控制 + 2 个 `name-#` BOI + 4 个 `name-wake-#` BOI 的对应关系以原文列表为准（`#L16075-#L16077`）。
- 本页只回答 Offset Surface 自动生成哪些尺寸控制及示例取值；Refine Level 等其它界面控件、以及“加密区不得相交”的提醒不属于本页单点结论，见 §4.6 原文（`#L16111`）。

## 相关

- [[Fluent引导工作流-几何准备参数速查]]：Extract Edges 与多孔区 Nonrectangular 的参数默认值（P-04 查表页）。
- [[Fluent引导工作流-Wrap与Target尺寸场的作用与单算差异]]：这些 soft/BOI 尺寸控制如何进入 wrap/target 尺寸场。
- [[Fluent引导工作流-局部加密面区的保留与删除条件]]：Add local refinement 对已有局部加密面区的作用。
- [[Fluent容忍网格工作流-局部增长率扩展至全域]]：局部增长率设置的另一限制。
- [[Fluent尺寸函数-硬尺寸与软尺寸优先级]]：soft/BOI 等尺寸控制的硬软优先级。
- [[Fluent网格生成-全局最小尺寸下限]]：全局最小尺寸 0.01 的通用下限。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
