---
type: concept
title: Fluent引导工作流-Collar-Mesh的Total-Thickness默认值
question: Fluent 引导工作流 Collar Mesh 的 Total Thickness 默认值是多少，何时可以指定？
description: 用户指南 §4.20.1：Total Thickness 的默认值对应四倍 Max Cell Size；当 Creation Method 选择 Intersected Objects 或 Edge Based Collar 时，可以指定该厚度值。
aliases: [collar mesh Total Thickness, collar total thickness default, four times Max Cell Size, Intersected Objects, Edge Based Collar]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.20
    lines: "#L16991-#L17114"
related: ["[[Fluent引导工作流-Collar-Mesh的定位规则]]", "[[Fluent引导工作流-Component-Mesh创建参数速查]]", "[[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]", "[[Fluent引导工作流-孤儿单元的含义与成因]]", "[[Fluent引导工作流-Overset-供体优先级与检查参数速查]]", "[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Fluent重叠网格-最佳实践与限制兼容性]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Collar-Mesh的Total-Thickness默认值

> 覆盖：《Ansys Fluent User's Guide》§4.20 Describing Overset Features（#L16991-#L17114）

## 定义

**Total Thickness** 是 Create Collar Mesh 任务的一个输入字段，用于指定 collar mesh 的总厚度（《Ansys Fluent User's Guide》§4.20.1，`#L17053`）。同节另有独立的 **Max Cell Size** 字段（`#L17039`）。

## 单点断言：默认值等于四倍 Max Cell Size，且仅在两种 Creation Method 下可指定

**Total Thickness 的默认值对应四倍 Max Cell Size；只有把 Creation Method 选为 Intersected Objects 或 Edge Based Collar 时，才可以自行指定该值**（`#L17053`）。

| 项目 | 内容 | 依据 |
|:--|:--|:--|
| 默认值 | 对应 **4 × Max Cell Size** 的厚度（“corresponds to a total thickness of four times the Max Cell Size”） | `#L17053` |
| 可指定的 Creation Method | **Intersected Objects**、**Edge Based Collar** | `#L17053` |
| Max Cell Size | 独立字段，默认厚度以其为基准 | `#L17039`、`#L17053` |
| 原文未给出 | 另两种 Creation Method（Intersected Zones、Existing）下的默认值或指定规则；本页不把它们套用为 4×Max Cell Size | `#L17031-#L17037`、`#L17053` |

**依据**：§4.20.1 原文说明 Total Thickness “corresponds to a total thickness of four times the Max Cell Size, which you can specify when the Creation Method is chosen as either Intersected Objects or Edge Based Collar”（`#L17053`）。该默认值是以 Max Cell Size 为基准的倍数关系，不是固定长度常数。

## 适用范围与边界

- **对象**：仅限 §4.20.1 的 **Create Collar Mesh** 任务字段 Total Thickness（`#L17053`）；§4.1 的 Collar Mesh 帮助也提示可指定 Total Thickness（`#L14902` 所在段落，OCR 有 `~!00` 等瑕疵，本页仅以 §4.20.1 为据）。
- **方法限定**：可指定条件只写 Intersected Objects 与 Edge Based Collar 两种；其它 Creation Method 未在原文说明，不做外推（`#L17053`）。
- **位置输入是另一条独立结论**：Automatic 仅预览、Numerical Inputs 定义实际位置，见 [[Fluent引导工作流-Collar-Mesh的定位规则]]（`#L17059`）。
- **不是边界层层数/厚度**：Total Thickness 属于 collar mesh 任务；不要与边界层 Total Thickness/Number of Layers 等参数混用（`#L17053`）。
- **原始版式**：§4.20 中的对话框截图为整页界面图，本页不引用；本节图 4.34 为 collar mesh 示意，已用于定位规则页（`#L17073`）。

## 相关

- [[Fluent引导工作流-Collar-Mesh的定位规则]]：Automatic 仅预览与 Numerical Inputs 定位规则（P-01）。
- [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]：边界层方法选型（P-05）。
- [[Fluent引导工作流-孤儿单元的含义与成因]]：orphan cells 的两类成因（P-01）。
- [[Fluent引导工作流-Overset-供体优先级与检查参数速查]]：Donor Priority 与检查选项（P-04）。
- [[Fluent重叠网格-拓扑约束与域连通性]]：重叠网格背景。
- [[Fluent重叠网格-最佳实践与限制兼容性]]：重叠网格实践背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
