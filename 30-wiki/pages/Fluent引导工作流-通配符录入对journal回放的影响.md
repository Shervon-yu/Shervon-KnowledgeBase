---
type: concept
title: Fluent引导工作流-通配符录入对journal回放的影响
question: Fluent 引导工作流中 Use Wildcard 与 Filter Text 录入的 journal 在回放时有何不同？
description: 依据 §2.10：Use Wildcard 录入时 journal 记录通配符（如 in*），回放会动态纳入所有匹配的标签/zone；Filter Text 录入的 journal 只记录当时显式选中的具体项（如 in1、in2），回放更静态、灵活性更低。
aliases: [Use Wildcard, Filter Text, journal回放, 通配符录制, 动态选择]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.10
    lines: "#L11820-#L11837"
related: ["[[Fluent引导工作流-通配符语法速查]]", "[[Fluent journal录制-TUI版本兼容指令set-tui-version]]", "[[Fluent会话记录-journal与transcript的范围差异]]", "[[Fluent引导工作流-其他首选项与默认值速查]]", "[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent文件IO网格与FluentMeshing限制]]", "[[Fluent批处理运行与ExitOnError]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-通配符录入对journal回放的影响

> 覆盖：《Ansys Fluent User's Guide》§2.10 Filtering Lists and Using Wildcards（#L11820-#L11837）。页型：P-05 选型对照页。

## 选择任务与约束

多个 Fluent 引导工作流任务提供列表（多个 zone 或 label 多选）；默认是 **Filter Text** 下拉框，可输入文本/表达式（`*`、`?`、`[]` 等），也可在下拉框选择 **Use Wildcard** 选项并用通配符表达式筛选；使用 `?` 或 `*` 时匹配的列表项会被自动选中（§2.10，`#L11822`）。两种录入方式决定 journal 里记下的是通配符还是当时的显式选中项，从而决定回放行为（`#L11824`）。本节规则只针对工作流任务的列表选择；普通 journal 的录制规则见 [[Fluent会话记录-journal与transcript的范围差异]]。

## 候选×准则对照

| 准则 | Use Wildcard | Filter Text（默认） | 出处 |
|:--|:--|:--|:--|
| 录入内容 | 使用通配符表达式；`?`/`*` 匹配项会自动选中 | 默认下拉框，输入文本/表达式；选中/录入当时的具体项 | `#L11822` |
| journal 捕获内容 | 捕获所用**通配符本身**（例：`in*`） | 只记录当时**显式选中**的标签/zone（例：`in1`、`in2`） | `#L11824` |
| 回放时选择范围 | 运行时**动态**考虑所有匹配该通配符字符串的标签与 zone（例：`in*` 覆盖回放时所有以 `in` 开头的匹配项） | 仅回放记录中的具体显式项 | `#L11824` |
| 适应性 | 动态，可随模型/命名变化纳入新增匹配项 | 更静态、灵活性更低 | `#L11824` |
| 使用前提 | 需在下拉框选择 Use Wildcard 选项 | 默认方式 | `#L11822` |

## 推荐分支

- **希望同一 journal 在模型标签增加/改名后仍自动覆盖所有匹配项**：用 **Use Wildcard** 录入（`#L11824`）；但回放范围是所有匹配项，需先确认不会误纳入不希望选择的 zone/label。
- **希望每次回放固定作用于录制时选定的具体项、不受后来新增同名模式项影响**：用 **Filter Text** 录入（`#L11824`）；代价是更静态、不够灵活。
- **只需查各通配符符号含义与示例**：见 [[Fluent引导工作流-通配符语法速查]]（本页只讲录入方式对 journal 回放的影响）。
- **旧工作流 journal/.wft 因 zone 名称变化失效**：见 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]；与 Use Wildcard 动态匹配不是同一机制。

## 验证与检查

- 录制前确认列表过滤框处于 Use Wildcard 还是 Filter Text；录制后在 journal 中应看到 `in*` 形式通配符（Use Wildcard）还是 `in1`、`in2` 具体项（Filter Text）（`#L11824`）。
- 回放前核对当前模型中匹配通配符字符串的全部标签/zone 集合，特别是新增或改名项；Filter Text 模式则核对具体项是否仍存在。
- 通配符 `*`、`?`、`[]`、`^`、`|`、`&` 的语义和原书示例见 [[Fluent引导工作流-通配符语法速查]]；`?`/`*` 会自动选中匹配项（`#L11822`），其余符号示例只列于语法页，不在此扩展。
- 首选项影响录制内容/保存数据时见 [[Fluent引导工作流-其他首选项与默认值速查]]；本页不涉及自动 Transcript。

## 适用范围与边界

- 本页只对照 §2.10 的 **Use Wildcard vs Filter Text 录入对 journal 捕获与回放的影响**（`#L11822`、`#L11824`）；通配符语法、符号示例与边界归 P-04 查表页 [[Fluent引导工作流-通配符语法速查]]。
- 原文没有说明正则表达式、大小写敏感、转义字符等更细规则；不补充。也没有说 Use Wildcard 会改变任务的其他设置。
- 本页的“动态”仅指回放时按通配符字符串重新匹配标签/zone（`#L11824`），不是按包围盒识别 zone 的机制（后者见 §2.3 `#L11702`）。

## 相关

- [[Fluent引导工作流-通配符语法速查]]：`*`、`?`、`[]`、`^`、`|`、`&` 的含义与示例查表。
- [[Fluent journal录制-TUI版本兼容指令set-tui-version]]：录制 journal 自动写入的版本兼容行。
- [[Fluent会话记录-journal与transcript的范围差异]]：普通 journal 与 transcript 的记录范围/回放/选型。
- [[Fluent引导工作流-其他首选项与默认值速查]]：工作流首选项、显示与任务编辑数据。
- [[Fluent引导工作流-可重复添加的任务]]：Run Custom Journal 等可重复任务清单。
- [[Fluent文件IO网格与FluentMeshing限制]]：网格模式 I/O 与文件限制总览。
- [[Fluent批处理运行与ExitOnError]]：批处理运行与离群/出错继续规则。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
