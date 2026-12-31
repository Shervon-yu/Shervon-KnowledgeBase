---
type: concept
title: Fluent自动保存解的管理-Solution Files对话框
question: Fluent 的 Solution Files 对话框如何列出、读取、删除自动保存的解，读回旧解后继续计算会怎样，Workbench 下又怎样恢复丢失的最新解？
description: 说明 File→Solution Files 对话框按迭代号或时步/流动时间列出 Autosave 生成的解、当前位置标 current、一次只能读一个文件、读回较早解后继续计算会移除更晚的解、当前已加载文件不能删除但多选时会跳过；并给出 Workbench 下 Recover Missing Solution 的两个恢复目录。
aliases: [Fluent Solution Files, Fluent解文件管理, Fluent Recover Missing Solution, Fluent读取自动保存解]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §3.20 Managing Solution Files
    lines: "#L33489-#L33514"
related:
  - "[[Fluent自动保存-命名与保留规则]]"
  - "[[Fluent文件读写-快捷约定与自动编号]]"
  - "[[Fluent检查点与保存退出流程]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# Fluent自动保存解的管理-Solution Files对话框

> 覆盖：《Ansys Fluent User's Guide》§3.20（#L33489-#L33514）。页型：P-04 查表页。

## 查询对象与口径
本页按离散键逐项汇总原文口径：键为下列分节标题与表首列，值为对应操作、选项、取值或限制，行号随文标注。

## 键值表
### 定义

`File → Solution Files...` 打开 Solution Files 对话框，用于管理 Autosave 对话框自动保存的求解文件：选择、读取或删除（《Ansys Fluent User's Guide》§3.20，#L33489-#L33493；图 3.16 界面截图不引）。

### 列表与读取

| 项目 | 规则 | 出处 |
|:---|:---|:---|
| 列表内容 | 列出所有自动保存的解文件，按迭代号或 time step / flow time 排序 | #L33499-#L33499 |
| 当前文件标记 | 当前已读入的文件在 `Solution Files at` 列表中状态显示为 `current` | #L33499-#L33501 |
| 读取 | 选中任一条目点击 `Read` 即可把它设为当前解 | #L33499-#L33505 |
| 多选限制 | 若同时选中多个文件，`Read` 按钮被禁用（一次只能读一个） | #L33501-#L33505 |
| 读回旧解后继续计算 | 将较早的解设为当前后，若继续计算，为更晚迭代/时间步生成的解文件会从此列表移除 | #L33505-#L33505 |

### 删除

- 选中条目点击 `Delete` 删除（#L33507-#L33507）。
- **当前已加载的求解文件不能删除**；可多选多个非当前文件一起删除（#L33507-#L33507）。
- 若多选中包含当前已加载文件，点击 `Delete` 会自动跳过该当前文件（其余仍删除）（#L33507-#L33507）。

### 文件信息与 Workbench 恢复

- `File Names...` 按钮查看解文件信息及关联文件的路径（#L33509-#L33509）。
- 在 Workbench 下运行 Fluent 时，点击 `Recover Missing Solution...` 可从系统文件夹恢复最新匹配且兼容的 case 与 data：
  - 分析系统（analysis system）：`<project name>\dp0\FFF\Fluent\`（原文 OCR 中 FFF 为占位/识别结果，实际路径以工作台目录为准）；
  - 组件系统（component system）：`<project name>\dp0\FLU\Fluent\`（同前，标「OCR 待核」）。
  恢复出的文件会出现在 `Solution Files at` 列表，用于最新 case/data 不在列表中时（#L33509-#L33511）。
- 该对话框特别适用于读取 Autosave 会话保存的文件，因为自动保存的 case 与 data 文件名不一定相同（#L33513-#L33513）。

### 适用范围与边界

- 列表只管理 Autosave 生成的解文件；手工写出的 case/data 是否列入取决于是否按 Autosave 命名/流程生成（#L33491-#L33499）。
- Autosave 的保留个数、命名与项目文件规则见 [[Fluent自动保存-命名与保留规则]]。
- 读回旧解继续算可能覆盖/移除更晚的自动保存；检查点与进程清理的通用注意事项见 [[Fluent检查点与保存退出流程]]。


## 未定项
原文 OCR 不清或缺失处已在正文以「OCR 待核」标注；未标注者按原文值。

## 相关

- [[Fluent自动保存-命名与保留规则]]：Autosave 生成文件的命名、保留与 `.flprj`。
- [[Fluent文件读写-快捷约定与自动编号]]：时间步/流动时间编号格式。
- [[Fluent检查点与保存退出流程]]：长时间计算的中断防护与进程管理。
- [[Ansys Fluent User's Guide]]：§3.20 原文。