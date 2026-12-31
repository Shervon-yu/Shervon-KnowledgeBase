---
type: concept
title: FluentAutosave-控件默认值与文件命名速查
question: Fluent 2024 R2 的 Autosave Every 对话框各控件默认值、取值口径与自动保存文件名规则是什么？
description: 依据 §51.15.1，查表给出 Autosave 的 Save Data File Every（默认 0 关闭）、关联 case、保留文件数、文件名追加项（默认 flow-time）、小数位（默认 6）与根名后缀规则。
aliases: [Fluent Autosave, Autosave Every, Fluent自动保存默认值, Append File Name with, Save Data File Every]
domain: 计算流体力学
status: stable
confidence: high
sources:
  - book: Ansys Fluent User's Guide
    section: §51.15 Calculation Activities Task Page
    lines: "#L152477-#L153160"
  - book: Ansys Fluent User's Guide
    section: §51.15.1 Autosave Every Dialog Box
    lines: "#L152573-#L152631"
related:
  - "[[FluentAutosave-保留最近文件选项会丢弃并重置内存解历史]]"
  - "[[Fluent自动保存-命名与保留规则]]"
  - "[[Fluent检查点与保存退出流程]]"
  - "[[Fluent求解控制与瞬态设置已知限制]]"
  - "[[Fluent文件IO网格与FluentMeshing限制]]"
  - "[[Ansys Fluent User's Guide]]"
supersedes: []
updated: 2026-12-31
---

# FluentAutosave-控件默认值与文件命名速查

> 覆盖《Ansys Fluent User's Guide》§51.15.1（`#L152573-#L152631`）。本页只查 Autosave Every 对话框的键值、口径与命名规则；开启 Retain Only 后的内存副作用见 [[FluentAutosave-保留最近文件选项会丢弃并重置内存解历史]]。

## 查询对象与口径

Calculation Activities 任务页的 Autosave 在指定期间按设定间隔自动写出 case 与 data 文件（§51.15.1，`#L152573-#L152631`）。下表的“默认值”只指原文明确说明的默认值；“口径”是控件取值如何被解释。

## 键值表：触发与保留

| 控件 / 选项 | 默认值或取值 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| Save Data File Every | **默认 0 = 不自动保存** | 填间隔频次；稳态按迭代计，瞬态按时间步或流动时间计，显式迭代步进与缸内算例还可用曲轴角为基准 | `#L152583-#L152585` |
| Save Associated Case Files | Only if Modified / Each Time | Only if Modified 仅在保存时网格被修改才重写 case；Each Time 每次同时写 case | `#L152587-#L152597` |
| Retain Only the Most Recent Files | 需手动开启 | 只保留关联的 case 文件；开启后对内存解历史的影响见专页 | `#L152599-#L152601`、`#L152605` |
| Maximum Number of Data Files | 默认 0 = 保存全部 | 达到上限后覆盖最早的文件 | `#L152615-#L152617` |
| Data File Quantities | — | 仅对 legacy `.dat` 有效 | `#L152611-#L152613` |

## 键值表：文件名与路径

| 控件 / 规则 | 默认值或取值 | 口径与约束 | 出处 |
|:---|:---|:---|:---|
| File Name | 根名由用户给出 | 实际文件名 = 根名 + Fluent 追加的迭代号或时间步号 + 后缀；默认后缀 `.cas.h5` / `.dat.h5`；根名以 `.gz` 或 `.Z` 结尾时，legacy 模式按对应压缩格式写出 | `#L152619-#L152621` |
| 默认路径 | `./<filename>` | 即当前会话工作目录；若填入硬编码目录，则始终写到该目录 | `#L152623` |
| Append File Name with | **默认 flow-time** | 可选 flow-time、time-step、crank-angle；仅非稳态算例可追加；crank-angle 仅缸内算例 | `#L152625-#L152627` |
| Decimal Places in File Name | **默认 6 位小数** | 仅当追加 flow-time 或 crank-angle 时可用 | `#L152629-#L152631` |

## 未定项与边界

- 自动保存默认关闭（默认 0）；需要周期落盘时必须手动设间隔并启用。
- flow-time 的保存间隔不是瞬态时间步长，它只决定何时写文件。
- Data File Quantities 仅对 legacy `.dat` 有效，对 CFF `.dat.h5` 不可用（`#L152611-#L152613`）。
- Retain Only 的“丢弃并重置内存 solution history”副作用不在本表展开，见 [[FluentAutosave-保留最近文件选项会丢弃并重置内存解历史]]；与 §3.3.5 的命名/保留规则对照见 [[Fluent自动保存-命名与保留规则]]。

## 相关

- [[FluentAutosave-保留最近文件选项会丢弃并重置内存解历史]]
- [[Fluent自动保存-命名与保留规则]]
- [[Fluent检查点与保存退出流程]]
- [[Fluent求解控制与瞬态设置已知限制]]
- [[Fluent文件IO网格与FluentMeshing限制]]
- [[Ansys Fluent User's Guide]]
