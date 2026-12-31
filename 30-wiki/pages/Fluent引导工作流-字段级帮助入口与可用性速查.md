---
type: concept
title: Fluent引导工作流-字段级帮助入口与可用性速查
question: Fluent 引导工作流字段级帮助如何打开、能查什么，在哪些平台或环境下不可用，对 OpenGL 有何要求？
description: 依据 §2.13 与 §2.2：字段级帮助通过悬停字段旁并点击暴露的帮助图标打开，可查工作流及任务的通用/专用文档且不离开工作流；Linux、ACT 不可用，需 OpenGL≥2.1 且为加速图形，且并非所有字段都提供。
aliases: [field-level user assistance, 字段级帮助, task-specific documentation, 工作流帮助图标, Getting Help for Workflow Tasks]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.13
    lines: "#L11934-#L11939"
  - book: Ansys Fluent User's Guide
    section: §2.2
    lines: "#L11670-#L11670"
related: ["[[Fluent引导工作流-旧版journal与wft模板的兼容界限]]", "[[Fluent界面显示与图形驱动已知限制]]", "[[Fluent引导工作流-任务进度与高级选项提示速查]]", "[[Fluent引导工作流-任务树右键操作与对象预览速查]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-字段级帮助入口与可用性速查

> 覆盖：《Ansys Fluent User's Guide》§2.13 Getting Help for Workflow Tasks（#L11934-#L11939）与 §2.2 Limitations of the Fluent Guided Workflows（#L11670）。页型：P-04 查表页。

## 查询对象与口径

- **键**：引导工作流字段级帮助的入口动作、可查文档范围、覆盖字段范围，以及运行平台/图形环境限制。
- **值**：§2.13 与 §2.2 原文规定的操作、文档对象与可用性边界。
- **口径**：2024 R2；本页只收录字段级帮助（field-level user assistance）的入口与边界，不展开 §2.2 的旧版 journal/`.wft` 兼容规则（见 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]）。

## 键值表

| 查询键 | 对应值/行为 | 出处 |
|:---|:---|:---|
| **打开方式（入口）** | 鼠标悬停在字段旁边，点击字段暴露出的帮助图标（field's exposed help icon） | #L11936 |
| **可访问的文档** | 工作流及关联任务的通用文档与任务专用文档（general and task-specific documentation for the workflows and the associated tasks），按字段获取 | #L11936 |
| **是否需离开工作流** | 不需要离开工作流即可使用 | #L11936 |
| **覆盖哪些字段** | 工作流中**许多字段**提供该字段级帮助，但**并非全部字段**都可用 | #L11670 |
| **Linux 平台** | **不可用** | #L11670 |
| **使用 ACT 时** | **不可用** | #L11670 |
| **图形/OpenGL 要求** | 需要 **OpenGL 2.1 或更高版本**，并启用**加速图形（accelerated graphics）** | #L11670 |

## 例外与未定项

- 原文没有给出具体哪些字段缺失字段级帮助的完整清单，也未给出 Linux/ACT 下的替代文档入口；本页不补猜。
- 原文没有列出 ACT 的完整英文展开或版本范围；“when using ACT”按原词记为 ACT 环境。
- OpenGL 版本要求与图形驱动限制的关系：§2.2 只规定 OpenGL ≥ 2.1 且为 accelerated graphics；其他图形驱动/远程显示已知限制见 [[Fluent界面显示与图形驱动已知限制]]，不混入本表。
- 本页为纯查询键值表，无原书编号插图需引用。

## 相关

- [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]：§2.2 的旧版 zone 名称与 journal/`.wft` 兼容规则。
- [[Fluent界面显示与图形驱动已知限制]]：图形驱动、远程显示与 OpenGL 相关界面已知限制。
- [[Fluent引导工作流-任务进度与高级选项提示速查]]：任务更新进度显示与 Advanced Options 展开语义。
- [[Fluent引导工作流-任务树右键操作与对象预览速查]]：任务树右键操作与对象预览入口。
- [[Ansys Fluent User's Guide]]：§2.13、§2.2 原文。
