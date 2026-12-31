---
type: concept
title: FluentExecuteCommands-When选项与执行时机速查
question: Fluent 的 Execute Commands 对话框里 Execute Repeatedly/Once/At End 三种执行方式与 When 下拉的 Iteration、Time Step、Flow Time、Adjoint Iteration、Design Iteration 各在什么时机执行、哪些可用？
description: 依据《Ansys Fluent User's Guide》2024 R2 §36.17，Execute Commands 在 Solution→Calculation Activities→Execute Commands→New... 定义…
aliases: [Execute Commands, 执行命令, When 选项, Execute Repeatedly, Execute At End, 计算中执行宏]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §36.17
    lines: "#L106794-#L106943"
related: ["[[Fluent自动初始化与算例修改-设置顺序与重置口径]]", "[[Fluent收敛条件-Res-m报告定义残差与停止判定]]", "[[Fluent梯度优化器-设计迭代与步长策略]]", "[[Ansys Fluent User's Guide]]", "[[Fluent求解动画-存储类型与回放导出速查]]"]
supersedes: []
updated: 2026-12-31
---

# FluentExecuteCommands-When选项与执行时机速查

> 页型：P-04 查表页（界面键→行为/可用条件）。覆盖 §36.17（`#L106794-#L106943`）。

## 查询对象与口径

- **对象**：Solution → Calculation Activities → Execute Commands → New...（`#L106796-#L106802`）；用于在计算过程中的指定间隔执行命令（例如若干迭代后按梯度标 register 再自适应网格）（`#L106796`）。
- **口径**：若只需自动保存 case/data、导出瞬态解文件、瞬态颗粒历史文件，原文明确应使用 Calculation Activities 任务页已有选项，而不是 Execute Commands（`#L106798-#L106800`、`#L106940-#L106942`）。
- 管理入口：Solution → Calculation Activities → Execute Commands Manager...（`#L106876`）。

## 键值表（对话框字段/选项）

| 键 | 取值 / 行为 |
|---|---|
| Active | 勾选 → 计算期间执行；可定义多条命令，只启用子集（`#L106808`） |
| Name | 命令名称（`#L106810`） |
| Execute Repeatedly → Every | 重复间隔数值；配 When 选单位（`#L106812-#L106814`）；例：Every 10 + When Iteration 即每 10 迭代执行一次（`#L106830`） |
| When = Iteration | 按迭代计（稳态/瞬态均可用）（`#L106814`） |
| When = Time Step | 仅非稳态（unsteady）可用（`#L106814`） |
| When = Flow Time | 仅非稳态可用（`#L106814`） |
| When = Adjoint Iteration | 仅当对话框从 Gradient-Based Optimizer 或 Run Adjoint Calculation 对话框打开时可用（`#L106814`） |
| When = Design Iteration | 同上，仅在优化器/伴随计算上下文中可用（`#L106814`） |
| Execute Once → At + Number | 在指定第 N 个迭代/时间步等执行一次；When 选项同 Repeatedly（`#L106816`） |
| Execute At End | 仅在模拟结束时执行（`#L106818`） |
| Command 文本框 | 多行文本命令，或多条命令以换行分隔；或输入已定义宏名（`#L106820`、`#L107000`） |
| Reporting Interval 注意 | 若按迭代设间隔，Run Calculation 的 Reporting Interval 应保持默认 1（`#L106830`） |
| 文本命令有后续提示时 | 需在编辑命令时一并把提示答复写入命令；只问 yes/no 的问题默认 yes（§36.18，`#L107000-#L107020` 上下文） |
| 宏定义 | Execute Commands 对话框 Define Macro... → Define Macro（modal，完成前不允许其他操作）→ 输入宏名（如 adapt1）OK → 执行录制步骤 → End Macro（`#L106878-#L106900`） |
| 宏调用 | 控制台输入宏名（如 adapt1）即可执行；宏是简单的记录/回放，不知道记录时的状态，定义期间不要改目录；宏用到的 surface、变量等被调用时必须已定义（`#L106900-#L106910`） |
| 宏文件 | `file/write-macros` 保存当前所有宏；`file/read-macros` 读入宏文件（`#L106906-#L106908`） |
| 保存文件 | 在命令中保存文件时需在文件名中包含特殊字符以实现自动编号（Automatic Numbering of Files）；否则多次保存会重名（§36.17.2，`#L106912-#L106942`） |
| 启用/停用方程时 | 若命令会启用/停用某方程，必须关闭这些方程的收敛检查（`#L106820` 附近） |

## 未定项与例外

- Adjoint Iteration 与 Design Iteration 的确切语义见伴随优化器页 [[Fluent梯度优化器-设计迭代与步长策略]]：Design Iteration 在每次 design calculation 之后、动画/变形之前执行；Adjoint Iteration 在每次伴随推进前执行（§48.2.6）。
- 原文中 Execute Commands 的 When 下拉项在 §36.17 列出五种；Time Step/Flow Time 仅非稳态、Adjoint/Design Iteration 仅从相应对话框打开时可用（`#L106814`）。
- 若命令通过 `file/macro` 录制的宏改动方程或设置，需注意记录/回放不感知状态（`#L106900`）。

## 相关

- [[Fluent自动初始化与算例修改-设置顺序与重置口径]]
- [[Fluent收敛条件-Res-m报告定义残差与停止判定]]
- [[Fluent梯度优化器-设计迭代与步长策略]]
- [[Fluent求解动画-存储类型与回放导出速查]]
