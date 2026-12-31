---
type: concept
title: Fluent引导工作流-偏差面识别流程
question: Fluent 引导工作流在生成表面网格并设置边界层后，如何用 Identify Deviated Faces 任务识别包面相对原几何的偏差？
description: 用户指南 §4.22：Identify Deviated Faces 在生成表面网格并设好边界层后可用，检查包面与原几何偏差。可按 object/zone 选择，Auto Compute 自动算 Min/Max Deviation，或关闭后自填；支持 Overlay、Include Gap Cover Geometry、Draw Contours 与 Compute。
aliases: [Identify Deviated Faces, Deviated Faces, Minimum Deviation, Maximum Deviation, Auto Compute, Draw Contours, Include Gap Cover Geometry]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.22
    lines: "#L17233-#L17264"
related: ["[[Fluent引导工作流-边缘特征提取方法与参数速查]]", "[[Fluent引导工作流-Add-Local-Sizing参数速查]]", "[[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]]", "[[Fluent网格质量评价指标]]", "[[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]", "[[Fluent引导工作流-Global-Minimum默认值的推导规则]]", "[[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-偏差面识别流程

> 覆盖：《Ansys Fluent User's Guide》§4.22 Identifying Deviated Faces（#L17233-#L17264）

## 目标与前提

**前提**：已经生成表面网格（surface mesh）并设置好边界层（boundary layers）后，**Identify Deviated Faces** 任务才可用（《Ansys Fluent User's Guide》§4.22，`#L17235`）。

**目标**：识别 wrapped surface mesh 与原几何（original geometry）之间的差异，帮助定位表面网格的偏差；例如在含锐角的几何中识别表面网格偏差（`#L17235`）。本任务用于检查/可视化偏差，原文没有说它会自动修改网格。

## 有序步骤

1. **Name**：为 deviation control 指定名称，或使用默认值（`#L17237`；默认名字符串原文未给出）。
2. **Select By**：选择列表中按 `object name` 或 `zone name` 来选择对象；列表可用 Filter Text 文本/正则（`*`、`?`、`[]`）或 Use Wildcard（`?`/`*` 自动选中匹配项，`^`/`|`/`&` 表示 NOT/OR/AND）（`#L17239-#L17241`）。
3. **Auto Compute**：保持启用时，**Minimum Deviation** 与 **Maximum Deviation** 自动计算；若要自行指定这两个值，则禁用 Auto Compute 并填写自己的 Minimum Deviation / Maximum Deviation（`#L17243`）。
4. **Overlay with**：选择偏差面的显示方式——与 Mesh 叠加/不叠加、与 Geometry 叠加/不叠加（原文：“with or without the Mesh or Geometry”）（`#L17245`）。
5. **Include Gap Cover Geometry**（可选）：决定是否把 gap covers 纳入偏差面检查；若纳入，则默认最小/最大偏差范围会自动计算（`#L17247`）。
6. **Deviation** 下拉按钮（`#L17249-#L17259`）：
   - `Draw Contours`：在图形窗口把不规则面显示为 wrapped surface quality 的等值线（contours），用于识别表面网格与原几何不完全匹配的区域（`#L17251`）。
   - `Compute`：计算 Minimum Deviation 与 Maximum Deviation 的数值（`#L17259`）。
7. 完成选择后点击 **Identify Deviated Faces**，进入工作流下一任务（`#L17261`）。
8. 如需调整，点 **Revert and Edit** 修改后点 **Update**，或点 **Cancel** 取消更改（`#L17263`）。

![图4.36 Example of Surface Mesh Quality Contours](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图4.36%20Example%20of%20Surface%20Mesh%20Quality%20Contours.jpg)

图 4.36 给出表面网格质量等值线的例子；它对应第 6 步 `Deviation → Draw Contours` 显示的 wrapped surface quality contours，可用来定位与原几何偏差较大的面区。

## 完成判据与注意

- 任务完成标志：点击 **Identify Deviated Faces** 后进入下一任务（`#L17261`）；偏差判断辅助手段是 `Draw Contours` 的等值线显示与 `Compute` 给出的 Minimum/Maximum Deviation（`#L17251`、`#L17259`）。
- **Auto Compute 行为**：启用时 Minimum/Maximum Deviation 自动计算；禁用时需自行填值，且原文没有给出手动填值的推荐数值（`#L17243`）。
- **Include Gap Cover Geometry**：只有在勾选该选项时才把 gap covers 纳入检查，并会自动计算默认 min/max deviation range（`#L17247`）；未勾选时是否包含 gap covers 原文未作额外说明。
- **界面截图不引**：本节除命名图 4.36 外还有 `整页图-p480_n`–`p481_n` 等界面截图，不属于原书命名图，本页只引用图 4.36（`#L17255`）。

## 适用范围与边界

- 本页只适用于 §4.22 **Identify Deviated Faces** 任务；其可用时点是 surface mesh 与 boundary layers 之后（`#L17235`）。
- 原文未给出偏差的物理单位、合格阈值或 wrap 类型限制；本页不把 `Minimum Deviation`/`Maximum Deviation` 数值化为某个通用允许误差，也不断言 `Draw Contours` 会自动修复网格（`#L17243`、`#L17251`）。
- 偏差面检查是可视化和数值检查，最终的表面网格质量指标与准则另见 [[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]] 等页。

## 相关

- [[Fluent引导工作流-边缘特征提取方法与参数速查]]：生成表面网格前提取几何特征边以提升保真度（§4.8）。
- [[Fluent引导工作流-Add-Local-Sizing参数速查]]：表面网格局部尺寸控制键值（§4.15）。
- [[Fluent引导工作流-泄漏检查与泄漏阈值设置流程]]：检查并关闭区域泄漏的流程（§4.12）。
- [[Fluent网格质量评价指标]]：网格质量的通用指标口径。
- [[Fluent表面网格质量-偏斜度与金字塔底面长宽比判据]]：表面网格偏斜度/金字塔底面长宽比判据。
- [[Fluent引导工作流-Global-Minimum默认值的推导规则]]：表面网格 Global Minimum 默认值推导（§4.18）。
- [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]：Gap cover 任务的位置与方法。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
