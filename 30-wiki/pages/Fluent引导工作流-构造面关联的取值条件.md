---
type: concept
title: Fluent引导工作流-构造面关联的取值条件
question: Fluent 引导工作流 Identify Regions 中，Link to Construction Surface(s) 何时应设为 Yes？
description: 用户指南 §4.11：单一流体区时 Link to Construction Surface(s) 默认 No；若要识别位于构造面内部或与之相邻的附加流体区，应设为 Yes，使该附加流体区按表面网格正确生成；构造面只与主流体区域关联。
aliases: [Link to Construction Surface(s), Identify Regions, construction surface, 构造面, 附加流体区]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.11
    lines: "#L16367-#L16416"
related: ["[[Fluent引导工作流-自动检测区域的默认填充与边界层]]", "[[Fluent多孔区域-缓冲层的作用与厚度]]", "[[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]", "[[Fluent引导工作流-局部加密面区的保留与删除条件]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-构造面关联的取值条件

> 覆盖：《Ansys Fluent User's Guide》§4.11 Identifying Regions（#L16367-#L16416）

## 定义

**Identify Regions** 任务用于在导入的几何中精确指定特定区域（例如车辆外流场中的流体区域）；大多数流体区域和部分空腔没有单一可定义对象，因此用**材料点（material point）**来识别（《Ansys Fluent User's Guide》§4.11，`#L16371`）。材料点也可放在由构造面（construction surfaces）把主流体区域分解后形成的附加区域内；若未在任何被分解区域中放置材料点，这些区域会按构造面名称自动识别并命名，如构造面名为 `fan_mrf` 时，相邻分解区域自动命名为 `fan_mrf-1`、`fan_mrf-2` 等（`#L16379`）。

## 判据：Link to Construction Surface(s) 的取值

| 情形 | Link to Construction Surface(s) | 原因/效果 | 出处 |
|:--|:--|:--|:--|
| 仅单一的流体区域（singular fluid region） | **默认 No** | 不需要借助构造面识别附加流体区 | `#L16399` |
| 要识别位于**构造面内部或与构造面相邻的附加流体区域** | **应设为 Yes** | 使该附加流体区域按表面网格（using a surface mesh）得到正确的网格划分 | `#L16399` |

两项与识别结果直接相关的约束：

1. **构造面只与主区域关联**：Main Region 字段标识主流体区域；在多个区域并存（尤其存在构造面）时必须选对主区域，因为 construction surfaces 只与 main region 关联（`#L16471-#L16473`）。
2. **关联后的网格提取方式**：位于构造面内部或与之相邻的流体区域（即通过 Link to Construction Surface(s) 关联者），会自动采用 **surface mesh** 提取方式（`#L16489`）。

## 适用范围与边界

- 该选项的默认值 **No** 针对单一流体区域；是否需要设为 Yes 取决于是否存在需识别的、位于构造面内部或相邻的附加流体区域（`#L16399`）。
- 本页不把 Link to Construction Surface(s) 与 Add local refinement 的局部加密面区保留规则混同：后者属于 §4.3 的选项后果（`#L15829`）。
- 材料点识别还可用 Numerical Inputs、Centroid of Objects 或 Offset Method 指定位置（`#L16389-#L16395`）；未放置材料点的构造面分解区按构造面名自动命名（`#L16379`）。
- 本页只讨论 Identify Regions 中构造面关联的取值；区域识别后自动赋予的默认填充/类型/边界层见 [[Fluent引导工作流-自动检测区域的默认填充与边界层]]。

## 相关

- [[Fluent引导工作流-自动检测区域的默认填充与边界层]]：自动检测区域的默认 hexcore/fluid/单层棱柱设置。
- [[Fluent多孔区域-缓冲层的作用与厚度]]：另一项涉及 wrapper 与区域识别的多孔区设置。
- [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]：局部加密区的创建与自动尺寸控制。
- [[Fluent引导工作流-局部加密面区的保留与删除条件]]：局部加密面区的保留/删除规则。
- [[Fluent文件IO网格与FluentMeshing限制]]：Fluent Meshing 的网格文件与限制背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
