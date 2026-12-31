---
type: concept
title: Fluent引导工作流-泄漏检查与泄漏阈值设置流程
question: Fluent 引导工作流如何用 Defining Leakage Thresholds 任务预览并设置区域泄漏阈值？
description: 用户指南 §4.12：导入几何并管理零部件后，建议检查大件缺失或配合不良引起的泄漏。Defining Leakage Thresholds 任务默认不关闭泄漏；选择 yes 后可设 Maximum Leakage Size、用 Preview Leakages 反复调整并用 Leakage Plane 查看内部，最后点击 Define Leakage Threshold。
aliases: [Defining Leakage Thresholds, Define Leakage Threshold, Maximum Leakage Size, Preview Leakages, Leakage Plane, leakage-1]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.12
    lines: "#L16417-#L16466"
related: ["[[Fluent引导工作流-创建外流边界的任务流程]]", "[[Fluent引导工作流-偏差面识别流程]]", "[[Fluent引导工作流-Add-Local-Sizing参数速查]]", "[[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]", "[[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]", "[[Fluent引导工作流-Gap-Cover参数速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-泄漏检查与泄漏阈值设置流程

> 覆盖：《Ansys Fluent User's Guide》§4.12 Defining Leakage Thresholds（#L16417-#L16466）

## 目标与前提

在 Import Geometry and Part Management 任务中定义完所有 objects 后，原文建议确认没有大部件缺失、且各部件配合良好（《Ansys Fluent User's Guide》§4.12，`#L16419`）。例如导入的汽车几何缺少一扇车门会留下大洞，可能导致气流泄漏进车厢；缺失螺栓、密封胶等瑕疵会形成中等尺寸孔洞，这些孔洞可能大于初始局部尺寸控制能覆盖的范围，从而需要关闭的泄漏（`#L16419`）。任何缺失、错位部件或小缺陷都可能导致需要在本任务中识别并关闭的 leakages（`#L16427`）。

## 有序步骤

1. **是否处理泄漏**：在 `Would you like to close any leakages for your region(s)?` 字段选择——若模型需要定位并处理泄漏，选 `yes` 并按以下步骤操作；若没有泄漏问题，保持默认 `no`，点击 **Update** 并进入下一任务（`#L16429-#L16433`）。
2. **Name**：为泄漏阈值控制指定名称，或使用默认 `leakage-1`（`#L16435`）。
3. **Select By**：选择表格中区域的显示口径，可选 `object` 或已识别区域（identified region，如先前识别的 fluid、solid、void regions）；区域很多时有助于筛选（`#L16437`）。
4. **选择区域**：在列表中选择需要泄漏阈值控制的区域；可用 Filter Text 文本/正则或 Use Wildcard 通配符（`*`、`?`、`[]`、`^`、`|`、`&`）（`#L16439-#L16441`）。
5. **Maximum Leakage Size**：指定最大泄漏尺寸（`#L16443`）。
6. **Preview Leakages**：点击预览是否存在泄漏；若看到区域间发生泄漏，调整 **Maximum Leakage Size** 后再次点击 **Preview Leakages** 重建广义网格（generalized mesh），重复直到所有泄漏解决（`#L16445`）。
7. **Leakage Plane**（可选查看工具）：用滑条调整 `Location` 以可视化泄漏；`Orientation` 选 X、Y 或 Z 方向；用 `Flip` 翻转裁剪平面方向（`#L16451-#L16457`）。
8. 完成设置后点击 **Define Leakage Threshold**，进入下一任务（`#L16459`）。

![图4.32 Identifying Potential Leakages Within a Car](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图4.32%20Identifying%20Potential%20Leakages%20Within%20a%20Car.jpg)

图 4.32 展示在汽车几何中识别潜在泄漏的位置；它对应第 5–7 步设置阈值、执行 Preview Leakages 并用 Leakage Plane 检查内部的预览结果。

## 完成判据与注意

- **完成判据**：点击 **Preview Leakages** 反复调整后不再看到区域间泄漏，再点击 **Define Leakage Threshold** 提交任务（`#L16445`、`#L16459`）。
- **默认路径**：`Would you like to close any leakages...` 默认值为 `no`；无泄漏问题时点 **Update** 即可进入下一任务，不创建阈值控制（`#L16429-#L16433`）。
- **调整方式**：点击 **Revert and Edit** 修改后点 **Update**，或点 **Cancel** 取消更改（`#L16461`）。
- **可视化范围**：用图形窗口可视化图标查看结果时，Fluent Meshing 只显示为泄漏阈值所选的 object(s)（`#L16465`）。
- **抽取残句（未定项）**：`#L16425` 单独出现 “Therefore, max leakage size is between 0.6 and 2.”，在 Markdown 抽取中脱离前后图/文，量纲、适用几何与阈值判据均不完整，本页不把它当作 Maximum Leakage Size 的默认值或通用取值规则；原文也未在本节给出 Maximum Leakage Size 的默认数值或单位（`#L16425`、`#L16443`）。

## 适用范围与边界

- 本页只适用于 §4.12 的 **Defining Leakage Thresholds** 工作流任务及其界面字段（`#L16429-#L16465`）；不适用于用全局网格尺寸控制消除所有小孔洞，也不替代后续 Gap Cover 任务（见 [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]）。
- 原文指出中等孔洞可能大于初始 local size controls，因此本任务用于识别并关闭泄漏（`#L16419`）；是否选择 `yes` 取决于模型是否有泄漏问题，原文没有给出按几何尺寸自动判定的数值阈值（`#L16429`）。
- 本节仅图 4.32 为编号原书图，已引用；`整页图-p452_n` 等对话框截图未引用（`#L16421`、`#L16423`、`#L16447`）。通配符语法的完整体系见 [[Fluent引导工作流-通配符语法速查]]。

## 相关

- [[Fluent引导工作流-创建外流边界的任务流程]]：在同一工作流中建立外流计算域包络（§4.5）。
- [[Fluent引导工作流-偏差面识别流程]]：表面网格生成后识别 wrapped surface 与原几何偏差的流程（§4.22）。
- [[Fluent引导工作流-Add-Local-Sizing参数速查]]：泄漏孔洞可能大于初始 local size controls 时的尺寸控制键值（§4.15）。
- [[Fluent引导工作流-Update-Boundaries边界类型与操作速查]]：后续修改外表面边界名称与类型（§4.19）。
- [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]：Gap Cover 任务的添加位置与可用方法（§4.17）。
- [[Fluent引导工作流-Gap-Cover参数速查]]：间隙覆盖任务参数（§4.17）。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
