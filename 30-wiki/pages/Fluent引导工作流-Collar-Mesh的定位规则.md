---
type: concept
title: Fluent引导工作流-Collar-Mesh的定位规则
question: Fluent 引导工作流创建 Collar Mesh 时，Automatic 与 Numerical Inputs 分别用于什么？
description: 用户指南 §4.20.1：Automatic 选项只用于预览 collar mesh 的位置；实际位置必须用 Numerical Inputs 定义，可分别输入 X、Y、Z 数值。Collar Mesh 用于包覆几何的相交点。
aliases: [Create Collar Mesh Automatic, Numerical Inputs, collar mesh location, Automatic only preview]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.20
    lines: "#L16991-#L17114"
related: ["[[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]", "[[Fluent引导工作流-Component-Mesh创建参数速查]]", "[[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]", "[[Fluent引导工作流-孤儿单元的含义与成因]]", "[[Fluent引导工作流-Overset-供体优先级与检查参数速查]]", "[[Fluent重叠网格-拓扑约束与域连通性]]", "[[Fluent重叠网格-最佳实践与限制兼容性]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Collar-Mesh的定位规则

> 覆盖：《Ansys Fluent User's Guide》§4.20 Describing Overset Features（#L16991-#L17114）

## 定义

在 Fluent Meshing 的重叠网格工作流中，**collar mesh** 是围绕几何相交点（intersection point）生成的网格；工作流提示 **Create Collar Mesh** 任务时可添加到 workflow（《Ansys Fluent User's Guide》§4.20.1，`#L16993`、`#L17003`）。

## 单点断言：Automatic 只作预览，实际位置用 Numerical Inputs

**Collar Mesh 的 Automatic 选项只用于预览 collar mesh 的位置；要定义其实际位置，必须使用 Numerical Inputs 选项输入数值**（`#L17059`）。

| 选项 | 允许用途 | 不能替代什么 | 依据 |
|:--|:--|:--|:--|
| **Automatic** | 仅预览 collar mesh 的位置 | 不能定义最终实际位置 | `#L17059`；§4.1 `#L14914` |
| **Numerical Inputs** | 定义 collar mesh 的实际位置，分别给出 X、Y、Z 数值 | 不是只读预览 | `#L17055`、`#L17059` |

**依据**：§4.20.1 写明 “you should only use the Automatic option to preview the location of the collar mesh, but you will use the Numerical Inputs option to define the actual location”（原文大意：Automatic 仅用于预览 collar mesh 位置，实际位置用 Numerical Inputs 定义），并列出 Numerical Inputs 的 X、Y、Z 三个数值输入（`#L17055`、`#L17059`）。§4.1 的 Collar Mesh 帮助也重申相同规则（`#L14914`）。

**图示**：

![图4.34 A Collar Mesh for a Propeller and Hub Geometry](../../20-md/流体仿真/Ansys%20Fluent%20User's%20Guide_Ansys_2024%20R2_2024---图片/图4.34%20A%20Collar%20Mesh%20for%20a%20Propeller%20and%20Hub%20Geometry.jpg)

图 4.34 展示螺旋桨与轮毂几何上的 collar mesh；结合前文规则，图中网格的实际位置应由 Numerical Inputs 的坐标定义，而不能仅凭 Automatic 预览就当作已定位。

## 适用范围与边界

- **适用对象**：§4.20.1 的 **Create Collar Mesh** 任务。“Automatic 仅预览、Numerical Inputs 定义实际位置”是位置输入规则，不推广到其它任务（`#L17059`）。
- **Creation Method**：该任务提供 Intersected Objects、Intersected Zones、Edge Based Collar、Existing 四种方法（`#L17031-#L17037`）；本页不把定位规则细化为各方法专属操作。
- **Total Thickness 是另一个独立结论**：默认值与可指定时机见 [[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]（`#L17053`）。
- **Component Mesh 不在本页**：§4.20.2 讨论的是围绕组件的 Component Mesh，不是 collar mesh 的位置输入（`#L17069-#L17108`）。
- **原始版式**：§4.20 中的对话框截图为界面整页图，本页只引用与原书图号对应的图 4.34（`#L17073`）。

## 相关

- [[Fluent引导工作流-Collar-Mesh的Total-Thickness默认值]]：同一任务的 Total Thickness 默认值（P-01）。
- [[Fluent引导工作流-连续与阶梯边界层对挡板和非流形的适用规则]]：边界层后处理方法选择（P-05）。
- [[Fluent引导工作流-孤儿单元的含义与成因]]：重叠网格中 orphan cells 的成因（P-01）。
- [[Fluent引导工作流-Overset-供体优先级与检查参数速查]]：供体优先级与重叠检查参数（P-04）。
- [[Fluent重叠网格-拓扑约束与域连通性]]：重叠网格拓扑/域连通性背景。
- [[Fluent重叠网格-最佳实践与限制兼容性]]：重叠网格实践与限制背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
