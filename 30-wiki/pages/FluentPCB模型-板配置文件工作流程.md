---
type: howto
title: FluentPCB模型-板配置文件工作流程
question: 用 Ansys Icepak 的 Board Configuration File 走 Fluent PCB 模型需要哪些文件、thread_id 有何要求、Set Up 后自动做什么，TUI 如何使用？
description: 依据 §16.6.2–16.6.2.1，板配置文件工作流需先把 Icepak 的 .cas 附加到当前 Fluent case/mesh，另需 board_config.dat、金属份额 .cond，以及可选功率图 .prof（Include Powermap Distribution，.prof 文件名须列在 board_config.dat 末尾）；
aliases: [PCB model board configuration workflow, board_config.dat, .cond .prof PCB]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §16.6.2 PCB Model Workflow with Board Configuration File
    lines: "#L67861-#L67943"
related:
  - "[[FluentPCB模型-ECAD文件工作流程]]"
  - "[[FluentPCB模型-材料subst物性口径与设置保存]]"
  - "[[FluentPCB模型-材料支持与网格平台前提]]"
supersedes: []
updated: 2026-12-31
---

# FluentPCB模型-板配置文件工作流程

## 所需文件（§16.6.2，`#L67861-#L67881`）

- Ansys Icepak 工程的 case 文件 `.cas`：**须先附加（append）到当前 Fluent case/mesh** 后再执行本工作流（`#L67865`）。
- Ansys Icepak 的板配置文件 `board_config.dat`（`#L67867`）。
- Ansys Icepak 的金属份额文件 `.cond`（`#L67869`）。
- 功率分布图（可选）需 Ansys Icepak 的功率 profile 文件 `.prof`（`#L67871-#L67873`）。
- **thread_id 对应**：`board_config.dat` 中指定的每个 thread_id 必须与 Fluent 中 PCB cell zone 的 thread 匹配（`#L67877`）。
- 若同时读 ECAD 网格与 MCAD 网格，须在两套独立网格 zone 间建合适 interface（`#L67881`）。

## 步骤（§16.6.2.1，`#L67883-#L67943`）

1. 在 PCB Model 对话框选 `Board Configuration File`（图 16.93），点 `Read...` 选择板配置文件 `board_config.dat`（`#L67893`）。
2. 需要功率图时勾 `Include Powermap Distribution`，并确保相应 `.prof` 文件在工作目录且在 `board_config.dat` 末尾列出（例：三个功率文件 power-01.prof、power-02.prof、power-03.prof 均写在文件末尾）（`#L67895-#L67899`）。
3. 点 `OK`；Fluent 根据板配置文件自动载入并配置相应文件（`#L67901-#L67903`）。
4. 必要时点 `Revert PCB Zones` 撤销受影响 zone 的全部 PCB 设置（弹框确认）（`#L67905`）。
5. Fluent 自动创建新固体材料 `subst`，默认赋给 PCB cell zones（`Setup → Materials → Solid → subst`）（`#L67907-#L67911`）；其物性自动定义见 [[FluentPCB模型-材料subst物性口径与设置保存]]。随后可初始化并求解（`#L67933-#L67937`）。

## TUI 入口（`#L67939-#L67943`）

- `define/models/addon-module` 输入 `12` 选 PCB Model，再输入 `2` 选 Board Configuration File 工作流并按提示操作。

## 相关

- [[FluentPCB模型-ECAD文件工作流程]]
- [[FluentPCB模型-材料subst物性口径与设置保存]]
- [[FluentPCB模型-材料支持与网格平台前提]]
