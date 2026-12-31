---
type: concept
title: Fluent引导工作流-通配符语法速查
question: Fluent 引导工作流列表过滤的 Use Wildcard 支持哪些通配符，各表示什么含义和示例？
description: 依据 §2.10：Use Wildcard 支持 *（前导元素零次或多次，如 in*、*in*）、?（单个未知字符，如 gr?y）、[]（开头字符/数字范围）、^（NOT）、|（OR）、&（AND）；本页为符号→含义/示例查表。
aliases: [Use Wildcard语法, 通配符语法, wildcard, 通配符符号]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §2.10
    lines: "#L11826-#L11836"
related: ["[[Fluent引导工作流-通配符录入对journal回放的影响]]", "[[Fluent引导工作流-可重复添加的任务]]", "[[Fluent引导工作流-旧版journal与wft模板的兼容界限]]", "[[Fluent journal录制-TUI版本兼容指令set-tui-version]]", "[[Ansys Fluent User's Guide]]"]
supersedes: []
updated: 2026-12-31
---

# Fluent引导工作流-通配符语法速查

> 覆盖：《Ansys Fluent User's Guide》§2.10 Filtering Lists and Using Wildcards 中通配符语法段（#L11826-#L11836）。页型：P-04 查表页。

## 查询对象与口径

- **查什么**：在 Fluent 引导工作流任务的多 zone/label 列表中，选择 **Use Wildcard** 选项后可输入的通配符表达式符号（键）及其含义/原书示例（值）。
- **范围**：仅 2024 R2 §2.10 列出的 6 类通配符（`#L11826-#L11836`）；用于列表过滤（多选区/标签），当使用 `?` 或 `*` 时匹配项会自动被选中（`#L11822`）。
- **查表所得符号**：`*`、`?`、`[]`、`^`、`|`、`&`。

## 键值表

| 通配符（键） | 含义 | 原书示例/说明 | 出处 |
|:--|:--|:--|:--|
| `*` | 前导元素出现零次或多次（zero or more occurrences of the preceding element） | `in*` 匹配以 `in` 开头的项；`*in*` 匹配包含 `in` 的项 | `#L11826` |
| `?` | 替代单个未知字符（substitutes for a single unknown character） | `gr?y` 匹配 `grey`、`gray` | `#L11828` |
| `[]` | 字符串开头的数字或字符范围（range of numbers or characters at beginning of string） | `[ot]` 匹配以 `o` 或 `t` 开头的项；`[a-z]` 表示字符范围；`[0-9]` 表示首位为数字 | `#L11830` |
| `^` | 布尔 NOT（取反） | `^*in*` 匹配不包含 `in` 的任何项 | `#L11832` |
| `\|` | 布尔 OR | `*part*\|*solid*` | `#L11834` |
| `&` | 布尔 AND | `*part*&*solid*` | `#L11836` |

## 例外与未定项

- **只列符号与含义/示例**：`#L11826-#L11836` 只给出各符号的语义和上述示例；对 `|`、`&` 未给出匹配结果清单，对大小写敏感性、转义语法、嵌套组合优先级未说明，不补充、不臆测。
- **`[]` 的位置限定**：原书说它表示字符串**开头**的数字或字符范围（`#L11830`），不能当作任意位置字符集使用。
- **与录制/回放的关系**：Use Wildcard 录入的 journal 捕获的是通配符本身，回放时动态纳入所有匹配项（如 `in*`），而默认 Filter Text 只记录显式选中项（如 `in1`、`in2`）；该选型对照见 [[Fluent引导工作流-通配符录入对journal回放的影响]]（`#L11822`、`#L11824`）。
- **不属本表内容**：普通 journal/transcript 的记录范围见 [[Fluent会话记录-journal与transcript的范围差异]]；工作流旧版 journal/.wft 因 zone 名变化的兼容界限见 [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]；TUI 版本兼容行见 [[Fluent journal录制-TUI版本兼容指令set-tui-version]]。原书截图/界面不承载本表，不嵌入。

## 相关

- [[Fluent引导工作流-通配符录入对journal回放的影响]]：Use Wildcard 与 Filter Text 对 journal 捕获和回放的选型对照。
- [[Fluent引导工作流-可重复添加的任务]]：可多次添加的工作流任务清单。
- [[Fluent引导工作流-旧版journal与wft模板的兼容界限]]：旧版工作流 journal/.wft 兼容限制。
- [[Fluent journal录制-TUI版本兼容指令set-tui-version]]：journal 录制自动写入的 TUI 版本提示兼容行。
- [[Ansys Fluent User's Guide]]：本书章节地图与出处。
