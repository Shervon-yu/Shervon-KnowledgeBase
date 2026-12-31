---
type: concept
title: Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系
question: Fluent 引导工作流 Contact Patch 的 Offset Distance 与补片加厚后的厚度是什么关系，负值如何解释？
description: 用户指南 §4.16：Contact Patch 的 Offset Distance 是补片几何到地面区的距离，补片几何会按该值的两倍加厚；允许取负值以施加相反/翻转方向，但接触与相交仍须按该距离发生。
aliases: [Contact Patch, Offset Distance, contact patch geometry, 接触补片, 补片厚度]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §4.16
    lines: "#L16691-#L16736"
related: ["[[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]", "[[Fluent引导工作流-自动检测区域的默认填充与边界层]]", "[[Fluent引导工作流-零厚度几何的加厚方向规则]]", "[[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]", "[[Fluent网格质量评价指标]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-Contact-Patch的Offset-Distance与补片厚度关系

> 覆盖：《Ansys Fluent User's Guide》§4.16 Creating Contact Patches（#L16691-#L16736）

## 定义

两个对象之间的接触区域（例如轮胎与路面）包含难以捕获的锐角；**Create Contact Patch** 把接触面周围局部区域做成一个“patch（补片）”，以规避接触区网格划分困难（《Ansys Fluent User's Guide》§4.16，`#L16693`）。设置时给出潜在接触源、潜在接触目标以及 **Offset Distance**（`#L16711-#L16713`）。

## 单点断言与计算式

**Offset Distance 被定义为补片几何到地面区（ground zone）的距离；补片几何会被加厚为该值的两倍**（“the patch geometry will be thickened by twice this value”）（`#L16713`）。

|  |  |  |
|:---|:---:|---:|
| **符号式** | $h_{\mathrm{patch}}=2\,\delta_{\mathrm{off}}$ | （4.16-1） |
| **文字式** | $\text{补片厚度}_{\text{【长度单位】}}=2\times\text{偏置距离}_{\text{【长度单位】}}$ |  |

**符号说明**：$h_{\mathrm{patch}}$ 为加厚后的补片几何厚度；$\delta_{\mathrm{off}}$ 为 Offset Distance，即补片几何到 ground zone 的距离；系数 2 来自原文 “thickened by twice this value”。两量取同一模型长度单位，手册该句未指定单位，本页不擅自换算（`#L16713`）。

## Offset Distance 取负值的含义

原文完整表述：允许取负值以施加相反/翻转方向（to apply opposite/flipped direction），但接触与相交仍需基于该距离发生（however, contact and intersection needs to occur based on this distance）（`#L16713`）。

- 负值不是把加厚倍数改成负值，而是**把方向反过来**（`#L16713`）。
- 即使取负值，仍必须满足**接触与相交按该距离发生**这一几何前提（`#L16713`）。
- **Flip** 是补片创建到相反方向的另一个按钮（`#L16729`），与 Offset Distance 取负值不是同一个控件。

## 适用范围与边界

- 断言仅针对 **Create Contact Patch** 的 **Offset Distance** 与补片几何厚度；不涵盖 Contact Patch 的其它参数或其它任务的 Offset Distance（如 Add Thickness 的加厚方向见 [[Fluent引导工作流-零厚度几何的加厚方向规则]]）。
- 原文只给出“两倍该值”的线性关系与负值方向语义，没有给出 Offset Distance 的默认值或取值范围（`#L16713`）。
- 本节其余控件（Defeaturing Size、Feature Angle、Patch Hole 等）属界面设置说明，不在本页单点结论内，见 §4.16 原文（`#L16715`、`#L16725`、`#L16727`）。

## 相关

- [[Fluent引导工作流-Gap-Cover任务的位置与方法约束]]：另一种补缝任务的位置/数量/方法约束。
- [[Fluent引导工作流-自动检测区域的默认填充与边界层]]：接触区补片之后的区域默认属性。
- [[Fluent引导工作流-零厚度几何的加厚方向规则]]：Add Thickness 的 Offset Distance 正负与法向规则。
- [[Fluent引导工作流-OffsetSurface局部加密的自动尺寸控制]]：Offset Surface 偏置距离与自动尺寸控制示例。
- [[Fluent网格质量评价指标]]：接触区网格质量评价背景。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
