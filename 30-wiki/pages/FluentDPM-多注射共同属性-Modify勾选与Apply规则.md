---
type: concept
title: FluentDPM-多注射共同属性-Modify勾选与Apply规则
question: Fluent 的 Set Multiple Injection Properties 对话框怎样修改多条注射的公共属性，哪些属性需先勾 Modify，为何必须按类别点 Apply，不能做输入参数限制是什么？
description: 依据 Fluent 2024 R2 用户指南 §24.3.22，说明 Injections 列表多选后点 Set... 打开 Set Multiple Injection Properties，只列出对所有所选注射都适用的类别；下拉/单选类属性直接选后 Apply，输入值/开关类属性须先点亮左侧 Modify 再设值，每类别都要点 Apply；未勾 Modify 的字段不生效；
aliases: [Set Multiple Injection Properties, Modify check button, multiple injections, 多注射设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §24.3
    lines: "#L80781-#L80848"
related: ["[[FluentDPM-注射类型与初始条件概述]]", "[[FluentDPM-随机轨道追踪-DRW与NumberofTries规则]]", "[[FluentDPM-空间与时间交错-默认值与StaggeringFactor语义]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# FluentDPM-多注射共同属性-Modify勾选与Apply规则

> 覆盖：《Ansys Fluent User's Guide》§24.3（#L78958-#L80879）

## 定义与入口

在 Injections 对话框多选两条及以上注射后点 **Set...**，打开的是 **Set Multiple Injection Properties** 对话框，用于一次设置共同属性（§24.3.22，`#L80781-#L80785`）。Injections Setup 列出的属性类别对应 Set Injection Properties 对话框内的标题（如 Particle Type、Stochastic Tracking）；**只列出对所选的每条注射都适用的类别**——所选注射全为同类型时可用类别更多，类型不同时可用类别更少（`#L80793`）。

**限制**：修改多条注射时**不能把任何属性定义为输入参数**；如需指定为输入参数，只能用单注射的 Set Injection Properties 对话框（`#L80795-#L80797`）。

## 修改规则：两类属性与 Modify 勾选

- **下拉列表/单选按钮类**：与单注射对话框一样直接选择，点 Apply（`#L80817-#L80831`）。
- **输入值/启用禁用选项类**：须先点亮该属性左侧的 **Modify** 勾选，使其生效后再设状态或数值；例：要启用随机轨道追踪，须先点亮 Stochastic Model 左侧 Modify，再在 Property 下勾 Stochastic Model；改 Number of Tries 同样先勾其左侧 Modify 再输新值（`#L80833-#L80839`）。
- **必须按类别点 Apply**：每个类别（如先 Point Properties 改流率、再 Stochastic Tracking 改参数）都要单独点 Apply 保存，Fluent 会在控制台报告更改（`#L80811-#L80815`）。
- **未勾 Modify 的属性不相关**：因为它不会在点 Apply 时被应用到所选注射；一旦为某属性启用 Modify，点 Apply 就会对所有所选注射修改该属性，出错时可能只能逐条回到单注射对话框修正（`#L80841-#L80843`）。

## 子集相关属性

可修改只对所选注射中一部分相关的属性：例如所选注射有的用随机轨道追踪、有的不用，启用 Random Eddy Lifetime 后点 Apply 只对使用随机轨道追踪的注射起作用，其余不受影响（`#L80845-#L80847`）。

## 相关

- [[FluentDPM-随机轨道追踪-DRW与NumberofTries规则]]：Stochastic Tracking 属性。
- [[FluentDPM-注射类型与初始条件概述]]：注射类型与属性。
- [[Ansys Fluent User's Guide]]：本书 sources 页。
