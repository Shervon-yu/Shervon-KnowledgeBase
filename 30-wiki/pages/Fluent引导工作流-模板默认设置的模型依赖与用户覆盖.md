---
type: concept
title: Fluent引导工作流-模板默认设置的模型依赖与用户覆盖
question: Fluent 引导工作流保存的 .wft 模板和 journal 中，默认设置与用户显式改过的设置在新模型上是否保持？
description: 依据 §2.11：工作流文件（.wft）或 journal 中所有默认设置都是基于模型的（model-based），应用到新模型时默认值会改变；但用户显式改过的设置值会作为用户设置跨不同模型保留。
aliases: [model-based settings, 默认设置, 用户设置, 跨模型保留, .wft设置]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.11
    lines: "#L11838-#L11859"
related: ["[[Fluent引导工作流-旧版journal与wft模板的兼容界限]]", "[[Fluent journal录制-TUI版本兼容指令set-tui-version]]", "[[Fluent引导工作流-模板保存加载与任务编辑数据速查]]", "[[Fluent引导工作流-标准journal只记录改动值]]", "[[Fluent引导工作流-编辑数据保存三档选项的行为]]", "[[Fluent涡轮工作流-首选项与任务编辑数据保存]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-模板默认设置的模型依赖与用户覆盖

> 覆盖：《Ansys Fluent User's Guide》§2.11 Saving and Loading Workflows（#L11838-#L11859）。页型：P-01 断言页。

## 单点断言

**在 Fluent 引导工作流保存的工作流文件（`.wft`）或 journal 中，所有默认设置都是基于模型的（model-based）：把该工作流文件/journal 应用到新模型时，默认设置值会随模型改变；但用户**显式修改过**的设置值会作为用户设置（user settings）在不同模型之间保留**（§2.11，`#L11858`）。

## 依据

- **两类设置的区别**（`#L11858`）：

| 设置类别 | 新模型上是否保持 | 依据 |
|:--|:--|:--|
| 未改动的默认设置 | 默认值随模型改变（默认设置是 model-based） | `#L11858` |
| 用户显式修改过的设置值 | 作为 user settings 跨多个模型保留 | `#L11858` |

- **适用范围**：原文明确包括工作流文件（workflow files，§2.11 中保存为 `*.wft`，`#L11856`）与 journal（`#L11858`）。
- **同节上下文**：工作流可通过 Save/Load Workflow 保存/加载为自定义模板（`#L11840-#L11846`）；写 mesh 文件时当前工作流随 mesh 保存（`#L11848`）；`.wft` 模板包含当前发行版本号（2024 R2 为 `"24.2"`，`#L11856`）。这些保存/加载与版本细节归 [[Fluent引导工作流-模板保存加载与任务编辑数据速查]]，不在本页重复展开。

## 适用范围与边界

- 本页只断言**默认 vs 显式用户设置的保留规则**（`#L11858`）；原文没有给出“哪些属于显式修改”的操作判定、模型改变时默认值变化的具体算法，也没有列出例外项，不补充。
- 此处“保留”指用户设置跨模型保留，不等于跨版本兼容：2020 R1 之前创建的旧 journal/.wft 因 zone 名称变化可能不能工作，见 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]。
- 工作流内标准 journal “仅记录改动值”记录策略见 [[Fluent引导工作流-标准journal只记录改动值]]；它解释工作流 journal 更短更干净，与本页“显式用户设置跨模型保留”是不同维度。
- 涡轮机械（Turbo）工作流的模板首选项与任务编辑数据有对应但独立的章节（§14.1.14–§14.1.15），见 [[Fluent涡轮工作流-首选项与任务编辑数据保存]]；不要把两者的行号/默认值互引。
- 原书截图/UI 控件不承载本页结论，不嵌入。

## 相关

- [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]：旧版 journal/.wft 因 zone 名称变化不能工作的兼容界限。
- [[Fluent journal录制-TUI版本兼容指令set-tui-version]]：TUI 版本提示兼容行（与模型默认设置无关）。
- [[Fluent引导工作流-模板保存加载与任务编辑数据速查]]：模板保存/加载、任务编辑数据复制与 `.wft` 版本号查表。
- [[Fluent引导工作流-标准journal只记录改动值]]：工作流内标准 journal 仅记改动值。
- [[Fluent引导工作流-编辑数据保存三档选项的行为]]：编辑已完成任务时 mesh 数据保存档位及回退后果。
- [[Fluent涡轮工作流-首选项与任务编辑数据保存]]：Turbo 工作流相似而独立的保存/首选项页。
- [[Fluent文件IO网格与FluentMeshing限制]]：文件 I/O 与网格模式限制总览。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
