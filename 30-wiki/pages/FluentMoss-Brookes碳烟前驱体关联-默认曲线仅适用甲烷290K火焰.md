---
type: concept
title: FluentMoss-Brookes碳烟前驱体关联-默认曲线仅适用甲烷290K火焰
question: Moss-Brookes 碳烟模型的用户自定义前驱体关联式（piecewise-polynomial）默认参数适用什么条件，如何定义？
description: 默认分段多项式前驱体关联仅对空气与燃料初始温度均为 290 K 的甲烷扩散火焰（乙炔为前驱体）有效；自定义时可给 constant 或分段多项式，每段 1–8 个系数、最多 3 段，须从最低混合物分数段依次定义，Fluent 不排序；Y_prec=ΣC_i f^{i-1}。
aliases: [soot precursor correlation, Moss-Brookes user correlation, 分段多项式前驱体]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §22.2.1.3.3
    lines: "#L76322-#L76378"
  - book: Ansys Fluent User's Guide
    section: §22.2.1.3
    lines: "#L76324-#L76340"
related: ["[[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]]", "[[Fluent碳烟模型启用与主燃烧耦合条件]]", "[[Fluent碳烟后处理变量与入口边界速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentMoss-Brookes碳烟前驱体关联-默认曲线仅适用甲烷290K火焰

> 覆盖：《Ansys Fluent User's Guide》§22.2.1.3.3（#L76322-#L76378）

## 定义

Moss-Brookes 模型可用 user-correlation 定义前驱体质量分数：Species Definition 组里选 Fuel species 并给 Fuel Carbon Number 与 Fuel Hydrogen Number（用于由氧化剂及燃料贡献的碳氢质量分数算混合物分数 f），前驱体质量分数随之写成 f 的函数（《Ansys Fluent User's Guide》§22.2.1.3.3 #L76324-#L76336）。

## 判据/规则（P-01 断言）

- **默认的分段多项式（piecewise-polynomial）前驱体曲线只对甲烷扩散火焰模拟有效，其中空气与燃料初始温度均设为 290 K，且假定乙炔为 soot precursor**（#L76338-#L76340）。
- 若不用默认值，应基于自己生成的层流 flamelet 剖面定义前驱体质量分数与混合物分数的关联；最好用 Species Model 对话框的 Steady Flamelet（或 equilibrium chemistry model）生成剖面；再用曲线拟合得到 constant 或 piecewise-polynomial（#L76342-#L76346）。
- 输入项：Fuel species、Fuel Carbon Number、Fuel Hydrogen Number；Molecular Weight of Precursor（默认值为乙炔）；Precursor Correlation 下拉可选 piecewise-polynomial（默认）或 constant（选 constant 就在伴随文本框输值）（#L76332-#L76336、#L76378）。

## 公式

每个混合物分数区间内，前驱体质量分数 $Y_{prec}$ 用多项式表示（原文式22.8；OCR 中 NC 与 f 的符号说明缺失，按上下文 NC 为系数个数、f 为混合物分数，标「OCR 待核」）：

|  |  |  |
|:---|:---:|---:|
| **符号式** | $Y_{prec}=\sum_{i=1}^{NC} C_i f^{i-1}$ | （22-7） |
| **文字式** | $\text{前驱体质量分数}=\sum_{i=1}^{NC}\text{多项式系数}_i\times\text{混合物分数}^{i-1}$ |  |

在 Piecewise-Polynomial Profile 对话框（Figure 22.10，GUI 图不引）中：Ranges 设分段数（式22.9 的默认值分 3 段，也是允许的最大值）；每段给 Minimum/Maximum 混合物分数与 Coefficients 个数（最多 8 个；1 个系数=常数 0 阶，2 个=线性 1 阶，依次类推）；再填各 Coefficients 值；Range 递增填下一段。**定义区间时必须从最低混合物分数段开始、按顺序到最高段，求解器不会替你排序**（#L76366-#L76376）。

默认分段多项式（原文式22.9，仅作默认值记录）：0≤f<0.0575 为二次多项式；0.0575≤f<0.128 为 6 次多项式；0.128≤f<1 为二次多项式（#L76354）。

## 适用范围与边界

- 默认值只服务特定甲烷扩散火焰；其他燃料或温度条件应重新拟合（#L76340、#L76342-#L76346）。
- 仅 Moss-Brookes 的 user-correlation 分支适用；用 species-list 分支时从物种列表选前驱体（#L76324-#L76326）。
- 模型总体选型与参数见 [[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]]。

## 相关

- [[Fluent碳烟模型选型-一步两步Moss-Brookes与矩方法]]
- [[Fluent碳烟模型启用与主燃烧耦合条件]]
- [[Fluent碳烟后处理变量与入口边界速查]]
- [[Ansys Fluent User's Guide]]
